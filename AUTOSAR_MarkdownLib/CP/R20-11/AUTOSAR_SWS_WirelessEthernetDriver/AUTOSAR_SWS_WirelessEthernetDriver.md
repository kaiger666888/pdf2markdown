Relaxed requirements on base address and memory alignment References to the Ethernet Driver substituted by their content.

Operation for DCC\_Access queue

Changed Document Status from

Partition handling released

 Basic Software Multicore Distribution (DRAFT)

Final to published

Editorial changes

Initial Release

modified

**Document Title** Specification of Wireless

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 798

Ethernet Driver

**Document Change History**

1 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

**Disclaimer**

in writing from the publisher.

work.

2 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

<span id="page-4-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module Wireless Ethernet driver.

This indicates the main task of the Wireless Ethernet driver:

*Communication Drivers*.

communication controller.

configurations.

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

5 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

Wireless Ethernet Transceiver Driver

> Radio 2 Config

Radio 1 Config

Software

Hardware

<span id="page-4-1"></span>**Figure 1-1: Wireless Ethernet stack module overview**

Wireless Ethernet Driver

> Radio 2 Tx Queue's

Radio 1 Tx Queue's

Note: The Wireless Ethernet driver is specified in a way that allows for object code delivery of the code module, following the "one-fits-all" principle, i.e. the entire configuration of the Ethernet Interface can be carried out without modifying any source code. Thus, the configuration of the Wireless Ethernet driver can be carried out largely without detailed knowledge of the Wireless Ethernet driver software.

6 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

<span id="page-6-0"></span>**2 Acronyms and abbreviations**

*Description:*

MCG Module Configuration Generator

EthIf Ethernet Interface (AUTOSAR BSW module) Eth Ethernet Driver (AUTOSAR BSW module)

WEth Wireless Ethernet Driver (AUTOSAR BSW module) WEthTrcv Wireless Ethernet Transceiver (AUTOSAR BSW module)

FCS Frame Check Sequence

ISR Interrupt Service Routine

*Abbreviation / Acronym:*

7 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

<span id="page-7-0"></span>**3 Related documentation**

[1] AUTOSAR Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_SWS\_EthernetInterface.pdf

[6] Specification of Wireless Ethernet Transceiver

AUTOSAR\_SWS\_ECUStateManager.pdf

AUTOSAR\_SWS\_EthernetDriver.pdf

[4] Specification of Communication AUTOSAR\_SWS\_COM.pdf

<span id="page-7-6"></span>[5] Specification of Ethernet Interface

<span id="page-7-3"></span>[7] Specification of ECU State Manager

AUTOSAR\_SWS\_Scheduler.pdf

[10] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

[11] Specification of Memory Mapping

[12] Specification of Standard Types

AUTOSAR\_SWS\_MemoryMapping.pdf

AUTOSAR\_SWS\_StandardTypes.pdf

[13] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer.pdf

[14] Specification of Diagnostics Event Manager AUTOSAR\_SWS\_DiagnosticsEventManager.pdf

<span id="page-7-5"></span>[15] Requirements on Vehicle-2-X communication AUTOSAR\_SRS\_V2XCommunication.pdf

<span id="page-7-4"></span>[8] Specification of Ethernet Driver

[9] BSW Scheduler Specification

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] AUTOSAR General Requirements on Basic Software Modules

<span id="page-7-2"></span>[3] AUTOSAR General Specification for Basic Software Modules

AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver.pdf

<span id="page-7-1"></span>**3.1 Input documents** 

8 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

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

9 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

<span id="page-9-0"></span>**4 Constraints and assumptions**

future releases of the AUTOSAR standard.

It is not possible to transmit data which exceeds the available buffer size of the

integration with TCP/IP) can be extended in future releases of the AUTOSAR

communication as defined by ETSI. Extension to other regions are planned for

implemented as "draft" in this software specification. Refer to chapter 10 for

The V2X modules follow the guidance regarding the Day-1 scenarios defined

 AUTOSAR supports currently only wireless communication using IEEE 802.11p. Other 802.11 standards (e.g. for infrastructure networks and

by the Basic System Standards Profile from Car-2-Car-Consortium. AUTOSAR R20-11 only focuses on the European version of car-to-car

The Microcontroller Abstraction Layer Multi-Core Distribution Concept is

The Wireless Ethernet Driver is intended to be used for wireless access of customer hardware (Access Point) and for wireless access of Vehicle-2-X (V2X) applications /

<span id="page-9-1"></span>**4.1 Limitations**

used controller.

more information.

<span id="page-9-2"></span>**4.2 Applicability to car domains**

BSW Modules (using a meshed network).

standard.

10 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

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

Wireless Ethernet driver shall use services of other MCAL drivers (e.g. SPI).⌋()

**Implementation hint**: If the Wireless Ethernet driver uses services of other MCAL drivers (e.g. SPI), it must be ensured that these drivers are up and running before initializing the Wireless Ethernet driver. The sequence of initialization of different

implemented in a non-blocking manner. In cases where the action can be performed immediately and atomically, the confirmation is reported in the request function's return code. Alternatively, the initiation of an action is performed by a call to a

'request' function and the result of the action is reported by a corresponding 'confirm'

Ethernet Driver module shall not use any service of other drivers.⌋()

**[SWS\_WEth\_10003]** ⌈ If an off-chip Wireless Ethernet controller is used<sup>1</sup>

**[SWS\_WEth\_10004]** ⌈ All the Wireless Ethernet driver interfaces shall be

11 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

In this case the Wireless Ethernet driver is not any more part of the µC abstraction layer but put part of the ECU abstraction layer. Therefore it is (theoretically) allowed to use any µC abstraction layer

AUTOSAR CP R20-11

, the

<span id="page-11-0"></span>**6 Requirements traceability**

the SWS Ethernet Driver [\[8\].](#page-7-4)

C2C-CC Basic System Profile

transmitted

SRS\_V2X\_00245 The V2X system shall support per-packet transmission power control

rule

SRS\_BSW\_00487 Errors for module initialization shall follow a naming

SRS\_V2X\_00010 The implementation of the V2X system shall follow

SRS\_V2X\_00242 The V2Xsystem shall manage CAM transmission in

SRS\_V2X\_00451 The V2X system's access layer shall be compliant to

such a way, that no outdated CAM will be

the ETSI Harmonized Channel Specifications

Requirement IDs within this document have an encoding to state where each

- SWS items starting with a leading 0 (SWS\_WEth\_0xxxx) are inherited from

- SWS items starting with a leading 1 (SWS\_WEth\_1xxxx) are module specific

- SWS items starting with a leading 2 (SWS\_WEth\_2xxxx) are inherited from

**Requirement Description Satisfied by**

additional guidance given by C2C-CC requirements

**Note:**

requirement has its origin:

and not inherited.

12 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

AUTOSAR CP R20-11

SWS\_WEth\_10039, SWS\_WEth\_10046

SWS\_WEth\_20235

SWS\_WEth\_20242

SWS\_WEth\_10013, SWS\_WEth\_10051

SWS\_WEth\_10069

<span id="page-12-0"></span>**7 Functional specification**

**7.1 Wireless Ethernet BSW stack**

scheme as described in the Ethernet Driver, [\[8\].](#page-7-4)

<span id="page-12-1"></span>contents as a parameter.

**7.1.1 Indexing scheme**

<span id="page-12-3"></span>**7.1.2 Transceiver configuration**

**7.1.3 General Requirements**

module implementations.

API WEth\_WriteTrcvRegs to the transceiver.⌋()

<span id="page-12-4"></span>API WEth\_ReadTrcvRegs from the transceiver.⌋()

<span id="page-12-2"></span>performance.

The Wireless Ethernet driver provides communications access to the radio for wireless communications. On transmission the driver writes the packet into an appropriate buffer inside the Wireless Ethernet driver, on packet reception the Wireless Ethernet driver calls the receive packet callback function with the packet

As part of the AUTOSAR Layered Software Architecture (see [Figure 1-1\)](#page-4-1), the Wireless Ethernet BSW modules also form a layered software stack. The Ethernet Interface (EthIf) module accesses several controllers using the Wireless Ethernet Driver layer, which can be made up of several Wireless Ethernet Driver modules.

The Wireless Ethernet Driver supports Multi Core distribution for improved

Users of the Wireless Ethernet Driver identify controller resources using an indexing

**[SWS\_WEth\_00003]** ⌈The Wireless Ethernet Driver is using a zero-based index to abstract the access for upper software layers. The parameter WEth\_CtrlId within

**[SWS\_WEth\_00004]** ⌈A buffer index (BufId) indentifies a Wireless Ethernet buffer processed by Wireless Ethernet Driver API functions. Each controller's buffers are identified by buffer indexes 0 to (n-1) where n is the number of buffers processed by the corresponding controller. Buffer indexes are valid within a tuple <CtrlId, BufId> only. A BufId uniquely identifies the buffer used for a Wireless Ethernet Driver. ⌋()

**[SWS\_WEth\_10007]** ⌈The Wireless Ethernet Driver shall provide an API that enables the Wireless Ethernet Transceiver to set the general radio specific parameters via an

**[SWS\_WEth\_10008]** ⌈The Wireless Ethernet Driver shall provide an API that enables the Wireless Ethernet Transceiver to get the general radio specific parameters via an

configuration corresponds to parameter CtrlId used in the API. ⌋()

13 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

This chapter lists requirements that shall be fulfilled by Wireless Ethernet Driver

The Wireless Ethernet Driver module environment comprises all modules which are

**[SWS\_WEth\_10009]** ⌈For reception the Wireless Ethernet Controller shall enable hardware capabilities to discard frames with incorrect Frame Check Sequence

**[SWS\_WEth\_00243]** ⌈Wireless Ethernet Driver shall call EthIf\_TxConfirmation to indicate a successful transmission from the Interrupt routine (if the notification has

**[SWS\_WEth\_00244]** ⌈Wireless Ethernet Driver shall call EthIf\_RxIndication to

For the Wireless Ethernet Driver it is important to be able to configure the transmission and the reception parameters for a destined radio of the Wireless Ethernet Transceiver. This is not only needed as general configuration for the radio (e.g. for access points), it is also necessary to be able to configure the parameters on

The Wireless Ethernet Driver shall provide an API WEth\_GetBufWRxParams that

WEth\_BufWRxParamIdType of the access layer properties of a received packet. ⌋ ( )

The Wireless Ethernet Driver shall provide an API WEth\_GetBufWTxParams that can

WEth\_BufWTxParamIdType of the access layer properties of a received packet. ⌋ ( )

The Wireless Ethernet Driver shall provide an API WEth\_SetBufWTxParams that

WEth\_BufWTxParamIdType of the access layer properties for a packet to be sent.

calling interfaces of the Wireless Ethernet Driver module.

<span id="page-13-0"></span>indicate a successful reception from the Interrupt routine.⌋()

a per-packet-base (e.g. for 802.11p meshed networks).

can provide a list of buffer based reception parameters. ⌋()

provide a list of buffer based transmission parameters. ⌋()

sets a list of buffer based transmission parameters. ⌋()

The API WEth\_GetBufWRxParams shall read properties of type

The API WEth\_GetBufWTxParams shall read properties of type

The API WEth\_SetBufWTxParams shall set properties of type

**7.1.4 Controller on-packet-base parameters**

(FCS). ⌋()

been enabled).⌋()

**[SWS\_WEth\_10005]** ⌈

**[SWS\_WEth\_10038]** ⌈

**[SWS\_WEth\_10037]** ⌈

**[SWS\_WEth\_10045]** ⌈

**[SWS\_WEth\_10006]** ⌈

**[SWS\_WEth\_10052]** ⌈

⌋ ( )

14 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

<span id="page-14-0"></span>**7.1.5 Key/Value Parameter Mapping**

for the list of corresponding values.

mapping for the corresponding values:

For unique reference to transmission and reception parameters of a sent or received

Functions using the type WEth\_BufWRxParamIdType shall use a list of uint32 values

Functions using the type WEth\_BufWRxParamIdType shall use the following type

Functions using the type WEth\_BufWTxParamIdType shall use a list of uint32 values

Functions using the WEth\_BufWTxParamIdType shall use the following type

*ParamId ParamValue Type*

WETH\_BUFWTXPID\_POWER uint8 WETH\_BUFWTXPID\_CHANNEL\_ID uint16 WETH\_BUFWTXPID\_QUEUE\_ID uint8 WETH\_BUFWTXPID\_TRANSACTION\_ID\_16 uint16 WETH\_BUFWTXPID\_ANTENNA\_ID uint8

<span id="page-14-1"></span>**7.1.6 V2X Specific Controller Requirements**

WEth packet, unique enumeration IDs shall be used within this module.

*ParamId ParamValue Type*

WETH\_BUFWRXPID\_RSSI uint8 WETH\_BUFWRXPID\_CHANNEL\_ID uint16 WETH\_BUFWRXPID\_FREQ uint16 WETH\_BUFWRXPID\_TRANSACTION\_ID\_32 uint32 WETH\_BUFWRXPID\_ANTENNA\_ID uint8

**[SWS\_WEth\_10064]** ⌈

**[SWS\_WEth\_10065]** ⌈

**[SWS\_WEth\_10066]** ⌈

**[SWS\_WEth\_10067]** ⌈

**[SWS\_WEth\_10068]** ⌈

**[SWS\_WEth\_10069]** ⌈

⌋ (SRS\_V2X\_00451)

Communication Stack [\[15\].](#page-7-5)

for the list of corresponding values.

mapping for the corresponding values:

⌋ ( )

⌋ ( )

⌋ ( )

⌋ ( )

⌋ ( )

15 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

The following requirements are only valid for WEth Controllers used within the V2X

The WEth module shall support at least the following DCC-Profiles defined inside

The WEth module shall discard a message with the DCC-Profile ID DP2 in the DCC\_Access queues if a new message with the DCC-Profile ID DP2 arrives in the

The Wireless Ethernet Driver shall flush the transmit queues during a pseudonym change (call of WEth\_SetPhysAddr), to avoid transmitting packets with an old

Section 7.x "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types, which

Based on this foundation, the following section specifies particular errors arranged in

In case development error detection is enabled for the Wireless Ethernet Driver

module: The Wireless Ethernet Driver module shall check API parameters for validity

*Type of error Related error code Error value*

Invalid controller index WETH\_E\_INV\_CTRL\_ID 0x01

WEth module was not initialized WETH\_E\_UNINIT 0x02

Invalid pointer in parameter list WETH\_E\_PARAM\_POINTER 0x03

DP3: used for other low priority messages with TC > 2

**[SWS\_WEth\_20235]** ⌈

⌋ (SRS\_V2X\_00010)

**[SWS\_WEth\_20242]** ⌈

**[SWS\_WEth\_10073]** ⌈

**7.2 Error classification**

may occur in BSW modules.

**7.2.1 Development Errors**

**[SWS\_WEth\_00008]** ⌈

**[SWS\_WEth\_00016]**⌈

⌋()

<span id="page-15-1"></span>the respective subsections below.

and report detected errors to the DET. ⌋()

<span id="page-15-0"></span>pseudonym. ⌋ ( )

[\[18\]:](#page-8-2) DP0, DP1, DP2 and DP3. DP0, used for TC = 0 DP1: used for TC = 1 DP2: used for TC = *2*

DCC\_Access queues.⌋ (SRS\_V2X\_00242)

16 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

<span id="page-16-0"></span>**7.2.2 Runtime Errors**

**7.2.3 Transient Faults**

<span id="page-16-1"></span>There are no runtime errors.

<span id="page-16-2"></span>There are no transient faults.

**7.2.4 Production Errors**

<span id="page-16-3"></span>There are no production errors.

**7.2.5 Extended Production Errors**

included in the module via Dem.h.

*Error Name:* WETH\_E\_ACCESS

*Short Description:* Wireless Ethernet Controller Access Failure.

the WEth\_MainFunction..

**[SWS\_WEth\_00173]** ⌈

*Detection Criteria:*

⌋()

*Secondary Parameters:* None. *Time Required:* None. *Monitor Frequency* None.

17 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

Extended production errors are handled as events of the Diagnostic Event Manager.

assigned externally by the configuration of the Diagnostic Event Manager, and are

*Long Description:* Monitors the access to the Wireless Ethernet Controller in the context of

Fail When polling for state changes of the Wireless Ethernet

DEM\_EVENT\_STATUS\_PREFAILED to DEM. Pass When polling for state changes of the Wireless Ethernet

DEM\_EVENT\_STATUS\_PREPASSED to DEM.

production error with event status

production error with event status

Controller fails the module shall report the extended

Controller succeeds the module shall report the extended

The event IDs are defined in the following tables, while the actual values are

<span id="page-17-0"></span>**8 API specification**

18 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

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

19 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

20 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

Rte\_Dem\_Type.h Dem\_EventIdType

Rte\_Dem\_Type.h Dem\_EventStatusType

*Module Header File Imported Type*

Eth Eth\_GeneralTypes.h Eth\_BufIdxType

ComStack\_Types ComStack\_Types.h BufReq\_ReturnType

<span id="page-19-0"></span>**8.1 Imported types** 

**[SWS\_WEth\_00026]**⌈

Dem

«module» WEth\_GeneralTypes

In this chapter all types included from the following modules are listed:

AUTOSAR CP R20-11

WEth\_GeneralTypes

«realize»

Eth\_GeneralTypes.h Eth\_DataType

Eth\_GeneralTypes.h Eth\_FrameType

Eth\_GeneralTypes.h Eth\_ModeType

Std

<span id="page-20-0"></span>⌋()

**8.2 Type definitions**

«type» Platform\_Types::uint8 «range» + 0..255

«enumeration» WEth\_GeneralTypes:: WEthTrcv\_SetChanRxParamIdType WETHTRCV\_SETCHRXPID\_BITRATE = 0x00 WETHTRCV\_SETCHRXPID\_BANDWIDTH = 0x01 WETHTRCV\_SETCHRXPID\_FREQ = 0x02 WETHTRCV\_SETCHRXPID\_CSPWRTRESH = 0x03 WETHTRCV\_SETCHRXPID\_RADIO\_MODE = 0x04 WETHTRCV\_SETCHRXPID\_ANTENNA = 0x05

«structure» WEthTrcv\_TxQConfigType «bswNoModeledType» + AIFS + CWMAX + CWMIN + TXOP

«enumeration» WEth\_GeneralTypes::WEthTrcv\_SetRadioParamIdType WETHTRCV\_SETRADIOPID\_SEL\_TRCV\_CHCFG = 0x01 WETHTRCV\_SETRADIOPID\_SET\_CHCFGID = 0x02 WETHTRCV\_SETRADIOPID\_TOLLINGZONE\_INFO = 0x03*<sup>A</sup>*

> «structure» WEthTrcv\_Types:: WEthTrcv\_ConfigType

Eth\_GeneralTypes.h Eth\_RxStatusType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

«type» WEth\_GeneralTypes::WEthTrcv\_RadioModeType + WETHTRCV\_MODE\_OFF: uint32 = 0x00 + WETHTRCV\_MODE\_RX: uint32 = 0x01 + WETHTRCV\_MODE\_RX\_TX: uint32 = 0x03 + WETHTRCV\_MODE\_SWITCHED: uint32 = 0x04 + WETHTRCV\_MODE\_TX: uint32 = 0x02

«type» Platform\_Types:: uint32 «range» + 0..4294967295

+ 0x00000005..0xFFFFFFFF: uint32

«range»

«enumeration» WEth\_GeneralTypes::WEth\_BufWTxParamIdType WETH\_BUFWTXPID\_POWER = 0x00 WETH\_BUFWTXPID\_CHANNEL\_ID = 0x01 WETH\_BUFWTXPID\_QUEUE\_ID = 0x02 WETH\_BUFWTXPID\_TRANSACTION\_ID\_16 = 0x03 WETH\_BUFWTXPID\_ANTENNA\_ID = 0x04

Eth\_GeneralTypes.h Eth\_FilterActionType

21 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

«enumeration» WEth\_GeneralTypes:: WEthTrcv\_GetChanRxParamIdType WETHTRCV\_GETCHRXPID\_CBR = 0x00 WETHTRCV\_GETCHRXPID\_CIT = 0x01

> «structure» WEth\_Types:: WEth\_ConfigType

«enumeration» WEth\_GeneralTypes::WEthTrcv\_SetChanTxParamIdType WETHTRCV\_SETCHTXPID\_BITRATE = 0x00 WETHTRCV\_SETCHTXPID\_BANDWIDTH = 0x01 WETHTRCV\_SETCHTXPID\_TXPOWER = 0x02 WETHTRCV\_SETCHTXPID\_DCC\_CBR = 0x03 WETHTRCV\_SETCHTXPID\_TXQSEL = 0x04 WETHTRCV\_SETCHTXPID\_TXQCFG\_AIFSN = 0x05 WETHTRCV\_SETCHTXPID\_TXQCFG\_CWMIN = 0x06 WETHTRCV\_SETCHTXPID\_TXQCFG\_CWMAX = 0x07 WETHTRCV\_SETCHTXPID\_TXQCFG\_TXOP = 0x08 WETHTRCV\_SETCHTXPID\_RADIO\_MODE = 0x09 WETHTRCV\_SETCHTXPID\_ANTENNA = 0x0A WETHTRCV\_SETCHTXPID\_PACKET\_INTERVAL = 0x0C WETHTRCV\_SETCHTXPID\_DCC\_STATE = 0x0D

«type» WEth\_GeneralTypes:: WEthTrcv\_TxPwrLvlType «range» + 0..399: uint16 + 400..65535: uint16

«type» Platform\_Types:: uint16 «range» + 0..65535

«type» WEth\_GeneralTypes:: WEthTrcv\_RssiType + 0..399: uint16 + 400..65535: uint16 AUTOSAR CP R20-11

«type» WEth\_GeneralTypes:: WEthTrcv\_BandwidthType + WETHTRCV\_BW\_10MHz: uint32 = 0x01 + WETHTRCV\_BW\_20MHz: uint32 = 0x02 + WETHTRCV\_BW\_40MHz: uint32 = 0x03 + WETHTRCV\_BW\_5MHz: uint32 = 0x00

«range» + 0x0000004..0xFFFFFFF: uint32

«enumeration» WEth\_GeneralTypes::WEth\_BufWRxParamIdType WETH\_BUFWRXPID\_RSSI = 0x00 WETH\_BUFWRXPID\_CHANNEL\_ID = 0x01 WETH\_BUFWRXPID\_FREQ = 0x02 WETH\_BUFWRXPID\_TRANSACTION\_ID\_32 = 0x03 WETH\_BUFWRXPID\_ANTENNA\_ID = 0x04

«enumeration» WEth\_Types::WEth\_BufWRxParamIdType

WETH\_BUFWRXPID\_TRANSACTION\_ID\_32 = 0x03 WETH\_BUFWRXPID\_ANTENNA\_ID = 0x04

> «structure» WEth\_Types:: WEth\_ConfigType

WETH\_BUFWRXPID\_RSSI = 0x00 WETH\_BUFWRXPID\_CHANNEL\_ID = 0x01 WETH\_BUFWRXPID\_FREQ = 0x02

*uint32*

«type» WEthTrcv\_Types::WEthTrcv\_BandwidthType + WETHTRCV\_BW\_10MHz: uint32 = 0x01 + WETHTRCV\_BW\_20MHz: uint32 = 0x02 + WETHTRCV\_BW\_40MHz: uint32 = 0x03 + WETHTRCV\_BW\_5MHz: uint32 = 0x00

> «enumeration» WEthTrcv\_Types:: WEthTrcv\_GetChanRxParamIdType WETHTRCV\_GETCHRXPID\_CBR = 0x00 WETHTRCV\_GETCHRXPID\_CIT = 0x01

<span id="page-21-0"></span>**8.2.1 WEth\_ConfigType**

*Kind* Structure

*Available via* WEth.h

⌋()

*Name* WEth\_ConfigType

**[SWS\_WEth\_10011]**⌈

«enumeration» WEthTrcv\_Types::WEthTrcv\_SetChanRxParamIdType WETHTRCV\_SETCHRXPID\_BITRATE = 0x00 WETHTRCV\_SETCHRXPID\_BANDWIDTH = 0x01 WETHTRCV\_SETCHRXPID\_FREQ = 0x02 WETHTRCV\_SETCHRXPID\_CSPWRTRESH = 0x03 WETHTRCV\_SETCHRXPID\_RADIO\_MODE = 0x04 WETHTRCV\_SETCHRXPID\_ANTENNA = 0x05

«enumeration» WEth\_Types::WEth\_BufWTxParamIdType

+ 0x0000004..0xFFFFFFF: uint32

WETH\_BUFWTXPID\_POWER = 0x00 WETH\_BUFWTXPID\_CHANNEL\_ID = 0x01 WETH\_BUFWTXPID\_QUEUE\_ID = 0x02 WETH\_BUFWTXPID\_TRANSACTION\_ID\_16 = 0x03 WETH\_BUFWTXPID\_ANTENNA\_ID = 0x04

«range»

22 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

*Description* Implementation specific structure of the post build configuration

AUTOSAR CP R20-11

*uint16*

«type» WEthTrcv\_Types:: WEthTrcv\_TxPwrLvlType

«range» + 0..399: uint16 + 400..65535: uint16

«enumeration» WEthTrcv\_Types::WEthTrcv\_SetChanTxParamIdType WETHTRCV\_SETCHTXPID\_BITRATE = 0x00 WETHTRCV\_SETCHTXPID\_BANDWIDTH = 0x01 WETHTRCV\_SETCHTXPID\_TXPOWER = 0x02 WETHTRCV\_SETCHTXPID\_DCC\_CBR = 0x03 WETHTRCV\_SETCHTXPID\_TXQSEL = 0x04 WETHTRCV\_SETCHTXPID\_TXQCFG\_AIFSN = 0x05 WETHTRCV\_SETCHTXPID\_TXQCFG\_CWMIN = 0x06 WETHTRCV\_SETCHTXPID\_TXQCFG\_CWMAX = 0x07 WETHTRCV\_SETCHTXPID\_TXQCFG\_TXOP = 0x08 WETHTRCV\_SETCHTXPID\_RADIO\_MODE = 0x09 WETHTRCV\_SETCHTXPID\_ANTENNA = 0x0A WETHTRCV\_SETCHTXPID\_PACKET\_INTERVAL = 0x0C WETHTRCV\_SETCHTXPID\_DCC\_STATE = 0x0D

Parameter Id for Channel Id. Channel Id values are specified within IEEE 802.11-2012

Parameter Id for Channel Id. Channel Id values are specified within IEEE 802.11-2012

<span id="page-22-0"></span>**8.2.2 WEth\_BufWRxParamIdType**

*Name* WEth\_BufWRxParamIdType

WETH\_BUFWRXPID\_

WETH\_BUFWRXPID\_

WETH\_BUFWRXPID\_

*via* WEth\_GeneralTypes.h

**8.2.3 WEth\_BufWTxParamIdType**

*Name* WEth\_BufWTxParamIdType

WETH\_BUFWTXPID\_

WETH\_BUFWTXPID\_

WETH\_BUFWTXPID\_

CHANNEL\_ID 0x01

**[SWS\_WEth\_10013]**⌈

*Kind* Enumeration

CHANNEL\_ID 0x01

**[SWS\_WEth\_10012]**⌈

*Kind* Enumeration

*Range*

*Available* 

<span id="page-22-1"></span>⌋()

*Range*

23 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

QUEUE\_ID 0x02 Queue index for ECDA / DCC queues

POWER 0x00 Parameter Id for transmit power

Annex E.

WETH\_BUFWRXPID\_RSSI 0x00 Parameter Id for RSSI value

ANTENNA\_ID 0x04 Index of the used antenna

*Description* Wireless radio parameters for a packet that has been received.

Annex E.

WETH\_BUFWRXPID\_FREQ 0x02 Frequency on the channel with that the packet

TRANSACTION\_ID\_32 0x03 Unique id of a frame that has been received

has been received

TRANSACTION\_ID\_16 0x03 Unique id of a frame to be transmitted

ANTENNA\_ID 0x04 Index of the used antenna

*Description* Wireless radio parameters for a packet that has to be transmitted.

<span id="page-23-1"></span>This is a list of functions provided for upper layer modules.

)

*Description* Initializes the Wireless Ethernet Driver

void WEth\_Init (

*Parameters (in)* CfgPtr Points to the implementation specific structure

const WEth\_ConfigType\* CfgPtr

WETH\_BUFWTXPID\_

WETH\_BUFWTXPID\_

*via* WEth\_GeneralTypes.h

**8.3 Function definitions**

*Service Name* WEth\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* WEth.h

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Available* 

<span id="page-23-0"></span>⌋(SRS\_V2X\_00245)

**8.3.1 WEth\_Init**

*Syntax*

**[SWS\_WEth\_00027]**⌈

24 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

⌋()

calls. ⌋()

[SWS\_WEth\_00028]⌈

[SWS\_WEth\_00034] ⌈

Disable all controller

frame filter, ...)

[SWS\_WEth\_00029]⌈

[SWS\_WEth\_00039] ⌈

[SWS\_WEth\_00031]⌈

**[SWS\_WEth\_00041]**⌈

*Service ID [hex]* 0x03

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Syntax*

<span id="page-24-0"></span>**8.3.2 WEth\_SetControllerMode**

*Service Name* WEth\_SetControllerMode

)

to WETH\_STATE\_INIT. ⌋()

Clear pending Wireless Ethernet interrupts

delete all pending transmit and receive requests⌋()

Caveat: The API has to be called during initialization. ⌋()

uint8 CtrlId,

Eth\_ModeType CtrlMode

resources that are used by the Wireless Ethernet controller. ⌋()

WEthConfigSet:

25 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

The function shall store the access to the configuration structure for subsequent API

Configure all controller configuration parameters (e.g. interrupts, frame length,

The function shall change the state of the component from WETH\_STATE\_UNINIT

The function shall check the access to the Wirless Ethernet controller. If the check

**[SWS\_WEth\_10002]** ⌈ The function WEth\_Init shall initialize all on-chip hardware

Std\_ReturnType WEth\_SetControllerMode (

fails, the function shall raise the production error WETH\_E\_ACCESS.⌋()

The function shall for all configured Wireless Ethernet controllers in the current

Configure all transmit / receive resources (e.g. buffer initialization)

CtrlId Index of the controller within the context of the Wireless Ethernet

E\_NOT\_OK: controller mode could not be changed

CtrlMode ETH\_MODE\_DOWN: disable the controller ETH\_MODE\_

ACTIVE: enable the controller

Driver

E\_OK: success

Put the controller in the specified mode given in the parameter 'CtrlMode'

Reset all transmit and receive buffers (i.e. ignore all pending

o Upon mode ETH\_MODE\_DOWN the driver shall: Disable the Wireless Ethernet controller

o Upon mode ETH\_MODE\_ACTIVE:

transmission and reception requests)

 Enable all transmit and receive buffers Enable the Wireless Ethernet controller⌋()

If development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

26 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

The function shall check the access to the Wireless Ethernet controller. If the check fails, the function shall raise the production error WETH\_E\_ACCESS and return

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* WEth.h

[SWS\_WEth\_00042] ⌈ The function shall:

[SWS\_WEth\_00043] ⌈

[SWS\_WEth\_00044] ⌈

[SWS\_WEth\_00168] ⌈

E\_NOT\_OK.⌋()

WETH\_E\_INV\_CTRL\_IDX. ⌋()

development error WETH\_E\_UNINIT.⌋()

Type

*Description* Enables / disables the indexed controller

[SWS\_WEth\_00045] ⌈

**[SWS\_WEth\_00046]**⌈

*Service ID [hex]* 0x04

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*Return value* Std\_Return-

*Available via* WEth.h

[SWS\_WEth\_00047] ⌈

[SWS\_WEth\_00048] ⌈

Type

*Description* Obtains the state of the indexed controller

The function shall read the current controller mode. ⌋()

development error WETH\_E\_UNINIT.⌋()

<span id="page-26-0"></span>**8.3.3 WEth\_GetControllerMode**

*Service Name* WEth\_GetControllerMode

)

uint8 CtrlId,

Caveat: The function requires previous controller initialization (WEth\_Init). ⌋()

Std\_ReturnType WEth\_GetControllerMode (

*Parameters (in)* CtrlId Index of the controller within the context of the Wireless Ethernet

*(out)* CtrlModePtr ETH\_MODE\_DOWN: the controller is disabled ETH\_MODE\_ ACTIVE: the controller is enabled

E\_NOT\_OK: controller mode could not be obtained

E\_OK: success

Eth\_ModeType\* CtrlModePtr

Driver

27 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

If development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter CtrlModePtr for being valid. If the check fails, the function shall raise the development

<span id="page-27-0"></span>Caveat: The function requires previous controller initialization (WEth\_Init). ⌋()

void WEth\_GetPhysAddr (

Driver

uint8 CtrlId, uint8\* PhysAddrPtr

[SWS\_WEth\_00049] ⌈

[SWS\_WEth\_00050] ⌈

[SWS\_WEth\_00051] ⌈

**[SWS\_WEth\_00052]**⌈

*Service ID [hex]* 0x08

*(inout)* None

*Parameters (out)* PhysAddr

*Available via* WEth.h

*Return value* void None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Parameters* 

⌋()

**8.3.4 WEth\_GetPhysAddr**

*Service Name* WEth\_GetPhysAddr

)

WETH\_E\_INV\_CTRL\_IDX. ⌋()

error WETH\_E\_PARAM\_POINTER.⌋()

28 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

*Description* Obtains the physical source address used by the indexed controller

*Parameters (in)* CtrlId Index of the controller within the context of the Wireless Ethernet

Ptr Physical source address (MAC address) in network byte order.

[SWS\_WEth\_00053] ⌈

[SWS\_WEth\_00054] ⌈

[SWS\_WEth\_00055] ⌈

[SWS\_WEth\_00056] ⌈

[SWS\_WEth\_00057] ⌈

**[SWS\_WEth\_00151]**⌈

*Service ID [hex]* 0x13

*Parameters (in)*

*Parameters* 

*(inout)* None

*Sync/Async* Synchronous

*Syntax*

**8.3.5 WEth\_SetPhysAddr**

*Service Name* WEth\_SetPhysAddr

)

PhysAddr Ptr

WETH\_E\_INV\_CTRL\_IDX. ⌋()

development error WETH\_E\_UNINIT.⌋()

The function shall read the source address used by the indexed controller. ⌋()

If development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

PhysAddrPtr for being valid. If the check fails, the function shall raise the

<span id="page-28-0"></span>Caveat: The function requires previous controller initialization (WEth\_Init). ⌋()

development error WETH\_E\_PARAM\_POINTER.⌋()

void WEth\_SetPhysAddr (

const uint8\* PhysAddrPtr

*Reentrancy* Non Reentrant for the same CtrlId, reentrant for different

Driver

uint8 CtrlId,

29 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

address) in network byte order.

CtrlId Index of the controller within the context of the Wireless Ethernet

Pointer to memory containing the physical source address (MAC

*Parameters* 

⌋()

*(out)* None

*Return value* None

*Available via* WEth.h

[SWS\_WEth\_00139] ⌈

[SWS\_WEth\_00140] ⌈

[SWS\_WEth\_00141] ⌈

[SWS\_WEth\_00142] ⌈

[SWS\_WEth\_00143] ⌈

**[SWS\_WEth\_00152]**⌈

*Syntax*

*Service ID* 

*[hex]* 0x12

WETH\_E\_INV\_CTRL\_IDX. ⌋()

**8.3.6 WEth\_UpdatePhysAddrFilter**

*Service Name* WEth\_UpdatePhysAddrFilter

)

uint8 CtrlId,

const uint8\* PhysAddrPtr, const uint8\* PhysMaskPtr, Eth\_FilterActionType Action

development error WETH\_E\_UNINIT.⌋()

*Description* Sets the physical source address used by the indexed controller

The function shall update the source address used by the indexed controller. ⌋()

If development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

PhysAddrPtr for being valid. If the check fails, the function shall raise the

<span id="page-29-0"></span>Caveat: The function requires previous controller initialization (WEth\_Init). ⌋()

Std\_ReturnType WEth\_UpdatePhysAddrFilter (

development error WETH\_E\_PARAM\_POINTER.⌋()

30 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

*Sync/Async* Synchronous

PhysAddr Ptr

PhysMask

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

⌋()

⌋()

*(inout)* None

*(out)* None

*Available via* WEth.h

[SWS\_WEth\_00150] ⌈

[SWS\_WEth\_00245]⌈

table or simple pattern matching) ⌋()

driver needs to do this by software.

Std\_- Return-Type

this.

*(in)*

*Reentrancy* Non Reentrant for the same CtrlId, reentrant for different

filter.

CtrlId Index of the context within the Wireless Ethernet Driver

address of the layer 2 Ethernet packet.

E\_OK: filter was successfully changed E\_NOT\_OK: filter could not be changed

Update the physical source address to/from the indexed context filter. If the

Wireless Ethernet Controller is not capable to do the filtering, the software has to do

Ptr Pointer to memory containing the mask value in network byte order.

Action Add or remove the address from the Wireless Ethernet controllers

Pointer to memory containing the physical destination address (MAC address) in network byte order. This is the multicast destination

31 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

Note: Underlying HW mechanism can be used if available. Otherwise the Ethernet

The function shall update the physical address receive filter of the indexed controller.

The Wireless Ethernet driver module will receive a frame when the destination Address match the PhyAddrPtr passed here. (e.g matching can be done via hash

If the matching is positive, the upper layer shall be notified by calling RxIndication()

If development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled the function shall check the parameter

If the physical source address (MAC address) is set to FF:FF:FF: FF:FF:FF, this shall

If this API is used and the hardware does not support filtering, promiscuous mode

If the physical source address (MAC address) is set to 00:00:00: 00:00:00, this shall reduce the filter to the controllers unique unicast MAC address and end promiscuous

PhysAddrPtr for being valid. If the check fails, the function shall raise the

Caveat: The function requires previous controller initialization (Eth\_Init).⌋()

development error WETH\_E\_PARAM\_POINTER.⌋()

If the matching is negative, the frame shall be discarded. ⌋()

[SWS\_WEth\_00246]⌈

[SWS\_WEth\_00164] ⌈

[SWS\_WEth\_00165] ⌈

[SWS\_WEth\_00166] ⌈

[SWS\_WEth\_00167] ⌈

[SWS\_WEth\_00144] ⌈

[SWS\_WEth\_00146] ⌈

[SWS\_WEth\_00147] ⌈

**[SWS\_WEth\_00077]**⌈

*Syntax*

mode if it was turned on.⌋()

<span id="page-31-0"></span>**8.3.7 WEth\_ProvideTxBuffer**

*Service Name* WEth\_ProvideTxBuffer

)

uint8 CtrlId, uint8 Priority,

uint8\*\* BufPtr, uint16\* LenBytePtr

completely open the filter. ⌋()

shall be enabled during initialization. ⌋()

WETH\_E\_INV\_CTRL\_IDX. ⌋()

development error WETH\_E\_UNINIT.⌋()

callback.

32 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

BufReq\_ReturnType WEth\_ProvideTxBuffer (

Eth\_BufIdxType\* BufIdPtr,

CtrlId Index of the context within the Wireless Ethernet Driver

BufIdPtr Index to the granted buffer resource. To be used for

queues

BufPtr Pointer to the granted buffer

*Description* Provides access to a transmit buffer of the specified controller

the buffer index returned in the BufIdxPtr parameter. ⌋()

*(inout)* LenBytePtr In: desired length in bytes, out: granted length in bytes

subsequent requests

BUFREQ\_OK: success

Priority Priority value used for selection of different wireless transmit

BUFREQ\_E\_NOT\_OK: default error detected

BUFREQ\_E\_OVFL: requested buffer too large

BUFREQ\_E\_BUSY: all buffers in use

*Service ID [hex]* 0x09

*Parameters (in)*

*Parameters* 

*Parameters (out)*

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Return value* BufReq\_Return-

*Available via* WEth.h

[SWS\_WEth\_00078] ⌈

[SWS\_WEth\_00137] ⌈

[SWS\_WEth\_00079] ⌈

BUFREQ\_E\_OVFL. ⌋()

[SWS\_WEth\_00080] ⌈

WEth\_SetControllerMode. ⌋()

⌋()

Type

33 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

If all available buffers are in use the component shall return BUFREQ\_E\_BUSY. ⌋()

The function shall provide a transmit buffer resource. The Wireless Ethernet Driver shall lock the buffer until it receives a subsequent call of WEth\_Transmit service with

All locked transmit buffers shall be released if the controller is disabled via

If a buffer requested with WEth\_ProvideTxBuffer that is larger than the available buffer length, the buffer shall not be locked but return the available length and

[SWS\_WEth\_00081] ⌈

[SWS\_WEth\_00082] ⌈

[SWS\_WEth\_00083] ⌈

[SWS\_WEth\_00084] ⌈

[SWS\_WEth\_00085] ⌈

[SWS\_WEth\_00086] ⌈

<span id="page-33-0"></span>**8.3.8 WEth\_Transmit**

**[SWS\_WEth\_00087]**⌈

*Service ID [hex]* 0x14

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service Name* WEth\_Transmit

)

WETH\_E\_INV\_CTRL\_IDX. ⌋()

development error WETH\_E\_UNINIT.⌋()

error WETH\_E\_PARAM\_POINTER.⌋()

error WETH\_E\_PARAM\_POINTER.⌋()

WETH\_E\_PARAM\_POINTER.⌋()

34 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

If development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter BufIdxPtr for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter BufPtr for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter LenBytePtr for being valid. If the check fails, the function shall raise the development

Caveat: The function requires previous controller initialization (WEth\_Init). ⌋()

Std\_ReturnType WEth\_Transmit (

Eth\_BufIdxType BufId, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

uint8 CtrlId,

uint16 LenByte,

CtrlId Index of the context within the Wireless Ethernet Driver

LenByte Data length in byte (802.11 Header + Body, not including

PhysAddrPtr Physical target address (MAC address) in network byte

E\_NOT\_OK: transmission failed

BufId Index of the buffer resource

TxConfirmation Activates transmission confirmation

E\_OK: success

The function shall build the Ethernet header with the given physical target address (MAC address) and trigger the transmission of a previously filled transmit buffer. ⌋()

After transmission, the driver needs to release the allocated buffer. It is up to the implementation when the actual buffer release shall occur, e.g. within the context of

the WEth\_TxConfirmation, the WEth\_MainFunction, or during the next

All pending transmit buffers shall be released if the controller is disabled via

FrameType Ethernet frame type

FCS)

order

*Description* Triggers transmission of a previously filled transmit buffer

35 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

If development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function shall raise the

*Parameters (in)*

*Parameters* 

⌋()

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* WEth.h

[SWS\_WEth\_00088] ⌈

WEth\_ProvideTxBuffer.

[SWS\_WEth\_00138] ⌈

[SWS\_WEth\_00090] ⌈

WEth\_SetControllerMode.⌋()

development error WETH\_E\_UNINIT.⌋()

Type

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter BufIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails, the function shall

Caveat: The function requires previous buffer request (WEth\_ProvideTxBuffer). ⌋()

void WEth\_TxConfirmation (

uint8 CtrlId

PhysAddrPtr for being valid. If the check fails, the function shall raise the

development error WETH\_E\_PARAM\_POINTER.⌋()

raise the development error WETH\_E\_INV\_MODE. ⌋()

[SWS\_WEth\_00091] ⌈

[SWS\_WEth\_00092] ⌈

[SWS\_WEth\_00093] ⌈

[SWS\_WEth\_00129] ⌈

[SWS\_WEth\_00094] ⌈

**[SWS\_WEth\_00100]**⌈

*Service ID [hex]* 0x02

*Parameters (inout)* None

*Parameters (out)* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

<span id="page-35-0"></span>**8.3.9 WEth\_TxConfirmation**

*Service Name* WEth\_TxConfirmation

)

WETH\_E\_INV\_CTRL\_IDX. ⌋()

WETH\_E\_INV\_PARAM.⌋()

36 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

*Parameters (in)* CtrlId Index of the controller within the context of the Wireless Ethernet Driver

*Return value* None

*Available via* WEth.h

[SWS\_WEth\_00101] ⌈

[SWS\_WEth\_00102] ⌈

[SWS\_WEth\_00103] ⌈

[SWS\_WEth\_00104] ⌈

[SWS\_WEth\_00134] ⌈

[SWS\_WEth\_00105] ⌈

**[SWS\_WEth\_10063]** ⌈

**8.3.10 WEth\_Receive**

**[SWS\_WEth\_00095]**⌈

*Service Name* WEth\_Receive

WETH\_E\_INV\_CTRL\_IDX. ⌋()

⌋()

service. ⌋()

*Description* Triggers frame transmission confirmation

function the function shall release the buffer resource. ⌋()

raise the development error WETH\_E\_INV\_MODE. ⌋()

<span id="page-36-0"></span>retrieved by the function WEth\_GetBufWTxParams. ⌋()

Caveat: The function requires previous initialization (WEth\_Init). ⌋()

development error WETH\_E\_UNINIT.⌋()

The function shall check all filled transmit buffers for successful transmission. The function issues transmit confirmation for each transmitted frame using the callback function WEthIf\_TxConfirmation if requested by the previous call of WEth\_Transmit

If transmission confirmation was enabled by a previous call to WEth\_Transmit

If development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails, the function shall

The module must ensure that within the interrupt/polling context of this function call, transmission parameters of the wireless channel for the current buffer could be

37 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

Indicates whether a frame has been received and if so, whether more

*Syntax*

*Parameters* 

*Parameters* 

*(out)*

⌋()

*(inout)* None

void WEth\_Receive ( uint8 CtrlId,

)

*Service ID [hex]* 0x05

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Return value* void --

*Available via* WEth.h

[SWS\_WEth\_00096] ⌈

[SWS\_WEth\_00097] ⌈

[SWS\_WEth\_00098] ⌈

[SWS\_WEth\_00132] ⌈

WETH\_E\_INV\_CTRL\_IDX. ⌋()

RxStatus Ptr

*Description* Triggers frame reception.

development error WETH\_E\_UNINIT.⌋()

raise the development error WETH\_E\_INV\_MODE. ⌋()

Eth\_RxStatusType\* RxStatusPtr

*Parameters (in)* CtrlId Index of the context within the Wireless Ethernet Driver

frames are available or frames got lost.

The function shall read the next frame from the receive buffers. The function passes

WEthIf\_RxIndication and indicates if there are more frames in the receive buffers. ⌋()

If development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails, the function shall

the received frame to the Ethernet interface using the callback function

38 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

When calling the callback function WEthIf\_RxIndication broadcast frames shall be

The module must ensure that within the interrupt/polling context of this function call, reception parameters of the wireless channel for the current buffer could be retrieved

Caveat: The function requires previous controller initialization (WEth\_Init). ⌋()

Std\_ReturnType WEth\_GetWEtherStats32 (

[SWS\_WEth\_00153] ⌈

[SWS\_WEth\_00099] ⌈

**[SWS\_WEth\_10061]** ⌈

**[SWS\_WEth\_10070]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*[hex]* 0x15

indicated to the Ethernet Interface (see [6]). ⌋()

<span id="page-38-0"></span>by the function WEth\_GetBufWRxParams. ⌋()

uint8 CtrlId,

*Return value* Std\_ReturnType E\_OK: success

uint32\* WEtherStats

**8.3.11 WEth\_GetWEtherStats32**

*Name* WEth\_GetWEtherStats32

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

39 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

Returns the following list according to IEEE 802.11-2012, where the maximal possible value shall denote an invalid value, e.g. if this counter is not available: 1. dot11STAStatisticsTransmittedFragmentCount 2. dot11STAStatisticsGroup TransmittedFrameCount 3. dot11STAStatisticsFailedCount 4. dot11STAStatistics RetryCount 5. dot11STAStatisticsMultipleRetryCount 6. dot11STAStatisticsFrame DuplicateCount 7. dot11STAStatisticsRTSSuccessCount 8. dot11STAStatistics

E\_NOT\_OK: drop counter could not be obtained

*(in)* CtrlId Index of the context within the Wireless Ethernet driver

*(out)* WEtherStats List of values according to IEEE 802.11-2012

RTSFailureCount 9. dot11STAStatisticsACKFailureCount 10. dot11STAStatisticsQos

dot11STAStatisticsQosRetryCount 13. dot11STAStatisticsQosMultipleRetryCount 14.

TransmittedFragmentCount 11. dot11STAStatisticsQosFailedCount 12.

dot11STAStatisticsQosFrameDuplicateCount 15. dot11STAStatisticsQos RTSSuccessCount 16. dot11STAStatisticsQosRTSFailureCount 17.

ReceivedCount 22. dot11STAStatisticsQosRetriesReceivedCount 23.

FrameCount 25. dot11STAStatisticsFCSErrorCount 26. dot11STAStatistics TransmittedFrameCount 27. dot11STAStatisticsRSNAStatsCMACICVErrors 28. dot11STAStatisticsRSNAStatsCMACReplays 29. dot11STAStatisticsRSNAStats RobustMgmtCCMPReplays 30. dot11STAStatisticsRSNAStatsTKIPICVErrors 31. dot11STAStatisticsRSNAStatsTKIPReplays 32. dot11STAStatisticsRSNAStats CCMPDecryptErrors 33. dot11STAStatisticsRSNAStatsCCMPReplays 34. dot11STAStatisticsTransmittedAMSDUCount 35. dot11STAStatisticsFailed AMSDUCount 36. dot11STAStatisticsRetryAMSDUCount 37. dot11STAStatistics MultipleRetryAMSDUCount 38. dot11STAStatisticsAMSDUAckFailureCount 39. dot11STAStatisticsReceivedAMSDUCount 40. dot11STAStatisticsTransmitted AMPDUCount 41. dot11STAStatisticsTransmittedMPDUsInAMPDUCount 42. dot11STAStatisticsAMPDUReceivedCount 43. dot11STAStatisticsMPDUInReceived

AMPDUCount 44. dot11STAStatisticsAMPDUDelimiterCRCErrorCount 45. dot11STAStatisticsImplicitBARFailureCount 46. dot11STAStatisticsExplicit BARFailureCount 47. dot11STAStatisticsChannelWidthSwitchCount 48.

57. dot11STAStatisticsDualCTSSuccessCount 58. dot11STAStatisticsDual CTSFailureCount 59. dot11STAStatisticsRTSLSIGSuccessCount 60.

dot11STAStatisticsnonSTBCCTSFailureCount

*Available via* WEth.h

2012 (C.3) are supported.

[SWS\_WEth\_00235] ⌈

[SWS\_WEth\_00236] ⌈

controller according to [\[17\].](#page-8-3) ⌋()

development error WETH\_E\_UNINIT.⌋()

⌋()

dot11STAStatisticsTwentyMHzFrameTransmittedCount 49. dot11STAStatisticsForty MHzFrameTransmittedCount 50. dot11STAStatisticsTwentyMHzFrameReceived Count 51. dot11STAStatisticsFortyMHzFrameReceivedCount 52. dot11STAStatistics PSMPUTTGrantDuration 53. dot11STAStatisticsPSMPUTTUsedDuration 54. dot11STAStatisticsGrantedRDGUsedCount 55. dot11STAStatisticsGranted

RDGUnusedCount 56. dot11STAStatisticsTransmittedFramesInGrantedRDGCount

dot11STAStatisticsRTSLSIGFailureCount 61. dot11STAStatisticsBeamformingFrame Count 62. dot11STAStatisticsSTBCCTSSuccessCount 63. dot11STAStatistics STBCCTSFailureCount 64. dot11STAStatisticsnonSTBCCTSSuccessCount 65.

dot11STAStatisticsQosACKFailureCount 18. dot11STAStatisticsQosReceived FragmentCount 19. dot11STAStatisticsQosTransmittedFrameCount 20.

dot11STAStatisticsQosDiscardedFrameCount 21. dot11STAStatisticsQosMPDUs

dot11STAStatisticsReceivedFragmentCount 24. dot11STAStatisticsGroupReceived

40 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

**Note:** Only Counter32 values from the list Dot11STAStatisticsReportEntry in 802.11-

**[SWS\_WEth\_00234]** ⌈The function shall read a list of values from the indexed

If development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter RxStats for being valid. If the check fails, the function shall raise the development

The function WEth\_GetWEthertStats32 shall be pre compile time configurable On/Off

<span id="page-40-0"></span>by the configuration parameter: WEthGetWEtherStatsApi. ⌋()

Std\_ReturnType WEth\_GetWEtherStats64 (

WETH\_E\_INV\_CTRL\_IDX. ⌋()

error WETH\_E\_PARAM\_POINTER.⌋()

**8.3.12 WEth\_GetWEtherStats64**

*Name* WEth\_GetWEtherStats64

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

uint8 CtrlId,

*Return value* Std\_ReturnType E\_OK: success

uint64\* WEtherStats

[SWS\_WEth\_00237] ⌈

**[SWS\_WEth\_00238]** ⌈

**[SWS\_WEth\_10024]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*[hex]* 0xe0

41 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

Returns the following list according to IEEE 802.11-2012, where the maximal possible value shall denote an invalid value, e.g. if this counter is not available: 1. dot11STAStatisticsTransmittedOctetsInAMSDUCount 2. dot11STAStatisticsReceived OctetsInAMSDUCount 3. dot11STAStatisticsTransmittedOctetsInAMPDUCount 4.

E\_NOT\_OK: drop counter could not be obtained

*(in)* CtrlId Index of the context within the Wireless Ethernet driver

*(out)* WEtherStats List of values according to IEEE 802.11-2012

dot11STAStatisticsReceivedOctetsInAMPDUCount 5. dot11STAStatisticsTransmitted

**Note:** Only Counter64 values from the list Dot11STAStatisticsReportEntry in 802.11-

The function shall read a list of values from the indexed controller according to [\[17\].](#page-8-3)

If development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter RxStats for being valid. If the check fails, the function shall raise the development

The function WEth\_GetWEthertStats64 shall be pre compile time configurable On/Off

<span id="page-41-0"></span>by the configuration parameter: WEthGetWEtherStatsApi. ⌋()

uint8 CtrlId, uint8 TrcvId, uint8 RadioId,

uint8 NumRegs

const uint32\* RegIds, const uint32\* RegVals,

OctetsInGrantedRDGCount

*Available via* WEth.h

2012 (C.3) are supported.

**[SWS\_WEth\_10026]** ⌈

[SWS\_WEth\_10235] ⌈

[SWS\_WEth\_10236] ⌈

[SWS\_WEth\_10237] ⌈

**[SWS\_WEth\_10027]** ⌈

**[SWS\_WEth\_10028]**⌈

*Syntax*

**8.3.13 WEth\_WriteTrcvRegs**

*Service Name* WEth\_WriteTrcvRegs

)

WETH\_E\_INV\_CTRL\_IDX. ⌋()

development error WETH\_E\_UNINIT.⌋()

error WETH\_E\_PARAM\_POINTER.⌋()

⌋()

⌋()

42 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

Std\_ReturnType WEth\_WriteTrcvRegs (

CtrlId Index of the controller within the context of the Ethernet

TrcvId Index of the transceiver on the destined bus

RadioId Index of the Transceiver's Radio Module

RegIds List of Index of the transceiver registers

NumRegs Number of Registers/Values

RegVals Value to be written into the indexed register

E\_OK: Service accepted E\_NOT\_OK: Service denied

*Description* Configures a transceivers registers or triggers a function offered by the receiver

The function shall write the specified parameters in the transceivers registers for the indexed radio through a controller specific bus interface of the indexed controller. ⌋()

If development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function shall raise the

Driver

*Service ID [hex]* 0x30

*Parameters (in)*

*Parameters* 

⌋()

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* WEth.h

**[SWS\_WEth\_00059]** ⌈

[SWS\_WEth\_00060] ⌈

[SWS\_WEth\_00061] ⌈

Type

development error WETH\_E\_UNINIT.⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

43 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

Caveat: The function requires previous controller initialization (WEth\_Init). ⌋()

If development error detection is enabled: the function shall check the parameter RegIds for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter RegVals for being valid. If the check fails, the function shall raise the development

Std\_ReturnType WEth\_ReadTrcvRegs (

Driver

uint8 CtrlId, uint8 TrcvId, uint8 RadioId,

uint8 NumRegs

const uint32\* RegIds, uint32\* RegValsPtr,

WETH\_E\_INV\_CTRL\_IDX. ⌋()

error WETH\_E\_PARAM\_POINTER. ⌋()

<span id="page-43-0"></span>error WETH\_E\_PARAM\_POINTER. ⌋()

*Service Name* WEth\_ReadTrcvRegs

)

**8.3.14 WEth\_ReadTrcvRegs**

[SWS\_WEth\_00063] ⌈

**[SWS\_WEth\_10030]** ⌈

**[SWS\_WEth\_10031]** ⌈

**[SWS\_WEth\_10032]**⌈

*Service ID [hex]* 0x31

*Parameters (in)*

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

44 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

NumRegs Number of Registers/Values

CtrlId Index of the controller within the context of the Ethernet

TrcvId Index of the transceiver on the destined bus

RadioId Index of the Transceiver's Radio Module

RegIds Array of Index of the transceiver registers

*Parameters* 

⌋()

*(inout)* None

*Return value* Std\_Return-

*Available via* WEth.h

[SWS\_WEth\_00065] ⌈

indexed controller. ⌋()

[SWS\_WEth\_00066] ⌈

[SWS\_WEth\_00067] ⌈

[SWS\_WEth\_00068] ⌈

[SWS\_WEth\_00070] ⌈

**[SWS\_WEth\_10034]** ⌈

**[SWS\_WEth\_10035]** ⌈

WETH\_E\_INV\_CTRL\_IDX. ⌋()

Type

*Description* Reads a transceiver register

development error WETH\_E\_UNINIT.⌋()

error WETH\_E\_PARAM\_POINTER.⌋()

error WETH\_E\_PARAM\_POINTER. ⌋()

error WETH\_E\_PARAM\_POINTER. ⌋()

*Parameters (out)* RegValsPtr Value to be written into the indexed register

The function shall read the specified transceiver register through the MII of the

If development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter RegValPtr for being valid. If the check fails, the function shall raise the development

Caveat: The function requires previous controller initialization (WEth\_Init). ⌋()

If development error detection is enabled: the function shall check the parameter RegIds for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter RegVals for being valid. If the check fails, the function shall raise the development

E\_OK: Service accepted E\_NOT\_OK: Service denied

45 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

<span id="page-45-0"></span>**8.3.15 WEth\_GetBufWRxParams**

*Service Name* WEth\_GetBufWRxParams

)

uint8 CtrlId,

uint32\* ParamValues, uint8 NumParams

Std\_ReturnType WEth\_GetBufWRxParams (

const WEth\_BufWRxParamIdType\* RxParamIds,

CtrlId Index of the Ethernet controller

*(out)* ParamValues Values of the Parameters requested

*Return value* Std\_ReturnType E\_OK: success

within the context of WEth\_Receive

development error WETH\_E\_UNINIT. ⌋(**SRS\_BSW\_00487**)

RxParamIds IDs of the Parameter that are requested

NumParams Number of Parameters that are requested

E\_NOT\_OK: failed reading parameters

Read out values related to the receive direction for a received packet. For example, this could be RSSI or Channel belonging to one single packet.This API is valid only

**[SWS\_WEth\_10062]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*Available via* WEth.h

**[SWS\_WEth\_10039]** ⌈

*(inout)* None

*(in)*

*[hex]* 0x34

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

46 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

If development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter CtrlId for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

RxParamIds for being valid. If the check fails, the function shall raise the

ParamValues for being valid. If the check fails, the function shall raise the

Std\_ReturnType WEth\_GetBufWTxParams (

const WEth\_BufWTxParamIdType\* TxParamIds,

CtrlId Index of the Ethernet controller

TxParamIds IDs of the Parameter that are requested

NumParams Number of Parameters that are requested

development error WETH\_E\_PARAM\_POINTER. ⌋()

<span id="page-46-0"></span>development error WETH\_E\_PARAM\_POINTER. ⌋()

uint8 CtrlId,

uint32\* ParamValues, uint8 NumParams

**[SWS\_WEth\_10040]** ⌈

**[SWS\_WEth\_10041]** ⌈

**[SWS\_WEth\_10042]** ⌈

**[SWS\_WEth\_10044]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(in)*

*[hex]* 0x35

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**8.3.16 WEth\_GetBufWTxParams**

*Service Name* WEth\_GetBufWTxParams

)

WETH\_E\_INV\_CTRL\_ID. ⌋()

47 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

*(out)* ParamValues Values of the Parameters requested

*Return value* Std\_ReturnType E\_OK: success

E\_NOT\_OK: failed reading parameters

Read out values related to the transmit direction for a transmitted packet. For example, this could be transaction ID belonging to one single packet.This API is

valid only within the context of WEth\_TxConfirmation.

If development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter CtrlId for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

TxParamIds for being valid. If the check fails, the function shall raise the

ParamValues for being valid. If the check fails, the function shall raise the

Std\_ReturnType WEth\_SetBufWTxParams (

const WEth\_BufWTxParamIdType\* TxParamIds,

development error WETH\_E\_UNINIT. ⌋(**SRS\_BSW\_00487**)

development error WETH\_E\_PARAM\_POINTER. ⌋()

<span id="page-47-0"></span>development error WETH\_E\_PARAM\_POINTER. ⌋()

uint8 CtrlId,

uint8 NumParams

Eth\_BufIdxType BufId,

const uint32\* ParamValues,

*Description*

⌋()

*Available via* WEth.h

**[SWS\_WEth\_10046]** ⌈

**[SWS\_WEth\_10047]** ⌈

**[SWS\_WEth\_10048]** ⌈

**[SWS\_WEth\_10049]** ⌈

**[SWS\_WEth\_10051]**⌈

*Syntax*

*Service ID* 

*[hex]* 0x36

*Sync/Async* Synchronous

**8.3.17 WEth\_SetBufWTxParams**

*Service Name* WEth\_SetBufWTxParams

)

WETH\_E\_INV\_CTRL\_ID. ⌋()

48 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

*Reentrancy* Non Reentrant

CtrlId Index of the Ethernet controller

TxParamIds IDs of the Parameter that are provided to the transmit radio

ParamValues Values of the Parameters that are provided to the transmit

NumParams Number of Parameters that are provided to the transmit radio

E\_NOT\_OK: failed setting parameter

Set values related to the transmit direction for a specific buffer (packet to be sent). For example, this can be the desired transmit power or the channel belonging to

BufId Index of the buffer resource

radio

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Available via* WEth.h

⌋(SRS\_V2X\_00245)

**[SWS\_WEth\_10053]** ⌈

**[SWS\_WEth\_10054]** ⌈

**[SWS\_WEth\_10055]** ⌈

**[SWS\_WEth\_10056]** ⌈

WETH\_E\_INV\_CTRL\_ID. ⌋()

WETH\_E\_INV\_PARAM. ⌋()

*Return value* Std\_ReturnType E\_OK: success

one single packet.

development error WETH \_E\_NOT\_INITIALIZED. ⌋()

*(in)*

49 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

If development error detection is enabled: the function shall check that the service WEth\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter CtrlId for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter BufId for being valid. If the check fails, the function shall raise the development error

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

Std\_VersionInfoType\* VersionInfoPtr

Pointer to where to store the version information of this

TxParamIds for being valid. If the check fails, the function shall raise the

ParamValues for being valid. If the check fails, the function shall raise the

void WEth\_GetVersionInfo (

module.

*Description* Returns the version information of this module

development error WETH\_E\_PARAM\_POINTER. ⌋()

development error WETH\_E\_PARAM\_POINTER. ⌋()

<span id="page-49-0"></span>development error WETH\_E\_PARAM\_POINTER. ⌋()

**[SWS\_WEth\_10057]** ⌈

**[SWS\_WEth\_00106]**⌈

*Service ID [hex]* 0x0d

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*(inout)* None

*Return value* None

*Available via* WEth.h

**[SWS\_WEth\_00136]** ⌈

*Parameters (out)* VersionInfo

Ptr

*Parameters* 

⌋()

*Syntax*

**8.3.18 WEth\_GetVersionInfo**

*Service Name* WEth\_GetVersionInfo

)

50 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

If development error detection is enabled: the function shall check the parameter

VersionInfoPtr for being valid. If the check fails, the function shall raise the

<span id="page-50-0"></span>**8.3.19 WEth\_TriggerPriorityQueueTransmit**

*Service Name* WEth\_TriggerPriorityQueueTransmit

*Return value* Std\_ReturnType E\_OK: success

software priority queue.

)

uint8 CtrlId,

uint8 PriorityQueue, uint8 MaxTxPower

Std\_ReturnType WEth\_TriggerPriorityQueueTransmit (

CtrlId Index of the context within the Wireless Ethernet Driver

MaxTxPower Limit the Power of the packet in the Priority Queue

E\_NOT\_OK: transmission failed

*Description* Triggers transmission of a previously filled transmit buffer that is waiting in a

PriorityQueue Index of the Priority Queue

**[SWS\_WEth\_10071]**⌈

*Service ID [hex]* 0x37

*Parameters (in)*

*Parameters* 

<span id="page-50-1"></span>⌋()

*(inout)* None

*Parameters (out)* None

*Available via* WEth.h

**8.4 Call-back notifications**

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

51 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

The Wireless Ethernet Driver does not provide any callback functions.

<span id="page-51-0"></span>**8.5 Scheduled functions**

<span id="page-51-1"></span>**8.5.1 WEth\_MainFunction**

*Name* WEth\_MainFunction

)

*Available via* SchM\_WEth.h

<span id="page-51-2"></span>**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

functionality of the module.

**[SWS\_WEth\_00119]**⌈

*API Function Header* 

EventStatus Dem.h

Dem\_Set-

*File Description*

REPORTING)

void

void WEth\_MainFunction (

**[SWS\_WEth\_00171]**⌈

*Service* 

*Syntax*

*Service ID* 

*Description*

⌋()

*[hex]* 0x0a

52 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

Called by SW-Cs or BSW modules to report monitor status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/DemConfigSet/ DemEventParameter/DemEventReportingType} == STANDARD\_

Support for indirect transmissions (extended frame timing constraints) and mechanisms for channel selection when using multiple channels. Used for polling state changes. Calls EthIf\_CtrlModeIndication when the controller mode changed.

<span id="page-51-3"></span>In this chapter, all external interfaces required from other modules are listed.

This chapter defines all external interfaces, which are required to fulfill the core

Called asynchronously when mode has been read out. Triggered by previous Eth\_SetControllerMode call. Can directly be called within the

EthIf\_Ctrl-Mode-Indication

EthIf\_Rx-

EthIf\_Tx-

<span id="page-52-0"></span>⌋()

<span id="page-52-1"></span>⌋()

EthIf.h

**8.6.2 Optional Interfaces**

functionality of the module.

**8.6.3 Configurable interfaces**

*API Function Header File Description*

**[SWS\_WEth\_00120]**⌈

trigger functions.

Indication EthIf.h Handles a received frame received by the indexed controller

This chapter defines all external interfaces, which are required to fulfill an optional

Confirmation EthIf.h Confirms frame transmission by the indexed controller

Det\_ReportError Det.h Service to report development errors.

The Wireless Ethernet Driver does not use configurable interfaces.

53 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

<span id="page-53-0"></span>**9 Sequence diagrams**

the Ethernet Driver, see sequence diagrams in [\[5\].](#page-7-6)

The Wireless Ethernet Driver will interact with Ethernet Interface in the same way as

54 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

<span id="page-54-0"></span>**10 Configuration specification**

*SWS Item* **ECUC\_WEth\_00037 :** 

*Container Name Multiplicity Scope / Dependency* 

**10.1Containers and configuration parameters**

The following chapters summarize all configuration parameters.

module.

<span id="page-54-2"></span>implementation. ⌋()

**10.1.2 WEth**

*Included Containers* 

*Module Name WEth*

*Post-Build Variant Support* true

<span id="page-54-3"></span>**10.1.1 Variants**

Chapter 10.1 specifies the structure (containers) and the parameters of the WEth

[SWS\_WEth\_00040] ⌈ The Wireless Ethernet Driver module shall reject configurations with partition mappings, which are not supported by the

<span id="page-54-1"></span>Chapter 10.2 specifies additionally published information of the WEth module.

*Module Description* Configuration of the WEth (Wireless Ethernet Driver) module.

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

WEthConfigSet 1 This container contains the configuration parameters and sub

WEthGeneral 1 General configuration of Wireless Ethernet Driver module.

containers of the AUTOSAR WEth module.

55 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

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

+parameter

+parameter

+parameter

WEthVersionInfoApi: EcucBooleanParamDef defaultValue = false

WEthEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

WEthUpdatePhysAddrFilter: EcucBooleanParamDef defaultValue = false

WEth: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

WEthGeneral: EcucParamConfContainerDef

<span id="page-55-0"></span>**10.1.3 WEthConfigSet**

*Parent Container* WEth

*Configuration Parameters* 

*Included Containers* 

*SWS Item* **ECUC\_WEth\_00015 :**  *Container Name* WEthConfigSet

+container

56 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

*Description* This container contains the configuration parameters and sub containers of

the AUTOSAR WEth module.

WEthCtrlConfig 1..\* Configuration of the individual controller

*Container Name Multiplicity Scope / Dependency* 

AUTOSAR CP R20-11

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

<span id="page-56-0"></span>**10.1.4 WEthCtrlConfig**

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* WEthCtrlConfig

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* 0 .. 1522

*SWS Item* **ECUC\_WEth\_00008 :**  *Name* WEthCtrlRxBufLenByte

*Type* EcucIntegerParamDef

*Default value* - *maxLength* 17 *minLength* 17 *regularExpression* --

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_WEth\_00020 :**  *Name* WEthCtrlPhyAddress *Parent Container* WEthCtrlConfig

*Type* EcucStringParamDef

*SWS Item* **ECUC\_WEth\_00006 :**  *Container Name* WEthCtrlConfig *Parent Container* WEthConfigSet

*SWS Item* **ECUC\_WEth\_00007 :** 

*Name* WEthCtrlId *Parent Container* WEthCtrlConfig

*Description* Configuration of the individual controller

*Description* Specifies the instance ID of the configured controller.

*Value Configuration Class Pre-compile time* X All Variants

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Description* Specifies the unique 48-bit physical address (MAC address) of the controller in network byte order.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Limits the maximum receive buffer length (frame length) in bytes.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

Regular Expression: [0-9a-fA-F]{2}[[:-][0-9a-fA-F]{2}]{5}

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

57 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

ECUC partition referenced is a subset of the ECUC partitions where the

*Description* Limits the maximum transmit buffer length (frame length) in bytes.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Scope / Dependency* scope: local

*Parent Container* WEthCtrlConfig

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* WEthCtrlConfig

*Multiplicity* 0..1

*Multiplicity* true

*Post-Build Variant* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 1522

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_WEth\_00009 :**  *Name* WEthCtrlTxBufLenByte

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_WEth\_00013 :**  *Name* WEthRxBufTotal *Parent Container* WEthCtrlConfig

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_WEth\_00014 :**  *Name* WEthTxBufTotal *Parent Container* WEthCtrlConfig

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_WEth\_00039 :**  *Name* WEthCtrlEcucPartitionRef

*Type* Reference to [ EcucPartition ]

*Description* Configures the number of receive buffers.

*Description* Configures the number of transmit buffers.

58 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

*Description* Maps the Wireless Ethernet controller to zero or one ECUC partitions. The

Wireless Ethernet driver is mapped to.

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be

extended by vendor-specific error references.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

0..1

*Container Name Multiplicity Scope / Dependency* 

*Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Included Containers* 

WEthDemEventParameterRef

*Class* 

s

59 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

60 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver WEthCtrlConfig:

+subContainer +reference

WEthCtrlEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

WEthDemEventParameterRefs: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

WEthCtrlId: EcucIntegerParamDef

EcucIntegerParamDef

WEthTxBufTotal: EcucIntegerParamDef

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

<span id="page-59-0"></span>**10.1.5 WEthDemEventParameterRefs**

*SWS Item* **ECUC\_WEth\_00016 :** 

*Container Name* WEthDemEventParameterRefs

min = 0

min = 0 max = 255

EcucParamConfContainerDef

WEthConfigSet: EcucParamConfContainerDef

WEth: EcucModuleDef

lowerMultiplicity = 0 upperMultiplicity = \*

+container

lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

AUTOSAR CP R20-11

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

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

error occurs. The EventId is taken from the referenced

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

specific error references.

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* General configuration of Wireless Ethernet Driver module.

*Description* Reference to the DemEventParameter which shall be issued when the error "Controller access failed" has occured.

*Parent Container* WEthCtrlConfig

*SWS Item* **ECUC\_WEth\_00017 :**  *Name* WETH\_E\_ACCESS

*Parent Container* WEthDemEventParameterRefs

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_WEth\_00001 :** 

*SWS Item* **ECUC\_WEth\_00003 :**  *Name* WEthDevErrorDetect

*Type* EcucBooleanParamDef

OFF.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name* WEthGeneral

*Parent Container* WEthGeneral

<span id="page-60-0"></span>*No Included Containers* 

**10.1.6 WEthGeneral**

*Parent Container* WEth

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Class* 

61 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

*Link time* -- *Post-build time* --

*Description* Switches the Default Error Tracer (Det) detection and notification ON or

true: detection and notification is enabled.

false: detection and notification is disabled.

*SWS Item* **ECUC\_WEth\_00036 :**  *Name* WEthGetWEtherStatsApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_WEth\_00018 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_WEth\_00022 :**  *Name* WEthMainFunctionPeriod

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_WEth\_00019 :**  *Name* WEthUpdatePhysAddrFilter

*Type* EcucBooleanParamDef

*Description* Enables / Disables WEth\_GetWEtherStats\_32 and

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

scheduler.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Enables/Disables optional API WEth\_UpdatePhysAddrFilter.

*Link time* -- *Post-build time* --

WEth\_GetWEtherStats\_64 API.

*Link time* -- *Post-build time* --

present it shall have the Id 0.

*Link time* -- *Post-build time* --

*Description* Specifies the period of main function WEth\_MainFunction in seconds.

Wireless Ethernet driver does not require this information but the BSW

*Description* Specifies the InstanceId of this module instance. If only one instance is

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

*Default value* false *Post-Build Variant Value* false

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Parent Container* WEthGeneral

62 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* WEthGeneral

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*No Included Containers* 

is called in.⌋()

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_WEth\_00004 :**  *Name* WEthVersionInfoApi *Parent Container* WEthGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_WEth\_00038 :**  *Name* WEthEcucPartitionRef

*Type* Reference to [ EcucPartition ]

reference one of these ECUC partitions as well.⌋()

*Description* Enables / Disables version info API.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Maps the Wireless Ethernet driver to zero or multiple ECUC partitions to

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

**[SWS\_WEth\_CONSTR\_00241]** ⌈ The module will operate as an independent instance in each of the partitions, means the called API will only target the partition it

**[SWS\_WEth\_CONSTR\_00242]** ⌈ If WEthEcucPartitionRef references one or more ECUC partitions, WEthCtrlEcucPartitionRef shall have a multiplicity of one and

*Value Configuration Class Pre-compile time* X All Variants

make the modules API available in this partition. The Wireless Ethernet driver will operate as an independent instance in each of the partitions.

63 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver

<span id="page-63-0"></span>**11 Not applicable requirements**

None.

64 of 64 Document ID 798: AUTOSAR\_SWS\_WirelessEthernetDriver