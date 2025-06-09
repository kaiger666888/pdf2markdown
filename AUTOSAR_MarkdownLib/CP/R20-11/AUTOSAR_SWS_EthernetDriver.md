Eth\_GeneralTypes removed from

EthGetDropCountApi renamed to

Details MII Read/Right for Clause 22

Eth\_TimeStampQualType base type

Changed Document Status from

Support of host controllers with

Asynchronous frame transmission

Multicast MAC address handling in

Minor adaptions and corrections

 Quality of Service (QoS) support Ethernet statistics counter access

 Eth\_ControllerInit functionality merged into Eth\_Init API

to Default Error Tracer IRQ handler API removed

Development Error Tracer renamed

Timestamp improvements

EthGetCounterValuesApi

2500Mbit Ethernet Support

Final to published

multiple cores

Switches

module list.

 Buffer handling WakeOnDataLine

defined

1 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**Document Title** Specification of Ethernet Driver

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 430

Change from Synchronous to

 Introduction of periodic call to Eth\_SetControllerMode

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

Changed Access to Statistic Frame

Asynchronous API gPTP Timestamp Support Enhanced Production Errors

Handling Registers

Area Networks) Editorial changes

Changes in API of

Editorial changes

documentation

filtering

EthIf\_SetPhysAddr

2 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Administration

Administration

Administration

Administration

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

3 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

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

6 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

Currently, chapter [5](#page-12-0) [Dependencies to other modules](#page-12-0) does not describe the versions

of dependent modules. Thus, a version check will extend the chapter.

**Known Limitations**

7 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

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

8 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

Note: The Ethernet Driver is specified in a way that allows for object code delivery of the code module, following the "one-fits-all" principle, i.e. the entire configuration of the Ethernet Interface can be carried out without modifying any source code. Thus, the configuration of the Ethernet Driver can be carried out largely without detailed

<span id="page-7-0"></span>**Figure 1.1: Ethernet stack module overview**

knowledge of the Ethernet Driver software.

9 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

*Description:*

MCG Module Configuration Generator

TCP Transmission Control Protocol UDP User Datagram Protocol

Eth Ethernet Driver (AUTOSAR BSW module) EthIf Ethernet Interface (AUTOSAR BSW module)

OA TC10 OPEN ALLIANCE Technical Committee 10

EthTrcv Ethernet Transceiver Driver (AUTOSAR BSW module)

"Automotive Ethernet Sleep/Wake-Up"

PLCA Physical Layer Collision Avoidance – Media acces

MII Media Independent Interface (standardized Interface provided by Ethernet controllers to access Ethernet transceivers)

EC Ethernet controller

ISR Interrupt Service Routine

*Abbreviation / Acronym:*

10 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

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

11 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

<span id="page-10-2"></span>[16] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_SWS\_DiagnosticEventManager

[18] Specification of ECU State Manager AUTOSAR\_SWS\_ECUStateManager.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-10-0"></span>**3.2 Related standards and norms**

[20] IEEE 802.3-2015

<span id="page-10-4"></span>[22] IETF RFC 2819

[24] IEEE 802.3cg-2019

<span id="page-10-1"></span>**3.3 Related specification**

[17] Specification of Diagnostics Event Manager

[19] General Specification of Basic Software Modules

[21] IEC 7498-1 The Basic Model, IEC Norm, 1994

<span id="page-10-3"></span>[23] IEEE Standard 802.1AS™- 30 of March 2011

<http://standards.ieee.org/getieee802/download/802.1AS-2011.pdf>

<http://www.opensig.org/Automotive-Ethernet-Specifications/>

BSW General), which is also valid for Ethernet Driver.

required specification for Ethernet Driver.

[25] OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21, 2017),

AUTOSAR provides a General Specification on Basic Software modules [19] (SWS

Thus, the specification SWS BSW General shall be considered as additional and

12 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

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

13 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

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

SWS\_Eth\_00251, SWS\_Eth\_00255

SWS\_Eth\_00026, SWS\_Eth\_00226, SWS\_Eth\_00233, SWS\_Eth\_91002, SWS\_Eth\_91003, SWS\_Eth\_91004, SWS\_Eth\_91005, SWS\_Eth\_91006

SWS\_Eth\_00263, SWS\_Eth\_00264, SWS\_Eth\_00265, SWS\_Eth\_00266, SWS\_Eth\_00267, SWS\_Eth\_00268, SWS\_Eth\_00269, SWS\_Eth\_00270, SWS\_Eth\_00271, SWS\_Eth\_00272

SWS\_Eth\_00241, SWS\_Eth\_00273, SWS\_Eth\_00274, SWS\_Eth\_00278,

SWS\_Eth\_00279

14 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

<span id="page-13-0"></span>**6 Requirements traceability**

SRS\_BSW\_00101 The Basic Software Module

SRS\_BSW\_00323 All AUTOSAR Basic Software

SRS\_BSW\_00369 All AUTOSAR Basic Software

SRS\_BSW\_00416 The sequence of modules to

SRS\_Eth\_00053 SWS shall specify

configurable

configuration

SRS\_Eth\_00127 The Ethernet Driver shall

SRS\_Eth\_00146 The Ethernet Driver shall

SRS\_Eth\_00148 The Ethernet Driver shall support MII

shall be able to initialize variables and hardware in a separate initialization function

Modules shall check passed API parameters for validity

Modules shall not return specific development error

codes via the API

be initialized shall be

SRS\_ETH\_00086 - SWS\_Eth\_91001

provide statistic counter values

provide 10BASE-T1S support

**Requirement Description Satisfied by**

15 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

Furthermore a Switch device might be connected to a dedicated controller index of an Ethernet Driver. This scenario leads to additional interaction between the Switch Driver and the Ethernet Driver [\[Figure 7.2\]](#page-15-1). The Ethernet Driver ask the Switch Driver for a special treatment to ensure that the current Ethernet frame could be managed

<span id="page-14-0"></span>**7 Functional specification**

<span id="page-14-2"></span>**Figure 7.1: Basic Structure of the [Ethernet BSW stack](#page-14-1)**

in the Switch later on.

As part of the AUTOSAR Layered Software Architecture according to [Figure 7.1,](#page-14-2) the Ethernet BSW modules also form a layered software stack. [Figure 7.1](#page-14-2) depicts the basic structure of this Ethernet BSW stack. The Ethernet Interface module accesses several controllers using the Ethernet Driver layer, which can be made up of several

<span id="page-14-1"></span>**7.1 Ethernet BSW stack**

Ethernet Drivers modules.

16 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

Users of the Ethernet Driver identify controller resources using an indexing scheme

<span id="page-15-1"></span>**Figure 7.2: HW/SW basic structure including Switch device**

<span id="page-15-0"></span>**7.1.1 Indexing scheme**

as depicted in [Figure 7.3.](#page-15-2)

<span id="page-15-2"></span>**Figure 7.3: Ethernet Driver indexing scheme**

[SWS\_Eth\_00003] ⌈

17 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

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

18 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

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

the transmission failed.⌋()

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

EthSwt\_EthRxProcessFrame(), EthSwt\_EthRxFinishedIndication(), EthSwt\_EthTxPrepareFrame(), EthSwt\_EthTxAdaptBufferLength(),

19 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

EthSwt\_EthTxProcessFrame() and EthSwt\_EthTxFinishedIndication()

<span id="page-18-0"></span>**7.1.3 Buffer handling**

(too) strict priority handling.

transmission chances among the different SW FIFOs.

based on their priority.

priority.

following graphic:

⌋()

shall be used to to inform the Switch Driver about a required special treatment for Switch management purpose (see document AUTOSAR\_SWS\_EthernetInterface).

It is possible to use an optional software buffer handling mechanism. Buffer handling by Software is needed in case no Hardware feature is available that ensures a fair traffic scheduling and which avoids uncontrolled postponement of messages due to

The optional SW buffer handling is based on the so-called Credit Based Shapper algorithm (CBS) and which works by distributing messages into dedicated SW FIFOs

The SW buffer (SW Buffer Pools) and physical memory on PHY level (HW FIFO) used normally are expanded with the CBS on basis of so-called SW FIFOs, where messages are copied to, once Eth\_Transmit() is called and sorted depending on their

The CBS, its elements and the different API calls involved are depicted in the

The CBS algorithm uses credits given in Bytes in order to ensure a fair distribution of

20 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

If the configuration parameter EthCtrlConfigSwBufferHandling is set to TRUE, then

**Note**: If buffer handling is supported by hardware, it is recommended to deactivate the software buffer handling by setting EthCtrlConfigSwBufferHandling to FALSE.

If the config parameter EthCtrlConfigSwBufferHandling is set to TRUE, each SW

**Note**: the SW FIFO configuration is done via the container EthCtrlConfigEgressFifo.

The SW FIFOs shall be filled and read out according to FIFO principles.

EthCtrlConfigShaperIdleSlope and EthCtrlConfigEgressFifoBufLenByte.

EthCtrlConfigShaperIdleSlope and EthCtrlConfigEgressFifoBufLenByte per SW FIFO is, to avoid unnecessary delay of sending frames which reside in the lower priority SW FIFOs by configuring a slower recovery of credits for the higher priority SW

SW FIFOs shall be iterated and their credits account be updated in the following way

 Iterate through all SW FIFOs, starting at the highest priority SW FIFO and descending, and add the amount of credits accumulated since the last Eth\_MainFunction() call. The amount of credits accumulated is given by

queued inside them. Empty SW FIFOs do not accumulate credits.

If a SW FIFO reaches EthCtrlConfigShaperMaxCredit then the credit

Credits are only accumulated for SW FIFOs which have at least one message

If a SW FIFO is empty but has still credits left from previous iterations, these

accumulation shall stop at that point and the next SW FIFO in the row is

the optional SW buffer handling shall be enabled. ⌋(SRS\_Eth\_00146)

FIFO size shall be configured using a multiple of the parameter

Each SW FIFO shall be reserved for a specific priority.

Each SW FIFO shall have identical settings except for

**Note**: Regarding last bulletin point, the reason to use different settings of

[SWS\_Eth\_00263] {DRAFT} ⌈

[SWS\_Eth\_00264] {DRAFT} ⌈

[SWS\_Eth\_00265] {DRAFT} ⌈

[SWS\_Eth\_00266] {DRAFT} ⌈

handled. ⌋(SRS\_Eth\_00146)

[SWS\_Eth\_00267] {DRAFT} ⌈

EthCtrlConfigShaperIdleSlope.

credits shall neither be deleted nor increased.

⌋(SRS\_Eth\_00146)

⌋(SRS\_Eth\_00146)

FIFOs.

and order:

EthCtrlConfigEgressFifoBufLenByte.

All SW FIFOs shall follow the criteria listed here:

21 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

If Eth\_ProvideTxBuffer() is called and EthCtrlConfigSwBufferHandling is set to

previously by the previous Eth\_ProvideTxBuffer() call (see SWS\_Eth\_00267).

Upon calling Eth\_Transmit(), messages from the SW FIFOs shall be moved to the

In the context of Eth\_MainFunction(), the following actions shall be executed in the

All SW FIFOs shall be iterated and their credits account updated as specified

All SW FIFOs shall be iterated and checked for messages which are ready for

For each SW FIFO iterated, transmission shall be attempeted as specified in

Messages queued inside SW FIFOs shall be moved to the HW FIFO in the following

Loop through each SW FIFO, starting at the highest priority in descending

Move the first message inside a SW FIFO whose credit account is at least

If EthTrcvPhysLayerPLCAMaxBurstCount is higher than 0 then proceed on

If frame transmission is triggered (see SWS\_Eth\_00269 and SWS\_Eth\_00270) and EthTrcvPhysLayerPLCAMaxBurstCount is higher than 0 then as many messages as EthTrcvPhysLayerPLCAMaxBurstCount indicate shall be moved additionally to the

 If EthTrcvPhysLayerPLCAMaxBurstCount is set to 0 then only one message is moved to the HW FIFO and the iteration to the next SW FIFOs is stopped. Deduct the size of the message moved in bytes from the credits account of

EthCtrlConfigShaperMinCredit to the HW FIFO.

top as specified in SWS\_Eth\_00272.

(provided by argument of the current function call) shall be stored.

⌋(SRS\_Eth\_00146)

⌋(SRS\_Eth\_00146)

⌋(SRS\_Eth\_00146)

given order:

[SWS\_Eth\_00268] {DRAFT} ⌈

[SWS\_Eth\_00269] {DRAFT} ⌈

[SWS\_Eth\_00270] {DRAFT} ⌈

transmission.

⌋(SRS\_Eth\_00146)

way and order:

order.

⌋(SRS\_Eth\_00146)

in SWS\_Eth\_00266.

SWS\_Eth\_00271.

[SWS\_Eth\_00271] {DRAFT} ⌈

that SW FIFO.

[SWS\_Eth\_00272] {DRAFT} ⌈

HW FIFO in the following way:

HW FIFO as described in SWS\_Eth\_00271.

TRUE, a tuple of BuffIdx pointer to the SW buffer pool (which is returned) and priority

When Eth\_Transmit() is called, the given BuffIdx pointer shall be assigned to the SW FIFO with the EthCtrlConfigEgressFifoPriorityAssignment matches the priority given

22 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

Move messages from the SW FIFO, deducting right after each message from

message if the credits account is at least EthCtrlConfigShaperMinCredit.

The Ethernet Driver module shall provide an XML file that contains the data, which is required for the SW identification (it shall contain the vendor identification, module ID and software version information), configuration and integration process. This file should describe vendor specific configuration parameters as well as it should contain

The MCG shall read the ECU configuration description of the Ethernet Driver module(s). Ethernet Driver related configuration data is contained in the Ethernet

The MCG shall ensure the consistency of the generated configuration data. ⌋()

configuration time. None of the communication parameters shall be calculated at

An assignment of those configuration classes to configuration parameters can be

A detailed description of all Ethernet Driver related configuration parameters can be

The start address of post-build time configuration data shall be passed during module

The configuration of the Ethernet Driver module shall be calculated at ECU

EthCtrlConfigShaperMaxCredit then move to the next SW FIFO based on its

Check the amount of available credits and only continue with the next

priority and repeat the previous step until having reached a total of EthTrcvPhysLayerPLCAMaxBurstCount messages moved from the SW

the credits account, until the SW FIFO has reached

If the credits account for this SW FIFO has dropped below

EthCtrlConfigShaperMinCredit.

FIFO(s) to the HW FIFO.

**7.1.4 Configuration description**

recommended configuration parameter values. ⌋()

Driver module configuration description. ⌋()

<span id="page-21-0"></span>⌋(SRS\_Eth\_00146)

[SWS\_Eth\_00012] ⌈

[SWS\_Eth\_00125] ⌈

[SWS\_Eth\_00126] ⌈

[SWS\_Eth\_00013 ]⌈

[SWS\_Eth\_00014] ⌈

found in chapter [10.](#page-75-0)

initialization (see chapter [8.3.1\)](#page-40-1). ⌋()

found in chapter [10](#page-75-0) of this document.

runtime. ⌋()

23 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

Extended production errors are handled as events of the Diagnostic Event Manager.

assigned externally by the configuration of the Diagnostic Event Manager, and are

The event IDs are defined in the following tables, while the actual values are

<span id="page-22-0"></span>**7.2 Error classification**

may occur in BSW modules.

**7.2.1 Development Errors**

**[SWS\_Eth\_00016]**⌈

**7.2.2 Runtime Errors**

**7.2.3 Transient Faults**

<span id="page-22-3"></span>There are no runtime errors.

<span id="page-22-4"></span>There are no transient faults.

**7.2.4 Production Errors**

<span id="page-22-5"></span>There are no production errors.

**7.2.5 Extended Production Errors**

included in the module via Dem.h.

[SWS\_Eth\_00173] ⌈

<span id="page-22-2"></span>⌋()

<span id="page-22-1"></span>the respective subsections below.

Section 7.2 "Error Handling" of the document "General Specification of Basic

Software Modules" [19] describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error value*

Invalid controller index ETH\_E\_INV\_CTRL\_IDX 0x01

Eth module or controller was not initialized ETH\_E\_UNINIT 0x02

Invalid pointer in parameter list ETH\_E\_PARAM\_POINTER 0x03

Invalid parameter ETH\_E\_INV\_PARAM 0x04

Invalid mode ETH\_E\_INV\_MODE 0x05

Fail When access to the Ethernet Controller fails the module

Fail When lost frames are detected the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM. Pass When Ethernet Controller is successfully initialized the

Fail When invalid frames are detected the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM. Pass When Ethernet Controller is successfully initialized the

Fail When invalid frames are detected the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM.

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

Pass When access to the Ethernet Controller succeds the

shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM.

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

24 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Error Name:* ETH\_E\_ACCESS

*Detection Criteria:*

[SWS\_Eth\_00174] ⌈

*Detection Criteria:*

[SWS\_Eth\_00219] ⌈

*Detection Criteria:*

[SWS\_Eth\_00220] ⌈

*Detection Criteria:*

*Secondary Parameters:* None. *Time Required:* None. *Monitor Frequency* None.

*Error Name:* ETH\_E\_UNDERSIZEFRAME

*Short Description:* Frame Size Underflow

*Secondary Parameters:* None. *Time Required:* None. *Monitor Frequency* None.

*Error Name:* ETH\_E\_CRC *Short Description:* CRC Failure

⌋()

⌋()

⌋()

*Secondary Parameters:* None. *Time Required:* None. *Monitor Frequency* None.

*Short Description:* Ethernet Controller Access Failure.

*Error Name:* ETH\_E\_RX\_FRAMES\_LOST

*Short Description:* Ethernet Frames Lost.

*Long Description:* Monitors the access to the Ethernet Controller.

DEM.

*Long Description:* Monitors the loss of Ethernet frames during reception.

DEM.

DEM.

*Long Description:* Monitors undersize Ethernet frames during reception.

*Long Description:* Monitors invalid Ethernet frames during reception.

Pass When Ethernet Controller is successfully initialized the

Fail When invalid frames are detected the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM. Pass When Ethernet Controller is successfully initialized the

Fail When invalid frames are detected the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM. Pass When Ethernet Controller is successfully initialized the

Fail When frame collisions are detected the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM. Pass When Ethernet Controller is successfully initialized the

> module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

> module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

> module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

DEM.

*Long Description:* Monitors oversize Ethernet frames during reception.

DEM.

DEM.

*Secondary Parameters:* None. *Time Required:* None.

*Monitor Frequency* None.

*Secondary Parameters:* None. *Time Required:* None. *Monitor Frequency* None.

*Error Name:* ETH\_E\_ALIGNMENT *Short Description:* Frame Alignment Error *Long Description:* Monitors alignment errors.

*Error Name:* ETH\_E\_SINGLECOLLISION *Short Description:* Single Frame Collision

*Long Description:* Monitors Ethernet single frame collision.

*Error Name:* ETH\_E\_OVERSIZEFRAME *Short Description:* Frame Size Overflow

[SWS\_Eth\_00221] ⌈

*Detection Criteria:*

[SWS\_Eth\_00222] ⌈

*Detection Criteria:*

[SWS\_Eth\_00223] ⌈

*Detection Criteria:*

*Secondary Parameters:* None.

*Secondary Parameters:* None. *Time Required:* None. *Monitor Frequency* None.

⌋()

⌋()

⌋()

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

25 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

DEM.

Fail When fram collisions are detected the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM. Pass When Ethernet Controller is successfully initialized the

Fail When frame collisions are detected the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM. Pass When Ethernet Controller is successfully initialized the

> module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

> module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

26 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Time Required:* None. *Monitor Frequency* None.

*Secondary Parameters:* None. *Time Required:* None. *Monitor Frequency* None.

*Error Name:* ETH\_E\_MULTIPLECOLLISION

*Long Description:* Monitors Ethernet multiple frame collision.

DEM.

DEM.

*Short Description:* Multiple Frame Collision

*Error Name:* ETH\_E\_LATECOLLISION *Short Description:* Late Frame Collision

*Long Description:* Monitors Ethernet late frame collision.

[SWS\_Eth\_00224] ⌈

*Detection Criteria:*

[SWS\_Eth\_00225] ⌈

*Detection Criteria:*

*Secondary Parameters:* None. *Time Required:* None. *Monitor Frequency* None.

⌋()

⌋()

⌋()

27 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

DOWN 0x00 disable the Ethernet communication channel and set its

ACTIVE 0x01 enable the Ethernet communication channel and set its

corresponding hardware to an lowpower sleep mode

corresponding hardware to an power on mode

<span id="page-26-0"></span>**8 API specification**

<span id="page-26-1"></span>**8.1 Imported types** 

**[SWS\_Eth\_00026]**⌈

<span id="page-26-2"></span>⌋(SRS\_Eth\_00127)

**8.2 Type definitions**

<span id="page-26-3"></span>**8.2.1 Eth\_ConfigType**

*Kind* Structure

*Available via* Eth.h

**8.2.2 Eth\_ModeType**

*Kind* Enumeration

**[SWS\_Eth\_00158]**{OBSOLETE} ⌈ *Name* Eth\_ModeType (obsolete)

ETH\_MODE\_

ETH\_MODE\_

*Name* Eth\_ConfigType

**[SWS\_Eth\_00156]**⌈

Dem

Std

<span id="page-26-4"></span>⌋()

*Range*

This chapter lists all types included from the following modules:

*Module Header File Imported Type*

ComStack\_Types ComStack\_Types.h BufReq\_ReturnType

*Description* Implementation specific structure of the post build configuration

Rte\_Dem\_Type.h Dem\_EventIdType

Std\_Types.h Std\_ReturnType

Rte\_Dem\_Type.h Dem\_EventStatusType

Std\_Types.h Std\_VersionInfoType

This is an generic type and used in the layers of the Ethernet

communication stack (e.g. EthIf, Eth, EthSwt, EthTrcv) to enable and disable, respectively, the Ethernet communcation channel and set the corresponding hardware (e.g. Ethernet controller, Ethernet Switch port, Ethernet transceiver) to an lowpower sleep and power on mode,

> disable the Ethernet Rx/Tx communication and set its corresponding hardware to a lowpower sleep mode and initiate a sleep process, if the Ethernet hardware provide such a feature. E.g. request a sleep on data line for OA

TC10 compatible Ethernet hardware

corresponding hardware to an power on mode

enable the Ethernet Rx/Tx communication , set its corresponding Ethernet hardware to an power on mode and request an wake-up on the network, if the Ethernet hardware provide a wake-up feature. E.g. wake-up on data

line for OA TC10 compatible Ethernet hardware

ACTIVE 0x01 enable the Ethernet Rx/Tx communication and set its

This is an generic type and used in the layers of the Ethernet communication stack (e.g. EthIf, Eth, EthSwt, EthTrcv) to enable and disable, respectively, the Ethernet communcation channel and set the corresponding hardware (e.g. Ethernet controller, Ethernet Switch port, Ethernet transceiver) to an lowpower sleep and power on mode, respectively. The type also support to transfer a wake-up request from the services layer (ComM) to the communication drivers (EthTrcv). This could be used e.g. for Ethernet hardware that has the capability to wake-up and sleep on data line (see OA

28 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Description*

*via* Eth\_GeneralTypes.h

**[SWS\_Eth\_91008]**{DRAFT} ⌈ *Name* Eth\_ModeType (draft)

ETH\_MODE\_

ETH\_MODE\_

ETH\_MODE\_ ACTIVE\_WITH\_ WAKEUP\_ REQUEST

TC10)

*via* Eth\_GeneralTypes.h

**8.2.3 Eth\_StateType**

**[SWS\_Eth\_00159]**⌈

**Tags:**atp.Status=draft

DOWN 0x00

0x02

*Kind* Enumeration

*Available* 

⌋()

*Range*

*Description*

*Available* 

<span id="page-27-0"></span>⌋()

respectively.

**Tags:**atp.Status=obsolete

29 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Description* This type defines the Ethernet data type used for data transmission. Its definition

ETH\_STATE\_UNINIT 0x00 Driver is not yet configured

*Description* Status supervision used for Development Error Detection. The state shall be available

ETH\_STATE\_INIT 0x01 Driver is configured

*Description* This type defines the Ethernet frame type used in the Ethernet frame header

*Basetype Variation*

uint32 32 bit CPU

depends on the used CPU.

uint16 8 or 16 bit CPU

uint8 8, 16 or 32 bit CPU

*Name* Eth\_StateType

for debugging.

*via* Eth\_GeneralTypes.h

**8.2.4 Eth\_FrameType**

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

⌋()

*Name* Eth\_DataType

*via* Eth\_GeneralTypes.h

*Kind* Enumeration

*Range*

*Available* 

<span id="page-28-0"></span>⌋()

<span id="page-28-1"></span>⌋()

30 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

FILTER 0x00 add the MAC address to the filter, meaning allow reception

FROM\_FILTER 0x01 remove the MAC address from the filter, meaning

reception is blocked in the lower layer

ETH\_RECEIVED 0x00 Ethernet frame has been received, no

ETH\_NOT\_RECEIVED 0x01 Ethernet frame has not been received, no

DATA\_AVAILABLE 0x02 Ethernet frame has been received, more

*Description* Used as out parameter in Eth\_Receive() indicates whether a frame has been received and if so, whether more frames are available or frames got lost.

further frames available

further frames available

frames are available

<span id="page-29-0"></span>**8.2.6 Eth\_BufIdxType**

*Name* Eth\_BufIdxType

*Description* Ethernet buffer identifier type.

*Available via* Eth\_GeneralTypes.h

ETH\_RECEIVED\_MORE\_

*Kind* Type

*Derived from* uint32

**8.2.7 Eth\_RxStatusType**

*Name* Eth\_RxStatusType

*via* Eth\_GeneralTypes.h

**8.2.8 Eth\_FilterActionType**

*Name* Eth\_FilterActionType

ETH\_ADD\_TO\_

ETH\_REMOVE\_

**[SWS\_Eth\_00163]**⌈

*Kind* Enumeration

*Kind* Enumeration

**[SWS\_Eth\_00162]**⌈

**[SWS\_Eth\_00175]**⌈

<span id="page-29-1"></span>⌋()

*Range*

*Available* 

<span id="page-29-2"></span>⌋()

*Range*

31 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Comment* 32 bit LSB of the 48 bits Seconds part of the time

*Description* The Enumeration Type Eth\_FilterActionType describes the action to be taklen for the

ETH\_VALID 0 --

ETH\_INVALID 1 --

ETH\_UNCERTAIN 2 --

Invalid values, the upper layer shall discard the time stamp.

Depending on the HW, quality information regarding the evaluated time stamp might be supported. If not supported, the value shall be always Valid. For Uncertain and

MAC address given in \*PhysAddrPtr.

*Available* 

<span id="page-30-0"></span>⌋()

*Range*

*Description*

*Available* 

⌋()

*via* Eth\_GeneralTypes.h

**8.2.9 Eth\_TimeStampQualType**

*Name* Eth\_TimeStampQualType

*via* Eth\_GeneralTypes.h

<span id="page-30-1"></span>**8.2.10 Eth\_TimeStampType**

*Name* Eth\_TimeStampType

nanoseconds

seconds

secondsHi

*Type* uint32

*Type* uint32

*Type* uint16

*Comment* Nanoseconds part of the time

**[SWS\_Eth\_00178]**⌈

*Kind* Structure

*Elements*

**[SWS\_Eth\_00177]**⌈

*Kind* Enumeration

32 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Comment* IngressTimeStampSync2 - IngressTimeStampSync1

*Comment* 16 bit MSB of the 48 bits Seconds part of the time

absolute calendar time. The absolute time starts at 1970-01-01. 0 to 281474976710655s == 3257812230d [0xFFFF FFFF FFFF]

[0x3FFF FFFF] Bit 30 and 31 reserved, default: 0

*Type* Eth\_TimeStampType

*Comment* Positive (True) / negative (False) time

*Comment* time difference

*Description* Variables of this type are used to express time differences.

*Type* boolean

Variables of this type are used for expressing time stamps including relative time and

0 to 999999999ns [0x3B9A C9FF] invalid value in nanoseconds: [0x3B9A CA00] to

*Description*

*Available* 

*Elements*

<span id="page-31-1"></span>⌋()

<span id="page-31-0"></span>⌋()

*via* Eth\_GeneralTypes.h

**8.2.11 Eth\_TimeIntDiffType**

*Kind* Structure

*Name* Eth\_TimeIntDiffType

diff

sign

*Available via* Eth\_GeneralTypes.h

**8.2.12 Eth\_RateRatioType**

*Name* Eth\_RateRatioType

IngressTimeStampDelta

OriginTimeStampDelta

*Type* Eth\_TimeIntDiffType

*Type* Eth\_TimeIntDiffType

**[SWS\_Eth\_00180]**⌈

*Elements*

*Kind* Structure

**[SWS\_Eth\_00179]**⌈

*Comment* OriginTimeStampSync2[FUP2] - OriginTimeStampSync1[FUP1]

*Comment* Specifies the MAC address [0..255,0..255,0..255,0..255,0..255,0..255]

*Comment* Specifies the ports of the switch as bit mask (0x00000001->Port0,

This type is used to read out addresses from the address resolution logic (ARL) table

typedef struct { uint8 MacAddr[6U]; uint16 VlanId; uint32 SwitchPort; } Eth\_MacVlan

In case of Macaddr contains a Multicast Address MacVlanType.SwitchPort shall be handled as Bitmask, each bit represents a Switch Port, Bit 0 represents EthSwichtPort Idx = 0 , Bit 1 represents EthSwichtPortIdx = 1 and so on. In case of Macaddr contains

not a Multicast Address MacVlanType.SwitchPort shall be handled as a value

*Description* Variables of this type are used to express frequency ratios.

*Available via* Eth\_GeneralTypes.h

**8.2.13 Eth\_MacVlanType**

*Name* Eth\_MacVlanType

MacAddr

VlanId

SwitchPort

of the switch.

Type;

*via* Eth\_GeneralTypes.h

<span id="page-32-1"></span>⌋(SRS\_ETH\_00086)

**[SWS\_Eth\_91007]**⌈

**8.2.14 Eth\_CounterType**

*Size* 6

*Type* uint16

*Type* uint32

representing the EthSwitchPortIdx.

*Comment* Specifies the VLAN address 0..65535

0x80000001->Port31+Port0)

*Type* Array of uint8

**[SWS\_Eth\_91001]**⌈

*Kind* Structure

*Elements*

*Description*

*Available* 

<span id="page-32-0"></span>⌋()

33 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

34 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Comment* total number of erroneous inbound packets

*Name* Eth\_CounterType

DropPktBufOverrun

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

DropPktCrc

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

*Comment* dropped packets due to buffer overrun

*Comment* dropped packets due to CRC errors

(see IETF RFC 1757)

well formed. (see IETF RFC 1757)

number of undersize packets which were less than 64 octets long (excluding framing bits, but including FCS octets) and were otherwise

number of oversize packets which are longer than 1518 octets (excluding framing bits, but including FCS octets) and were otherwise well formed.

The number of inbound packets which were chosen to be discarded even though no errors had been detected to prevent their being deliverable to a higher-layer protocol. One possible reason for discarding such a packet could be to free up buffer space. (see IETF RFC 2233 ifInDiscards)

*Comment* number of alignment errors, i.e. packets which are received and are not an integral number of octets in length and do not pass the CRC.

*Comment* SQE test error according to IETF RFC1643 dot3StatsSQETestErrors

*Kind* Structure

*Elements*

The number of outbound packets which were chosen to be discarded even though no errors had been detected to prevent their being

free up buffer space. (see IETF RFC 2233 ifOutDiscards)

*Comment* total number of erroneous outbound packets

transmitted. One possible reason for discarding such a packet could be to

Single collision frames: A count of successfully transmitted frames on a particular interface for which transmission is inhibited by exactly one collision. (see IETF RFC1643 dot3StatsSingleCollisionFrames)

Multiple collision frames: A count of successfully transmitted frames on a particular interface for which transmission is inhibited by more than one collision. (see IETF RFC1643 dot3StatsMultipleCollisionFrames)

Number of deferred transmission: A count of frames for which the first transmission attempt on a particular interface is delayed because the medium is busy. (see IETF RFC1643 dot3StatsDeferredTransmissions)

Number of late collisions: The number of times that a collision is detected on a particular interface later than 512 bit-times into the transmission of a

packet. (see IETF RFC1643 dot3StatsLateCollisions)

35 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Comment* hardware dependent counter value

*Comment* hardware dependent counter value

*Comment*

ErrOtbdPkt

SnglCollPkt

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

36 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

The total number of events in which packets were dropped by the probe due to lack of resources. Also described in IETF RFC 2819 MIB ether

The total number of octets of data (including those in bad packets)

Also described in IETF RFC 2819 MIB etherStatsOctets.

received on the network (excluding framing bits but including FCS octets).

The total number of packets (including bad packets, broadcast packets, and multicast packets) received. Also described in IETF RFC 2819 MIB

The total number of good packets received that were directed to the broadcast address. Also described in IETF RFC 2819 MIB etherStats

*Comment* hardware dependent counter value

*Comment* hardware dependent counter value

HwDepCtr3

*Type* uint32

*Description* Statistic counter for diagnostics.

*via* Eth\_GeneralTypes.h

**8.2.15 Eth\_RxStatsType**

*Name* Eth\_RxStatsType

RxStatsDropEvents

*Type* uint32

StatsDropEvents.

etherStatsPkts

BroadcastPkts

*Comment*

*Comment*

RxStatsPkts

*Comment*

*Comment*

RxStatsOctets

*Type* uint32

*Type* uint32

RxStatsBroadcastPkts

*Type* uint32

RxStatsMulticastPkts

*Type* uint32

**[SWS\_Eth\_91002]**⌈

*Kind* Structure

*Elements*

*Available* 

<span id="page-35-0"></span>⌋()

The total number of good packets received that were directed to a multicast address. Also described in IETF RFC 2819 MIB etherStats

The total number of packets received that had a length of bertween 64 and 1518 octets that had either a bad Frame Check Sequence (FCS) with an integral number of octets (FCS Error) or a bad FCS with a non-integral number of octets (Alignment Error). Also described in IETF RFC 2819

The total number of packets received that were less than 64 octets long (excluding framing bits, but including FCS octets) and were otherwise well formed. Also described in IETF RFC 2819 MIB etherStatsUndersizePkts.

The total number of packets received that were longer than 1518 octets (excluding framing bits, but including FCS octets) and were otherwise well formed. Also described in IETF RFC 2819 MIB etherStatsOversizePkts

The total number of packets received that were less than 64 octets in length (excluding framing bits but including FCS octets) and had either a bad Frame Check Sequence (FCS) with an integral number of octets (FCS Error) or a bad FCS with a non-integral number of octets (Alignment Error). Also described in IETF RFC 2819 MIB etherStatsFragments.

The total number of packets received that were longer than 1518 octets, and had either a bad Frame Check Sequence (FCS) with an integral number of octets (FCS Error) or a bad FCS with a non-integral number of octets (Alignment Error). Also described in IETF RFC 2819 MIB ether

segment. Also described in IETF RFC 2819 MIB etherStatsCollisions

37 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Comment* The best estimate of the total number of collisions on this Ethernet

*Comment*

*Comment*

*Comment*

*Comment*

*Comment*

*Comment*

RxStatsJabbers

*Type* uint32

RxStatsCollisions

*Type* uint32

RxStatsPkts64Octets

*Type* uint32

StatsJabbers.

RxStatsCrcAlignErrors

RxStatsUndersizePkts

*Type* uint32

RxStatsOversizePkts

*Type* uint32

RxStatsFragments

*Type* uint32

*Type* uint32

MulticastPkts.

MIB etherStatsCRCAlignErrors

The total number of packets (including bad packets) received that were 64 octets in length. Also described in IETF RFC 2819 MIB etherStats

The total number of packets (including bad packets) received that were between 65 and 127 octets in length. Also described in IETF RFC 2819

The total number of packets (including bad packets) received that were between 128 and 255 octets in length. Also described in IETF RFC 2819

The total number of packets (including bad packets) received that were between 256 and 511 octets in length. Also described in IETF RFC 2819

The total number of packets (including bad packets) received that were between 512 and 1023 octets in length. Also described in IETF RFC 2819

The total number of packets (including bad packets) received that were between 1024 and 1518 octets in length. Also described in IETF RFC

38 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Comment*

*Comment*

*Comment*

*Comment*

*Comment*

*Comment*

Pkts64Octets

MIB etherStatsPkts65to127Octets

MIB etherStatsPkts128to255Octets

MIB etherStatsPkts256to511Octets

MIB etherStatsPkts512to1023Octets

2819 MIB etherStatsPkts1024to1518Octets

*Comment* The number of subnetwork-unicast packets delivered to a higher-layer protocol. Also described in IETF RFC1213 MIB ifInUcastPkts

RxStatsPkts65to127Octets

RxStatsPkts128to255Octets

RxStatsPkts256to511Octets

RxStatsPkts512to1023Octets

RxStatsPkts1024to1518Octets

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

RxUnicastFrames

*Type* uint32

*Description* Statistic counter for diagnostics.

*via* Eth\_GeneralTypes.h

*Available* 

⌋(SRS\_Eth\_00127)

39 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Comment* The total number of octets transmitted out of the interface, including

described in IETF RFC1213 MIB ifOutNUcastPkts

framing characters. Also described in IETF RFC1213 MIB ifOutOctets.

The total number of packets that higher-level protocols requested be transmitted to a non-unicast (i.e., a subnetwork-broadcast or subnetworkmulticast) address, including those that were discarded or not sent. Also

The total number of packets that higher-level protocols requested be transmitted to a subnetwork-unicast address, including those that were discarded or not sent. Also described in IETF RFC1213 MIB ifOutUcast

The number of outbound packets which were chosen to be discarded even though no errors had been detected to prevent their being

transmitted. One possible reason for discarding such a packet could be to free up buffer space. Also described in IETF RFC1213 MIB ifOutDiscards

<span id="page-38-0"></span>**8.2.16 Eth\_TxStatsType**

*Name* Eth\_TxStatsType

TxNumberOfOctets

*Type* uint32

TxNUcastPkts

*Comment*

*Comment*

*via* Eth\_GeneralTypes.h

TxUniCastPkts

*Type* uint32

*Description* Statistic counter for diagnostics.

**8.2.17 Eth\_TxErrorCounterValuesType**

*Name* Eth\_TxErrorCounterValuesType

TxDroppedNoErrorPkts

*Type* uint32

TxDroppedErrorPkts

*Comment*

Pkts.

*Type* uint32

**[SWS\_Eth\_91003]**⌈

*Kind* Structure

*Elements*

*Available* 

<span id="page-38-1"></span>⌋(SRS\_Eth\_00127)

**[SWS\_Eth\_91004]**⌈

*Kind* Structure

*Elements*

*Comment* transmitted because of errors. Also described in IETF RFC1213 MIB ifOut

A count of frames for which the first transmission attempt on a particular interface is delayed because the medium is busy. The count represented

A count of successfully transmitted frames on a particular interface for which transmission is inhibited by exactly one collision. A frame that is

corresponding instance of either the TxUniCastPkts and TxNUcastPkts and is not counted by the corresponding instance of the TxMultiple Collision object. Also described in IETF RFC1643 MIB dot3StatsSingle

A count of successfully transmitted frames on a particular interface for which transmission is inhibited by more than one collision. A frame that is

corresponding instance of either the TxUniCastPkts and TxNUcastPkts and is not counted by the corresponding instance of the TxSingleCollision object. Also described in IETF RFC1643 MIB dot3StatsMultipleCollision

The number of times that a collision is detected on a particular interface later than 512 bit-times into the transmission of a packet. Five hundred and twelve bit-times corresponds to 51.2 microseconds on a 10 Mbit/s system. A (late) collision included in a count represented by an instance of this object is also considered as a (generic) collision for purposes of other collision-related statistics. Also described in IETF RFC1643 MIB

A count of frames for which transmission on a particular interface fails due to excessive collisions. Also described in IETF RFC1643 MIB

counted by an instance of this object is also counted by the

counted by an instance of this object is also counted by the

by an instance of this object does not include frames involved in collisions. Also described in IETF RFC1643 MIB dot3StatsDeferred

40 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Type* uint32

TxDeferredTrans

*Type* uint32

TxSingleCollision

*Type* uint32

TxMultipleCollision

*Type* uint32

*Comment*

*Comment*

*Comment*

TxLateCollision

*Comment*

*Comment*

*Type* uint32

TxExcessiveCollison

*Type* uint32

Errors

Transmissions

CollisionFrames

Frames.

dot3StatsLateCollisions

dot3StatsExcessiveCollisions

41 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

Configure all transmit / receive resources (e.g. buffer initialization)

Configure all controller configuration parameters (e.g. interrupts, frame length,

The function shall store the access to the configuration structure for subsequent API

The function shall for all configured Ethernet controllers in the current EthConfigSet:

*Description* Statistic counters for diagnostics.

<span id="page-40-1"></span>This is a list of functions provided for upper layer modules.

)

*Description* Initializes the Ethernet Driver

void Eth\_Init (

*Parameters (in)* CfgPtr Points to the implementation specific structure

const Eth\_ConfigType\* CfgPtr

*via* Eth\_GeneralTypes.h

**8.3 Function definitions**

*Service Name* Eth\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Eth.h

[SWS\_Eth\_00034]{OBSOLETE} ⌈

Disable all controllers

frame filter, ...)

Clear pending Ethernet interrupts

[SWS\_Eth\_00028] ⌈

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Available* 

<span id="page-40-0"></span>⌋(SRS\_Eth\_00127)

**8.3.1 Eth\_Init**

*Syntax*

⌋()

calls. ⌋()

**[SWS\_Eth\_00027]**⌈

42 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

CtrlMode ETH\_MODE\_DOWN: disable the controller

Driver

CtrlIdx Index of the controller within the context of the Ethernet

ETH\_MODE\_ACTIVE: enable the controller

delete all pending transmit and receive requests.

delete all pending transmit and receive requests.

function shall raise the production error ETH\_E\_ACCESS.⌋()

<span id="page-41-0"></span>Caveat: The API has to be called during initialization. ⌋()

uint8 CtrlIdx,

Eth\_ModeType CtrlMode

*Service Name* Eth\_SetControllerMode (obsolete)

Disable Rx/Tx communication of all Ethernet controllers

The function shall for all configured Ethernet controllers in the current EthConfigSet:

Configure all transmit / receive resources (e.g. buffer initialization)

**Note**: The implementation has to ensure that the control capabilities (e.g. MDIO) provided by an Ethernet controller which are used by other driver modules (e.g. Ethernet switch driver) are always available independent of the requested mode (ETH\_MODE\_DOWN or ETH\_MODE\_ACTIVE). Therefore the Ethernet driver may

The function shall change the state of the component from ETH\_STATE\_UNINIT to

The function shall check the access to the Ethernet controller. If the check fails, the

Std\_ReturnType Eth\_SetControllerMode (

Configure all controller configuration parameters (e.g. interrupts, frame length,

⌋()

⌋()

[SWS\_Eth\_00275]{DRAFT} ⌈

frame filter, ...)

[SWS\_Eth\_00029] ⌈

ETH\_STATE\_INIT. ⌋()

[SWS\_Eth\_00039] ⌈

[SWS\_Eth\_00031]⌈

*Syntax*

**8.3.2 Eth\_SetControllerMode**

**[SWS\_Eth\_00041]**{OBSOLETE} ⌈

)

*Service ID [hex]* 0x03

*Parameters (in)*

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

Clear pending Ethernet interrupts

initialize the control capabilities within Eth\_Init.

43 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Parameters* 

⌋()

*Syntax*

*(inout)* None

*Parameters (out)* None

*Available via* Eth.h

*Return value* Std\_Return-

**[SWS\_Eth\_91009]**{DRAFT} ⌈

*Service ID [hex]* 0x03

*Parameters (in)*

*Parameters* 

⌋()

*(inout)* None

*Parameters (out)* None

*Available via* Eth.h

*Return value* Std\_Return-

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

Type

*Service Name* Eth\_SetControllerMode (draft)

CtrlMode

Type

**Tags:**atp.Status=draft

)

*Description* Enables / disables the indexed controller **Tags:**atp.Status=obsolete

uint8 CtrlIdx,

Eth\_ModeType CtrlMode

E\_OK: success

Std\_ReturnType Eth\_SetControllerMode (

Ethernet controller

Ethernet controller

E\_OK: success

*Description* Enables / Disables Rx/Tx communication of the indexed controller

CtrlIdx Index of the controller within the context of the Ethernet Driver

ETH\_MODE\_DOWN: Disable Rx/Tx communication of the

ETH\_MODE\_ACTIVE: Enable Rx/Tx communication of the

E\_NOT\_OK: controller mode could not be changed

E\_NOT\_OK: controller mode could not be changed

44 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

[SWS\_Eth\_00042]{OBSOLETE} ⌈

[SWS\_Eth\_00276]{DRAFT} ⌈

Put the controller in the specified mode given in the parameter 'CtrlMode':

Reset all transmit and receive buffers (i.e. ignore all pending

o Upon mode ETH\_MODE\_DOWN the driver shall: Disable the Ethernet controller

o Upon mode ETH\_MODE\_ACTIVE:

o Upon mode ETH\_MODE\_ACTIVE:

Enable the Ethernet controller

transmission and reception requests)

The function shall put the controller in the specified mode given in the parameter

Disable Tx/Rx communication of the Ethernet controller

Activate Rx/Tx communication of the Ethernet controller

Reset all transmit and receive buffers (i.e. ignore all pending

Enable all transmit and receive buffers

o Upon mode ETH\_MODE\_DOWN the driver shall:

transmission and reception requests)

Enable all transmit and receive buffers

Eth\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

The function shall check the access to the Ethernet controller. If the check fails, the function shall raise the production error ETH\_E\_ACCESS and return E\_NOT\_OK.⌋()

ETH\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋()

<span id="page-43-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

development error ETH\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.

The function shall:

⌋()

⌋()

⌋()

'CtrlMode':

[SWS\_Eth\_00043] ⌈

[SWS\_Eth\_00044] ⌈

[SWS\_Eth\_00168] ⌈

[SWS\_Eth\_00045] ⌈

**8.3.3 Eth\_GetControllerMode**

**[SWS\_Eth\_00046]**{OBSOLETE} ⌈

45 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Service Name* Eth\_GetControllerMode (obsolete)

)

*Service ID [hex]* 0x04

*(inout)* None

*Available via* Eth.h

*Return value* Std\_Return-

**[SWS\_Eth\_91010]**{DRAFT} ⌈

Type

*Description* Obtains the state of the indexed controller **Tags:**atp.Status=obsolete

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

uint8 CtrlIdx,

Std\_ReturnType Eth\_GetControllerMode (

*Parameters (in)* CtrlIdx Index of the controller within the context of the Ethernet

E\_OK: success

ETH\_MODE\_ACTIVE: the controller is enabled

E\_NOT\_OK: controller mode could not be obtained

Driver

*Parameters (out)* CtrlModePtr ETH\_MODE\_DOWN: the controller is disabled

Eth\_ModeType\* CtrlModePtr

*Syntax*

*Parameters* 

⌋()

46 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

The function shall read the current Rx/Tx communication state of the indexed controller.

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter CtrlModePtr for being valid. If the check fails, the function shall raise the development

ETH\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋()

development error ETH\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.

Eth\_Init was previously called. If the check fails, the function shall raise the

*Service Name* Eth\_GetControllerMode (draft)

)

*Service ID [hex]* 0x04

*(inout)* None

*(out)* CtrlModePtr

*Return value* Std\_Return-

*Available via* Eth.h

Type

[SWS\_Eth\_00047]{OBSOLETE} ⌈

[SWS\_Eth\_00277]{DRAFT} ⌈

[SWS\_Eth\_00048] ⌈

[SWS\_Eth\_00049] ⌈

[SWS\_Eth\_00050] ⌈

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

uint8 CtrlIdx,

Std\_ReturnType Eth\_GetControllerMode (

*Parameters (in)* CtrlIdx Index of the controller within the context of the Ethernet Driver

controller is disabled

controller is enabled

E\_OK: success

*Description* Obtains the communication state of the indexed controller

**Tags:**atp.Status=draft

The function shall read the current controller mode. ⌋()

ETH\_MODE\_DOWN: the Rx/Tx communication of the Ethernet

ETH\_MODE\_ACTIVE: the Rx/Tx communication of the Ethernet

E\_NOT\_OK: controller mode could not be obtained

Eth\_ModeType\* CtrlModePtr

*Syntax*

*Parameters* 

*Parameters* 

⌋()

⌋()

⌋()

47 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

error ETH\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.

*Parameters (in)* CtrlIdx Index of the controller within the context of the Ethernet Driver

*Parameters (out)* PhysAddrPtr Physical source address (MAC address) in network byte order.

*Description* Obtains the physical source address used by the indexed controller

The function shall read the source address used by the indexed controller. ⌋()

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

Eth\_Init was previously called. If the check fails, the function shall raise the

<span id="page-46-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

void Eth\_GetPhysAddr ( uint8 CtrlIdx, uint8\* PhysAddrPtr

⌋()

[SWS\_Eth\_00051] ⌈

**[SWS\_Eth\_00052]**⌈

*Syntax*

⌋()

**8.3.4 Eth\_GetPhysAddr**

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Available via* Eth.h

[SWS\_Eth\_00053] ⌈

[SWS\_Eth\_00054] ⌈

[SWS\_Eth\_00055] ⌈

[SWS\_Eth\_00056] ⌈

ETH\_E\_INV\_CTRL\_IDX. ⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Return value* void None

development error ETH\_E\_UNINIT. ⌋()

*Service Name* Eth\_GetPhysAddr

)

48 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

If development error detection is enabled: the function shall check the parameter

PhysAddrPtr for being valid. If the check fails, the function shall raise the

<span id="page-47-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

development error ETH\_E\_PARAM\_POINTER.⌋()

void Eth\_SetPhysAddr ( uint8 CtrlIdx,

const uint8\* PhysAddrPtr

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

address) in network byte order.

*Description* Sets the physical source address used by the indexed controller

The function shall update the source address used by the indexed controller. ⌋()

If development error detection is enabled: the function shall check that the service

Eth\_Init was previously called. If the check fails, the function shall raise the

Driver.

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

Pointer to memory containing the physical source address (MAC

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

[SWS\_Eth\_00139] ⌈

[SWS\_Eth\_00140] ⌈

[SWS\_Eth\_00141] ⌈

development error ETH\_E\_UNINIT. ⌋()

*Sync/Async* Synchronous

*Syntax*

**8.3.5 Eth\_SetPhysAddr**

*Service Name* Eth\_SetPhysAddr

)

PhysAddr Ptr

49 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

PhysAddrPtr for being valid. If the check fails, the function shall raise the

<span id="page-48-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

Std\_ReturnType Eth\_UpdatePhysAddrFilter (

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

Action Add or remove the address from the Ethernet controllers filter.

Ethernet Controller is not capable to do the filtering, the software has to do this.

address of the layer 2 Ethernet packet.

E\_OK: filter was successfully changed E\_NOT\_OK: filter could not be changed

*Description* Update the physical source address to/from the indexed controller filter. If the

Pointer to memory containing the physical destination address (MAC address) in network byte order. This is the multicast destination

development error ETH\_E\_PARAM\_POINTER.⌋()

uint8 CtrlIdx,

const uint8\* PhysAddrPtr, Eth\_FilterActionType Action

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

Driver

ETH\_E\_INV\_CTRL\_IDX. ⌋()

**8.3.6 Eth\_UpdatePhysAddrFilter**

*Service Name* Eth\_UpdatePhysAddrFilter

PhysAddr Ptr

Std\_- Return-Type

)

[SWS\_Eth\_00142] ⌈

[SWS\_Eth\_00143] ⌈

**[SWS\_Eth\_00152]**⌈

*[hex]* 0x12

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

⌋()

*(inout)* None

*(out)* None

*Available via* Eth.h

*(in)*

50 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

If the physical source address (MAC address) is set to FF:FF:FF: FF:FF:FF, this shall

If this API is used and the hardware does not support filtering, promiscuous mode

The function shall update the physical address receive filter of the indexed controller.

The Ethernet driver module will receive a frame when the destination Address match the PhyAddrPtr passed here. (e.g matching can be done via hash table or simple

Note: Underlying HW mechanism can be used if available. Otherwise the Ethernet

If the matching is positive, the upper layer shall be notified by calling RxIndication()

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled the function shall check the parameter

PhysAddrPtr for being valid. If the check fails, the function shall raise the

Caveat: The function requires previous controller initialization (Eth\_Init).⌋()

Eth\_Init was previously called. If the check fails, the function shall raise the

If the matching is negative, the frame shall be discarded. ⌋()

[SWS\_Eth\_00150] ⌈

[SWS\_Eth\_00245]⌈

pattern matching) ⌋()

[SWS\_Eth\_00246]⌈

[SWS\_Eth\_00164] ⌈

[SWS\_Eth\_00165] ⌈

[SWS\_Eth\_00166] ⌈

[SWS\_Eth\_00167] ⌈

[SWS\_Eth\_00144] ⌈

[SWS\_Eth\_00146] ⌈

[SWS\_Eth\_00147] ⌈

completely open the filter. ⌋()

shall be enabled during initialization. ⌋()

ETH\_E\_INV\_CTRL\_IDX. ⌋()

callback.

driver needs to do this by software.

development error ETH\_E\_UNINIT. ⌋()

development error ETH\_E\_PARAM\_POINTER.⌋()

⌋()

51 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

The function shall write the specified transceiver register through the MII according to

If the physical source address (MAC address) is set to 00:00:00: 00:00:00, this shall reduce the filter to the controllers unique unicast MAC address and end promiscuous

CtrlIdx Index of the controller within the context of the Ethernet

TrcvIdx Index of the transceiver on the MII (see [21] for details)

RegIdx Index of the transceiver register on the MII (see [21] for

RegVal Value to be written into the indexed register (see [21] for

E\_OK: Service accepted E\_NOT\_OK: Service denied

*Description* Configures a transceiver register or triggers a function offered by the receiver

The function shall write the specified transceiver register through the MII of the

Clause 22 [20] for the indexed controller. ⌋(SRS\_Eth\_00148)

Std\_ReturnType Eth\_WriteMii (

Driver

details)

details)

uint8 CtrlIdx, uint8 TrcvIdx, uint8 RegIdx, uint16 RegVal

<span id="page-50-0"></span>mode if it was turned on.⌋()

*Service Name* Eth\_WriteMii

)

**8.3.7 Eth\_WriteMii**

**[SWS\_Eth\_00058]**⌈

*Service ID [hex]* 0x05

*Parameters (in)*

*Parameters* 

⌋()

*(inout)* None

*Parameters (out)* None

*Available via* Eth.h

indexed controller. ⌋()

[SWS\_Eth\_00278]{DRAFT} ⌈

*Return value* Std\_Return-

[SWS\_Eth\_00059]{OBSOLETE} ⌈

Type

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Syntax*

52 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

CtrlIdx Index of the controller within the context of the Ethernet Driver

RegIdx Index of the transceiver register on the MII (see [21] for details)

TrcvIdx Index of the transceiver on the MII (see [21] for details)

If Clause 45 registers need to be writen via this access mechanism, the API shall use the register 13 and 14 to access them as explicitly specified by the annex 22D [20].

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

The function shall be pre compile time configurable On/Off by the configuration

<span id="page-51-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

Std\_ReturnType Eth\_ReadMii (

uint8 CtrlIdx, uint8 TrcvIdx, uint8 RegIdx, uint16\* RegValPtr

Eth\_Init was previously called. If the check fails, the function shall raise the

The function shall call EthTrcv\_WriteMiiIndication when the MII access

[SWS\_Eth\_00273]⌈

⌋(SRS\_Eth\_00148)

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

finished.⌋(SRS\_Eth\_00148)

ETH\_E\_INV\_CTRL\_IDX. ⌋()

parameter: EthCtrlEnableMii.⌋()

development error ETH\_E\_UNINIT. ⌋()

53 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Parameters (out)* RegValPtr Filled with the register content of the indexed register (see [21]

E\_OK: Service accepted E\_NOT\_OK: Service denied

for details)

The function shall read the specified transceiver register through the MII of the

Clause 22 [20] for the indexed controller. ⌋(SRS\_Eth\_00148)

The function shall read the specified transceiver register through the MII according to

If Clause 45 registers need to be read via this access mechanism, the API shall use the register 13 and 14 to access them as explicitly specified by the annex 22D [20].

The function shall call EthTrcv\_ReadMiiIndication when the MII access finished.⌋()

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter RegValPtr for being valid. If the check fails, the function shall raise the development

The function shall be pre compile time configurable On/Off by the configuration

Eth\_Init was previously called. If the check fails, the function shall raise the

*Parameters* 

⌋()

*(inout)* None

*Available via* Eth.h

indexed controller. ⌋()

[SWS\_Eth\_00274]⌈

⌋(SRS\_Eth\_00148)

[SWS\_Eth\_00242]⌈

[SWS\_Eth\_00066] ⌈

[SWS\_Eth\_00067] ⌈

[SWS\_Eth\_00068] ⌈

[SWS\_Eth\_00069] ⌈

ETH\_E\_INV\_CTRL\_IDX. ⌋()

development error ETH\_E\_UNINIT. ⌋()

error ETH\_E\_PARAM\_POINTER.⌋()

parameter: EthCtrlEnableMii. ⌋()

*Return value* Std\_Return-

[SWS\_Eth\_00065]{OBSOLETE} ⌈

[SWS\_Eth\_00279]{DRAFT} ⌈

Type

*Description* Reads a transceiver register

54 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

If development error detection is enabled: the function shall check that the service

development error ETH\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.

If dev development elopment error detection is enabled: the function shall check the

parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error ETH\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return

Eth\_Init was previously called. If the check fails, the function shall raise the

[SWS\_Eth\_00070] ⌈

**[SWS\_Eth\_00226]**⌈

*[hex]* 0x14

*(inout)* None

*Available via* Eth.h

⌋(SRS\_Eth\_00127)

[SWS\_Eth\_00227] ⌈

[SWS\_Eth\_00228] ⌈

[SWS\_Eth\_00229] ⌈

E\_NOT\_OK.⌋()

⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

**8.3.9 Eth\_GetCounterValues**

*Service Name* Eth\_GetCounterValues

)

uint8 CtrlIdx,

*Return value* Std\_ReturnType E\_OK: success

<span id="page-53-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

Std\_ReturnType Eth\_GetCounterValues (

*Parameters (in)* CtrlIdx Index of the controller within the context of the Ethernet Driver

*(out)* CounterPtr counter values according to IETF RFC 1757, RFC 1643 and

*Description* Reads a list with drop counter values of the corresponding controller. The meaning

E\_NOT\_OK: counter values read failure

RFC 2233.

of these values is described at Eth\_CounterType.

The function shall read a list of values from the indexed controller. ⌋()

Eth\_CounterType\* CounterPtr

55 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

If development error detection is enabled: the function shall check the parameter CounterPtr for being valid. If the check fails, the function shall raise the development error ETH\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.

The function Eth\_GetCounterValues shall be pre compile time configurable On/Off by

<span id="page-54-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

the configuration parameter: EthGetCounterValuesApi. ⌋()

[SWS\_Eth\_00230] ⌈

[SWS\_Eth\_00231] ⌈

[SWS\_Eth\_00232] ⌈

**8.3.10 Eth\_GetRxStats**

**[SWS\_Eth\_00233]**⌈

⌋()

56 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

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

[SWS\_Eth\_00236] ⌈

[SWS\_Eth\_00237] ⌈

⌋()

⌋()

*(inout)* None

*Return value* Std\_Return-

Type

*[hex]* 0x15

*Name* Eth\_GetRxStats

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Std\_ReturnType Eth\_GetRxStats (

*(in)* CtrlIdx Index of the controller within the context of the Ethernet Driver

*(out)* RxStats List of values according to IETF RFC 2819 (Remote Network

Pkts512to1023Octets 17. etherStatsPkts1024to1518Octets

The function shall read a list of values from the indexed controller according to [\[22\].](#page-10-4)

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

ETH\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋()

development error ETH\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.

Eth\_Init was previously called. If the check fails, the function shall raise the

E\_OK: success

Monitoring Management Information Base)

E\_NOT\_OK: drop counter could not be obtained

Returns the following list according to IETF RFC2819, where the maximal possible value shall denote an invalid value, e.g. if this counter is not available: 1. etherStats DropEvents 2. etherStatsOctets 3. etherStatsPkts 4. etherStatsBroadcastPkts 5. etherStatsMulticastPkts 6. etherStatsCrcAlignErrors 7. etherStatsUndersizePkts 8. etherStatsOversizePkts 9. etherStatsFragments 10. etherStatsJabbers 11. etherStats Collisions 12. etherStatsPkts64Octets 13. etherStatsPkts65to127Octets 14. ether StatsPkts128to255Octets 15. etherStatsPkts256to511Octets 16. etherStats

Eth\_RxStatsType\* RxStats

uint8 CtrlIdx,

57 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

If development error detection is enabled: the function shall check that the service

development error ETH\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.

Eth\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter RxStats for being valid. If the check fails, the function shall raise the development error ETH\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.

The function Eth\_GetRxStats shall be pre compile time configurable On/Off by the

*(in)* CtrlIdx Index of the controller within the context of the Ethernet Driver

E\_NOTOK: Tx-statistics could not be obtained

Returns the list of Transmission Statistics out of IETF RFC1213 defined with Eth\_Tx StatsType, where the maximal possible value shall denote an invalid value, e.g. this

*(out)* TxStats List of values to read statistic values for transmission.

Std\_ReturnType Eth\_GetTxStats (

Eth\_TxStatsType\* TxStats

⌋()

[SWS\_Eth\_00238] ⌈

<span id="page-56-0"></span>**8.3.11 Eth\_GetTxStats**

*Service Name* Eth\_GetTxStats

)

**[SWS\_Eth\_91005]**⌈

*[hex]* 0x1c

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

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

configuration parameter: EthGetRxStatsApi. ⌋()

uint8 CtrlIdx,

*Return value* Std\_ReturnType E\_OK: success,

counter is not available.

⌋(SRS\_BSW\_00101, SRS\_BSW\_00416)

58 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter TxStats for being valid. If the check fails, the function shall raise the development error ETH\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.⌋

The function Eth\_GetTxStats shall be pre compile time configurable On/Off by the

configuration parameter: EthGetTxStatsApi.⌋(SRS\_Eth\_00053)

ETH\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋

[SWS\_Eth\_00249]⌈

[SWS\_Eth\_00250]⌈

[SWS\_Eth\_00251]⌈

**[SWS\_Eth\_91006]**⌈

(SRS\_BSW\_00323, SRS\_BSW\_00369)

(SRS\_BSW\_00323, SRS\_BSW\_00369)

<span id="page-57-0"></span>**8.3.12 Eth\_GetTxErrorCounterValues**

59 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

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

[SWS\_Eth\_00254]⌈

*[hex]* 0x1d

*Name* Eth\_GetTxErrorCounterValues

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

uint8 CtrlIdx,

*Return value* Std\_ReturnType E\_OK: success,

⌋(SRS\_BSW\_00101, SRS\_BSW\_00416)

(SRS\_BSW\_00323, SRS\_BSW\_00369)

(SRS\_BSW\_00323, SRS\_BSW\_00369)

Std\_ReturnType Eth\_GetTxErrorCounterValues (

*(in)* CtrlIdx Index of the controller within the context of the Ethernet Driver

*(out)* TxErrorCounterValues List of values to read statistic error counter values for transmission.

shall denote an invalid value, e.g. this counter is not available.

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter TxStats for being valid. If the check fails, the function shall raise the development error ETH\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.⌋

ETH\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋

development error ETH\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.

Eth\_Init was previously called. If the check fails, the function shall raise the

E\_NOTOK: Tx-statistics could not be obtained

Returns the list of Transmission Error Counters out of IETF RFC1213 and RFC1643 defined with Eth\_TxErrorCounterValuesType, where the maximal possible value

Eth\_TxErrorCounterValuesType\* TxErrorCounterValues

60 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

If development error detection is enabled: the function shall check that the service

Eth\_Init was previously called. If the check fails, the function shall raise the

The function Eth\_GetTxErrorCounterValues shall be pre compile time configurable

On/Off by the configuration parameter: EthGetTxErrorCounterValuesApi.⌋

Std\_ReturnType Eth\_GetCurrentTime (

*(in)* CtrlIdx Index of the addresses ETH controller.

timeStampPtr current time stamp

than an the remaining bits will be filled with 0.

*Return value* Std\_ReturnType E\_OK: successful

timeQualPtr quality of HW time stamp, e.g. based on current drift

Returns a time value out of the HW registers according to the capability of the HW. Is the HW resolution is lower than the Eth\_TimeStampType resolution resp. range,

Important Note: Eth\_GetCurrentTime may be called within an exclusive area.

E\_NOT\_OK: failed

Eth\_TimeStampQualType\* timeQualPtr, Eth\_TimeStampType\* timeStampPtr

[SWS\_Eth\_00255]⌈

(SRS\_Eth\_00053)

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

[SWS\_Eth\_00183] ⌈

development error ETH\_E\_UNINIT. ⌋()

*(out)*

⌋()

*(inout)* None

<span id="page-59-0"></span>**8.3.13 Eth\_GetCurrentTime**

*Service Name* Eth\_GetCurrentTime

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

uint8 CtrlIdx,

61 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

BufIdx Index of the message buffer, where Application expects egress time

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

ETH\_E\_INV\_CTRL\_IDX. ⌋()

parameter: EthGlobalTimeSupport. ⌋()

[SWS\_Eth\_00184] ⌈

[SWS\_Eth\_00210] ⌈

[SWS\_Eth\_00185] ⌈

[SWS\_Eth\_00262] ⌈

**[SWS\_Eth\_00186]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x17

happen in another partition.

<span id="page-60-0"></span>providing an Eth satellite.⌋()

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**8.3.14 Eth\_EnableEgressTimeStamp**

*Name* Eth\_EnableEgressTimeStamp

uint8 CtrlIdx,

Eth\_BufIdxType BufIdx

stamping

Activates egress time stamping on a dedicated message object. Some HW does store once the egress time stamp marker and some HW needs it always before transmission. There will be no "disable" functionality, due to the fact, that the

message type is always "time stamped" by network design.

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

The function shall be pre compile time configurable On/Off by the configuration

<span id="page-61-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

Eth\_Init was previously called. If the check fails, the function shall raise the

62 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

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

63 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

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

64 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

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

<span id="page-63-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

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

65 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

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

<span id="page-64-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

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

66 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

The function shall provide a transmit buffer resource. The Ethernet Driver shall lock the buffer until it receives a subsequent call of Eth\_Transmit service with the buffer

All locked transmit buffers shall be released if the controller is disabled via

All locked transmit buffers shall be released if the Rx/Tx communication of the

length, the buffer shall not be locked but return the available length and

If a buffer requested with Eth\_ProvideTxBuffer that is larger than the available buffer

If all available buffers are in use the component shall return BUFREQ\_E\_BUSY. ⌋()

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter BufIdxPtr for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter BufPtr for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter LenBytePtr for being valid. If the check fails, the function shall raise the development

error ETH\_E\_PARAM\_POINTER and return BUFREQ\_E\_NOT\_OK.⌋()

error ETH\_E\_PARAM\_POINTER and return BUFREQ\_E\_NOT\_OK.⌋()

Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

ETH\_E\_PARAM\_POINTER and return BUFREQ\_E\_NOT\_OK.⌋()

Eth\_Init was previously called. If the check fails, the function shall raise the development error ETH\_E\_UNINIT and return BUFREQ\_E\_NOT\_OK.⌋()

ETH\_E\_INV\_CTRL\_IDX and return BUFREQ\_E\_NOT\_OK. ⌋()

indexed controller is disabled via Eth\_SetControllerMode. ⌋()

[SWS\_Eth\_00078] ⌈

index returned in the BufIdxPtr parameter. ⌋()

[SWS\_Eth\_00137]{OBSOLETE} ⌈

Eth\_SetControllerMode. ⌋()

[SWS\_Eth\_00079] ⌈

BUFREQ\_E\_OVFL. ⌋()

[SWS\_Eth\_00080] ⌈

[SWS\_Eth\_00081] ⌈

[SWS\_Eth\_00082] ⌈

[SWS\_Eth\_00083] ⌈

[SWS\_Eth\_00084] ⌈

[SWS\_Eth\_00085] ⌈

[SWS\_Eth\_00086] ⌈

[SWS\_Eth\_00280]{DRAFT} ⌈

67 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

The function shall build the Ethernet header with the given physical target address (MAC address) and trigger the transmission of a previously filled transmit buffer. ⌋()

After transmission, the driver needs to release the allocated buffer. It is up to the implementation when the actual buffer release shall occur, e.g. within the context of

<span id="page-66-0"></span>**8.3.18 Eth\_Transmit**

**[SWS\_Eth\_00087]**⌈

*Service ID [hex]* 0xA

*Parameters (in)*

*Parameters* 

⌋()

*(inout)* None

*Parameters (out)* None

*Available via* Eth.h

[SWS\_Eth\_00088] ⌈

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

order

BufIdx Index of the buffer resource

TxConfirmation Activates transmission confirmation

E\_OK: success

CtrlIdx Index of the controller within the context of the Ethernet

PhysAddrPtr Physical target address (MAC address) in network byte

E\_NOT\_OK: transmission failed

uint8 CtrlIdx,

uint16 LenByte,

68 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

the Eth\_TxConfirmation, the Eth\_MainFunction, or during the next

indexed controller is disabled via Eth\_SetControllerMode. ⌋()

All pending transmit buffers shall be released if the controller is disabled via

All pending transmit buffers shall be released if the Rx/Tx communication of the

If development error detection is enabled: the function shall check that the service

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter BufIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails, the function shall raise the development error ETH\_E\_INV\_MODE otherwise (if DET is disabled) return

<span id="page-67-0"></span>Caveat: The function requires previous buffer request (Eth\_ProvideTxBuffer). ⌋()

development error ETH\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

ETH\_E\_INV\_CTRL\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.⌋()

ETH\_E\_INV\_PARAM otherwise (if DET is disabled) return E\_NOT\_OK.⌋()

PhysAddrPtr for being valid. If the check fails, the function shall raise the

development error ETH\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.

Eth\_Init was previously called. If the check fails, the function shall raise the

Eth\_ProvideTxBuffer.

[SWS\_Eth\_00090] ⌈

[SWS\_Eth\_00091] ⌈

[SWS\_Eth\_00092] ⌈

[SWS\_Eth\_00093] ⌈

[SWS\_Eth\_00129] ⌈

[SWS\_Eth\_00094] ⌈

**8.3.19 Eth\_Receive**

**[SWS\_Eth\_00095]**⌈

E\_NOT\_OK.⌋()

E\_NOT\_OK. ⌋()

⌋()

[SWS\_Eth\_00138]{OBSOLETE} ⌈

Eth\_SetControllerMode. ⌋()

[SWS\_Eth\_00281]{DRAFT} ⌈

69 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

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

70 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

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

<span id="page-69-0"></span>Caveat: The function requires previous controller initialization (Eth\_Init). ⌋()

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

71 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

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

<span id="page-70-1"></span>development error ETH\_E\_PARAM\_POINTER.⌋()

The Ethernet Driver does not provide any callback functions.

<span id="page-70-0"></span>Caveat: The function requires previous initialization (Eth\_Init). ⌋()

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

72 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

This chapter defines all interfaces required to fulfill the core functionality of the

<span id="page-71-0"></span>**8.5 Scheduled functions**

<span id="page-71-1"></span>**8.5.1 Eth\_MainFunction**

*Name* Eth\_MainFunction

)

void

void Eth\_MainFunction (

*Description* The function checks for controller errors and lost frames. Used for polling state

The function shall check for lost frames. If the check fails, the function shall raise the

The function shall check for controller errors (e.g. CRC errors). If the check fails, the function shall raise the extended production error event as defined in section [7.2.2](#page-22-2)

Used for polling state changes. Calls EthIf\_CtrlModeIndication when the controller

extended production error event ETH\_E\_RX\_FRAMES\_LOST. ⌋()

[Extended Production](#page-22-5) Errors (e.g. ETH\_E\_CRC). ⌋()

<span id="page-71-3"></span>This chapter lists all interfaces required from other modules.

changes. Calls EthIf\_CtrlModeIndication when the controller mode changed.

**[SWS\_Eth\_00171]**⌈

*[hex]* 0x20

[SWS\_Eth\_00169] ⌈

[SWS\_Eth\_00172] ⌈

[SWS\_Eth\_00240] ⌈

<span id="page-71-2"></span>mode changed. ⌋()

module.

**[SWS\_Eth\_00119]**⌈

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

*Available via* SchM\_Eth.h

*Service* 

*Syntax*

⌋()

*Service ID* 

Called by SW-Cs or BSW modules to report monitor status

Type} == STANDARD\_REPORTING)

M\_<Mip>.h Invokes the SchM\_Exit function to exit an exclusive area.

This chapter defines all interfaces required to fulfill an optional functionality of the

trigger functions.

Indication EthIf.h Handles a received frame received by the indexed controller

Confirmation EthIf.h Confirms frame transmission by the indexed controller

area.

information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/DemConfigSet/DemEventParameter/DemEventReporting

Called asynchronously when mode has been read out. Triggered by previous Eth\_SetControllerMode call. Can directly be called within the

Invokes the SchM\_Enter function to enter a module local exclusive

73 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*API Function Header* 

EventStatus Dem.h

EthIf.h

Sch M\_<Mip>.h

Sch

**8.6.2 Optional Interfaces**

**[SWS\_Eth\_00120]**⌈

Dem\_Set-

EthIf\_Ctrl-Mode-Indication

EthIf\_Rx-

EthIf\_Tx-

Eth

Eth

<span id="page-72-0"></span>⌋()

module.

SchM\_Enter\_-

SchM\_Exit\_-

*File Description*

Indication for a finished receive process for a specific Ethernet frame, which results in providing the management information retrieved during

Function inspects the Ethernet frame passed by the data pointer for management information and stores it for later use in EthSwt\_EthRx

Eth.h Modifies the buffer length to be able to insert management information.

Eth.h Indication for a finished transmit process for a specific Ethernet frame.

Eth.h Function inserts management information into the Ethernet frame.

Prepares the Ethernet frame for common Ethernet communication (frame shall be handled by switch according to the common address resolution behavior) and stores the information for processing of Eth

74 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**Don't care:** reentrancy of interface not relevant for this module (in general it is in this

*API Function Header* 

Det\_Report-

EthSwt\_EthRx-Finished-Indication

EthSwt\_EthRx-ProcessFrame

EthSwt\_EthTx-AdaptBuffer-Length

EthSwt\_EthTx-Finished-Indication

EthSwt\_EthTx-PrepareFrame

EthSwt\_EthTx-ProcessFrame

<span id="page-73-0"></span>⌋()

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

75 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

<span id="page-74-0"></span>**9 Sequence diagrams**

Ethernet Interface.

The usage of the Ethernet Driver is depicted in the sequence diagrams of the

76 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

<span id="page-75-0"></span>**10 Configuration specification**

comprehension.

Ethernet Driver.

.

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter 10.1 in the specification to guarantee

Chapter 10.2 specifies the structure (containers) and the parameters of the module

Chapter 10.3 specifies published information of the module Ethernet Driver.

containers. In order to support the specification Chapter 10.1 describes

77 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Description* This container contains the configuration parameters and sub containers of

<span id="page-76-0"></span>**10.1 Containers and configuration parameters**

are not supported by the implementation.⌋()

*SWS Item* **ECUC\_Eth\_00038 :** 

control) has to be done by the upper layer modules.⌋()

*Container Name Multiplicity Scope / Dependency* 

[SWS\_Eth\_00257] ⌈

[SWS\_Eth\_00258] ⌈

<span id="page-76-1"></span>**10.1.1 Eth**

*Included Containers* 

*Module Name Eth*

*Post-Build Variant Support* true

<span id="page-76-2"></span>**10.1.2 EthConfigSet**

*Parent Container* Eth

*Configuration Parameters* 

*Included Containers* 

*SWS Item* **ECUC\_Eth\_00015 :**  *Container Name* EthConfigSet

meanings of the parameters describe Chapters [7](#page-14-0) and Chapter [8.](#page-26-0)

The following chapters summarize all configuration parameters. The detailed

The Ethernet Driver module shall reject configurations with partition mappings which

If the driver manages several Ethernet controllers and if a subset of these controllers share peripheral resources or are somehow coupled (E.g. Communication control

independent controllers to the upper layers. The coordination (E.g. Communication

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

EthConfigSet 1 This container contains the configuration parameters and sub

EthGeneral 1 General configuration of Ethernet Driver module

the AUTOSAR Eth module.

*Container Name Multiplicity Scope / Dependency* 

containers of the AUTOSAR Eth module.

can only be done globally for all controllers), Ethernet driver shall emulate

*Module Description* Configuration of the Eth (Ethernet Driver) module.

78 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

<span id="page-77-0"></span>EthCtrlConfig 1..\* Configuration of the individual controller

**10.1.3 EthCtrlConfig**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Eth\_00006 :**  *Container Name* EthCtrlConfig *Parent Container* EthConfigSet

*SWS Item* **ECUC\_Eth\_00071 :** 

*Type* EcucBooleanParamDef

*Parent Container* EthCtrlConfig

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* EthCtrlConfig

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eth\_00011 :** 

*SWS Item* **ECUC\_Eth\_00010 :**  *Name* EthCtrlEnableRxInterrupt

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Eth\_00012 :**  *Name* EthCtrlEnableMii *Parent Container* EthCtrlConfig

*Type* EcucBooleanParamDef

*Name* EthCtrlConfigSwBufferHandling

*Description* Configuration of the individual controller

*Description* Enables / Disables SW buffer management **Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

access

*Description* Enables / Disables receive interrupt

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Enables / Disables Media Independent Interface (MII) for transceiver

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

79 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

POST-BUILD

POST-BUILD

*Name* EthCtrlEnableTxInterrupt

*Type* EcucBooleanParamDef

*Description* Enables / Disables transmit interrupt

*Value Configuration Class Pre-compile time* X All Variants

*Description* Specifies the instance ID of the configured controller.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

ETH\_MAC\_LAYER\_SPEED\_10G -- ETH\_MAC\_LAYER\_SPEED\_10M -- ETH\_MAC\_LAYER\_SPEED\_1G -- ETH\_MAC\_LAYER\_SPEED\_2500M --

*Post-build time* --

*Post-build time* --

*Parent Container* EthCtrlConfig

*Scope / Dependency* scope: local

*Name* EthCtrlIdx *Parent Container* EthCtrlConfig

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Eth\_00063 :**  *Name* EthCtrlMacLayerSpeed

*Type* EcucEnumerationParamDef

scope: ECU

*Description* Defines the MAC layer subtype of a switch port

*SWS Item* **ECUC\_Eth\_00062 :**  *Name* EthCtrlMacLayerSubType

*Parent Container* EthCtrlConfig

*Description* Defines the baud rate of the MAC layer.

*Range* ETH\_MAC\_LAYER\_SPEED\_100M --

*Parent Container* EthCtrlConfig

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true

*Post-Build Variant Value* true

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Multiplicity* 1

*SWS Item* **ECUC\_Eth\_00007 :** 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

80 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Description* Specifies the unique 48-bit physical address (MAC address) of the controller in network byte order.

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true

*Post-Build Variant Value* true

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Type* EcucEnumerationParamDef

scope: ECU

*SWS Item* **ECUC\_Eth\_00039 :**  *Name* EthCtrlMacLayerType

*Type* EcucEnumerationParamDef

scope: ECU

*SWS Item* **ECUC\_Eth\_00020 :**  *Name* EthCtrlPhyAddress *Parent Container* EthCtrlConfig

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* 17 *minLength* 17 *regularExpression* --

*Parent Container* EthCtrlConfig

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Range* REDUCED --

REVERSED -- SERIAL -- STANDARD -- UNIVERSAL\_SERIAL --

*Post-build time* --

*Post-build time* --

*Description* Defines the MAC layer type of the ethernet controller.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

*Range* ETH\_MAC\_LAYER\_TYPE\_XGMII MAC layer interface (data) bandwith class

POST-BUILD

POST-BUILD

1Gbit/s (e.g. GMII, RGMII, SGMII,

10-100Mbit/s (e.g. RMII, RvMII, SMII,

RvGMII, USGMII)

ETH\_MAC\_LAYER\_TYPE\_XMII MAC layer interface (data) bandwith class

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Regular Expression: [0-9a-fA-F]{2}[[:-][0-9a-fA-F]{2}]{5}

RvMII) ETH\_MAC\_LAYER\_TYPE\_XXGMII MAC layer interface (data) bandwith class 10Gbit/s

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

partition referenced is a subset of the ECUC partitions where the Ethernet

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-specific error

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

driver is mapped to.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

ECUC partitions referenced by EthEcucPartitionRef.⌋()

*Description* Maps the Ethernet controller to zero or one ECUC partitions. The ECUC

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

EthCtrlConfigEgress 1 Configuration of one Ethernet controler egress behavior. EthCtrlConfigIngress 1 Configuration of one Ethernet controler ingress behavior.

references.

The ECUC partitions referenced by EthCtrlEcucPartitionRef shall be a subset of the

EthCtrlConfig, EthTrcvConfig and EthSwtConfig (if existent in configuration) of one

communication channel shall all reference the same ECUC partition ⌋().

81 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Post-Build Variant* 

*Class* 

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* EthCtrlConfig

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

EthDemEventParameterRefs 0..1

*Post-Build Variant* 

*Included Containers* 

[SWS\_Eth\_00260] ⌈

[SWS\_Eth\_00261] ⌈

[SWS\_Eth\_CONSTR\_00001]⌈

*Class* 

*SWS Item* **ECUC\_Eth\_00065 :**  *Name* EthCtrlEcucPartitionRef

*Type* Reference to [ EcucPartition ]

82 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

If EthCtrlEcucPartitionRef references one or more ECUC partitions,

ECUC partitions as well.⌋()

EthCtrlEcucPartitionRef shall have a multiplicity of one and reference one of these

83 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

+destination

+destination

+destination

+destination

+destination

+destination

+destination

+destination

+destination

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference

+destination

Eth: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

EthCtrlConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthConfigSet: EcucParamConfContainerDef

+container

+subContainer

EthCtrlIdx: EcucIntegerParamDef min = 0 max = 255 symbolicNameValue = true

EthCtrlEnableTxInterrupt: EcucBooleanParamDef

EthCtrlEnableMii: EcucBooleanParamDef

EthCtrlMacLayerType: EcucEnumerationParamDef

EthCtrlMacLayerSubType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthCtrlMacLayerSpeed: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthCtrlConfigIngress: EcucParamConfContainerDef

+subContainer

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

EthDemEventParameterRefs: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

EthCtrlEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

+subContainer

EthCtrlConfigSwBufferHandling: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

EthCtrlEnableRxInterrupt: EcucBooleanParamDef

EthCtrlPhyAddress: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1 maxLength = 17 minLength = 17

EthCtrlConfigEgress: EcucParamConfContainerDef

> ETH\_E\_ACCESS: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+reference

+literal

+literal

+literal

+reference

+reference

+reference

+reference

+reference

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+subContainer

+parameter

+parameter

+literal

ETH\_MAC\_LAYER\_TYPE\_XXGMII: EcucEnumerationLiteralDef ETH\_MAC\_LAYER\_TYPE\_XGMII: EcucEnumerationLiteralDef ETH\_MAC\_LAYER\_TYPE\_XMII: EcucEnumerationLiteralDef

> STANDARD: EcucEnumerationLiteralDef

REVERSED: EcucEnumerationLiteralDef

UNIVERSAL\_SERIAL: EcucEnumerationLiteralDef

ETH\_MAC\_LAYER\_SPEED\_10M: EcucEnumerationLiteralDef ETH\_MAC\_LAYER\_SPEED\_100M: EcucEnumerationLiteralDef

+literal

+literal

ETH\_MAC\_LAYER\_SPEED\_1G: EcucEnumerationLiteralDef ETH\_MAC\_LAYER\_SPEED\_10G: EcucEnumerationLiteralDef

ETH\_MAC\_LAYER\_SPEED\_2500M: EcucEnumerationLiteralDef

ETH\_E\_RX\_FRAMES\_LOST: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true ETH\_E\_CRC: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true ETH\_E\_UNDERSIZEFRAME: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true ETH\_E\_OVERSIZEFRAME: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true ETH\_E\_ALIGNMENT: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true ETH\_E\_SINGLECOLLISION: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true ETH\_E\_MULTIPLECOLLISION: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true ETH\_E\_LATECOLLISION: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

REDUCED: EcucEnumerationLiteralDef

SERIAL: EcucEnumerationLiteralDef

84 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

<span id="page-83-0"></span>**10.1.4 EthCtrlConfigEgress**

*Parent Container* EthCtrlConfig

*Scope / Dependency* scope: local

*Configuration Parameters* 

*Multiplicity* 1

*Included Containers* 

*SWS Item* **ECUC\_Eth\_00046 :**  *Container Name* EthCtrlConfigEgress

*SWS Item* **ECUC\_Eth\_00052 :** 

*Parent Container* EthCtrlConfigEgress

*Name* EthCtrlConfigEgressLastSchedulerRef

*Type* Reference to [ EthCtrlConfigScheduler ] *Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

EthCtrlConfigEgressFifo 0..\* Represents a Fifo at the egress side. EthCtrlConfigScheduler 1..\* Represents a Scheduler on the egress side. EthCtrlConfigShaper 0..\* Represents a Shaper an the egress side.

*Description* Configuration of one Ethernet controler egress behavior.

*Description* Reference to the scheduler which is the last in the egress structure.

*Link time* -- *Post-build time* --

EthCtrlConfigSchedulerPredecessorOrder: EcucIntegerParamDef

+reference

+parameter

EthCtrlConfigSchedulerPredecessorRef: EcucChoiceReferenceDef

85 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

EthCtrlConfigEgressFifoPriorityAssignment: EcucIntegerParamDef

EthCtrlConfigEgressFifoBufLenByte: EcucIntegerParamDef

EthCtrlConfigEgressFifoBufTotal: EcucIntegerParamDef

EthCtrlConfigEgressFifoIdx: EcucIntegerParamDef

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65535

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

min = 0 max = 65535

+parameter

+parameter

+destination

+parameter

+parameter

min = 0 max = 255

EthCtrlConfigShaperPredecessorFifoRef: EcucReferenceDef

EthCtrlConfigEgressFifo: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

EthCtrlConfigEgressLastSchedulerRef: EcucReferenceDef

upperMultiplicity = \* EthCtrlConfigSchedulerPredecessor:

+parameter

+reference

+parameter

+parameter

+parameter

+subContainer

+destination

+destination

EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthCtrlConfigShaperIdleSlope: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthCtrlConfigShaperSendSlope: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1 EthCtrlConfigShaperMaxCredit: EcucIntegerParamDef lowerMultiplicity = 1 upperMultiplicity = 1 EthCtrlConfigShaperMinCredit: EcucIntegerParamDef lowerMultiplicity = 1 upperMultiplicity = 1

EthCtrlConfigScheduler: EcucParamConfContainerDef lowerMultiplicity = 1

+destination

+subContainer

+reference

+subContainer

+subContainer

<span id="page-84-0"></span>**10.1.5 EthCtrlConfigEgressFifo**

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*SWS Item* **ECUC\_Eth\_00047 :**  *Container Name* EthCtrlConfigEgressFifo *Parent Container* EthCtrlConfigEgress

*Description* Represents a Fifo at the egress side.

EthCtrlConfigShaper: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthCtrlConfigEgress: EcucParamConfContainerDef

86 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*SWS Item* **ECUC\_Eth\_00051 :** 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Multiplicity* 0..\*

*Range* 0 .. 7 *Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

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

*Parent Container* EthCtrlConfigEgressFifo

*Type* EcucIntegerParamDef

*Name* EthCtrlConfigEgressFifoBufLenByte

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Length of Fifo elements in bytes.

*Post-build time* X VARIANT-POST-BUILD

1..\* Defines an ordered list of predecessors for this

scheduler.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Scope / Dependency* scope: local

<span id="page-86-0"></span>**10.1.6 EthCtrlConfigScheduler**

*SWS Item* **ECUC\_Eth\_00053 :**  *Container Name* EthCtrlConfigScheduler *Parent Container* EthCtrlConfigEgress

*Description* Represents a Scheduler on the egress side.

*Container Name Multiplicity Scope / Dependency* 

<span id="page-86-1"></span>**10.1.7 EthCtrlConfigSchedulerPredecessor**

*Container Name* EthCtrlConfigSchedulerPredecessor

*Name* EthCtrlConfigSchedulerPredecessorOrder *Parent Container* EthCtrlConfigSchedulerPredecessor

*Name* EthCtrlConfigSchedulerPredecessorRef *Parent Container* EthCtrlConfigSchedulerPredecessor

*Description* Choice reference to the scheduler predecessor.

*Description* Defines the order of the scheduler predecessors.

18446744073709551615

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Defines an ordered list of predecessors for this scheduler.

*SWS Item* **ECUC\_Eth\_00054 :** 

*SWS Item* **ECUC\_Eth\_00055 :** 

*Type* EcucIntegerParamDef

*Parent Container* EthCtrlConfigScheduler

*No Included Containers* 

*Configuration Parameters* 

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eth\_00056 :** 

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

EthCtrlConfigSchedulerPredecesso

*Included Containers*

r

87 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

88 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Description* Minimum amount of credits in bytes that can be accumulated for a queue.

*Type* Choice reference to [ EthCtrlConfigEgressFifo , EthCtrlConfigScheduler ,

EthCtrlConfigShaper ] *Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

<span id="page-87-0"></span>**10.1.8 EthCtrlConfigShaper**

*SWS Item* **ECUC\_Eth\_00057 :**  *Container Name* EthCtrlConfigShaper *Parent Container* EthCtrlConfigEgress

*SWS Item* **ECUC\_Eth\_00058 :** 

*Parent Container* EthCtrlConfigShaper

*Type* EcucIntegerParamDef

*Name* EthCtrlConfigShaperIdleSlope

*Description* Represents a Shaper an the egress side.

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Range* 0 ..

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eth\_00069 :** 

*Parent Container* EthCtrlConfigShaper

*Type* EcucIntegerParamDef

*Name* EthCtrlConfigShaperMaxCredit

**Tags:**

atp.Status=draft

18446744073709551615

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eth\_00070 :** 

*Parent Container* EthCtrlConfigShaper

*Name* EthCtrlConfigShaperMinCredit

*Default value* -- *Post-Build Variant Value* true

*Link time* -- *Post-build time* --

*Description* Defines the increase of credit in bits per second for the AVB shaper.

18446744073709551615

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Maximum amount of credits in bytes that can be accumulated for a queue.

89 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**Tags:**

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Range* 0 ..

*Multiplicity* 0..1

*Range* 0 ..

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eth\_00059 :** 

*Parent Container* EthCtrlConfigShaper

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*No Included Containers* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eth\_00068 :** 

*Parent Container* EthCtrlConfigShaper

*Type* EcucIntegerParamDef

*Name* EthCtrlConfigShaperSendSlope

**Tags:**

atp.Status=draft

*Name* EthCtrlConfigShaperPredecessorFifoRef

*Type* Reference to [ EthCtrlConfigEgressFifo ] *Value Configuration Class Pre-compile time* X All Variants

18446744073709551615

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the fifo which is the predecessor for this shaper.

*Link time* -- *Post-build time* --

*Default value* -- *Post-Build Variant Value* true

atp.Status=draft

18446744073709551615

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Rate of credits consumed in kilobits per second during transmission.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

EthCtrlConfigIngressFifoIdx: EcucIntegerParamDef

EthCtrlConfigIngressFifoBufLenByte: EcucIntegerParamDef

EthCtrlConfigIngressFifoBufTotal: EcucIntegerParamDef

symbolicNameValue = true

EthCtrlConfigIngressFifoPriorityAssignment: EcucIntegerParamDef

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65535

min = 0 max = 65535

+parameter

+parameter

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

+parameter

+parameter

min = 0 max = 255

90 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

EthCtrlConfigIngress: EcucParamConfContainerDef

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eth\_00044 :** 

*Description* Fifo buffer count.

*Range* 0 .. 65535

*Parent Container* EthCtrlConfigIngressFifo

*Type* EcucIntegerParamDef

*Name* EthCtrlConfigIngressFifoBufTotal

+subContainer

<span id="page-89-0"></span>**10.1.9 EthCtrlConfigIngressFifo**

*SWS Item* **ECUC\_Eth\_00041 :**  *Container Name* EthCtrlConfigIngressFifo *Parent Container* EthCtrlConfigIngress

*SWS Item* **ECUC\_Eth\_00045 :** 

*Parent Container* EthCtrlConfigIngressFifo

*Type* EcucIntegerParamDef

*Description* Represents a Fifo at the ingress side.

*Name* EthCtrlConfigIngressFifoBufLenByte

*Description* Length of Fifo elements in bytes.

EthCtrlConfigIngressFifo: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

91 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

specific error references.

error occurs. The EventId is taken from the referenced

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Multiplicity* 0..\*

*Range* 0 .. 7 *Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

<span id="page-90-0"></span>**10.1.10 EthDemEventParameterRefs**

*SWS Item* **ECUC\_Eth\_00016 :** 

*Parent Container* EthCtrlConfig

*Container Name* EthDemEventParameterRefs

*No Included Containers* 

*Description* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Eth\_00042 :** 

*Parent Container* EthCtrlConfigIngressFifo

*Type* EcucIntegerParamDef

*Name* EthCtrlConfigIngressFifoPriorityAssignment

*Description* Message ingress prority assignment.

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eth\_00043 :**  *Name* EthCtrlConfigIngressFifoIdx *Parent Container* EthCtrlConfigIngressFifo *Description* Ingress Fifo index.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

92 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Configuration Parameters* 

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

*SWS Item* **ECUC\_Eth\_00017 :**  *Name* ETH\_E\_ACCESS

*Parent Container* EthDemEventParameterRefs

*Description* Reference to the DemEventParameter which shall be issued when the error "Controller access failed" has occured.

> *Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Type* Symbolic name reference to [ DemEventParameter ]

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the DemEventParameter which shall be issued when the

error "CRC Failure" has occured.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the DemEventParameter which shall be issued when the error "Alignment Error" has occured.

93 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*SWS Item* **ECUC\_Eth\_00029 :**  *Name* ETH\_E\_LATECOLLISION *Parent Container* EthDemEventParameterRefs

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eth\_00021 :** 

*Name* ETH\_E\_RX\_FRAMES\_LOST

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Eth\_00025 :**  *Name* ETH\_E\_OVERSIZEFRAME *Parent Container* EthDemEventParameterRefs

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Eth\_00028 :** 

*Name* ETH\_E\_MULTIPLECOLLISION *Parent Container* EthDemEventParameterRefs

*Post-Build Variant* 

*Class* 

*Description* Reference to the DemEventParameter which shall be issued when the error "Late Collisions" has occured.

> *Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Type* Symbolic name reference to [ DemEventParameter ]

*Type* Symbolic name reference to [ DemEventParameter ]

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the DemEventParameter which shall be issued when the error "Oversized Frame" has occured.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the DemEventParameter which shall be issued when the error "Multiple Collisions" has occured.

94 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Parent Container* EthDemEventParameterRefs

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Eth\_00024 :** 

*Name* ETH\_E\_UNDERSIZEFRAME *Parent Container* EthDemEventParameterRefs

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Eth\_00027 :** 

*Name* ETH\_E\_SINGLECOLLISION *Parent Container* EthDemEventParameterRefs

*Post-Build Variant* 

*Class* 

*Description* Reference to the DemEventParameter which shall be issued when the error "receive frames lost" has occured.

> *Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Type* Symbolic name reference to [ DemEventParameter ]

*Type* Symbolic name reference to [ DemEventParameter ]

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the DemEventParameter which shall be issued when the error "Undersized Frame" has occured.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the DemEventParameter which shall be issued when the error "Single Collisions" has occured.

95 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Link time* -- *Post-build time* --

<span id="page-94-0"></span>**10.1.11 EthGeneral**

*Parent Container* Eth

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Eth\_00035 :**  *Name* EthGetCounterValuesApi

*Type* EcucBooleanParamDef

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eth\_00066 :**  *Name* EthEnablePLCA *Parent Container* EthGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Eth\_00001 :** 

*SWS Item* **ECUC\_Eth\_00003 :**  *Name* EthDevErrorDetect

*Type* EcucBooleanParamDef

*Description* General configuration of Ethernet Driver module

*Value Configuration Class Pre-compile time* X All Variants

TRUE: PLCA enabled FALSE: PLCA disabled

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables Eth\_GetCounterValues API.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

ETH\_MAC\_LAYER\_SPEED\_10M.

**Tags:**

*Description* Switches the development error detection and notification on or off.

*Link time* -- *Post-build time* --

*Description* Enables the transmission with PLCA (Physical Layer Collision Avoidance)

dependency: This parameter is relevant in case that EthCtrlMacLayerType

= ETH\_MAC\_LAYER\_TYPE\_XMII AND EthCtrlMacLayerSpeed =

true: detection and notification is enabled.

false: detection and notification is disabled.

*Container Name* EthGeneral

*Parent Container* EthGeneral

96 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Description* Specifies the InstanceId of this module instance. If only one instance is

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

*Scope / Dependency* scope: local

*Name* EthIndex *Parent Container* EthGeneral

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 1

*SWS Item* **ECUC\_Eth\_00018 :** 

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Eth\_00037 :**  *Name* EthGlobalTimeSupport

*Type* EcucBooleanParamDef

*Default value* false *Post-Build Variant Value* false

*SWS Item* **ECUC\_Eth\_00061 :** 

*Type* EcucBooleanParamDef

*Name* EthGetTxErrorCounterValuesApi

*Description* Enables/Disables Eth\_GetTxErrorCounterValues API.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

present it shall have the Id 0.

*Link time* -- *Post-build time* --

*Description* Enables/Disables the GlobalTime APIs used amongst others by Global Time Synchronization over Ethernet.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables/Disables Eth\_GetTxStats API.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

97 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Link time* --

*Pre-compile time* X All Variants

*Description* Maps the Ethernet driver to zero or multiple ECUC partitions to make the

an independent instance in each of the partitions.

modules API available in this partition. The Ethernet driver will operate as

*SWS Item* **ECUC\_Eth\_00022 :**  *Name* EthMainFunctionPeriod

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Eth\_00002 :**  *Name* EthMaxCtrlsSupported

*Type* EcucIntegerParamDef

*Description* Specifies the period of main function Eth\_MainFunction in seconds.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Limits the total number of supported controllers.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

Ethernet driver does not require this information but the BSW scheduler.

*Parent Container* EthGeneral

*Range* ]0 .. INF[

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

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Eth\_00064 :**  *Name* EthEcucPartitionRef

*Type* Reference to [ EcucPartition ]

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

98 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Post-build time* --

*Link time* -- *Post-build time* --

EthCtrlOffloading 1 Configuration of hardware offloading features.

The module will operate as an independent instance in each of the partitions, means

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

the called API will only target the partition it is called in.⌋()

*Scope / Dependency* scope: ECU

*Included Containers* 

[SWS\_Eth\_00259] ⌈

EthMaxCtrlsSupported: EcucIntegerParamDef

EcucBooleanParamDef

EthEnablePLCA: EcucBooleanParamDef defaultValue = false

EthGetCounterValuesApi: EcucBooleanParamDef

EthGlobalTimeSupport: EcucBooleanParamDef

EthCtrlEnableOffloadChecksumIPv4: EcucBooleanParamDef

EthGetTxErrorCounterValuesApi: EcucBooleanParamDef defaultValue = false

EthCtrlEnableOffloadChecksumICMP: EcucBooleanParamDef

EthCtrlEnableOffloadChecksumTCP: EcucBooleanParamDef

EthCtrlEnableOffloadChecksumUDP: EcucBooleanParamDef

> EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 1 max = 255

defaultValue = false EthVersionInfoApi:

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+destination

defaultValue = false EthIndex: EcucIntegerParamDef

AUTOSARParameterDefinition: EcucDefinitionCollection

EthDevErrorDetect: EcucBooleanParamDef

EthMainFunctionPeriod: EcucFloatParamDef

min = 0 max = 255

+parameter

+parameter

+module

+parameter

+parameter

+subContainer

+reference

min = 0 max = INF

EthCtrlOffloading: EcucParamConfContainerDef

EthGetTxStatsApi: EcucBooleanParamDef defaultValue = false

99 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

EthEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

Eth: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

EthGeneral: EcucParamConfContainerDef

+container

100 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

<span id="page-99-0"></span>**10.1.12 EthCtrlOffloading**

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

101 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

*Scope / Dependency* scope: local

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

102 of 102 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

<span id="page-101-0"></span>**11 Not applicable requirements**

These requirements are not applicable to this specification (BSW00170).

**[SWS\_Eth\_00999]**