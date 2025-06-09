2500Mbit Ethernet Support

Final to published

multiple cores

Switches

defined

Eth\_TimeStampQualType base type

Changed Document Status from

Support of host controllers with

Asynchronous frame transmission

Multicast MAC address handling in

Minor adaptions and corrections

 Quality of Service (QoS) support Ethernet statistics counter access

 Eth\_ControllerInit functionality merged into Eth\_Init API

to Default Error Tracer IRQ handler API removed

Asynchronous API gPTP Timestamp Support Enhanced Production Errors

Handling Registers

Change from Synchronous to

Development Error Tracer renamed

Changed Access to Statistic Frame

Timestamp improvements

1 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

**Document Title** Specification of Ethernet Driver

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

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

Release Management

**Document Identification No** 430

 Introduction of periodic call to Eth\_SetControllerMode

Area Networks) Editorial changes

Changes in API of

Editorial changes

documentation

filtering

EthIf\_SetPhysAddr

Support of VLANs (Virtual Local

Introduction of Eth\_GeneralTypes.h

asynchronous implementation

EthIf\_ProvideTxBuffer and

Removed chapter(s) on change

Configurable MAC address based

 Detection of lost Ethernet frames Buffer handling enhancement

 Description of buffer behaviour in Eth\_SetControllerMode extended.

detection for active controller before

Enhanced development error

Further post-build configurable

Improved description of 'XxxCtrlIdx'

 'Instance ID' removed from Version Info (concerns Eth\_GetVersionInfo

 Additional development error in Eth\_GetVersionInfo API

controller access

parameters

semantics

Initial Release

API)

Support of API deviation for

2 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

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

3 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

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

6 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

Currently, chapter [5](#page-12-0) [Dependencies to other modules](#page-12-0) does not describe the versions

of dependent modules. Thus, a version check will extend the chapter.

**Known Limitations**

7 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

<span id="page-6-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module Ethernet Driver.

This indicates the main task of the Ethernet Driver:

communication controller.

This specification specifies the functionality, API and the configuration of the

In the AUTOSAR Layered Software Architecture, the Ethernet Driver belongs to the *Microcontroller Abstraction Layer*, or more precisely, to the *Communication Drivers*.

Provide to the upper layer (Ethernet Interface) a hardware independent interface

controllers. Thus, the upper layer (Ethernet Interface) may access the underlying bus system in a uniform manner. The interface provides functionality for initialization, configuration and data transmission. The configuration of the Ethernet Driver however is bus specific, since it takes into account the specific features of the

A single Ethernet Driver module supports only one type of controller hardware, but several controllers of the same type. Additionally, the Ethernet Driver has to be able to be interoperable with the Switch Driver, if it is in a managed mode. In this case, a

interpretation by a Switch device afterwards. The Ethernet Driver's prefix requires a unique namespace. The Ethernet Interface can access different controller types using different Ethernet Drivers using this prefix. The decision which driver to use to access a particular controller is a configuration parameter of the Ethernet Interface.

comprising multiple equal controllers. This interface shall be uniform for all

special treatment of the Ethernet frame might be necessary to fit a specific

[Figure 1.1](#page-7-0) depicts the lower part of the Ethernet stack. One Ethernet Interface

accesses several controllers using one or several Ethernet Drivers.

8 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

Note: The Ethernet Driver is specified in a way that allows for object code delivery of the code module, following the "one-fits-all" principle, i.e. the entire configuration of the Ethernet Interface can be carried out without modifying any source code. Thus, the configuration of the Ethernet Driver can be carried out largely without detailed

<span id="page-7-0"></span>**Figure 1.1: Ethernet stack module overview**

knowledge of the Ethernet Driver software.

9 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

*Description:*

MCG Module Configuration Generator

TCP Transmission Control Protocol UDP User Datagram Protocol

Eth Ethernet Driver (AUTOSAR BSW module) EthIf Ethernet Interface (AUTOSAR BSW module)

EthTrcv Ethernet Transceiver Driver (AUTOSAR BSW module)

MII Media Independent Interface (standardized Interface provided by Ethernet controllers to access Ethernet transceivers)

EC Ethernet controller

ISR Interrupt Service Routine

*Abbreviation / Acronym:*

10 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

<span id="page-9-0"></span>**3 Related documentation**

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_COM.pdf

AUTOSAR\_SRS\_Ethernet.pdf

[4] Specification of Communication

[6] Specification of Ethernet Interface AUTOSAR\_SWS\_EthernetInterface.pdf

[7] Specification of Ethernet State Manager AUTOSAR\_SWS\_EthernetStateManager.pdf

AUTOSAR\_SWS\_EthernetTransceiver.pdf

[9] Specification of Socket Adapter AUTOSAR\_SWS\_SocketAdapter.pdf

[11] Specification of PDU Router AUTOSAR\_SWS\_PDURouter.pdf

[12] BSW Scheduler Specification AUTOSAR\_SWS\_Scheduler.pdf

[13] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

[14] Specification of Memory Mapping AUTOSAR\_SWS\_MemoryMapping.pdf

[15] Specification of Standard Types AUTOSAR\_SWS\_StandardTypes.pdf

[8] Specification of Ethernet Transceiver Driver

[10] Specification of UDP Network Management AUTOSAR\_SWS\_UDPNetworkManagement.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[5] Requirements on Ethernet Support in AUTOSAR

[3] AUTOSAR General Requirements on Basic Software Modules

<span id="page-9-1"></span>**3.1 Input documents** 

11 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

<span id="page-10-2"></span>[16] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_SWS\_DiagnosticEventManager

[18] Specification of ECU State Manager AUTOSAR\_SWS\_ECUStateManager.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-10-0"></span>**3.2 Related standards and norms**

[20] IEEE 802.3-2006

<span id="page-10-4"></span>[22] IETF RFC 2819

<span id="page-10-1"></span>**3.3 Related specification**

[17] Specification of Diagnostics Event Manager

[19] General Specification of Basic Software Modules

[21] IEC 7498-1 The Basic Model, IEC Norm, 1994

<span id="page-10-3"></span>[23] IEEE Standard 802.1AS™- 30 of March 2011

BSW General), which is also valid for Ethernet Driver.

required specification for Ethernet Driver.

<http://standards.ieee.org/getieee802/download/802.1AS-2011.pdf>

AUTOSAR provides a General Specification on Basic Software modules [19] (SWS

Thus, the specification SWS BSW General shall be considered as additional and

12 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

<span id="page-11-0"></span>**4 Constraints and assumptions**

execution must not be pre-empted by itself.

Transmission Control Protocol (TCP).

<span id="page-11-2"></span>asynchronous/synchronous behaviour.

**4.2 Applicability to car domains**

demanding use cases, i.e. for low data rates.

The Ethernet Driver module is only able to handle a single thread of execution. The

It is not possible to transmit data which exceeds the available buffer size of the used

controller. Longer data has to be transmitted using the Internet Protocol (IP) or

The [Ethernet BSW stack](#page-14-1) is intended to be used wherever high data rates are required but no hard real-time is required. Of course, it can also be used for less-

Depending on the Ethernet hardware, it may become necessary that implementations deviate from API specifications in respect to the

<span id="page-11-1"></span>**4.1 Limitations**

13 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

<span id="page-12-0"></span>**5 Dependencies to other modules**

Modules that use Ethernet Driver module:

Ethernet Transceiver Driver (EthTrcv)

Modules used by the Ethernet Driver module:

Ethernet Interface (EthIf)

Dependencies to other Modules:

This chapter lists the modules interacting with the Ethernet Driver module.

On certain systems the controller might share resources with other

BSW Scheduler mechanisms for data consistency and main function handling.

components (e.g. the MCU, Port), and may depend on their configuration. If those resources are within scope of the other modules (e.g. PLL configuration,

memory mapping, etc.) the Ethernet Driver module does not take care of configuring those components but requires their preceding initialization.

SWS\_Eth\_00248, SWS\_Eth\_00252

SWS\_Eth\_00249, SWS\_Eth\_00250, SWS\_Eth\_00253, SWS\_Eth\_00254

SWS\_Eth\_00249, SWS\_Eth\_00250, SWS\_Eth\_00253, SWS\_Eth\_00254

SWS\_Eth\_00248, SWS\_Eth\_00252

SWS\_Eth\_00026, SWS\_Eth\_00226, SWS\_Eth\_00233, SWS\_Eth\_91002, SWS\_Eth\_91003, SWS\_Eth\_91004, SWS\_Eth\_91005, SWS\_Eth\_91006

14 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

<span id="page-13-0"></span>**6 Requirements traceability**

SRS\_BSW\_00101 The Basic Software Module shall

SRS\_BSW\_00323 All AUTOSAR Basic Software

SRS\_BSW\_00369 All AUTOSAR Basic Software

SRS\_BSW\_00416 The sequence of modules to be

SRS\_Eth\_00127 The Ethernet Driver shall provide

statistic counter values

API

**Requirement Description Satisfied by**

SRS\_Eth\_00053 SWS shall specify configuration SWS\_Eth\_00251, SWS\_Eth\_00255

be able to initialize variables and

Modules shall check passed API

Modules shall not return specific development error codes via the

initialized shall be configurable

SRS\_ETH\_00086 - SWS\_Eth\_91001

hardware in a separate initialization function

parameters for validity

15 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

Furthermore a Switch device might be connected to a dedicated controller index of an Ethernet Driver. This scenario leads to additional interaction between the Switch Driver and the Ethernet Driver [\[Figure 7.2\]](#page-15-1). The Ethernet Driver ask the Switch Driver for a special treatment to ensure that the current Ethernet frame could be managed

<span id="page-14-0"></span>**7 Functional specification**

<span id="page-14-2"></span>**Figure 7.1: Basic Structure of the [Ethernet BSW stack](#page-14-1)**

in the Switch later on.

As part of the AUTOSAR Layered Software Architecture according to [Figure 7.1,](#page-14-2) the Ethernet BSW modules also form a layered software stack. [Figure 7.1](#page-14-2) depicts the basic structure of this Ethernet BSW stack. The Ethernet Interface module accesses several controllers using the Ethernet Driver layer, which can be made up of several

<span id="page-14-1"></span>**7.1 Ethernet BSW stack**

Ethernet Drivers modules.

16 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

Users of the Ethernet Driver identify controller resources using an indexing scheme

<span id="page-15-1"></span>**Figure 7.2: HW/SW basic structure including Switch device**

<span id="page-15-0"></span>**7.1.1 Indexing scheme**

as depicted in [Figure 7.3.](#page-15-2)

<span id="page-15-2"></span>**Figure 7.3: Ethernet Driver indexing scheme**

[SWS\_Eth\_00003] ⌈

17 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

For transmissions the Ethernet Controller shall enable hardware capabilities for the

transmission buffers fulfill the memory alignment requirements for all AUTOSAR data

The Ethernet Driver is using a zero-based index to abstract the access for upper software layers. The parameter Eth\_CtrlIdx within configuration corresponds to

A buffer index (BufIdx) indentifies an Ethernet buffer processed by Ethernet Driver API functions. Each controller's buffers are identified by buffer indexes 0 to (n-1) where n is the number of buffers processed by the corresponding controller. Buffer indexes are valid within a tuple <CtrlIdx, BufIdx> only. A BufIdx uniquely identifies the

This chapter lists requirements that shall be fulfilled by Ethernet Driver module

The Ethernet Driver module environment comprises all modules which are calling

The Ethernet Driver module shall support pre-compile time, link time and post-build

The header file *Eth.h* shall include a software and specification version number. ⌋()

The Ethernet Driver module shall perform a consistency check between code files and header files based on pre-process-checking the version numbers of related code

In case development error detection is enabled for the Ethernet Driver module: The Ethernet Driver module shall check API parameters for validity and report detected

None of the Ethernet Driver module header files shall define global variables. ⌋()

The Ethernet Driver shall ensure that the base addresses of all reception and

calculation of protocol checksums (offloading) according to the following list:

parameter CtrlIdx used in the API. ⌋()

<span id="page-16-0"></span>buffer used for an Ethernet Driver. ⌋()

interfaces of the Ethernet Driver module.

[SWS\_Eth\_00004] ⌈

**7.1.2 Requirements**

implementations.

[SWS\_Eth\_00005] ⌈

time configuration. ⌋()

[SWS\_Eth\_00006] ⌈

[SWS\_Eth\_00007] ⌈

[SWS\_Eth\_00008] ⌈

errors to the DET. ⌋()

[SWS\_Eth\_00011] ⌈

[SWS\_Eth\_00218] ⌈

[SWS\_Eth\_00216] ⌈

DET API functions are specified in [\[16\].](#page-10-2)

types of the respective platform. ⌋()

files and header files. ⌋()

18 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

a) for IPv4 frames if EthCtrlEnableOffloadChecksumIPv4 is set to TRUE b) for ICMP frames if EthCtrlEnableOffloadChecksumICMP is set to TRUE c) for TCP frames if EthCtrlEnableOffloadChecksumTCP is set to TRUE d) for UDP frames if EthCtrlEnableOffloadChecksumUDP is set to TRUE.

a) for IPv4 frames if EthCtrlEnableOffloadChecksumIPv4 is set to TRUE b) for ICMP frames if EthCtrlEnableOffloadChecksumICMP is set to TRUE c) for TCP frames if EthCtrlEnableOffloadChecksumTCP is set to TRUE d) for UDP frames if EthCtrlEnableOffloadChecksumUDP is set to TRUE.

⌋()

list:

fields. ⌋()

[SWS\_Eth\_00217] ⌈

[SWS\_Eth\_00176] ⌈

[SWS\_Eth\_00243] ⌈

been enabled). ⌋ ()

[SWS\_Eth\_00256]⌈

[SWS\_Eth\_00244] ⌈

[SWS\_Eth\_00247]⌈

the transmission failed.⌋ ()

functionalities (see document [\[23\]](#page-10-3)). ⌋()

In all other cases, the Ethernet Controller shall not manipulate the checksum fields.

For reception the Ethernet Controller shall enable hardware capabilities to discard frames with mismatching protocol checksums (offloading) according to the following

In all other cases, the Ethernet Controller shall not consider the protocol checksum

The Global Time interfaces shall be used to access the time synchronization

Ethernet SW Driver shall call EthIf\_TxConfirmation with Result set to E\_OK to indicate a successful transmission; either from the Interrupt routine (in interrupt mode) or from the Eth\_TxConfirmation routine in polling mode (if the notification has

Ethernet SW Driver shall call EthIf\_TxConfirmation with Result set to E\_NOT\_OK if

The call to EthIf\_TxConfirmation with Result set to E\_NOT\_OK shall allow the upper layer to implement a simple locking scheme. It can rely on the fact that every time

Ethernet SW Driver shall call EthIf\_RxIndication to indicate a successful reception either from the Interrupt routine (in interrupt mode) or from the Eth\_Receive routine in

Eth\_Transmit is called, EthIf\_TxConfirmation will be called afterwards.

polling mode (please refer to SWC\_ETH\_0096) ⌋()

The Switch Driver management API's:

EthSwt\_EthRxProcessFrame(), EthSwt\_EthRxFinishedIndication(), EthSwt\_EthTxPrepareFrame(), EthSwt\_EthTxAdaptBufferLength(), EthSwt\_EthTxProcessFrame() and EthSwt\_EthTxFinishedIndication()

19 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

shall be used to to inform the Switch Driver about a required special treatment for Switch management purpose (see document AUTOSAR\_SWS\_EthernetInterface).

The Ethernet Driver module shall provide an XML file that contains the data, which is required for the SW identification (it shall contain the vendor identification, module ID and software version information), configuration and integration process. This file should describe vendor specific configuration parameters as well as it should contain

The MCG shall read the ECU configuration description of the Ethernet Driver module(s). Ethernet Driver related configuration data is contained in the Ethernet

The MCG shall ensure the consistency of the generated configuration data. ⌋()

configuration time. None of the communication parameters shall be calculated at

The start address of post-build time configuration data shall be passed during module

An assignment of those configuration classes to configuration parameters can be

A detailed description of all Ethernet Driver related configuration parameters can be

The configuration of the Ethernet Driver module shall be calculated at ECU

<span id="page-18-0"></span>⌋()

**7.1.3 Configuration description**

recommended configuration parameter values. ⌋()

Driver module configuration description. ⌋()

[SWS\_Eth\_00012] ⌈

[SWS\_Eth\_00125] ⌈

[SWS\_Eth\_00126] ⌈

[SWS\_Eth\_00013 ]⌈

[SWS\_Eth\_00014] ⌈

found in chapter [10.](#page-68-0)

initialization (see chapter [8.3.1\)](#page-37-1). ⌋()

found in chapter [10](#page-68-0) of this document.

runtime. ⌋()

20 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

Extended production errors are handled as events of the Diagnostic Event Manager.

assigned externally by the configuration of the Diagnostic Event Manager, and are

The event IDs are defined in the following tables, while the actual values are

*Type or error Relevance Related error code Value* 

<span id="page-19-0"></span>**7.2 Error classification**

<span id="page-19-1"></span>**7.2.1 Development Errors**

Invalid controller index Development

Invalid parameter Development

Invalid mode Development

error

error

error

error

error

Development

Development

[SWS\_Eth\_00016] ⌈

Eth module or controller was not

Invalid pointer in parameter list

**7.2.2 Runtime Errors**

**7.2.3 Transient Faults**

<span id="page-19-3"></span>There are no runtime errors.

<span id="page-19-4"></span>There are no transient faults.

**7.2.4 Production Errors**

<span id="page-19-5"></span>There are no production errors.

**7.2.5 Extended Production Errors**

included in the module via Dem.h.

initialized

<span id="page-19-2"></span>⌋()

AUTOSAR CP R19-11

*[hex]*

ETH\_E\_INV\_CTRL\_IDX 0x01

ETH\_E\_UNINIT 0x02

ETH\_E\_PARAM\_POINTER 0x03

ETH\_E\_INV\_PARAM 0x04

ETH\_E\_INV\_MODE 0x05

Fail When access to the Ethernet Controller fails the module

Fail When lost frames are detected the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM. Pass When Ethernet Controller is successfully initialized the

Fail When invalid frames are detected the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM. Pass When Ethernet Controller is successfully initialized the

> module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

> module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

Pass When access to the Ethernet Controller succeds the

shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM.

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

21 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

[SWS\_Eth\_00173] ⌈

*Detection Criteria:*

[SWS\_Eth\_00174] ⌈

*Detection Criteria:*

[SWS\_Eth\_00219] ⌈

*Detection Criteria:*

*Secondary Parameters:* None. *Time Required:* None. *Monitor Frequency* None.

*Secondary Parameters:* None. *Time Required:* None. *Monitor Frequency* None.

*Error Name:* ETH\_E\_CRC *Short Description:* CRC Failure

⌋()

⌋()

⌋()

*Secondary Parameters:* None. *Time Required:* None. *Monitor Frequency* None.

*Error Name:* ETH\_E\_ACCESS

*Short Description:* Ethernet Controller Access Failure.

*Error Name:* ETH\_E\_RX\_FRAMES\_LOST

*Short Description:* Ethernet Frames Lost.

*Long Description:* Monitors the access to the Ethernet Controller.

DEM.

*Long Description:* Monitors the loss of Ethernet frames during reception.

DEM.

DEM.

*Long Description:* Monitors invalid Ethernet frames during reception.

22 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

[SWS\_Eth\_00220] ⌈

*Detection Criteria:*

⌋()

⌋()

⌋()

*Secondary Parameters:* None. *Time Required:* None.

*Monitor Frequency* None.

*Secondary Parameters:* None. *Time Required:* None. *Monitor Frequency* None.

*Error Name:* ETH\_E\_ALIGNMENT *Short Description:* Frame Alignment Error *Long Description:* Monitors alignment errors.

[SWS\_Eth\_00221] ⌈

*Detection Criteria:*

[SWS\_Eth\_00222] ⌈

*Detection Criteria:*

*Secondary Parameters:* None. *Time Required:* None. *Monitor Frequency* None.

*Error Name:* ETH\_E\_UNDERSIZEFRAME

*Error Name:* ETH\_E\_OVERSIZEFRAME *Short Description:* Frame Size Overflow

*Long Description:* Monitors undersize Ethernet frames during reception.

*Long Description:* Monitors oversize Ethernet frames during reception.

DEM.

DEM.

DEM.

Fail When invalid frames are detected the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM. Pass When Ethernet Controller is successfully initialized the

Fail When invalid frames are detected the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM. Pass When Ethernet Controller is successfully initialized the

Fail When invalid frames are detected the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM. Pass When Ethernet Controller is successfully initialized the

> module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

> module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

> module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

*Short Description:* Frame Size Underflow

Fail When frame collisions are detected the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM. Pass When Ethernet Controller is successfully initialized the

Fail When fram collisions are detected the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM. Pass When Ethernet Controller is successfully initialized the

Fail When frame collisions are detected the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM. Pass When Ethernet Controller is successfully initialized the

> module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

> module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

> module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

23 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

[SWS\_Eth\_00223] ⌈

*Detection Criteria:*

[SWS\_Eth\_00224] ⌈

*Detection Criteria:*

[SWS\_Eth\_00225] ⌈

*Detection Criteria:*

*Secondary Parameters:* None. *Time Required:* None. *Monitor Frequency* None.

*Secondary Parameters:* None. *Time Required:* None. *Monitor Frequency* None.

⌋()

⌋()

⌋()

*Secondary Parameters:* None. *Time Required:* None. *Monitor Frequency* None.

*Error Name:* ETH\_E\_SINGLECOLLISION *Short Description:* Single Frame Collision

*Error Name:* ETH\_E\_MULTIPLECOLLISION

*Long Description:* Monitors Ethernet multiple frame collision.

*Short Description:* Multiple Frame Collision

*Error Name:* ETH\_E\_LATECOLLISION *Short Description:* Late Frame Collision

*Long Description:* Monitors Ethernet late frame collision.

*Long Description:* Monitors Ethernet single frame collision.

DEM.

DEM.

DEM.

24 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

<span id="page-23-0"></span>**8 API specification**

<span id="page-23-1"></span>**8.1 Imported types** 

**[SWS\_Eth\_00026]**⌈

Eth\_GeneralTypes

<span id="page-23-2"></span>⌋(SRS\_Eth\_00127)

**8.2 Type definitions**

<span id="page-23-3"></span>**8.2.1 Eth\_ConfigType**

**[SWS\_Eth\_00156]**⌈

Std

Dem

This chapter lists all types included from the following modules:

*Module Header File Imported Type*

ComStack\_Types ComStack\_Types.h BufReq\_ReturnType

Rte\_Dem\_Type.h Dem\_EventIdType

Eth\_GeneralTypes.h Eth\_BufIdxType

Eth\_GeneralTypes.h Eth\_CounterType

Eth\_GeneralTypes.h Eth\_FilterActionType

Eth\_GeneralTypes.h Eth\_DataType

Eth\_GeneralTypes.h Eth\_FrameType

Eth\_GeneralTypes.h Eth\_ModeType

Eth\_GeneralTypes.h Eth\_RxStatsType

Eth\_GeneralTypes.h Eth\_RxStatusType

Eth\_GeneralTypes.h Eth\_TimeStampType

Eth\_GeneralTypes.h Eth\_TxStatsType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

Eth\_GeneralTypes.h Eth\_TimeStampQualType

Eth\_GeneralTypes.h Eth\_TxErrorCounterValuesType

Rte\_Dem\_Type.h Dem\_EventStatusType

25 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

ETH\_STATE\_UNINIT 0x00 Driver is not yet configured

*Description* Status supervision used for Development Error Detection. The state shall be available

ETH\_STATE\_INIT 0x01 Driver is configured

*Name* Eth\_ConfigType

*Description* Implementation specific structure of the post build configuration

DOWN 0x00 disable the Ethernet communication channel and set its

ACTIVE 0x01 enable the Ethernet communication channel and set its

This is an generic type and used in the layers of the Ethernet communication stack (e.g. EthIf, Eth, EthSwt, EthTrcv) to enable and disable, respectively, the Ethernet communcation channel and set the corresponding hardware (e.g. Ethernet controller, Ethernet Switch port, Ethernet transceiver) to an lowpower sleep and power on mode,

corresponding hardware to an lowpower sleep mode

corresponding hardware to an power on mode

*Kind* Structure

*Available via* Eth.h

**8.2.2 Eth\_ModeType**

*Name* Eth\_ModeType

ETH\_MODE\_

ETH\_MODE\_

respectively.

*via* Eth\_GeneralTypes.h

**8.2.3 Eth\_StateType**

*Name* Eth\_StateType

for debugging.

*via* Eth\_GeneralTypes.h

*Kind* Enumeration

**[SWS\_Eth\_00159]**⌈

*Kind* Enumeration

**[SWS\_Eth\_00158]**⌈

<span id="page-24-0"></span>⌋()

*Range*

*Description*

*Available* 

<span id="page-24-1"></span>⌋()

*Range*

*Available* 

⌋()

26 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Description* This type defines the Ethernet frame type used in the Ethernet frame header

*Basetype Variation*

uint32 32 bit CPU

depends on the used CPU.

*Name* Eth\_BufIdxType

*Description* Ethernet buffer identifier type.

*Available via* Eth\_GeneralTypes.h

*Kind* Type

*Derived from* uint32

uint16 8 or 16 bit CPU

uint8 8, 16 or 32 bit CPU

*Description* This type defines the Ethernet data type used for data transmission. Its definition

<span id="page-25-0"></span>**8.2.4 Eth\_FrameType**

*Name* Eth\_FrameType

*Available via* Eth\_GeneralTypes.h

**[SWS\_Eth\_00160]**⌈

*Kind* Type

*Derived from* uint16

**8.2.5 Eth\_DataType**

**[SWS\_Eth\_00161]**⌈

*Kind* Type

*Derived from*

*Available* 

<span id="page-25-2"></span>⌋()

⌋()

*Name* Eth\_DataType

*via* Eth\_GeneralTypes.h

**8.2.6 Eth\_BufIdxType**

**[SWS\_Eth\_00175]**⌈

<span id="page-25-1"></span>⌋()

ETH\_RECEIVED 0x00 Ethernet frame has been received, no

ETH\_NOT\_RECEIVED 0x01 Ethernet frame has not been received, no

DATA\_AVAILABLE 0x02 Ethernet frame has been received, more

FILTER 0x00 add the MAC address to the filter, meaning allow reception

FROM\_FILTER 0x01 remove the MAC address from the filter, meaning

*Description* The Enumeration Type Eth\_FilterActionType describes the action to be taklen for the

reception is blocked in the lower layer

*Description* Used as out parameter in Eth\_Receive() indicates whether a frame has been received and if so, whether more frames are available or frames got lost.

further frames available

further frames available

frames are available

27 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

<span id="page-26-0"></span>**8.2.7 Eth\_RxStatusType**

*Name* Eth\_RxStatusType

*via* Eth\_GeneralTypes.h

**8.2.8 Eth\_FilterActionType**

*Name* Eth\_FilterActionType

*via* Eth\_GeneralTypes.h

**8.2.9 Eth\_TimeStampQualType**

**[SWS\_Eth\_00177]**⌈

ETH\_ADD\_TO\_

ETH\_REMOVE\_

MAC address given in \*PhysAddrPtr.

**[SWS\_Eth\_00163]**⌈

*Kind* Enumeration

ETH\_RECEIVED\_MORE\_

*Kind* Enumeration

**[SWS\_Eth\_00162]**⌈

*Range*

*Available* 

<span id="page-26-1"></span>⌋()

*Range*

*Available* 

<span id="page-26-2"></span>⌋()

28 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Comment* 32 bit LSB of the 48 bits Seconds part of the time

*Comment* 16 bit MSB of the 48 bits Seconds part of the time

absolute calendar time. The absolute time starts at 1970-01-01. 0 to 281474976710655s == 3257812230d [0xFFFF FFFF FFFF]

[0x3FFF FFFF] Bit 30 and 31 reserved, default: 0

Variables of this type are used for expressing time stamps including relative time and

0 to 999999999ns [0x3B9A C9FF] invalid value in nanoseconds: [0x3B9A CA00] to

ETH\_VALID 0 --

ETH\_INVALID 1 --

ETH\_UNCERTAIN 2 --

Invalid values, the upper layer shall discard the time stamp.

Depending on the HW, quality information regarding the evaluated time stamp might be supported. If not supported, the value shall be always Valid. For Uncertain and

*Name* Eth\_TimeStampQualType

*via* Eth\_GeneralTypes.h

<span id="page-27-0"></span>**8.2.10 Eth\_TimeStampType**

*Name* Eth\_TimeStampType

nanoseconds

seconds

secondsHi

*via* Eth\_GeneralTypes.h

*Type* uint32

*Type* uint32

*Type* uint16

*Comment* Nanoseconds part of the time

**[SWS\_Eth\_00178]**⌈

*Kind* Structure

*Elements*

*Description*

*Available* 

⌋()

*Kind* Enumeration

*Range*

*Description*

*Available* 

⌋()

29 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Comment* IngressTimeStampSync2 - IngressTimeStampSync1

*Comment* OriginTimeStampSync2[FUP2] - OriginTimeStampSync1[FUP1]

<span id="page-28-0"></span>**8.2.11 Eth\_TimeIntDiffType**

*Kind* Structure

*Name* Eth\_TimeIntDiffType

diff

sign

*Available via* Eth\_GeneralTypes.h

**8.2.12 Eth\_RateRatioType**

*Name* Eth\_RateRatioType

*Available via* Eth\_GeneralTypes.h

**8.2.13 Eth\_MacVlanType**

**[SWS\_Eth\_91001]**⌈

IngressTimeStampDelta

OriginTimeStampDelta

*Type* Eth\_TimeIntDiffType

*Type* Eth\_TimeIntDiffType

*Description* Variables of this type are used to express frequency ratios.

**[SWS\_Eth\_00180]**⌈

*Elements*

<span id="page-28-2"></span>⌋()

*Kind* Structure

*Type* Eth\_TimeStampType

*Comment* Positive (True) / negative (False) time

*Comment* time difference

*Description* Variables of this type are used to express time differences.

*Type* boolean

**[SWS\_Eth\_00179]**⌈

*Elements*

<span id="page-28-1"></span>⌋()

30 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Comment* dropped packets due to buffer overrun

*Comment* dropped packets due to CRC errors

*Name* Eth\_MacVlanType

MacAddr

VlanId

SwitchPort

of the switch.

*via* Eth\_GeneralTypes.h

<span id="page-29-0"></span>⌋(SRS\_ETH\_00086)

**[SWS\_Eth\_91007]**⌈

*Kind* Structure

**8.2.14 Eth\_CounterType**

*Name* Eth\_CounterType

DropPktBufOverrun

*Type* uint32

*Type* uint32

DropPktCrc

} Eth\_MacVlanType;

representing the EthSwitchPortIdx.

*Size* 6

*Type* uint16

*Type* uint32

*Comment* Specifies the VLAN address 0..65535

0x80000001->Port31+Port0)

typedef struct { uint8 MacAddr[6U]; uint16 VlanId; uint32 SwitchPort;

*Type* Array of uint8

*Comment* Specifies the MAC address [0..255,0..255,0..255,0..255,0..255,0..255]

*Comment* Specifies the ports of the switch as bit mask (0x00000001->Port0,

This type is used to read out addresses from the address resolution logic (ARL) table

In case of Macaddr contains a Multicast Address MacVlanType.SwitchPort shall be handled as Bitmask, each bit represents a Switch Port, Bit 0 represents EthSwichtPort Idx = 0 , Bit 1 represents EthSwichtPortIdx = 1 and so on. In case of Macaddr contains

not a Multicast Address MacVlanType.SwitchPort shall be handled as a value

*Kind* Structure

*Elements*

*Description*

*Available* 

*Elements*

number of undersize packets which were less than 64 octets long (excluding framing bits, but including FCS octets) and were otherwise

number of oversize packets which are longer than 1518 octets (excluding framing bits, but including FCS octets) and were otherwise well formed.

The number of inbound packets which were chosen to be discarded even though no errors had been detected to prevent their being deliverable to a higher-layer protocol. One possible reason for discarding such a packet could be to free up buffer space. (see IETF RFC 2233 ifInDiscards)

The number of outbound packets which were chosen to be discarded even though no errors had been detected to prevent their being

free up buffer space. (see IETF RFC 2233 ifOutDiscards)

transmitted. One possible reason for discarding such a packet could be to

*Comment* number of alignment errors, i.e. packets which are received and are not an integral number of octets in length and do not pass the CRC.

*Comment* SQE test error according to IETF RFC1643 dot3StatsSQETestErrors

well formed. (see IETF RFC 1757)

(see IETF RFC 1757)

31 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Comment* total number of erroneous inbound packets

*Comment* total number of erroneous outbound packets

UndersizePkt

*Comment*

OversizePkt

*Comment*

AlgnmtErr

SqeTestErr

DiscInbdPkt

*Comment*

ErrInbdPkt

DiscOtbdPkt

*Comment*

ErrOtbdPkt

SnglCollPkt

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

Single collision frames: A count of successfully transmitted frames on a particular interface for which transmission is inhibited by exactly one collision. (see IETF RFC1643 dot3StatsSingleCollisionFrames)

Multiple collision frames: A count of successfully transmitted frames on a particular interface for which transmission is inhibited by more than one collision. (see IETF RFC1643 dot3StatsMultipleCollisionFrames)

Number of deferred transmission: A count of frames for which the first transmission attempt on a particular interface is delayed because the medium is busy. (see IETF RFC1643 dot3StatsDeferredTransmissions)

Number of late collisions: The number of times that a collision is detected on a particular interface later than 512 bit-times into the transmission of a

packet. (see IETF RFC1643 dot3StatsLateCollisions)

32 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Description* Statistic counter for diagnostics.

*via* Eth\_GeneralTypes.h

*Available* 

⌋()

*Comment* hardware dependent counter value

*Comment* hardware dependent counter value

*Comment* hardware dependent counter value

*Comment* hardware dependent counter value

*Comment*

MultCollPkt

*Comment*

DfrdPkt

*Comment*

LatCollPkt

*Comment*

HwDepCtr0

HwDepCtr1

HwDepCtr2

HwDepCtr3

The total number of events in which packets were dropped by the probe due to lack of resources. Also described in IETF RFC 2819 MIB ether

The total number of octets of data (including those in bad packets)

Also described in IETF RFC 2819 MIB etherStatsOctets.

received on the network (excluding framing bits but including FCS octets).

The total number of packets (including bad packets, broadcast packets, and multicast packets) received. Also described in IETF RFC 2819 MIB

The total number of good packets received that were directed to the broadcast address. Also described in IETF RFC 2819 MIB etherStats

The total number of good packets received that were directed to a multicast address. Also described in IETF RFC 2819 MIB etherStats

The total number of packets received that had a length of bertween 64 and 1518 octets that had either a bad Frame Check Sequence (FCS) with an integral number of octets (FCS Error) or a bad FCS with a non-integral number of octets (Alignment Error). Also described in IETF RFC 2819

33 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

MIB etherStatsCRCAlignErrors

<span id="page-32-0"></span>**8.2.15 Eth\_RxStatsType**

*Name* Eth\_RxStatsType

RxStatsDropEvents

*Type* uint32

StatsDropEvents.

etherStatsPkts

BroadcastPkts

MulticastPkts.

*Comment*

*Comment*

RxStatsPkts

*Comment*

*Comment*

*Comment*

*Comment*

RxStatsOctets

*Type* uint32

*Type* uint32

RxStatsBroadcastPkts

*Type* uint32

RxStatsMulticastPkts

RxStatsCrcAlignErrors

*Type* uint32

*Type* uint32

**[SWS\_Eth\_91002]**⌈

*Kind* Structure

*Elements*

The total number of packets received that were less than 64 octets long (excluding framing bits, but including FCS octets) and were otherwise well formed. Also described in IETF RFC 2819 MIB etherStatsUndersizePkts.

The total number of packets received that were longer than 1518 octets (excluding framing bits, but including FCS octets) and were otherwise well formed. Also described in IETF RFC 2819 MIB etherStatsOversizePkts

The total number of packets received that were less than 64 octets in length (excluding framing bits but including FCS octets) and had either a bad Frame Check Sequence (FCS) with an integral number of octets (FCS Error) or a bad FCS with a non-integral number of octets (Alignment Error). Also described in IETF RFC 2819 MIB etherStatsFragments.

The total number of packets received that were longer than 1518 octets, and had either a bad Frame Check Sequence (FCS) with an integral number of octets (FCS Error) or a bad FCS with a non-integral number of octets (Alignment Error). Also described in IETF RFC 2819 MIB ether

segment. Also described in IETF RFC 2819 MIB etherStatsCollisions

The total number of packets (including bad packets) received that were 64 octets in length. Also described in IETF RFC 2819 MIB etherStats

The total number of packets (including bad packets) received that were between 65 and 127 octets in length. Also described in IETF RFC 2819

*Comment* The best estimate of the total number of collisions on this Ethernet

34 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

MIB etherStatsPkts65to127Octets

RxStatsUndersizePkts

*Type* uint32

RxStatsOversizePkts

*Type* uint32

RxStatsFragments

*Type* uint32

*Comment*

*Comment*

*Comment*

*Comment*

RxStatsJabbers

*Type* uint32

RxStatsCollisions

*Type* uint32

RxStatsPkts64Octets

RxStatsPkts65to127Octets

RxStatsPkts128to255Octets

*Type* uint32

*Type* uint32

*Comment*

*Comment*

StatsJabbers.

Pkts64Octets

The total number of packets (including bad packets) received that were between 128 and 255 octets in length. Also described in IETF RFC 2819

The total number of packets (including bad packets) received that were between 256 and 511 octets in length. Also described in IETF RFC 2819

The total number of packets (including bad packets) received that were between 512 and 1023 octets in length. Also described in IETF RFC 2819

The total number of packets (including bad packets) received that were between 1024 and 1518 octets in length. Also described in IETF RFC

MIB etherStatsPkts128to255Octets

MIB etherStatsPkts256to511Octets

MIB etherStatsPkts512to1023Octets

2819 MIB etherStatsPkts1024to1518Octets

*Comment* The number of subnetwork-unicast packets delivered to a higher-layer protocol. Also described in IETF RFC1213 MIB ifInUcastPkts

35 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Comment* The total number of octets transmitted out of the interface, including

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

RxUnicastFrames

*Type* uint32

*Description* Statistic counter for diagnostics.

*via* Eth\_GeneralTypes.h

*Available* 

<span id="page-34-0"></span>⌋(SRS\_Eth\_00127)

**[SWS\_Eth\_91003]**⌈

*Kind* Structure

*Elements*

**8.2.16 Eth\_TxStatsType**

*Name* Eth\_TxStatsType

TxNumberOfOctets

*Type* uint32

RxStatsPkts256to511Octets

RxStatsPkts512to1023Octets

RxStatsPkts1024to1518Octets

*Comment*

*Comment*

*Comment*

*Comment*

framing characters. Also described in IETF RFC1213 MIB ifOutOctets.

The total number of packets that higher-level protocols requested be transmitted to a non-unicast (i.e., a subnetwork-broadcast or subnetworkmulticast) address, including those that were discarded or not sent. Also

The total number of packets that higher-level protocols requested be transmitted to a subnetwork-unicast address, including those that were discarded or not sent. Also described in IETF RFC1213 MIB ifOutUcast

The number of outbound packets which were chosen to be discarded even though no errors had been detected to prevent their being

*Comment* transmitted because of errors. Also described in IETF RFC1213 MIB ifOut

*Comment* A count of frames for which the first transmission attempt on a particular

interface is delayed because the medium is busy. The count represented

transmitted. One possible reason for discarding such a packet could be to free up buffer space. Also described in IETF RFC1213 MIB ifOutDiscards

described in IETF RFC1213 MIB ifOutNUcastPkts

TxNUcastPkts

*Comment*

*Comment*

*via* Eth\_GeneralTypes.h

*Available* 

⌋(SRS\_Eth\_00127)

**[SWS\_Eth\_91004]**⌈

*Kind* Structure

*Elements*

TxUniCastPkts

*Type* uint32

*Description* Statistic counter for diagnostics.

<span id="page-35-0"></span>**8.2.17 Eth\_TxErrorCounterValuesType**

*Name* Eth\_TxErrorCounterValuesType

TxDroppedNoErrorPkts

*Type* uint32

TxDroppedErrorPkts

*Type* uint32

TxDeferredTrans

*Type* uint32

Errors

*Comment*

Pkts.

*Type* uint32

36 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

by an instance of this object does not include frames involved in collisions. Also described in IETF RFC1643 MIB dot3StatsDeferred

A count of successfully transmitted frames on a particular interface for which transmission is inhibited by exactly one collision. A frame that is

corresponding instance of either the TxUniCastPkts and TxNUcastPkts and is not counted by the corresponding instance of the TxMultiple Collision object. Also described in IETF RFC1643 MIB dot3StatsSingle

A count of successfully transmitted frames on a particular interface for which transmission is inhibited by more than one collision. A frame that is

corresponding instance of either the TxUniCastPkts and TxNUcastPkts and is not counted by the corresponding instance of the TxSingleCollision object. Also described in IETF RFC1643 MIB dot3StatsMultipleCollision

The number of times that a collision is detected on a particular interface later than 512 bit-times into the transmission of a packet. Five hundred and twelve bit-times corresponds to 51.2 microseconds on a 10 Mbit/s system. A (late) collision included in a count represented by an instance of this object is also considered as a (generic) collision for purposes of other collision-related statistics. Also described in IETF RFC1643 MIB

A count of frames for which transmission on a particular interface fails due to excessive collisions. Also described in IETF RFC1643 MIB

counted by an instance of this object is also counted by the

counted by an instance of this object is also counted by the

Transmissions

CollisionFrames

Frames.

dot3StatsLateCollisions

dot3StatsExcessiveCollisions

TxSingleCollision

*Type* uint32

TxMultipleCollision

*Type* uint32

*Comment*

*Comment*

TxLateCollision

*Comment*

*Comment*

*via* Eth\_GeneralTypes.h

*Available* 

⌋(SRS\_Eth\_00127)

*Type* uint32

TxExcessiveCollison

*Type* uint32

*Description* Statistic counters for diagnostics.

37 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

38 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

The function shall check the access to the Ethernet controller. If the check fails, the

The function shall change the state of the component from ETH\_STATE\_UNINIT to

The function shall store the access to the configuration structure for subsequent API

The function shall for all configured Ethernet controllers in the current EthConfigSet:

Configure all transmit / receive resources (e.g. buffer initialization)

delete all pending transmit and receive requests⌋()

function shall raise the production error ETH\_E\_ACCESS.⌋()

Configure all controller configuration parameters (e.g. interrupts, frame length,

<span id="page-37-0"></span>**8.3 Function definitions**

*Service Name* Eth\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Eth.h

Disable all controller

frame filter, ...)

Clear pending Ethernet interrupts

[SWS\_Eth\_00028]⌈

[SWS\_Eth\_00034] ⌈

[SWS\_Eth\_00029]⌈

ETH\_STATE\_INIT. ⌋()

[SWS\_Eth\_00039] ⌈

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**8.3.1 Eth\_Init**

*Syntax*

⌋()

calls. ⌋()

**[SWS\_Eth\_00027]**⌈

<span id="page-37-1"></span>This is a list of functions provided for upper layer modules.

)

*Description* Initializes the Ethernet Driver

void Eth\_Init (

*Parameters (in)* CfgPtr Points to the implementation specific structure

const Eth\_ConfigType\* CfgPtr

39 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

If development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise the

Put the controller in the specified mode given in the parameter 'CtrlMode'

Reset all transmit and receive buffers (i.e. ignore all pending

o Upon mode ETH\_MODE\_DOWN the driver shall: Disable the Ethernet controller

o Upon mode ETH\_MODE\_ACTIVE:

transmission and reception requests)

Enable all transmit and receive buffers

Enable the Ethernet controller⌋()

[SWS\_Eth\_00031]⌈

**[SWS\_Eth\_00041]**⌈

*Service ID [hex]* 0x03

*(inout)* None

*(out)* None

*Available via* Eth.h

[SWS\_Eth\_00042] ⌈ The function shall:

[SWS\_Eth\_00043] ⌈

*Return value* Std\_Return-

Type

*Description* Enables / disables the indexed controller

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*Syntax*

**8.3.2 Eth\_SetControllerMode**

*Service Name* Eth\_SetControllerMode

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

<span id="page-38-0"></span>Caveat: The API has to be called during initialization. ⌋()

uint8 CtrlIdx,

Eth\_ModeType CtrlMode

Std\_ReturnType Eth\_SetControllerMode (

CtrlIdx Index of the controller within the context of the Ethernet Driver

E\_NOT\_OK: controller mode could not be changed

CtrlMode ETH\_MODE\_DOWN: disable the controller ETH\_MODE\_

ACTIVE: enable the controller

E\_OK: success

40 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

If development error detection is enabled: the function shall check that the service

Eth\_Init was previously called. If the check fails, the function shall raise the

development error ETH\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

The function shall check the access to the Ethernet controller. If the check fails, the function shall raise the production error ETH\_E\_ACCESS and return E\_NOT\_OK.⌋()

ETH\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

<span id="page-39-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

Std\_ReturnType Eth\_GetControllerMode (

*Parameters (in)* CtrlIdx Index of the controller within the context of the Ethernet Driver

*(out)* CtrlModePtr ETH\_MODE\_DOWN: the controller is disabled ETH\_MODE\_ ACTIVE: the controller is enabled

E\_NOT\_OK: controller mode could not be obtained

E\_OK: success

Eth\_ModeType\* CtrlModePtr

⌋()

[SWS\_Eth\_00044] ⌈

[SWS\_Eth\_00168] ⌈

[SWS\_Eth\_00045] ⌈

**[SWS\_Eth\_00046]**⌈

*Service ID [hex]* 0x04

*(inout)* None

*Available via* Eth.h

[SWS\_Eth\_00047] ⌈

[SWS\_Eth\_00048] ⌈

*Return value* Std\_Return-

Type

*Description* Obtains the state of the indexed controller

The function shall read the current controller mode. ⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Parameters* 

*Parameters* 

⌋()

**8.3.3 Eth\_GetControllerMode**

*Service Name* Eth\_GetControllerMode

)

uint8 CtrlIdx,

41 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Parameters (in)* CtrlIdx Index of the controller within the context of the Ethernet Driver

*Parameters (out)* PhysAddrPtr Physical source address (MAC address) in network byte order.

*Description* Obtains the physical source address used by the indexed controller

The function shall read the source address used by the indexed controller. ⌋()

development error ETH\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter CtrlModePtr for being valid. If the check fails, the function shall raise the development error ETH\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.

ETH\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

<span id="page-40-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

void Eth\_GetPhysAddr ( uint8 CtrlIdx, uint8\* PhysAddrPtr

⌋()

⌋()

[SWS\_Eth\_00049] ⌈

[SWS\_Eth\_00050] ⌈

[SWS\_Eth\_00051] ⌈

**[SWS\_Eth\_00052]**⌈

*Syntax*

⌋()

**8.3.4 Eth\_GetPhysAddr**

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Available via* Eth.h

[SWS\_Eth\_00053] ⌈

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Return value* void None

*Service Name* Eth\_GetPhysAddr

)

42 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

address) in network byte order.

*Description* Sets the physical source address used by the indexed controller

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

Pointer to memory containing the physical source address (MAC

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

PhysAddrPtr for being valid. If the check fails, the function shall raise the

<span id="page-41-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

Eth\_Init was previously called. If the check fails, the function shall raise the

[SWS\_Eth\_00054] ⌈

[SWS\_Eth\_00055] ⌈

[SWS\_Eth\_00056] ⌈

[SWS\_Eth\_00057] ⌈

**[SWS\_Eth\_00151]**⌈

*Service ID [hex]* 0x13

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* Eth.h

*Sync/Async* Synchronous

*Syntax*

**8.3.5 Eth\_SetPhysAddr**

*Service Name* Eth\_SetPhysAddr

)

PhysAddr Ptr

ETH\_E\_INV\_CTRL\_IDX. ⌋()

development error ETH\_E\_UNINIT. ⌋()

development error ETH\_E\_PARAM\_POINTER. ⌋()

void Eth\_SetPhysAddr ( uint8 CtrlIdx,

const uint8\* PhysAddrPtr

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

Driver.

43 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

address of the layer 2 Ethernet packet.

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

Action Add or remove the address from the Ethernet controllers filter.

Pointer to memory containing the physical destination address (MAC address) in network byte order. This is the multicast destination

The function shall update the source address used by the indexed controller. ⌋()

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

PhysAddrPtr for being valid. If the check fails, the function shall raise the

<span id="page-42-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

Std\_ReturnType Eth\_UpdatePhysAddrFilter (

Eth\_Init was previously called. If the check fails, the function shall raise the

[SWS\_Eth\_00139] ⌈

[SWS\_Eth\_00140] ⌈

[SWS\_Eth\_00141] ⌈

[SWS\_Eth\_00142] ⌈

[SWS\_Eth\_00143] ⌈

**[SWS\_Eth\_00152]**⌈

*[hex]* 0x12

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

ETH\_E\_INV\_CTRL\_IDX. ⌋()

**8.3.6 Eth\_UpdatePhysAddrFilter**

*Service Name* Eth\_UpdatePhysAddrFilter

PhysAddr Ptr

)

development error ETH\_E\_UNINIT. ⌋()

development error ETH\_E\_PARAM\_POINTER. ⌋()

uint8 CtrlIdx,

const uint8\* PhysAddrPtr, Eth\_FilterActionType Action

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

Driver

44 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

E\_OK: filter was successfully changed E\_NOT\_OK: filter could not be changed

The function shall update the physical address receive filter of the indexed controller.

The Ethernet driver module will receive a frame when the destination Address match the PhyAddrPtr passed here. (e.g matching can be done via hash table or simple

Note: Underlying HW mechanism can be used if available. Otherwise the Ethernet

If the matching is positive, the upper layer shall be notified by calling RxIndication()

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled the function shall check the parameter

PhysAddrPtr for being valid. If the check fails, the function shall raise the

Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

Eth\_Init was previously called. If the check fails, the function shall raise the

If the matching is negative, the frame shall be discarded. ⌋()

Ethernet Controller is not capable to do the filtering, the software has to do this.

*Description* Update the physical source address to/from the indexed controller filter. If the

*Parameters* 

*Parameters* 

*Return value*

⌋()

⌋()

*(inout)* None

*(out)* None

*Available via* Eth.h

[SWS\_Eth\_00150] ⌈

[SWS\_Eth\_00245]⌈

pattern matching) ⌋ ()

[SWS\_Eth\_00246]⌈

[SWS\_Eth\_00164] ⌈

[SWS\_Eth\_00165] ⌈

[SWS\_Eth\_00166] ⌈

[SWS\_Eth\_00167] ⌈

ETH\_E\_INV\_CTRL\_IDX. ⌋()

callback.

driver needs to do this by software.

development error ETH\_E\_UNINIT. ⌋()

development error ETH\_E\_PARAM\_POINTER. ⌋()

Std\_- Return-Type

45 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Description* Configures a transceiver register or triggers a function offered by the receiver

E\_OK: Service accepted E\_NOT\_OK: Service denied

CtrlIdx Index of the controller within the context of the Ethernet

TrcvIdx Index of the transceiver on the MII (see [21] for details)

RegIdx Index of the transceiver register on the MII (see [21] for

RegVal Value to be written into the indexed register (see [21] for

If the physical source address (MAC address) is set to FF:FF:FF: FF:FF:FF, this shall

If this API is used and the hardware does not support filtering, promiscuous mode

If the physical source address (MAC address) is set to 00:00:00: 00:00:00, this shall reduce the filter to the controllers unique unicast MAC address and end promiscuous

Std\_ReturnType Eth\_WriteMii (

Driver

details)

details)

uint8 CtrlIdx, uint8 TrcvIdx, uint8 RegIdx, uint16 RegVal

[SWS\_Eth\_00144] ⌈

[SWS\_Eth\_00146] ⌈

[SWS\_Eth\_00147] ⌈

**8.3.7 Eth\_WriteMii**

**[SWS\_Eth\_00058]**⌈

*Service ID [hex]* 0x05

*Parameters (in)*

*Parameters* 

⌋()

*(inout)* None

*Parameters (out)* None

*Available via* Eth.h

*Return value* Std\_Return-

Type

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Syntax*

completely open the filter. ⌋()

<span id="page-44-0"></span>mode if it was turned on. ⌋()

*Service Name* Eth\_WriteMii

)

shall be enabled during initialization. ⌋()

46 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

CtrlIdx Index of the controller within the context of the Ethernet Driver

RegIdx Index of the transceiver register on the MII (see [21] for details)

TrcvIdx Index of the transceiver on the MII (see [21] for details)

The function shall write the specified transceiver register through the MII of the

The function shall call EthTrcv\_WriteMiiIndication when the MII access finished.⌋ ()

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

The function shall be pre compile time configurable On/Off by the configuration

<span id="page-45-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

Std\_ReturnType Eth\_ReadMii (

uint8 CtrlIdx, uint8 TrcvIdx, uint8 RegIdx, uint16\* RegValPtr

Eth\_Init was previously called. If the check fails, the function shall raise the

[SWS\_Eth\_00059] ⌈

indexed controller. ⌋()

[SWS\_Eth\_00241]⌈

[SWS\_Eth\_00060] ⌈

[SWS\_Eth\_00061] ⌈

[SWS\_Eth\_00062] ⌈

[SWS\_Eth\_00063] ⌈

**8.3.8 Eth\_ReadMii**

**[SWS\_Eth\_00064]**⌈

*Service ID [hex]* 0x06

*Parameters (in)*

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service Name* Eth\_ReadMii

)

ETH\_E\_INV\_CTRL\_IDX. ⌋()

parameter: EthCtrlEnableMii. ⌋()

development error ETH\_E\_UNINIT. ⌋()

47 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Parameters (out)* RegValPtr Filled with the register content of the indexed register (see [21]

E\_OK: Service accepted E\_NOT\_OK: Service denied

for details)

The function shall read the specified transceiver register through the MII of the

The function shall call EthTrcv\_ReadMiiIndication when the MII access finished.⌋ ()

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter RegValPtr for being valid. If the check fails, the function shall raise the development

The function shall be pre compile time configurable On/Off by the configuration

<span id="page-46-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

Eth\_Init was previously called. If the check fails, the function shall raise the

*Parameters* 

⌋()

*(inout)* None

*Available via* Eth.h

[SWS\_Eth\_00065] ⌈

indexed controller. ⌋()

[SWS\_Eth\_00242]⌈

[SWS\_Eth\_00066] ⌈

[SWS\_Eth\_00067] ⌈

[SWS\_Eth\_00068] ⌈

[SWS\_Eth\_00069] ⌈

[SWS\_Eth\_00070] ⌈

**[SWS\_Eth\_00226]**⌈

ETH\_E\_INV\_CTRL\_IDX. ⌋()

*Return value* Std\_Return-

Type

development error ETH\_E\_UNINIT. ⌋()

error ETH\_E\_PARAM\_POINTER. ⌋()

parameter: EthCtrlEnableMii. ⌋()

**8.3.9 Eth\_GetCounterValues**

*Description* Reads a transceiver register

48 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Service Name* Eth\_GetCounterValues

)

uint8 CtrlIdx,

*Return value* Std\_ReturnType E\_OK: success

Std\_ReturnType Eth\_GetCounterValues (

*Parameters (in)* CtrlIdx Index of the controller within the context of the Ethernet Driver

*(out)* CounterPtr counter values according to IETF RFC 1757, RFC 1643 and

*Description* Reads a list with drop counter values of the corresponding controller. The meaning

If development error detection is enabled: the function shall check that the service

development error ETH\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.

If dev development elopment error detection is enabled: the function shall check the

parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error ETH\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter CounterPtr for being valid. If the check fails, the function shall raise the development error ETH\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.

Eth\_Init was previously called. If the check fails, the function shall raise the

E\_NOT\_OK: counter values read failure

RFC 2233.

of these values is described at Eth\_CounterType.

The function shall read a list of values from the indexed controller. ⌋()

Eth\_CounterType\* CounterPtr

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*[hex]* 0x14

*(inout)* None

*Available via* Eth.h

⌋(SRS\_Eth\_00127)

[SWS\_Eth\_00227] ⌈

[SWS\_Eth\_00228] ⌈

[SWS\_Eth\_00229] ⌈

[SWS\_Eth\_00230] ⌈

[SWS\_Eth\_00231] ⌈

E\_NOT\_OK. ⌋()

⌋()

⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

49 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

The function shall read a list of values from the indexed controller according to [\[22\].](#page-10-4)

The function Eth\_GetCounterValues shall be pre compile time configurable On/Off by

<span id="page-48-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

*(in)* CtrlIdx Index of the controller within the context of the Ethernet Driver

*(out)* RxStats List of values according to IETF RFC 2819 (Remote Network

Pkts512to1023Octets 17. etherStatsPkts1024to1518Octets

E\_OK: success

Monitoring Management Information Base)

E\_NOT\_OK: drop counter could not be obtained

Returns the following list according to IETF RFC2819, where the maximal possible value shall denote an invalid value, e.g. if this counter is not available: 1. etherStats DropEvents 2. etherStatsOctets 3. etherStatsPkts 4. etherStatsBroadcastPkts 5. etherStatsMulticastPkts 6. etherStatsCrcAlignErrors 7. etherStatsUndersizePkts 8. etherStatsOversizePkts 9. etherStatsFragments 10. etherStatsJabbers 11. etherStats Collisions 12. etherStatsPkts64Octets 13. etherStatsPkts65to127Octets 14. ether StatsPkts128to255Octets 15. etherStatsPkts256to511Octets 16. etherStats

the configuration parameter: EthGetCounterValuesApi. ⌋()

Std\_ReturnType Eth\_GetRxStats (

Eth\_RxStatsType\* RxStats

uint8 CtrlIdx,

[SWS\_Eth\_00232] ⌈

**8.3.10 Eth\_GetRxStats**

*Name* Eth\_GetRxStats

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**[SWS\_Eth\_00233]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Available via* Eth.h

⌋(SRS\_Eth\_00127)

[SWS\_Eth\_00234] ⌈

[SWS\_Eth\_00235] ⌈

⌋()

*(inout)* None

*Return value* Std\_Return-

Type

*[hex]* 0x15

50 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter RxStats for being valid. If the check fails, the function shall raise the development error ETH\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.

The function Eth\_GetRxStats shall be pre compile time configurable On/Off by the

ETH\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

development error ETH\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.

Eth\_Init was previously called. If the check fails, the function shall raise the

⌋()

⌋()

[SWS\_Eth\_00236] ⌈

[SWS\_Eth\_00237] ⌈

[SWS\_Eth\_00238] ⌈

**8.3.11 Eth\_GetTxStats**

**[SWS\_Eth\_91005]**⌈

<span id="page-49-0"></span>configuration parameter: EthGetRxStatsApi. ⌋()

51 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Service Name* Eth\_GetTxStats

)

Std\_ReturnType Eth\_GetTxStats (

*(in)* CtrlIdx Index of the controller within the context of the Ethernet Driver

E\_NOTOK: Tx-statistics could not be obtained

Returns the list of Transmission Statistics out of IETF RFC1213 defined with Eth\_Tx StatsType, where the maximal possible value shall denote an invalid value, e.g. this

*(out)* TxStats List of values to read statistic values for transmission.

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter TxStats for being valid. If the check fails, the function shall raise the development error ETH\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.⌋

development error ETH\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.

Eth\_Init was previously called. If the check fails, the function shall raise the

ETH\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋

Eth\_TxStatsType\* TxStats

uint8 CtrlIdx,

*Return value* Std\_ReturnType E\_OK: success,

counter is not available.

⌋ (SRS\_BSW\_00101, SRS\_BSW\_00416)

(SRS\_BSW\_00323, SRS\_BSW\_00369)

(SRS\_BSW\_00323, SRS\_BSW\_00369)

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*Available via* Eth.h

⌋(SRS\_Eth\_00127)

[SWS\_Eth\_00248]⌈

[SWS\_Eth\_00249]⌈

[SWS\_Eth\_00250]⌈

[SWS\_Eth\_00251]⌈

*[hex]* 0x1c

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

52 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

The function Eth\_GetTxStats shall be pre compile time configurable On/Off by the

Std\_ReturnType Eth\_GetTxErrorCounterValues (

*(in)* CtrlIdx Index of the controller within the context of the Ethernet Driver

*(out)* TxErrorCounterValues List of values to read statistic error counter values for transmission.

shall denote an invalid value, e.g. this counter is not available.

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

development error ETH\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.

Eth\_Init was previously called. If the check fails, the function shall raise the

ETH\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋

E\_NOTOK: Tx-statistics could not be obtained

Returns the list of Transmission Error Counters out of IETF RFC1213 and RFC1643 defined with Eth\_TxErrorCounterValuesType, where the maximal possible value

Eth\_TxErrorCounterValuesType\* TxErrorCounterValues

configuration parameter: EthGetTxStatsApi.⌋ (SRS\_Eth\_00053)

<span id="page-51-0"></span>**8.3.12 Eth\_GetTxErrorCounterValues**

*Name* Eth\_GetTxErrorCounterValues

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

uint8 CtrlIdx,

*Return value* Std\_ReturnType E\_OK: success,

⌋ (SRS\_BSW\_00101, SRS\_BSW\_00416)

(SRS\_BSW\_00323, SRS\_BSW\_00369)

**[SWS\_Eth\_91006]**⌈

*[hex]* 0x1d

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*Available via* Eth.h

⌋(SRS\_Eth\_00127)

[SWS\_Eth\_00252]⌈

[SWS\_Eth\_00253]⌈

53 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

timeQualPtr quality of HW time stamp, e.g. based on current drift

Returns a time value out of the HW registers according to the capability of the HW. Is the HW resolution is lower than the Eth\_TimeStampType resolution resp. range,

Important Note: Eth\_GetCurrentTime may be called within an exclusive area.

E\_NOT\_OK: failed

If development error detection is enabled: the function shall check the parameter TxStats for being valid. If the check fails, the function shall raise the development error ETH\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.⌋

The function Eth\_GetTxErrorCounterValues shall be pre compile time configurable

On/Off by the configuration parameter: EthGetTxErrorCounterValuesApi.⌋

Std\_ReturnType Eth\_GetCurrentTime (

*(in)* CtrlIdx Index of the addresses ETH controller.

timeStampPtr current time stamp

than an the remaining bits will be filled with 0.

*Return value* Std\_ReturnType E\_OK: successful

Eth\_TimeStampQualType\* timeQualPtr, Eth\_TimeStampType\* timeStampPtr

[SWS\_Eth\_00254]⌈

[SWS\_Eth\_00255]⌈

<span id="page-52-0"></span>(SRS\_Eth\_00053)

**[SWS\_Eth\_00181]**⌈

*[hex]* 0x16

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Available via* Eth.h

[SWS\_Eth\_00182] ⌈

*(out)*

⌋()

*(inout)* None

**8.3.13 Eth\_GetCurrentTime**

*Service Name* Eth\_GetCurrentTime

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

uint8 CtrlIdx,

(SRS\_BSW\_00323, SRS\_BSW\_00369)

54 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

BufIdx Index of the message buffer, where Application expects egress time

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter timeQualPtr and timeStampPtr for being valid. If the check fails, the function shall

The function shall be pre compile time configurable On/Off by the configuration

In case the Com-Stack is distributed across several partitions, the Ethernet stack could reside in a different partition than the StbM module calling Eth\_GetCurrentTime

(via EthIf\_GetCurrentTime) API, means the call of Eth\_GetCurrentTime could

Eth\_GetCurrentTime API from other partitions than its main function, e.g. by

The Eth module shall apply appropriate mechanisms to allow calls of

void Eth\_EnableEgressTimeStamp (

CtrlIdx Index of the addresses ETH controller.

Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

raise the development error ETH\_E\_PARAM\_POINTER. ⌋()

Eth\_Init was previously called. If the check fails, the function shall raise the

development error ETH\_E\_UNINIT. ⌋()

parameter: EthGlobalTimeSupport. ⌋()

[SWS\_Eth\_00183] ⌈

[SWS\_Eth\_00184] ⌈

[SWS\_Eth\_00210] ⌈

[SWS\_Eth\_00185] ⌈

happen in another partition.

[SWS\_Eth\_00262] DRAFT ⌈

<span id="page-53-0"></span>providing an Eth satellite.⌋ ()

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**[SWS\_Eth\_00186]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x17

**8.3.14 Eth\_EnableEgressTimeStamp**

*Name* Eth\_EnableEgressTimeStamp

uint8 CtrlIdx,

Eth\_BufIdxType BufIdx

ETH\_E\_INV\_CTRL\_IDX. ⌋()

55 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

stamping

Activates egress time stamping on a dedicated message object. Some HW does store once the egress time stamp marker and some HW needs it always before transmission. There will be no "disable" functionality, due to the fact, that the

message type is always "time stamped" by network design.

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

The function shall be pre compile time configurable On/Off by the configuration

<span id="page-54-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

Eth\_Init was previously called. If the check fails, the function shall raise the

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* Eth.h

[SWS\_Eth\_00187] ⌈

[SWS\_Eth\_00188] ⌈

[SWS\_Eth\_00211] ⌈

[SWS\_Eth\_00189] ⌈

**[SWS\_Eth\_00190]**⌈

ETH\_E\_INV\_CTRL\_IDX. ⌋()

development error ETH\_E\_UNINIT. ⌋()

parameter: EthGlobalTimeSupport. ⌋()

**8.3.15 Eth\_GetEgressTimeStamp**

56 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Service Name* Eth\_GetEgressTimeStamp

)

*Service ID [hex]* 0x18

*(inout)* None

*Available via* Eth.h

[SWS\_Eth\_00191] ⌈

[SWS\_Eth\_00192] ⌈

[SWS\_Eth\_00193] ⌈

[SWS\_Eth\_00212] ⌈

ETH\_E\_INV\_CTRL\_IDX. ⌋()

*Return value* Std\_Return-

Type

development error ETH\_E\_UNINIT. ⌋()

parameter: EthGlobalTimeSupport. ⌋()

*Parameters (in)*

*Parameters* 

*Parameters* 

*(out)*

⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

uint8 CtrlIdx,

Eth\_BufIdxType BufIdx,

Std\_ReturnType Eth\_GetEgressTimeStamp (

Eth\_TimeStampQualType\* timeQualPtr, Eth\_TimeStampType\* timeStampPtr

CtrlIdx Index of the addresses ETH controller.

time stamping

E\_OK: success

*Description* Reads back the egress time stamp on a dedicated message object. It must be

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter timeQualPtr and timeStampPtr for being valid. If the check fails, the function shall

The function shall be pre compile time configurable On/Off by the configuration

raise the development error ETH\_E\_PARAM\_POINTER. ⌋()

Eth\_Init was previously called. If the check fails, the function shall raise the

timeStampPtr current time stamp

called within the TxConfirmation() function.

BufIdx Index of the message buffer, where Application expects egress

timeQualPtr quality of HW time stamp, e.g. based on current drift

E\_NOT\_OK: failed to read time stamp.

*Syntax*

57 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

[SWS\_Eth\_00194] ⌈

**[SWS\_Eth\_00195]**⌈

*Service ID [hex]* 0x19

*(inout)* None

*Available via* Eth.h

[SWS\_Eth\_00196] ⌈

[SWS\_Eth\_00197] ⌈

[SWS\_Eth\_00198] ⌈

ETH\_E\_INV\_CTRL\_IDX. ⌋()

*Return value* Std\_Return-

Type

development error ETH\_E\_UNINIT. ⌋()

*Parameters (in)*

*Parameters* 

*Parameters* 

*(out)*

⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

**8.3.16 Eth\_GetIngressTimeStamp**

)

*Service Name* Eth\_GetIngressTimeStamp

uint8 CtrlIdx,

<span id="page-56-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

Std\_ReturnType Eth\_GetIngressTimeStamp (

Eth\_TimeStampQualType\* timeQualPtr, Eth\_TimeStampType\* timeStampPtr

CtrlIdx Index of the addresses ETH controller.

ingress time stamping

E\_OK: success

*Description* Reads back the ingress time stamp on a dedicated message object. It must be

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

Eth\_Init was previously called. If the check fails, the function shall raise the

timeStampPtr current time stamp

called within the RxIndication() function.

DataPtr Pointer to the message buffer, where Application expects

timeQualPtr quality of HW time stamp, e.g. based on current drift

E\_NOT\_OK: failed to read time stamp.

const Eth\_DataType\* DataPtr,

58 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

If development error detection is enabled: the function shall check the parameter DataPtr, timeQualPtr and timeStampPtr for being valid. If the check fails, the function

The function shall be pre compile time configurable On/Off by the configuration

BufReq\_ReturnType Eth\_ProvideTxBuffer (

CtrlIdx Index of the controller within the context of the Ethernet

Priority Frame priority for transmit buffer FIFO selection

BufIdxPtr Index to the granted buffer resource. To be used for

BUFREQ\_E\_BUSY: all buffers in use

BUFREQ\_E\_NOT\_OK: development error detected

BUFREQ\_E\_OVFL: requested buffer too large

Eth\_BufIdxType\* BufIdxPtr,

Driver

*(inout)* LenBytePtr In: desired length in bytes, out: granted length in bytes

BufPtr Pointer to the granted buffer

subsequent requests

BUFREQ\_OK: success

*Description* Provides access to a transmit buffer of the FIFO related to the specified priority

<span id="page-57-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

shall raise the development error ETH\_E\_PARAM\_POINTER. ⌋()

[SWS\_Eth\_00213] ⌈

[SWS\_Eth\_00199] ⌈

**[SWS\_Eth\_00077]**⌈

*Service ID [hex]* 0x09

*Parameters (in)*

*Parameters* 

*Parameters (out)*

*Sync/Async* Synchronous

*Return value* BufReq\_Return-

*Available via* Eth.h

⌋()

Type

*Reentrancy* Reentrant

*Syntax*

**8.3.17 Eth\_ProvideTxBuffer**

*Service Name* Eth\_ProvideTxBuffer

)

uint8 CtrlIdx, uint8 Priority,

uint8\*\* BufPtr, uint16\* LenBytePtr

parameter: EthGlobalTimeSupport. ⌋()

59 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

The function shall provide a transmit buffer resource. The Ethernet Driver shall lock the buffer until it receives a subsequent call of Eth\_Transmit service with the buffer

If a buffer requested with Eth\_ProvideTxBuffer that is larger than the available buffer

If all available buffers are in use the component shall return BUFREQ\_E\_BUSY. ⌋()

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter BufIdxPtr for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter BufPtr for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter LenBytePtr for being valid. If the check fails, the function shall raise the development

error ETH\_E\_PARAM\_POINTER and return BUFREQ\_E\_NOT\_OK. ⌋()

error ETH\_E\_PARAM\_POINTER and return BUFREQ\_E\_NOT\_OK. ⌋()

<span id="page-58-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

ETH\_E\_PARAM\_POINTER and return BUFREQ\_E\_NOT\_OK. ⌋()

Eth\_Init was previously called. If the check fails, the function shall raise the development error ETH\_E\_UNINIT and return BUFREQ\_E\_NOT\_OK. ⌋()

ETH\_E\_INV\_CTRL\_IDX and return BUFREQ\_E\_NOT\_OK. ⌋()

All locked transmit buffers shall be released if the controller is disabled via

length, the buffer shall not be locked but return the available length and

[SWS\_Eth\_00078] ⌈

[SWS\_Eth\_00137] ⌈

[SWS\_Eth\_00079] ⌈

BUFREQ\_E\_OVFL. ⌋()

[SWS\_Eth\_00080] ⌈

[SWS\_Eth\_00081] ⌈

[SWS\_Eth\_00082] ⌈

[SWS\_Eth\_00083] ⌈

[SWS\_Eth\_00084] ⌈

[SWS\_Eth\_00085] ⌈

[SWS\_Eth\_00086] ⌈

**8.3.18 Eth\_Transmit**

Eth\_SetControllerMode. ⌋()

index returned in the BufIdxPtr parameter. ⌋()

60 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

**[SWS\_Eth\_00087]**⌈

*Service ID [hex]* 0xA

*Parameters (in)*

*Parameters* 

⌋()

*(inout)* None

*Parameters (out)* None

*Available via* Eth.h

[SWS\_Eth\_00088] ⌈

Eth\_ProvideTxBuffer.

*Return value* Std\_Return-

Type

*Sync/Async* Synchronous

*Syntax*

*Service Name* Eth\_Transmit

)

Std\_ReturnType Eth\_Transmit (

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType , boolean TxConfirmation,

const uint8\* PhysAddrPtr

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

Driver

FrameType Ethernet frame type

LenByte Data length in byte

*Description* Triggers transmission of a previously filled transmit buffer

the Eth\_TxConfirmation, the Eth\_MainFunction, or during the next

order

BufIdx Index of the buffer resource

TxConfirmation Activates transmission confirmation

E\_OK: success

The function shall build the Ethernet header with the given physical target address (MAC address) and trigger the transmission of a previously filled transmit buffer. ⌋()

After transmission, the driver needs to release the allocated buffer. It is up to the implementation when the actual buffer release shall occur, e.g. within the context of

CtrlIdx Index of the controller within the context of the Ethernet

PhysAddrPtr Physical target address (MAC address) in network byte

E\_NOT\_OK: transmission failed

uint8 CtrlIdx,

uint16 LenByte,

61 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

[SWS\_Eth\_00138] ⌈

[SWS\_Eth\_00090] ⌈

[SWS\_Eth\_00091] ⌈

[SWS\_Eth\_00092] ⌈

[SWS\_Eth\_00093] ⌈

[SWS\_Eth\_00129] ⌈

[SWS\_Eth\_00094] ⌈

**8.3.19 Eth\_Receive**

**[SWS\_Eth\_00095]**⌈

E\_NOT\_OK. ⌋()

E\_NOT\_OK. ⌋()

⌋()

Eth\_SetControllerMode. ⌋()

All pending transmit buffers shall be released if the controller is disabled via

Eth\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter BufIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails, the function shall raise the development error ETH\_E\_INV\_MODE otherwise (if DET is disabled) return

<span id="page-60-0"></span>Caveat: The function requires previous buffer request (Eth\_ProvideTxBuffer). ⌋()

development error ETH\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

ETH\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

ETH\_E\_INV\_PARAM otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

PhysAddrPtr for being valid. If the check fails, the function shall raise the

development error ETH\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.

62 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Service Name* Eth\_Receive

*Sync/Async* Synchronous

*Service ID [hex]* 0xB

*Parameters (in)*

*(inout)* None

*Return value* None

*Available via* Eth.h

[SWS\_Eth\_00096] ⌈

[SWS\_Eth\_00097] ⌈

[SWS\_Eth\_00098] ⌈

[SWS\_Eth\_00132] ⌈

[SWS\_Eth\_00153] ⌈

ETH\_E\_INV\_CTRL\_IDX. ⌋()

*Parameters* 

*Parameters* 

*(out)*

⌋()

)

RxStatus Ptr

development error ETH\_E\_UNINIT. ⌋()

raise the development error ETH\_E\_INV\_MODE. ⌋()

indicated to the Ethernet Interface (see [6]). ⌋()

*Description* Receive a frame from the related fifo.

void Eth\_Receive ( uint8 CtrlIdx, uint8 FifoIdx,

Eth\_RxStatusType\* RxStatusPtr

*Reentrancy* Reentrant for different FIFOs. Non Reentrant for the same FIFO.

FifoIdx Specifies the related fifo

CtrlIdx Index of the controller within the context of the Ethernet Driver

frames are available for the related fifo.

The function shall read the next frame from the receive buffers. The function passes

EthIf\_RxIndication and indicates if there are more frames in the receive buffers. ⌋()

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails, the function shall

When calling the callback function EthIf\_RxIndication broadcast frames shall be

Eth\_Init was previously called. If the check fails, the function shall raise the

the received frame to the Ethernet interface using the callback function

Indicates whether a frame has been received and if so, whether more

*Syntax*

63 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

[SWS\_Eth\_00099] ⌈

**[SWS\_Eth\_00100]**⌈

*Service ID [hex]* 0xC

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Eth.h

[SWS\_Eth\_00101] ⌈

[SWS\_Eth\_00102] ⌈

[SWS\_Eth\_00103] ⌈

[SWS\_Eth\_00104] ⌈

ETH\_E\_INV\_CTRL\_IDX. ⌋()

service. ⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Return value* void None

*Syntax*

⌋()

**8.3.20 Eth\_TxConfirmation**

*Service Name* Eth\_TxConfirmation

)

<span id="page-62-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

void Eth\_TxConfirmation (

*Parameters (in)* CtrlIdx Index of the controller within the context of the Ethernet Driver

The function shall check all filled transmit buffers for successful transmission. The function issues transmit confirmation for each transmitted frame using the callback function EthIf\_TxConfirmation if requested by the previous call of Eth\_Transmit

If transmission confirmation was enabled by a previous call to Eth\_Transmit function

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

Eth\_Init was previously called. If the check fails, the function shall raise the

uint8 CtrlIdx

*Description* Triggers frame transmission confirmation

the function shall release the buffer resource. ⌋()

development error ETH\_E\_UNINIT. ⌋()

64 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

If development error detection is enabled: the function shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails, the function shall

void Eth\_GetVersionInfo (

*Parameters (out)* VersionInfoPtr Version information of this module

If development error detection is enabled: the function shall check the parameter

VersionInfoPtr for being valid. If the check fails, the function shall raise the

*Description* Returns the version information of this module

Std\_VersionInfoType\* VersionInfoPtr

raise the development error ETH\_E\_INV\_MODE. ⌋()

*Service Name* Eth\_GetVersionInfo

)

*Return value* void None

<span id="page-63-1"></span>development error ETH\_E\_PARAM\_POINTER. ⌋()

The Ethernet Driver does not provide any callback functions.

<span id="page-63-0"></span>Caveat: The function requires previous initialization (Eth\_Init). ⌋()

[SWS\_Eth\_00134] ⌈

[SWS\_Eth\_00105] ⌈

**[SWS\_Eth\_00106]**⌈

*Syntax*

⌋()

**8.3.21 Eth\_GetVersionInfo**

*Service ID [hex]* 0xD

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Available via* Eth.h

**8.4 Callback notifications**

[SWS\_Eth\_00136] ⌈

65 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

This chapter defines all interfaces required to fulfill the core functionality of the

<span id="page-64-0"></span>**8.5 Scheduled functions**

<span id="page-64-1"></span>**8.5.1 Eth\_MainFunction**

*Name* Eth\_MainFunction

)

void

void Eth\_MainFunction (

*Description* The function checks for controller errors and lost frames. Used for polling state

The function shall check for lost frames. If the check fails, the function shall raise the

The function shall check for controller errors (e.g. CRC errors). If the check fails, the function shall raise the extended production error event as defined in section [7.2.2](#page-19-2)

Used for polling state changes. Calls EthIf\_CtrlModeIndication when the controller

extended production error event ETH\_E\_RX\_FRAMES\_LOST. ⌋()

[Extended Production](#page-19-5) Errors (e.g. ETH\_E\_CRC). ⌋()

<span id="page-64-3"></span>This chapter lists all interfaces required from other modules.

changes. Calls EthIf\_CtrlModeIndication when the controller mode changed.

**[SWS\_Eth\_00171]**⌈

*[hex]* 0x20

[SWS\_Eth\_00169] ⌈

[SWS\_Eth\_00172] ⌈

[SWS\_Eth\_00240] ⌈

<span id="page-64-2"></span>mode changed. ⌋()

module.

**[SWS\_Eth\_00119]**⌈

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

*Available via* SchM\_Eth.h

*Service* 

*Syntax*

⌋()

*Service ID* 

Called by SW-Cs or BSW modules to report monitor status information to the Dem. BSW modules calling Dem\_SetEvent

Called asynchronously when mode has been read out. Triggered by previous Eth\_SetControllerMode call. Can directly be called

Invokes the SchM\_Enter function to enter a module local exclusive

Status can safely ignore the return value.

M\_<Mip>.h Invokes the SchM\_Exit function to exit an exclusive area.

within the trigger functions.

Indication EthIf.h Handles a received frame received by the indexed controller

This chapter defines all interfaces required to fulfill an optional functionality of the

Confirmation EthIf.h Confirms frame transmission by the indexed controller

area.

66 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*API Function Header File Description*

Sch M\_<Mip>.h

Dem\_SetEvent-

EthIf\_CtrlMode-

EthIf\_Rx-

EthIf\_Tx-

Eth

<span id="page-65-0"></span>⌋()

module.

SchM\_Enter\_-

SchM\_Exit\_Eth Sch

**[SWS\_Eth\_00120]**⌈

**8.6.2 Optional Interfaces**

Status Dem.h

Indication EthIf.h

Indication for a finished receive process for a specific Ethernet frame, which results in providing the management information retrieved during

Function inspects the Ethernet frame passed by the data pointer for management information and stores it for later use in EthSwt\_EthRx

Eth.h Modifies the buffer length to be able to insert management information.

Eth.h Indication for a finished transmit process for a specific Ethernet frame.

Eth.h Function inserts management information into the Ethernet frame.

Prepares the Ethernet frame for common Ethernet communication (frame shall be handled by switch according to the common address resolution behavior) and stores the information for processing of Eth

67 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

**Don't care:** reentrancy of interface not relevant for this module (in general it is in this

*API Function Header* 

Det\_Report-

EthSwt\_EthRx-Finished-Indication

EthSwt\_EthRx-ProcessFrame

EthSwt\_EthTx-AdaptBuffer-Length

EthSwt\_EthTx-Finished-Indication

EthSwt\_EthTx-PrepareFrame

EthSwt\_EthTx-ProcessFrame

<span id="page-66-0"></span>⌋()

*File Description*

EthSwt\_ Eth.h

EthSwt\_ Eth.h

EthSwt\_

EthSwt\_

EthSwt\_ Eth.h

EthSwt\_

The Ethernet Driver does not use configurable interfaces.

**Reentrant:** interface is expected to be reentrant

**8.6.3 Configurable interfaces**

Terms and definitions:

case not reentrant).

Error Det.h Service to report development errors.

EthSwt\_EthRxProcessFrame().

Swt\_EthTxFinishedIndication().

FinishedIndication().

68 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

<span id="page-67-0"></span>**9 Sequence diagrams**

Ethernet Interface.

The usage of the Ethernet Driver is depicted in the sequence diagrams of the

69 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

<span id="page-68-0"></span>**10 Configuration specification**

comprehension.

Ethernet Driver.

.

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter 10.1 in the specification to guarantee

Chapter 10.2 specifies the structure (containers) and the parameters of the module

Chapter 10.3 specifies published information of the module Ethernet Driver.

containers. In order to support the specification Chapter 10.1 describes

70 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

<span id="page-69-0"></span>**10.1 Containers and configuration parameters**

control) has to be done by the upper layer modules.⌋ ()

are not supported by the implementation.⌋ ()

[SWS\_Eth\_00257] ⌈

[SWS\_Eth\_00258] ⌈

meanings of the parameters describe Chapters [7](#page-14-0) and Chapter [8.](#page-23-0)

The following chapters summarize all configuration parameters. The detailed

The Ethernet Driver module shall reject configurations with partition mappings which

If the driver manages several Ethernet controllers and if a subset of these controllers share peripheral resources or are somehow coupled (E.g. Communication control

independent controllers to the upper layers. The coordination (E.g. Communication

can only be done globally for all controllers), Ethernet driver shall emulate

71 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

+reference

+reference

+reference

Eth :EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

EthCtrlConfig : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+container

EthConfigSet : EcucParamConfContainerDef

> EthCtrlIdx : EcucIntegerParamDef min = 0 max = 255

EthCtrlEnableTxInterrupt : EcucBooleanParamDef

EthCtrlPhyAddress : EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1 maxLength = 17 minLength = 17

EthCtrlMacLayerType : EcucEnumerationParamDef

+parameter

+parameter

+subContainer

+parameter

+subContainer

+parameter

+parameter

+parameter

EthCtrlMacLayerSubType : EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthCtrlMacLayerSpeed : EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthDemEventParameterRefs : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

EthCtrlConfigIngress : EcucParamConfContainerDef

symbolicNameValue = true EthCtrlEnableRxInterrupt :

+literal +literal

+literal

+literal +literal +literal +literal

+literal

+literal

+literal

+parameter

+parameter

EcucBooleanParamDef

EthCtrlEnableMii : EcucBooleanParamDef

ETH\_MAC\_LAYER\_TYPE\_XXGMII :EcucEnumerationLiteralDef ETH\_MAC\_LAYER\_TYPE\_XGMII :EcucEnumerationLiteralDef ETH\_MAC\_LAYER\_TYPE\_XMII :EcucEnumerationLiteralDef

> ETH\_MAC\_LAYER\_SPEED\_10M :EcucEnumerationLiteralDef ETH\_MAC\_LAYER\_SPEED\_100M :EcucEnumerationLiteralDef ETH\_MAC\_LAYER\_SPEED\_1G :EcucEnumerationLiteralDef ETH\_MAC\_LAYER\_SPEED\_10G :EcucEnumerationLiteralDef

+literal

+literal

STANDARD : EcucEnumerationLiteralDef

REVERSED : EcucEnumerationLiteralDef

UNIVERSAL\_SERIAL : EcucEnumerationLiteralDef

ETH\_E\_ACCESS : EcucSymbolicNameReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

EthCtrlConfigEgress : EcucParamConfContainerDef

ETH\_E\_RX\_FRAMES\_LOST : EcucSymbolicNameReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 ETH\_E\_CRC : EcucSymbolicNameReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 ETH\_E\_UNDERSIZEFRAME : EcucSymbolicNameReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 ETH\_E\_OVERSIZEFRAME : EcucSymbolicNameReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 ETH\_E\_ALIGNMENT : EcucSymbolicNameReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 ETH\_E\_SINGLECOLLISION : EcucSymbolicNameReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 ETH\_E\_MULTIPLECOLLISION : EcucSymbolicNameReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 ETH\_E\_LATECOLLISION : EcucSymbolicNameReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+reference

+reference

+reference

+reference

+subContainer

AUTOSAR CP R19-11

DemEventParameter : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

REDUCED :EcucEnumerationLiteralDef

SERIAL :EcucEnumerationLiteralDef

*(from Dem)*

+destination

+destination

+destination

+destination

+destination

+destination

+destination

+destination

+destination

72 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

**Figure 10.1: Ethernet Driver configuration structure**

DemEventParameter : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

*(from Dem)*

73 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

+reference

+reference

+reference

Eth :EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

EthCtrlConfig : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthConfigSet : EcucParamConfContainerDef

+container

+subContainer

EthCtrlIdx : EcucIntegerParamDef min = 0 max = 255

+parameter

+parameter

+parameter

+subContainer

+subContainer

+subContainer

EthCtrlEnableTxInterrupt : EcucBooleanParamDef

EthCtrlPhyAddress : EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1 maxLength = 17 minLength = 17

EthCtrlMacLayerType : EcucEnumerationParamDef

+parameter +literal

EthDemEventParameterRefs : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

EthCtrlConfigIngress : EcucParamConfContainerDef

EthCtrlConfigEgress : EcucParamConfContainerDef

symbolicNameValue = true EthCtrlEnableRxInterrupt :

+parameter

+parameter

+literal

+literal

EcucBooleanParamDef

EthCtrlEnableMii : EcucBooleanParamDef

ETH\_E\_ACCESS : EcucSymbolicNameReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference +destination

ETH\_MAC\_LAYER\_TYPE\_XXGMII :EcucEnumerationLiteralDef ETH\_MAC\_LAYER\_TYPE\_XGMII :EcucEnumerationLiteralDef ETH\_MAC\_LAYER\_TYPE\_XMII :EcucEnumerationLiteralDef

> ETH\_E\_RX\_FRAMES\_LOST : EcucSymbolicNameReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 ETH\_E\_CRC : EcucSymbolicNameReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 ETH\_E\_UNDERSIZEFRAME : EcucSymbolicNameReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 ETH\_E\_OVERSIZEFRAME : EcucSymbolicNameReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 ETH\_E\_ALIGNMENT : EcucSymbolicNameReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 ETH\_E\_SINGLECOLLISION : EcucSymbolicNameReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 ETH\_E\_MULTIPLECOLLISION : EcucSymbolicNameReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 ETH\_E\_LATECOLLISION : EcucSymbolicNameReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference +destination

+destination

+destination

+destination

+reference +destination

+reference +destination

+reference +destination

+reference +destination

74 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Link time* --

*Description* Enables / Disables Media Independent Interface (MII) for transceiver

<span id="page-73-0"></span>**Figure 10.2: Ethernet Driver Controller configuration structure**

*Container Name Multiplicity Scope / Dependency* 

*Module Description* Configuration of the Eth (Ethernet Driver) module.

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

EthConfigSet 1 This container contains the configuration parameters and sub

*Description* This container contains the configuration parameters and sub containers of

EthGeneral 1 General configuration of Ethernet Driver module

the AUTOSAR Eth module.

<span id="page-73-2"></span>EthCtrlConfig 1..\* Configuration of the individual controller

*Container Name Multiplicity Scope / Dependency* 

*Description* Configuration of the individual controller

access

*Value Configuration Class Pre-compile time* X All Variants

containers of the AUTOSAR Eth module.

*SWS Item* **ECUC\_Eth\_00038 :** 

*SWS Item* **ECUC\_Eth\_00015 :**  *Container Name* EthConfigSet

*SWS Item* **ECUC\_Eth\_00006 :**  *Container Name* EthCtrlConfig *Parent Container* EthConfigSet

*SWS Item* **ECUC\_Eth\_00012 :**  *Name* EthCtrlEnableMii *Parent Container* EthCtrlConfig

*Type* EcucBooleanParamDef

*Module Name Eth*

*Post-Build Variant Support* true

*Included Containers* 

<span id="page-73-1"></span>**10.1.2 EthConfigSet**

*Parent Container* Eth

*Configuration Parameters* 

*Included Containers* 

**10.1.3 EthCtrlConfig**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

**10.1.1 Eth**

75 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

ETH\_MAC\_LAYER\_SPEED\_10G -- ETH\_MAC\_LAYER\_SPEED\_10M -- ETH\_MAC\_LAYER\_SPEED\_1G -- ETH\_MAC\_LAYER\_SPEED\_2500M --

*Scope / Dependency* scope: local

*Parent Container* EthCtrlConfig

*Scope / Dependency* scope: local

*Parent Container* EthCtrlConfig

*Scope / Dependency* scope: local

*Name* EthCtrlIdx *Parent Container* EthCtrlConfig

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Eth\_00063 :**  *Name* EthCtrlMacLayerSpeed

*Type* EcucEnumerationParamDef

*Description* Defines the baud rate of the MAC layer.

*Range* ETH\_MAC\_LAYER\_SPEED\_100M --

*Parent Container* EthCtrlConfig

*Multiplicity* 0..1

*Post-Build Variant* true

*Multiplicity* 1

*SWS Item* **ECUC\_Eth\_00007 :** 

*SWS Item* **ECUC\_Eth\_00011 :**  *Name* EthCtrlEnableTxInterrupt

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Eth\_00010 :**  *Name* EthCtrlEnableRxInterrupt

*Type* EcucBooleanParamDef

*Description* Enables / Disables receive interrupt

*Description* Enables / Disables transmit interrupt

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Specifies the instance ID of the configured controller.

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME,

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME,

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

ETH\_MAC\_LAYER\_TYPE\_XMII MAC layer interface (data)

ETH\_MAC\_LAYER\_TYPE\_XXGMII MAC layer interface (data)

POST-BUILD

POST-BUILD

bandwith class 1Gbit/s (e.g. GMII, RGMII, SGMII, RvGMII, USGMII)

bandwith class 100Mbit/s (e.g. RMII, RvMII, SMII, RvMII)

bandwith class 10Gbit/s

*Post-build time* --

*Post-build time* --

REVERSED -- SERIAL -- STANDARD -- UNIVERSAL\_SERIAL --

*Post-build time* --

*Post-build time* --

*Description* Defines the MAC layer type of the ethernet controller.

76 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Value Pre-compile time* X VARIANT-PRE-COMPILE

*Range* ETH\_MAC\_LAYER\_TYPE\_XGMII MAC layer interface (data)

*Multiplicity* 

*Multiplicity Configuration* 

*Configuration* 

scope: ECU

*Type* EcucEnumerationParamDef

scope: ECU

*SWS Item* **ECUC\_Eth\_00039 :**  *Name* EthCtrlMacLayerType

*Type* EcucEnumerationParamDef

*Parent Container* EthCtrlConfig

*Multiplicity* 1

*Post-Build Variant Value* true

*Description* Defines the MAC layer subtype of a switch port

*Range* REDUCED --

*SWS Item* **ECUC\_Eth\_00062 :**  *Name* EthCtrlMacLayerSubType

*Parent Container* EthCtrlConfig

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Post-Build Variant Value* true AUTOSAR CP R19-11

VARIANT-POST-BUILD

VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Regular Expression: [0-9a-fA-F]{2}[[:-][0-9a-fA-F]{2}]{5}

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

partition referenced is a subset of the ECUC partitions where the Ethernet

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this

*Description* Specifies the unique 48-bit physical address (MAC address) of the controller in network byte order.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

driver is mapped to.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Description* Maps the Ethernet controller to zero or one ECUC partitions. The ECUC

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

77 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

EthCtrlConfigEgress 1 Configuration of one Ethernet controler egress behavior. EthCtrlConfigIngress 1 Configuration of one Ethernet controler ingress behavior.

*Configuration* 

scope: ECU

*SWS Item* **ECUC\_Eth\_00020 :**  *Name* EthCtrlPhyAddress *Parent Container* EthCtrlConfig

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* 17 *minLength* 17 *regularExpression* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* EthCtrlConfig

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

EthDemEventParameterRefs 0..1

*Post-Build Variant* 

*Included Containers* 

*Class* 

*SWS Item* **ECUC\_Eth\_00065 :**  *Name* EthCtrlEcucPartitionRef

*Type* Reference to [ EcucPartition ]

*Post-Build Variant* 

*Class* 

*Class* 

*Scope / Dependency* 

container and can be extended by vendor-specific error

references.

ECUC partitions referenced by EthEcucPartitionRef.⌋ ()

The ECUC partitions referenced by EthCtrlEcucPartitionRef shall be a subset of the

EthCtrlConfig, EthTrcvConfig and EthSwtConfig (if existent in configuration) of one

EthCtrlEcucPartitionRef shall have a multiplicity of one and reference one of these

communication channel shall all reference the same ECUC partition ⌋ ().

If EthCtrlEcucPartitionRef references one or more ECUC partitions,

*Description* Configuration of one Ethernet controler egress behavior.

*Description* Reference to the scheduler which is the last in the egress structure.

*Link time* -- *Post-build time* --

[SWS\_Eth\_00260] ⌈

[SWS\_Eth\_00261] ⌈

[SWS\_Eth\_CONSTR\_00001]⌈

<span id="page-77-0"></span>ECUC partitions as well.⌋ ()

**10.1.4 EthCtrlConfigEgress**

*Configuration Parameters* 

*Multiplicity* 1

*Included Containers* 

*Post-Build Variant* 

*SWS Item* **ECUC\_Eth\_00046 :**  *Container Name* EthCtrlConfigEgress

*SWS Item* **ECUC\_Eth\_00052 :** 

*Parent Container* EthCtrlConfigEgress

*Name* EthCtrlConfigEgressLastSchedulerRef

*Type* Reference to [ EthCtrlConfigScheduler ] *Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Description* Represents a Fifo at the egress side.

EthCtrlConfigEgressFifo 0..\* Represents a Fifo at the egress side. EthCtrlConfigScheduler 1..\* Represents a Scheduler on the egress side. EthCtrlConfigShaper 0..\* Represents a Shaper an the egress side.

*Parent Container* EthCtrlConfig

*Scope / Dependency* scope: local

<span id="page-77-1"></span>**10.1.5 EthCtrlConfigEgressFifo**

*Multiplicity* true

*SWS Item* **ECUC\_Eth\_00047 :**  *Container Name* EthCtrlConfigEgressFifo *Parent Container* EthCtrlConfigEgress

78 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

79 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Multiplicity* 0..\*

*Range* 0 .. 7 *Default value* --

*SWS Item* **ECUC\_Eth\_00049 :** 

*Parent Container* EthCtrlConfigEgressFifo

*Type* EcucIntegerParamDef

*Name* EthCtrlConfigEgressFifoPriorityAssignment

*Description* Message egress prority assignment.

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eth\_00050 :** 

*Description* Fifo buffer count.

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eth\_00048 :**  *Name* EthCtrlConfigEgressFifoIdx *Parent Container* EthCtrlConfigEgressFifo *Description* Egress Fifo index.

*Type* EcucIntegerParamDef

*Parent Container* EthCtrlConfigEgressFifo

*Type* EcucIntegerParamDef

*Name* EthCtrlConfigEgressFifoBufTotal

*SWS Item* **ECUC\_Eth\_00051 :** 

*Parent Container* EthCtrlConfigEgressFifo

*Type* EcucIntegerParamDef

*Name* EthCtrlConfigEgressFifoBufLenByte

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Length of Fifo elements in bytes.

*Class* 

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

1..\* Defines an ordered list of predecessors for this

scheduler.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

80 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Post-Build Variant* 

*Class* 

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

<span id="page-79-0"></span>**10.1.6 EthCtrlConfigScheduler**

*SWS Item* **ECUC\_Eth\_00053 :**  *Container Name* EthCtrlConfigScheduler *Parent Container* EthCtrlConfigEgress

<span id="page-79-1"></span>**10.1.7 EthCtrlConfigSchedulerPredecessor**

*Container Name* EthCtrlConfigSchedulerPredecessor

*Name* EthCtrlConfigSchedulerPredecessorOrder *Parent Container* EthCtrlConfigSchedulerPredecessor

*Description* Defines the order of the scheduler predecessors.

18446744073709551615

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Defines an ordered list of predecessors for this scheduler.

*SWS Item* **ECUC\_Eth\_00054 :** 

*SWS Item* **ECUC\_Eth\_00055 :** 

*Type* EcucIntegerParamDef

*Parent Container* EthCtrlConfigScheduler

*Description* Represents a Scheduler on the egress side.

*Container Name Multiplicity Scope / Dependency* 

*No Included Containers* 

*Configuration Parameters* 

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eth\_00056 :** 

*Default value* -- *Post-Build Variant Value* true

EthCtrlConfigSchedulerPredecesso

*Included Containers* 

r

81 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Name* EthCtrlConfigSchedulerPredecessorRef *Parent Container* EthCtrlConfigSchedulerPredecessor

*Multiplicity* 1

*No Included Containers* 

<span id="page-80-0"></span>**10.1.8 EthCtrlConfigShaper**

*Configuration Parameters* 

*Multiplicity* 0..1

*Range* 0 ..

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eth\_00059 :** 

*Parent Container* EthCtrlConfigShaper

*Name* EthCtrlConfigShaperPredecessorFifoRef

*Type* Reference to [ EthCtrlConfigEgressFifo ] *Value Configuration Class Pre-compile time* X All Variants

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*No Included Containers* 

*SWS Item* **ECUC\_Eth\_00057 :**  *Container Name* EthCtrlConfigShaper *Parent Container* EthCtrlConfigEgress

*SWS Item* **ECUC\_Eth\_00058 :** 

*Parent Container* EthCtrlConfigShaper

*Type* EcucIntegerParamDef

*Name* EthCtrlConfigShaperIdleSlope

*Description* Represents a Shaper an the egress side.

*Scope / Dependency* scope: local

*Description* Choice reference to the scheduler predecessor.

EthCtrlConfigShaper ] *Value Configuration Class Pre-compile time* X All Variants

> *Link time* -- *Post-build time* --

*Description* Defines the increase of credit in bits per second for the AVB shaper.

18446744073709551615

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the fifo which is the predecessor for this shaper.

*Link time* -- *Post-build time* --

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Type* Choice reference to [ EthCtrlConfigEgressFifo , EthCtrlConfigScheduler ,

82 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

<span id="page-81-0"></span>**10.1.9 EthCtrlConfigIngress**

*Configuration Parameters* 

*Included Containers* 

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eth\_00044 :** 

*Description* Fifo buffer count.

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Parent Container* EthCtrlConfigIngressFifo

*Type* EcucIntegerParamDef

*Name* EthCtrlConfigIngressFifoBufTotal

*SWS Item* **ECUC\_Eth\_00040 :**  *Container Name* EthCtrlConfigIngress

*Description* Configuration of one Ethernet controler ingress behavior.

EthCtrlConfigIngressFifo 0..\* Represents a Fifo at the ingress side.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Container Name Multiplicity Scope / Dependency* 

*Description* Represents a Fifo at the ingress side.

*Name* EthCtrlConfigIngressFifoBufLenByte

*Description* Length of Fifo elements in bytes.

*Parent Container* EthCtrlConfig

<span id="page-81-1"></span>**10.1.10 EthCtrlConfigIngressFifo**

*SWS Item* **ECUC\_Eth\_00041 :**  *Container Name* EthCtrlConfigIngressFifo *Parent Container* EthCtrlConfigIngress

*SWS Item* **ECUC\_Eth\_00045 :** 

*Parent Container* EthCtrlConfigIngressFifo

*Type* EcucIntegerParamDef

83 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Description* Reference to the DemEventParameter which shall be issued when the error "Controller access failed" has occured.

specific error references.

*SWS Item* **ECUC\_Eth\_00043 :**  *Name* EthCtrlConfigIngressFifoIdx *Parent Container* EthCtrlConfigIngressFifo *Description* Ingress Fifo index.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

error occurs. The EventId is taken from the referenced

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Multiplicity* 0..\*

*Range* 0 .. 7 *Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

<span id="page-82-0"></span>**10.1.11 EthDemEventParameterRefs**

*SWS Item* **ECUC\_Eth\_00016 :** 

*SWS Item* **ECUC\_Eth\_00017 :**  *Name* ETH\_E\_ACCESS

*Parent Container* EthDemEventParameterRefs

*Parent Container* EthCtrlConfig

*Container Name* EthDemEventParameterRefs

*No Included Containers* 

*Description* 

*Configuration Parameters* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Eth\_00042 :** 

*Parent Container* EthCtrlConfigIngressFifo

*Type* EcucIntegerParamDef

*Name* EthCtrlConfigIngressFifoPriorityAssignment

*Description* Message ingress prority assignment.

84 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Description* Reference to the DemEventParameter which shall be issued when the error "Late Collisions" has occured.

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Name* ETH\_E\_CRC

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*SWS Item* **ECUC\_Eth\_00029 :**  *Name* ETH\_E\_LATECOLLISION *Parent Container* EthDemEventParameterRefs

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Eth\_00023 :** 

*Parent Container* EthDemEventParameterRefs

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Eth\_00026 :**  *Name* ETH\_E\_ALIGNMENT

*Parent Container* EthDemEventParameterRefs

*Post-Build Variant* 

*Class* 

*Type* Symbolic name reference to [ DemEventParameter ]

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the DemEventParameter which shall be issued when the

error "CRC Failure" has occured.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* Symbolic name reference to [ DemEventParameter ]

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the DemEventParameter which shall be issued when the error "Alignment Error" has occured.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* Symbolic name reference to [ DemEventParameter ]

*Type* Symbolic name reference to [ DemEventParameter ]

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the DemEventParameter which shall be issued when the error "Oversized Frame" has occured.

*Description* Reference to the DemEventParameter which shall be issued when the error "Multiple Collisions" has occured.

85 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Description* Reference to the DemEventParameter which shall be issued when the error "receive frames lost" has occured.

*Post-Build Variant* 

*Class* 

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true

*Post-Build Variant* 

*SWS Item* **ECUC\_Eth\_00021 :** 

*Name* ETH\_E\_RX\_FRAMES\_LOST *Parent Container* EthDemEventParameterRefs

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Eth\_00025 :**  *Name* ETH\_E\_OVERSIZEFRAME *Parent Container* EthDemEventParameterRefs

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Eth\_00028 :** 

*Name* ETH\_E\_MULTIPLECOLLISION *Parent Container* EthDemEventParameterRefs

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* Symbolic name reference to [ DemEventParameter ]

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the DemEventParameter which shall be issued when the error "Undersized Frame" has occured.

*Description* Reference to the DemEventParameter which shall be issued when the error "Single Collisions" has occured.

86 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Description* General configuration of Ethernet Driver module

*Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eth\_00001 :** 

*Container Name* EthGeneral

*No Included Containers* 

<span id="page-85-0"></span>**10.1.12 EthGeneral**

*Parent Container* Eth

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Eth\_00024 :** 

*Name* ETH\_E\_UNDERSIZEFRAME *Parent Container* EthDemEventParameterRefs

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Eth\_00027 :** 

*Name* ETH\_E\_SINGLECOLLISION *Parent Container* EthDemEventParameterRefs

*Class* 

87 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthGeneral

*Scope / Dependency* scope: local

*Parent Container* EthGeneral

*Scope / Dependency* scope: local

*Parent Container* EthGeneral

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*SWS Item* **ECUC\_Eth\_00061 :** 

*Type* EcucBooleanParamDef

*Name* EthGetTxErrorCounterValuesApi

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Eth\_00036 :**  *Name* EthGetEtherStatsApi

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Eth\_00035 :**  *Name* EthGetDropCountApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Eth\_00003 :**  *Name* EthDevErrorDetect

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables Eth\_GetCounterValues API.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables Eth\_GetEtherStats API.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables/Disables Eth\_GetTxErrorCounterValues API.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Switches the development error detection and notification on or off.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

true: detection and notification is enabled.

false: detection and notification is disabled.

*Parent Container* EthGeneral

88 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Link time* --

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthGeneral

*Scope / Dependency* scope: local

*Name* EthIndex *Parent Container* EthGeneral

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthGeneral

*Range* ]0 .. INF[

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Eth\_00022 :**  *Name* EthMainFunctionPeriod

*Type* EcucFloatParamDef

*Multiplicity* 1

*SWS Item* **ECUC\_Eth\_00018 :** 

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Eth\_00037 :**  *Name* EthGlobalTimeSupport

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Eth\_00060 :**  *Name* EthGetTxStatsApi *Parent Container* EthGeneral

*Type* EcucBooleanParamDef

*Description* Enables/Disables Eth\_GetTxStats API.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

present it shall have the Id 0.

*Link time* -- *Post-build time* --

*Description* Specifies the period of main function Eth\_MainFunction in seconds.

Ethernet driver does not require this information but the BSW scheduler.

*Description* Enables/Disables the GlobalTime APIs used amongst others by Global Time Synchronization over Ethernet.

*Description* Specifies the InstanceId of this module instance. If only one instance is

89 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Maps the Ethernet driver to zero or multiple ECUC partitions to make the

an independent instance in each of the partitions.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

EthCtrlOffloading 1 Configuration of hardware offloading features.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

modules API available in this partition. The Ethernet driver will operate as

*Description* Limits the total number of supported controllers.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Parent Container* EthGeneral

*Range* 1 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eth\_00004 :**  *Name* EthVersionInfoApi *Parent Container* EthGeneral

*Type* EcucBooleanParamDef

*Description* Enables / Disables version info API

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthGeneral

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Post-Build Variant* 

*Included Containers* 

[SWS\_Eth\_00259] ⌈

*Class* 

*SWS Item* **ECUC\_Eth\_00064 :**  *Name* EthEcucPartitionRef

*Type* Reference to [ EcucPartition ]

*SWS Item* **ECUC\_Eth\_00002 :**  *Name* EthMaxCtrlsSupported

*Type* EcucIntegerParamDef

90 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

The module will operate as an independent instance in each of the partitions, means

<span id="page-89-0"></span>the called API will only target the partition it is called in.⌋()

*Description* Configuration of hardware offloading features.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables hardware offloading for ICMP checksums.

*Link time* -- *Post-build time* --

*Description* Enables / Disables hardware offloading for IPv4 checksums.

*Link time* -- *Post-build time* --

*Description* Enables / Disables hardware offloading for TCP checksums.

*Link time* -- *Post-build time* --

*Description* Enables / Disables hardware offloading for UDP checksums.

*Name* EthCtrlEnableOffloadChecksumICMP

*Name* EthCtrlEnableOffloadChecksumIPv4

*Name* EthCtrlEnableOffloadChecksumTCP

*Name* EthCtrlEnableOffloadChecksumUDP

**10.1.13 EthCtrlOffloading**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Eth\_00030 :**  *Container Name* EthCtrlOffloading *Parent Container* EthGeneral

*SWS Item* **ECUC\_Eth\_00032 :** 

*Type* EcucBooleanParamDef

*Parent Container* EthCtrlOffloading

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eth\_00034 :** 

*Parent Container* EthCtrlOffloading

*SWS Item* **ECUC\_Eth\_00033 :** 

*Type* EcucBooleanParamDef

*Parent Container* EthCtrlOffloading

*SWS Item* **ECUC\_Eth\_00031 :** 

*Type* EcucBooleanParamDef

*Parent Container* EthCtrlOffloading

91 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

*Scope / Dependency* scope: local

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

92 of 92 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

<span id="page-91-0"></span>**11 Not applicable requirements**

These requirements are not applicable to this specification (BSW00170).

**[SWS\_Eth\_00999]**