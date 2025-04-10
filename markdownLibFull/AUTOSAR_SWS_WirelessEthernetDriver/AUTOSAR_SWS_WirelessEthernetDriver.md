Basic Software Multicore Distribution (DRAFT)

Editorial changes

Initial Release

**Document Title** Specification of Wireless

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

**Document Identification No** 798

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

Ethernet Driver

**Document Change History**

1 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

**Disclaimer**

in writing from the publisher.

work.

2 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

<span id="page-4-0"></span>**1 Introduction and functional overview**

*Communication Drivers*.

communication controller.

configurations.

AUTOSAR Basic Software module Wireless Ethernet driver.

This indicates the main task of the Wireless Ethernet driver:

This specification specifies the functionality, API and the configuration of the

In the AUTOSAR Layered Software Architecture, the Wireless Ethernet driver belongs to the *Microcontroller Abstraction Layer*, or more precisely, to the

Provide to the upper layer (Ethernet Interface) a hardware independent interface

controllers. Thus, the upper layer (Ethernet Interface) may access the underlying bus system in a uniform manner. The interface provides functionality for initialization, configuration and data transmission. The configuration of the Wireless Ethernet Driver however is bus specific, since it takes into account the specific features of the

comprising multiple equal controllers. This interface shall be uniform for all

A single Wireless Ethernet driver module supports only one type of controller

[Figure 1-1](#page-4-1) depicts the lower part of the Wireless Ethernet stack. One Ethernet Interface can access several radios using several Wireless Ethernet Transceiver drivers. Each radio may support multiple contexts i.e. multiple radio channel

Ethernet Interface

Wireless Ethernet Physical Medium

hardware. The Wireless Ethernet driver's prefix requires a unique namespace. The Ethernet Interface can access different controller types using different Wireless Ethernet drivers using this prefix. The decision which driver to use to access a particular controller is a configuration parameter of the Ethernet Interface.

5 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

Wireless Ethernet Transceiver Driver

> Radio 2 Config

Radio 1 Config

Software

Hardwar

e

<span id="page-4-1"></span>**Figure 1-1: Wireless Ethernet stack module overview**

Wireless Ethernet Driver

> Radio 2 Tx Queue's

Radio 1 Tx Queue's

Note: The Wireless Ethernet driver is specified in a way that allows for object code delivery of the code module, following the "one-fits-all" principle, i.e. the entire configuration of the Ethernet Interface can be carried out without modifying any source code. Thus, the configuration of the Wireless Ethernet driver can be carried out largely without detailed knowledge of the Wireless Ethernet driver software.

6 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

<span id="page-6-0"></span>**2 Acronyms and abbreviations**

*Description:*

MCG Module Configuration Generator

EthIf Ethernet Interface (AUTOSAR BSW module) Eth Ethernet Driver (AUTOSAR BSW module)

WEth Wireless Ethernet Driver (AUTOSAR BSW module) WEthTrcv Wireless Ethernet Transceiver (AUTOSAR BSW module)

FCS Frame Check Sequence

ISR Interrupt Service Routine

*Abbreviation / Acronym:*

7 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

<span id="page-7-0"></span>**3 Related documentation**

[1] AUTOSAR Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_SWS\_EthernetInterface.pdf

[6] Specification of Wireless Ethernet Transceiver

AUTOSAR\_SWS\_ECUStateManager.pdf

AUTOSAR\_SWS\_EthernetDriver.pdf

[4] Specification of Communication AUTOSAR\_SWS\_COM.pdf

<span id="page-7-7"></span>[5] Specification of Ethernet Interface

<span id="page-7-3"></span>[7] Specification of ECU State Manager

AUTOSAR\_SWS\_Scheduler.pdf

[10] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

[11] Specification of Memory Mapping

[12] Specification of Standard Types

AUTOSAR\_SWS\_MemoryMapping.pdf

AUTOSAR\_SWS\_StandardTypes.pdf

<span id="page-7-6"></span>[13] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer.pdf

[14] Specification of Diagnostics Event Manager AUTOSAR\_SWS\_DiagnosticsEventManager.pdf

<span id="page-7-5"></span>[15] Requirements on Vehicle-2-X communication AUTOSAR\_SRS\_V2XCommunication.pdf

<span id="page-7-4"></span>[8] Specification of Ethernet Driver

[9] BSW Scheduler Specification

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] AUTOSAR General Requirements on Basic Software Modules

<span id="page-7-2"></span>[3] AUTOSAR General Specification for Basic Software Modules

AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver.pdf

<span id="page-7-1"></span>**3.1 Input documents** 

8 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

<span id="page-8-0"></span>**3.2 Related standards and norms**

<span id="page-8-3"></span>[17] IEEE 802.11-2012

<span id="page-8-1"></span>**3.3 Related specification**

[16] IEC 7498-1 The Basic Model, IEC Norm, 1994

access layer and network and transport layer

ETSI TS 102 724 V1.1.1 (2012-10)

[\[3\]](#page-7-2) which is also valid for Wireless Ethernet Driver.

required specification for Wireless Ethernet Driver.

means Wireless as well as Wired Ethernet Drivers.

<span id="page-8-2"></span>[18] Intelligent Transport Systems (ITS); Harmonized Channel Specifications for

AUTOSAR provides a General Specification on Basic Software (SWS BSW General)

Thus, the specification SWS BSW General [\[3\]](#page-7-2) shall be considered as additional and

Furthermore, this document uses the Ethernet Driver as a base for the requirements, APIs and configuration, because the wired and the wireless use case have many things (but not all) in common. The term "Ethernet Driver" as used in this document describes the class of Ethernet drivers regardless of the used physical layer and

Intelligent Transport Systems operating in the 5 GHz frequency band between

9 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

<span id="page-9-0"></span>**4 Constraints and assumptions**

in future releases of the AUTOSAR standard.

future releases of the AUTOSAR standard.

It is not possible to transmit data which exceeds the available buffer size of the

 Wireless Communication supports IEEE 802.11p only. Other 802.11 standards (e.g. for infrastructure networks and integration with TCP/IP) can be extended

The V2X modules follow the guidance regarding the Day-1 scenarios defined

communication as defined by ETSI. Extension to other regions are planned for

implemented as "draft" in this software specification. Refer to chapter 10 for

by the Basic System Standards Profile from Car-2-Car-Consortium. AUTOSAR R4.3.0 only focuses on the European version of car-to-car

The Microcontroller Abstraction Layer Multi-Core Distribution Concept is

The Wireless Ethernet Driver is intended to be used for wireless access of customer hardware (Access Point) and for wireless access of Vehicle-2-X (V2X) applications /

<span id="page-9-1"></span>**4.1 Limitations**

used controller.

more information.

<span id="page-9-2"></span>**4.2 Applicability to car domains**

BSW Modules (using a meshed network).

10 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

<span id="page-10-0"></span>**5 Dependencies to other modules**

Modules that use Wireless Ethernet Driver module:

Modules used by the Wireless Ethernet Driver module:

an existing communication driver such as SPI.

Wireless Ethernet Transceiver (WEthTrcv)

Ethernet Interface (EthIf)

<span id="page-10-1"></span>**5.1 Driver Services**

drivers is partly specified in [\[7\].](#page-7-3)

callback. ⌋()

 1

driver it needs

This chapter lists the modules interacting with the Wireless Ethernet Driver module.

Typically, the wireless radio hardware is an external device that is accessed by

**[SWS\_WEth\_10001]** ⌈ If the Wireless Ethernet controller is on-chip, the Wireless

Ethernet Driver module shall not use any service of other drivers.⌋()

**[SWS\_ WEth\_10003]** ⌈ If an off-chip Wireless Ethernet controller is used<sup>1</sup>

**[SWS\_ WEth\_10004]** ⌈ All the Wireless Ethernet driver interfaces shall be

Wireless Ethernet driver shall use services of other MCAL drivers (e.g. SPI).⌋()

**Implementation hint**: If the Wireless Ethernet driver uses services of other MCAL drivers (e.g. SPI), it must be ensured that these drivers are up and running before initializing the Wireless Ethernet driver. The sequence of initialization of different

implemented in a non-blocking manner. In cases where the action can be performed immediately and atomically, the confirmation is reported in the request function's return code. Alternatively, the initiation of an action is performed by a call to a

'request' function and the result of the action is reported by a corresponding 'confirm'

11 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

In this case the Wireless Ethernet driver is not any more part of the µC abstraction layer but put part of the ECU abstraction layer. Therefore it is (theoretically) allowed to use any µC abstraction layer

AUTOSAR CP Release 4.4.0

, the

<span id="page-11-0"></span>**6 Requirements traceability**

the SWS Ethernet Driver [\[8\].](#page-7-4)

C2C-CC Basic System Profile

rule

SRS\_BSW\_00487 Errors for module initialization shall follow a naming

SRS\_V2X\_00010 The implementation of the V2X system shall follow

SRS\_V2X\_00242 The V2X system shall manage CAM generation

SRS\_V2X\_00451 The V2X system's access layer shall be compliant

SRS\_V2X\_00245 The V2X system shall support per-packet transmission power control

requirement has its origin:

and not inherited.

Requirement IDs within this document have an encoding to state where each

- SWS items starting with a leading 0 (SWS\_WEth\_0xxxx) are inherited from

- SWS items starting with a leading 1 (SWS\_WEth\_1xxxx) are module specific

- SWS items starting with a leading 2 (SWS\_WEth\_2xxxx) are inherited from

**Requirement Description Satisfied by**

additional guidance given by C2C-CC requirements

such that no CAM messages will be dropped

to the ETSI Harmonized Channel Specifications

**Note:**

12 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

SWS\_WEth\_10039, SWS\_WEth\_10046

SWS\_WEth\_20235

SWS\_WEth\_20242

SWS\_WEth\_10013, SWS\_WEth\_10051

SWS\_WEth\_10069

<span id="page-12-0"></span>**7 Functional specification**

**7.1 Wireless Ethernet BSW stack**

scheme as described in the Ethernet Driver, [\[8\].](#page-7-4)

to parameter CtrlId used in the API. ⌋()

**7.1.2 Transceiver configuration**

WEth\_WriteTrcvRegs to the transceiver.⌋()

WEth\_ReadTrcvRegs from the transceiver.⌋()

<span id="page-12-1"></span>contents as a parameter.

**7.1.1 Indexing scheme**

**[SWS\_WEth\_00003]** ⌈

**[SWS\_WEth\_00004]** ⌈

**[SWS\_WEth\_10007]** ⌈

**[SWS\_WEth\_10008]** ⌈

<span id="page-12-2"></span>performance.

The Wireless Ethernet driver provides communications access to the radio for wireless communications. On transmission the driver writes the packet into an appropriate buffer inside the Wireless Ethernet driver, on packet reception the Wireless Ethernet driver calls the receive packet callback function with the packet

As part of the AUTOSAR Layered Software Architecture (see [Figure 1-1\)](#page-4-1), the Wireless Ethernet BSW modules also form a layered software stack. The Ethernet Interface (EthIf) module accesses several controllers using the Wireless Ethernet Driver layer, which can be made up of several Wireless Ethernet Driver modules.

The Wireless Ethernet Driver supports Multi Core distribution for improved

Users of the Wireless Ethernet Driver identify controller resources using an indexing

The Wireless Ethernet Driver is using a zero-based index to abstract the access for upper software layers. The parameter WEth\_CtrlId within configuration corresponds

A buffer index (BufId) indentifies a Wireless Ethernet buffer processed by Wireless Ethernet Driver API functions. Each controller's buffers are identified by buffer

indexes 0 to (n-1) where n is the number of buffers processed by the corresponding

The Wireless Ethernet Driver shall provide an API that enables the Wireless Ethernet

The Wireless Ethernet Driver shall provide an API that enables the Wireless Ethernet

controller. Buffer indexes are valid within a tuple <CtrlId, BufId> only. A BufId

<span id="page-12-3"></span>uniquely identifies the buffer used for a Wireless Ethernet Driver. ⌋()

Transceiver to set the general radio specific parameters via an API

Transceiver to get the general radio specific parameters via an API

13 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

<span id="page-13-0"></span>**7.1.3 General Requirements**

module implementations.

**[SWS\_WEth\_00218]** ⌈

**[SWS\_WEth\_10009]** ⌈

**[SWS\_WEth\_00243]** ⌈

**[SWS\_WEth\_00244]** ⌈

**[SWS\_WEth\_10005]** ⌈

**[SWS\_WEth\_10038]** ⌈

**[SWS\_WEth\_10037]** ⌈

**[SWS\_WEth\_10045]** ⌈

<span id="page-13-1"></span>reception from the Interrupt routine.⌋()

**7.1.4 Controller on-packet-base parameters**

a per-packet-base (e.g. for 802.11p meshed networks).

can provide a list of buffer based reception parameters. ⌋()

provide a list of buffer based transmission parameters. ⌋()

The API WEth\_GetBufWRxParams shall read properties of type

The API WEth\_GetBufWTxParams shall read properties of type

operations are possible. ⌋()

This chapter lists requirements that shall be fulfilled by Wireless Ethernet Driver

calling interfaces of the Wireless Ethernet Driver module.

The Wireless Ethernet Driver module environment comprises all modules which are

The Wireless Ethernet Driver shall ensure that the base addresses of all reception and transmission buffers fulfill the memory alignment requirements for all AUTOSAR

For reception the Wireless Ethernet Controller shall enable hardware capabilities to

Wireless Ethernet Driver shall call EthIf\_TxConfirmation to indicate a successful transmission from the Interrupt routine (if the notification has been enabled).⌋()

Wireless Ethernet Driver shall call EthIf\_RxIndication to indicate a successful

For the Wireless Ethernet Driver it is important to be able to configure the transmission and the reception parameters for a destined radio of the Wireless Ethernet Transceiver. This is not only needed as general configuration for the radio (e.g. for access points), it is also necessary to be able to configure the parameters on

The Wireless Ethernet Driver shall provide an API WEth\_GetBufWRxParams that

WEth\_BufWRxParamIdType of the access layer properties of a received packet. ⌋ ( )

The Wireless Ethernet Driver shall provide an API WEth\_GetBufWTxParams that can

data types of the respective platform such that efficient DMA and Memcopy

discard frames with incorrect Frame Check Sequence (FCS). ⌋()

14 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

WEth\_BufWTxParamIdType of the access layer properties of a received packet. ⌋ ( )

The Wireless Ethernet Driver shall provide an API WEth\_SetBufWTxParams that

WEth\_BufWTxParamIdType of the access layer properties for a packet to be sent.

For unique reference to transmission and reception parameters of a sent or received

Functions using the type WEth\_BufWRxParamIdType shall use a list of uint32 values

Functions using the type WEth\_BufWRxParamIdType shall use the following type

Functions using the type WEth\_BufWTxParamIdType shall use a list of uint32 values

Functions using the WEth\_BufWTxParamIdType shall use the following type

*ParamId ParamValue Type*

WETH\_BUFWTXPID\_POWER uint8 WETH\_BUFWTXPID\_CHANNEL\_ID uint16 WETH\_BUFWTXPID\_QUEUE\_ID uint8 WETH\_BUFWTXPID\_TRANSACTION\_ID\_16 uint16 WETH\_BUFWTXPID\_ANTENNA\_ID uint8

WEth packet, unique enumeration IDs shall be used within this module.

*ParamId ParamValue Type*

WETH\_BUFWRXPID\_RSSI uint8 WETH\_BUFWRXPID\_CHANNEL\_ID uint16 WETH\_BUFWRXPID\_FREQ uint16 WETH\_BUFWRXPID\_TRANSACTION\_ID\_32 uint32 WETH\_BUFWRXPID\_ANTENNA\_ID uint8

sets a list of buffer based transmission parameters. ⌋()

The API WEth\_SetBufWTxParams shall set properties of type

**[SWS\_WEth\_10006]** ⌈

**[SWS\_WEth\_10052]** ⌈

**[SWS\_WEth\_10064]** ⌈

**[SWS\_WEth\_10065]** ⌈

**[SWS\_WEth\_10066]** ⌈

**[SWS\_WEth\_10067]** ⌈

**[SWS\_WEth\_10068]** ⌈

for the list of corresponding values.

mapping for the corresponding values:

**7.1.5 Key/Value Parameter Mapping**

for the list of corresponding values.

mapping for the corresponding values:

<span id="page-14-0"></span>⌋ ( )

⌋ ( )

⌋ ( )

⌋ ( )

⌋ ( )

⌋ ( )

15 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

16 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

<span id="page-15-0"></span>**7.1.6 V2X Specific Controller Requirements**

The following requirements are only valid for WEth Controllers used within the V2X

The WEth module shall support at least the following DCC-Profiles defined inside

The WEth module shall not held messages with the DCC-Profile ID DP2 in the

The Wireless Ethernet Driver shall flush the transmit queues during a pseudonym change (call of WEth\_SetPhysAddr), to avoid transmitting packets with an old

In case development error detection is enabled for the Wireless Ethernet Driver

module: The Wireless Ethernet Driver module shall check API parameters for validity

*Type or error Relevance Related error code Value [hex]*

Development error WETH\_E\_INV\_CTRL\_ID 0x01

Development error WETH\_E\_UNINIT 0x02

DP3: used for other low priority messages with TC > 2

DCC\_Access queues but forward them directly to the MAC layer. ⌋

**[SWS\_WEth\_10069]** ⌈

⌋ (SRS\_V2X\_00451)

**[SWS\_WEth\_20235]** ⌈

⌋ (SRS\_V2X\_00010)

**[SWS\_WEth\_20242]** ⌈

**[SWS\_WEth\_10073]** ⌈

<span id="page-15-2"></span>**7.2 Error classification**

**7.2.1 Development Errors**

and report detected errors to the DET. ⌋()

DET API functions are specified in [\[13\].](#page-7-6)

**[SWS\_WEth\_00008]** ⌈

**[SWS\_WEth\_00016]** ⌈

Invalid

was not initialized

controller index

WEth module

(SRS\_V2X\_00242)

<span id="page-15-1"></span>pseudonym. ⌋ ( )

Communication Stack [\[15\].](#page-7-5)

[\[18\]:](#page-8-2) DP0, DP1, DP2 and DP3. DP0, used for TC = 0 DP1: used for TC = 1 DP2: used for TC = *2*

Development error WETH\_E\_PARAM\_POINTER 0x03

Invalid pointer in parameter list

**7.2.2 Runtime Errors**

**7.2.3 Transient Faults**

<span id="page-16-1"></span>There are no runtime errors.

<span id="page-16-2"></span>There are no transient faults.

**7.2.4 Production Errors**

<span id="page-16-3"></span>There are no production errors.

**7.2.5 Extended Production Errors**

included in the module via Dem.h.

*Error Name:* WETH\_E\_ACCESS

*Short Description:* Wireless Ethernet Controller Access Failure.

*Long Description:* Monitors the access to the Wireless Ethernet Controller.

DEM.

DEM.

**[SWS\_WEth\_00173]** ⌈

*Detection Criteria:*

⌋()

*Secondary Parameters:* None. *Time Required:* None. *Monitor Frequency* None.

<span id="page-16-0"></span>⌋()

17 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

Extended production errors are handled as events of the Diagnostic Event Manager.

Fail When access to the Wireless Ethernet Controller fails the

Pass When access to the Wireless Ethernet Controller succeeds

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to

the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

assigned externally by the configuration of the Diagnostic Event Manager, and are

The event IDs are defined in the following tables, while the actual values are

<span id="page-17-0"></span>**8 API specification**

18 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

WEth\_Types

«realize»

«module» WEth

WEth\_GetWEtherStats32

WEth\_ProvideTxBuffer

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

WEth\_GetWEtherStats64

WEth\_WriteTrcvRegs

WEth\_ReadTrcvRegs

WEth\_SetBufWTxParams

WEth\_Init

EthIf\_Cbk

EthIf\_CtrlModeIndication

Det\_ReportError

Dem\_SetEventStatus

WEth\_SetControllerMode

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«mandatory»

«optional»

«mandatory»

«mandatory»

WEth\_GetControllerMode

WEth\_GetPhysAddr

WEth\_Transmit

WEth\_TxConfirmation

WEth\_Receive

WEth\_TriggerPriorityQueueTransmit

19 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

20 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

WEth\_GeneralTypes.h WEth\_BufWTxParamIdType

StandardTypes.h Std\_VersionInfoType

Rte\_Dem\_Type.h Dem\_EventStatusType

Eth\_GeneralTypes.h Eth\_DataType Eth\_GeneralTypes.h Eth\_FilterActionType Eth\_GeneralTypes.h Eth\_FrameType Eth\_GeneralTypes.h Eth\_ModeType Eth\_GeneralTypes.h Eth\_RxStatusType

*Module Header File Imported Type* ComStack\_Types ComStackTypes.h BufReq\_ReturnType Dem Rte\_Dem\_Type.h Dem\_EventIdType

Eth\_GeneralTypes Eth\_GeneralTypes.h Eth\_BufIdxType

Std\_Types StandardTypes.h Std\_ReturnType

WEth\_GeneralTypes WEth\_GeneralTypes.h WEth\_BufWRxParamIdType

<span id="page-19-0"></span>**8.1 Imported types** 

**[SWS\_WEth\_00026]** ⌈

«module» WEth\_GeneralTypes

In this chapter all types included from the following modules are listed:

AUTOSAR CP Release 4.4.0

WEth\_GeneralTypes

«realize»

<span id="page-20-0"></span>⌋ ()

**8.2 Type definitions**

«enumeration» WEth\_GeneralTypes:: WEthTrcv\_SetChanRxParamIdType WETHTRCV\_SETCHRXPID\_BITRATE = 0x00 WETHTRCV\_SETCHRXPID\_BANDWIDTH = 0x01 WETHTRCV\_SETCHRXPID\_FREQ = 0x02 WETHTRCV\_SETCHRXPID\_CSPWRTRESH = 0x03 WETHTRCV\_SETCHRXPID\_RADIO\_MODE = 0x04 WETHTRCV\_SETCHRXPID\_ANTENNA = 0x05

«structure» WEthTrcv\_TxQConfigType + AIFS + CWMAX + CWMIN + TXOP

«enumeration» WEth\_GeneralTypes::WEthTrcv\_SetRadioParamIdType WETHTRCV\_SETRADIOPID\_SEL\_TRCV\_CHCFG = 0x01 WETHTRCV\_SETRADIOPID\_SET\_CHCFGID = 0x02 WETHTRCV\_SETRADIOPID\_TOLLINGZONE\_INFO = 0x03*<sup>A</sup>*

> «structure» WEthTrcv\_Types:: WEthTrcv\_ConfigType

«enumeration» WEth\_GeneralTypes:: WEthTrcv\_GetChanRxParamIdType WETHTRCV\_GETCHRXPID\_CBR = 0x00 WETHTRCV\_GETCHRXPID\_CIT = 0x01

> «structure» WEth\_Types:: WEth\_ConfigType

«enumeration» WEth\_GeneralTypes::WEthTrcv\_SetChanTxParamIdType WETHTRCV\_SETCHTXPID\_BITRATE = 0x00 WETHTRCV\_SETCHTXPID\_BANDWIDTH = 0x01 WETHTRCV\_SETCHTXPID\_TXPOWER = 0x02 WETHTRCV\_SETCHTXPID\_DCC\_CBR = 0x03 WETHTRCV\_SETCHTXPID\_TXQSEL = 0x04 WETHTRCV\_SETCHTXPID\_TXQCFG\_AIFSN = 0x05 WETHTRCV\_SETCHTXPID\_TXQCFG\_CWMIN = 0x06 WETHTRCV\_SETCHTXPID\_TXQCFG\_CWMAX = 0x07 WETHTRCV\_SETCHTXPID\_TXQCFG\_TXOP = 0x08 WETHTRCV\_SETCHTXPID\_RADIO\_MODE = 0x09 WETHTRCV\_SETCHTXPID\_ANTENNA = 0x0A WETHTRCV\_SETCHTXPID\_PACKET\_INTERVAL = 0x0C WETHTRCV\_SETCHTXPID\_DCC\_STATE = 0x0D

«type» WEth\_GeneralTypes:: WEthTrcv\_TxPwrLvlType «range» + 0..399: uint16 + 400..65535: uint16

*uint* «type» Platform\_Types:: uint16 «range» + 0..65535

«type» WEth\_GeneralTypes:: WEthTrcv\_RssiType + 0..399: uint16 + 400..65535: uint16

*uint*

«type» Platform\_Types::uint8 «range» + 0..255

21 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

«type» WEth\_GeneralTypes:: WEthTrcv\_BandwidthType + WETHTRCV\_BW\_10MHz: uint32 = 0x01 + WETHTRCV\_BW\_20MHz: uint32 = 0x02 + WETHTRCV\_BW\_40MHz: uint32 = 0x03 + WETHTRCV\_BW\_5MHz: uint32 = 0x00

«range» + 0x0000004..0xFFFFFFF: uint32

«enumeration» WEth\_GeneralTypes::WEth\_BufWRxParamIdType WETH\_BUFWRXPID\_RSSI = 0x00 WETH\_BUFWRXPID\_CHANNEL\_ID = 0x01 WETH\_BUFWRXPID\_FREQ = 0x02 WETH\_BUFWRXPID\_TRANSACTION\_ID\_32 = 0x03 WETH\_BUFWRXPID\_ANTENNA\_ID = 0x04

«type» WEth\_GeneralTypes::WEthTrcv\_RadioModeType + WETHTRCV\_MODE\_OFF: uint32 = 0x00 + WETHTRCV\_MODE\_RX: uint32 = 0x01 + WETHTRCV\_MODE\_RX\_TX: uint32 = 0x03 + WETHTRCV\_MODE\_SWITCHED: uint32 = 0x04 + WETHTRCV\_MODE\_TX: uint32 = 0x02

*uint* «type» Platform\_Types:: uint32 «range» + 0..4294967295

+ 0x00000005..0xFFFFFFFF: uint32

«range»

«enumeration» WEth\_GeneralTypes::WEth\_BufWTxParamIdType WETH\_BUFWTXPID\_POWER = 0x00 WETH\_BUFWTXPID\_CHANNEL\_ID = 0x01 WETH\_BUFWTXPID\_QUEUE\_ID = 0x02 WETH\_BUFWTXPID\_TRANSACTION\_ID\_16 = 0x03 WETH\_BUFWTXPID\_ANTENNA\_ID = 0x04

«enumeration» WEth\_GeneralTypes::WEth\_BufWRxParamIdType

WETH\_BUFWRXPID\_TRANSACTION\_ID\_32 = 0x03 WETH\_BUFWRXPID\_ANTENNA\_ID = 0x04

> «structure» WEth\_Types:: WEth\_ConfigType

WETH\_BUFWRXPID\_RSSI = 0x00 WETH\_BUFWRXPID\_CHANNEL\_ID = 0x01 WETH\_BUFWRXPID\_FREQ = 0x02

*uint32*

«type» WEth\_GeneralTypes:: WEthTrcv\_BandwidthType + WETHTRCV\_BW\_10MHz: uint32 = 0x01 + WETHTRCV\_BW\_20MHz: uint32 = 0x02 + WETHTRCV\_BW\_40MHz: uint32 = 0x03 + WETHTRCV\_BW\_5MHz: uint32 = 0x00

+ 0x0000004..0xFFFFFFF: uint32

WETH\_BUFWTXPID\_POWER = 0x00 WETH\_BUFWTXPID\_CHANNEL\_ID = 0x01 WETH\_BUFWTXPID\_QUEUE\_ID = 0x02 WETH\_BUFWTXPID\_TRANSACTION\_ID\_16 = 0x03 WETH\_BUFWTXPID\_ANTENNA\_ID = 0x04

> «enumeration» WEth\_GeneralTypes:: WEthTrcv\_GetChanRxParamIdType WETHTRCV\_GETCHRXPID\_CBR = 0x00 WETHTRCV\_GETCHRXPID\_CIT = 0x01

<span id="page-21-0"></span>**8.2.1 WEth\_ConfigType**

*Type:* Structure

*Available via:* WEth.h

**[SWS\_WEth\_10012]** ⌈

<span id="page-21-1"></span>⌋ ()

*Name:* WEth\_ConfigType

*Range:* Implementation specific.

**8.2.2 WEth\_BufWRxParamIdType**

*Type:* Enumeration

*Name:* WEth\_BufWRxParamIdType

**[SWS\_WEth\_10011]** ⌈

«enumeration» WEth\_GeneralTypes:: WEthTrcv\_SetChanRxParamIdType WETHTRCV\_SETCHRXPID\_BITRATE = 0x00 WETHTRCV\_SETCHRXPID\_BANDWIDTH = 0x01 WETHTRCV\_SETCHRXPID\_FREQ = 0x02 WETHTRCV\_SETCHRXPID\_CSPWRTRESH = 0x03 WETHTRCV\_SETCHRXPID\_RADIO\_MODE = 0x04 WETHTRCV\_SETCHRXPID\_ANTENNA = 0x05

«enumeration» WEth\_GeneralTypes::WEth\_BufWTxParamIdType

«range»

22 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

WETH\_BUFWRXPID\_CHANNEL\_ID 0x01Parameter Id for Channel Id.

*Range:* WETH\_BUFWRXPID\_RSSI 0x00Parameter Id for RSSI value

*Description:* Implementation specific structure of the post build configuration

AUTOSAR CP Release 4.4.0

*uint16*

«type» WEth\_GeneralTypes:: WEthTrcv\_TxPwrLvlType

«range» + 0..399: uint16 + 400..65535: uint16

Channel Id values are specified

«enumeration» WEth\_GeneralTypes::WEthTrcv\_SetChanTxParamIdType WETHTRCV\_SETCHTXPID\_BITRATE = 0x00 WETHTRCV\_SETCHTXPID\_BANDWIDTH = 0x01 WETHTRCV\_SETCHTXPID\_TXPOWER = 0x02 WETHTRCV\_SETCHTXPID\_DCC\_CBR = 0x03 WETHTRCV\_SETCHTXPID\_TXQSEL = 0x04 WETHTRCV\_SETCHTXPID\_TXQCFG\_AIFSN = 0x05 WETHTRCV\_SETCHTXPID\_TXQCFG\_CWMIN = 0x06 WETHTRCV\_SETCHTXPID\_TXQCFG\_CWMAX = 0x07 WETHTRCV\_SETCHTXPID\_TXQCFG\_TXOP = 0x08 WETHTRCV\_SETCHTXPID\_RADIO\_MODE = 0x09 WETHTRCV\_SETCHTXPID\_ANTENNA = 0x0A WETHTRCV\_SETCHTXPID\_PACKET\_INTERVAL = 0x0C WETHTRCV\_SETCHTXPID\_DCC\_STATE = 0x0D

E.

E.

queues

transmitted

received

been received

WETH\_BUFWRXPID\_FREQ 0x02 Frequency on the channel with

WETH\_BUFWRXPID\_TRANSACTION\_ID\_32 0x03 Unique id of a frame that has

WETH\_BUFWTXPID\_CHANNEL\_ID 0x01Parameter Id for Channel Id.

WETH\_BUFWTXPID\_QUEUE\_ID 0x02Queue index for ECDA / DCC

WETH\_BUFWTXPID\_TRANSACTION\_ID\_16 0x03 Unique id of a frame to be

WETH\_BUFWTXPID\_ANTENNA\_ID 0x04 Index of the used antenna

WETH\_BUFWRXPID\_ANTENNA\_ID 0x04 Index of the used antenna

*Range:* WETH\_BUFWTXPID\_POWER 0x00Parameter Id for transmit power

*Description:* Wireless radio parameters for a packet that has been received.

*Description:* Wireless radio parameters for a packet that has to be transmitted.

const WEth\_ConfigType\* CfgPtr

*Parameters (in):* CfgPtr Points to the implementation specific structure

<span id="page-22-2"></span>This is a list of functions provided for upper layer modules.

*Available via:* WEth\_GeneralTypes.h

**8.2.3 WEth\_BufWTxParamIdType**

*Type:* Enumeration

*Name:* WEth\_BufWTxParamIdType

*Available via:* WEth\_GeneralTypes.h

**[SWS\_WEth\_10013]** ⌈

<span id="page-22-1"></span>⌋ (SRS\_V2X\_00245)

**8.3.1 WEth\_Init**

**[SWS\_WEth\_00027]** ⌈ *Service name:* WEth\_Init

*Service ID[hex]:* 0x01

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3 Function definitions**

*Syntax:* void WEth\_Init(

)

None

*Description:* Initializes the Wireless Ethernet Driver

<span id="page-22-0"></span>⌋ ()

23 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

that the packet has been

within IEEE 802.11-2012 Annex

Channel Id values are specified within IEEE 802.11-2012 Annex

*Available via:* WEth.h

**[SWS\_WEth\_10014]** ⌈

**[SWS\_WEth\_00041]** ⌈

*Service ID[hex]:* 0x03

*Parameters (out):* None

*Available via:* WEth.h

**[SWS\_WEth\_10015]** ⌈

**[SWS\_WEth\_00046]** ⌈

*Service ID[hex]:* 0x04

*Sync/Async:* Synchronous

**8.3.3 WEth\_GetControllerMode**

*Service name:* WEth\_GetControllerMode

)

*Parameters (in):*

*Parameters (inout):*

⌋ ()

**8.3.2 WEth\_SetControllerMode**

*Service name:* WEth\_SetControllerMode

)

None

*Return value:* Std\_ReturnType E\_OK: success

*Description:* Enables / disables the indexed controller

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

The function shall behave as Eth\_Init in [\[8\],](#page-7-4) **SWS\_Eth\_00027**. Instead of EthConfigSet, WEthConfigSet shall be used. Instead of ETH\_E\_XXX the

**[SWS\_ WEth\_10002]** ⌈ The function WEth\_Init shall initialize all on-chip hardware

CtrlId Index of the controller within the context of the Wireless Ethernet

E\_NOT\_OK: controller mode could not be changed

ETH\_MODE\_ACTIVE: enable the controller

corresponding development error WETH\_E\_XXX shall be used. ⌋()

<span id="page-23-0"></span>resources that are used by the Wireless Ethernet controller. ⌋

*Syntax:* Std\_ReturnType WEth\_SetControllerMode( uint8 CtrlId,

Eth\_ModeType CtrlMode

Driver

CtrlMode ETH\_MODE\_DOWN: disable the controller

The function shall behave as Eth\_SetControllerMode in [\[8\],](#page-7-4) **SWS\_Eth\_00041**.

<span id="page-23-1"></span>corresponding development error WETH\_E\_XXX shall be used. ⌋()

*Syntax:* Std\_ReturnType WEth\_GetControllerMode( uint8 CtrlId,

Eth\_ModeType\* CtrlModePtr

Instead of Eth\_Init, the WEth\_Init function shall be used. Instead of ETH\_E\_XXX the

⌋ ()

24 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

*Parameters (in):* CtrlId Index of the controller within the context of the Wireless Ethernet

ETH\_MODE\_ACTIVE: the controller is enabled

E\_NOT\_OK: controller mode could not be obtained

Driver

*Parameters (out):* CtrlModePtr ETH\_MODE\_DOWN: the controller is disabled

The function shall behave as Eth\_GetControllerMode in [\[8\],](#page-7-4) **SWS\_Eth\_00046**.

<span id="page-24-0"></span>corresponding development error WETH\_E\_XXX shall be used. ⌋()

uint8 CtrlId, uint8\* PhysAddrPtr

Driver

Instead of Eth\_Init, the WEth\_Init function shall be used. Instead of ETH\_E\_XXX the

*Parameters (in):* CtrlId Index of the controller within the context of the Wireless Ethernet

*Parameters (out):* PhysAddrPtrPhysical source address (MAC address) in network byte order.

The function shall behave as Eth\_GetPhysAddr in [\[8\],](#page-7-4) **SWS\_Eth\_00052**. Instead of

*Description:* Obtains the physical source address used by the indexed controller

Eth\_Init, the WEth\_Init function shall be used. Instead of ETH\_E\_XXX the

const uint8\* PhysAddrPtr

<span id="page-24-1"></span>corresponding development error WETH\_E\_XXX shall be used. ⌋()

uint8 CtrlId,

*Reentrancy:* Non Reentrant

*Available via:* WEth.h

**[SWS\_WEth\_10016]** ⌈

**8.3.4 WEth\_GetPhysAddr**

*Service name:* WEth\_GetPhysAddr

)

None

*Return value:* void None

*Available via:* WEth.h

**[SWS\_WEth\_10017]** ⌈

**8.3.5 WEth\_SetPhysAddr**

*Service name:* WEth\_SetPhysAddr

)

*Syntax:* void WEth\_SetPhysAddr(

**[SWS\_WEth\_00151]** ⌈

*Syntax:* void WEth\_GetPhysAddr(

**[SWS\_WEth\_00052]** ⌈

*Service ID[hex]:* 0x08

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

None

*Return value:* Std\_ReturnType E\_OK: success

*Description:* Obtains the state of the indexed controller

*Parameters (inout):*

⌋ ()

25 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

*Service ID[hex]:* 0x13

*Parameters (out):* None *Return value:* None

*Available via:* WEth.h

**[SWS\_WEth\_10018]** ⌈

**[SWS\_WEth\_00152]** ⌈

*Service ID[hex]:* 0x12

*Parameters (out):* None

*Available via:* WEth.h

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous

None

**8.3.6 WEth\_UpdatePhysAddrFilter**

)

None

do this.

*Service name:* WEth\_UpdatePhysAddrFilter

*Reentrancy:* Non Reentrant Non Reentrant for the same CtrlId, reentrant for different

*Description:* Sets the physical source address used by the indexed controller

address) in network byte order.

The function shall behave Eth\_SetPhysAddr in [\[8\],](#page-7-4) **SWS\_Eth\_00151**. Instead of

Eth\_Init, the WEth\_Init function shall be used. Instead of ETH\_E\_XXX the

<span id="page-25-0"></span>corresponding development error WETH\_E\_XXX shall be used. ⌋()

*Syntax:* Std\_ReturnType WEth\_UpdatePhysAddrFilter( uint8 CtrlId,

*Reentrancy:* Non Reentrant for the same CtrlId, reentrant for different

order.

filter.

*Return value:* Std\_ReturnType E\_OK: filter was successfully changed

const uint8\* PhysAddrPtr, const uint8\* PhysMaskPtr, Eth\_FilterActionType Action

CtrlId Index of the context within the Wireless Ethernet Driver

E\_NOT\_OK: filter could not be changed

Wireless Ethernet Controller is not capable to do the filtering, the software has to

PhysAddrPtr Pointer to memory containing the physical destination address

destination address of the layer 2 Ethernet packet. PhysMaskPtr Pointer to memory containing the mask value in network byte

Action Add or remove the address from the Wireless Ethernet controllers

(MAC address) in network byte order. This is the multicast

Driver

CtrlId Index of the controller within the context of the Wireless Ethernet

PhysAddrPtrPointer to memory containing the physical source address (MAC

26 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

*Description:* Update the physical source address to/from the indexed context filter. If the

**[SWS\_WEth\_10019]** ⌈

**[SWS\_WEth\_00077]** ⌈

*Service ID[hex]:* 0x09

*Parameters (in):*

*Parameters (out):*

*Available via:* WEth.h

**[SWS\_WEth\_10020]** ⌈

**8.3.8 WEth\_Transmit**

**[SWS\_WEth\_00087]** ⌈

*Service name:* WEth\_Transmit

)

*Syntax:* Std\_ReturnType WEth\_Transmit(

uint8 CtrlId,

uint16 LenByte,

Eth\_BufIdxType BufId, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

*Return value:*

⌋ ()

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.7 WEth\_ProvideTxBuffer**

*Service name:* WEth\_ProvideTxBuffer

)

<span id="page-26-0"></span>⌋()

The function shall behave Eth\_UpdatePhysAddrFilter in [\[8\],](#page-7-4) **SWS\_Eth\_00152**.

corresponding development error WETH\_E\_XXX shall be used.

*Syntax:* BufReq\_ReturnType WEth\_ProvideTxBuffer( uint8 CtrlId, uint8 Priority,

> uint8\*\* BufPtr, uint16\* LenBytePtr

Eth\_BufIdxType\* BufIdPtr,

queues

BufPtr Pointer to the granted buffer

BufReq\_ReturnTypeBUFREQ\_OK: success

*Description:* Provides access to a transmit buffer of the specified controller

Instead of Eth\_Init, the WEth\_Init function shall be used. Instead of ETH\_E\_XXX the

CtrlId Index of the context within the Wireless Ethernet Driver Priority Priority value used for selection of different wireless transmit

LenBytePtr In: desired length in bytes, out: granted length in bytes

BufIdPtr Index to the granted buffer resource. To be used for

BUFREQ\_E\_NOT\_OK: default error detected

BUFREQ\_E\_OVFL: requested buffer too large

BUFREQ\_E\_BUSY: all buffers in use

subsequent requests

The function shall behave as Eth\_ProvideTxBuffer in [\[8\],](#page-7-4) **SWS\_Eth\_00077**. Instead

<span id="page-26-1"></span>ETH\_E\_XXX the corresponding development error WETH\_E\_XXX shall be used. ⌋()

of Eth\_XXX, the corresponding WEth\_XXX functions shall be used. Instead of

27 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

CtrlId Index of the context within the Wireless Ethernet Driver

E\_NOT\_OK: transmission failed

Instead of ETH\_E\_XXX the corresponding development error WETH\_E\_XXX shall

*Parameters (in):* CtrlId Index of the controller within the context of the Wireless Ethernet Driver

LenByte Data length in byte (802.11 Header + Body, not including FCS) PhysAddrPtr Physical target address (MAC address) in network byte order

BufId Index of the buffer resource

TxConfirmation Activates transmission confirmation

FrameType Ethernet frame type

*Description:* Triggers transmission of a previously filled transmit buffer

The function shall behave as Eth\_Transmit in [\[8\],](#page-7-4) **SWS\_Eth\_00087**.

Instead of Eth\_Init, the WEth\_Init function shall be used.

uint8 CtrlId

*Description:* Triggers frame transmission confirmation

retrieved by the function WEth\_GetBufWTxParams. ⌋()

*Service ID[hex]:* 0x14

*Parameters (out):* None

*Available via:* WEth.h

**[SWS\_WEth\_10021]** ⌈

**[SWS\_WEth\_00100]** ⌈

*Service ID[hex]:* 0x02

*Parameters (out):* None *Return value:* None

*Available via:* WEth.h

**[SWS\_WEth\_10072]** ⌈

**[SWS\_WEth\_10063]** ⌈

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.9 WEth\_TxConfirmation**

*Service name:* WEth\_TxConfirmation

)

None

*Syntax:* void WEth\_TxConfirmation(

*Parameters (in):*

*Parameters (inout):*

⌋ ()

<span id="page-27-0"></span>be used.⌋()

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

None

*Return value:* Std\_ReturnType E\_OK: success

28 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

The function shall behave as Eth\_TxConfirmation in [\[8\],](#page-7-4) **SWS\_Eth\_00100**. Instead of

ETH\_E\_XXX the corresponding development error WETH\_E\_XXX shall be used. ⌋()

The module must ensure that within the interrupt/polling context of this function call, transmission parameters of the wireless channel for the current buffer could be

Eth\_XXX, the corresponding WEth\_XXX functions shall be used. Instead of

<span id="page-28-0"></span>**8.3.10 WEth\_Receive**

**[SWS\_WEth\_00095]** ⌈

*Service ID[hex]:* 0x05

*Parameters (inout):*

⌋ ()

*Service name:* WEth\_Receive

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Return value:* void --

*Available via:* WEth.h

**[SWS\_WEth\_10022]** ⌈

**[SWS\_WEth\_10061]** ⌈

**[SWS\_WEth\_10070]** ⌈

*Service ID[hex]:* 0x15

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* void WEth\_Receive(

)

None

*Description:* Triggers frame reception.

<span id="page-28-1"></span>by the function WEth\_GetBufWRxParams. ⌋()

**8.3.11 WEth\_GetWEtherStats32**

*Service name:* WEth\_GetWEtherStats32

)

None

uint8 CtrlId,

Eth\_RxStatusType\* RxStatusPtr

*Parameters (in):* CtrlId Index of the context within the Wireless Ethernet Driver

The function shall behave as Eth\_Receive in [\[8\],](#page-7-4) **SWS\_Eth\_00095**. Instead of Eth\_Init, the WEth\_Init function shall be used. Instead of ETH\_E\_XXX the

The module must ensure that within the interrupt/polling context of this function call, reception parameters of the wireless channel for the current buffer could be retrieved

corresponding development error WETH\_E\_XXX shall be used. ⌋()

*Syntax:* Std\_ReturnType WEth\_GetWEtherStats32( uint8 CtrlId,

*Return value:* Std\_ReturnType E\_OK: success

uint32\* WEtherStats

*Parameters (out):* RxStatusPtrIndicates whether a frame has been received and if so, whether more frames are available or frames got lost.

29 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

E\_NOT\_OK: drop counter could not be obtained

*Parameters (in):* CtrlId Index of the context within the Wireless Ethernet driver

*Parameters (out):* WEtherStats List of values according to IEEE 802.11-2012

*Description:* Returns the following list according to IEEE 802.11-2012, where the maximal

1. dot11STAStatisticsTransmittedFragmentCount 2. dot11STAStatisticsGroupTransmittedFrameCount

possible value shall denote an invalid value, e.g. if this counter is not available:

3. dot11STAStatisticsFailedCount 4. dot11STAStatisticsRetryCount

5. dot11STAStatisticsMultipleRetryCount 6. dot11STAStatisticsFrameDuplicateCount 7. dot11STAStatisticsRTSSuccessCount 8. dot11STAStatisticsRTSFailureCount 9. dot11STAStatisticsACKFailureCount

11. dot11STAStatisticsQosFailedCount 12. dot11STAStatisticsQosRetryCount

25. dot11STAStatisticsFCSErrorCount

26. dot11STAStatisticsTransmittedFrameCount 27. dot11STAStatisticsRSNAStatsCMACICVErrors 28. dot11STAStatisticsRSNAStatsCMACReplays

30. dot11STAStatisticsRSNAStatsTKIPICVErrors 31. dot11STAStatisticsRSNAStatsTKIPReplays

37. dot11STAStatisticsMultipleRetryAMSDUCount 38. dot11STAStatisticsAMSDUAckFailureCount 39. dot11STAStatisticsReceivedAMSDUCount 40. dot11STAStatisticsTransmittedAMPDUCount

42. dot11STAStatisticsAMPDUReceivedCount

45. dot11STAStatisticsImplicitBARFailureCount 46. dot11STAStatisticsExplicitBARFailureCount 47. dot11STAStatisticsChannelWidthSwitchCount

57. dot11STAStatisticsDualCTSSuccessCount 58. dot11STAStatisticsDualCTSFailureCount 59. dot11STAStatisticsRTSLSIGSuccessCount 60. dot11STAStatisticsRTSLSIGFailureCount 61. dot11STAStatisticsBeamformingFrameCount 62. dot11STAStatisticsSTBCCTSSuccessCount

41. dot11STAStatisticsTransmittedMPDUsInAMPDUCount

48. dot11STAStatisticsTwentyMHzFrameTransmittedCount 49. dot11STAStatisticsFortyMHzFrameTransmittedCount 50. dot11STAStatisticsTwentyMHzFrameReceivedCount 51. dot11STAStatisticsFortyMHzFrameReceivedCount 52. dot11STAStatisticsPSMPUTTGrantDuration 53. dot11STAStatisticsPSMPUTTUsedDuration 54. dot11STAStatisticsGrantedRDGUsedCount 55. dot11STAStatisticsGrantedRDGUnusedCount

43. dot11STAStatisticsMPDUInReceivedAMPDUCount 44. dot11STAStatisticsAMPDUDelimiterCRCErrorCount

32. dot11STAStatisticsRSNAStatsCCMPDecryptErrors 33. dot11STAStatisticsRSNAStatsCCMPReplays 34. dot11STAStatisticsTransmittedAMSDUCount 35. dot11STAStatisticsFailedAMSDUCount 36. dot11STAStatisticsRetryAMSDUCount

29. dot11STAStatisticsRSNAStatsRobustMgmtCCMPReplays

13. dot11STAStatisticsQosMultipleRetryCount 14. dot11STAStatisticsQosFrameDuplicateCount 15. dot11STAStatisticsQosRTSSuccessCount 16. dot11STAStatisticsQosRTSFailureCount 17. dot11STAStatisticsQosACKFailureCount

10. dot11STAStatisticsQosTransmittedFragmentCount

18. dot11STAStatisticsQosReceivedFragmentCount 19. dot11STAStatisticsQosTransmittedFrameCount 20. dot11STAStatisticsQosDiscardedFrameCount 21. dot11STAStatisticsQosMPDUsReceivedCount 22. dot11STAStatisticsQosRetriesReceivedCount 23. dot11STAStatisticsReceivedFragmentCount 24. dot11STAStatisticsGroupReceivedFrameCount

30 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

56. dot11STAStatisticsTransmittedFramesInGrantedRDGCount

63. dot11STAStatisticsSTBCCTSFailureCount 64. dot11STAStatisticsnonSTBCCTSSuccessCount 65. dot11STAStatisticsnonSTBCCTSFailureCount

**Note:** Only Counter32 values from the list Dot11STAStatisticsReportEntry in 802.11-

The function shall behave as Eth\_GetEtherStats in [\[8\],](#page-7-4) **SWS\_Eth\_00233**. Instead of Eth\_Init, the WEth\_Init function shall be used. Instead of EtherStatsPtr, wEtherStats

The function shall read a list of values from the indexed controller according to [\[17\].](#page-8-3)

The function WEth\_GetWEthertStats shall be pre compile time configurable On/Off

*Parameters (in):* CtrlId Index of the context within the Wireless Ethernet driver

*Parameters (out):* WEtherStats List of values according to IEEE 802.11-2012

*Description:* Returns the following list according to IEEE 802.11-2012, where the maximal

1. dot11STAStatisticsTransmittedOctetsInAMSDUCount 2. dot11STAStatisticsReceivedOctetsInAMSDUCount 3. dot11STAStatisticsTransmittedOctetsInAMPDUCount 4. dot11STAStatisticsReceivedOctetsInAMPDUCount

possible value shall denote an invalid value, e.g. if this counter is not available:

E\_NOT\_OK: drop counter could not be obtained

shall be used. Instead of ETH\_E\_XXX the corresponding development error

This item overwrites the included behavior from **SWS\_Eth\_234** in [\[8\].](#page-7-4)

This item overwrites the included behavior from **SWS\_Eth\_238** in [\[8\].](#page-7-4)

<span id="page-30-0"></span>by the configuration parameter: WEthGetWEtherStatsApi. ⌋()

*Syntax:* Std\_ReturnType WEth\_GetWEtherStats64( uint8 CtrlId,

*Return value:* Std\_ReturnType E\_OK: success

uint64\* WEtherStats

*Available via:* WEth.h

2012 (C.3) are supported.

WETH\_E\_XXX shall be used. ⌋()

**8.3.12 WEth\_GetWEtherStats64**

*Service name:* WEth\_GetWEtherStats64

)

None

**[SWS\_WEth\_10023]** ⌈

**[SWS\_WEth\_00234]** ⌈

**[SWS\_WEth\_00238]** ⌈

**[SWS\_WEth\_10024]** ⌈

*Service ID[hex]:* 0xe0

*Available via:* WEth.h

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋ ()

⌋()

31 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

5. dot11STAStatisticsTransmittedOctetsInGrantedRDGCount

**Note:** Only Counter64 values from the list Dot11STAStatisticsReportEntry in 802.11-

The function shall behave as Eth\_GetEtherStats in [\[8\],](#page-7-4) **SWS\_Eth\_00233**. Instead of Eth\_Init, the WEth\_Init function shall be used. Instead of EtherStatsPtr, wEtherStats

The function shall read a list of values from the indexed controller according to [\[17\].](#page-8-3)

The function WEth\_GetWEthertStats shall be pre compile time configurable On/Off

shall be used. Instead of ETH\_E\_XXX the corresponding development error

This item overwrites the included behavior from **SWS\_Eth\_00234** in [\[8\].](#page-7-4)

This item overwrites the included behavior from **SWS\_Eth\_238** in [\[8\].](#page-7-4)

const uint32\* RegIds, const uint32\* RegVals,

<span id="page-31-0"></span>by the configuration parameter: WEthGetWEtherStatsApi. ⌋()

*Syntax:* Std\_ReturnType WEth\_WriteTrcvRegs( uint8 CtrlId, uint8 TrcvId, uint8 RadioId,

uint8 NumRegs

2012 (C.3) are supported.

WETH\_E\_XXX shall be used. ⌋()

**[SWS\_WEth\_10025]** ⌈

**[SWS\_WEth\_10026]** ⌈

**[SWS\_WEth\_10027]** ⌈

**[SWS\_WEth\_10028]** ⌈

*Service ID[hex]:* 0x30

*Parameters (out):* None

*Available via:* WEth.h

**[SWS\_WEth\_10029]** ⌈

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.13 WEth\_WriteTrcvRegs**

*Service name:* WEth\_WriteTrcvRegs

)

None

*Return value:* Std\_ReturnType E\_OK: Service accepted

⌋()

32 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

CtrlId Index of the controller within the context of the Ethernet Driver

TrcvId Index of the transceiver on the destined bus RadioId Index of the Transceiver's Radio Module RegIds List of Index of the transceiver registers RegVals Value to be written into the indexed register

E\_NOT\_OK: Service denied *Description:* Configures a transceivers registers or triggers a function offered by the receiver

NumRegs Number of Registers/Values

The function shall behave as Eth\_WriteMii in [\[8\],](#page-7-4) **SWS\_Eth\_00058**. Instead of Eth\_Init, the WEth\_Init function shall be used. Instead of ETH\_E\_XXX the

This item overwrites the included behavior from **SWS\_Eth\_00059** in [\[8\].](#page-7-4)

and **SWS\_Eth\_00062** do not apply. ⌋()

error WETH\_E\_PARAM\_POINTER. ⌋()

<span id="page-32-0"></span>error WETH\_E\_PARAM\_POINTER. ⌋()

*Service name:* WEth\_ReadTrcvRegs

)

None

*Description:* Reads a transceiver register

*Return value:* Std\_ReturnType E\_OK: Service accepted

*Syntax:* Std\_ReturnType WEth\_ReadTrcvRegs( uint8 CtrlId, uint8 TrcvId, uint8 RadioId,

uint8 NumRegs

const uint32\* RegIds, uint32\* RegValsPtr,

**8.3.14 WEth\_ReadTrcvRegs**

**[SWS\_WEth\_00059]** ⌈

**[SWS\_WEth\_10030]** ⌈

**[SWS\_WEth\_10031]** ⌈

**[SWS\_WEth\_10032]** ⌈

*Service ID[hex]:* 0x31

*Available via:* WEth.h

**[SWS\_WEth\_10033]** ⌈

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

corresponding development error WETH\_E\_XXX shall be used. **SWS\_Eth\_00241**

The function shall write the specified parameters in the transceivers registers for the indexed radio through a controller specific bus interface of the indexed controller. ⌋()

If development error detection is enabled: the function shall check the parameter RegIds for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter RegVals for being valid. If the check fails, the function shall raise the development

33 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

The function shall behave as Eth\_ReadMii in [\[8\],](#page-7-4) **SWS\_Eth\_00064**. Instead of Eth\_Init, the WEth\_Init function shall be used. Instead of ETH\_E\_XXX the

CtrlId Index of the controller within the context of the Ethernet Driver

TrcvId Index of the transceiver on the destined bus RadioId Index of the Transceiver's Radio Module RegIds Array of Index of the transceiver registers

E\_NOT\_OK: Service denied

NumRegs Number of Registers/Values

*Parameters (out):* RegValsPtr Value to be written into the indexed register

corresponding development error WETH\_E\_XXX shall be used. **SWS\_Eth\_00242** 

The function shall write the specified parameters in the transceivers registers for the indexed radio through a controller specific bus interface of the indexed controller. ⌋()

If development error detection is enabled: the function shall check the parameter RegIds for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter RegVals for being valid. If the check fails, the function shall raise the development

const WEth\_BufWRxParamIdType\* RxParamIds,

CtrlId Index of the Ethernet controller

RxParamIds IDs of the Parameter that are requested NumParams Number of Parameters that are requested

E\_NOT\_OK: failed reading parameters

example, this could be RSSI or Channel belonging to one single packet.This API

This item overwrites the included behavior from **SWS\_Eth\_00065** in [\[8\].](#page-7-4)

and **SWS\_Eth\_00069** do not apply. ⌋()

error WETH\_E\_PARAM\_POINTER. ⌋()

<span id="page-33-0"></span>error WETH\_E\_PARAM\_POINTER. ⌋()

*Service name:* WEth\_GetBufWRxParams

)

None

*Syntax:* Std\_ReturnType WEth\_GetBufWRxParams( uint8 CtrlId,

*Return value:* Std\_ReturnType E\_OK: success

development error WETH\_E\_UNINIT. ⌋(**SRS\_BSW\_00487**)

uint32\* ParamValues, uint8 NumParams

*Parameters (out):* ParamValues Values of the Parameters requested

*Description:* Read out values related to the receive direction for a received packet. For

If development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function shall raise the

is valid only within the context of WEth\_Receive

**8.3.15 WEth\_GetBufWRxParams**

**[SWS\_WEth\_00065]** ⌈

**[SWS\_WEth\_10034]** ⌈

**[SWS\_WEth\_10035]** ⌈

**[SWS\_WEth\_10062]** ⌈

*Service ID[hex]:* 0x34

*Available via:* WEth.h

**[SWS\_WEth\_10039]** ⌈

**[SWS\_WEth\_10040]** ⌈

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

34 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

If development error detection is enabled: the function shall check the parameter CtrlId for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

const WEth\_BufWTxParamIdType\* TxParamIds,

CtrlId Index of the Ethernet controller

*Description:* Read out values related to the transmit direction for a transmitted packet. For

valid only within the context of WEth\_TxConfirmation.

If development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter CtrlId for being valid. If the check fails, the function shall raise the development error

WETH\_E\_INV\_CTRL\_ID otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

TxParamIds IDs of the Parameter that are requested NumParams Number of Parameters that are requested

example, this could be transaction ID belonging to one single packet.This API is

E\_NOT\_OK: failed reading parameters

RxParamIds for being valid. If the check fails, the function shall raise the

ParamValues for being valid. If the check fails, the function shall raise the

development error WETH\_E\_PARAM\_POINTER. ⌋()

<span id="page-34-0"></span>development error WETH\_E\_PARAM\_POINTER. ⌋()

*Syntax:* Std\_ReturnType WEth\_GetBufWTxParams( uint8 CtrlId,

*Return value:* Std\_ReturnType E\_OK: success

development error WETH\_E\_UNINIT. ⌋(**SRS\_BSW\_00487**)

uint32\* ParamValues, uint8 NumParams

*Parameters (out):* ParamValues Values of the Parameters requested

WETH\_E\_INV\_CTRL\_ID otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

**[SWS\_WEth\_10041]** ⌈

**[SWS\_WEth\_10042]** ⌈

**[SWS\_WEth\_10044]** ⌈

*Service ID[hex]:* 0x35

*Available via:* WEth.h

**[SWS\_WEth\_10046]** ⌈

**[SWS\_WEth\_10047]** ⌈

**[SWS\_WEth\_10048]** ⌈

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.16 WEth\_GetBufWTxParams**

*Service name:* WEth\_GetBufWTxParams

)

None

35 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

const WEth\_BufWTxParamIdType\* TxParamIds,

TxParamIds IDs of the Parameter that are provided to the transmit

ParamValues Values of the Parameters that are provided to the transmit

E\_NOT\_OK: failed setting parameter

For example, this can be the desired transmit power or the channel belonging to

NumParams Number of Parameters that are provided to the transmit

TxParamIds for being valid. If the check fails, the function shall raise the

ParamValues for being valid. If the check fails, the function shall raise the

development error WETH\_E\_PARAM\_POINTER. ⌋()

<span id="page-35-0"></span>development error WETH\_E\_PARAM\_POINTER. ⌋()

*Syntax:* Std\_ReturnType WEth\_SetBufWTxParams( uint8 CtrlId,

uint8 NumParams

Eth\_BufIdxType BufId,

const uint32\* ParamValues,

CtrlId Index of the Ethernet controller BufId Index of the buffer resource

radio

radio

radio

*Description:* Set values related to the transmit direction for a specific buffer (packet to be sent).

If development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter CtrlId for being valid. If the check fails, the function shall raise the development error

WETH\_E\_INV\_CTRL\_ID otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

**[SWS\_WEth\_10049]** ⌈

**[SWS\_WEth\_10051]** ⌈

*Service ID[hex]:* 0x36

*Parameters (out):* None

*Available via:* WEth.h ⌋ (SRS\_V2X\_00245)

**[SWS\_WEth\_10053]** ⌈

**[SWS\_WEth\_10054]** ⌈

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.17 WEth\_SetBufWTxParams**

*Service name:* WEth\_SetBufWTxParams

)

None

*Return value:* Std\_ReturnType E\_OK: success

one single packet.

development error WETH \_E\_NOT\_INITIALIZED. ⌋()

36 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

If development error detection is enabled: the function shall check the parameter BufId for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out):* VersionInfoPtr Pointer to where to store the version information of this module.

The function shall behave as Eth\_GetVersionInfo in [\[8\],](#page-7-4) **SWS\_Eth\_00106**. Instead of

Eth\_Init, the WEth\_Init function shall be used. Instead of ETH\_E\_XXX the

*Syntax:* Std\_ReturnType WEth\_TriggerPriorityQueueTransmit(

uint8 PriorityQueue, uint8 MaxTxPower

<span id="page-36-1"></span>corresponding development error WETH\_E\_XXX shall be used. ⌋()

WETH\_E\_INV\_PARAM otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

TxParamIds for being valid. If the check fails, the function shall raise the

ParamValues for being valid. If the check fails, the function shall raise the

development error WETH\_E\_PARAM\_POINTER. ⌋()

<span id="page-36-0"></span>development error WETH\_E\_PARAM\_POINTER. ⌋()

**[SWS\_WEth\_10055]** ⌈

**[SWS\_WEth\_10056]** ⌈

**[SWS\_WEth\_10057]** ⌈

**[SWS\_WEth\_00106]** ⌈

*Service ID[hex]:* 0x0d

*Return value:* None

**[SWS\_WEth\_10036]** ⌈

**[SWS\_WEth\_10071]** ⌈

*Service ID[hex]:* 0x37

*Sync/Async:* Synchronous

*Available via:* WEth.h

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

**8.3.18 WEth\_GetVersionInfo**

*Service name:* WEth\_GetVersionInfo

)

None

**8.3.19 WEth\_TriggerPriorityQueueTransmit**

*Service name:* WEth\_TriggerPriorityQueueTransmit

)

uint8 CtrlId,

*Description:* Returns the version information of this module

*Syntax:* void WEth\_GetVersionInfo(

37 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

CtrlId Index of the context within the Wireless Ethernet Driver

MaxTxPower Limit the Power of the packet in the Priority Queue

E\_NOT\_OK: transmission failed

PriorityQueue Index of the Priority Queue

*Description:* Triggers transmission of a previously filled transmit buffer that is waiting in a

*Description:* Support for indirect transmissions (extended frame timing constraints) and

Used for polling state changes. Calls EthIf\_CtrlModeIndication when the controller

<span id="page-37-3"></span>Used for hardware / software implementation specific execution of cyclic tasks. ⌋()

In this chapter all external interfaces required from other modules are listed.

mechanisms for channel selection when using multiple channels. Used for polling state changes. Calls EthIf\_CtrlModeIndication when the controller mode changed.

<span id="page-37-1"></span>The Wireless Ethernet Driver does not provide any callback functions.

*Reentrancy:* Non Reentrant

None

*Return value:* Std\_ReturnType E\_OK: success

software priority queue.

*Parameters (in):*

*Parameters (out):* None

*Available via:* WEth.h

**8.4 Call-back notifications**

**8.5 Scheduled functions**

<span id="page-37-2"></span>**8.5.1 WEth\_MainFunction**

*Service name:* WEth\_MainFunction

)

*Available via:* SchM\_WEth.h

*Syntax:* void WEth\_MainFunction( void

**[SWS\_WEth\_00171]** ⌈

*Service ID[hex]:* 0x0a

**[SWS\_WEth\_00240]** ⌈

**[SWS\_WEth\_10059]** ⌈

**8.6 Expected Interfaces**

mode changed. ⌋()

*Parameters (inout):*

<span id="page-37-0"></span>⌋ ()

⌋ ()

38 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

<span id="page-38-0"></span>**8.6.1 Mandatory Interfaces**

functionality of the module.

**[SWS\_WEth\_00119]** ⌈

**8.6.2 Optional Interfaces**

functionality of the module.

**8.6.3 Configurable interfaces**

**[SWS\_WEth\_00120]** ⌈

<span id="page-38-1"></span>⌋ ()

<span id="page-38-2"></span>⌋ ()

*API function Header* 

This chapter defines all external interfaces which are required to fulfill the core

*Description*

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor status

EthIf\_RxIndication EthIf.h Handles a received frame received by the indexed controller EthIf\_TxConfirmation EthIf.h Confirms frame transmission by the indexed controller

EthIf\_CtrlModeIndication EthIf.h Called asynchronously when mode has been read out.

This chapter defines all external interfaces which are required to fulfill an optional

Det\_ReportError Det.h Service to report development errors.

The Wireless Ethernet Driver does not use configurable interfaces.

information to the Dem. BSW modules calling

directly be called within the trigger functions.

Dem\_SetEventStatus can safely ignore the return value.

Triggered by previous Eth\_SetControllerMode call. Can

*API function Header File Description*

*File*

*API function Header File Description*

39 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

<span id="page-39-0"></span>**9 Sequence diagrams**

the Ethernet Driver, see sequence diagrams in [\[5\].](#page-7-7)

40 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

The Wireless Ethernet Driver will interact with Ethernet Interface in the same way as

<span id="page-40-0"></span>**10 Configuration specification**

**10.1Containers and configuration parameters**

The following chapters summarize all configuration parameters.

+parameter

+parameter

+parameter

module.

WEth: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

WEthGeneral: EcucParamConfContainerDef

+container

Chapter 10.1 specifies the structure (containers) and the parameters of the WEth

WEthDevErrorDetect: EcucBooleanParamDef defaultValue = false

WEthIndex: EcucIntegerParamDef

WEthGetWEtherStatsApi: EcucBooleanParamDef

WEthMainFunctionPeriod: EcucFloatParamDef

min = 0 max = 255

min = 0 max = INF

+parameter

+parameter

+parameter

+reference

<span id="page-40-1"></span>Chapter 10.2 specifies additionally published information of the WEth module.

41 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

WEthVersionInfoApi: EcucBooleanParamDef defaultValue = false

WEthEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

WEthUpdatePhysAddrFilter: EcucBooleanParamDef defaultValue = false

AUTOSAR CP Release 4.4.0

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

42 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

[SWS\_WEth\_00040] DRAFT ⌈ The Wireless Ethernet Driver module shall reject configurations with partition mappings, which are not supported by the

WEthCtrlId: EcucIntegerParamDef

EcucIntegerParamDef

WEthTxBufTotal: EcucIntegerParamDef

WEthDemEventParameterRefs: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer +reference

WEthCtrlEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

symbolicNameValue = true WEthCtrlRxBufLenByte:

+parameter

max = 1522 WEthRxBufTotal:

+destination

+parameter

+parameter

max = 1522 WEthCtrlTxBufLenByte:

min = 0 max = 255

+parameter

+parameter

+parameter

+reference

min = 0

min = 0 max = 255

WEthCtrlConfig: EcucParamConfContainerDef

WEthConfigSet: EcucParamConfContainerDef

WEth: EcucModuleDef

lowerMultiplicity = 0 upperMultiplicity = \*

+container

lowerMultiplicity = 1 upperMultiplicity = \*

implementation. ⌋()

+subContainer

AUTOSAR CP Release 4.4.0

EcucIntegerParamDef

EcucIntegerParamDef

WEthCtrlPhyAddress: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1 maxLength = 17 minLength = 17

WETH\_E\_ACCESS: EcucReferenceDef

requiresSymbolicNameValue = true

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0

min = 0 max = 255

<span id="page-42-0"></span>**10.1.1 Variants**

**10.1.2 WEth**

**[SWS\_WEth\_00005]** ⌈

<span id="page-42-1"></span>post-build time configuration. ⌋()

*Module Name WEth*

*Post-Build Variant Support* true

*Included Containers* 

**10.1.3 WEthConfigSet**

*Configuration Parameters* 

**10.1.4 WEthCtrlConfig**

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Included Containers* 

*SWS Item* **ECUC\_WEth\_00037 :** 

*SWS Item* **ECUC\_WEth\_00015 :**  *Container Name* WEthConfigSet

*SWS Item* **ECUC\_WEth\_00006 :**  *Container Name* WEthCtrlConfig

*SWS Item* **ECUC\_WEth\_00007 :** 

*Name* WEthCtrlId *Parent Container* WEthCtrlConfig

*Container Name Multiplicity Scope / Dependency* 

*Container Name Multiplicity Scope / Dependency* 

*Description* Configuration of the individual controller

*Description* Specifies the instance ID of the configured controller.

*Value Configuration Class Pre-compile time* X All Variants

43 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

*Link time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

The Wireless Ethernet Driver module shall support pre-compile time, link time and

*Module Description* Configuration of the WEth (Wireless Ethernet Driver) module.

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

WEthConfigSet 1 This container contains the configuration parameters and sub

*Description* This container contains the configuration parameters and sub containers of

the AUTOSAR WEth module.

<span id="page-42-3"></span>WEthCtrlConfig 1..\* Configuration of the individual controller

<span id="page-42-2"></span>WEthGeneral 1 General configuration of Wireless Ethernet Driver module.

containers of the AUTOSAR WEth module.

*Post-build time* --

*Description* Specifies the unique 48-bit physical address (MAC address) of the controller in network byte order.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Limits the maximum receive buffer length (frame length) in bytes.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Limits the maximum transmit buffer length (frame length) in bytes.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

Regular Expression: [0-9a-fA-F]{2}[[:-][0-9a-fA-F]{2}]{5}

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Default value* - *maxLength* 17 *minLength* 17 *regularExpression* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* WEthCtrlConfig

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* 0 .. 1522

*Scope / Dependency* scope: local

*Range* 0 .. 1522

*Scope / Dependency* scope: local

*Parent Container* WEthCtrlConfig

*SWS Item* **ECUC\_WEth\_00008 :**  *Name* WEthCtrlRxBufLenByte

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_WEth\_00009 :**  *Name* WEthCtrlTxBufLenByte

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_WEth\_00013 :**  *Name* WEthRxBufTotal

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_WEth\_00020 :**  *Name* WEthCtrlPhyAddress *Parent Container* WEthCtrlConfig

*Type* EcucStringParamDef

44 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

*Parent Container* WEthCtrlConfig

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_WEth\_00014 :**  *Name* WEthTxBufTotal *Parent Container* WEthCtrlConfig

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_WEth\_00039 :**  *Name* WEthCtrlEcucPartitionRef

**Tags:**

*Type* Reference to [ EcucPartition ]

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

0..1

*Container Name Multiplicity Scope / Dependency* 

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* WEthCtrlConfig

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Post-Build Variant* 

*Included Containers* 

WEthDemEventParameterRef

*Class* 

s

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Description* Configures the number of receive buffers.

*Description* Configures the number of transmit buffers.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

ECUC partition referenced is a subset of the ECUC partitions where the

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be

extended by vendor-specific error references.

*Description* Maps the Wireless Ethernet controller to zero or one ECUC partitions. The

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

Wireless Ethernet driver is mapped to.

45 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

error occurs. The EventId is taken from the referenced

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

46 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

*Description* Switches the Default Error Tracer (Det) detection and notification ON or

true: detection and notification is enabled.

false: detection and notification is disabled.

<span id="page-45-0"></span>**10.1.5 WEthDemEventParameterRefs**

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_WEth\_00001 :** 

*SWS Item* **ECUC\_WEth\_00003 :**  *Name* WEthDevErrorDetect

*Type* EcucBooleanParamDef

OFF.

*Container Name* WEthGeneral

*Parent Container* WEthGeneral

<span id="page-45-1"></span>*No Included Containers* 

**10.1.6 WEthGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_WEth\_00016 :** 

*SWS Item* **ECUC\_WEth\_00017 :**  *Name* WETH\_E\_ACCESS

*Parent Container* WEthDemEventParameterRefs

*Container Name* WEthDemEventParameterRefs

specific error references.

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* General configuration of Wireless Ethernet Driver module.

*Description* Reference to the DemEventParameter which shall be issued when the error "Controller access failed" has occured.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables WEth\_GetWEtherStats\_32 and

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

scheduler.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Enables/Disables optional API WEth\_UpdatePhysAddrFilter.

*Scope / Dependency* scope: local

*Parent Container* WEthGeneral

*Scope / Dependency* scope: local

*Name* WEthIndex *Parent Container* WEthGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* WEthGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Parent Container* WEthGeneral

*SWS Item* **ECUC\_WEth\_00036 :**  *Name* WEthGetWEtherStatsApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_WEth\_00018 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_WEth\_00022 :**  *Name* WEthMainFunctionPeriod

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_WEth\_00019 :**  *Name* WEthUpdatePhysAddrFilter

*Type* EcucBooleanParamDef

*Link time* -- *Post-build time* --

WEth\_GetWEtherStats\_64 API.

*Link time* -- *Post-build time* --

present it shall have the Id 0.

*Link time* -- *Post-build time* --

*Description* Specifies the period of main function WEth\_MainFunction in seconds.

Wireless Ethernet driver does not require this information but the BSW

*Description* Specifies the InstanceId of this module instance. If only one instance is

47 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* WEthGeneral

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

**target the partition it is called in.**⌋**()**

*Post-Build Variant* 

*No Included Containers* 

*Class* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_WEth\_00004 :**  *Name* WEthVersionInfoApi *Parent Container* WEthGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_WEth\_00038 :**  *Name* WEthEcucPartitionRef

*Description* Enables / Disables version info API.

**Tags:**

*Type* Reference to [ EcucPartition ]

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Maps the Wireless Ethernet driver to zero or multiple ECUC partitions to

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

**[SWS\_WEth\_CONSTR\_00241] DRAFT** ⌈ **The module will operate as an** 

**independent instance in each of the partitions, means the called API will only** 

make the modules API available in this partition. The Wireless Ethernet driver will operate as an independent instance in each of the partitions.

48 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -

<span id="page-48-0"></span>**11 Not applicable requirements**

49 of 49 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver - AUTOSAR confidential -