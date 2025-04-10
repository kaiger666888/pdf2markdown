Explicite link control in Ethernet

minor corrections / clarifications /

Improved transceiver tests (Signal

 Enhanced sequence charts (Ethernet switch handling)

gPTP Timestamp rework

Wireless Ethernet support

EthIf\_TransceiverInit and

to Default Error Tracer

Extended UL\_RxIndication

Editorial changes

Asynchronous API gPTP Timestamp Support Ethernet Switch Support Ethernet Wakeup Support

Change from Synchronous to

(Port Groups)

Diagnostics access APIs added

Ethernet Switch enhancements

EthIf\_ControllerInit removed

Development Error Tracer renamed

editorial changes; For details please refer to the ChangeDocumentation

transceiver

quality)

1 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of Ethernet

Interface

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2018-10-31 4.4.0 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 417

**Document Status** Final

**Part of Standard Release** 4.4.0

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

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

Support of API deviation for

Changes in API of

Editorial changes

documentation

use case VLAN support

parameters

split)

API)

Initial Release

EthIf\_SetPhysAddr

2 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Release Management

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

3 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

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

8.4.5 EthIf\_SwitchPortModeIndication [...........................................................](#page-73-1) 74 8.5 Scheduled functions [....................................................................................](#page-74-0) 75 8.5.1 [EthIf\\_MainFunctionRx...........................................................................](#page-74-1) 75 8.5.2 [EthIf\\_MainFunctionRx\\_<PriorityProcessing ShortName>.....................](#page-74-2) 75 8.5.3 EthIf\_MainFunctionTx [...........................................................................](#page-74-3) 75 8.5.4 [EthIf\\_MainFunctionState.......................................................................](#page-75-0) 76 8.6 [Expected Interfaces.....................................................................................](#page-76-0) 77 8.6.1 Mandatory Interfaces [............................................................................](#page-76-1) 77 8.6.2 [Optional Interfaces................................................................................](#page-76-2) 77 8.6.3 Configurable interfaces [.........................................................................](#page-77-0) 78

9 Sequence diagrams [..........................................................................................](#page-80-0) 81

10 [Configuration specification.............................................................................](#page-91-0) 92

10.1 [Containers and configuration parameters](#page-91-1) ................................................ 92 10.1.1 EthIf [...................................................................................................](#page-97-0) 98 10.1.2 EthIfGeneral [......................................................................................](#page-98-0) 99 10.1.3 EthIfConfigSet [.................................................................................](#page-106-0) 107 10.1.4 [EthIfController..................................................................................](#page-106-1) 107 10.1.5 [EthIfFrameOwnerConfig..................................................................](#page-109-0) 110 10.1.6 [EthIfPhysController..........................................................................](#page-110-0) 111 10.1.7 [EthIfPhysCtrlRxMainFunctionPriorityProcessing](#page-111-0) ............................. 112 10.1.8 EthIfRxIndicationConfig [...................................................................](#page-112-0) 113 10.1.9 [EthIfSwitch.......................................................................................](#page-112-1) 113 10.1.10 [EthIfSwitchMgmtInfoIndicationConfig](#page-113-0) .............................................. 114 10.1.11 [EthIfSwitchTimeStampIndicationConfig...........................................](#page-114-0) 115 10.1.12 EthIfSwitchPortGroup [......................................................................](#page-114-1) 115 10.1.13 EthIfTransceiver [..............................................................................](#page-116-0) 117 10.1.14 EthIfTrcvLinkStateChgConfig [..........................................................](#page-117-0) 118 10.1.15 [EthIfTxConfirmationConfig...............................................................](#page-117-1) 118

9.1 [Initialization..................................................................................................](#page-80-1) 81 9.2 [Communication Initialization........................................................................](#page-81-0) 82 9.3 Switch Initialization [......................................................................................](#page-82-0) 83 9.4 [Data Transmission.......................................................................................](#page-83-0) 84 9.5 [Data Reception............................................................................................](#page-84-0) 85 9.6 [Link State Change.......................................................................................](#page-85-0) 86 9.7 [Link State Change without Port Groups](#page-86-0) ...................................................... 87 9.8 Link State Change with Port Groups [...........................................................](#page-87-0) 88 9.9 [Link State Change with Port Groups and Partial Network Cluster...............](#page-88-0) 89 9.10 [Switch Management support....................................................................](#page-89-0) 90

6 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

11 Not applicable requirements [........................................................................](#page-119-0) 120

7 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Currently, chapter [5](#page-13-0) [Dependencies to other modules](#page-13-0) does not describe the versions

of dependent modules. Thus, a version check will extend the chapter.

**Known Limitations**

8 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-7-0"></span>**1 Introduction and functional overview**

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

9 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

**Figure 1: Ethernet stack module overview**

WEth WEthTrcv

EthIf

TCP/IP EthSM V2X

Note: The Ethernet Interface is specified in a way that allows for object code delivery of the code module, following the "one-fits-all" principle, i.e. the entire configuration of the Ethernet Interface can be carried out without modifying any source code. Thus, the configuration of the Ethernet Interface can be carried out largely without detailed

knowledge of the underlying hardware.

Eth EthTrcv

10 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-9-0"></span>**2 Acronyms and abbreviations**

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

11 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-10-0"></span>**3 Related documentation**

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

<span id="page-10-2"></span>[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

<span id="page-10-4"></span>[5] Specification of Ethernet Driver AUTOSAR\_SWS\_EthernetDriver.pdf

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

<span id="page-10-3"></span>[14] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaulttErrorTracer.pdf

AUTOSAR\_SWS\_DiagnosticEventManager

[15] Specification of Diagnostics Event Manager

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

[4] Requirements on Ethernet Support in AUTOSAR

<span id="page-10-1"></span>**3.1 Input documents** 

12 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [17] (SWS

Thus, the specification SWS BSW General shall be considered as additional and

[16] Specification of ECU State Manager AUTOSAR\_SWS\_ECUStateManager.pdf

AUTOSAR\_SWS\_TimeSyncOverEthernet.pdf

AUTOSAR\_SWS\_EthernetSwitchDriver.pdf

AUTOSAR\_SWS\_WirelessEthernetDriver.pdf

<span id="page-11-3"></span>[21] Wireless Ethernet Transceiver Driver

**3.2 Related standards and norms**

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-11-2"></span>[20] Wireless Ethernet Driver

[23] IEEE 802.3-2006

<span id="page-11-1"></span>[24] IEEE 802.1Q-2011

**3.3 Related specification**

[17] General Specification of Basic Software Modules

[19] AUTOSAR Specification of Ethernet Switch Driver

<span id="page-11-0"></span>AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver.pdf

[22] IEC 7498-1 The Basic Model, IEC Norm, 1994

BSW General), which is also valid for Ethernet Interface.

required specification for Ethernet Interface.

[18] AUTOSAR Specification of Global Time Synchronization over Ethernet

13 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-12-0"></span>**4 Constraints and assumptions**

and one or more Ethernet Transceiver Driver.

or Transmission Control Protocol (TCP).

**4.2 Applicability to car domains**

demanding use cases, i.e. for low data rates.

<span id="page-12-2"></span>status "obsolete" in release 4.3.1.

The Ethernet Interface is conceptually able to access one or more Ethernet Driver

It is not possible to transmit data which exceeds the available buffer size of the used Ethernet controller. Longer data has to be transmitted using the Internet Protocol (IP)

The referenced deliverable AUTOSAR\_SWS\_ECUStateManagerFixed is set to

The [Ethernet BSW stack](#page-15-1) is intended to be used wherever high data rates are required but no hard real-time is required. Of course, it can also be used for less-

<span id="page-12-1"></span>**4.1 Limitations**

14 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-13-0"></span>**5 Dependencies to other modules**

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

15 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-14-0"></span>**6 Requirements traceability**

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

16 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Users of the Ethernet Interface identify Ethernet controller resources using an

**Figure 2: Basic Structure of the [Ethernet BSW stack](#page-15-1)**

<span id="page-15-3"></span><span id="page-15-2"></span>**7.1.1 Indexing scheme for Ethernet controller**

indexing scheme as depicted in [Figure 3.](#page-16-1)

<span id="page-15-0"></span>**7 Functional specification**

As part of the AUTOSAR Layered Software Architecture according to [\[2\],](#page-10-2) the Ethernet BSW modules also form a layered software stack. [Figure 2](#page-15-3) depicts the basic structure of this Ethernet BSW stack. The Ethernet Interface module accesses several Ethernet controllers using the Ethernet Driver layer, which can be made up of

<span id="page-15-1"></span>**7.1 Ethernet BSW stack**

several Ethernet Drivers modules.

17 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

**Figure 3: Ethernet Interface controller indexing scheme**

The Ethernet Interface is using an index (EthIfCtrlIdx) to abstract the access to VLANs from the underlying communication system compromised of Ethernet

Therefore the Ethernet Interface shall implement a mapping from Ethernet Interface controllers (EthIfCtrlIdx) to respective hardware ressource controllers (EthCtrlId +

Since the EthIf is not concerned with the individual EthSwtPorts which belong to the individual EthSwtes there is no indexing scheme for EthSwtPorts required in the EthIf. Any BSW module which interacts with EthSwtPorts can directly refer to the

The EthIf shall dispatch all accesses by the EthIfSwitchIdx index to the respective

<span id="page-16-1"></span>[SWS\_EthIf\_00003] ⌈

[SWS\_EthIf\_00224] ⌈

<span id="page-16-0"></span>EthTrcvId).⌋ ()

Controller and Ethernet Transceiver.

**7.1.2 Indexing scheme for Ethernet switches**

ECU configuration of the EthSwtPort for the indexing..

EthSwt driver module with the EthSwtIdx value⌋ ()

18 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-17-0"></span>**7.1.3 Ethernet Interface main function**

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

<span id="page-17-1"></span>**7.1.4 Requirements**

implementations.

[SWS\_EthIf\_00005] ⌈

[SWS\_EthIf\_00006] ⌈

[SWS\_EthIf\_00007] ⌈

files and header files.⌋()

detected errors to the DET.⌋()

DET API functions are specified in [\[14\].](#page-10-3)

macros for object code deliveries.⌋()

<span id="page-17-2"></span>**7.1.5 Configuration description**

[SWS\_EthIf\_00008] ⌈

[SWS\_EthIf\_00010] ⌈

[SWS\_EthIf\_00011] ⌈

build time configuration.⌋()

19 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Caveat: the virtual controller represents the untagged VLAN if no VLAN ID is set.⌋()

The Ethernet Driver and Transceiver deal only with real controllers and are not aware

The Ethernet Interface module shall provide an XML file that contains the data, which is required for the SW identification (it shall contain the vendor identification, module ID and software version information), configuration and integration process. This file should describe vendor specific configuration parameters as well as it should contain

The MCG shall read the ECU configuration description of the Ethernet Driver and the Ethernet Interface module(s). While cluster related configuration parameters are contained in the Ethernet Interface module configuration description, Ethernet Driver related configuration data is contained in the Ethernet Driver module configuration description. The Ethernet Interface module specific configuration tool shall read both ECU module descriptions to derive the configuration data for all Ethernet Drivers

The MCG shall ensure the consistency of the generated configuration data.⌋()

The configuration of the Ethernet Interface module shall be configured at ECU configuration time. None of the communication parameters shall be configured at

The start address of post-build time configuration data shall be passed during module

An assignment of those configuration classes to configuration parameters can be

A detailed description of all Ethernet Interface related configuration parameters can be found in chapter [10](#page-91-0) of this document. Additionally, the configuration description of the Ethernet Driver (see chapter 10 of [\[5\]](#page-10-4) ) shall be evaluated for Ethernet Interface

The Ethernet Interface shall support Virtual Local Area Networks (VLAN).⌋()

The Ethernet Interface shall encapsulate Virtual Local Area Networks (VLAN) into virtual controllers (Ethernet Interface controller) representing a dedicated VLAN. All BSW modules above the Ethernet Interface shall interact based on those virtual

[SWS\_EthIf\_00012] ⌈

[SWS\_EthIf\_00117] ⌈

[SWS\_EthIf\_00118] ⌈

[SWS\_EthIf\_00013] ⌈

[SWS\_EthIf\_00014] ⌈

found in chapter [10.](#page-91-0)

<span id="page-18-0"></span>module configuration.

**7.1.6 VLAN support**

[SWS\_EthIf\_00128] ⌈

[SWS\_EthIf\_00129] ⌈

of the existence of virtual controllers.

controllers.

initialization (see chapter [8.3.1\)](#page-25-1).⌋()

runtime.⌋()

recommended configuration parameter values.⌋()

mapped to the Ethernet Interface module.⌋()

20 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

EthIf shall delay the shutdown of an EthIfPhysController referencing a EthIfSwitch until all EthSwtPorts of the referenced switch are in state ETHTRCV\_MODE\_DOWN.

The Ethernet Interface shall use the buffers provided by the Ethernet Driver for VLAN

Note: Enabling wake-up support in EthIf makes only sense if the underlying EthTrcv

Switch Management enables the possibility to control an Ethernet frame regarding a Switch-Port specific ingress and egress handling as well as providing a Switch-Port

particular for EthTSyn, which requires Port specific information associated to a time

For an introduction of the basic HW architecture and interaction, please refer to [5].

**Note:** Switch management API's supporting the <Upper Layer> to gather / modify

<span id="page-19-3"></span>For more details regarding time measurement with Switches, please refer to [19].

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

<span id="page-19-1"></span>supports also wake up.

**7.1.8 Switch Management support**

synchronization or path-delay measurement frame.

<span id="page-19-2"></span>Switch-Port specific communication attributes.

**7.1.10Switching of EthIfSwitchPortGroup**

**7.1.9 Global Time support**

expired.

⌋ ()

[SWS\_EthIf\_00256]⌈

<span id="page-19-0"></span>support.⌋()

21 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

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

<span id="page-20-0"></span>ETH\_MODE\_DOWN.⌋ ()

EthIfPhysController should stay in ETH\_MODE\_ACTIVE until all EthSwt controlling

If no EthIfSwitchPortGroup is configured, all EthSwtPorts belonging to a switch shall be switched on if a least one EthIfController referencing this switch is requested with

If no EthIfSwitchPortGroup is configured, all EthSwtPorts belonging to a switch shall

EthIf need to know the actual link state of the EthIfSwitchPortGroups. The link state for a EthIfSwitchPortGroup is computed over all link states of the EthSwtPorts which are referenced by the EthIfSwitchPortGroup. The execution of the computation is called the link state accumulation and the result is called the accumulated link state. The accumulated link state of the EthIfSwitchPortGroup is the actual state of the EthIfSwitchPortGroup. The actual state of EthIfSwtPortGroups referenced by a EthIfController is reported to the EthSM by calling EthSM\_TrcvLinkStateChg. The actual state of EthIfSwtPortGroups which are not referenced by any EthIfController is

be switched off if all EthIfController referencing this switch are requested with

*[hex]*

22 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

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

<span id="page-21-1"></span>They are defined within the controller and transceiver specification [\[20\]](#page-11-2) [\[21\].](#page-11-3)

The controller is being called only for buffer specific transmission and reception

<span id="page-21-0"></span>(refer to SWS\_EthIf\_00259 for link state accumulation).⌋ ()

depending on the parameter EthIfEnableWEthApi.⌋ ( )

upper module and the controller/transceiver.

 EthIf\_GetBufWRxParams EthIf\_GetBufWTxParams EthIf\_SetBufWTxParams

**7.1.12 Wireless Ethernet Support**

[SWS\_EthIf\_00340]⌈

parameters by the APIs:

wireless radio's channel by:

 EthIf\_SetRadioParams EthIf\_SetChanRxParams EthIf\_SetChanTxParams EthIf\_GetChanRxParams

**7.2 Error classification**

<span id="page-21-2"></span>**7.2.1 Development Errors**

[SWS\_EthIf\_00017] ⌈

Invalid controller

Invalid transceiver

Invalid port group

index

index

index

ETHIF\_E\_PARAM\_POINTER 0x06

ETHIF\_E\_INV\_PARAM 0x07

ETHIF\_E\_INIT\_FAILED 0x08

23 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

not initialized Error

**7.2.2 Runtime Errors**

**7.2.3 Transient Faults**

<span id="page-22-1"></span>There are no runtime errors.

<span id="page-22-2"></span>There are no transient faults.

<span id="page-22-3"></span>There are no production errors.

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

<span id="page-22-0"></span>⌋()

24 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-23-0"></span>**8 API specification**

This chapter lists all types included from the following module:

EcuM EcuM.h EcuM\_WakeupSourceType EthSwt EthSwt.h EthSwt\_MgmtInfoType

Eth\_GeneralTypes Eth\_GeneralTypes.h EthTrcv\_BaudRateType

EthSwt.h EthSwt\_MgmtObjectType

Eth\_GeneralTypes.h Eth\_BufIdxType Eth\_GeneralTypes.h Eth\_DataType Eth\_GeneralTypes.h Eth\_FilterActionType Eth\_GeneralTypes.h Eth\_FrameType Eth\_GeneralTypes.h Eth\_MacVlanType Eth\_GeneralTypes.h Eth\_ModeType Eth\_GeneralTypes.h Eth\_RxStatusType

Eth\_GeneralTypes.h Eth\_TimeStampQualType Eth\_GeneralTypes.h Eth\_TimeStampType

WEth\_GeneralTypes.h WEthTrcv\_SetChanRxParamIdType WEth\_GeneralTypes.h WEthTrcv\_SetChanTxParamIdType WEth\_GeneralTypes.h WEthTrcv\_SetRadioParamIdType WEth\_GeneralTypes.h WEth\_BufWRxParamIdType WEth\_GeneralTypes.h WEth\_BufWTxParamIdType

StandardTypes.h Std\_VersionInfoType WEth\_GeneralTypes WEth\_GeneralTypes.h WEthTrcv\_GetChanRxParamIdType

Eth\_GeneralTypes.h EthTrcv\_CableDiagResultType Eth\_GeneralTypes.h EthTrcv\_DuplexModeType Eth\_GeneralTypes.h EthTrcv\_LinkStateType Eth\_GeneralTypes.h EthTrcv\_ModeType

Eth\_GeneralTypes.h EthTrcv\_PhyLoopbackModeType Eth\_GeneralTypes.h EthTrcv\_PhyTestModeType Eth\_GeneralTypes.h EthTrcv\_PhyTxModeType Eth\_GeneralTypes.h EthTrcv\_WakeupModeType

*Module Header File Imported Type* ComStack\_Types ComStackTypes.h BufReq\_ReturnType

Std\_Types StandardTypes.h Std\_ReturnType

<span id="page-23-1"></span>**8.1 Imported types**

**[SWS\_EthIf\_00023]** ⌈

<span id="page-23-2"></span>⌋ ()

<span id="page-23-3"></span>**8.2 Type definitions**

**8.2.1 EthIf\_ConfigType**

*Type:* Structure

*Name:* EthIf\_ConfigType

*Range:* Implementation specific.

**[SWS\_EthIf\_00149]** ⌈

25 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Element:* uint32 HighestSignalQualitythe highest signal quality of a link

uint32 ActualSignalQuality the actual signal quality

*Description:* Implementation specific structure of the post build configuration

*Range:* 0..255 -- --

ETHIF\_MEAS\_RESERVED\_1 0x02-

ETHIF\_MEAS\_RESERVED\_2 0x80-

ETHIF\_MEAS\_RESERVED\_3 0xF0-

*Description:* Index to select specific measurement data

*Name:* EthIf\_SignalQualityResultType

*Description:* Data Type that represents the Ethernet interface switch port group index. The

*Range:* ETHIF\_MEAS\_DROP\_CRTLIDX 0x01 Measurement index of dropped datagrams

0x7F

0xEF

0xFE

ETHIF\_MEAS\_ALL 0xFF represents all measurement indexes

uint32 LowestSignalQuality the lowest link signal quality of a link

caused by invalid CrtlIdx/VLAN

reserved by AUTOSAR (future use)

reserved by AUTOSAR

Vendor specific range

since last clear

since last clear

index is zero based and unique for every configured switch port group.

*Available via:* EthIf.h

**[SWS\_EthIf\_91101]** ⌈

*Type:* uint8

*Available via:* EthIf.h

**[SWS\_EthIf\_91010]** ⌈

*Type:* uint8

*Available via:* EthIf.h

**[SWS\_EthIf\_91057]** ⌈

*Description:* --

*Available via:* EthIf.h

*Type:* Structure

**8.2.4 EthIf\_SignalQualityResultType**

**8.2.3 EthIf\_MeasurementIdxType**

*Name:* EthIf\_MeasurementIdxType

**8.2.2 EthIf\_SwitchPortGroupIdxType**

*Name:* EthIf\_SwitchPortGroupIdxType

<span id="page-24-0"></span>⌋ ()

<span id="page-24-1"></span>⌋ ()

<span id="page-24-2"></span>⌋ ()

⌋ ()

26 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

CtrlMode ETH\_MODE\_DOWN: disable the controller

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

<span id="page-25-0"></span>**8.3 Function definitions**

*Syntax:* void EthIf\_Init(

)

None

*Description:* Initializes the Ethernet Interface

<span id="page-25-2"></span>the development error ETHIF\_E\_INIT\_FAILED.⌋()

*Syntax:* Std\_ReturnType EthIf\_SetControllerMode( uint8 CtrlIdx,

Eth\_ModeType CtrlMode

Interface

**8.3.1 EthIf\_Init**

**[SWS\_EthIf\_00024]** ⌈ *Service name:* EthIf\_Init

*Service ID[hex]:* 0x01

*Parameters (out):* None *Return value:* None

[SWS\_EthIf\_00114] ⌈

[SWS\_EthIf\_00116] ⌈

**[SWS\_EthIf\_00034]** ⌈

*Service ID[hex]:* 0x03

*Parameters (in):*

**8.3.2 EthIf\_SetControllerMode**

*Service name:* EthIf\_SetControllerMode

)

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

*Available via:* EthIf.h ⌋ () [SWS\_EthIf\_00025] ⌈

*Parameters (inout):*

calls.⌋()

initialized.⌋()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

This is a list of functions provided for upper layer modules.

<span id="page-25-1"></span>the following ones: EthIf\_Init, EthIf\_GetVersionInfo

Note: All functions in this chapter requires previous initialization (EthIf\_Init), except

const EthIf\_ConfigType\* CfgPtr

The function shall store the access to the configuration structure for subsequent API

The function shall change the state of the component from uninitialized to

If development error detection is enabled: the function shall check the parameter CfgPtr for containing a valid configuration. If the check fails, the function shall raise

*Parameters (in):* CfgPtr Points to the implementation specific structure

ETH\_MODE\_ACTIVE: enable the controller

E\_NOT\_OK: controller mode could not be changed

*Parameters (inout):*

⌋ ()

*Parameters (out):* None

*Available via:* EthIf.h

[SWS\_EthIf\_00035] ⌈

[SWS\_EthIf\_00263]⌈

[SWS\_EthIf\_00264]⌈

[SWS\_EthIf\_00265]⌈

[SWS\_EthIf\_00411]⌈

ETHTRCV\_MODE\_ACTIVE.⌋ ()

action.

changed.

mode is ETHTRCV\_MODE\_DOWN.⌋()

None

*Return value:* Std\_ReturnType E\_OK: success

*Description:* Enables / disables the indexed controller

The function EthIf\_SetControllerMode shall forward the call to function Eth\_SetControllerMode of the corresponding Ethernet Controller Driver

for the Ethernet Interface Controller referencing the Ethernet Controller.⌋()

The function EthIf\_SetControllerMode shall forward the call to function Eth\_SetControllerMode of the corresponding Ethernet Controller Driver

Ethernet Interface Controller referencing the Ethernet Controller.⌋ ()

the callouts to upper layers when the EthIfController is disabled.

(EthIfPhysControllerIdx) if mode ETH\_MODE\_ACTIVE has been requested first time

(EthIfPhysControllerIdx) if mode ETH\_MODE\_DOWN has been requested for all

Note: in case of VLAN support, it means that EthIf has to store internally the state of each EthIfController in order to filter out the requests from upper layers and disable

If EthIf\_SetController is called for an EthIfController with ETH\_MODE\_ACTIVE and this EthIfController has a reference to an EthIfSwitchPortGroup of type "control" then EthIf shall forward the call to function EthSwt\_SetSwitchPortMode for all ports of the respective EthIfSwitchPortGroup if the mode ETHTRCV\_MODE\_ACTIVE has been requested for the first EthIfSwitchPortGroup referencing the port and the current port

Note: EthIfSWitchPortGroups that shall be switched according to PNC state are

handled by BswM with the call of API EthIf\_SwitchPortGroupRequestMode. This can be configured within the BswM via the BswMEthIfSwitchPortGroupRequestMode

If EthIf\_SetController is called for an EthIfController with ETH\_MODE\_DOWN and this EthIfController has a reference to an EthIfSwitchPortGroup of type "control" then EthIf shall forward the call to function EthSwt\_SetSwitchPortMode for all ports of the respective EthIf\_SwitchPortGroup if the mode ETHTRCV\_MODE\_DOWN has been requested for all Switch Port Groups referencing the port and the current mode is

27 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

A call of the EthIf\_SetControllerMode causes an asynchronous indication by calling EthIf\_CtrlModeIndication, if the mode of the referenced EthIfPhysController has

28 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

If EthIf\_SetController is called for an EthIfController with ETH\_MODE\_ACTIVE and this EthIfController has a reference to an EthIfSwitchPortGroup of type "control" and EthIf validate to call EthSwt\_SetSwitchPortMode with ETHTRCV\_MODE\_ACTIVE (see SWS\_EthIf\_00264) for a Ethernet switch port, then EthIf shall also call function EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_ACTIVE for that

If EthIf\_SetController is called for an EthIfController with ETH\_MODE\_DOWN and this EthIfController has a reference to an EthIfSwitchPortGroup of type "control" and EthIf validate to call EthSwt\_SetSwitchPortMode with ETHTRCV\_MODE\_DOWN (see SWS\_EthIf\_00265) for a Ethernet switch port, then EthIf shall also call function

In the context of EthIf\_CtrlModeIndication the function EthTrcv\_SetTransceiverMode

EthTrcv\_SetTransceiverMode shall be called with ETHTRCV\_MODE\_ACTIVE. If

EthTrcv\_SetTransceiverMode shall be called with ETHTRCV\_MODE\_DOWN.⌋ ()

EthTrcv\_TransceiverLinkStateRequest shall be called if the EthIfController has a

ETH\_MODE\_ACTIVE, then EthTrcv\_TransceiverLinkStateRequest shall be called

ETH\_MODE\_DOWN, then EthTrcv\_TransceiverLinkStateRequest shall be called

In the context of EthIf\_CtrlModeIndication the function EthSwt\_SetSwitchPortMode shall be called for all EthSwtPorts of a EthIfSwitchPortGroup if the EthIfController has

a reference to a EthIfSwitchPortGroup and the reference is of type "control". If ETHTRCV\_MODE\_DOWN is requested, the EthIf has to ensure that only those EthSwtPorts are set to ETHTRCV\_MODE\_DOWN which are not requested

EthIf\_SwitchPortGroup or the reference is of type "link information" the requested modes are not forwarded. This EthIf\_SwitchPortGroups will be requested by an

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the

with ETHTRCV\_LINK\_STATE\_ACTIVE. If EthIfController was called with

EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_DOWN for that

shall be called if the EthIfController has a reference to a EthIfTransceiver. If

EthIfController was called with ETH\_MODE\_ACTIVE, then

EthIfController was called with ETH\_MODE\_DOWN, then

In the context of EthIf\_CtrlModeIndication the function

with ETHTRCV\_LINK\_STATE\_DOWN.⌋ ()

reference to a EthIfTransceiver. If EthIfController was called with

ETHTRCV\_MODE\_ACTIVE by another EthIfSwitchPortGroup.⌋ ()

Rationale: In case the respective EthIfController has no reference to an

upper layer (e.g. BswM) with API EthIf\_SwitchPortGroupRequestMode.

Ethernet switch port.⌋ ()

Ethernet switch port.⌋ ()

[SWS\_EthIf\_00266]⌈

[SWS\_EthIf\_00413]⌈

[SWS\_EthIf\_00267]⌈

[SWS\_EthIf\_00036] ⌈

[SWS\_EthIf\_00412]⌈

29 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

<span id="page-28-0"></span>ETHIF\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋()

*Syntax:* Std\_ReturnType EthIf\_GetControllerMode( uint8 CtrlIdx,

Eth\_ModeType\* CtrlModePtr

Interface

*Parameters (out):* CtrlModePtr ETH\_MODE\_DOWN: the controller is disabled

The function EthIf\_GetControllerMode shall forward the call to function Eth\_GetControllerMode of the corresponding Ethernet Controller Driver

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

ETHIF\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋()

If development error detection is enabled: the function shall check the parameter CtrlModePtr for being valid. If the check fails, the function shall raise the development

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

*Parameters (in):* CtrlIdx Index of the Ethernet controller within the context of the Ethernet

ETH\_MODE\_ACTIVE: the controller is enabled

E\_NOT\_OK: controller could not be initialized

E\_NOT\_OK.⌋()

[SWS\_EthIf\_00037] ⌈

**[SWS\_EthIf\_00039]** ⌈

*Service ID[hex]:* 0x04

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* EthIf.h

(EthIfPhysControllerIdx).⌋()

[SWS\_EthIf\_00040] ⌈

[SWS\_EthIf\_00041] ⌈

[SWS\_EthIf\_00042] ⌈

[SWS\_EthIf\_00043] ⌈

E\_NOT\_OK.⌋()

**8.3.3 EthIf\_GetControllerMode**

*Service name:* EthIf\_GetControllerMode

)

None

*Return value:* Std\_ReturnType E\_OK: success

*Description:* Obtains the state of the indexed controller

30 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

error ETHIF\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

*Syntax:* Std\_ReturnType EthIf\_SetTransceiverWakeupMode(

Interface

Std\_ReturnType E\_OK: success

EthTrcv\_WakeupModeType TrcvWakeupMode

TrcvIdx Index of the transceiver within the context of the Ethernet

TrcvWakeupMode ETHTRCV\_WUM\_DISABLE: disable transceiver wake up

wake-up reason could not be cleared

*Description:* Enables / disables the wake up mode or clear the wake-up reason of the indexed

The function EthIf\_SetTransceiverWakeupMode shall forward the call to function EthTrcv\_SetTransceiverWakeupMode of the corresponding Ethernet Transceiver Driver (EthIfTransceiverIdx) if mode ETHTRCV\_WUM\_ENABLE has been requested

The function EthIf\_SetTransceiverWakeupMode shall forward the call to function EthTrcv\_SetTransceiverWakeupMode of the corresponding Ethernet Transceiver Driver (EthIfTransceiverIdx) if mode ETHTRCV\_WUM\_DISABLE has been requested

The function EthIf\_SetTransceiverWakeupMode shall forward the call to function EthTrcv\_SetTransceiverWakeupMode of the corresponding Ethernet Transceiver Driver (EthIfTransceiverIdx) if mode ETHTRCV\_WUM\_CLEAR has been requested

and the current state of the requested Ethernet Transceiver Driver is

and the current state of the requested Ethernet Transceiver Driver is

and the current state of the requested Ethernet Transceiver Driver is

ETHTRCV\_WUM\_ENABLE: enable transceiver wake up ETHTRCV\_WUM\_CLEAR: clears transceiver wake up reason

E\_NOT\_OK: transceiver wake up could not be changed or

uint8 TrcvIdx,

<span id="page-29-0"></span>E\_NOT\_OK.⌋()

**[SWS\_EthIf\_00233]** ⌈

*Service ID[hex]:* 0x2e

*Parameters (out):* None

*Available via:* EthIf.h

ETHTRCV\_WUM\_DISABLE⌋()

ETHTRCV\_WUM\_ENABLE.⌋()

ETHTRCV\_WUM\_DISABLE.⌋()

[SWS\_EthIf\_00234] ⌈

[SWS\_EthIf\_00268] ⌈

[SWS\_EthIf\_00269] ⌈

[SWS\_EthIf\_00235] ⌈

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.4 EthIf\_SetTransceiverWakeupMode**

)

None

transceiver

*Service name:* EthIf\_SetTransceiverWakeupMode

31 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋()

The function shall be pre compile time configurable On/Off by the configuration

EthTrcv\_WakeupModeType\* TrcvWakeupModePtr

*Parameters (in):* TrcvIdx Index of the transceiver within the context of the Ethernet Interface

*Parameters (out):* TrcvWakeupModePtr ETHTRCV\_WUM\_DISABLE: transceiver wake up is disabled

*Return value:* Std\_ReturnType E\_NOT\_OK: transceiver wake up mode could not be obtained

The function EthIf\_GetTransceiverWakeupMode shall forward the call to function EthTrcv\_GetTransceiverWakeupMode of the corresponding Ethernet Transceiver

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋()

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

ETHTRCV\_WUM\_ENABLE: transceiver wake up is enabled

*Syntax:* Std\_ReturnType EthIf\_GetTransceiverWakeupMode(

uint8 TrcvIdx,

*Description:* Returns the wake up mode of the indexed transceiver

<span id="page-30-0"></span>parameter EthIfWakeUpSupport.⌋(SRS\_Eth\_00106)

**8.3.5 EthIf\_GetTransceiverWakeupMode**

)

None

*Service name:* EthIf\_GetTransceiverWakeupMode

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

E\_NOT\_OK.⌋()

[SWS\_EthIf\_00236] ⌈

[SWS\_EthIf\_00237] ⌈

**[SWS\_EthIf\_00238]** ⌈

*Service ID[hex]:* 0x2f

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* EthIf.h

Driver (EthIfTransceiverIdx).⌋()

[SWS\_EthIf\_00239] ⌈

[SWS\_EthIf\_00240] ⌈

[SWS\_EthIf\_00241] ⌈

E\_NOT\_OK.⌋()

32 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

The function EthIf\_CheckWakeup() shall be pre-compile time configurable On/Off by

If development error detection is enabled: the function shall check the parameter TrcvWakeupModePtr for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

The function shall be pre compile time configurable On/Off by the configuration

EcuM\_WakeupSourceType WakeupSource

*Parameters (in):* WakeupSource source (transceiver) which initiated the wake up event

*Return value:* Std\_ReturnType E\_OK when function has been successfully executed

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter WakeupSource for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_PARAM otherwise (if DET is disabled) return

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

*Description:* Service is called by integration code to check a wakeup source.

The function EthIf\_CheckWakeup shall forward the call to function EthTrcv\_CheckWakeup of the respective Ethernet Transceiver Driver.⌋(

the configuration parameter EthIfWakeUpSupport.⌋()

E\_NOT\_OK when function could not be successfully executed

<span id="page-31-0"></span>parameter EthIfGetTransceiverWakeupModeApi.⌋()

*Syntax:* Std\_ReturnType EthIf\_CheckWakeup(

[SWS\_EthIf\_00242] ⌈

[SWS\_EthIf\_00243] ⌈

**[SWS\_EthIf\_00244]** ⌈

*Service ID[hex]:* 0x30

*Parameters (out):* None

*Available via:* EthIf.h ⌋ () [SWS\_EthIf\_00245] ⌈

SRS\_Eth\_00106)

E\_NOT\_OK.⌋()

E\_NOT\_OK.⌋()

[SWS\_EthIf\_00246] ⌈

[SWS\_EthIf\_00247] ⌈

[SWS\_EthIf\_00248] ⌈

*Parameters (inout):*

**8.3.6 EthIf\_CheckWakeup**

*Service name:* EthIf\_CheckWakeup

)

None

*Sync/Async:* Asynchronous *Reentrancy:* Reentrant

E\_NOT\_OK.⌋()

33 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

PhysAddrPtrPointer to memory containing the physical source address (MAC

<span id="page-32-0"></span>**8.3.7 EthIf\_GetPhysAddr**

*Service name:* EthIf\_GetPhysAddr

)

None

development error ETHIF\_E\_UNINIT.⌋()

*Syntax:* void EthIf\_GetPhysAddr(

uint8 CtrlIdx, uint8\* PhysAddrPtr

Interface

*Parameters (in):* CtrlIdx Index of the Ethernet controller within the context of the Ethernet

*Parameters (out):* PhysAddrPtrPhysical source address (MAC address) in network byte order.

The function EthIf\_GetPhysAddr shall forward the call to the respective Ethernet

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

PhysAddrPtr for being valid. If the check fails, the function shall raise the

const uint8\* PhysAddrPtr

*Reentrancy:* Non Reentrant for the same CtrlIdx, reentrant for different

Driver.

<span id="page-32-1"></span>development error ETHIF\_E\_PARAM\_POINTER.⌋()

uint8 CtrlIdx,

EthIf\_Init was previously called. If the check fails, the function shall raise the

*Description:* Obtains the physical source address used by the indexed controller

**[SWS\_EthIf\_00061]** ⌈

*Service ID[hex]:* 0x08

*Return value:* None

Controller Driver.⌋()

[SWS\_EthIf\_00063] ⌈

[SWS\_EthIf\_00064] ⌈

[SWS\_EthIf\_00065] ⌈

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

**8.3.8 EthIf\_SetPhysAddr**

*Service name:* EthIf\_SetPhysAddr

)

*Syntax:* void EthIf\_SetPhysAddr(

**[SWS\_EthIf\_00132]** ⌈

*Service ID[hex]:* 0x0d

*Parameters (in):*

*Sync/Async:* Synchronous

*Available via:* EthIf.h ⌋ () [SWS\_EthIf\_00062] ⌈

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

34 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Description:* Update the physical source address to/from the indexed controller filter. If the

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

destination address of the layer 2 Ethernet packet. Action Add or remove the address from the Ethernet controllers filter.

(MAC address) in network byte order. This is the multicast

PhysAddrPtr Pointer to memory containing the physical destination address

E\_NOT\_OK: filter could not be changed

Ethernet Controller is not capable to do the filtering, the software has to do this.

address) in network byte order.

The function EthIf\_SetPhysAddr shall forward the call to the respective Ethernet

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

PhysAddrPtr for being valid. If the check fails, the function shall raise the

*Syntax:* Std\_ReturnType EthIf\_UpdatePhysAddrFilter( uint8 CtrlIdx,

*Reentrancy:* Non Reentrant for the same CtrlIdx, reentrant for different

*Return value:* Std\_ReturnType E\_OK: filter was successfully changed

Driver.

const uint8\* PhysAddrPtr, Eth\_FilterActionType Action

<span id="page-33-0"></span>development error ETHIF\_E\_PARAM\_POINTER.⌋()

EthIf\_Init was previously called. If the check fails, the function shall raise the

*Description:* Sets the physical source address used by the indexed controller.

*Parameters (inout):*

*Parameters (out):* None *Return value:* None

Controller Driver.⌋()

[SWS\_EthIf\_00135] ⌈

[SWS\_EthIf\_00136] ⌈

[SWS\_EthIf\_00137] ⌈

**[SWS\_EthIf\_00139]** ⌈

*Service ID[hex]:* 0x0c

*Parameters (out):* None

*Available via:* EthIf.h

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

**8.3.9 EthIf\_UpdatePhysAddrFilter**

)

None

*Service name:* EthIf\_UpdatePhysAddrFilter

*Available via:* EthIf.h ⌋ () [SWS\_EthIf\_00134] ⌈

None

development error ETHIF\_E\_UNINIT.⌋()

35 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

The function shall be pre compile time configurable On/Off by the configuration

The function EthIf\_GetPortMacAddr shall return the switch and port index over which the given MAC-address is reachable. If multiple or no ports are possible, this API call will return E\_NOT\_OK. EthSwt\_GetPortMacAddr will be called for all Ethernet Switch

The function EthIf\_SetPhysAddrFilter shall forward the call to the respective Ethernet

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

PhysAddrPtr for being valid. If the check fails, the function shall raise the

const uint8\* MacAddrPtr, uint8\* SwitchIdxPtr, uint8\* PortIdxPtr

PortIdxPtr Pointer to the port index

*Description:* Obtains the port over which this MAC-address can be reached

*Parameters (in):* MacAddrPtr MAC-address for which a switch port is searched over which the

node with this MAC-address can be reached.

E\_NOT\_OK: an error occurred, e.g. multiple ports were found

<span id="page-34-0"></span>development error ETHIF\_E\_PARAM\_POINTER.⌋()

*Syntax:* Std\_ReturnType EthIf\_GetPortMacAddr(

*Parameters (out):* SwitchIdxPtr Pointer to the switch index

EthIf\_Init was previously called. If the check fails, the function shall raise the

⌋ () [SWS\_EthIf\_00140] ⌈

development error ETHIF\_E\_UNINIT.⌋()

Controller Driver.⌋()

[SWS\_EthIf\_00141] ⌈

[SWS\_EthIf\_00142] ⌈

[SWS\_EthIf\_00143] ⌈

**[SWS\_EthIf\_00190]** ⌈

*Service ID[hex]:* 0x28

*Parameters (inout):*

drivers.⌋()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* EthIf.h ⌋ () [SWS\_EthIf\_00191] ⌈

[SWS\_EthIf\_00192] ⌈

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

**8.3.10EthIf\_GetPortMacAddr**

*Service name:* EthIf\_GetPortMacAddr

)

None

parameter: EthIfGetPortMacAddrApi.⌋()

*Return value:* Std\_ReturnType E\_OK: success

36 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter MacAddrPtr, SwitchIdxPtr and PortIdxPtr for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_PARAM\_POINTER.⌋()

EthIf\_Init was previously called. If the check fails, the function shall raise the

[SWS\_EthIf\_00193] ⌈

[SWS\_EthIf\_00194] ⌈

<span id="page-35-0"></span>**8.3.11EthIf\_GetArlTable**

*Service name:* EthIf\_GetArlTable

)

*Reentrancy:* Non Reentrant

*Sync/Async:* Synchronous /Asynchronous

*Return value:* Std\_ReturnType E\_OK: success

NULL\_PTR in this case.

*Syntax:* Std\_ReturnType EthIf\_GetArlTable(

uint8 switchIdx,

uint16\* numberOfElements,

Eth\_MacVlanType\* arlTableListPointer

*Parameters (in):* switchIdx Index of the switch within the context of the Ethernet Switch Driver

the arlTable

*Description:* Obtains the address resolution table of a switch and copies the list into a user

The function EthIf\_GetArlTable shall return a list of structs with MAC-address, VLAN-

The function EthIf\_GetArlTable shall forward the call to function EthSwt\_GetArlTable

The function shall be pre compile time configurable On/Off by the configuration

the EthSwitch module.

numberOfElements In: Maximum number of elements which can be written into

arlTableListPointer Returns a pointer to the memory where the ARL table of

VLAN-ID and port shall be stored.

provided buffer. The function will copy all or numberOfElements into the output list. If input value of numberOfElements is 0 the function will not copy any data but only return the number of valid entries in the cache. arlTableListPointer may be

Out: Number of elements which are currently available in

the switch consisting of a list of structs with MAC-address,

E\_NOT\_OK: requested switchIdx is not valid or inactive

**[SWS\_EthIf\_00196]** ⌈

*Service ID[hex]:* 0x29

*Parameters (inout):*

⌋ ()

*Parameters (out):*

*Available via:* EthIf.h

ID and port for the indexed switch.⌋()

of the respective Ethernet Switch Driver.⌋()

[SWS\_EthIf\_00197] ⌈

[SWS\_EthIf\_00254] ⌈

[SWS\_EthIf\_00198] ⌈

[SWS\_EthIf\_00199] ⌈

parameter: EthIfGetArlTable.⌋()

development error ETHIF\_E\_UNINIT.⌋()

37 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter ArlTable for being valid. If the check fails, the function shall raise the development

NumberOfCtrlIdx in: maximum number of controllers in CtrlIdxListPtr, 0 to return

out: number of active controllers.

E\_NOT\_OK: failure

The optional EthIf\_GetCtrlIdxList API shall return only the NumberOfCtrlIdx which are

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the OUT

NumberOfCtrlIdx is greater 0x00. If the check fails, the function shall raise the

parameter CtrlIdxListPtr for being valid only if the the OUT parameter

*Description:* Returns the number and index of all active Ethernet controllers.

the number of controllers but without filling CtrlIdxListPtr.

EthIf\_Init was previously called. If the check fails, the function shall raise the

development error ETHIF\_E\_UNINIT.⌋()

<span id="page-36-0"></span>error ETHIF\_E\_PARAM\_POINTER.⌋()

*Service name:* EthIf\_GetCtrlIdxList

)

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

*Syntax:* Std\_ReturnType EthIf\_GetCtrlIdxList(

*Parameters (out):* CtrlIdxListPtr List of active controller indexes

*Return value:* Std\_ReturnType E\_OK: success

development error ETHIF\_E\_UNINIT.⌋ ()

<span id="page-36-1"></span>development error ETHIF\_E\_PARAM\_POINTER.⌋ ()

uint8\* NumberOfCtrlIdx, uint8\* CtrlIdxListPtr

[SWS\_EthIf\_00200] ⌈

**8.3.12EthIf\_GetCtrlIdxList**

**[SWS\_EthIf\_91053]** ⌈

*Service ID[hex]:* 0x44

*Parameters (in):* None

*Available via:* EthIf.h

[SWS\_EthIf\_00298]⌈

[SWS\_EthIf\_00299]⌈

[SWS\_EthIf\_00300]⌈

**8.3.13EthIf\_GetVlanId**

**[SWS\_EthIf\_91052]** ⌈

*Parameters (inout):*

⌋ ()

active.⌋ ()

38 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Parameters (out):* MeasurementDataPtr Reference to data buffer, where to copy

EthIf\_MeasurementIdxType MeasurementIdx,

MeasurementIdx Data index of measurement data

MeasurementResetNeeded Flag to trigger a reset of the measurement data

*Service name:* EthIf\_GetVlanId

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* EthIf.h

[SWS\_EthIf\_00301]⌈

[SWS\_EthIf\_00302]⌈

[SWS\_EthIf\_00303]⌈

**[SWS\_EthIf\_91011]** ⌈

*Service ID[hex]:* 0x45

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service ID[hex]:* 0x43

*Parameters (inout):*

⌋ ()

*Parameters (out):*

)

None

*Return value:* Std\_ReturnType E\_OK: success

development error ETHIF\_E\_UNINIT.⌋ ()

**8.3.14EthIf\_GetAndResetMeasurementData**

*Service name:* EthIf\_GetAndResetMeasurementData

<span id="page-37-0"></span>ETHIF\_E\_PARAM\_POINTER.⌋ ()

)

None

*Syntax:* Std\_ReturnType EthIf\_GetVlanId(

uint8 CtrlIdx, uint16\* VlanIdPtr

*Parameters (in):* CtrlIdx Index of the Ethernet controller within the context of the Ethernet

VlanIdPtr Pointer to store the VLAN identifier (VID) of the Ethernet

controller. 0 if the the Ethernet controller represents no virtual

Interface

*Description:* Returns the VLAN identifier of the requested Ethernet controller.

network (VLAN).

E\_NOT\_OK: failure

The optional EthIf\_GetVlanId API shall return the VlanId of the requested CtrlIdx.⌋ ()

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter VlanId for being valid. If the check fails, the function shall raise the development error

EthIf\_Init was previously called. If the check fails, the function shall raise the

*Syntax:* Std\_ReturnType EthIf\_GetAndResetMeasurementData(

boolean MeasurementResetNeeded, uint32\* MeasurementDataPtr

measurement data

E\_NOT\_OK: failed

all MeasurementIdx's at once is not supported. ETHIF\_MEAS\_ALL shall only be used to reset all MeasurementIdx's at once. A NULL\_PTR shall be provided for

*Return value:* Std\_ReturnType E\_OK: successful

MeasurementDataPtr in this case.

*Available via:* EthIf.h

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

⌋ ()

⌋ ()

*Description:* Allows to read and reset detailed measurement data for diagnostic purposes. Get

EthIf\_GetAndResetMeasurementData shall return measurement data for selected

For measurement index ETHIF\_MEAS\_DROP\_CRTLIDX the function shall return the number of all dropped datagrams, caused by invalid CrtlIdx/VLAN. If the VLAN is not enabled, all received VLAN tagged datagrams are invalid and shall be counted also.

The function shall return E\_NOT\_OK if the requested measurement index is not

The function shall reset all existing measurement data to 0, if

All measurement data which counts data shall not overrun.⌋ ()

parameter: EthIfGetAndResetMeasurementDataApi.⌋ ()

measurement data and filter the message.⌋ ()

MeasurementResetNeeded is true and measurement index is set to

39 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

The function shall accept NULL\_PTR. In this case the measurement data shall not be

The function shall be pre compile time configurable On/Off by the configuration

If the VLAN is not active the Ethernet Interface shall increment the corresponding

If development error detection is enabled: The function shall check that the service EthIf\_Init () was previously called. If the check fails, the function shall raise the

development error ETHIF\_E\_NOTINIT and return E\_NOT\_OK.⌋ ()

E\_NOT\_OK: Configuration could not be persistently stored

40 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Description:* Resets the configuration of the learned MAC/Port tables of a switch in a persistent

manner and will be used by e.g. CDD. The statically configured entries shall still

*Parameters (in):* SwitchIdx Index of the switch within the context of the Ethernet Switch

E\_NOT\_OK: configuration could not be persistently

Driver

resetted

<span id="page-39-0"></span>**8.3.15EthIf\_StoreConfiguration**

*Service name:* EthIf\_StoreConfiguration

)

*Reentrancy:* Non Reentrant

*Sync/Async:* Synchronous /Asynchronous

None

parameter: EthIfStoreConfigurationApi.⌋()

<span id="page-39-1"></span>development error ETHIF\_E\_UNINIT.⌋()

*Service name:* EthIf\_ResetConfiguration

)

*Reentrancy:* Non Reentrant

*Sync/Async:* Synchronous /Asynchronous

None

**8.3.16EthIf\_ResetConfiguration**

*Return value:* Std\_ReturnType E\_OK: success

*Syntax:* Std\_ReturnType EthIf\_StoreConfiguration( uint8 SwitchIdx

*Parameters (in):* SwitchIdx Index of the switch within the context of the Ethernet Switch

*Description:* Stores the configuration of the learned MAC/Port tables of a switch in a persistent

The function EthIf\_StoreConfiguration shall read a list of values of the switch.⌋()

The function shall be pre compile time configurable On/Off by the configuration

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the

*Syntax:* Std\_ReturnType EthIf\_ResetConfiguration( uint8 SwitchIdx

Std\_ReturnType E\_OK: success

Driver

manner and will be used by e.g. CDD.

**[SWS\_EthIf\_00214]** ⌈

*Service ID[hex]:* 0x2c

*Parameters (out):* None

*Available via:* EthIf.h

[SWS\_EthIf\_00215] ⌈

[SWS\_EthIf\_00216] ⌈

[SWS\_EthIf\_00217] ⌈

**[SWS\_EthIf\_00219]** ⌈

*Service ID[hex]:* 0x2d

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

*Parameters (inout):*

⌋ ()

41 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

remain.

parameter: EthIfResetConfigurationApi.⌋()

<span id="page-40-0"></span>development error ETHIF\_E\_UNINIT.⌋()

*Service name:* EthIf\_GetCurrentTime

)

None

development error ETHIF\_E\_UNINIT.⌋()

*Syntax:* Std\_ReturnType EthIf\_GetCurrentTime( uint8 CtrlIdx,

*Return value:* Std\_ReturnType E\_OK: successful

**8.3.17EthIf\_GetCurrentTime**

The function EthIf\_ResetConfiguration shall read a list of values of the switch.⌋()

The function shall be pre compile time configurable On/Off by the configuration

If development error detection is enabled: the function shall check that the service

Eth\_TimeStampQualType\* timeQualPtr, Eth\_TimeStampType\* timeStampPtr

*Parameters (out):* timeQualPtr quality of HW time stamp, e.g. based on current drift

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

EthIf\_Init was previously called. If the check fails, the function shall raise the

*Description:* Returns a time value out of the HW registers according to the capability of the HW.

E\_NOT\_OK: failed

Is the HW resolution is lower than the Eth\_TimeStampType resolution resp. range,

Important Note: EthIf\_GetCurrentTime may be called within an exclusive area.

*Parameters (in):* CtrlIdx Index of the addresses ETH controller.

timeStampPtr current time stamp

the remaining bits will be filled with 0.

EthIf\_Init was previously called. If the check fails, the function shall raise the

*Available via:* EthIf.h

[SWS\_EthIf\_00220] ⌈

[SWS\_EthIf\_00221] ⌈

[SWS\_EthIf\_00222] ⌈

**[SWS\_EthIf\_00154]** ⌈

*Service ID[hex]:* 0x22

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* EthIf.h

[SWS\_EthIf\_00155] ⌈

[SWS\_EthIf\_00156] ⌈

[SWS\_EthIf\_00157] ⌈

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

⌋ ()

42 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

If development error detection is enabled: the function shall check the parameter timeQualPtr and timeStampPtr for being valid. If the check fails, the function shall

The function shall be pre compile time configurable On/Off by the configuration

raise the development error ETHIF\_E\_PARAM\_POINTER.⌋()

[SWS\_EthIf\_00158] ⌈

**[SWS\_EthIf\_00160]** ⌈

*Service ID[hex]:* 0x23

*Parameters (out):* None *Return value:* None

*Available via:* EthIf.h

[SWS\_EthIf\_00161] ⌈

[SWS\_EthIf\_00162] ⌈

[SWS\_EthIf\_00164] ⌈

**[SWS\_EthIf\_00166]** ⌈

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

<span id="page-41-0"></span>parameter: EthIfGlobalTimeSupport.⌋()

**8.3.18EthIf\_EnableEgressTimeStamp**

)

None

development error ETHIF\_E\_UNINIT.⌋()

<span id="page-41-1"></span>parameter: EthIfGlobalTimeSupport.⌋()

**8.3.19EthIf\_GetEgressTimeStamp**

*Service name:* EthIf\_GetEgressTimeStamp

*Syntax:* Std\_ReturnType EthIf\_GetEgressTimeStamp(

*Service name:* EthIf\_EnableEgressTimeStamp

*Syntax:* void EthIf\_EnableEgressTimeStamp( uint8 CtrlIdx,

stamping

Eth\_BufIdxType BufIdx

CtrlIdx Index of the addresses ETH controller.

*Description:* Activates egress time stamping on a dedicated message object.

BufIdx Index of the message buffer, where Application expects egress time

Some HW does store once the egress time stamp marker and some HW needs it always before transmission. There will be no "disable" functionality, due to the fact,

that the message type is always "time stamped" by network design.

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

The function shall be pre compile time configurable On/Off by the configuration

EthIf\_Init was previously called. If the check fails, the function shall raise the

43 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Eth\_TimeStampQualType\* timeQualPtr, Eth\_TimeStampType\* timeStampPtr

uint8 CtrlIdx,

)

None

development error ETHIF\_E\_UNINIT.⌋()

<span id="page-42-0"></span>parameter: EthIfGlobalTimeSupport.⌋()

**8.3.20EthIf\_GetIngressTimeStamp**

)

*Service name:* EthIf\_GetIngressTimeStamp

*Return value:* Std\_ReturnType E\_OK: success

*Service ID[hex]:* 0x24

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* EthIf.h

[SWS\_EthIf\_00167] ⌈

[SWS\_EthIf\_00168] ⌈

[SWS\_EthIf\_00169] ⌈

[SWS\_EthIf\_00170] ⌈

**[SWS\_EthIf\_00172]** ⌈

*Service ID[hex]:* 0x25

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

Eth\_BufIdxType BufIdx,

Eth\_TimeStampQualType\* timeQualPtr, Eth\_TimeStampType\* timeStampPtr

CtrlIdx Index of the address ETH controller.

egress time stamping

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter timeQualPtr and timeStampPtr for being valid. If the check fails, the function shall

The function shall be pre compile time configurable On/Off by the configuration

const Eth\_DataType\* DataPtr,

raise the development error ETHIF\_E\_PARAM\_POINTER.⌋()

*Syntax:* Std\_ReturnType EthIf\_GetIngressTimeStamp( uint8 CtrlIdx,

EthIf\_Init was previously called. If the check fails, the function shall raise the

*Parameters (out):* timeQualPtr quality of HW time stamp, e.g. based on current drift

*Description:* Reads back the egress time stamp on a dedicated message object. It must be called within the TxConfirmation() function.

timeStampPtr current time stamp

BufIdx Index of the message buffer, where the Upper Layer expects

E\_NOT\_OK: failed to read time stamp.

44 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

CtrlIdx Index of the addresses ETH controller.

time stamping

*Parameters (out):* timeQualPtr quality of HW time stamp, e.g. based on current drift

*Description:* Reads back the ingress time stamp on a dedicated message object. It must be called within the RxIndication() function.

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter DataPtr, timeQualPtr and timeStampPtr for being valid. If the check fails, the function

The function shall be pre compile time configurable On/Off by the configuration

*Syntax:* Std\_ReturnType EthIf\_SwitchPortGroupRequestMode(

EthTrcv\_ModeType PortMode

Interface

EthIf\_SwitchPortGroupIdxType PortGroupIdx,

PortGroupIdx Index of the port group within the context of the Ethernet

ETHTRCV\_MODE\_ACTIVE: enable the port group

E\_NOT\_OK: port group mode could not be changed

PortMode ETHTRCV\_MODE\_DOWN: disable the port group

shall raise the development error ETHIF\_E\_PARAM\_POINTER.⌋()

EthIf\_Init was previously called. If the check fails, the function shall raise the

timeStampPtr current time stamp

DataPtr Pointer to the message buffer, where Application expects ingress

E\_NOT\_OK: failed to read time stamp.

*Parameters (in):*

*Available via:* EthIf.h

[SWS\_EthIf\_00173] ⌈

[SWS\_EthIf\_00174] ⌈

[SWS\_EthIf\_00175] ⌈

[SWS\_EthIf\_00176] ⌈

**[SWS\_EthIf\_91102]** ⌈

*Service ID[hex]:* 0x06

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

None

development error ETHIF\_E\_UNINIT.⌋()

<span id="page-43-0"></span>parameter: EthIfGlobalTimeSupport.⌋()

)

None

*Return value:* Std\_ReturnType E\_OK: success

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

**8.3.21EthIf\_SwitchPortGroupRequestMode**

*Service name:* EthIf\_SwitchPortGroupRequestMode

*Return value:* Std\_ReturnType E\_OK: success

*Parameters (inout):*

⌋ ()

*Description:* Request a mode for the EthIfSwtPortGroup. The call shall be forwarded to EthSwt

If EthIf\_SwitchPortGroupRequestMode is called with ETHTRCV\_MODE\_DOWN EthIf shall start a timer with EthIfSwitchOffPortTimedelay for all ports of the respective EthIf\_SwitchPortGroup if the mode ETHTRCV\_MODE\_DOWN has been requested

If the timer to switch off ports (see SWS\_EthIf\_00270) elapses for a port, EthIf shall call EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_DOWN and EthSwt\_SetSwitchPortMode with ETHTRCV\_MODE\_DOWN for the corresponding

Rationale: "Delaying with EthIfSwitchOffPortTimedelay is needed to ensure that if port is connected to an ECU without switch this ECU has shut down its transceiver and if port is connected to a port of a further switch that this port is shutdown at a

EthIfSwitchPortGroups are only disabled if all prior activation requests have been

If EthIf\_SwitchPortGroupRequestMode is called with ETHTRCV\_MODE\_ACTIVE, EthIf shall forward the call to function EthSwt\_SetSwitchPortMode for all EthSwtPorts of the respective EthIfSwitchPortGroup if the requested mode and the current mode

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check that the provided

EthIfController. If the check fails, the function shall raise the development error

EthIf\_Init was previously called. If the check fails, the function shall raise the

development error ETHIF\_E\_UNINIT and return E\_NOT\_OK.⌋ ()

ETHIF\_E\_INV\_PORT\_GROUP\_IDX and return E\_NOT\_OK.⌋ ()

EthIfController is incidentally called by BswM

parameter PortGroupIdx addresses a port group not referenced by any

Rationale: Avoid that a EthIfSwitchPortGroup which shall be controlled by

Rationale: The implementation has to ensure that EthSwtPorts within

withdrawn. This could be realized e.g. by a counter mechanism.

for all EthIfSwitchPortGroups referencing the port and the current mode is

group.

*Available via:* EthIf.h

ETHTRCV\_MODE\_ACTIVE.⌋ ()

[SWS\_EthIf\_00270]⌈

[SWS\_EthIf\_00271]⌈

EthSwtPort.⌋ ()

similar point in time.

[SWS\_EthIf\_00272]⌈

are different.⌋ ()

[SWS\_EthIf\_00273]⌈

[SWS\_EthIf\_00274]⌈

⌋ ()

by calling EthSwt\_SetSwitchPortMode for all EthSwtPorts referenced by the port

45 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

E\_NOT\_OK: port mode could not be started

46 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-45-0"></span>**8.3.22EthIf\_StartAllPorts**

*Service name:* EthIf\_StartAllPorts

*Sync/Async:* Asynchronous *Reentrancy:* Reentrant *Parameters (in):* None

)

None

EthIf\_SwitchPortGroupRequestMode⌋ ()

*Syntax:* Std\_ReturnType EthIf\_StartAllPorts(

void

*Return value:* Std\_ReturnType E\_OK: success

If EthIf\_StartAllPorts is called, EthIf shall call EthSwt\_SetSwitchPortMode with

ETHTRCV\_LINK\_STATE\_ACTIVE for all ports which are not in a port group

referenced by EthIfController and start a timer with EthIfPortStartupActiveTime for all

If the timer to switch off all ports (see SWS\_EthIf\_00275) elapses, EthIf shall call

EthSwt\_SetSwitchPortMode with ETHTRCV\_MODE\_DOWN for all EthSwtPorts

Rationale: "Delaying with EthIfPortStartupActiveTime is needed to ensure that NM messages with PNC information are received and the requested PNCs are activated.

Note: EthIf\_StartAllPorts could be called in context of BswM\_EcuM\_CurrentWakeup. After a wakeup occurred on the wakeup line all EthIfPortGroups shall be activated to enable communication stack to receive NM messages (PNC information). With this it

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the

EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_DOWN and

which are not requested with ETHTRCV\_MODE\_ACTIVE via

is possible to start the EthIfSwitchPortGroups without starting a PNC.

<span id="page-45-1"></span>development error ETHIF\_E\_UNINIT and return E\_NOT\_OK.⌋ ()

ETHTRCV\_MODE\_ACTIVE and EthSwt\_PortLinkStateRequest with

*Description:* Request to start all configured ports

**[SWS\_EthIf\_91103]** ⌈

*Service ID[hex]:* 0x07

*Parameters (out):* None

*Available via:* EthIf.h

[SWS\_EthIf\_00275]⌈

these ports.⌋ ()

[SWS\_EthIf\_00276]⌈

[SWS\_EthIf\_00277]⌈

**[SWS\_EthIf\_91003]** ⌈

**8.3.23EthIf\_SetSwitchMgmtInfo**

*Service name:* EthIf\_SetSwitchMgmtInfo

*Parameters (inout):*

⌋ ()

E\_NOT\_OK: Setting of management infos failed

47 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Syntax:* Std\_ReturnType EthIf\_SetSwitchMgmtInfo( uint8 CtrlIdx,

)

None

parameter: EthIfSwitchManagementSupport.⌋ ()

*Service ID[hex]:* 0x38

*Parameters (out):* None

*Available via:* EthIf.h

⌋ (SRS\_Eth\_00125) [SWS\_EthIf\_00279]⌈

[SWS\_EthIf\_00280]⌈

[SWS\_EthIf\_00281]⌈

CtrlIdx for being valid.

[SWS\_EthIf\_00282]⌈

BufIdx for being valid.

[SWS\_EthIf\_00283]⌈

ETHIF\_E\_INV\_PARAM.⌋()

MgmtInfoPtr for being valid.

ETHIF\_E\_PARAM\_POINTER.⌋()

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

()

EthIf\_Init() was previously called.

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

Eth\_BufIdxType BufIdx,

EthSwt\_MgmtInfoType\* MgmtInfoPtr

BufIdx Ethernet Tx Buffer index

*Return value:* Std\_ReturnType E\_OK: Management infos successfully set

*Description:* Provides additional management information along to an Ethernet frame that

The function shall be pre compile time configurable ON/OFF by the configuration

If development error detection is enabled: the function shall check that the service

If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT.⌋

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

If the check fails, the function shall raise the development error

If the check fails, the function shall raise the development error

If the check fails, the function shall raise the development error

CtrlIdx Index of an Ethernet Interface controller

MgmtInfoPtr Pointer to the management information

requires special treatment within the Switch. It has to be called between EthIf\_ProvideTxBuffer() and EthIf\_Transmit() of the related frame.

48 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-47-0"></span>**8.3.24EthIf\_GetRxMgmtObject**

*Service name:* EthIf\_GetRxMgmtObject

)

None

*Return value:* Std\_ReturnType E\_OK: success

*Syntax:* Std\_ReturnType EthIf\_GetRxMgmtObject( uint8 CtrlIdx,

Eth\_DataType\* DataPtr,

*Parameters (in):* CtrlIdx Index of an Ethernet Interface controller DataPtr Ethernet data pointer

*Parameters (out):* \*\*MgmtObjectPtr MgmtObjectPtr Pointer to the management object

*Description:* Request the MgmtObject of the (in this context) unique DataPtr.

*Syntax:* Std\_ReturnType EthIf\_GetTxMgmtObject( uint8 CtrlIdx,

Eth\_BufIdxType BufIdx,

*Parameters (in):* CtrlIdx Index of an Ethernet Interface controller BufIdx Ethernet Rx Buffer index

*Description:* Request the MgmtObject of the (in this context) unique BufIdx.

*Parameters (out):* \*\*MgmtObjectPtr Pointer to the management object

EthSwt\_MgmtObjectType \*\*MgmtObjectPtr

EthSwt\_MgmtObjectType \*\*MgmtObjectPtr

E\_NOT\_OK: management object could not be obtained

E\_NOT\_OK: management object could not be obtained

**[SWS\_EthIf\_91105]** ⌈

*Service ID[hex]:* 0x47

*Parameters (inout):*

<span id="page-47-1"></span>⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* EthIf.h

**[SWS\_EthIf\_91106]** ⌈

*Service ID[hex]:* 0x48

*Parameters (inout):*

<span id="page-47-2"></span>⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* EthIf.h

**[SWS\_EthIf\_91007]** ⌈

**8.3.25EthIf\_GetTxMgmtObject**

*Service name:* EthIf\_GetTxMgmtObject

)

None

*Return value:* Std\_ReturnType E\_OK: success

**8.3.26EthIf\_SwitchEnableTimeStamping**

*Service name:* EthIf\_SwitchEnableTimeStamping

49 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Syntax:* Std\_ReturnType EthIf\_SwitchEnableTimeStamping(

Eth\_BufIdxType BufIdx,

Interface

failed

If EthIf\_SwitchEnableTimeStamping is called, the EthIf shall call EthSwt\_PortEnableTimeStamp for every port in the group.⌋ ()

If the check fails, the function shall raise the development error

If the check fails, the function shall raise the development error

time stamping

EthSwt\_MgmtInfoType\* MgmtInfo

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

BufIdx Index of the message buffer, where Application expects egress

E\_NOT\_OK: Enabling of time stamping on egress has been

Std\_ReturnType E\_OK: Time stamping on egress successfully enabled

*Description:* Activates egress time stamping on a dedicated message object, addressed by

The function shall be pre compile time configurable ON/OFF by the configuration

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT.⌋ ()

uint8 CtrlIdx,

)

None

parameter: EthIfGlobalTimeSupport.⌋ ()

Eth\_Init() was previously called.

ETHIF\_E\_INV\_CTRL\_IDX.⌋ ()

*Parameters (out):* MgmtInfo Management information

CtrlIdx and BufIdx.

*Service ID[hex]:* 0x39

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* EthIf.h

⌋ (SRS\_Eth\_00125)

[SWS\_EthIf\_00387]⌈

[SWS\_EthIf\_00285]⌈

[SWS\_EthIf\_00286]⌈

[SWS\_EthIf\_00287]⌈

CtrlIdx for being valid.

[SWS\_EthIf\_00288]⌈

BufIdx for being valid.

[SWS\_EthIf\_00289]⌈

BufIdx for being valid.

ETHIF\_E\_INV\_PARAM.⌋ ()

50 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

If the check fails, the function shall raise the development error

If the check fails, the function shall raise the development error

*Syntax:* Std\_ReturnType EthIf\_VerifyConfig( uint8 SwitchIdx, boolean\* Result

If development error detection is enabled: the function shall check the parameter

*Parameters (in):* SwitchIdx Index of the switch within the context of the Ethernet Switch

FALSE: configuraton values found corrupted

Configuration depending on the HW-Architecture, HW-capability and the intended

E\_NOT\_OK: Configuration verification not succeeded.

*Parameters (out):* Result Result of verification, TRUE: configureation verified ok,

*Description:* Forwarded to EthSwt\_VerifyConfig. EthSwt\_VerifyConfig verifies the Switch

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT.⌋ (SRS\_BSW\_00101)(SRS\_BSW\_00369)

The function shall be compile time configurable On/Off by the configuration

*Syntax:* Std\_ReturnType EthIf\_SetForwardingMode( uint8 SwitchIdx, boolean mode

Driver

*Return value:* Std\_ReturnType E\_OK: Configuration verificaton succeeded,

accuracy of this verification.

ETHIF\_E\_INV\_PARAM.⌋ ()

<span id="page-49-0"></span>ETHIF\_E\_INV\_PARAM.⌋ ()

**8.3.27EthIf\_VerifyConfig**

*Service name:* EthIf\_VerifyConfig

)

None

**[SWS\_EthIf\_91012]** ⌈

*Service ID[hex]:* 0x40

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* EthIf.h

[SWS\_EthIf\_00304]⌈

[SWS\_EthIf\_00305]⌈

**[SWS\_EthIf\_91013]** ⌈

parameter: EthIfVerifyConfigApi.⌋ ()

<span id="page-49-1"></span>**8.3.28EthIf\_SetForwardingMode**

*Service name:* EthIf\_SetForwardingMode

)

[SWS\_EthIf\_00290]⌈

BufIdx for being valid.

SwitchIdx Index of the switch within the context of the Ethernet Switch

E\_NOT\_OK: stopping of frame forwarding not succeeded.

mode True Forwarding enabled, False Forwarding disabled

Driver

*Return value:* Std\_ReturnType E\_OK: stopping of frame forwarding succeeded,

*Description:* Verifies the Switch Configuration. If Configuration is not valid, Switch is

If development error detection is enabled: the function shall check that the service

EthIf\_SignalQualityResultType\* ResultPtr

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT.⌋ (SRS\_BSW\_00101)(SRS\_BSW\_00369)

The function shall be compile time configurable On/Off by the configuration

*Syntax:* Std\_ReturnType EthIf\_GetTrcvSignalQuality( uint8 TrcvIdx,

*Reentrancy:* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Interface

stored. *Return value:* Std\_ReturnType E\_OK: The signal quality retrieved successfully

*Description:* Retrieves the signal quality of the link of the given Ethernet transceiver

The function EthIf\_GetTrcvSignalQuality shall forward the call to function

*Parameters (in):* TrcvIdx Index of the transceiver within the context of the Ethernet

*Parameters (out):* ResultPtr Pointer to the memory where the signal quality in percent shall be

E\_NOT\_OK: The signal quality not retrieved successfully

51 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

EthTrcv\_GetTrcvSignalQuality of the corresponding Ethernet Transceiver Driver

*Service ID[hex]:* 0x41

*Parameters (out):* None

*Available via:* EthIf.h

[SWS\_EthIf\_00306]⌈

[SWS\_EthIf\_00307]⌈

**[SWS\_EthIf\_91056]** ⌈

*Service ID[hex]:* 0

*Parameters (inout):*

⌋ ()

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

None

reconfigured.

<span id="page-50-0"></span>parameter: EthIfSetForwardingModeApi.⌋ ()

**8.3.29EthIf\_GetTrcvSignalQuality**

)

None

*Sync/Async:* Synchronous

*Available via:* EthIf.h

[SWS\_EthIf\_00391]⌈

(TrcvIdx).⌋ ()

*Service name:* EthIf\_GetTrcvSignalQuality

52 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋

If development error detection is enabled: the function shall check the parameter ResultPtr for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.

*Syntax:* Std\_ReturnType EthIf\_GetSwitchPortSignalQuality(

Non reentrant for the same SwitchPortIdx.

Interface

be stored. *Return value:* Std\_ReturnType E\_OK: The signal quality retrieved successfully

*Description:* Retrieves the signal quality of the link of the given Ethernet switch port

The function EthIf\_GetSwitchPortSignalQuality shall forward the call to function EthSwt\_GetPortSignalQuality of the corresponding Ethernet Switch Driver

EthIf\_SignalQualityResultType\* ResultPtr

*Reentrancy:* Reentrant for different Ethernet switch indexes and Ethernet Switch port indexes.

Ethernet Interface

*Parameters (out):* ResultPtr Pointer to the memory where the signal quality in percent shall

SwitchIdx Index of the Ethernet switch within the context of the Ethernet

E\_NOT\_OK: The signal quality not retrieved successfully

SwitchPortIdx Index of the Ethernet switch port within the context of the

uint8 SwitchIdx, uint8 SwitchPortIdx,

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

[SWS\_EthIf\_00392] ⌈

E\_NOT\_OK.⌋ ()

()

<span id="page-51-0"></span>⌋ ()

[SWS\_EthIf\_00393]⌈

[SWS\_EthIf\_00394]⌈

**[SWS\_EthIf\_91058]** ⌈

*Service ID[hex]:* 0

*Parameters (in):*

*Parameters (inout):*

⌋ ()

**8.3.30EthIf\_GetSwitchPortSignalQuality**

)

None

*Sync/Async:* Synchronous

*Available via:* EthIf.h

[SWS\_EthIf\_00395]⌈

(SwitchIdx).⌋ ()

*Service name:* EthIf\_GetSwitchPortSignalQuality

53 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter SwitchIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_SWT\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋ ()

If development error detection is enabled: the function shall check the parameter ResultPtr for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.

*Syntax:* Std\_ReturnType EthIf\_ClearTrcvSignalQuality(

*Reentrancy:* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Interface

*Return value:* Std\_ReturnType E\_OK: The signal quality cleared successfully

*Parameters (in):* TrcvIdx Index of the transceiver within the context of the Ethernet

*Description:* Clear the stored signal quality of the link of the given Ethernet transceiver

The function EthIf\_ClearTrcvSignalQuality shall forward the call to function

EthTrcv\_ClearSignalQuality of the corresponding Ethernet Switch Driver (TrcvIdx).⌋

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

E\_NOT\_OK: The signal quality cleared not successfully

uint8 TrcvIdx

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

[SWS\_EthIf\_00396]⌈

E\_NOT\_OK.⌋ ()

[SWS\_EthIf\_00397]⌈

[SWS\_EthIf\_00399]⌈

**[SWS\_EthIf\_91059]** ⌈

*Service ID[hex]:* 0

*Parameters (out):* None

*Available via:* EthIf.h

[SWS\_EthIf\_00400]⌈

[SWS\_EthIf\_00401]⌈

E\_NOT\_OK.⌋ ()

[SWS\_EthIf\_00402]⌈

*Parameters (inout):*

⌋ ()

()

**8.3.31EthIf\_ClearTrcvSignalQuality**

)

None

*Sync/Async:* Synchronous

*Service name:* EthIf\_ClearTrcvSignalQuality

<span id="page-52-0"></span>⌋ ()

54 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

If development error detection is enabled: the function shall check the parameter SwitchIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋

*Syntax:* Std\_ReturnType EthIf\_ClearSwitchPortSignalQuality(

Non reentrant for the same SwitchPortIdx.

Interface

*Return value:* Std\_ReturnType E\_OK: The signal quality cleared successfully

The function EthIf\_ClearTrcvSignalQuality shall forward the call to function

EthSwt\_ClearSignalQuality of the corresponding Ethernet Switch Driver (TrcvIdx).⌋

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter SwitchIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_SWT\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋ ()

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

*Description:* Clear the stored signal quality of the link of the given Ethernet switch port

*Reentrancy:* Reentrant for different Ethernet switch indexes and Ethernet Switch port indexes.

Ethernet Interface

SwitchIdx Index of the Ethernet switch within the context of the Ethernet

E\_NOT\_OK: The signal quality cleared not successfully

SwitchPortIdx Index of the Ethernet switch port within the context of the

uint8 SwitchIdx, uint8 SwitchPortIdx

**8.3.32EthIf\_ClearSwitchPortSignalQuality**

)

None

*Sync/Async:* Synchronous

*Service name:* EthIf\_ClearSwitchPortSignalQuality

**[SWS\_EthIf\_91060]** ⌈

*Service ID[hex]:* 0

*Parameters (in):*

*Parameters (out):* None

*Available via:* EthIf.h

[SWS\_EthIf\_00404]⌈

[SWS\_EthIf\_00405]⌈

E\_NOT\_OK.⌋ ()

[SWS\_EthIf\_00406]⌈

**[SWS\_EthIf\_91016]** ⌈

<span id="page-53-1"></span>**8.3.33EthIf\_SetPhyTestMode**

*Service name:* EthIf\_SetPhyTestMode

*Parameters (inout):*

⌋ ()

()

<span id="page-53-0"></span>()

55 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

TrcvIdx Index of the transceiver within the context of the Ethernet

*Syntax:* Std\_ReturnType EthIf\_SetPhyTestMode( uint8 TrcvIdx,

)

None

*Description:* Activates a given test mode.

*Service ID[hex]:* 0x17

*Parameters (out):* None

*Available via:* EthIf.h

(EthIfTransceiverIdx).⌋ ()

⌋ (SRS\_Eth\_00117)

[SWS\_EthIf\_00324]⌈

[SWS\_EthIf\_00325]⌈

E\_NOT\_OK.⌋ ()

<span id="page-54-0"></span>()

[SWS\_EthIf\_00326]⌈

**[SWS\_EthIf\_91018]** ⌈

*Service ID[hex]:* 0x12

*Parameters (in):*

*Sync/Async:* Synchronous

**8.3.34EthIf\_SetPhyLoopbackMode**

)

*Service name:* EthIf\_SetPhyLoopbackMode

*Syntax:* Std\_ReturnType EthIf\_SetPhyLoopbackMode( uint8 TrcvIdx,

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous

EthTrcv\_PhyTestModeType Mode

*Reentrancy:* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Interface Mode Test mode to be activated

*Return value:* Std\_ReturnType E\_OK: The request has been accepted

The function EthIf\_SetPhyTestMode shall forward the call to function

EthTrcv\_SetPhyTestMode of the corresponding Ethernet Transceiver Driver

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋

EthTrcv\_PhyLoopbackModeType Mode

*Reentrancy:* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Interface Mode Loopback mode to be activated

TrcvIdx Index of the transceiver within the context of the Ethernet

E\_NOT\_OK: The request has not been accepted.

E\_NOT\_OK: The request has not been accepted.

56 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Parameters (inout):*

*Parameters (out):* None

*Available via:* EthIf.h

(EthIfTransceiverIdx).⌋ ()

⌋ (SRS\_Eth\_00117)

[SWS\_EthIf\_00327]⌈

[SWS\_EthIf\_00328]⌈

E\_NOT\_OK.⌋ ()

<span id="page-55-0"></span>()

[SWS\_EthIf\_00329]⌈

**8.3.35EthIf\_SetPhyTxMode**

*Service name:* EthIf\_SetPhyTxMode

)

None

*Description:* Activates a given transmission mode.

*Syntax:* Std\_ReturnType EthIf\_SetPhyTxMode( uint8 TrcvIdx,

EthTrcv\_PhyTxModeType Mode

*Reentrancy:* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Mode Transmission mode to be activated

Interface

*Return value:* Std\_ReturnType E\_OK: The request has been accepted

TrcvIdx Index of the transceiver within the context of the Ethernet

E\_NOT\_OK: The request has not been accepted

**[SWS\_EthIf\_91005]** ⌈

*Service ID[hex]:* 0x13

*Parameters (out):* None

*Available via:* EthIf.h

⌋ (SRS\_Eth\_00117)

[SWS\_EthIf\_00388]⌈

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous

None

*Description:* Activates a given loopback mode.

*Return value:* Std\_ReturnType E\_OK: The request has been accepted

The function EthIf\_SetPhyLoopbackMode shall forward the call to function

EthTrcv\_SetPhyLoopbackMode of the corresponding Ethernet Transceiver Driver

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

57 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

The function EthIf\_SetPhyTxMode shall forward the call to function

(EthIfTransceiverIdx).⌋ ()

[SWS\_EthIf\_00389]⌈

E\_NOT\_OK.⌋ ()

<span id="page-56-0"></span>()

[SWS\_EthIf\_00390]⌈

**[SWS\_EthIf\_91014]** ⌈

*Service ID[hex]:* 0x14

*Parameters (inout):*

*Sync/Async:* Synchronous

*Available via:* EthIf.h

Driver (EthIfTransceiverIdx).⌋ ()

⌋ (SRS\_Eth\_00117)

[SWS\_EthIf\_00330]⌈

[SWS\_EthIf\_00331]⌈

E\_NOT\_OK.⌋ ()

**8.3.36EthIf\_GetCableDiagnosticsResult**

)

None

*Service name:* EthIf\_GetCableDiagnosticsResult

EthTrcv\_SetPhyTxMode of the corresponding Ethernet Transceiver Driver

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋

*Syntax:* Std\_ReturnType EthIf\_GetCableDiagnosticsResult(

*Reentrancy:* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Interface

stored *Return value:* Std\_ReturnType E\_OK: The request has been accepted

*Description:* Retrieves the cable diagnostics result of a given transceiver.

*Parameters (in):* TrcvIdx Index of the transceiver within the context of the Ethernet

The function EthIf\_GetCableDiagnosticsResult shall forward the call to function EthTrcv\_GetCableDiagnosticsResult of the corresponding Ethernet Transceiver

EthTrcv\_CableDiagResultType\* ResultPtr

*Parameters (out):* ResultPtr Pointer to the location where the cable diagnostics result shall be

E\_NOT\_OK: The request has not been accepted

uint8 TrcvIdx,

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

58 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋

If development error detection is enabled: the function shall check the parameter ResultPtr for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.

[SWS\_EthIf\_00332]⌈

[SWS\_EthIf\_00333]⌈

<span id="page-57-0"></span>**8.3.37EthIf\_GetPhyIdentifier**

*Service name:* EthIf\_GetPhyIdentifier

)

None

*Syntax:* Std\_ReturnType EthIf\_GetPhyIdentifier( uint8 TrcvIdx,

> uint32\* OrgUniqueIdPtr, uint8\* ModelNrPtr, uint8\* RevisionNrPtr

*Reentrancy:* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Interface

*Parameters (in):* TrcvIdx Index of the transceiver within the context of the Ethernet

shall be stored.

stored.

*Return value:* Std\_ReturnType E\_OK: The request has been accepted

The function EthIf\_GetPhyIdentifier shall forward the call to function

EthTrcv\_GetPhyIdentifier of the corresponding Ethernet Transceiver Driver

chapter 22.2.4.3.1 PHY Identifer.

Identifier shall be stored.

*Description:* Obtains the PHY identifier of the Ethernet Interface according to IEEE 802.3-2015

OrgUniqueIdPtr Pointer to the memory where the Organizationally Unique

RevisionNrPtr Pointer to the memory where the Revision Number shall be

ModelNrPtr Pointer to the memory where the Manufacturer's Model Number

E\_NOT\_OK: The request has not been accepted

**[SWS\_EthIf\_91020]** ⌈

*Service ID[hex]:* 0x15

*Parameters (inout):*

*Parameters (out):*

*Available via:* EthIf.h

(EthIfTransceiverIdx).⌋ ()

⌋ (SRS\_Eth\_00117)

[SWS\_EthIf\_00334]⌈

[SWS\_EthIf\_00335]⌈

*Sync/Async:* Synchronous

()

⌋ ()

59 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

Ethernet Interface

RxParamIds IDs of the Parameters to read NumParams Number of Parameters

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋

If development error detection is enabled: the function shall check the parameter OrgUniqueIdPtr for being valid. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter ModelNrPtr for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.

If development error detection is enabled: the function shall check the parameter

development error ETHIF\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

const WEth\_BufWRxParamIdType\* RxParamIds,

CtrlIdx Index of the Ethernet controller within the context of the

RevisionNrPtr for being valid. If the check fails, the function shall raise the

development error ETHIF\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

E\_NOT\_OK.⌋ ()

()

⌋ ()

[SWS\_EthIf\_00336]⌈

[SWS\_EthIf\_00337]⌈

E\_NOT\_OK.⌋ ()

[SWS\_EthIf\_00338]⌈

[SWS\_EthIf\_00339]⌈

E\_NOT\_OK.⌋ ()

**[SWS\_EthIf\_91002]** ⌈

*Service ID[hex]:* 0x32

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

<span id="page-58-0"></span>**8.3.38EthIf\_GetBufWRxParams**

*Service name:* EthIf\_GetBufWRxParams

)

None

*Syntax:* Std\_ReturnType EthIf\_GetBufWRxParams( uint8 CtrlIdx,

> uint32\* ParamValues, uint8 NumParams

*Parameters (out):* ParamValues Values of the Parameters requested

E\_NOT\_OK: failed reading parameters

packet. For example, this could be RSSI or Channel belonging to one single

*Description:* Read out values related to the receive direction of the transceiver for a received

WEth\_GetBufWRxParams of the respective Wireless Ethernet Controller Driver.⌋ ()

The function shall be pre compile time configurable On/Off by the configuration

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

ETHIF\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋ ()

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

RxParamIds for being valid. If the check fails, the function shall raise the

ParamValues for being valid. If the check fails, the function shall raise the

<span id="page-59-0"></span>Note: The function requires previous reception (EthIf\_RxIndication).

uint32\* ParamValues, uint8 NumParams

*Syntax:* Std\_ReturnType EthIf\_GetBufWTxParams( uint8 CtrlIdx,

development error ETHIF\_E\_PARAM\_POINTER.⌋ ()

development error ETHIF\_E\_PARAM\_POINTER.⌋ ()

EthIf\_Init was previously called. If the check fails, the function shall raise the

The function EthIf\_GetBufWRxParams shall forward the call to function

60 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

const WEth\_BufWTxParamIdType\* TxParamIds,

*Return value:* Std\_ReturnType E\_OK: success

packet.

parameter: EthIfEnableWEthApi.⌋ ()

development error ETHIF\_E\_UNINIT.⌋ ()

*Available via:* EthIf.h

[SWS\_EthIf\_00341]⌈

[SWS\_EthIf\_00342]⌈

[SWS\_EthIf\_00343]⌈

[SWS\_EthIf\_00344]⌈

[SWS\_EthIf\_00345]⌈

[SWS\_EthIf\_00346]⌈

**[SWS\_EthIf\_91054]** ⌈

*Service ID[hex]:* 0x31

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.39EthIf\_GetBufWTxParams**

*Service name:* EthIf\_GetBufWTxParams

)

⌋ ()

CtrlIdx Index of the Ethernet controller within the context of the

E\_NOT\_OK: failed reading parameters

transmitted packet. For example, this could be transaction ID belonging to one

Ethernet Interface TxParamIds IDs of the Parameter that are requested NumParams Number of Parameters that are requested

*Parameters (out):* ParamValues Values of the Parameters requested

*Description:* Read out values related to the transmit direction of the transceiver for a

WEth\_GetBufWTxParams of the respective Wireless Ethernet Controller Driver.⌋ ()

The function shall be pre compile time configurable On/Off by the configuration

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

ETHIF\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋ ()

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

TxParamIds for being valid. If the check fails, the function shall raise the

ParamValues for being valid. If the check fails, the function shall raise the

<span id="page-60-0"></span>Note: The function requires previous transmission (EthIf\_Transmit).

*Syntax:* Std\_ReturnType EthIf\_SetBufWTxParams(

development error ETHIF\_E\_PARAM\_POINTER.⌋ ()

development error ETHIF\_E\_PARAM\_POINTER.⌋ ()

EthIf\_Init was previously called. If the check fails, the function shall raise the

The function EthIf\_GetBufWTxParams shall forward the call to function

61 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Parameters (in):*

*Available via:* EthIf.h

[SWS\_EthIf\_00347]⌈

[SWS\_EthIf\_00348]⌈

[SWS\_EthIf\_00349]⌈

[SWS\_EthIf\_00350]⌈

[SWS\_EthIf\_00351]⌈

[SWS\_EthIf\_00352]⌈

**[SWS\_EthIf\_91017]** ⌈

**8.3.40EthIf\_SetBufWTxParams**

*Service name:* EthIf\_SetBufWTxParams

parameter: EthIfEnableWEthApi.⌋ ()

development error ETHIF\_E\_UNINIT.⌋ ()

None

*Return value:* Std\_ReturnType E\_OK: success

single packet.

*Parameters (inout):*

⌋ ()

62 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

uint8 CtrlIdx,

uint8 NumParams

)

None

*Return value:* Std\_ReturnType E\_OK: success

*Service ID[hex]:* 0x33

*Parameters (out):* None

*Available via:* EthIf.h

[SWS\_EthIf\_00353]⌈

[SWS\_EthIf\_00354]⌈

[SWS\_EthIf\_00355]⌈

[SWS\_EthIf\_00356]⌈

[SWS\_EthIf\_00357]⌈

[SWS\_EthIf\_00358]⌈

parameter: EthIfEnableWEthApi.⌋ ()

development error ETHIF\_E\_UNINIT.⌋ ()

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

Eth\_BufIdxType BufIdx,

const uint32\* ParamValues,

BufIdx Index of the buffer resource

radio

radio

channel belonging to one single packet.

The function EthIf\_SetBufWTxParams shall forward the call to function

*Description:* Set values related to the transmit direction of the transceiver for a specific buffer

WEth\_SetBufWTxParams of the respective Wireless Ethernet Controller Driver.⌋ ()

The function shall be pre compile time configurable On/Off by the configuration

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

ETHIF\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋ ()

If development error detection is enabled: the function shall check the parameter BufIdx for being valid. If the check fails, the function shall raise the development error

ETHIF\_E\_INV\_PARAM otherwise (if DET is disabled) return E\_NOT\_OK.⌋ ()

EthIf\_Init was previously called. If the check fails, the function shall raise the

const WEth\_BufWTxParamIdType\* TxParamIds,

Ethernet Interface

CtrlIdx Index of the Ethernet controller within the context of the

TxParamIds IDs of the Parameter that are provided to the transmit radio ParamValues Values of the Parameters that are provided to the transmit

NumParams Number of Parameters that are provided to the transmit

E\_NOT\_OK: failed setting parameter

(packet to be sent). For example, this can be the desired transmit power or the

63 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

const WEthTrcv\_SetRadioParamIdType\* ParamIds,

E\_NOT\_OK: failed writing parameters

TxParamIds for being valid. If the check fails, the function shall raise the

ParamValues for being valid. If the check fails, the function shall raise the

<span id="page-62-0"></span>Note: The function requires previous buffer request (EthIf\_ProvideTxBuffer).

const uint32\* ParamValue,

TrcvId Index of the transceiver ParamIds IDs of the Parameters to set ParamValue Values of the Parameters to set NumParams Number of Parameters to set

*Description:* Set values related to a transceiver's wireless radio. For example, this could be the

WEthTrcv\_SetRadioParams of the respective Wireless Ethernet Transceiver Driver.

The function shall be pre compile time configurable On/Off by the configuration

If development error detection is enabled: the function shall check that the service

EthIf\_Init was previously called. If the check fails, the function shall raise the

development error ETHIF\_E\_PARAM\_POINTER.⌋ ()

development error ETHIF\_E\_PARAM\_POINTER.⌋ ()

*Syntax:* Std\_ReturnType EthIf\_SetRadioParams( uint8 TrcvId,

uint8 NumParams

*Return value:* Std\_ReturnType E\_OK: success

selection of the radio settings (channel, ...).

The function EthIf\_SetRadioParams shall forward the call to function

[SWS\_EthIf\_00359]⌈

**8.3.41EthIf\_SetRadioParams**

*Service name:* EthIf\_SetRadioParams

)

None

**[SWS\_EthIf\_91026]** ⌈

*Service ID[hex]:* 0x34

*Parameters (out):* None

*Available via:* EthIf.h

[SWS\_EthIf\_00360]⌈

[SWS\_EthIf\_00361]⌈

[SWS\_EthIf\_00362]⌈

parameter: EthIfEnableWEthApi.⌋ ()

development error ETHIF\_E\_UNINIT.⌋ ()

*Parameters (in):*

*Parameters (inout):*

⌋ ()

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

64 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Description:* Set values related to the receive direction of a transceiver's wireless channel. For example, this could be a channel parameter like the frequency.

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋

If development error detection is enabled: the function shall check the parameter ParamIds for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter

const WEthTrcv\_SetChanRxParamIdType\* ParamIds,

RadioId Index of the Transceiver's Radio (including channel)

E\_NOT\_OK: failed writing parameters

ParamValues for being valid. If the check fails, the function shall raise the

const uint32\* ParamValues,

TrcvId Index of the transceiver

The function EthIf\_SetChanRxParams shall forward the call to function

WEthTrcv\_SetChanRxParams of the respective Wireless Ethernet Transceiver

ParamIds IDs of the Parameters to set ParamValues Values of the Parameters to set NumParams Number of Parameters to set

[SWS\_EthIf\_00363]⌈

[SWS\_EthIf\_00364]⌈

[SWS\_EthIf\_00365]⌈

**[SWS\_EthIf\_91034]** ⌈

*Service ID[hex]:* 0x35

*Parameters (out):* None

*Available via:* EthIf.h

[SWS\_EthIf\_00366]⌈

[SWS\_EthIf\_00367]⌈

*Parameters (in):*

*Parameters (inout):*

⌋ ()

Driver.⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

error ETHIF\_E\_PARAM\_POINTER.⌋ ()

**8.3.42EthIf\_SetChanRxParams**

*Service name:* EthIf\_SetChanRxParams

)

None

*Return value:* Std\_ReturnType E\_OK: success

<span id="page-63-0"></span>development error ETHIF\_E\_PARAM\_POINTER.⌋ ()

*Syntax:* Std\_ReturnType EthIf\_SetChanRxParams( uint8 TrcvId, uint8 RadioId,

uint8 NumParams

()

65 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

const WEthTrcv\_SetChanTxParamIdType\* TxParamIds,

RadioId Index of the Transceiver's Radio (including channel)

The function EthIf\_SetChanRxParams shall be pre compile time configurable On/Off

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋

If development error detection is enabled: the function shall check the parameter RadioIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_PARAM otherwise (if DET is disabled) return E\_NOT\_OK.⌋ ()

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

RxParamIds for being valid. If the check fails, the function shall raise the

ParamValues for being valid. If the check fails, the function shall raise the

const uint32\* ParamValues,

TrcvId Index of the transceiver

TxParamIds IDs of the Parameters to set ParamValues Values of the Parameters to set NumParams Number of Parameters to set

development error ETHIF\_E\_PARAM\_POINTER.⌋ ()

<span id="page-64-0"></span>development error ETHIF\_E\_PARAM\_POINTER.⌋ ()

*Syntax:* Std\_ReturnType EthIf\_SetChanTxParams( uint8 TrcvId, uint8 RadioId,

uint8 NumParams

EthIf\_Init was previously called. If the check fails, the function shall raise the

by the configuration parameter: EthIfEnableWEthApi.⌋ ()

development error ETHIF\_E\_UNINIT.⌋ ()

[SWS\_EthIf\_00368]⌈

[SWS\_EthIf\_00369]⌈

[SWS\_EthIf\_00370]⌈

[SWS\_EthIf\_00371]⌈

[SWS\_EthIf\_00372]⌈

**[SWS\_EthIf\_91042]** ⌈

*Service ID[hex]:* 0x36

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.43EthIf\_SetChanTxParams**

*Service name:* EthIf\_SetChanTxParams

)

None

()

E\_NOT\_OK: failed writing parameters

*Description:* Set values related to the transmit direction of a transceiver's wireless channel. For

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

<span id="page-65-0"></span>development error ETHIF\_E\_PARAM\_POINTER.⌋ ()

*Syntax:* Std\_ReturnType EthIf\_GetChanRxParams( uint8 TrcvId, uint8 RadioId,

EthIf\_Init was previously called. If the check fails, the function shall raise the

66 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Parameters (out):* None

*Available via:* EthIf.h

[SWS\_EthIf\_00373]⌈

[SWS\_EthIf\_00374]⌈

[SWS\_EthIf\_00375]⌈

[SWS\_EthIf\_00376]⌈

[SWS\_EthIf\_00377]⌈

[SWS\_EthIf\_00378]⌈

[SWS\_EthIf\_00379]⌈

**[SWS\_EthIf\_91050]** ⌈

**8.3.44EthIf\_GetChanRxParams**

*Service name:* EthIf\_GetChanRxParams

parameter: EthIfEnableWEthApi.⌋ ()

development error ETHIF\_E\_UNINIT.⌋ ()

⌋ ()

()

Driver.⌋ ()

*Return value:* Std\_ReturnType E\_OK: success

const WEthTrcv\_GetChanRxParamIdType\* ParamIds,

RadioId Index of the Transceiver's Radio ( including channel)

E\_NOT\_OK: failed reading parameters

could be a Channel Busy Ratio (CBR) or the average Channel Idle Time (CIT).

uint32\* ParamValues, uint8 NumParams

TrcvId Index of the transceiver

*Parameters (out):* ParamValues Values of the requested Parameters

The function EthIf\_GetChanRxParams shall forward the call to function

WEthTrcv\_GetChanRxParams of the respective Wireless Ethernet Transceiver

The function shall be pre compile time configurable On/Off by the configuration

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋

If development error detection is enabled: the function shall check the parameter RadioIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_PARAM otherwise (if DET is disabled) return E\_NOT\_OK.⌋ ()

If development error detection is enabled: the function shall check the parameter

RxParamIds for being valid. If the check fails, the function shall raise the

development error ETHIF\_E\_PARAM\_POINTER.⌋ ()

EthIf\_Init was previously called. If the check fails, the function shall raise the

ParamIds IDs of the Parameters to read NumParams Number of Parameters to read

*Description:* Read values related to the receive direction of the transceiver. For example, this

)

None

*Return value:* Std\_ReturnType E\_OK: success

*Service ID[hex]:* 0x37

*Parameters (in):*

*Parameters (inout):*

⌋ ()

()

Driver.⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* EthIf.h

[SWS\_EthIf\_00380]⌈

[SWS\_EthIf\_00381]⌈

[SWS\_EthIf\_00382]⌈

[SWS\_EthIf\_00383]⌈

[SWS\_EthIf\_00384]⌈

[SWS\_EthIf\_00385]⌈

parameter: EthIfEnableWEthApi.⌋ ()

development error ETHIF\_E\_UNINIT.⌋ ()

67 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

68 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

If development error detection is enabled: the function shall check the parameter

ParamValues for being valid. If the check fails, the function shall raise the

<span id="page-67-0"></span>development error ETHIF\_E\_PARAM\_POINTER.⌋ ()

*Syntax:* BufReq\_ReturnType EthIf\_ProvideTxBuffer( uint8 CtrlIdx,

uint8 Priority,

uint8\*\* BufPtr, uint16\* LenBytePtr

Eth\_FrameType FrameType,

Eth\_BufIdxType\* BufIdxPtr,

CtrlIdx Index of the Ethernet controller within the context of the

Priority Priority value which shall be used for the 3-bit PCP field of

BUFREQ\_E\_BUSY: all buffers in use

BUFREQ\_E\_NOT\_OK: development error detected

BUFREQ\_E\_OVFL: requested buffer too large

LenBytePtr in: desired length in bytes, out: granted length in bytes

BufIdxPtr Index to the granted buffer resource. To be used for

Ethernet Interface FrameType Ethernet Frame Type (EtherType)

subsequent requests

the VLAN tag

BufPtr Pointer to the granted buffer

*Description:* Provides access to a transmit buffer of the specified Ethernet controller.

- EthIf shall increment the input desired length by 4 bytes before calling the

- EthIf shall store the PCP (Priority parameter), CFI (always 0), VID (configured VLAN ID) and value of the FrameType parameter at the beginning of the buffer

- EthIf shall increment the BufPtr by 4 bytes when returning the granted buffer

BufReq\_ReturnTypeBUFREQ\_OK: success

If CtrlIdx refers to an EthIfCtrl where no EthIfVlanID is configured, the

- EthIf shall decrement the output granted length by 4 bytes⌋()

parameters FrameType and Priority are not used.⌋()

received from Eth\_ProvideTxBuffer).

[SWS\_EthIf\_00386]⌈

**[SWS\_EthIf\_00067]** ⌈

*Service ID[hex]:* 0x09

*Parameters (in):*

*Parameters (out):*

*Available via:* EthIf.h

[SWS\_EthIf\_00146] ⌈

[SWS\_EthIf\_00147] ⌈

[SWS\_EthIf\_00068] ⌈

Ethernet Driver module

If VLAN is used

*Return value:*

⌋ ()

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**8.3.45EthIf\_ProvideTxBuffer**

*Service name:* EthIf\_ProvideTxBuffer

)

69 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

The function EthIf\_ProvideTxBuffer shall forward the call to the respective Ethernet

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter BufIdxPtr for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter BufPtr for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter LenBytePtr for being valid. If the check fails, the function shall raise the development

error ETHIF\_E\_PARAM\_POINTER and return BUFREQ\_E\_NOT\_OK.⌋()

error ETHIF\_E\_PARAM\_POINTER and return BUFREQ\_E\_NOT\_OK.⌋()

ETHIF\_E\_PARAM\_POINTER and return BUFREQ\_E\_NOT\_OK.⌋()

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT and return BUFREQ\_E\_NOT\_OK.⌋()

ETHIF\_E\_INV\_CTRL\_IDX and return BUFREQ\_E\_NOT\_OK.⌋()

Controller Driver.⌋()

[SWS\_EthIf\_00069] ⌈

[SWS\_EthIf\_00070] ⌈

[SWS\_EthIf\_00071] ⌈

[SWS\_EthIf\_00072] ⌈

[SWS\_EthIf\_00073] ⌈

70 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-69-0"></span>**8.3.46EthIf\_Transmit**

**[SWS\_EthIf\_00075]** ⌈

*Service ID[hex]:* 0x0a

*Parameters (out):* None

*Available via:* EthIf.h ⌋ () [SWS\_EthIf\_00250] ⌈

[SWS\_EthIf\_00076] ⌈

Controller Driver.⌋()

[SWS\_EthIf\_00077] ⌈

[SWS\_EthIf\_00078] ⌈

[SWS\_EthIf\_00079] ⌈

E\_NOT\_OK.⌋()

*Parameters (in):*

*Parameters (inout):*

instead.⌋()

*Sync/Async:* Synchronous

*Service name:* EthIf\_Transmit

)

None

*Return value:* Std\_ReturnType E\_OK: success

*Syntax:* Std\_ReturnType EthIf\_Transmit(

uint8 CtrlIdx,

uint16 LenByte,

*Reentrancy:* Reentrant for different buffer indexes and Ctrl indexes

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

Interface BufIdx Index of the buffer resource

TxConfirmation Activates transmission confirmation

FrameType Ethernet frame type

LenByte Data length in byte

*Description:* Triggers transmission of a previously filled transmit buffer

FrameType is not used, and 0x8100 is provided to Eth\_Transmit

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

PhysAddrPtr Physical target address (MAC address) in network byte order

E\_NOT\_OK: transmission failed

If CtrlIdx refers to an EthIfCtrl where an EthIfVlanID is configured, the parameters

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

ETHIF\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋()

The function EthIf\_Transmit shall forward the call to the respective Ethernet

EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT otherwise (if DET is disabled) return

71 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

If development error detection is enabled: the function shall check the parameter BufIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

development error ETHIF\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

Std\_VersionInfoType\* VersionInfoPtr

If development error detection is enabled: the function shall check the parameter

VersionInfoPtr for being valid. If the check fails, the function shall raise the

ETHIF\_E\_INV\_PARAM otherwise (if DET is disabled) return E\_NOT\_OK.⌋()

PhysAddrPtr for being valid. If the check fails, the function shall raise the

*Parameters (out):* VersionInfoPtr Version information of this module

*Description:* Returns the version information of this module

<span id="page-70-1"></span>development error ETHIF\_E\_PARAM\_POINTER.⌋()

<span id="page-70-2"></span>This is a list of functions provided for other modules.

uint8 CtrlIdx,

uint16 LenByte

Eth\_FrameType FrameType, boolean IsBroadcast, const uint8\* PhysAddrPtr, const Eth\_DataType\* DataPtr,

[SWS\_EthIf\_00080] ⌈

**8.3.47EthIf\_GetVersionInfo**

*Service name:* EthIf\_GetVersionInfo

)

None

*Syntax:* void EthIf\_GetVersionInfo(

**[SWS\_EthIf\_00082]** ⌈

*Service ID[hex]:* 0x0b

*Return value:* None

[SWS\_EthIf\_00127] ⌈

*Available via:* EthIf.h

**8.4 Callback notifications**

*Service name:* EthIf\_RxIndication

)

*Syntax:* void EthIf\_RxIndication(

**8.4.1 EthIf\_RxIndication**

**[SWS\_EthIf\_00085]** ⌈

*Service ID[hex]:* 0x10

*Sync/Async:* Synchronous

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

<span id="page-70-0"></span>E\_NOT\_OK.⌋()

CtrlIdx Index of the physical Ethernet controller within the context of the

PhysAddrPtrPointer to Physical source address (MAC address in network byte

Ethernet Interface

*Description:* Handles a received frame received by the indexed controller

FrameType Frame type of received Ethernet frame IsBroadcast parameter to indicate a broadcast frame

order) of received Ethernet frame DataPtr Pointer to payload of received Ethernet frame. LenByte Length (bytes) of the payload in received frame.

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter DataPtr for being valid. If the check fails, the function shall raise the development

If the VLAN is not active the Ethernet Interface shall increment the corresponding

The Ethernet Driver shall indicate broadcast message with the parameter

EthIf\_Init was previously called. If the check fails, the function shall raise the

72 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Parameters (in):* CtrlIdx Index of the physical Ethernet controller within the context of the Ethernet

*Reentrancy:* Non Reentrant

None

development error ETHIF\_E\_UNINIT.⌋()

error ETHIF\_E\_PARAM\_POINTER.⌋()

'IsBroadcast' to the Ethernet Interface.⌋()

<span id="page-71-0"></span>measurement data and filter the message⌋()

*Syntax:* void EthIf\_TxConfirmation(

uint8 CtrlIdx,

Eth\_BufIdxType BufIdx, Std\_ReturnType Result

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Parameters (out):* None *Return value:* None

[SWS\_EthIf\_00086] ⌈

[SWS\_EthIf\_00087] ⌈

[SWS\_EthIf\_00088] ⌈

[SWS\_EthIf\_00151] ⌈

[SWS\_EthIf\_00145] ⌈

**[SWS\_EthIf\_00091]** ⌈

*Service ID[hex]:* 0x11

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.4.2 EthIf\_TxConfirmation**

*Service name:* EthIf\_TxConfirmation

)

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

*Available via:* EthIf.h

73 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Description:* Called asynchronously when mode has been read out. Triggered by previous

CtrlIdx Index of the physical Ethernet controller within the context of the

Eth\_SetControllerMode call. Can directly be called within the trigger functions.

Interface

None

development error ETHIF\_E\_UNINIT.⌋()

*Parameters (inout):*

⌋ ()

*Parameters (out):* None *Return value:* None

[SWS\_EthIf\_00255]⌈

[SWS\_EthIf\_00092] ⌈

[SWS\_EthIf\_00093] ⌈

[SWS\_EthIf\_00094] ⌈

**[SWS\_EthIf\_00231]** ⌈

*Service ID[hex]:* 0x0e

*Parameters (out):* None *Return value:* None

*Available via:* EthIf.h

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous

ETHIF\_E\_INV\_CTRL\_IDX.⌋()

<span id="page-72-0"></span>ETHIF\_E\_INV\_PARAM.⌋()

**8.4.3 EthIf\_CtrlModeIndication**

*Service name:* EthIf\_CtrlModeIndication

)

None

*Syntax:* void EthIf\_CtrlModeIndication(

uint8 CtrlIdx,

Eth\_ModeType CtrlMode

*Reentrancy:* Non Reentrant for the same CtrlIdx, reentrant for different

Ethernet Interface CtrlMode Notified Ethernet controller mode

*Available via:* EthIf.h

BufIdx Index of the transmitted buffer

*Description:* Confirms frame transmission by the indexed controller

the configured upper layer via <UL>\_TxConfirmation.⌋ ()

Result E\_OK: The transmission was successful, E\_NOT\_OK: The transmission failed.

EthIf\_TxConfirmation shall pass the Result received within EthIf\_TxConfirmation to

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter BufIdx for being valid. If the check fails, the function shall raise the development error

EthIf\_Init was previously called. If the check fails, the function shall raise the

74 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Description:* The EthIf shall determine the expected notifications based on the EthSwtPort

EthIf expects a notification from the EthSwt via API

EthIf\_SwitchPortModeIndication()

Driver

SwitchPortIdx Index of the port at the addressed switch. PortMode Notified Ethernet Switch port mode.

[SWS\_EthIf\_00252] ⌈

**[SWS\_EthIf\_00232]** ⌈

*Service ID[hex]:* 0x0f

*Parameters (out):* None *Return value:* None

*Available via:* EthIf.h

**[SWS\_EthIf\_91055]** ⌈

*Service ID[hex]:* 0x46

*Parameters (out):* None *Return value:* None

*Available via:* EthIf.h

*Parameters (in):*

*Parameters (inout):*

*Parameters (in):*

*Parameters (inout):*

<span id="page-73-1"></span>⌋ ()

*Sync/Async:* Synchronous

**8.4.4 EthIf\_TrcvModeIndication**

*Service name:* EthIf\_TrcvModeIndication

)

None

**8.4.5 EthIf\_SwitchPortModeIndication**

)

None

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

*Service name:* EthIf\_SwitchPortModeIndication

<span id="page-73-0"></span>The function shall call EthSM\_CtrlModeIndication.⌋()

*Syntax:* void EthIf\_TrcvModeIndication(

uint8 TrcvIdx,

*Reentrancy:* Non Reentrant for the same CtrlIdx, reentrant for different

Interface

within the trigger function.

*Syntax:* void EthIf\_SwitchPortModeIndication( uint8 SwitchIdx, uint8 SwitchPortIdx, EthTrcv\_ModeType PortMode

EthTrcv\_ModeType TrcvMode

TrcvMode Notified Ethernet transceiver mode

*Description:* Called asynchronously when a mode change has been read out. If the function is

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet

triggered by previous call of EthTrcv\_SetTransceiverMode it can directly be called

SwitchIdx Index of the switch within the context of the Ethernet Switch

configuration. In case the EthSwtPort references an EthTrcv the EthIf expects a notification from the EthTrcv via API EthIf\_TrcvModeIndication(). Otherwise the

75 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Description:* The function checks for new received frames and issues reception indications in

The receive frame check shall be pre compile time configurable On/Off by the

*Syntax:* void EthIf\_MainFunctionRx\_<PriorityProcessing ShortName>(

*Description:* The function checks for new received frames at the related Ethernet controller and reception queue by calling Eth\_Receive() with the respective FifoIdx.

for processing via EthIfPhysCtrlRxMainFunctionPriorityProcessing.

EthIf\_MainFunctionRx shall receive frames from all FIFOs that are not assigned

**8.5.2 EthIf\_MainFunctionRx\_<PriorityProcessing ShortName>**

*Service name:* EthIf\_MainFunctionRx\_<PriorityProcessing ShortName>

<span id="page-74-0"></span>⌋ ()

⌋ ()

**8.5 Scheduled functions**

<span id="page-74-1"></span>**8.5.1 EthIf\_MainFunctionRx**

*Service name:* EthIf\_MainFunctionRx

)

*Available via:* SchM\_EthIf.h

*Syntax:* void EthIf\_MainFunctionRx( void

polling mode.

<span id="page-74-2"></span>configuration parameter: EthIfEnableRxInterrupt.⌋()

void

)

None

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

*Available via:* EthIf\_SchM.h

**8.5.3 EthIf\_MainFunctionTx**

*Service name:* EthIf\_MainFunctionTx

*Syntax:* void EthIf\_MainFunctionTx( void

**[SWS\_EthIf\_00113]** ⌈

**[SWS\_EthIf\_00097]** ⌈

*Service ID[hex]:* 0x20

[SWS\_EthIf\_00099] ⌈

**[SWS\_EthIf\_91051]** ⌈

*Service ID[hex]:* 0x42

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

<span id="page-74-3"></span>⌋ ()

76 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

)

*Available via:* SchM\_EthIf.h

**8.5.4 EthIf\_MainFunctionState**

*Service name:* EthIf\_MainFunctionState

)

None

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

*Available via:* EthIf\_SchM.h

*Syntax:* void EthIf\_MainFunctionState( void

quality by calling EthSwt\_GetPortSignalQuality().⌋()

For each Ethernet transceiver where a link state of

The obtained signal quality value shall be stored as type of

EthIf\_SignalQualityResultType. The value shall always be stored as

by calling EthTrcv\_GetPhySignalQuality().⌋()

transceiver state changes.

by the configuration parameter: EthIfEnableTxInterrupt.⌋()

<span id="page-75-0"></span>configuration parameter: EthIfTrcvLinkStateChgMainReload.⌋()

*Description:* The function issues transmission confirmations in polling mode. It checks also for

The transmission confirmation check shall be pre compile time configurable On/Off

The frequency of polling the transceiver state change shall be configurable by the

*Description:* The function is polling different communication hardware (Ethernet transceiver,

The function EthIf\_MainFunctionState shall poll Ethernet communication hardware

For each Ethernet switch port where a link state ETHTRCV\_LINK\_STATE\_ACTIVE is yielded and references an Ethernet Transceiver the function shall poll the signal

ETHTRCV\_LINK\_STATE\_ACTIVE is yielded the function shall poll the signal quality

related information with the period of EthIfMainFunctionStatePeriod.⌋()

Ethernet switch ports) related information, e.g. link state, signal quality.

*Service ID[hex]:* 0x21

[SWS\_EthIf\_00100] ⌈

[SWS\_EthIf\_00101] ⌈

**[SWS\_EthIf\_91104]** ⌈

*Service ID[hex]:* 0x05

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

[SWS\_EthIf\_00407]⌈

[SWS\_EthIf\_00408]⌈

[SWS\_EthIf\_00409]⌈

[SWS\_EthIf\_00410]⌈

*Parameters (inout):*

⌋ ()

⌋ ()

change of a certain Ethernet switch port group.

triggered by previous EthIf\_GetControllerMode or by EthIf\_SetControllerMode call. Can directly be

message object on a dedicated port of a Switch if EthSwtPortTimeStampSupport is set to TRUE for this port. The selective activation of dedicated message objects for time stamping reduces the number of notification calls only to the required calls. Some HW does store once the egress time stamp marker and some HW needs it always before transmission. There will be no disabled

77 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

ActualSignalQuality. If the obtained signal quality is higher than the stored highest signal quality (HighestSignalQuality), then HighestSignalQuality shall be updated with

the obtained signal quality. If the obtained signal quality is lower than the lowest signal quality (LowestSignalQuality), then LowestSignalQuality shall be updated with

This chapter defines all interfaces required to fulfill the core functionality of the

This chapter defines all interfaces required to fulfill an optional functionality of the

BswM\_EthIf\_PortGroupLinkStateChgBswM\_EthIf.h Function called by EthIf to indicate the link state

Eth\_GetPhysAddr Eth.h Obtains the physical source address used by the

Eth\_ProvideTxBuffer Eth.h Provides access to a transmit buffer of the FIFO

Eth\_Transmit Eth.h Triggers transmission of a previously filled transmit buffer

indexed controller

related to the specified priority

function offered by the receiver

called within the trigger functions.

report a transceiver link state change.

Eth\_GetControllerMode Eth.h Obtains the state of the indexed controller

Eth\_ReadMii Eth.h Reads a transceiver register

Eth\_Receive Eth.h Receive a frame from the related fifo. Eth\_SetControllerMode Eth.h Enables / disables the indexed controller

Eth\_TxConfirmation Eth.h Triggers frame transmission confirmation Eth\_WriteMii Eth.h Configures a transceiver register or triggers a

EthSM\_CtrlModeIndication EthSM.h Called when mode has been read out. Either

EthSM\_TrcvLinkStateChg EthSM.h This service is called by the Ethernet Interface to

EthSwt\_PortEnableTimeStamp EthSwt.h Activates egress time stamping on a dedicated

<span id="page-76-1"></span>This chapter lists all interfaces required from other modules.

*API function Header File Description*

<span id="page-76-0"></span>the obtained signal quality.⌋()

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

**8.6.2 Optional Interfaces**

**[SWS\_EthIf\_00103]** ⌈

<span id="page-76-2"></span>module.

module.

functionality, due to the fact, that the message type is always "time stamped" by network design.

management information to achieve transmission

EthSwt\_EthTxPrepareFrame() with the

parameters used by the indexed transceiver

a received packet. For example, this could be RSSI or Channel belonging to one single packet.This API is valid only within the context of WEth\_Receive

a transmitted packet. For example, this could be transaction ID belonging to one single packet.This

specific buffer (packet to be sent). For example, this can be the desired transmit power or the channel belonging to one single packet.

transceiver. For example, this could be a Channel Busy Ratio (CBR) or the average Channel Idle

transceiver's wireless channel.For example, this could be a channel parameter like the frequency.

transceiver's wireless channel. For example, this

For example, this could be the selection of the

could be the bitrate of a channel.

radio settings (channel, ...).

API is valid only within the context of

WEth\_TxConfirmation.

only on specific ports.

transceiver

EthSwt\_SetMgmtInfo EthSwt.h Extends the Ethernet frame prepared previously by

EthTrcv\_GetBaudRate EthTrcv.h Obtains the baud rate of the indexed transceiver

EthTrcv\_GetLinkState EthTrcv.h Obtains the link state of the indexed transceiver EthTrcv\_GetTransceiverMode EthTrcv.h Obtains the state of the indexed transceiver EthTrcv\_SetTransceiverMode EthTrcv.h Enables / disables the indexed transceiver EthTrcv\_StartAutoNegotiation EthTrcv.h Restarts the negotiation of the transmission

WEth\_GetBufWRxParams WEth.h Read out values related to the receive direction for

WEth\_GetBufWTxParams WEth.h Read out values related to the transmit direction for

WEth\_SetBufWTxParams WEth.h Set values related to the transmit direction for a

WEthTrcv\_GetChanRxParams WEthTrcv.h Read values related to the receive direction of the

WEthTrcv\_SetChanRxParams WEthTrcv.h Set values related to the receive direction of a

WEthTrcv\_SetChanTxParams WEthTrcv.h Set values related to the transmit direction of a

<span id="page-77-0"></span>⌋ ()

**8.6.3 Configurable interfaces**

*Service name:* <User>\_RxIndication

*Syntax:* void <User>\_RxIndication(

**[SWS\_EthIf\_00104]** ⌈

WEthTrcv\_SetRadioParams WEthTrcv.h Set values related to a transceiver's wireless radio.

Time (CIT).

EthTrcv\_GetDuplexMode EthTrcv.h Obtains the duplex mode of the indexed

78 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

This chapter lists all interfaces with configurable target functions. The target function

is usually a callback function. The function names are configurable.

Eth\_FrameType FrameType, boolean IsBroadcast, const uint8\* PhysAddrPtr,

uint8 CtrlIdx,

79 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

EthTrcv\_LinkStateType TrcvLinkState

const uint8\* DataPtr,

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

PhysAddrPtr pointer to Physical source address (MAC address in network byte

CtrlIdx Index of the Ethernet controller within the context of the Ethernet Interface

DataPtr Pointer to payload of the received Ethernet frame (i.e. Ethernet

uint16 LenByte

Interface

LenByte Length of received data.

*Description:* Indicates the reception of an Ethernet frame

uint8 CtrlIdx,

BufIdx Index of the buffer resource

The callback function shall be configurable by the configuration parameter:

*Description:* Confirms the transmission of an Ethernet frame

Eth\_BufIdxType BufIdx, Std\_ReturnType Result

FrameType frame type of received Ethernet frame IsBroadcast parameter to indicate a broadcast frame

header is not provided).

The callback function shall be configurable by the configuration parameter:

order) of received Ethernet frame

)

None

*Service ID[hex]:* -- *Sync/Async:* --

*Parameters (in):*

*Parameters (inout):*

*Parameters (out):* None *Return value:* None

⌋ () [SWS\_EthIf\_00105] ⌈

**[SWS\_EthIf\_00106]** ⌈

*Service ID[hex]:* -- *Sync/Async:* --

*Parameters (in):*

*Parameters (inout):*

*Reentrancy:* Dont care

*Parameters (out):* None *Return value:* None

⌋ () [SWS\_EthIf\_00107] ⌈

**[SWS\_EthIf\_00108]** ⌈

*Available via:* configurable

EthIfTxConfirmationFunction.⌋()

EthIfRxIndicationFunction.⌋()

*Service name:* <UL>\_TxConfirmation

)

Result --

None

*Service name:* <User>\_TrcvLinkStateChg

)

*Syntax:* void <User>\_TrcvLinkStateChg(

uint8 CtrlIdx,

*Syntax:* void <UL>\_TxConfirmation(

*Available via:* configurable

*Reentrancy:* Dont care

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

ETHTRCV\_LINK\_STATE\_ACTIVE transceiver link is up

TrcvLinkState ETHTRCV\_LINK\_STATE\_DOWN transceiver link is down

Interface

The callback function shall be configurable by the configuration parameter:

EthIfControllers not referring to an Ethernet Transceiver, i.e. no valid EthIfEthTrcvRef is configured, shall act as if the transceiver was present and the transceiver status

**Don't care:** reentrancy of interface not relevant for this module (in general it is in this

Upon change of link state <User>\_TrcvLinkStateChg shall be invoked for every

80 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Service ID[hex]:* -- *Sync/Async:* --

*Parameters (in):*

*Parameters (inout):*

*Reentrancy:* Don't care

*Parameters (out):* None *Return value:* None

⌋ () [SWS\_EthIf\_00109] ⌈

[SWS\_EthIf\_00229] ⌈

[SWS\_EthIf\_00230] ⌈

Terms and definitions:

case not reentrant).

affected EthIfController.⌋()

**Reentrant:** interface is reentrant

*Available via:* configurable

EthIfTrcvLinkStateChgFunction.⌋()

was ETHTRCV\_LINK\_STATE\_ACTIVE.⌋()

None

*Description:* Indicates the change of a transceiver state

> «module» :EthTrcv

81 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-80-0"></span>**9 Sequence diagrams**

<span id="page-80-1"></span>**9.1 Initialization**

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

> «module» :EthTrcv

«module» :Eth

EthIf\_CtrlModeIndication(CtrlIdx, ETH\_MODE\_ACTIVE)

EthTrcv\_SetTransceiverMode(TrcvIdx, ETHTRCV\_MODE\_ACTIVE)

EthIf\_TrcvModeIndication(CtrlIdx, ETHTRCV\_MODE\_ACTIVE): int

SetControllerMode(CtrlIdx, ETH\_MODE\_ACTIVE)

82 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-81-0"></span>**9.2 Communication Initialization**

EthSM\_CtrlModeIndication(CtrlIdx, ETH\_MODE\_ACTIVE)

Figure 5: Communication Initialization

EthIf\_SetControllerMode(CtrlIdx, ETH\_MODE\_ACTIVE)

EthIf\_CommunicationInitialization

«module» :EthIf

«module» :EthSM

Name: Package: Version: Author:

EthIf 1.0 fix0ec2

> «module» :EthTrcv

«module» :Eth

Eth\_WriteMii(Std\_ReturnType, uint8, uint8,

uint8, uint16)

«Module» :EthSwt

Eth\_Init(const Eth\_ConfigType\*)

EthTrcv\_Init(const EthTrcv\_ConfigType\*)

83 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-82-0"></span>**9.3 Switch Initialization**

EthIf\_SwitchInitalization

Figure 6: Switch Initialization

EthIf\_Init(const EthIf\_ConfigType\*)

«module» :EthIf

EthSwt\_Init(const EthSwt\_ConfigType\*)

«module» :EcuM

EthIf 1.0 fix0ec2

Name: Package: Version: Author:

> «module» :Eth

84 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

In each call of EthIf\_MainFunctionTx the component shall call Eth\_TxConfirmation for

Note: The Ethernet Interface expects that each Ethernet Controller Driver issues

EthIf\_ TxConfirmation shall forward the confirmation to the registered call-back

confirmations for all transmitted frames using the call-back function

<span id="page-83-0"></span>**9.4 Data Transmission**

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

EthIf\_TxConfirmation(uint8, Eth\_BufIdxType, Std\_ReturnType)

> «module» :Eth

> > Eth\_TxIrqHdlr\_<CtrlIdx>(void)

«module» :Eth

85 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

EthIf\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*, const Eth\_DataType\*, uint16)

EthIf\_MainFunctionRx()

Receive(uint8, uint8, Eth\_RxStatusType\*\*)

:EthIf

UL «module»

UL\_TxConfirmation(CtrlIdx,

<span id="page-84-0"></span>Figure 8: Frame Transmission in Interrupt Mode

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

EthIf\_TxConfirmation(uint8, Eth\_BufIdxType, Std\_ReturnType)

> «module» :Eth

> > «module» :EthTrcv

Eth\_RxIrqHdlr\_<CtrlIdx>(void)

86 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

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

<span id="page-85-0"></span>**9.6 Link State Change**

EthIf\_LinkStateChange

alt

EthIf 1.0 fix0ec2

Name: Package: Version: Author:

:EthIf

EthIf\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*, const Eth\_DataType\*, uint16)

EthTrcv\_GetLinkState(Std\_ReturnType, uint8, EthTrcv\_LinkStateType\*)

«Module» :EthSwt

«module» :EthTrcv

87 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-86-0"></span>**9.7 Link State Change without Port Groups**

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

> «module» :EthTrcv

«Module» :EthSwt

EthTrcv\_GetLinkState(Std\_ReturnType, uint8, EthTrcv\_LinkStateType\*)

88 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-87-0"></span>**9.8 Link State Change with Port Groups**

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

> «module» :EthTrcv

«Module» :EthSwt

EthTrcv\_GetLinkState(Std\_ReturnType, uint8, EthTrcv\_LinkStateType\*)

EthIf\_MainFunctionRx()

EthIf\_MainFunctionState()

EthSwt\_GetLinkState(Std\_ReturnType, uint8, uint8, EthTrcv\_LinkStateType\*\*)

89 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-88-0"></span>**9.9 Link State Change with Port Groups and Partial Network** 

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

EthIf 1.0 fix0ec2

«Module» :Eth

90 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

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

<span id="page-89-0"></span>**9.10 Switch Management support**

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

91 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

92 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-91-0"></span>**10 Configuration specification**

comprehension.

Ethernet Interface.

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter 10.1 in the specification to guarantee

Chapter 10.2 specifies the structure (containers) and the parameters of the module

Chapter 10.3 specifies published information of the module Ethernet Interface.

The following chapters summarize all configuration parameters. The detailed

<span id="page-91-1"></span>**10.1 Containers and configuration parameters**

meanings of the parameters describe Chapters [7](#page-15-0) and Chapter [8.](#page-23-0)

containers. In order to support the specification Chapter 10.1 describes

93 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

94 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

EthIfMaxTrcvsTotal: EcucIntegerParamDef min = 1 max = 255

defaultValue = false EthIfTrcvLinkStateChgMainReload:

+parameter

+parameter

+parameter

+parameter

defaultValue = false EthIfGetTransceiverWakeupModeApi:

+parameter

+parameter

+parameter

EthIfSwitchOffPortTimeDelay: upperMultiplicity = 1

+parameter

EthIfMainFunctionStatePeriod: upperMultiplicity = 1

upperMultiplicity = 1 EthIfSetForwardingModeApi:

+parameter

+parameter

defaultValue = false EthIfGetVlanIdSupport:

+parameter

+parameter

+parameter

EthIfEnableRxInterrupt: EcucBooleanParamDef

EthIfVersionInfoApi: EcucBooleanParamDef defaultValue = false

> min = 1 max = 255

EcucIntegerParamDef

EthIfPublicCddHeaderFile: EcucStringParamDef maxLength = 32 minLength = 1 lowerMultiplicity = 0 upperMultiplicity = \*

EthIfGetBaudRate: EcucBooleanParamDef

EthIfGetAndResetMeasurementDataApi: EcucBooleanParamDef defaultValue = false

EthIfGlobalTimeSupport: EcucBooleanParamDef

EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0

> EthIfPortStartupActiveTime: EcucFloatParamDef min = 0.001 max = 65.535 lowerMultiplicity = 0

EcucBooleanParamDef defaultValue = false

EthIfSwitchManagementSupport: EcucBooleanParamDef

> EcucBooleanParamDef defaultValue = false

EthIfEnableSignalQualityApi: EcucBooleanParamDef

EthIfDevErrorDetect: EcucBooleanParamDef defaultValue = false

+parameter

EthIfEnableTxInterrupt: EcucBooleanParamDef

EthIfVersionInfoApiMacro: EcucBooleanParamDef

EthIfMainFunctionPeriod: EcucFloatParamDef min = 0 max = INF

EthIfRxIndicationIterations: EcucIntegerParamDef

EthIfGetCounterState: EcucBooleanParamDef

EthIfWakeUpSupport: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

EcucFloatParamDef min = 0.001 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

EcucFloatParamDef min = 0 max = INF lowerMultiplicity = 0

EthIfVerifyConfigApi: EcucBooleanParamDef defaultValue = false

> EthIfGetCtrlIdxList: EcucBooleanParamDef

EthIfEnableWEthApi: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

EthIfSignalQualityCheckPeriod: EcucFloatParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

EthIfStartAutoNegotiation: EcucBooleanParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

EthIf: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

EthIfGeneral: EcucParamConfContainerDef

+container

95 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

**Figure [10.](#page-91-0)1: Ethernet Interface general configuration structure**

96 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+destination

ETHIF\_SWITCH\_PORT\_GROUP\_LINK\_INFO: EcucEnumerationLiteralDef ETHIF\_SWITCH\_PORT\_GROUP\_CONTROL: EcucEnumerationLiteralDef

EthIfSwitchRef: EcucReferenceDef requiresSymbolicNameValue = true

EthIfSwitchIdx: EcucIntegerParamDef min = 0 max = 255 symbolicNameValue = true

+reference

EthIfWEthTrcvRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

WEthTrcvConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

EthIfTransceiverIdx: EcucIntegerParamDef min = 0 max = 255 symbolicNameValue = true

+destination

EthCtrlConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthIfWEthCtrlRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

WEthCtrlConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

EthIfEthCtrlRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+destination

EthIfPhysCtrlRxMainFunctionPriorityProcessing: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthIfPhysControllerIdx: EcucIntegerParamDef min = 0 max = 255 symbolicNameValue = true

EthTrcvConfig: EcucParamConfContainerDef lowerMultiplicity = 1

> EthIfEthTrcvRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

EthIfEthTrcvRef: EcucReferenceDef upperMultiplicity = \*

+reference

+reference

+parameter

+subContainer

EthIf: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

EthIfConfigSet: EcucParamConfContainerDef

+container

EthIfFrameOwnerConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthIfRxIndicationConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

EthIfTxConfirmationConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthIfTrcvLinkStateChgConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthIfController: EcucParamConfContainerDef lowerMultiplicity = 1

EthIfSwitchPortGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

EthIfSwitchMgmtInfoIndicationConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* EthIfSwitchTimeStampIndicationConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

EthIfSwitchRefOrPortGroupRef: EcucChoiceReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

upperMultiplicity = \* EthIfCtrlIdx:

+parameter

+parameter

+reference

+parameter

+parameter

+reference

+subContainer

+subContainer

+destination

EthIfFrameType: EcucIntegerParamDef min = 0 max = 65535 EthIfOwner: EcucIntegerParamDef min = 0 max = 255

+parameter

+parameter

+parameter

+parameter

+subContainer

+parameter

EthIfRxIndicationFunction: EcucFunctionNameDef

EthIfTxConfirmationFunction: EcucFunctionNameDef

EthIfTrcvLinkStateChgFunction: EcucFunctionNameDef

> EthIfPhysController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EcucIntegerParamDef min = 0 max = 255 symbolicNameValue = true

+destination

EthIfVlanId: EcucIntegerParamDef min = 0 max = 4095 lowerMultiplicity = 0 upperMultiplicity = 1 EthIfCtrlMtu: EcucIntegerParamDef min = 64 max = 9000

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+destination

EthIfTransceiver: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthIfMaxTxBufsTotal: EcucIntegerParamDef min = 1 max = 4294967295

> EthIfSwitch: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthIfSwitchPortGroupIdx: EcucIntegerParamDef min = 0 max = 255 symbolicNameValue = true

EthIfSwitchPortGroupRefSemantics: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+reference

+parameter

+parameter

EthIfSwitchMgmtInfoIndicationFunction: EcucFunctionNameDef

+literal

+literal

+destination

+parameter

+reference

+parameter

+reference

EthIfSwitchEgressTimeStampIndicationFunction: EcucFunctionNameDef

EthIfSwitchIngressTimeStampIndicationFunction: EcucFunctionNameDef

EthIfPortRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \* requiresSymbolicNameValue = true

EthIfPhysControllerRef: EcucReferenceDef requiresSymbolicNameValue = true

> EthCtrlConfigIngressFifo: EcucParamConfContainerDef

EthIfPhysCtrlRxMainFunctionPeriod: EcucFloatParamDef

EthIfPhysCtrlRxIndicationIterations: EcucIntegerParamDef

> EthIfPhysCtrlRxIngressFifoRef: EcucReferenceDef requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+reference

+parameter

97 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

**Figure 10.2: Ethernet Interface interface configuration structure**

min = 0 max = 255

+parameter

+reference

EthIfPhysCtrlRxMainFunctionPriorityProcessing: EcucParamConfContainerDef

+subContainer +parameter

lowerMultiplicity = 0 upperMultiplicity = \*

EthIfPhysControllerIdx: EcucIntegerParamDef

symbolicNameValue = true

EthCtrlConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Figure 10.3: Ethernet Interface physical controller configuration structure**

+destination

EthIfEthCtrlRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

requiresSymbolicNameValue = true

EthIfPhysController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+destination

+destination

+destination

EthCtrlConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthTrcvConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

WEthTrcvConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

WEthCtrlConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

98 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

configuration classes. EthIfGeneral 1 This container contains the general configuration parameters of the Ethernet Interface.

EthIfConfigSet 1 Collecting container for all parameters with post-build

EthIfTransceiver: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

*SWS Item* **ECUC\_EthIf\_00049 :** 

*Container Name Multiplicity Scope / Dependency* 

*Module Name EthIf*

*Post-Build Variant Support* true

*Included Containers* 

+subContainer

+container

EthIfPhysController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthIfGeneral: EcucParamConfContainerDef

EthIfConfigSet: EcucParamConfContainerDef

+container

<span id="page-97-0"></span>**10.1.1 EthIf**

EthIf: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

> EthIfTransceiverIdx: EcucIntegerParamDef

EthIfWEthTrcvRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

EthIfEthTrcvRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

EthIfWEthCtrlRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

EthIfEthCtrlRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

EthIfEnableWEthApi: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

EthIfPhysControllerIdx: EcucIntegerParamDef

min = 0 max = 255 symbolicNameValue = true

+reference

+reference

+parameter

+parameter

min = 0 max = 255 symbolicNameValue = true

+parameter

+reference

**Figure 10.4: Ethernet Interface controller and transceiver configuration structure**

*Module Description* Configuration of the EthIf (Ethernet Interface) module.

+reference

99 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-98-0"></span>**10.1.2 EthIfGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*SWS Item* **ECUC\_EthIf\_00001 :** 

*SWS Item* **ECUC\_EthIf\_00004 :**  *Name* EthIfDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00005 :**  *Name* EthIfEnableRxInterrupt

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00076 :**  *Name* EthIfEnableSignalQualityApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00006 :**  *Name* EthIfEnableTxInterrupt

*Description* Enables / Disables receive interrupt.

*Description* This container contains the general configuration parameters of the

*Description* Switches the development error detection and notification on or off.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enable/disable the APIs read and clear the signal quality.

*Link time* -- *Post-build time* --

true: detection and notification is enabled.

false: detection and notification is disabled.

Ethernet Interface.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables the transmit interrupt.

*Container Name* EthIfGeneral

*Parent Container* EthIfGeneral

100 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00075 :**  *Name* EthIfEnableWEthApi

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables API's for WEth / WEthTrcv

*Value Configuration Class Pre-compile time* X All Variants

*Name* EthIfGetAndResetMeasurementDataApi

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables GetBaudRate API.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enables / Disables the Get and Reset Measurement Data API

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Default value* false *Post-Build Variant Value* false

*SWS Item* **ECUC\_EthIf\_00072 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00034 :**  *Name* EthIfGetBaudRate *Parent Container* EthIfGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00035 :**  *Name* EthIfGetCounterState

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

101 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Description* Enables / Disables GetCounterState API.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables GetCtrlIdxList API.

*Name* EthIfGetTransceiverWakeupModeApi

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enables / Disables EthIf\_GetTransceiverWakeupMode API

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

dependency: Only valid if EthIfWakeUpSupport is TRUE

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00070 :**  *Name* EthIfGetCtrlIdxList *Parent Container* EthIfGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00041 :** 

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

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

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*SWS Item* **ECUC\_EthIf\_00071 :**  *Name* EthIfGetVlanIdSupport

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00039 :** 

*Description* Enables / Disables GetVlanId API.

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

102 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Name* EthIfGlobalTimeSupport

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00023 :**  *Name* EthIfMainFunctionPeriod

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_EthIf\_00056 :** 

*Type* EcucFloatParamDef

*Name* EthIfMainFunctionStatePeriod

scheduler.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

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

Ethernet Interface does not require this information but the BSW

dependency: If parameter is defined, then EthIf\_MainFunctionState shall

EthIf\_MainFunctionTx in seconds. Ethernet Interface does not require this

*Description* Enables/Disables the Global Time APIs used amongst others by Global Time Synchronization over Ethernet.

*Parent Container* EthIfGeneral

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthIf\_00003 :**  *Name* EthIfMaxTrcvsTotal *Parent Container* EthIfGeneral

103 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*Range* 1 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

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

*SWS Item* **ECUC\_EthIf\_00030 :** 

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_EthIf\_00024 :**  *Name* EthIfPublicCddHeaderFile

*Type* EcucStringParamDef

*Post-Build Variant* 

*Class* 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthIf\_00055 :**  *Name* EthIfPortStartupActiveTime

*Type* EcucFloatParamDef *Range* [0.001 .. 65.535]

*Value Configuration Class Pre-compile time* X All Variants

by any EthIfController.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Defines header files for callback functions which shall be included in case of CDDs. Range of characters is 1.. 32.

*Link time* -- *Post-build time* --

*Description* Denote the time delay after the mode "ETHTRCV\_MODE\_ACTIVE" of all

EthIfSwitchPorts are requested via EthIf\_StartAllPorts.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

This is only used for ports in EthIfSwtPortGroups which are not referenced

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

104 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Link time* --

*Name* EthIfRxIndicationIterations

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthIf\_00062 :**  *Name* EthIfSetForwardingModeApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00077 :** 

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_EthIf\_00033 :**  *Name* EthIfStartAutoNegotiation

*Type* EcucBooleanParamDef

*Name* EthIfSignalQualityCheckPeriod

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables /disables EthIf\_SetForwardingMode API.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

to TRUE.

*Description* Enables / Disables StartAutoNegotiation API.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Specifies the period in units of seconds in which the signal quality it polled

multiple of EthIfMainFunctionStatePeriod.

in the context of EthIf\_MainfunctionState. The value shall be an integral

dependency: If this parameter is defined, the EthIf\_MainFunctionState shall be generated and parameter EthIfEnableSignalQualityApi shall be set

*Description* Maximum number of Ethernet frames per Ethernet controller polled from the Ethernet driver within EthIf\_MainFunctionRx.

*Parent Container* EthIfGeneral

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Range* [-INF .. INF]

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

105 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Description* Specifies the frequency of transceiver link state change checks in each period of main function EthIf\_MainFunctionTx.

*Post-build time* --

*Link time* -- *Post-build time* --

Sleep state, Bus-Sleep state).

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

UdpNmWaitBusSleepTime)

*Description* Enables/Disables the Switch management APIs to support a Switch-port specific communication attribute access.

*Description* Denote the time delay after the mode "ETHTRCV\_MODE\_DOWN" of a EthIfSwitchPortGroup will be executed.

This is only used for EthIfSwtPortGroups which are not referenced by any

The time delay shall be greater than the UdpNm timings, because UdpNm shall finish its shutdown handling. (Repeat Message State, Prepare Bus-

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: EthIfSwitchOffPortTimeDelay > (UdpNmTimeoutTime +

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Multiplicity* 0..1

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Multiplicity* 1

*Range* 1 .. 255 *Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_EthIf\_00009 :** 

*Type* EcucIntegerParamDef

*Name* EthIfTrcvLinkStateChgMainReload

*Post-Build Variant* 

*Class* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_EthIf\_00064 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00054 :** 

*Type* EcucFloatParamDef *Range* [0.001 .. 65.535]

*Name* EthIfSwitchOffPortTimeDelay

*Name* EthIfSwitchManagementSupport

*Value Configuration Class Pre-compile time* X All Variants

EthIfController.

106 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables /disables EthIf\_VerifyConfig API.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Configures if wakeup is supported or not.

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Scope / Dependency* scope: local

*Parent Container* EthIfGeneral

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Default value* false *Post-Build Variant Value* false

*SWS Item* **ECUC\_EthIf\_00063 :**  *Name* EthIfVerifyConfigApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00007 :**  *Name* EthIfVersionInfoApi *Parent Container* EthIfGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00008 :**  *Name* EthIfVersionInfoApiMacro

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthIf\_00040 :**  *Name* EthIfWakeUpSupport

*Type* EcucBooleanParamDef

*Description* Enables / Disables version info API

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enables / Disables version info API macro implementation.

*Link time* -- *Post-build time* --

107 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

EthIfTrcvLinkStateChgConfig 1..\* Specifies link state change callback function EthIfTxConfirmationConfig 0..\* Configuration of transmit indication callback

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthIf\_00010 :**  *Container Name* EthIfConfigSet

EthIfPhysController 1..\*

EthIfSwitchPortGroup 0..\*

EthIfTransceiver 0..\*

*SWS Item* **ECUC\_EthIf\_00025 :** 

EthIfSwitchTimeStampIndicationConfi

<span id="page-106-1"></span>**10.1.4 EthIfController**

g

classes.

*Container Name Multiplicity Scope / Dependency* 

*Description* Collecting container for all parameters with post-build configuration

EthIfController 1..\* This container contains the configuration of

EthIfRxIndicationConfig 1..\* Configuration of receive callback functions. EthIfSwitch 0..\* This container contains the configuration of

EthIfSwitchMgmtInfoIndicationConfig 0..\* Configuration of Switch Management callback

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

*No Included Containers* 

<span id="page-106-0"></span>**10.1.3 EthIfConfigSet**

*Configuration Parameters* 

*Included Containers* 

108 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Description* A virtual-LAN is identified by this attribute according to IEEE 802.1Q.

*Container Name* EthIfController

*Name* EthIfCtrlIdx *Parent Container* EthIfController

*SWS Item* **ECUC\_EthIf\_00026 :** 

*Configuration Parameters* 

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

*SWS Item* **ECUC\_EthIf\_00032 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthIf\_00002 :**  *Name* EthIfMaxTxBufsTotal *Parent Container* EthIfController

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*SWS Item* **ECUC\_EthIf\_00029 :** 

*Description* This container contains the configuration of EthIfController.

*Description* This parameter provides a zero-based consecutive index of the Ethernet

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

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

Communication Controllers. Upper layer BSW modules and the EthIf itself

Note: In case a VLAN tag is used for the EthIfCtrl, the frame length of the

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

references an EthIfSwitch or an EthIfSwitchPortGroup.

have the value ETHIF\_SWITCH\_PORT\_GROUP\_CONTROL.

Reference to a EthIfSwitchPortGroup. In case port groups are controlled by PNC EthIfSwitchPortGroupRefSemantics shall have the value ETHIF\_SWITCH\_PORT\_GROUP\_LINK\_INFO. In case port groups are controlled by the EhtIfController EthIfSwitchPortGroupRefSemantics shall

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to a physical Ethernet controller, which is handled by the

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* The choice reference allows to configure either the EthIfController

*Description* Reference to an Ethernet transceiver, which is handled by the Ethernet

109 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Type* EcucIntegerParamDef

*Range* 0 .. 4095

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Parent Container* EthIfController

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 0..1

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

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

110 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Selects the owner of an Ethernet frame type. The owner is a zero based

function configured in 'EthIfRxIndicationConfig'.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Type* Choice reference to [ EthIfSwitch , EthIfSwitchPortGroup ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

index into the callback function configuration 'EthIfRxIndicationConfig'. I.e. an Ethernet frame of type IPv4 (0x800) at index 0 will call the first callback

are no EthIfSwitchPortGroups defined.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: no reference to EthIfSwitchPortGroup is only allowed if there

*Post-Build Variant* 

*Class* 

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

<span id="page-109-0"></span>**10.1.5 EthIfFrameOwnerConfig**

*SWS Item* **ECUC\_EthIf\_00011 :**  *Container Name* EthIfFrameOwnerConfig

*SWS Item* **ECUC\_EthIf\_00012 :**  *Name* EthIfFrameType

*Parent Container* EthIfFrameOwnerConfig

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthIf\_00013 :** 

*Parent Container* EthIfFrameOwnerConfig

*Type* EcucIntegerParamDef

*Description* Selects the Ethernet frame type.

*Description* Configuration of Ethernet frame owner

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Name* EthIfOwner

This container contains the configuration of EthIfPhysController.

*Description* This parameter provides a zero-based consecutive index of the physical

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* Reference to a physical Ethernet controller, which is handled by a specific

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* -- *Post-build time* --

Ethernet controller driver.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* Symbolic name reference to [ EthCtrlConfig ]

*Type* Symbolic name reference to [ WEthCtrlConfig ]

*Value Configuration Class Pre-compile time* X All Variants

The usage of EthIfEthCtrlRef and EthIfWEthCtrlRef is exclusive OR.

Ethernet controllers. Upper layer BSW modules and the Ethernet Interface

itself use this index to identify a physical Ethernet controller.

111 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Description* Reference to a physical Wireless Ethernet controller, which is handled by a specific Wireless Ethernet controller driver.

<span id="page-110-0"></span>*No Included Containers* 

*Description* 

*Post-Build Variant* 

**10.1.6 EthIfPhysController**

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

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_EthIf\_00073 :**  *Name* EthIfWEthCtrlRef *Parent Container* EthIfPhysController

*SWS Item* **ECUC\_EthIf\_00047 :** 

*SWS Item* **ECUC\_EthIf\_00045 :**  *Container Name* EthIfPhysController

*SWS Item* **ECUC\_EthIf\_00046 :**  *Name* EthIfPhysControllerIdx *Parent Container* EthIfPhysController

0..\* Configuration of ingress FIFO based main

function processing.

112 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Scope / Dependency* scope: ECU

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

*Container Name Multiplicity Scope / Dependency* 

<span id="page-111-0"></span>**10.1.7 EthIfPhysCtrlRxMainFunctionPriorityProcessing**

*Container Name* EthIfPhysCtrlRxMainFunctionPriorityProcessing

*Parent Container* EthIfPhysCtrlRxMainFunctionPriorityProcessing

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* EthIfPhysCtrlRxMainFunctionPriorityProcessing *Description* Specifies the period of main function in seconds.

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* EthIfPhysCtrlRxMainFunctionPriorityProcessing

18446744073709551615

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Configuration of ingress FIFO based main function processing.

*Link time* -- *Post-build time* --

*Description* Max number of Ethernet frames polled per main function invocation.

*Pre-compile time* X All Variants

*Included Containers* 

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

g

113 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* This parameter provides a zero-based consecutive index of the Ethernet

index to identify a Ethernet Switch.

Interface Switches. Upper layer BSW modules and the EthIf itself use this

*Type* Symbolic name reference to [ EthCtrlConfigIngressFifo ]

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Configuration of receive callback functions.

*Description* Specifies receive indication callback function.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This container contains the configuration of EthIfSwitches.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Post-Build Variant Value* false

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* true

*No Included Containers* 

<span id="page-112-1"></span>**10.1.9 EthIfSwitch**

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 255

*Scope / Dependency* scope: local

*Container Name* EthIfSwitch

*Name* EthIfSwitchIdx *Parent Container* EthIfSwitch

*SWS Item* **ECUC\_EthIf\_00036 :** 

*SWS Item* **ECUC\_EthIf\_00037 :** 

*Scope / Dependency* scope: local

<span id="page-112-0"></span>**10.1.8 EthIfRxIndicationConfig**

*SWS Item* **ECUC\_EthIf\_00014 :**  *Container Name* EthIfRxIndicationConfig

*SWS Item* **ECUC\_EthIf\_00015 :**  *Name* EthIfRxIndicationFunction *Parent Container* EthIfRxIndicationConfig

*Type* EcucFunctionNameDef

114 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

<span id="page-113-0"></span>*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* true

*No Included Containers* 

*Scope / Dependency* scope: local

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

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to a Ethernet Switch, which is handled by a specific Ethernet

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

115 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

per PNC shall exist.

<span id="page-114-0"></span>**10.1.11 EthIfSwitchTimeStampIndicationConfig**

*Container Name* EthIfSwitchTimeStampIndicationConfig *Description* Configuration of Switch timestamp indications.

*Pre-compile time* X All Variants

*Description* Enables/Disables to upper layers an egress timestamp indication function.

*Description* Enables/Disables to upper layers an ingress timestamp indication function.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

This container contains the configuration of EthIfSwitchPortGroups.

If EthIfSwitchPortGroups are controlled by PNC one EthIfSwitchPortGroup

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Name* EthIfSwitchEgressTimeStampIndicationFunction

*Name* EthIfSwitchIngressTimeStampIndicationFunction

*Parent Container* EthIfSwitchTimeStampIndicationConfig

*Parent Container* EthIfSwitchTimeStampIndicationConfig

*SWS Item* **ECUC\_EthIf\_00066 :** 

*SWS Item* **ECUC\_EthIf\_00068 :** 

*Type* EcucFunctionNameDef

*Post-Build Variant* 

*Class* 

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* true

<span id="page-114-1"></span>*No Included Containers* 

*Description* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

**10.1.12 EthIfSwitchPortGroup**

*SWS Item* **ECUC\_EthIf\_00057 :**  *Container Name* EthIfSwitchPortGroup

*SWS Item* **ECUC\_EthIf\_00069 :** 

*Type* EcucFunctionNameDef

controlled by the EthIf Controller.

EthIf\_SwitchPortGroupRequestMode.

controlled by

The host port shall be part of all EthIfSwitchPortGroups.

belonging to the slave switch.

*Description* This parameter provides a zero-based consecutive index of the Ethernet

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

index to identify an Ethernet Switch Port Group.

*Description* Defines how the EthIfSwitchRefOrPortGroupRef refering to a EthIfSwitchPortGroup shall

*Range* ETHIF\_SWITCH\_PORT\_GROUP\_CONTROL Used in case all ports in this group are

ETHIF\_SWITCH\_PORT\_GROUP\_LINK\_INFO Used in case all ports in this group are

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: only valid if a EthIfSwitchRefOrPortGroupRef refers to the

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Name* EthIfSwitchPortGroupRefSemantics

be interpreted.

*Type* EcucEnumerationParamDef

scope: local

*Name* EthIfPortRef

*Scope / Dependency* scope: local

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

The up link port of a master switch and the up link port of the slave switch shall be part of all EthIfSwitchPortGroups that contain EthSwtPorts

Switch Port Groups. Upper layer BSW modules and the EthIf itself use this

116 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

This container contains the configuration of EthIfTransceiver.

*Description* This parameter provides a zero-based consecutive index of the Ethernet

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* Reference to an Ethernet transceiver, which is handled by a specific

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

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

117 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Description* Reference to an Wireless Ethernet transceiver, which is handled by a specific Wireless Ethernet transceiver driver.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

<span id="page-116-0"></span>*No Included Containers* 

*Description* 

*Post-Build Variant* 

**10.1.13 EthIfTransceiver**

*Multiplicity* false

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Post-Build Variant Value* true

*Multiplicity* 0..1

*Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_EthIf\_00074 :**  *Name* EthIfWEthTrcvRef *Parent Container* EthIfTransceiver

*SWS Item* **ECUC\_EthIf\_00044 :**  *Name* EthIfEthTrcvRef *Parent Container* EthIfTransceiver

*SWS Item* **ECUC\_EthIf\_00042 :**  *Container Name* EthIfTransceiver

*SWS Item* **ECUC\_EthIf\_00043 :**  *Name* EthIfTransceiverIdx *Parent Container* EthIfTransceiver

118 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Scope / Dependency* scope: ECU

<span id="page-117-0"></span>**10.1.14 EthIfTrcvLinkStateChgConfig**

*SWS Item* **ECUC\_EthIf\_00018 :** 

*SWS Item* **ECUC\_EthIf\_00019 :** 

*Type* EcucFunctionNameDef

*Container Name* EthIfTrcvLinkStateChgConfig

*Name* EthIfTrcvLinkStateChgFunction *Parent Container* EthIfTrcvLinkStateChgConfig

*Description* Specifies link state change callback function

*Description* Specifies link state change callback function

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Configuration of transmit indication callback functions.

*Description* Specifies transmit indication callback function

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* true

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-117-1"></span>**10.1.15 EthIfTxConfirmationConfig**

*SWS Item* **ECUC\_EthIf\_00016 :**  *Container Name* EthIfTxConfirmationConfig

*SWS Item* **ECUC\_EthIf\_00017 :**  *Name* EthIfTxConfirmationFunction *Parent Container* EthIfTxConfirmationConfig

*Type* EcucFunctionNameDef

*Post-build time* X VARIANT-POST-BUILD

*Scope / Dependency* scope: local

*No Included Containers* 

119 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

120 of 120 Document ID 417: AUTOSAR\_SWS\_EthernetInterface - AUTOSAR confidential -

<span id="page-119-0"></span>**11 Not applicable requirements**

These requirements are not applicable to this specification (BSW00170).

**[SWS\_EthIf\_00999]**