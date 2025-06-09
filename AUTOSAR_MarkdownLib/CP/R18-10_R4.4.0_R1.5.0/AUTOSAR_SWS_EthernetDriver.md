Support of host controllers with

Asynchronous frame transmission

Multicast MAC address handling in

Minor adaptions and corrections

 Quality of Service (QoS) support Ethernet statistics counter access

 Eth\_ControllerInit functionality merged into Eth\_Init API

to Default Error Tracer IRQ handler API removed

Asynchronous API gPTP Timestamp Support Enhanced Production Errors

Handling Registers

Area Networks) Editorial changes

Change from Synchronous to

 Introduction of periodic call to Eth\_SetControllerMode

Support of VLANs (Virtual Local

Development Error Tracer renamed

Changed Access to Statistic Frame

Timestamp improvements

multiple cores

Switches

1 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

**Document Title** Specification of Ethernet Driver

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 430

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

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

Changes in API of

Editorial changes

documentation

filtering

EthIf\_SetPhysAddr

2 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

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

3 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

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

6 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

7 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

Currently, chapter [5](#page-13-0) [Dependencies to other modules](#page-13-0) does not describe the versions

of dependent modules. Thus, a version check will extend the chapter.

**Known Limitations**

8 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

<span id="page-7-0"></span>**1 Introduction and functional overview**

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

[Figure 1.1](#page-8-0) depicts the lower part of the Ethernet stack. One Ethernet Interface

accesses several controllers using one or several Ethernet Drivers.

9 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

Note: The Ethernet Driver is specified in a way that allows for object code delivery of the code module, following the "one-fits-all" principle, i.e. the entire configuration of the Ethernet Interface can be carried out without modifying any source code. Thus, the configuration of the Ethernet Driver can be carried out largely without detailed

<span id="page-8-0"></span>**Figure 1.1: Ethernet stack module overview**

knowledge of the Ethernet Driver software.

10 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

<span id="page-9-0"></span>**2 Acronyms and abbreviations**

*Description:*

MCG Module Configuration Generator

TCP Transmission Control Protocol UDP User Datagram Protocol

Eth Ethernet Driver (AUTOSAR BSW module) EthIf Ethernet Interface (AUTOSAR BSW module)

EthTrcv Ethernet Transceiver Driver (AUTOSAR BSW module)

MII Media Independent Interface (standardized Interface provided by Ethernet controllers to access Ethernet transceivers)

EC Ethernet controller

ISR Interrupt Service Routine

*Abbreviation / Acronym:*

11 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

<span id="page-10-0"></span>**3 Related documentation**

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

<span id="page-10-1"></span>**3.1 Input documents** 

12 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

<span id="page-11-2"></span>[16] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_SWS\_DiagnosticEventManager

[18] Specification of ECU State Manager AUTOSAR\_SWS\_ECUStateManager.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-11-0"></span>**3.2 Related standards and norms**

[20] IEEE 802.3-2006

<span id="page-11-4"></span>[22] IETF RFC 2819

<span id="page-11-1"></span>**3.3 Related specification**

[17] Specification of Diagnostics Event Manager

[19] General Specification of Basic Software Modules

[21] IEC 7498-1 The Basic Model, IEC Norm, 1994

<span id="page-11-3"></span>[23] IEEE Standard 802.1AS™- 30 of March 2011

BSW General), which is also valid for Ethernet Driver.

required specification for Ethernet Driver.

<http://standards.ieee.org/getieee802/download/802.1AS-2011.pdf>

AUTOSAR provides a General Specification on Basic Software modules [19] (SWS

Thus, the specification SWS BSW General shall be considered as additional and

13 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

<span id="page-12-0"></span>**4 Constraints and assumptions**

execution must not be pre-empted by itself.

Transmission Control Protocol (TCP).

<span id="page-12-2"></span>asynchronous/synchronous behaviour.

**4.2 Applicability to car domains**

demanding use cases, i.e. for low data rates.

The Ethernet Driver module is only able to handle a single thread of execution. The

It is not possible to transmit data which exceeds the available buffer size of the used

controller. Longer data has to be transmitted using the Internet Protocol (IP) or

The [Ethernet BSW stack](#page-15-1) is intended to be used wherever high data rates are required but no hard real-time is required. Of course, it can also be used for less-

Depending on the Ethernet hardware, it may become necessary that implementations deviate from API specifications in respect to the

<span id="page-12-1"></span>**4.1 Limitations**

14 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

<span id="page-13-0"></span>**5 Dependencies to other modules**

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

15 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

<span id="page-14-0"></span>**6 Requirements traceability**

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

16 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

Furthermore a Switch device might be connected to a dedicated controller index of an Ethernet Driver. This scenario leads to additional interaction between the Switch Driver and the Ethernet Driver [\[Figure 7.2\]](#page-16-1). The Ethernet Driver ask the Switch Driver for a special treatment to ensure that the current Ethernet frame could be managed

<span id="page-15-0"></span>**7 Functional specification**

<span id="page-15-2"></span>**Figure 7.1: Basic Structure of the [Ethernet BSW stack](#page-15-1)**

in the Switch later on.

As part of the AUTOSAR Layered Software Architecture according to [Figure 7.1,](#page-15-2) the Ethernet BSW modules also form a layered software stack. [Figure 7.1](#page-15-2) depicts the basic structure of this Ethernet BSW stack. The Ethernet Interface module accesses several controllers using the Ethernet Driver layer, which can be made up of several

<span id="page-15-1"></span>**7.1 Ethernet BSW stack**

Ethernet Drivers modules.

17 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

Users of the Ethernet Driver identify controller resources using an indexing scheme

<span id="page-16-1"></span>**Figure 7.2: HW/SW basic structure including Switch device**

<span id="page-16-0"></span>**7.1.1 Indexing scheme**

as depicted in [Figure 7.3.](#page-16-2)

<span id="page-16-2"></span>**Figure 7.3: Ethernet Driver indexing scheme**

[SWS\_Eth\_00003] ⌈

18 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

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

<span id="page-17-0"></span>buffer used for an Ethernet Driver. ⌋()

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

DET API functions are specified in [\[16\].](#page-11-2)

types of the respective platform. ⌋()

files and header files. ⌋()

19 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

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

functionalities (see document [\[23\]](#page-11-3)). ⌋()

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

*[hex]*

ETH\_E\_INV\_CTRL\_IDX 0x01

20 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Type or error Relevance Related error code Value* 

Eth module or Development ETH\_E\_UNINIT 0x02

shall be used to to inform the Switch Driver about a required special treatment for Switch management purpose (see document AUTOSAR\_SWS\_EthernetInterface).

The Ethernet Driver module shall provide an XML file that contains the data, which is required for the SW identification (it shall contain the vendor identification, module ID and software version information), configuration and integration process. This file should describe vendor specific configuration parameters as well as it should contain

The MCG shall read the ECU configuration description of the Ethernet Driver module(s). Ethernet Driver related configuration data is contained in the Ethernet

The MCG shall ensure the consistency of the generated configuration data. ⌋()

configuration time. None of the communication parameters shall be calculated at

The start address of post-build time configuration data shall be passed during module

An assignment of those configuration classes to configuration parameters can be

A detailed description of all Ethernet Driver related configuration parameters can be

The configuration of the Ethernet Driver module shall be calculated at ECU

<span id="page-19-0"></span>⌋()

**7.1.3 Configuration description**

recommended configuration parameter values. ⌋()

Driver module configuration description. ⌋()

[SWS\_Eth\_00012] ⌈

[SWS\_Eth\_00125] ⌈

[SWS\_Eth\_00126] ⌈

[SWS\_Eth\_00013 ]⌈

[SWS\_Eth\_00014] ⌈

found in chapter [10.](#page-58-0)

initialization (see chapter [8.3.1\)](#page-33-1). ⌋()

<span id="page-19-1"></span>found in chapter [10](#page-58-0) of this document.

Invalid controller index Development

error

**7.2 Error classification**

<span id="page-19-2"></span>**7.2.1 Development Errors**

[SWS\_Eth\_00016] ⌈

runtime. ⌋()

ETH\_E\_PARAM\_POINTER 0x03

ETH\_E\_INV\_PARAM 0x04

ETH\_E\_INV\_MODE 0x05

21 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Detection Criteria:* Fail When lost frames are detected the module shall report the

Extended production errors are handled as events of the Diagnostic Event Manager.

Fail When access to the Ethernet Controller fails the module

Pass When access to the Ethernet Controller succeds the

shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM.

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

assigned externally by the configuration of the Diagnostic Event Manager, and are

The event IDs are defined in the following tables, while the actual values are

DEM.

*Long Description:* Monitors the loss of Ethernet frames during reception.

controller was not

Invalid pointer in parameter list

**7.2.2 Runtime Errors**

**7.2.3 Transient Faults**

<span id="page-20-1"></span>There are no runtime errors.

<span id="page-20-2"></span>There are no transient faults.

**7.2.4 Production Errors**

<span id="page-20-3"></span>There are no production errors.

**7.2.5 Extended Production Errors**

included in the module via Dem.h.

*Error Name:* ETH\_E\_ACCESS

*Short Description:* Ethernet Controller Access Failure.

*Error Name:* ETH\_E\_RX\_FRAMES\_LOST

*Short Description:* Ethernet Frames Lost.

*Long Description:* Monitors the access to the Ethernet Controller.

[SWS\_Eth\_00173] ⌈

*Detection Criteria:*

[SWS\_Eth\_00174] ⌈

⌋()

*Secondary Parameters:* None. *Time Required:* None. *Monitor Frequency* None.

error

error

error

error

Invalid parameter Development

Invalid mode Development

Development

initialized

<span id="page-20-0"></span>⌋()

extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM. Pass When Ethernet Controller is successfully initialized the

Fail When invalid frames are detected the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM. Pass When Ethernet Controller is successfully initialized the

Fail When invalid frames are detected the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM. Pass When Ethernet Controller is successfully initialized the

Fail When invalid frames are detected the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM. Pass When Ethernet Controller is successfully initialized the

> module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

> module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

> module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

DEM.

DEM.

*Long Description:* Monitors undersize Ethernet frames during reception.

*Long Description:* Monitors oversize Ethernet frames during reception.

DEM.

DEM.

*Long Description:* Monitors invalid Ethernet frames during reception.

*Secondary Parameters:* None. *Time Required:* None. *Monitor Frequency* None.

*Secondary Parameters:* None. *Time Required:* None. *Monitor Frequency* None.

*Secondary Parameters:* None. *Time Required:* None.

*Monitor Frequency* None.

*Secondary Parameters:* None. *Time Required:* None. *Monitor Frequency* None.

[SWS\_Eth\_00221] ⌈

*Detection Criteria:*

*Error Name:* ETH\_E\_UNDERSIZEFRAME

*Error Name:* ETH\_E\_OVERSIZEFRAME *Short Description:* Frame Size Overflow

*Short Description:* Frame Size Underflow

*Error Name:* ETH\_E\_CRC *Short Description:* CRC Failure

[SWS\_Eth\_00219] ⌈

*Detection Criteria:*

[SWS\_Eth\_00220] ⌈

*Detection Criteria:*

⌋()

⌋()

⌋()

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

22 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

Fail When invalid frames are detected the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM. Pass When Ethernet Controller is successfully initialized the

Fail When frame collisions are detected the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM. Pass When Ethernet Controller is successfully initialized the

Fail When fram collisions are detected the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM. Pass When Ethernet Controller is successfully initialized the

Fail When frame collisions are detected the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM. Pass When Ethernet Controller is successfully initialized the

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

DEM.

DEM.

DEM.

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

23 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

⌋()

⌋()

⌋()

⌋()

[SWS\_Eth\_00222] ⌈

*Detection Criteria:*

[SWS\_Eth\_00223] ⌈

*Detection Criteria:*

[SWS\_Eth\_00224] ⌈

*Detection Criteria:*

[SWS\_Eth\_00225] ⌈

*Detection Criteria:*

*Secondary Parameters:* None. *Time Required:* None. *Monitor Frequency* None.

*Secondary Parameters:* None. *Time Required:* None. *Monitor Frequency* None.

*Secondary Parameters:* None. *Time Required:* None. *Monitor Frequency* None.

*Error Name:* ETH\_E\_ALIGNMENT *Short Description:* Frame Alignment Error *Long Description:* Monitors alignment errors.

*Error Name:* ETH\_E\_SINGLECOLLISION *Short Description:* Single Frame Collision

*Error Name:* ETH\_E\_MULTIPLECOLLISION

*Long Description:* Monitors Ethernet multiple frame collision.

*Short Description:* Multiple Frame Collision

*Error Name:* ETH\_E\_LATECOLLISION *Short Description:* Late Frame Collision

*Long Description:* Monitors Ethernet late frame collision.

*Long Description:* Monitors Ethernet single frame collision.

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

DEM.

*Secondary Parameters:* None. *Time Required:* None. *Monitor Frequency* None.

⌋()

24 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

25 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

ETH\_MODE\_ACTIVE 0x01 Controller enabled

<span id="page-24-0"></span>**8 API specification**

<span id="page-24-1"></span>**8.1 Imported types** 

**[SWS\_Eth\_00026]** ⌈

<span id="page-24-2"></span>⌋ (SRS\_Eth\_00127)

<span id="page-24-3"></span>**8.2 Type definitions**

**8.2.1 Eth\_ConfigType**

*Available via:* Eth.h

**8.2.2 Eth\_ModeType**

*Name:* Eth\_ModeType *Type:* Enumeration

**[SWS\_Eth\_00158]** ⌈

<span id="page-24-4"></span>⌋ ()

*Name:* Eth\_ConfigType *Type:* Structure

*Range:* Implementation specific.

**[SWS\_Eth\_00156]** ⌈

This chapter lists all types included from the following modules:

Rte\_Dem\_Type.h Dem\_EventStatusType

Eth\_GeneralTypes.h Eth\_TimeStampQualType Eth\_GeneralTypes.h Eth\_TimeStampType

Eth\_GeneralTypes.h Eth\_TxErrorCounterValuesType

Eth\_GeneralTypes.h Eth\_CounterType Eth\_GeneralTypes.h Eth\_DataType Eth\_GeneralTypes.h Eth\_FilterActionType Eth\_GeneralTypes.h Eth\_FrameType Eth\_GeneralTypes.h Eth\_ModeType Eth\_GeneralTypes.h Eth\_RxStatsType Eth\_GeneralTypes.h Eth\_RxStatusType

Eth\_GeneralTypes.h Eth\_TxStatsType

*Description:* Implementation specific structure of the post build configuration

*Range:* ETH\_MODE\_DOWN 0x00 Controller disabled

StandardTypes.h Std\_VersionInfoType

*Module Header File Imported Type* ComStack\_Types ComStackTypes.h BufReq\_ReturnType Dem Rte\_Dem\_Type.h Dem\_EventIdType

Eth\_GeneralTypes Eth\_GeneralTypes.h Eth\_BufIdxType

Std\_Types StandardTypes.h Std\_ReturnType

26 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Description:* This type defines the controller modes

*Range:* ETH\_STATE\_UNINIT 0x00 Driver is not yet configured

available for debugging.

ETH\_STATE\_INIT 0x01 Driver is configured *Description:* Status supervision used for Development Error Detection. The state shall be

*Description:* This type defines the Ethernet frame type used in the Ethernet frame header

*Description:* This type defines the Ethernet data type used for data transmission. Its definition

*Available via:* Eth\_GeneralTypes.h

*Name:* Eth\_StateType *Type:* Enumeration

*Available via:* Eth\_GeneralTypes.h

*Name:* Eth\_FrameType

*Name:* Eth\_DataType

*Type:* uint8, uint16, uint32

*Available via:* Eth\_GeneralTypes.h

*Name:* Eth\_BufIdxType

*Description:* Ethernet buffer identifier type. *Available via:* Eth\_GeneralTypes.h

*Name:* Eth\_RxStatusType

depends on the used CPU.

*Available via:* Eth\_GeneralTypes.h

**8.2.3 Eth\_StateType**

**[SWS\_Eth\_00159]** ⌈

**8.2.4 Eth\_FrameType**

*Type:* uint16

**[SWS\_Eth\_00160]** ⌈

**8.2.5 Eth\_DataType**

**[SWS\_Eth\_00161]** ⌈

**8.2.6 Eth\_BufIdxType**

*Type:* uint32

**8.2.7 Eth\_RxStatusType**

**[SWS\_Eth\_00162]** ⌈

**[SWS\_Eth\_00175]** ⌈

<span id="page-25-0"></span>⌋ ()

<span id="page-25-1"></span>⌋ ()

<span id="page-25-2"></span>⌋ ()

<span id="page-25-3"></span>⌋ ()

<span id="page-25-4"></span>⌋ ()

available

available

available

reception is blocked in the lower layer

ETH\_NOT\_RECEIVED 0x01Ethernet frame has not been

ETH\_RECEIVED\_MORE\_DATA\_AVAILABLE 0x02Ethernet frame has been

received and if so, whether more frames are available or frames got lost.

received, no further frames

received, no further frames

received, more frames are

27 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Element:* uint32 nanoseconds Nanoseconds part of the time

*Type:* Enumeration

*Available via:* Eth\_GeneralTypes.h

*Name:* Eth\_FilterActionType

*Available via:* Eth\_GeneralTypes.h

**8.2.9 Eth\_TimeStampQualType**

*Name:* Eth\_TimeStampQualType

*Available via:* Eth\_GeneralTypes.h

*Name:* Eth\_TimeStampType

**8.2.10 Eth\_TimeStampType**

*Type:* Structure

**[SWS\_Eth\_00178]** ⌈

**8.2.8 Eth\_FilterActionType**

*Type:* Enumeration

**[SWS\_Eth\_00163]** ⌈

**[SWS\_Eth\_00177]** ⌈

*Type:* --

<span id="page-26-0"></span>⌋ ()

<span id="page-26-1"></span>⌋ ()

<span id="page-26-2"></span>⌋ ()

*Range:* ETH\_RECEIVED 0x00Ethernet frame has been

*Description:* Used as out parameter in Eth\_Receive() indicates whether a frame has been

*Range:* ETH\_ADD\_TO\_FILTER 0x00 add the MAC address to the filter, meaning allow

*Description:* The Enumeration Type Eth\_FilterActionType describes the action to be taklen for the

MAC address given in \*PhysAddrPtr.

*Range:* ETH\_VALID 0 --

ETH\_INVALID 1 -- ETH\_UNCERTAIN 2 -- *Description:* Depending on the HW, quality information regarding the evaluated time stamp

reception ETH\_REMOVE\_FROM\_FILTER 0x01 remove the MAC address from the filter, meaning

might be supported. If not supported, the value shall be always Valid. For Uncertain and Invalid values, the upper layer shall discard the time stamp.

uint32 seconds 32 bit LSB of the 48 bits Seconds part of

the time

IngressTimeStampSync1

[0..255,0..255,0..255,0..255,0..255,0..255]

mask (0x00000001->Port0, 0x80000001-

OriginTimeStampSync1[FUP1]

uint16 secondsHi 16 bit MSB of the 48 bits Seconds part of

*Description:* Variables of this type are used for expressing time stamps including relative time

0 to 281474976710655s == 3257812230d [0xFFFF FFFF FFFF]

Bit 30 and 31 reserved, default: 0

*Element:* Eth\_TimeStampType diff time difference

*Description:* Variables of this type are used to express time differences.

*Description:* Variables of this type are used to express frequency ratios.

0 to 999999999ns [0x3B9A C9FF]

*Available via:* Eth\_GeneralTypes.h

*Name:* Eth\_TimeIntDiffType

*Available via:* Eth\_GeneralTypes.h

*Name:* Eth\_RateRatioType

*Available via:* Eth\_GeneralTypes.h

*Name:* Eth\_MacVlanType

**8.2.11 Eth\_TimeIntDiffType**

*Type:* Structure

**8.2.12 Eth\_RateRatioType**

*Type:* Structure

**8.2.13 Eth\_MacVlanType**

*Type:* Structure

**[SWS\_Eth\_91001]** ⌈

**[SWS\_Eth\_00180]** ⌈

**[SWS\_Eth\_00179]** ⌈

<span id="page-27-0"></span>⌋ ()

<span id="page-27-1"></span>⌋ ()

<span id="page-27-2"></span>⌋ ()

and absolute calendar time. The absolute time starts at 1970-01-01.

invalid value in nanoseconds: [0x3B9A CA00] to [0x3FFF FFFF]

boolean sign Positive (True) / negative (False) time

Eth\_TimeIntDiffType OriginTimeStampDelta OriginTimeStampSync2[FUP2]

-

the time

28 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

uint16 VlanId Specifies the VLAN address

0..65535

uint32 SwitchPort Specifies the ports of the switch as bit

*Element:* uint8[6] MacAddr Specifies the MAC address

*Element:* Eth\_TimeIntDiffType IngressTimeStampDelta IngressTimeStampSync2 -

were less than 64 octets long (excluding framing bits, but including FCS octets) and were otherwise well formed. (see

longer than 1518 octets (excluding framing bits, but including FCS octets) and were otherwise well formed. (see

which are received and are not an integral number of octets in length and

RFC1643 dot3StatsSQETestErrors

were chosen to be discarded even though no errors had been detected to prevent their being deliverable to a higher-layer protocol. One possible reason for discarding such a packet could be to free up buffer space. (see

IETF RFC 2233 ifInDiscards)

were chosen to be discarded even though no errors had been detected to prevent their being transmitted. One possible reason for discarding such a packet could be to free up buffer space.

IETF RFC 1757)

IETF RFC 1757)

do not pass the CRC.

>Port31+Port0)

In case of Macaddr contains a Multicast Address MacVlanType.SwitchPort shall be

handled as Bitmask, each bit represents a Switch Port, Bit 0 represents EthSwichtPortIdx = 0 , Bit 1 represents EthSwichtPortIdx = 1 and so on. In case of Macaddr contains not a Multicast Address MacVlanType.SwitchPort

shall be handled as a value representing the EthSwitchPortIdx.

*Element:* uint32 DropPktBufOverrundropped packets due to buffer overrun

uint32 DropPktCrc dropped packets due to CRC errors uint32 UndersizePkt number of undersize packets which

uint32 OversizePkt number of oversize packets which are

uint32 AlgnmtErr number of alignment errors, i.e. packets

uint32 SqeTestErr SQE test error according to IETF

uint32 DiscInbdPkt The number of inbound packets which

uint32 ErrInbdPkt total number of erroneous inbound

uint32 DiscOtbdPkt The number of outbound packets which

packets

*Description:* This type is used to read out addresses from the address resolution logic (ARL)

table of the switch.

typedef struct { uint8 MacAddr[6U]; uint16 VlanId; uint32 SwitchPort; } Eth\_MacVlanType;

*Available via:* Eth\_GeneralTypes.h

*Name:* Eth\_CounterType

<span id="page-28-0"></span>⌋ (SRS\_ETH\_00086)

**[SWS\_Eth\_91007]** ⌈

**8.2.14 Eth\_CounterType**

*Type:* Structure

29 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

(see IETF RFC 2233 ifOutDiscards)

successfully transmitted frames on a

successfully transmitted frames on a

transmission is inhibited by more than one collision. (see IETF RFC1643 dot3StatsMultipleCollisionFrames)

of times that a collision is detected on a particular interface later than 512 bittimes into the transmission of a packet.

> packets were dropped by the probe due to lack of resources. Also described in IETF RFC 2819 MIB

(including those in bad packets) received on the network (excluding framing bits but including FCS octets). Also described in IETF RFC 2819 MIB etherStatsOctets.

(including bad packets, broadcast packets, and multicast packets) received. Also described in IETF

etherStatsDropEvents.

(see IETF RFC1643 dot3StatsLateCollisions)

count of frames for which the first transmission attempt on a particular interface is delayed because the medium is busy. (see IETF RFC1643 dot3StatsDeferredTransmissions)

transmission is inhibited by exactly one

particular interface for which

collision. (see IETF RFC1643 dot3StatsSingleCollisionFrames)

particular interface for which

uint32 ErrOtbdPkt total number of erroneous outbound

uint32 SnglCollPkt Single collision frames: A count of

uint32 MultCollPkt Multiple collision frames: A count of

uint32 DfrdPkt Number of deferred transmission: A

uint32 LatCollPkt Number of late collisions: The number

uint32 HwDepCtr0 hardware dependent counter value uint32 HwDepCtr1 hardware dependent counter value uint32 HwDepCtr2 hardware dependent counter value uint32 HwDepCtr3 hardware dependent counter value

*Description:* Statistic counter for diagnostics.

*Available via:* Eth\_GeneralTypes.h

**8.2.15 Eth\_RxStatsType**

*Type:* Structure

*Name:* Eth\_RxStatsType

**[SWS\_Eth\_91002]** ⌈

<span id="page-29-0"></span>⌋ ()

packets

30 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Element:* uint32 RxStatsDropEvents The total number of events in which

uint32 RxStatsOctets The total number of octets of data

uint32 RxStatsPkts The total number of packets

RFC 2819 MIB etherStatsPkts

in IETF RFC 2819 MIB etherStatsBroadcastPkts

in IETF RFC 2819 MIB etherStatsMulticastPkts.

received that were directed to the broadcast address. Also described

received that were directed to a multicast address. Also described

received that had a length of bertween 64 and 1518 octets that had either a bad Frame Check Sequence (FCS) with an integral number of octets (FCS Error) or a bad FCS with a non-integral number of octets (Alignment Error). Also described in IETF RFC 2819 MIB etherStatsCRCAlignErrors

received that were less than 64 octets long (excluding framing bits, but including FCS octets) and were

otherwise well formed. Also described in IETF RFC 2819 MIB

received that were longer than 1518 octets (excluding framing bits, but including FCS octets) and were

otherwise well formed. Also described in IETF RFC 2819 MIB

received that were less than 64 octets in length (excluding framing bits but including FCS octets) and had either a bad Frame Check Sequence (FCS) with an integral number of octets (FCS Error) or a bad FCS with a non-integral number of octets (Alignment Error). Also described in IETF RFC 2819

etherStatsOversizePkts

MIB etherStatsFragments.

IETF RFC 2819 MIB etherStatsJabbers.

number of collisions on this Ethernet segment. Also described

received that were longer than 1518 octets, and had either a bad Frame Check Sequence (FCS) with an integral number of octets (FCS Error) or a bad FCS with a nonintegral number of octets

(Alignment Error). Also described in

etherStatsUndersizePkts.

uint32 RxStatsBroadcastPkts The total number of good packets

uint32 RxStatsMulticastPkts The total number of good packets

uint32 RxStatsCrcAlignErrors The total number of packets

uint32 RxStatsUndersizePkts The total number of packets

uint32 RxStatsOversizePkts The total number of packets

uint32 RxStatsFragments The total number of packets

uint32 RxStatsJabbers The total number of packets

uint32 RxStatsCollisions The best estimate of the total

31 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

(including bad packets) received that were 64 octets in length. Also described in IETF RFC 2819 MIB

(including bad packets) received that were between 65 and 127 octets in length. Also described in

etherStatsPkts65to127Octets

(including bad packets) received that were between 128 and 255 octets in length. Also described in

etherStatsPkts128to255Octets

etherStatsPkts256to511Octets

(including bad packets) received that were between 512 and 1023 octets in length. Also described in

etherStatsPkts512to1023Octets

(including bad packets) received that were between 1024 and 1518 octets in length. Also described in

etherStatsPkts1024to1518Octets

packets delivered to a higher-layer protocol. Also described in IETF RFC1213 MIB ifInUcastPkts

out of the interface, including framing characters. Also described in IETF

RFC1213 MIB ifOutOctets.

(including bad packets) received that were between 256 and 511 octets in length. Also described in

in IETF RFC 2819 MIB etherStatsCollisions

etherStatsPkts64Octets

IETF RFC 2819 MIB

IETF RFC 2819 MIB

IETF RFC 2819 MIB

IETF RFC 2819 MIB

IETF RFC 2819 MIB

uint32 RxStatsPkts64Octets The total number of packets

uint32 RxStatsPkts65to127Octets The total number of packets

uint32 RxStatsPkts128to255Octets The total number of packets

uint32 RxStatsPkts256to511Octets The total number of packets

uint32 RxStatsPkts512to1023Octets The total number of packets

uint32 RxStatsPkts1024to1518Octets The total number of packets

uint32 RxUnicastFrames The number of subnetwork-unicast

32 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

uint32 TxNUcastPkts The total number of packets that higher-

*Element:* uint32 TxNumberOfOctets The total number of octets transmitted

*Description:* Statistic counter for diagnostics.

*Available via:* Eth\_GeneralTypes.h

*Name:* Eth\_TxStatsType

<span id="page-31-0"></span>⌋ (SRS\_Eth\_00127)

**[SWS\_Eth\_91003]** ⌈

**8.2.16 Eth\_TxStatsType**

*Type:* Structure

level protocols requested be transmitted to a non-unicast (i.e., a subnetworkbroadcast or subnetwork-multicast) address, including those that were discarded or not sent. Also described in IETF RFC1213 MIB ifOutNUcastPkts

level protocols requested be transmitted to a subnetwork-unicast address, including those that were discarded or not sent. Also described in IETF RFC1213 MIB ifOutUcastPkts.

which were chosen to be discarded even though no errors had been detected to prevent their being transmitted. One possible reason for discarding such a packet could be to free up buffer space. Also described in IETF RFC1213 MIB ifOutDiscards

described in IETF RFC1213 MIB

transmission attempt on a particular interface is delayed because the medium is busy. The count represented by an instance of this object does not include frames involved in collisions. Also described

dot3StatsDeferredTransmissions

frames on a particular interface for which transmission is inhibited by exactly one collision. A frame that is counted by an instance of this object is also counted by the corresponding instance of either the TxUniCastPkts and TxNUcastPkts and is not counted by the corresponding instance of the TxMultipleCollision object. Also described in IETF RFC1643 MIB dot3StatsSingleCollisionFrames

frames on a particular interface for which transmission is inhibited by

in IETF RFC1643 MIB

uint32 TxUniCastPkts The total number of packets that higher-

*Description:* Statistic counter for diagnostics.

*Available via:* Eth\_GeneralTypes.h

**8.2.17 Eth\_TxErrorCounterValuesType**

*Name:* Eth\_TxErrorCounterValuesType

<span id="page-32-0"></span>⌋ (SRS\_Eth\_00127)

**[SWS\_Eth\_91004]** ⌈

*Type:* Structure

33 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Element:* uint32 TxDroppedNoErrorPktsThe number of outbound packets

uint32 TxDroppedErrorPkts transmitted because of errors. Also

uint32 TxDeferredTrans A count of frames for which the first

uint32 TxSingleCollision A count of successfully transmitted

uint32 TxMultipleCollision A count of successfully transmitted

ifOutErrors

more than one collision. A frame that is counted by an instance of this object is also counted by the corresponding instance of either the TxUniCastPkts and TxNUcastPkts and is not counted by the corresponding instance of the TxSingleCollision object. Also described in IETF RFC1643 MIB dot3StatsMultipleCollisionFrames.

detected on a particular interface later

transmission of a packet. Five hundred and twelve bit-times corresponds to 51.2 microseconds on a 10 Mbit/s system. A (late) collision included in a count represented by an instance of this object is also considered as a (generic) collision for purposes of other collision-related statistics. Also described in IETF RFC1643 MIB

transmission on a particular interface fails due to excessive collisions. Also described in IETF RFC1643 MIB dot3StatsExcessiveCollisions

than 512 bit-times into the

dot3StatsLateCollisions

uint32 TxLateCollision The number of times that a collision is

uint32 TxExcessiveCollison A count of frames for which

*Description:* Statistic counters for diagnostics.

<span id="page-33-1"></span>This is a list of functions provided for upper layer modules.

*Available via:* Eth\_GeneralTypes.h

**8.3 Function definitions**

*Syntax:* void Eth\_Init(

)

None

*Description:* Initializes the Ethernet Driver

<span id="page-33-0"></span>⌋ (SRS\_Eth\_00127)

**8.3.1 Eth\_Init**

*Parameters (inout):*

**[SWS\_Eth\_00027]** ⌈ *Service name:* Eth\_Init

*Service ID[hex]:* 0x01

*Parameters (out):* None *Return value:* None

*Available via:* Eth.h ⌋ () [SWS\_Eth\_00028]⌈

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

34 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

const Eth\_ConfigType\* CfgPtr

*Parameters (in):* CfgPtr Points to the implementation specific structure

35 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

Reset all transmit and receive buffers (i.e. ignore all pending

Put the controller in the specified mode given in the parameter 'CtrlMode'

o Upon mode ETH\_MODE\_DOWN the driver shall: Disable the Ethernet controller

transmission and reception requests)

CtrlIdx Index of the controller within the context of the Ethernet Driver

ETH\_MODE\_ACTIVE: enable the controller

E\_NOT\_OK: controller mode could not be changed

CtrlMode ETH\_MODE\_DOWN: disable the controller

The function shall store the access to the configuration structure for subsequent API

The function shall for all configured Ethernet controllers in the current EthConfigSet:

The function shall change the state of the component from ETH\_STATE\_UNINIT to

The function shall check the access to the Ethernet controller. If the check fails, the

Configure all transmit / receive resources (e.g. buffer initialization)

delete all pending transmit and receive requests⌋()

function shall raise the production error ETH\_E\_ACCESS.⌋()

*Syntax:* Std\_ReturnType Eth\_SetControllerMode( uint8 CtrlIdx,

Eth\_ModeType CtrlMode

<span id="page-34-0"></span>Caveat: The API has to be called during initialization. ⌋()

Configure all controller configuration parameters (e.g. interrupts, frame length,

calls. ⌋()

[SWS\_Eth\_00034] ⌈

[SWS\_Eth\_00029]⌈

ETH\_STATE\_INIT. ⌋()

[SWS\_Eth\_00039] ⌈

[SWS\_Eth\_00031]⌈

**[SWS\_Eth\_00041]** ⌈

*Service ID[hex]:* 0x03

*Parameters (out):* None

*Available via:* Eth.h ⌋ () [SWS\_Eth\_00042] ⌈

The function shall:

*Parameters (in):*

*Parameters (inout):*

**8.3.2 Eth\_SetControllerMode**

*Service name:* Eth\_SetControllerMode

)

None

*Return value:* Std\_ReturnType E\_OK: success

*Description:* Enables / disables the indexed controller

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

Disable all controller

frame filter, ...)

Clear pending Ethernet interrupts

36 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

development error ETH\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.

If development error detection is enabled: the function shall check that the service

Eth\_Init was previously called. If the check fails, the function shall raise the

o Upon mode ETH\_MODE\_ACTIVE:

[SWS\_Eth\_00043] ⌈

[SWS\_Eth\_00044] ⌈

[SWS\_Eth\_00168] ⌈

[SWS\_Eth\_00045] ⌈

**[SWS\_Eth\_00046]** ⌈

*Service ID[hex]:* 0x04

*Available via:* Eth.h ⌋ () [SWS\_Eth\_00047] ⌈

[SWS\_Eth\_00048] ⌈

⌋()

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.3 Eth\_GetControllerMode**

*Service name:* Eth\_GetControllerMode

)

None

*Return value:* Std\_ReturnType E\_OK: success

*Description:* Obtains the state of the indexed controller

The function shall read the current controller mode. ⌋()

⌋()

Enable all transmit and receive buffers

If development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

The function shall check the access to the Ethernet controller. If the check fails, the function shall raise the production error ETH\_E\_ACCESS and return E\_NOT\_OK.⌋()

ETH\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

<span id="page-35-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

Eth\_ModeType\* CtrlModePtr

*Parameters (out):* CtrlModePtr ETH\_MODE\_DOWN: the controller is disabled

*Parameters (in):* CtrlIdx Index of the controller within the context of the Ethernet Driver

ETH\_MODE\_ACTIVE: the controller is enabled

E\_NOT\_OK: controller mode could not be obtained

*Syntax:* Std\_ReturnType Eth\_GetControllerMode( uint8 CtrlIdx,

development error ETH\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.

Enable the Ethernet controller⌋()

37 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter CtrlModePtr for being valid. If the check fails, the function shall raise the development error ETH\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.

*Parameters (in):* CtrlIdx Index of the controller within the context of the Ethernet Driver

*Parameters (out):* PhysAddrPtr Physical source address (MAC address) in network byte order.

*Description:* Obtains the physical source address used by the indexed controller

The function shall read the source address used by the indexed controller. ⌋()

Eth\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

PhysAddrPtr for being valid. If the check fails, the function shall raise the

ETH\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

<span id="page-36-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

[SWS\_Eth\_00049] ⌈

[SWS\_Eth\_00050] ⌈

[SWS\_Eth\_00051] ⌈

**[SWS\_Eth\_00052]** ⌈

*Service ID[hex]:* 0x08

*Available via:* Eth.h

[SWS\_Eth\_00053] ⌈

[SWS\_Eth\_00054] ⌈

[SWS\_Eth\_00055] ⌈

[SWS\_Eth\_00056] ⌈

ETH\_E\_INV\_CTRL\_IDX. ⌋()

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.4 Eth\_GetPhysAddr**

*Service name:* Eth\_GetPhysAddr

)

None

*Return value:* void None

development error ETH\_E\_UNINIT. ⌋()

development error ETH\_E\_PARAM\_POINTER. ⌋()

*Syntax:* void Eth\_GetPhysAddr(

uint8 CtrlIdx, uint8\* PhysAddrPtr

⌋()

38 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

[SWS\_Eth\_00057] ⌈

**[SWS\_Eth\_00151]** ⌈

*Service ID[hex]:* 0x13

*Parameters (out):* None *Return value:* None

*Available via:* Eth.h ⌋ () [SWS\_Eth\_00139] ⌈

[SWS\_Eth\_00140] ⌈

[SWS\_Eth\_00141] ⌈

[SWS\_Eth\_00142] ⌈

[SWS\_Eth\_00143] ⌈

**[SWS\_Eth\_00152]** ⌈

ETH\_E\_INV\_CTRL\_IDX. ⌋()

**8.3.6 Eth\_UpdatePhysAddrFilter**

*Service name:* Eth\_UpdatePhysAddrFilter

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous

**8.3.5 Eth\_SetPhysAddr**

*Service name:* Eth\_SetPhysAddr

)

None

development error ETH\_E\_UNINIT. ⌋()

development error ETH\_E\_PARAM\_POINTER. ⌋()

*Syntax:* void Eth\_SetPhysAddr(

uint8 CtrlIdx,

<span id="page-37-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

const uint8\* PhysAddrPtr

*Description:* Sets the physical source address used by the indexed controller

The function shall update the source address used by the indexed controller. ⌋()

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

PhysAddrPtr for being valid. If the check fails, the function shall raise the

<span id="page-37-1"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

*Syntax:* Std\_ReturnType Eth\_UpdatePhysAddrFilter( uint8 CtrlIdx,

Eth\_Init was previously called. If the check fails, the function shall raise the

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

PhysAddrPtrPointer to memory containing the physical source address (MAC

address) in network byte order.

*Reentrancy:* Non Reentrant for the same CtrlIdx, reentrant for different

Driver.

39 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

const uint8\* PhysAddrPtr, Eth\_FilterActionType Action

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

destination address of the layer 2 Ethernet packet. Action Add or remove the address from the Ethernet controllers filter.

(MAC address) in network byte order. This is the multicast

PhysAddrPtr Pointer to memory containing the physical destination address

E\_NOT\_OK: filter could not be changed

Ethernet Controller is not capable to do the filtering, the software has to do this.

*Description:* Update the physical source address to/from the indexed controller filter. If the

The function shall update the physical address receive filter of the indexed controller.

The Ethernet driver module will receive a frame when the destination Address match the PhyAddrPtr passed here. (e.g matching can be done via hash table or simple

Note: Underlying HW mechanism can be used if available. Otherwise the Ethernet

If the matching is positive, the upper layer shall be notified by calling RxIndication()

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled the function shall check the parameter

PhysAddrPtr for being valid. If the check fails, the function shall raise the

Eth\_Init was previously called. If the check fails, the function shall raise the

*Reentrancy:* Non Reentrant for the same CtrlIdx, reentrant for different

*Return value:* Std\_ReturnType E\_OK: filter was successfully changed

If the matching is negative, the frame shall be discarded. ⌋()

Driver

)

None

*Service ID[hex]:* 0x12

*Parameters (out):* None

*Available via:* Eth.h ⌋ () [SWS\_Eth\_00150] ⌈

[SWS\_Eth\_00245]⌈

pattern matching) ⌋ ()

[SWS\_Eth\_00246]⌈

[SWS\_Eth\_00164] ⌈

[SWS\_Eth\_00165] ⌈

[SWS\_Eth\_00166] ⌈

ETH\_E\_INV\_CTRL\_IDX. ⌋()

callback.

driver needs to do this by software.

development error ETH\_E\_UNINIT. ⌋()

development error ETH\_E\_PARAM\_POINTER. ⌋()

*Parameters (in):*

*Parameters (inout):*

⌋()

*Sync/Async:* Synchronous

40 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

[SWS\_Eth\_00167] ⌈

[SWS\_Eth\_00144] ⌈

[SWS\_Eth\_00146] ⌈

[SWS\_Eth\_00147] ⌈

**8.3.7 Eth\_WriteMii**

**[SWS\_Eth\_00058]** ⌈

*Service ID[hex]:* 0x05

*Parameters (out):* None

*Available via:* Eth.h ⌋ () [SWS\_Eth\_00059] ⌈

indexed controller. ⌋()

[SWS\_Eth\_00241]⌈

[SWS\_Eth\_00060] ⌈

*Parameters (in):*

*Parameters (inout):*

completely open the filter. ⌋()

<span id="page-39-0"></span>mode if it was turned on. ⌋()

*Service name:* Eth\_WriteMii

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

)

None

development error ETH\_E\_UNINIT. ⌋()

*Return value:* Std\_ReturnType E\_OK: Service accepted

*Syntax:* Std\_ReturnType Eth\_WriteMii(

uint8 CtrlIdx, uint8 TrcvIdx, uint8 RegIdx, uint16 RegVal

shall be enabled during initialization. ⌋()

Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

If the physical source address (MAC address) is set to FF:FF:FF: FF:FF:FF, this shall

If this API is used and the hardware does not support filtering, promiscuous mode

If the physical source address (MAC address) is set to 00:00:00: 00:00:00, this shall reduce the filter to the controllers unique unicast MAC address and end promiscuous

CtrlIdx Index of the controller within the context of the Ethernet Driver

RegIdx Index of the transceiver register on the MII (see [21] for details) RegVal Value to be written into the indexed register (see [21] for details)

TrcvIdx Index of the transceiver on the MII (see [21] for details)

E\_NOT\_OK: Service denied *Description:* Configures a transceiver register or triggers a function offered by the receiver

The function shall write the specified transceiver register through the MII of the

The function shall call EthTrcv\_WriteMiiIndication when the MII access finished.⌋ ()

If development error detection is enabled: the function shall check that the service

Eth\_Init was previously called. If the check fails, the function shall raise the

41 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

The function shall be pre compile time configurable On/Off by the configuration

CtrlIdx Index of the controller within the context of the Ethernet Driver

RegIdx Index of the transceiver register on the MII (see [21] for details)

TrcvIdx Index of the transceiver on the MII (see [21] for details)

*Parameters (out):* RegValPtr Filled with the register content of the indexed register (see [21] for

E\_NOT\_OK: Service denied

The function shall read the specified transceiver register through the MII of the

The function shall call EthTrcv\_ReadMiiIndication when the MII access finished.⌋ ()

If development error detection is enabled: the function shall check that the service

Eth\_Init was previously called. If the check fails, the function shall raise the

details)

<span id="page-40-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

[SWS\_Eth\_00061] ⌈

[SWS\_Eth\_00062] ⌈

[SWS\_Eth\_00063] ⌈

**8.3.8 Eth\_ReadMii**

**[SWS\_Eth\_00064]** ⌈

*Service ID[hex]:* 0x06

*Available via:* Eth.h ⌋ () [SWS\_Eth\_00065] ⌈

indexed controller. ⌋()

[SWS\_Eth\_00242]⌈

[SWS\_Eth\_00066] ⌈

[SWS\_Eth\_00067] ⌈

*Parameters (in):*

*Parameters (inout):*

*Service name:* Eth\_ReadMii

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

)

None

*Description:* Reads a transceiver register

development error ETH\_E\_UNINIT. ⌋()

*Return value:* Std\_ReturnType E\_OK: Service accepted

*Syntax:* Std\_ReturnType Eth\_ReadMii(

uint8 CtrlIdx, uint8 TrcvIdx, uint8 RegIdx, uint16\* RegValPtr

ETH\_E\_INV\_CTRL\_IDX. ⌋()

parameter: EthCtrlEnableMii. ⌋()

42 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter RegValPtr for being valid. If the check fails, the function shall raise the development

The function shall be pre compile time configurable On/Off by the configuration

<span id="page-41-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

Eth\_CounterType\* CounterPtr

*Parameters (in):* CtrlIdx Index of the controller within the context of the Ethernet Driver

*Parameters (out):* CounterPtr counter values according to IETF RFC 1757, RFC 1643 and RFC 2233.

*Description:* Reads a list with drop counter values of the corresponding controller. The meaning

of these values is described at Eth\_CounterType.

If development error detection is enabled: the function shall check that the service

development error ETH\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.

If dev development elopment error detection is enabled: the function shall check the

parameter CtrlIdx for being valid. If the check fails, the function shall raise the

Eth\_Init was previously called. If the check fails, the function shall raise the

The function shall read a list of values from the indexed controller. ⌋()

E\_NOT\_OK: counter values read failure

*Syntax:* Std\_ReturnType Eth\_GetCounterValues( uint8 CtrlIdx,

ETH\_E\_INV\_CTRL\_IDX. ⌋()

error ETH\_E\_PARAM\_POINTER. ⌋()

parameter: EthCtrlEnableMii. ⌋()

**8.3.9 Eth\_GetCounterValues**

*Service name:* Eth\_GetCounterValues

)

None

⌋ (SRS\_Eth\_00127) [SWS\_Eth\_00227] ⌈

*Return value:* Std\_ReturnType E\_OK: success

[SWS\_Eth\_00068] ⌈

[SWS\_Eth\_00069] ⌈

[SWS\_Eth\_00070] ⌈

**[SWS\_Eth\_00226]** ⌈

*Service ID[hex]:* 0x14

*Available via:* Eth.h

[SWS\_Eth\_00228] ⌈

[SWS\_Eth\_00229] ⌈

⌋()

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

43 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

development error ETH\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter CounterPtr for being valid. If the check fails, the function shall raise the development error ETH\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.

The function Eth\_GetCounterValues shall be pre compile time configurable On/Off by

<span id="page-42-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

Eth\_RxStatsType\* RxStats

*Parameters (in):* CtrlIdx Index of the controller within the context of the Ethernet Driver

*Parameters (out):* RxStats List of values according to IETF RFC 2819 (Remote Network

*Description:* Returns the following list according to IETF RFC2819, where the maximal possible

value shall denote an invalid value, e.g. if this counter is not available:

Monitoring Management Information Base)

E\_NOT\_OK: drop counter could not be obtained

the configuration parameter: EthGetCounterValuesApi. ⌋()

*Syntax:* Std\_ReturnType Eth\_GetRxStats(

uint8 CtrlIdx,

E\_NOT\_OK. ⌋()

⌋()

[SWS\_Eth\_00230] ⌈

[SWS\_Eth\_00231] ⌈

[SWS\_Eth\_00232] ⌈

**8.3.10 Eth\_GetRxStats**

*Service name:* Eth\_GetRxStats

)

None

*Return value:* Std\_ReturnType E\_OK: success

1. etherStatsDropEvents 2. etherStatsOctets 3. etherStatsPkts

4. etherStatsBroadcastPkts 5. etherStatsMulticastPkts 6. etherStatsCrcAlignErrors 7. etherStatsUndersizePkts 8. etherStatsOversizePkts 9. etherStatsFragments 10. etherStatsJabbers 11. etherStatsCollisions 12. etherStatsPkts64Octets 13. etherStatsPkts65to127Octets 14. etherStatsPkts128to255Octets 15. etherStatsPkts256to511Octets 16. etherStatsPkts512to1023Octets 17. etherStatsPkts1024to1518Octets

**[SWS\_Eth\_00233]** ⌈

*Service ID[hex]:* 0x15

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

44 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Parameters (in):* CtrlIdx Index of the controller within the context of the Ethernet Driver

*Parameters (out):* TxStats List of values to read statistic values for transmission.

*Description:* Returns the list of Transmission Statistics out of IETF RFC1213 defined with

E\_NOTOK: Tx-statistics could not be obtained

Eth\_TxStatsType, where the maximal possible value shall denote an invalid value,

*Available via:* Eth.h

[SWS\_Eth\_00235] ⌈

[SWS\_Eth\_00236] ⌈

[SWS\_Eth\_00237] ⌈

[SWS\_Eth\_00238] ⌈

**8.3.11 Eth\_GetTxStats**

*Service name:* Eth\_GetTxStats

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

)

None

**[SWS\_Eth\_91005]** ⌈

*Service ID[hex]:* 0x1c

*Available via:* Eth.h ⌋ (SRS\_Eth\_00127)

*Parameters (inout):*

<span id="page-43-0"></span>configuration parameter: EthGetRxStatsApi. ⌋()

*Syntax:* Std\_ReturnType Eth\_GetTxStats(

*Return value:* Std\_ReturnType E\_OK: success,

e.g. this counter is not available.

uint8 CtrlIdx,

Eth\_TxStatsType\* TxStats

⌋()

⌋()

⌋()

⌋ (SRS\_Eth\_00127) [SWS\_Eth\_00234] ⌈

The function shall read a list of values from the indexed controller according to [\[22\].](#page-11-4)

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter RxStats for being valid. If the check fails, the function shall raise the development error ETH\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.

The function Eth\_GetRxStats shall be pre compile time configurable On/Off by the

ETH\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

development error ETH\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.

Eth\_Init was previously called. If the check fails, the function shall raise the

45 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

If development error detection is enabled: the function shall check that the service

Eth\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter TxStats for being valid. If the check fails, the function shall raise the development error ETH\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.⌋

The function Eth\_GetTxStats shall be pre compile time configurable On/Off by the

*Parameters (in):* CtrlIdx Index of the controller within the context of the

*Parameters (out):* TxErrorCounterValues List of values to read statistic error counter values

*Description:* Returns the list of Transmission Error Counters out of IETF RFC1213 and

Eth\_TxErrorCounterValuesType\* TxErrorCounterValues

Ethernet Driver

for transmission.

RFC1643 defined with Eth\_TxErrorCounterValuesType, where the maximal possible value shall denote an invalid value, e.g. this counter is not available.

E\_NOTOK: Tx-statistics could not be obtained

configuration parameter: EthGetTxStatsApi.⌋ (SRS\_Eth\_00053)

*Syntax:* Std\_ReturnType Eth\_GetTxErrorCounterValues(

uint8 CtrlIdx,

*Return value:* Std\_ReturnType E\_OK: success,

development error ETH\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.

Eth\_Init was previously called. If the check fails, the function shall raise the

ETH\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋

[SWS\_Eth\_00248]⌈

[SWS\_Eth\_00249]⌈

[SWS\_Eth\_00250]⌈

[SWS\_Eth\_00251]⌈

**[SWS\_Eth\_91006]** ⌈

*Service ID[hex]:* 0x1d

*Available via:* Eth.h ⌋ (SRS\_Eth\_00127)

[SWS\_Eth\_00252]⌈

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋ (SRS\_BSW\_00101, SRS\_BSW\_00416)

(SRS\_BSW\_00323, SRS\_BSW\_00369)

(SRS\_BSW\_00323, SRS\_BSW\_00369)

<span id="page-44-0"></span>**8.3.12 Eth\_GetTxErrorCounterValues**

)

None

*Service name:* Eth\_GetTxErrorCounterValues

46 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

If development error detection is enabled: the function shall check that the service

Eth\_Init was previously called. If the check fails, the function shall raise the

development error ETH\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter TxStats for being valid. If the check fails, the function shall raise the development error ETH\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.⌋

The function Eth\_GetTxErrorCounterValues shall be pre compile time configurable

Eth\_TimeStampQualType\* timeQualPtr, Eth\_TimeStampType\* timeStampPtr

*Parameters (out):* timeQualPtr quality of HW time stamp, e.g. based on current drift

*Description:* Returns a time value out of the HW registers according to the capability of the HW.

E\_NOT\_OK: failed

Is the HW resolution is lower than the Eth\_TimeStampType resolution resp. range,

Important Note: Eth\_GetCurrentTime may be called within an exclusive area.

On/Off by the configuration parameter: EthGetTxErrorCounterValuesApi.⌋

*Parameters (in):* CtrlIdx Index of the addresses ETH controller.

timeStampPtr current time stamp

than an the remaining bits will be filled with 0.

ETH\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋

⌋ (SRS\_BSW\_00101, SRS\_BSW\_00416)

(SRS\_BSW\_00323, SRS\_BSW\_00369)

(SRS\_BSW\_00323, SRS\_BSW\_00369)

[SWS\_Eth\_00253]⌈

[SWS\_Eth\_00254]⌈

[SWS\_Eth\_00255]⌈

(SRS\_Eth\_00053)

**[SWS\_Eth\_00181]** ⌈

*Service ID[hex]:* 0x16

*Available via:* Eth.h

[SWS\_Eth\_00182] ⌈

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

<span id="page-45-0"></span>**8.3.13 Eth\_GetCurrentTime**

*Service name:* Eth\_GetCurrentTime

)

None

development error ETH\_E\_UNINIT. ⌋()

*Syntax:* Std\_ReturnType Eth\_GetCurrentTime( uint8 CtrlIdx,

*Return value:* Std\_ReturnType E\_OK: successful

47 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

If development error detection is enabled: the function shall check that the service

Eth\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter timeQualPtr and timeStampPtr for being valid. If the check fails, the function shall

The function shall be pre compile time configurable On/Off by the configuration

<span id="page-46-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

raise the development error ETH\_E\_PARAM\_POINTER. ⌋()

[SWS\_Eth\_00183] ⌈

[SWS\_Eth\_00184] ⌈

[SWS\_Eth\_00210] ⌈

[SWS\_Eth\_00185] ⌈

**[SWS\_Eth\_00186]** ⌈

*Service ID[hex]:* 0x17

*Parameters (out):* None *Return value:* None

*Available via:* Eth.h

[SWS\_Eth\_00187] ⌈

[SWS\_Eth\_00188] ⌈

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

ETH\_E\_INV\_CTRL\_IDX. ⌋()

parameter: EthGlobalTimeSupport. ⌋()

**8.3.14 Eth\_EnableEgressTimeStamp**

)

None

development error ETH\_E\_UNINIT. ⌋()

*Service name:* Eth\_EnableEgressTimeStamp

*Syntax:* void Eth\_EnableEgressTimeStamp(

uint8 CtrlIdx,

stamping

Eth\_BufIdxType BufIdx

CtrlIdx Index of the addresses ETH controller.

*Description:* Activates egress time stamping on a dedicated message object.

BufIdx Index of the message buffer, where Application expects egress time

Some HW does store once the egress time stamp marker and some HW needs it always before transmission. There will be no "disable" functionality, due to the fact,

that the message type is always "time stamped" by network design.

48 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

The function shall be pre compile time configurable On/Off by the configuration

<span id="page-47-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

*Syntax:* Std\_ReturnType Eth\_GetEgressTimeStamp( uint8 CtrlIdx,

Eth\_BufIdxType BufIdx,

Eth\_TimeStampQualType\* timeQualPtr, Eth\_TimeStampType\* timeStampPtr

CtrlIdx Index of the addresses ETH controller.

time stamping

*Parameters (out):* timeQualPtr quality of HW time stamp, e.g. based on current drift

*Description:* Reads back the egress time stamp on a dedicated message object. It must be called within the TxConfirmation() function.

Eth\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter timeQualPtr and timeStampPtr for being valid. If the check fails, the function shall

raise the development error ETH\_E\_PARAM\_POINTER. ⌋()

timeStampPtr current time stamp

BufIdx Index of the message buffer, where Application expects egress

E\_NOT\_OK: failed to read time stamp.

ETH\_E\_INV\_CTRL\_IDX. ⌋()

parameter: EthGlobalTimeSupport. ⌋()

**8.3.15 Eth\_GetEgressTimeStamp**

*Service name:* Eth\_GetEgressTimeStamp

)

None

development error ETH\_E\_UNINIT. ⌋()

*Return value:* Std\_ReturnType E\_OK: success

[SWS\_Eth\_00211] ⌈

[SWS\_Eth\_00189] ⌈

**[SWS\_Eth\_00190]** ⌈

*Service ID[hex]:* 0x18

*Available via:* Eth.h

[SWS\_Eth\_00191] ⌈

[SWS\_Eth\_00192] ⌈

[SWS\_Eth\_00193] ⌈

ETH\_E\_INV\_CTRL\_IDX. ⌋()

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

49 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

The function shall be pre compile time configurable On/Off by the configuration

<span id="page-48-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

const Eth\_DataType\* DataPtr,

Eth\_TimeStampQualType\* timeQualPtr, Eth\_TimeStampType\* timeStampPtr

CtrlIdx Index of the addresses ETH controller.

time stamping

*Parameters (out):* timeQualPtr quality of HW time stamp, e.g. based on current drift

*Description:* Reads back the ingress time stamp on a dedicated message object. It must be called within the RxIndication() function.

Eth\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter DataPtr, timeQualPtr and timeStampPtr for being valid. If the check fails, the function

The function shall be pre compile time configurable On/Off by the configuration

shall raise the development error ETH\_E\_PARAM\_POINTER. ⌋()

timeStampPtr current time stamp

DataPtr Pointer to the message buffer, where Application expects ingress

E\_NOT\_OK: failed to read time stamp.

*Syntax:* Std\_ReturnType Eth\_GetIngressTimeStamp( uint8 CtrlIdx,

[SWS\_Eth\_00212] ⌈

[SWS\_Eth\_00194] ⌈

**[SWS\_Eth\_00195]** ⌈

*Service ID[hex]:* 0x19

*Available via:* Eth.h

[SWS\_Eth\_00196] ⌈

[SWS\_Eth\_00197] ⌈

[SWS\_Eth\_00198] ⌈

[SWS\_Eth\_00213] ⌈

ETH\_E\_INV\_CTRL\_IDX. ⌋()

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

parameter: EthGlobalTimeSupport. ⌋()

**8.3.16 Eth\_GetIngressTimeStamp**

*Service name:* Eth\_GetIngressTimeStamp

)

None

development error ETH\_E\_UNINIT. ⌋()

parameter: EthGlobalTimeSupport. ⌋()

*Return value:* Std\_ReturnType E\_OK: success

50 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

[SWS\_Eth\_00199] ⌈

**[SWS\_Eth\_00077]** ⌈

*Service ID[hex]:* 0x09

*Parameters (in):*

*Parameters (out):*

*Available via:* Eth.h ⌋ () [SWS\_Eth\_00078] ⌈

[SWS\_Eth\_00137] ⌈

[SWS\_Eth\_00079] ⌈

BUFREQ\_E\_OVFL. ⌋()

[SWS\_Eth\_00080] ⌈

[SWS\_Eth\_00081] ⌈

Eth\_SetControllerMode. ⌋()

index returned in the BufIdxPtr parameter. ⌋()

*Return value:*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**8.3.17 Eth\_ProvideTxBuffer**

*Service name:* Eth\_ProvideTxBuffer

)

<span id="page-49-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

Eth\_BufIdxType\* BufIdxPtr,

Driver

BufPtr Pointer to the granted buffer

BufReq\_ReturnTypeBUFREQ\_OK: success

All locked transmit buffers shall be released if the controller is disabled via

length, the buffer shall not be locked but return the available length and

CtrlIdx Index of the controller within the context of the Ethernet

LenBytePtr In: desired length in bytes, out: granted length in bytes

BufIdxPtr Index to the granted buffer resource. To be used for

BUFREQ\_E\_BUSY: all buffers in use

BUFREQ\_E\_NOT\_OK: development error detected

BUFREQ\_E\_OVFL: requested buffer too large

Priority Frame priority for transmit buffer FIFO selection

subsequent requests

*Description:* Provides access to a transmit buffer of the FIFO related to the specified priority

The function shall provide a transmit buffer resource. The Ethernet Driver shall lock the buffer until it receives a subsequent call of Eth\_Transmit service with the buffer

If a buffer requested with Eth\_ProvideTxBuffer that is larger than the available buffer

If all available buffers are in use the component shall return BUFREQ\_E\_BUSY. ⌋()

If development error detection is enabled: the function shall check that the service

Eth\_Init was previously called. If the check fails, the function shall raise the development error ETH\_E\_UNINIT and return BUFREQ\_E\_NOT\_OK. ⌋()

*Syntax:* BufReq\_ReturnType Eth\_ProvideTxBuffer( uint8 CtrlIdx, uint8 Priority,

> uint8\*\* BufPtr, uint16\* LenBytePtr

51 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

E\_NOT\_OK: transmission failed

CtrlIdx Index of the controller within the context of the Ethernet Driver

PhysAddrPtr Physical target address (MAC address) in network byte order

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter BufIdxPtr for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter BufPtr for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter LenBytePtr for being valid. If the check fails, the function shall raise the development

error ETH\_E\_PARAM\_POINTER and return BUFREQ\_E\_NOT\_OK. ⌋()

error ETH\_E\_PARAM\_POINTER and return BUFREQ\_E\_NOT\_OK. ⌋()

<span id="page-50-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

ETH\_E\_PARAM\_POINTER and return BUFREQ\_E\_NOT\_OK. ⌋()

ETH\_E\_INV\_CTRL\_IDX and return BUFREQ\_E\_NOT\_OK. ⌋()

[SWS\_Eth\_00082] ⌈

[SWS\_Eth\_00083] ⌈

[SWS\_Eth\_00084] ⌈

[SWS\_Eth\_00085] ⌈

[SWS\_Eth\_00086] ⌈

**8.3.18 Eth\_Transmit**

**[SWS\_Eth\_00087]** ⌈

*Service ID[hex]:* 0xA

*Parameters (out):* None

*Available via:* Eth.h

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous

*Service name:* Eth\_Transmit

)

None

*Return value:* Std\_ReturnType E\_OK: success

*Syntax:* Std\_ReturnType Eth\_Transmit(

uint8 CtrlIdx,

uint16 LenByte,

*Reentrancy:* Reentrant for different buffer indexes and Ctrl indexes

FrameType Ethernet frame type

LenByte Data length in byte

*Description:* Triggers transmission of a previously filled transmit buffer

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

BufIdx Index of the buffer resource

TxConfirmation Activates transmission confirmation

52 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

The function shall build the Ethernet header with the given physical target address (MAC address) and trigger the transmission of a previously filled transmit buffer. ⌋()

After transmission, the driver needs to release the allocated buffer. It is up to the implementation when the actual buffer release shall occur, e.g. within the context of

All pending transmit buffers shall be released if the controller is disabled via

Eth\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter BufIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails, the function shall raise the development error ETH\_E\_INV\_MODE otherwise (if DET is disabled) return

<span id="page-51-0"></span>Caveat: The function requires previous buffer request (Eth\_ProvideTxBuffer). ⌋()

development error ETH\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

ETH\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

ETH\_E\_INV\_PARAM otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

PhysAddrPtr for being valid. If the check fails, the function shall raise the

development error ETH\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.

the Eth\_TxConfirmation, the Eth\_MainFunction, or during the next

⌋ () [SWS\_Eth\_00088] ⌈

Eth\_ProvideTxBuffer.

[SWS\_Eth\_00138] ⌈

[SWS\_Eth\_00090] ⌈

[SWS\_Eth\_00091] ⌈

[SWS\_Eth\_00092] ⌈

[SWS\_Eth\_00093] ⌈

[SWS\_Eth\_00129] ⌈

[SWS\_Eth\_00094] ⌈

**8.3.19 Eth\_Receive**

**[SWS\_Eth\_00095]** ⌈

*Service name:* Eth\_Receive

*Syntax:* void Eth\_Receive(

uint8 CtrlIdx,

E\_NOT\_OK. ⌋()

E\_NOT\_OK. ⌋()

⌋()

Eth\_SetControllerMode. ⌋()

53 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

uint8 FifoIdx,

)

None

development error ETH\_E\_UNINIT. ⌋()

*Description:* Receive a frame from the related fifo.

raise the development error ETH\_E\_INV\_MODE. ⌋()

indicated to the Ethernet Interface (see [6]). ⌋()

*Syntax:* void Eth\_TxConfirmation(

uint8 CtrlIdx

*Service ID[hex]:* 0xB

*Return value:* None

*Available via:* Eth.h ⌋ () [SWS\_Eth\_00096] ⌈

[SWS\_Eth\_00097] ⌈

[SWS\_Eth\_00098] ⌈

[SWS\_Eth\_00132] ⌈

[SWS\_Eth\_00153] ⌈

[SWS\_Eth\_00099] ⌈

**[SWS\_Eth\_00100]** ⌈

*Service ID[hex]:* 0xC

*Sync/Async:* Synchronous

**8.3.20 Eth\_TxConfirmation**

*Service name:* Eth\_TxConfirmation

)

ETH\_E\_INV\_CTRL\_IDX. ⌋()

*Parameters (inout):*

*Sync/Async:* Synchronous

Eth\_RxStatusType\* RxStatusPtr

*Parameters (in):* CtrlIdx Index of the controller within the context of the Ethernet Driver

*Parameters (out):* RxStatusPtrIndicates whether a frame has been received and if so, whether more frames are available for the related fifo.

The function shall read the next frame from the receive buffers. The function passes

EthIf\_RxIndication and indicates if there are more frames in the receive buffers. ⌋()

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails, the function shall

When calling the callback function EthIf\_RxIndication broadcast frames shall be

<span id="page-52-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

Eth\_Init was previously called. If the check fails, the function shall raise the

*Reentrancy:* Reentrant for different FIFOs. Non Reentrant for the same FIFO.

the received frame to the Ethernet interface using the callback function

FifoIdx Specifies the related fifo

54 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Parameters (out):* VersionInfoPtr Version information of this module

Std\_VersionInfoType\* VersionInfoPtr

*Reentrancy:* Non Reentrant

*Return value:* void None

*Parameters (out):* None

*Available via:* Eth.h ⌋ () [SWS\_Eth\_00101] ⌈

None

*Description:* Triggers frame transmission confirmation

the function shall release the buffer resource. ⌋()

raise the development error ETH\_E\_INV\_MODE. ⌋()

<span id="page-53-0"></span>Caveat: The function requires previous initialization (Eth\_Init). ⌋()

development error ETH\_E\_UNINIT. ⌋()

*Parameters (inout):*

service. ⌋()

[SWS\_Eth\_00102] ⌈

[SWS\_Eth\_00103] ⌈

[SWS\_Eth\_00104] ⌈

[SWS\_Eth\_00134] ⌈

[SWS\_Eth\_00105] ⌈

**[SWS\_Eth\_00106]** ⌈

*Service ID[hex]:* 0xD

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

ETH\_E\_INV\_CTRL\_IDX. ⌋()

**8.3.21 Eth\_GetVersionInfo**

*Service name:* Eth\_GetVersionInfo

)

None

*Return value:* void None

*Syntax:* void Eth\_GetVersionInfo(

*Parameters (in):* CtrlIdx Index of the controller within the context of the Ethernet Driver

The function shall check all filled transmit buffers for successful transmission. The function issues transmit confirmation for each transmitted frame using the callback function EthIf\_TxConfirmation if requested by the previous call of Eth\_Transmit

If transmission confirmation was enabled by a previous call to Eth\_Transmit function

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails, the function shall

Eth\_Init was previously called. If the check fails, the function shall raise the

55 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Description:* Returns the version information of this module

<span id="page-54-1"></span>The Ethernet Driver does not provide any callback functions.

<span id="page-54-0"></span>development error ETH\_E\_PARAM\_POINTER. ⌋()

If development error detection is enabled: the function shall check the parameter

*Description:* The function checks for controller errors and lost frames. Used for polling state

The function shall check for lost frames. If the check fails, the function shall raise the

The function shall check for controller errors (e.g. CRC errors). If the check fails, the function shall raise the extended production error event as defined in section [7.2.2](#page-20-0)

Used for polling state changes. Calls EthIf\_CtrlModeIndication when the controller

extended production error event ETH\_E\_RX\_FRAMES\_LOST. ⌋()

[Extended Production](#page-20-3) Errors (e.g. ETH\_E\_CRC). ⌋()

This chapter lists all interfaces required from other modules.

changes. Calls EthIf\_CtrlModeIndication when the controller mode changed.

VersionInfoPtr for being valid. If the check fails, the function shall raise the

*Available via:* Eth.h

**8.4 Callback notifications**

**8.5 Scheduled functions**

*Service name:* Eth\_MainFunction

)

*Syntax:* void Eth\_MainFunction( void

<span id="page-54-2"></span>**8.5.1 Eth\_MainFunction**

**[SWS\_Eth\_00171]** ⌈

*Service ID[hex]:* 0x20

[SWS\_Eth\_00169] ⌈

[SWS\_Eth\_00172] ⌈

[SWS\_Eth\_00240] ⌈

<span id="page-54-3"></span>mode changed. ⌋()

**8.6 Expected Interfaces**

⌋ ()

*Available via:* SchM\_Eth.h

[SWS\_Eth\_00136] ⌈

⌋ ()

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value.

directly be called within the trigger functions.

Ethernet frame, which results in providing the management information retrieved during

data pointer for management information and stores it for later use in EthSwt\_EthRxFinishedIndication().

communication (frame shall be handled by switch according to the common address resolution behavior)

and stores the information for processing of

EthSwt\_EthTxFinishedIndication().

EthSwt\_EthRxProcessFrame().

management information.

Triggered by previous Eth\_SetControllerMode call. Can

56 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

<span id="page-55-0"></span>**8.6.1 Mandatory Interfaces**

*API function Header File Description*

*API function Header File Description*

**[SWS\_Eth\_00119]** ⌈

**8.6.2 Optional Interfaces**

**[SWS\_Eth\_00120]** ⌈

module.

<span id="page-55-1"></span>⌋ ()

module.

⌋ ()

This chapter defines all interfaces required to fulfill the core functionality of the

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

EthIf\_CtrlModeIndication EthIf.h Called asynchronously when mode has been read out.

EthIf\_RxIndication EthIf.h Handles a received frame received by the indexed controller EthIf\_TxConfirmation EthIf.h Confirms frame transmission by the indexed controller SchM\_Enter\_Eth SchM\_<Mip>.h Invokes the SchM\_Enter function to enter a module local exclusive area.

SchM\_Exit\_Eth SchM\_<Mip>.h Invokes the SchM\_Exit function to exit an exclusive area.

This chapter defines all interfaces required to fulfill an optional functionality of the

EthSwt\_EthRxFinishedIndication EthSwt\_Eth.h Indication for a finished receive process for a specific

EthSwt\_EthRxProcessFrame EthSwt\_Eth.h Function inspects the Ethernet frame passed by the

EthSwt\_EthTxFinishedIndication EthSwt\_Eth.h Indication for a finished transmit process for a specific

EthSwt\_EthTxPrepareFrame EthSwt\_Eth.hPrepares the Ethernet frame for common Ethernet

EthSwt\_EthTxProcessFrame EthSwt\_Eth.h Function inserts management information into the

Ethernet frame.

Ethernet frame.

EthSwt\_EthTxAdaptBufferLength EthSwt\_Eth.h Modifies the buffer length to be able to insert

Det\_ReportError Det.h Service to report development errors.

57 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

<span id="page-56-0"></span>**8.6.3 Configurable interfaces**

Terms and definitions:

case not reentrant).

The Ethernet Driver does not use configurable interfaces.

**Don't care:** reentrancy of interface not relevant for this module (in general it is in this

**Reentrant:** interface is expected to be reentrant

58 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

<span id="page-57-0"></span>**9 Sequence diagrams**

Ethernet Interface.

The usage of the Ethernet Driver is depicted in the sequence diagrams of the

59 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

<span id="page-58-0"></span>**10 Configuration specification**

comprehension.

Ethernet Driver.

.

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter 10.1 in the specification to guarantee

Chapter 10.2 specifies the structure (containers) and the parameters of the module

Chapter 10.3 specifies published information of the module Ethernet Driver.

containers. In order to support the specification Chapter 10.1 describes

60 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

<span id="page-59-0"></span>**10.1 Containers and configuration parameters**

control) has to be done by the upper layer modules.⌋ ()

[SWS\_Eth\_00257] DRAFT ⌈

[SWS\_Eth\_00258] DRAFT ⌈

are not supported by the implementation.⌋ ()

meanings of the parameters describe Chapters [7](#page-15-0) and Chapter [8.](#page-24-0)

The following chapters summarize all configuration parameters. The detailed

The Ethernet Driver module shall reject configurations with partition mappings which

If the driver manages several Ethernet controllers and if a subset of these controllers share peripheral resources or are somehow coupled (E.g. Communication control

independent controllers to the upper layers. The coordination (E.g. Communication

can only be done globally for all controllers), Ethernet driver shall emulate

> DemEventParameter : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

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

61 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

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

62 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

**Figure 10.1: Ethernet Driver configuration structure**

> DemEventParameter : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

> > *(from Dem)*

63 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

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

64 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Description* Enables / Disables Media Independent Interface (MII) for transceiver

*Link time* -- *Post-build time* --

<span id="page-63-0"></span>**Figure 10.2: Ethernet Driver Controller configuration structure**

*Container Name Multiplicity Scope / Dependency* 

*Module Description* Configuration of the Eth (Ethernet Driver) module.

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

EthConfigSet 1 This container contains the configuration parameters and sub

*Description* This container contains the configuration parameters and sub containers of

EthGeneral 1 General configuration of Ethernet Driver module

the AUTOSAR Eth module.

<span id="page-63-2"></span>EthCtrlConfig 1..\* Configuration of the individual controller

*Container Name Multiplicity Scope / Dependency* 

*Description* Configuration of the individual controller

access

*Value Configuration Class Pre-compile time* X All Variants

containers of the AUTOSAR Eth module.

*SWS Item* **ECUC\_Eth\_00038 :** 

*SWS Item* **ECUC\_Eth\_00015 :**  *Container Name* EthConfigSet

*SWS Item* **ECUC\_Eth\_00006 :**  *Container Name* EthCtrlConfig

*SWS Item* **ECUC\_Eth\_00012 :**  *Name* EthCtrlEnableMii *Parent Container* EthCtrlConfig

*Type* EcucBooleanParamDef

*Module Name Eth*

*Post-Build Variant Support* true

*Included Containers* 

<span id="page-63-1"></span>**10.1.2 EthConfigSet**

*Configuration Parameters* 

*Included Containers* 

**10.1.3 EthCtrlConfig**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

**10.1.1 Eth**

65 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Multiplicity Pre-compile time* X VARIANT-PRE-COMPILE

*SWS Item* **ECUC\_Eth\_00010 :**  *Name* EthCtrlEnableRxInterrupt

*Type* EcucBooleanParamDef

*Description* Enables / Disables receive interrupt

*Description* Enables / Disables transmit interrupt

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Specifies the instance ID of the configured controller.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

ETH\_MAC\_LAYER\_SPEED\_10G -- ETH\_MAC\_LAYER\_SPEED\_10M -- ETH\_MAC\_LAYER\_SPEED\_1G --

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

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*Multiplicity* 1

*SWS Item* **ECUC\_Eth\_00007 :** 

*SWS Item* **ECUC\_Eth\_00011 :**  *Name* EthCtrlEnableTxInterrupt

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

VARIANT-POST-BUILD

VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME,

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME,

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

ETH\_MAC\_LAYER\_TYPE\_XMII MAC layer interface (data)

ETH\_MAC\_LAYER\_TYPE\_XXGMII MAC layer interface (data)

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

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

*Range* ETH\_MAC\_LAYER\_TYPE\_XGMII MAC layer interface (data)

*Description* Defines the MAC layer type of the ethernet controller.

66 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Configuration* 

*Configuration* 

scope: ECU

*Type* EcucEnumerationParamDef

scope: ECU

*SWS Item* **ECUC\_Eth\_00039 :**  *Name* EthCtrlMacLayerType

*Type* EcucEnumerationParamDef

scope: ECU

*Parent Container* EthCtrlConfig

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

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

67 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

references.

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

*Post-Build Variant* 

*Class* 

*Description* Specifies the unique 48-bit physical address (MAC address) of the controller in network byte order.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

driver is mapped to.

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

**Tags:**

*Type* Reference to [ EcucPartition ]

*Description* Maps the Ethernet controller to zero or one ECUC partitions. The ECUC

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

EthCtrlConfigEgress 1 Configuration of one Ethernet controler egress behavior. EthCtrlConfigIngress 1 Configuration of one Ethernet controler ingress behavior.

Regular Expression: [0-9a-fA-F]{2}[[:-][0-9a-fA-F]{2}]{5}

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

partition referenced is a subset of the ECUC partitions where the Ethernet

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-specific error

68 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

The ECUC partitions referenced by EthCtrlEcucPartitionRef shall be a subset of the

EthCtrlConfig, EthTrcvConfig and EthSwtConfig (if existent in configuration) of one

<span id="page-67-0"></span>communication channel shall all reference the same ECUC partition ⌋ ().

*Description* Configuration of one Ethernet controler egress behavior.

*Description* Reference to the scheduler which is the last in the egress structure.

*Link time* -- *Post-build time* --

ECUC partitions referenced by EthEcucPartitionRef.⌋ ()

[SWS\_Eth\_00260] DRAFT ⌈

[SWS\_Eth\_00261] DRAFT ⌈

**10.1.4 EthCtrlConfigEgress**

*Configuration Parameters* 

*Multiplicity* 1

*Included Containers* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

<span id="page-67-1"></span>**10.1.5 EthCtrlConfigEgressFifo**

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*SWS Item* **ECUC\_Eth\_00047 :**  *Container Name* EthCtrlConfigEgressFifo

*SWS Item* **ECUC\_Eth\_00051 :** 

*Parent Container* EthCtrlConfigEgressFifo

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Eth\_00046 :**  *Container Name* EthCtrlConfigEgress

*SWS Item* **ECUC\_Eth\_00052 :** 

*Parent Container* EthCtrlConfigEgress

*Name* EthCtrlConfigEgressLastSchedulerRef

*Type* Reference to [ EthCtrlConfigScheduler ] *Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Description* Represents a Fifo at the egress side.

*Name* EthCtrlConfigEgressFifoBufLenByte

*Description* Length of Fifo elements in bytes.

EthCtrlConfigEgressFifo 0..\* Represents a Fifo at the egress side. EthCtrlConfigScheduler 1..\* Represents a Scheduler on the egress side. EthCtrlConfigShaper 0..\* Represents a Shaper an the egress side.

69 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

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

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Multiplicity* 0..\*

*Range* 0 .. 7 *Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Eth\_00049 :** 

*Parent Container* EthCtrlConfigEgressFifo

*Type* EcucIntegerParamDef

*Name* EthCtrlConfigEgressFifoPriorityAssignment

*Description* Message egress prority assignment.

1..\* Defines an ordered list of predecessors for this

scheduler.

70 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Type* Choice reference to [ EthCtrlConfigEgressFifo , EthCtrlConfigScheduler ,

<span id="page-69-0"></span>**10.1.6 EthCtrlConfigScheduler**

*Configuration Parameters* 

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eth\_00056 :** 

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*No Included Containers* 

EthCtrlConfigSchedulerPredecesso

*Included Containers* 

r

*SWS Item* **ECUC\_Eth\_00053 :**  *Container Name* EthCtrlConfigScheduler

<span id="page-69-1"></span>**10.1.7 EthCtrlConfigSchedulerPredecessor**

*Container Name* EthCtrlConfigSchedulerPredecessor

*Name* EthCtrlConfigSchedulerPredecessorOrder *Parent Container* EthCtrlConfigSchedulerPredecessor

*Name* EthCtrlConfigSchedulerPredecessorRef *Parent Container* EthCtrlConfigSchedulerPredecessor

*Description* Choice reference to the scheduler predecessor.

EthCtrlConfigShaper ] *Value Configuration Class Pre-compile time* X All Variants

> *Link time* -- *Post-build time* --

*Description* Defines the order of the scheduler predecessors.

18446744073709551615

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Defines an ordered list of predecessors for this scheduler.

*SWS Item* **ECUC\_Eth\_00054 :** 

*SWS Item* **ECUC\_Eth\_00055 :** 

*Type* EcucIntegerParamDef

*Description* Represents a Scheduler on the egress side.

*Container Name Multiplicity Scope / Dependency* 

71 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

<span id="page-70-0"></span>**10.1.8 EthCtrlConfigShaper**

*Configuration Parameters* 

*Multiplicity* 0..1

*Range* 0 ..

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

<span id="page-70-1"></span>**10.1.9 EthCtrlConfigIngress**

*Configuration Parameters* 

*Included Containers* 

*SWS Item* **ECUC\_Eth\_00040 :**  *Container Name* EthCtrlConfigIngress

<span id="page-70-2"></span>**10.1.10 EthCtrlConfigIngressFifo**

*SWS Item* **ECUC\_Eth\_00041 :**  *Container Name* EthCtrlConfigIngressFifo

*SWS Item* **ECUC\_Eth\_00059 :** 

*Parent Container* EthCtrlConfigShaper

*Name* EthCtrlConfigShaperPredecessorFifoRef

*Type* Reference to [ EthCtrlConfigEgressFifo ] *Value Configuration Class Pre-compile time* X All Variants

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*No Included Containers* 

*SWS Item* **ECUC\_Eth\_00057 :**  *Container Name* EthCtrlConfigShaper

*SWS Item* **ECUC\_Eth\_00058 :** 

*Parent Container* EthCtrlConfigShaper

*Type* EcucIntegerParamDef

*Name* EthCtrlConfigShaperIdleSlope

*Description* Represents a Shaper an the egress side.

*Description* Defines the increase of credit in bits per second for the AVB shaper.

18446744073709551615

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the fifo which is the predecessor for this shaper.

*Link time* -- *Post-build time* --

*Description* Configuration of one Ethernet controler ingress behavior.

EthCtrlConfigIngressFifo 0..\* Represents a Fifo at the ingress side.

*Container Name Multiplicity Scope / Dependency* 

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

72 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Description* Represents a Fifo at the ingress side.

*Name* EthCtrlConfigIngressFifoBufLenByte

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Length of Fifo elements in bytes.

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*SWS Item* **ECUC\_Eth\_00045 :** 

*Parent Container* EthCtrlConfigIngressFifo

*Type* EcucIntegerParamDef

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

*SWS Item* **ECUC\_Eth\_00042 :** 

*Parent Container* EthCtrlConfigIngressFifo

*Name* EthCtrlConfigIngressFifoPriorityAssignment

*Description* Message ingress prority assignment.

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eth\_00044 :** 

*Description* Fifo buffer count.

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eth\_00043 :**  *Name* EthCtrlConfigIngressFifoIdx *Parent Container* EthCtrlConfigIngressFifo *Description* Ingress Fifo index.

*Parent Container* EthCtrlConfigIngressFifo

*Type* EcucIntegerParamDef

*Name* EthCtrlConfigIngressFifoBufTotal

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

error occurs. The EventId is taken from the referenced

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

specific error references.

*Type* Symbolic name reference to [ DemEventParameter ]

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the DemEventParameter which shall be issued when the error "Controller access failed" has occured.

73 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Description* Reference to the DemEventParameter which shall be issued when the error "Alignment Error" has occured.

*Type* EcucIntegerParamDef

*Range* 0 .. 7 *Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

<span id="page-72-0"></span>**10.1.11 EthDemEventParameterRefs**

*SWS Item* **ECUC\_Eth\_00016 :** 

*SWS Item* **ECUC\_Eth\_00017 :**  *Name* ETH\_E\_ACCESS

*Parent Container* EthDemEventParameterRefs

*Container Name* EthDemEventParameterRefs

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*SWS Item* **ECUC\_Eth\_00026 :**  *Name* ETH\_E\_ALIGNMENT

*Parent Container* EthDemEventParameterRefs

*Post-Build Variant* 

*Class* 

*Description* 

*Post-Build Variant* 

*Class* 

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the DemEventParameter which shall be issued when the

error "CRC Failure" has occured.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the DemEventParameter which shall be issued when the error "Late Collisions" has occured.

*Type* Symbolic name reference to [ DemEventParameter ]

*Type* Symbolic name reference to [ DemEventParameter ]

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

74 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Description* Reference to the DemEventParameter which shall be issued when the error "Multiple Collisions" has occured.

*Post-Build Variant* 

*Class* 

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Name* ETH\_E\_CRC

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true

*Post-Build Variant* 

*SWS Item* **ECUC\_Eth\_00028 :** 

*Name* ETH\_E\_MULTIPLECOLLISION *Parent Container* EthDemEventParameterRefs

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Eth\_00029 :**  *Name* ETH\_E\_LATECOLLISION *Parent Container* EthDemEventParameterRefs

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Eth\_00023 :** 

*Parent Container* EthDemEventParameterRefs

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

*Description* Reference to the DemEventParameter which shall be issued when the error "receive frames lost" has occured.

*Description* Reference to the DemEventParameter which shall be issued when the error "Oversized Frame" has occured.

75 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Multiplicity Configuration Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the DemEventParameter which shall be issued when the error "Single Collisions" has occured.

*Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true

*Post-Build Variant* 

*SWS Item* **ECUC\_Eth\_00027 :** 

*Name* ETH\_E\_SINGLECOLLISION *Parent Container* EthDemEventParameterRefs

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Eth\_00021 :** 

*Name* ETH\_E\_RX\_FRAMES\_LOST *Parent Container* EthDemEventParameterRefs

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Eth\_00025 :**  *Name* ETH\_E\_OVERSIZEFRAME *Parent Container* EthDemEventParameterRefs

*Class* 

76 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Description* Switches the development error detection and notification on or off.

*Link time* -- *Post-build time* --

true: detection and notification is enabled.

false: detection and notification is disabled.

*Class Link time* X VARIANT-LINK-TIME

*Type* Symbolic name reference to [ DemEventParameter ]

*Description* General configuration of Ethernet Driver module

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eth\_00001 :** 

*SWS Item* **ECUC\_Eth\_00003 :**  *Name* EthDevErrorDetect

*Type* EcucBooleanParamDef

*Container Name* EthGeneral

*Parent Container* EthGeneral

*No Included Containers* 

<span id="page-75-0"></span>**10.1.12 EthGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eth\_00035 :**  *Name* EthGetDropCountApi

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Eth\_00024 :** 

*Name* ETH\_E\_UNDERSIZEFRAME *Parent Container* EthDemEventParameterRefs

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the DemEventParameter which shall be issued when the error "Undersized Frame" has occured.

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

77 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Description* Enables/Disables the GlobalTime APIs used amongst others by Global Time Synchronization over Ethernet.

*Parent Container* EthGeneral

*Scope / Dependency* scope: local

*Parent Container* EthGeneral

*Scope / Dependency* scope: local

*Parent Container* EthGeneral

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eth\_00060 :**  *Name* EthGetTxStatsApi *Parent Container* EthGeneral

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthGeneral

*SWS Item* **ECUC\_Eth\_00037 :**  *Name* EthGlobalTimeSupport

*Default value* false *Post-Build Variant Value* false

*SWS Item* **ECUC\_Eth\_00061 :** 

*Type* EcucBooleanParamDef

*Name* EthGetTxErrorCounterValuesApi

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Eth\_00036 :**  *Name* EthGetEtherStatsApi

*Type* EcucBooleanParamDef

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Description* Enables / Disables Eth\_GetCounterValues API.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables Eth\_GetEtherStats API.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables/Disables Eth\_GetTxErrorCounterValues API.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables/Disables Eth\_GetTxStats API.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

78 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* EthIndex *Parent Container* EthGeneral

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthGeneral

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Parent Container* EthGeneral

*Range* 1 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eth\_00004 :**  *Name* EthVersionInfoApi *Parent Container* EthGeneral

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Eth\_00022 :**  *Name* EthMainFunctionPeriod

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Eth\_00002 :**  *Name* EthMaxCtrlsSupported

*Type* EcucIntegerParamDef

*Multiplicity* 1

*SWS Item* **ECUC\_Eth\_00018 :** 

*Type* EcucIntegerParamDef

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Limits the total number of supported controllers.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

present it shall have the Id 0.

*Link time* -- *Post-build time* --

*Description* Specifies the period of main function Eth\_MainFunction in seconds.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

Ethernet driver does not require this information but the BSW scheduler.

*Description* Specifies the InstanceId of this module instance. If only one instance is

79 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Description* Enables / Disables hardware offloading for ICMP checksums.

*Description* Enables / Disables version info API

**Tags:**

*Type* Reference to [ EcucPartition ]

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

<span id="page-78-0"></span>the called API will only target the partition it is called in.⌋()

*Description* Configuration of hardware offloading features.

*Name* EthCtrlEnableOffloadChecksumICMP

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Maps the Ethernet driver to zero or multiple ECUC partitions to make the

an independent instance in each of the partitions.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

EthCtrlOffloading 1 Configuration of hardware offloading features.

The module will operate as an independent instance in each of the partitions, means

modules API available in this partition. The Ethernet driver will operate as

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthGeneral

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

[SWS\_Eth\_00259] DRAFT ⌈

**10.1.13 EthCtrlOffloading**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Eth\_00030 :**  *Container Name* EthCtrlOffloading

*SWS Item* **ECUC\_Eth\_00032 :** 

*Type* EcucBooleanParamDef

*Parent Container* EthCtrlOffloading

*Post-Build Variant* 

*Included Containers* 

*Class* 

*SWS Item* **ECUC\_Eth\_00064 :**  *Name* EthEcucPartitionRef

80 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eth\_00034 :** 

*Type* EcucBooleanParamDef

*Parent Container* EthCtrlOffloading

*SWS Item* **ECUC\_Eth\_00033 :** 

*Type* EcucBooleanParamDef

*Parent Container* EthCtrlOffloading

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

*SWS Item* **ECUC\_Eth\_00031 :** 

*Type* EcucBooleanParamDef

*Parent Container* EthCtrlOffloading

*Name* EthCtrlEnableOffloadChecksumIPv4

*Name* EthCtrlEnableOffloadChecksumTCP

*Name* EthCtrlEnableOffloadChecksumUDP

*Link time* -- *Post-build time* --

*Description* Enables / Disables hardware offloading for IPv4 checksums.

*Link time* -- *Post-build time* --

*Description* Enables / Disables hardware offloading for TCP checksums.

*Link time* -- *Post-build time* --

*Description* Enables / Disables hardware offloading for UDP checksums.

*Link time* -- *Post-build time* --

81 of 81 Document ID 430: AUTOSAR\_SWS\_EthernetDriver - AUTOSAR confidential -

<span id="page-80-0"></span>**11 Not applicable requirements**

These requirements are not applicable to this specification (BSW00170).

**[SWS\_Eth\_00999]**