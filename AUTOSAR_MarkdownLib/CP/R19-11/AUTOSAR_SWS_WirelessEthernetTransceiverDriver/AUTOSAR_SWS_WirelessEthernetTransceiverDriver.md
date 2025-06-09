Partition handling released

 Basic Software Multicore Distribution (DRAFT)

Final to published

Editorial changes

Initial Release

Changed Document Status from

Ethernet Transceiver Driver

**Document Title** Specification Wireless

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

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

**Document Identification No** 799

1 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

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

2 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module Ethernet Wireless driver.

*Communication Drivers*.

features of the communication controller.

configuration parameter of the Ethernet Interface.

Wireless Ethernet Driver

> Radio 2 Tx Queue's

Radio 1 Tx Queue's

<span id="page-4-1"></span>Figure 1.1: Wireless Ethernet module overview

This specification specifies the functionality, API and the configuration of the

This indicates the main task of the Wireless Ethernet Transceiver driver:

In the AUTOSAR Layered Software Architecture, the Wireless Ethernet Transceiver driver belongs to the *Microcontroller Abstraction Layer*, or more precisely, to the

Provide to the upper layer (Ethernet Interface) a hardware independent interface comprising multiple equal transceivers. This interface shall be uniform for all

transceivers. Thus, the upper layer (Ethernet Interface) may access the underlying bus system in a uniform manner. The interface provides functionality for initialization, configuration and data transmission. The configuration of the Wireless Ethernet Transceiver driver however is bus specific, since it takes into account the specific

A single Wireless Ethernet Transceiver driver module supports only one type of transceiver hardware. The Wireless Ethernet Transceiver driver's prefix requires a unique namespace. The Ethernet Interface can access different Wireless Ethernet controller types using different Wireless Ethernet Transceiver drivers using this prefix. The decision which driver to use to access a particular transceiver is a

[Figure 1.1](#page-4-1) depicts the lower part of the Wireless Ethernet stack. One Ethernet Interface can access several transceivers using several Wireless Ethernet Transceiver drivers. Each transceiver may support multiple radio configurations.

> Wireless Ethernet Transceiver Driver

> > Radio 2 Config

Radio 1 Config

Software

Hardware

Ethernet Interface

Wireless Ethernet Physical Medium

5 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-5-0"></span>**2 Acronyms and abbreviations**

*Description:*

EthIf Ethernet Interface (AUTOSAR BSW module) Eth Ethernet Driver (AUTOSAR BSW module)

EthTrcv Ethernet Transceiver Driver (AUTOSAR BSW module)

WEth Wireless Ethernet Driver (AUTOSAR BSW module) WEthTrcv Wireless Ethernet Transceiver (AUTOSAR BSW module)

AIFS Arbitration Inter Frame Space

CBR Channel Busy Ratio CIT Channel Idle Time CW Contention Window

ISR Interrupt Service Routine

MCG Module Configuration Generator

DP DCC Profile

*Abbreviation / Acronym:*

6 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-6-0"></span>**3 Related documentation**

[1] AUTOSAR Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_SWS\_EthernetInterface.pdf

<span id="page-6-3"></span>[7] Specification of Ethernet Transceiver Driver

AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_SWS\_MemoryMapping.pdf

AUTOSAR\_SWS\_StandardTypes.pdf

<span id="page-6-4"></span>[12] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer.pdf

[13] Specification of Diagnostics Event Manager AUTOSAR\_SWS\_DiagnosticEventManager.pdf

<span id="page-6-5"></span>[14] Requirements on Vehicle-2-X communication AUTOSAR\_SRS\_V2XCommunication.pdf

AUTOSAR\_SWS\_WirelessEthernetDriver.pdf

AUTOSAR\_SWS\_EthernetTransceiverDriver.pdf

[6] Specification of Wireless Ethernet Driver

[4] Specification of Communication AUTOSAR\_SWS\_COM.pdf

<span id="page-6-6"></span>[5] Specification of Ethernet Interface

[8] BSW Scheduler Specification

AUTOSAR\_SWS\_Scheduler.pdf

[9] Specification of ECU Configuration

[10] Specification of Memory Mapping

[11] Specification of Standard Types

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] AUTOSAR General Requirements on Basic Software Modules

<span id="page-6-2"></span>[3] AUTOSAR General Specification for Basic Software Modules

<span id="page-6-1"></span>**3.1 Input documents** 

7 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-7-0"></span>**3.2 Related standards and norms**

<span id="page-7-1"></span>[16] IEEE 802.11-2012

**3.3 Related specification**

[15] IEC 7498-1 The Basic Model, IEC Norm, 1994

[\[3\]](#page-6-2) which is also valid for Wireless Ethernet Transceiver.

required specification for Wireless Ethernet Transceiver.

AUTOSAR provides a General Specification on Basic Software (SWS BSW General)

Thus, the specification SWS BSW General [\[3\]](#page-6-2) shall be considered as additional and

Furthermore, this document uses the Ethernet Transceiver Driver as a base for the requirements, APIs and configuration, because the wired and the wireless use case have many things (but not all) in common. The term "Ethernet Transceiver Driver" as used in this document describes the class of Ethernet drivers regardless of the used physical layer and means Wireless as well as Wired Ethernet Transceiver Drivers.

8 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-8-0"></span>**4 Constraints and assumptions**

The Microcontroller Abstraction Layer Multi-Core Distribution Concept is

The Wireless Ethernet Driver is intended to be used for wireless access of customer

hardware (Access Point mode) and for wireless access of Vehicle-2-X (V2X)

implemented as "draft" in this software specification. Refer to chapter 10 for

<span id="page-8-1"></span>**4.1 Limitations**

more information.

<span id="page-8-2"></span>**4.2 Applicability to car domains**

applications / BSW Modules (using a meshed network).

9 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-9-0"></span>**5 Dependencies to other modules**

Ethernet Interface (EthIf)

transceiver dependent interface

Modules that use Wireless Ethernet Transceiver Driver module:

existing communication driver such as SPI.

Modules used by the Wireless Ethernet Transceiver Driver module:

Driver module.

This chapter lists the modules interacting with the Wireless Ethernet Transceiver

Wireless Ethernet Controller Driver (WEth) for transceiver access via an

Typically the transceiver hardware is an external device that is accessed by an

10 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

SWS\_WEthTrcv\_10027, SWS\_WEthTrcv\_10034, SWS\_WEthTrcv\_10042, SWS\_WEthTrcv\_10050

SWS\_WEthTrcv\_20226, SWS\_WEthTrcv\_20244

SWS\_WEthTrcv\_20246

SWS\_WEthTrcv\_10071

<span id="page-10-0"></span>**6 Requirements traceability**

the SWS Ethernet Driver [\[7\].](#page-6-3)

C2C-CC Basic System Profile

SRS\_BSW\_00487 Errors for module initialization shall follow a naming rule

SRS\_V2X\_00010 The implementation of the V2X

requirements

SRS\_V2X\_00245 The V2X system shall support per-

SRS\_V2X\_00451 The V2X system's access layer shall

be compliant to the ETSI

system shall follow additional guidance given by C2C-CC

packet transmission power control

Harmonized Channel Specifications

requirement has its origin:

and not inherited.

Requirement IDs within this document have an encoding to state where each

**Requirement Description Satisfied by**

- SWS items starting with a leading 0 (SWS\_WEth\_0xxxx) are inherited from

- SWS items starting with a leading 1 (SWS\_WEth\_1xxxx) are module specific

- SWS items starting with a leading 2 (SWS\_WEth\_2xxxx) are inherited from

**Note:**

11 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-11-0"></span>**7 Functional specification**

**7.1 Wireless Ethernet BSW stack**

<span id="page-11-1"></span>communications.

<span id="page-11-2"></span>modules.

**7.1.1 Indexing scheme**

**[SWS\_WEthTrcv\_00003]** ⌈

**[SWS\_WEthTrcv\_10001]** ⌈

**7.1.2 Requirements**

Driver module implementations.

<span id="page-11-4"></span>DET API functions are specified in [\[12\].](#page-6-4)

**7.1.3 Transceiver Parameters**

**[SWS\_WEthTrcv\_10026]** ⌈

**[SWS\_WEthTrcv\_00007]** ⌈

The Wireless Ethernet Transceiver driver sets up the radio for wireless

As part of the AUTOSAR Layered Software Architecture (see [Figure 1.1\)](#page-4-1), the Wireless Ethernet BSW modules also form a layered software stack. The Ethernet Interface module accesses several transeivers using the Wireless Ethernet tranceiver Driver layer, which can be made up of several Wireless Ethernet Transceiver Drivers

Users of the Wireless Ethernet Driver identify controller resources using an indexing

The Wireless Ethernet Transceiver Driver is using a zero-based index to abstract the access for upper software layers. The parameter WEthTrcvId within configuration

The Wireless Ethernet Transceiver Driver is using a zero-based index to abstract the access to Radios for upper software layers. The parameter WEthTrcvRadioId within

This chapter lists requirements that shall be fulfilled by Wireless Ethernet Transceiver

The Wireless Ethernet Driver module environment comprises all modules which are

In case development error detection is enabled for the Wireless Ethernet Transceiver Driver module: The Wireless Ethernet Transceiver Driver module shall check API

scheme as described in the Ethernet Transceiver Driver, [\[7\].](#page-6-3)

<span id="page-11-3"></span>configuration corresponds to parameter RadioId used in the API. ⌋()

corresponds to parameter TrcvId used in the API. ⌋()

calling interfaces of the Wireless Ethernet Driver module.

parameters for validity and report detected errors to the DET. ⌋()

12 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

The function WEthTrcv\_SetRadioParams shall set properties of type

The function WEthTrcv\_SetChanRxParams shall set properties of type

The function EthTrcv\_GetChanRxParams shall provide properties of type

The function WEthTrcv\_SetChanTxParams shall set of type

indexed by RadioId. ⌋()

**[SWS\_WEthTrcv\_10039]** ⌈

radio indexed by RadioId. ⌋()

**[SWS\_WEthTrcv\_10041]** ⌈

radio indexed by RadioId. ⌋()

**[SWS\_WEthTrcv\_10049]** ⌈

<span id="page-12-0"></span>radio indexed by RadioId. ⌋()

**[SWS\_WEthTrcv\_10066]** ⌈

**[SWS\_WEthTrcv\_10058]** ⌈

**[SWS\_WEthTrcv\_10059]** ⌈

**[SWS\_WEthTrcv\_10060]** ⌈

**[SWS\_WEthTrcv\_10061]** ⌈

mapping for the corresponding values:

⌋()

⌋()

⌋()

⌋()

**7.1.4 Key/Value Parameter Mapping**

IDs shall be used within this module.

mapping for the corresponding values:

uint32 values for the list of corresponding values.

WEthTrcv\_SetRadioParamIdType to the access layer of a specific wireless radio

WEthTrcv\_SetChanRxParamIdType to a specific wireless channel within a wireless

WEthTrcv\_SetChanTxParamIdType to a specific wireless channel within a wireless

WEthTrcv\_GetChanRxParamIdType of a specific wireless channel within a wireless

For unique reference to transmission and reception parameters, unique enumeration

Functions using the type WEthTrcv\_SetRadioParamIdType shall use a generic list of

Functions using the WEthTrcv\_SetRadioParamIdType shall use the following type

*ParamId ParamValue Type*

WETHTRCV\_SETRADIOPID\_SEL\_TRCV\_CHCFG uint8 WETHTRCV\_SETRADIOPID\_SET\_CHCFGID uint8 WETHTRCV\_SETRADIOPID\_TOLLINGZONE\_INFO uint8

of uint32 values for the list of corresponding values.

13 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

Functions using the WEthTrcv\_SetChanRxParamIdType shall use the following type

Functions using the type WEthTrcv\_SetChanRxParamIdType shall use a generic list

*ParamId ParamValue Type*

WETHTRCV\_SETCHRXPID\_CSPWRTRESH WEthTrcv\_RssiType

WETHTRCV\_SETCHRXPID\_BANDWIDTH WEthTrcv\_BandwidthType

WETHTRCV\_SETCHRXPID\_RADIO\_MODE WEthTrcv\_RadioModeType

Functions using the type WEthTrcv\_SetChanTxParamIdType shall use a generic list

Functions using the WEthTrcv\_SetChanTxParamIdType shall use the following type

WETHTRCV\_SETCHTXPID\_BANDWIDTH WEthTrcv\_BandwidthType WETHTRCV\_SETCHTXPID\_TXPOWER WEthTrcv\_TxPwrLvlType

WETHTRCV\_SETCHTXPID\_RADIO\_MODE WEthTrcv\_RadioModeType

Functions using the type WEthTrcv\_GetChanRxParamIdType shall use a generic list

Functions using the WEthTrcv\_GetChanRxParamIdType shall use the following type

*ParamId ParamValue Type*

WETHTRCV\_GETCHRXPID\_CBR uint8 WETHTRCV\_GETCHRXPID\_CIT uint16

*ParamId ParamValue Type*

WETHTRCV\_SETCHTXPID\_BITRATE uint8

WETHTRCV\_SETCHTXPID\_DCC\_CBR uint8 WETHTRCV\_SETCHTXPID\_TXQSEL uint8 WETHTRCV\_SETCHTXPID\_TXQCFG\_AIFSN uint8 WETHTRCV\_SETCHTXPID\_TXQCFG\_CWMIN uint8 WETHTRCV\_SETCHTXPID\_TXQCFG\_CWMAX uint16 WETHTRCV\_SETCHTXPID\_TXQCFG\_TXOP uint8

WETHTRCV\_SETCHTXPID\_ANTENNA uint8 WETHTRCV\_SETCHTXPID\_PACKET\_INTERVAL uint16 WETHTRCV\_SETCHTXPID\_DCC\_STATE uint8

of uint32 values for the list of corresponding values.

WETHTRCV\_SETCHRXPID\_BITRATE uint8

WETHTRCV\_SETCHRXPID\_FREQ uint16

WETHTRCV\_SETCHRXPID\_ANTENNA uint8

of uint32 values for the list of corresponding values.

⌋()

⌋()

⌋()

⌋()

⌋()

**[SWS\_WEthTrcv\_10062]** ⌈

**[SWS\_WEthTrcv\_10063]** ⌈

**[SWS\_WEthTrcv\_10064]** ⌈

**[SWS\_WEthTrcv\_10065]** ⌈

mapping for the corresponding values:

mapping for the corresponding values:

14 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

The MainFunction is used for hardware / software implementation specific execution

transmission via WEth\_TriggerPriorityQueueTransmit and to get Information of the

The following requirements are only valid for WEth Transceivers used within the V2X

RF output power of the WEthTrcv module shall be adjustable. ⌋ (SRS\_V2X\_00010)

 For the relaxed state: the sum of all messages sent on DP1, DP2 and DP3 while in relaxed state shall not surpass Rmax\_relaxed = 16.7 messages per second. Message bursts are allowed for DP0 with RBurst = 20 messages per second, with a maximum duration of TBurst = 1 seconds, and may only take place every TBurstPeriod = 10 seconds. Thus, adding DP0 messages, the maximum message rate amounts to Rmax\_relaxed = 36.7 messages per second.

The WEthTrcv module shall reduce its transmission power to PToll = 10 dBm as soon as the protected communication zone is entered, and without changing any other DCC transmission parameters. DP0 messages are excluded from this restriction.⌋

There is currently no efficient concept for technologies like Wake on Wireless LAN.

The WEthTrcv module shall abide by the following maximum message rates:

of cyclic tasks. In case of V2X the MainFunction is used to trigger queue

<span id="page-14-0"></span>**7.1.5 MainFunction**

**[SWS\_WEthTrcv\_10057]** ⌈

**[SWS\_WEthTrcv\_10071]** ⌈

Communication Stack [\[14\].](#page-6-5)

**[SWS\_WEthTrcv\_20226]** ⌈

**[SWS\_WEthTrcv\_20244]** ⌈

⌋ (SRS\_V2X\_00451)

⌋ (SRS\_V2X\_00010)

<span id="page-14-2"></span>(SRS\_V2X\_00245)

**7.1.7 Wake-up support**

**7.2 Error classification**

<span id="page-14-4"></span>**7.2.1 Development Errors**

**[SWS\_WEthTrcv\_00017]** ⌈

<span id="page-14-3"></span>Wireless Wake-up is therefore not supported.

**[SWS\_WEthTrcv\_20246]** ⌈

<span id="page-14-1"></span>current channel status (CBR). ⌋()

**7.1.6 V2X Specific Transceiver Requirements**

15 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

*Type of error Related error code Value [hex]*

WETHTRCV\_E\_INV\_TRCV\_ID 0x01

WETHTRCV\_E\_UNINIT 0x02

WETHTRCV\_E\_PARAM\_POINTER 0x03

Invalid transceiver

WEthTrcv module was not initialized

Invalid pointer in parameter list

**7.2.2 Runtime Errors**

**7.2.3 Transient Faults**

<span id="page-15-1"></span>There are no runtime errors.

<span id="page-15-2"></span>There are no transient faults.

**7.2.4 Production Errors**

There are no production errors.

<span id="page-15-3"></span>**7.2.5 Extended Production Errors**

included in the module via Dem.h.

*Error Name:* WETHTRCV\_E\_ACCESS

*Short Description:* Wireless Ethernet Transceiver Access Failure.

*Long Description:* Monitors the access to the Wireless Ethernet Transceiver.

DEM.

**[SWS\_WEthTrcv\_00105]** ⌈

*Secondary Parameters:* None. *Time Required:* None. *Monitor Frequency* None.

*Detection Criteria:*

⌋()

index

<span id="page-15-0"></span>⌋()

16 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

Extended production errors are handled as events of the Diagnostic Event Manager.

Fail When access to the Wireless Ethernet Transceiver fails

Pass When access to the Wireless Ethernet Transceiver

error with event status

the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to

succeds the module shall report the extended production

DEM\_EVENT\_STATUS\_PREPASSED to DEM.

assigned externally by the configuration of the Diagnostic Event Manager, and are

The event IDs are defined in the following tables, while the actual values are

<span id="page-16-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

Rte\_Dem\_Type.h Dem\_EventIdType

Eth\_GeneralTypes.h Eth\_ModeType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

WEth\_GeneralTypes.h WEthTrcv\_GetChanRxParamIdType

WEth\_GeneralTypes.h WEthTrcv\_SetChanRxParamIdType

WEth\_GeneralTypes.h WEthTrcv\_SetChanTxParamIdType

WEth\_GeneralTypes.h WEthTrcv\_SetRadioParamIdType

Rte\_Dem\_Type.h Dem\_EventStatusType

Eth\_GeneralTypes.h EthTrcv\_LinkStateType

*Module Header File Imported Type*

<span id="page-16-1"></span>**8.1 Imported types** 

**[SWS\_WEthTrcv\_00027]**⌈

Dem

Std

<span id="page-16-2"></span>⌋()

Eth\_GeneralTypes

WEth\_GeneralTypes

**8.2 Type definitions**

<span id="page-16-3"></span>**8.2.1 WEthTrcv\_ConfigType**

*Name* WEthTrcv\_ConfigType

**[SWS\_WEthTrcv\_00098]**⌈

*Kind* Structure

17 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

*Description* Implementation specific structure of the post build configuration

0x01 Select which channel config within the transceiver should be set within multichannel context mode

0x03 Information of entering and leaving a Tolling Zone

detection

Switch to another channel config in single channel context mode or in multichannel context mode (requires previous selection of channel config in

*Available via* WEthTrcv.h

**[SWS\_WEthTrcv\_10008]**⌈

*Kind* Enumeration

**8.2.2 WEthTrcv\_SetRadioParamIdType**

*Name* WEthTrcv\_SetRadioParamIdType

SETRADIOPID\_SEL\_ TRCV\_CHCFG

SETRADIOPID\_SET\_

*Description* Wireless radio settings for the transceiver

**8.2.3 WEthTrcv\_SetChanRxParamIdType**

*Name* WEthTrcv\_SetChanRxParamIdType

WETHTRCV\_SETCHRXPID\_

*Description* Wireless channel settings for the receive side

WETHTRCV\_SETCHRXPID\_RADIO\_

0x02

WETHTRCV\_SETCHRXPID\_BITRATE 0x00 Bitrate

WETHTRCV\_SETCHRXPID\_BANDWIDTH 0x01 Bandwidth

WETHTRCV\_SETCHRXPID\_FREQ 0x02 Center frequency of a channel

CSPWRTRESH 0x03 Parameter for Rx busy

MODE 0x04 Param for Rx Radio Mode

transceiver)

Area

WETHTRCV\_

WETHTRCV\_

WETHTRCV\_ SETRADIOPID\_ TOLLINGZONE\_INFO

CHCFGID

*via* WEth\_GeneralTypes.h

**[SWS\_WEthTrcv\_10009]**⌈

*Kind* Enumeration

<span id="page-17-0"></span>⌋()

*Range*

*Available* 

<span id="page-17-1"></span>⌋()

*Range*

18 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

WETHTRCV\_SETCHRXPID\_ANTENNA 0x05 Rx Antenna Id

*Available* 

<span id="page-18-0"></span>⌋()

*Range*

*Description* --

*via* WEth\_GeneralTypes.h

*Available* 

⌋()

*via* WEth\_GeneralTypes.h

**[SWS\_WEthTrcv\_10011]**⌈

*Kind* Enumeration

**8.2.4 WEthTrcv\_SetChanTxParamIdType**

*Name* WEthTrcv\_SetChanTxParamIdType

WETHTRCV\_SETCHTXPID\_

WETHTRCV\_SETCHTXPID\_

WETHTRCV\_SETCHTXPID\_

WETHTRCV\_SETCHTXPID\_

WETHTRCV\_SETCHTXPID\_

WETHTRCV\_SETCHTXPID\_

WETHTRCV\_SETCHTXPID\_

WETHTRCV\_SETCHTXPID\_

WETHTRCV\_SETCHTXPID\_

WETHTRCV\_SETCHTXPID\_

WETHTRCV\_SETCHTXPID\_

WETHTRCV\_SETCHTXPID\_

WETHTRCV\_SETCHTXPID\_

BITRATE 0x00 Bitrate

BANDWIDTH 0x01 Bandwidth

TXPOWER 0x02 Transmission power

TXQCFG\_CWMIN 0x06 Contention window min

TXQCFG\_CWMAX 0x07 Contention window max

RADIO\_MODE 0x09 Param for Tx Radio Mode

ANTENNA 0x0A Tx Antenna Id

DCC\_CBR 0x03 Param for Channel Busy Ratio for DCC

TXQCFG\_AIFSN 0x05 Arbitration inter-frame-spacing number

TXQCFG\_TXOP 0x08 TXOP duration limit [µs] divided by 32

PACKET\_INTERVAL 0x0C Packet interval for transmission interspace

TXQSEL 0x04 Selection of the transmit queue for that the

settings should be set

(multiplier with value of 0 to 15)

19 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

DCC\_STATE 0x0D State of DCC state machine

WETHTRCV\_GETCHRXPID\_CBR 0x00 Parameter Id for Channel Busy Ratio

WETHTRCV\_GETCHRXPID\_CIT 0x01 Parameter Id for Channel Idle Time

0x0000004..0xFFFFFFF -- Invalid

WETHTRCV\_BW\_5MHz 0x00 Indicates 5 MHz

WETHTRCV\_BW\_10MHz 0x01 Indicates 10 MHz

WETHTRCV\_BW\_20MHz 0x02 Indicates 20 MHz

WETHTRCV\_BW\_40MHz 0x03 Indicates 40 MHz

<span id="page-19-0"></span>**8.2.5 WEthTrcv\_GetChanRxParamIdType**

*Name* WEthTrcv\_GetChanRxParamIdType

*Description* Wireless channel properties of the receive side

**[SWS\_WEthTrcv\_10007]**⌈

*Kind* Enumeration

*Available via* WEth\_GeneralTypes.h

**8.2.6 WEthTrcv\_BandwidthType**

*Name* WEthTrcv\_BandwidthType

*Description* Bandwidth of a radio channel

*Available via* WEth\_GeneralTypes.h

**8.2.7 WEthTrcv\_TxPwrLvlType**

*Name* WEthTrcv\_TxPwrLvlType

400..65535 -- Invalid

**[SWS\_WEthTrcv\_10014]**⌈

*Kind* Type

*Derived from* uint16

**[SWS\_WEthTrcv\_10012]**⌈

*Kind* Type

*Derived from* uint32

*Range*

<span id="page-19-1"></span>⌋()

*Range*

<span id="page-19-2"></span>⌋()

*Range*

20 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

0..399 -- Valid values of 0.5db with an offset of -100dBm

*Description* Power of frame, in 0.5 dBm units, raw value 0 equals -100 dBm

400..65535 -- Invalid

*Description* Power of frame, in 0.5 dBm units, raw value 0 equals -100 dBm

0x00000005..0xFFFFFFFF -- Invalid

*Description* Radio operation mode with multiple radio channel configurations

WETHTRCV\_MODE\_OFF 0x00 Radio is off

WETHTRCV\_MODE\_RX 0x01 Receive is on

WETHTRCV\_MODE\_TX 0x02 Transmit is on

WETHTRCV\_MODE\_RX\_TX 0x03 Receive and Transmit is on

WETHTRCV\_MODE\_SWITCHED 0x04 Radio channel switching is on

0..399 -- Valid values of 0.5db with an offset of -100dBm

*Available via* WEth\_GeneralTypes.h

**8.2.8 WEthTrcv\_RssiType**

**[SWS\_WEthTrcv\_10016]**⌈

*Kind* Type

*Derived from* uint16

*Name* WEthTrcv\_RssiType

*Available via* WEth\_GeneralTypes.h

**8.2.9 WEthTrcv\_RadioModeType**

*Available via* WEth\_GeneralTypes.h

*Name* WEthTrcv\_RadioModeType

**[SWS\_WEthTrcv\_10018]**⌈

*Kind* Type

*Derived from* uint32

<span id="page-20-0"></span>⌋()

*Range*

<span id="page-20-1"></span>⌋()

*Range*

⌋()

21 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-21-0"></span>**8.3 Function definitions**

**8.3.1 WEthTrcv\_Init**

*Syntax*

⌋()

*Syntax*

*Service ID* 

*[hex]* 0x03

**[SWS\_WEthTrcv\_00028]**⌈

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

**[SWS\_WEthTrcv\_10022]** ⌈

**[SWS\_WEthTrcv\_00042]**⌈

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Available via* WEthTrcv.h

be used. **SWS\_EthTrcv\_00115** does not apply. ⌋()

uint8 TrcvId,

Eth\_ModeType TrcvMode

<span id="page-21-2"></span>**8.3.2 WEthTrcv\_SetTransceiverMode**

*Service Name* WEthTrcv\_SetTransceiverMode

*Service Name* WEthTrcv\_Init

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

<span id="page-21-1"></span>This is a list of functions provided for upper layer modules.

)

void WEthTrcv\_Init (

*Parameters (in)* CfgPtr Points to the implementation specific structure

*Description* Initializes the Wireless Ethernet Transceiver Driver

The function shall behave as EthTrcv\_Init in [\[7\],](#page-6-3) **SWS\_EthTrcv\_00028**. Instead of ETHTRCV\_E\_XXX the corresponding development error WETHTRCV\_E\_XXX shall

Std\_ReturnType WEthTrcv\_SetTransceiverMode (

const WEthTrcv\_ConfigType\* CfgPtr

22 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

*Parameters* TrcvId Index of the transceiver within the context of the Ethernet

TrcvMode ETH\_MODE\_DOWN: disable the wireless Ethernet transceiver

E\_OK: Service accepted E\_NOT\_OK: Service denied

**SWS\_EthTrcv\_00042**. Instead of EthTrcv\_XXX, the corresponding WEthTrcv\_XXX

EthTrcvSetTransceiverModeApi, WEthTrcvSetTransceiverModeApi shall be used.

Std\_ReturnType WEthTrcv\_GetTransceiverMode (

The function shall behave as EthTrcv\_SetTransceiverMode in [\[7\],](#page-6-3)

development error WETHTRCV\_E\_YYY shall be used. Instead of

**SWS\_EthTrcv\_00117** and **SWS\_EthTrcv\_00118** do not apply. ⌋()

Eth\_ModeType\* TrcvModePtr

functions shall be used. Instead of ETHTRCV\_E\_YYY the corresponding

ETH\_MODE\_ACTIVE: enable the wireless Ethernet transceiver

*(in)* Transceiver Driver

ReturnType

<span id="page-22-0"></span>**8.3.3 WEthTrcv\_GetTransceiverMode**

*Service Name* WEthTrcv\_GetTransceiverMode

uint8 TrcvId,

*Description* Enables / disables the indexed transceiver

*Parameters* 

*Parameters* 

⌋()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

*[hex]* 0x04

*(inout)* None

*Return value* Std\_-

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

TrcvMode Ptr

Return-

*(inout)* None

*(out)* None

*Return value* Std\_-

*Available via* WEthTrcv.h

**[SWS\_WEthTrcv\_10023]** ⌈

**[SWS\_WEthTrcv\_00048]**⌈

)

23 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

ETH\_MODE\_DOWN: the wireless Ethernet transceiver is disabled ETH\_MODE\_ACTIVE: the wireless Ethernet transceiver is enabled

E\_NOT\_OK: wireless Ethernet transceiver could not be initialized

*(in)* TrcvId Index of the transceiver within the context of the Wireless Ethernet

Transceiver Driver

E\_OK: success

Type

*Available via* WEthTrcv.h

**[SWS\_WEthTrcv\_10024]** ⌈

<span id="page-23-0"></span>**8.3.4 WEthTrcv\_GetLinkState**

*Service Name* WEthTrcv\_GetLinkState

)

**[SWS\_WEthTrcv\_00061]**⌈

⌋()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

⌋()

*[hex]* 0x06

*(inout)* None

*Return value* Std\_-

*Available via* WEthTrcv.h

**[SWS\_WEthTrcv\_10073]** ⌈

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

LinkState Ptr

ReturnType

*Description* Obtains the state of the indexed transceiver

WEthTrcvGetTransceiverModeApi shall be used. ⌋()

uint8 TrcvId,

The function shall behave as EthTrcv\_GetTransceiverMode in [\[7\],](#page-6-3)

**SWS\_EthTrcv\_00048**. Instead of EthTrcv\_Init, the WEthTrcv\_Init function shall be

WETHTRCV\_E\_XXX shall be used. Instead of EthTrcvGetTransceiverModeApi,

used. Instead of ETHTRCV\_E\_XXX the corresponding development error

Std\_ReturnType WEthTrcv\_GetLinkState (

EthTrcv\_LinkStateType\* LinkStatePtr

*(in)* TrcvId Index of the transceiver within the context of the Ethernet Transceiver Driver

E\_OK: success

*Description* Obtains the link state of the indexed transceiver

ETHTRCV\_LINK\_STATE\_DOWN: transceiver is disconnected ETHTRCV\_LINK\_STATE\_ACTIVE: transceiver is connected

E\_NOT\_OK: transceiver could not be initialized

24 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

ETHTRCV\_E\_XXX the corresponding development error WETHTRCV\_E\_XXX shall

The function shall behave as EthTrcv\_GetLinkState in [\[7\],](#page-6-3) **SWS\_EthTrcv\_00061**.

Instead of EthTrcv\_Init, the WEthTrcv\_Init function shall be used. Instead of

be used. Instead of EthTrcvGetLinkStateApi, WEthTrcvGetLinkStateApi shall be

Std\_ReturnType WEthTrcv\_SetRadioParams (

TrcvId Index of the transceiver

ParamIds IDs of the Parameters to set

ParamValue Values of the Parameters to set

*Description* Set values related to a transceiver's wireless radio. For example, this could be the

The function shall use the type mapping from **SWS\_WEthTrcv\_10059** for the

selection of the radio settings (channel, ...).

development error WETHTRCV\_E\_UNINIT. ⌋(**SRS\_BSW\_00487**)

E\_NOT\_OK: failed writing parameters

NumParams Number of Parameters to set

const uint32\* ParamValue,

const WEthTrcv\_SetRadioParamIdType\* ParamIds,

<span id="page-24-0"></span>used. ⌋()

*Syntax*

*Service ID* 

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Available via* WEthTrcv.h

**[SWS\_WEthTrcv\_10067]** ⌈

**[SWS\_WEthTrcv\_10027]** ⌈

**[SWS\_WEthTrcv\_10028]** ⌈

ParamIds and ParamValues parameters. ⌋()

*[hex]* 0x30

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**8.3.5 WEthTrcv\_SetRadioParams**

)

*Service Name* WEthTrcv\_SetRadioParams

uint8 TrcvId,

uint8 NumParams

*Return value* Std\_ReturnType E\_OK: success

**[SWS\_WEthTrcv\_10025]**⌈

25 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

If development error detection is enabled: the function shall check that the service WEthTrcv\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter TrcvId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_TRCV\_ID otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

If development error detection is enabled: the function shall check the parameter RadioId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_PARAM otherwise (if DET is disabled) return E\_NOT\_OK.

If development error detection is enabled: the function shall check the parameter ParamIds for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter

Std\_ReturnType WEthTrcv\_SetChanRxParams (

const uint32\* ParamValues,

TrcvId Index of the transceiver

ParamIds IDs of the Parameters to set

ParamValues Values of the Parameters to set

NumParams Number of Parameters to set

const WEthTrcv\_SetChanRxParamIdType\* ParamIds,

RadioId Index of the Transceiver's Radio (including channel)

ParamValues for being valid. If the check fails, the function shall raise the

<span id="page-25-0"></span>development error WETHTRCV\_E\_PARAM\_POINTER. ⌋()

**[SWS\_WEthTrcv\_10029]** ⌈

**[SWS\_WEthTrcv\_10030]** ⌈

**[SWS\_WEthTrcv\_10031]** ⌈

**[SWS\_WEthTrcv\_10033]**⌈

)

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*(in)*

*[hex]* 0x31

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

error WETHTRCV\_E\_PARAM\_POINTER. ⌋()

**8.3.6 WEthTrcv\_SetChanRxParams**

*Service Name* WEthTrcv\_SetChanRxParams

uint8 TrcvId, uint8 RadioId,

uint8 NumParams

⌋()

26 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

E\_NOT\_OK: failed writing parameters

*Description* Set values related to the receive direction of a transceiver's wireless channel.For example, this could be a channel parameter like the frequency.

The function shall use the type mapping from **SWS\_WEthTrcv\_10061** for the

development error WETHTRCV\_E\_UNINIT. ⌋(**SRS\_BSW\_00487**)

If development error detection is enabled: the function shall check that the service WEthTrcv\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter TrcvId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_TRCV\_ID otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

If development error detection is enabled: the function shall check the parameter RadioId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_PARAM otherwise (if DET is disabled) return E\_NOT\_OK.

If development error detection is enabled: the function shall check the parameter ParamIds for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter

Std\_ReturnType WEthTrcv\_SetChanTxParams (

const uint32\* ParamValues,

ParamValues for being valid. If the check fails, the function shall raise the

<span id="page-26-0"></span>development error WETHTRCV\_E\_PARAM\_POINTER. ⌋()

*Return value* Std\_ReturnType E\_OK: success

ParamIds and ParamValues parameters. ⌋()

*Available via* WEthTrcv.h

**[SWS\_WEthTrcv\_10068]** ⌈

**[SWS\_WEthTrcv\_10034]** ⌈

**[SWS\_WEthTrcv\_10035]** ⌈

**[SWS\_WEthTrcv\_10036]** ⌈

**[SWS\_WEthTrcv\_10037]** ⌈

**[SWS\_WEthTrcv\_10038]** ⌈

**[SWS\_WEthTrcv\_10040]**⌈

*Syntax*

error WETHTRCV\_E\_PARAM\_POINTER. ⌋()

**8.3.7 WEthTrcv\_SetChanTxParams**

*Service Name* WEthTrcv\_SetChanTxParams

uint8 TrcvId, uint8 RadioId,

uint8 NumParams

⌋()

⌋()

27 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

const WEthTrcv\_SetChanTxParamIdType\* TxParamIds,

)

*Service ID* 

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

⌋()

*(inout)* None

*(out)* None

*Available via* WEthTrcv.h

**[SWS\_WEthTrcv\_10069]** ⌈

**[SWS\_WEthTrcv\_10042]** ⌈

**[SWS\_WEthTrcv\_10043]** ⌈

**[SWS\_WEthTrcv\_10044]** ⌈

*Return value* Std\_ReturnType E\_OK: success

TxParamIds and ParamValues parameters. ⌋()

*[hex]* 0x32

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

TrcvId Index of the transceiver

TxParamIds IDs of the Parameters to set

ParamValues Values of the Parameters to set

*Description* Set values related to the transmit direction of a transceiver's wireless channel. For

example, this could be the bitrate of a channel.

The function shall use the type mapping from **SWS\_WEthTrcv\_10063** for the

development error WETHTRCV\_E\_UNINIT. ⌋(**SRS\_BSW\_00487**)

If development error detection is enabled: the function shall check that the service WEthTrcv\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter TrcvId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_TRCV\_ID otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

If development error detection is enabled: the function shall check the parameter RadioId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_PARAM otherwise (if DET is disabled) return E\_NOT\_OK.

NumParams Number of Parameters to set

RadioId Index of the Transceiver's Radio (including channel)

E\_NOT\_OK: failed writing parameters

28 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

If development error detection is enabled: the function shall check the parameter

If development error detection is enabled: the function shall check the parameter

TxParamIds for being valid. If the check fails, the function shall raise the

ParamValues for being valid. If the check fails, the function shall raise the

Std\_ReturnType WEthTrcv\_GetChanRxParams (

TrcvId Index of the transceiver

*(out)* ParamValues Values of the requested Parameters

*Return value* Std\_ReturnType E\_OK: success

ParamIds IDs of the Parameters to read

NumParams Number of Parameters to read

const WEthTrcv\_GetChanRxParamIdType\* ParamIds,

RadioId Index of the Transceiver's Radio ( including channel)

E\_NOT\_OK: failed reading parameters

could be a Channel Busy Ratio (CBR) or the average Channel Idle Time (CIT).

development error WETHTRCV\_E\_PARAM\_POINTER. ⌋()

<span id="page-28-0"></span>development error WETHTRCV\_E\_PARAM\_POINTER. ⌋()

**[SWS\_WEthTrcv\_10045]** ⌈

**[SWS\_WEthTrcv\_10046]** ⌈

**[SWS\_WEthTrcv\_10048]**⌈

)

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*Available via* WEthTrcv.h

**[SWS\_WEthTrcv\_10070]** ⌈

*(in)*

⌋()

*[hex]* 0x33

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**8.3.8 WEthTrcv\_GetChanRxParams**

*Service Name* WEthTrcv\_GetChanRxParams

uint8\* TrcvId, uint8 RadioId,

uint32\* ParamValues, uint8 NumParams

29 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

*Description* Read values related to the receive direction of the transceiver. For example, this

The function shall use the type mapping from **SWS\_WEthTrcv\_10065** for the

development error WETHTRCV\_E\_UNINIT. ⌋(**SRS\_BSW\_00487**)

If development error detection is enabled: the function shall check that the service WEthTrcv\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter TrcvId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_TRCV\_ID otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

If development error detection is enabled: the function shall check the parameter RadioId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_PARAM otherwise (if DET is disabled) return E\_NOT\_OK.

If development error detection is enabled: the function shall check the parameter ParamIds for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter

void WEthTrcv\_GetVersionInfo (

Std\_VersionInfoType\* VersionInfoPtr

ParamValues for being valid. If the check fails, the function shall raise the

<span id="page-29-0"></span>development error WETHTRCV\_E\_PARAM\_POINTER. ⌋()

ParamIds and ParamValues parameters. ⌋()

**[SWS\_WEthTrcv\_10050]** ⌈

**[SWS\_WEthTrcv\_10051]** ⌈

**[SWS\_WEthTrcv\_10052]** ⌈

**[SWS\_WEthTrcv\_10053]** ⌈

**[SWS\_WEthTrcv\_10054]** ⌈

**[SWS\_WEthTrcv\_00082]**⌈

*Service ID [hex]* 0x0b

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

**8.3.9 WEthTrcv\_GetVersionInfo**

error WETHTRCV\_E\_PARAM\_POINTER. ⌋()

*Service Name* WEthTrcv\_GetVersionInfo

)

⌋()

30 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

*Parameters (out)* VersionInfoPtr Version information of this module

*Description* Returns the version information of this module

If development error detection is enabled: the function shall check the parameter

<span id="page-30-1"></span>The Wireless Ethernet Transceiver Driver does not provide any callback functions.

The Wireless Ethernet Transceiver Driver does not provide any interrupt service

VersionInfoPtr for being valid. If the check fails, the function shall raise the

<span id="page-30-0"></span>development error WETHTRCV\_E\_PARAM\_POINTER. ⌋()

void WEthTrcv\_MainFunction (

transceiver mode changed.

*Description* Used for polling state changes. Calls EthIf\_TrcvModeIndication when the

In this chapter all external interfaces required from other modules are listed.

*Available via* WEthTrcv.h

**[SWS\_WEthTrcv\_00093]** ⌈

**8.4 Call-back notifications**

**8.5 Interrupt service routines**

<span id="page-30-3"></span>**8.6 Scheduled functions**

**8.6.1 WEthTrcv\_MainFunction**

)

*Available via* SchM\_WEthTrcv.h

**8.7 Expected Interfaces**

*Service Name* WEthTrcv\_MainFunction

void

**[SWS\_WEthTrcv\_00106]**⌈

⌋()

<span id="page-30-2"></span>routines.

*Syntax*

<span id="page-30-4"></span>⌋()

*Service ID* 

*[hex]* 0x0c

31 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

«module» WEthTrcv

WEthTrcv\_Init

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

«mandatory»

«mandatory»

«mandatory»

«mandatory»

WEth\_WriteTrcvRegs

WEth\_ReadTrcvRegs

EthIf\_TrcvModeIndication

Dem\_SetEventStatus

Det\_ReportError

WEthTrcv\_MainFunction

WEthTrcv\_SetChanTxParams

WEthTrcv\_SetRadioParams

WEthTrcv\_SetChanRxParams

WEthTrcv\_GetLinkState

WEthTrcv\_GetChanRxParams

WEthTrcv\_GetTransceiverMode

WEthTrcv\_SetTransceiverMode

WEthTrcv\_GetVersionInfo

32 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

AUTOSAR CP R19-11

«realize»

WEthTrcv\_Types

Called by SW-Cs or BSW modules to report monitor status

Mode it can directly be called within the trigger function.

information to the Dem. BSW modules calling Dem\_SetEventStatus

Called asynchronously when a mode change has been read out. If the function is triggered by previous call of EthTrcv\_SetTransceiver

Invokes the SchM\_Enter function to enter a module local exclusive

This chapter defines all external interfaces which are required to fulfill the core

can safely ignore the return value.

M\_<Mip>.h Invokes the SchM\_Exit function to exit an exclusive area.

TrcvRegs WEth.h Configures a transceivers registers or triggers a function offered by

This chapter defines all external interfaces which are required to fulfill an optional

Det\_ReportError Det.h Service to report development errors.

The Wireless Ethernet Transceiver Driver does not use configurable interfaces.

<span id="page-32-0"></span>**8.7.1 Mandatory Interfaces**

functionality of the module.

**[SWS\_WEthTrcv\_00085]**⌈

EventStatus Dem.h

Dem\_Set-

EthIf\_Trcv-Mode-Indication

SchM\_Enter\_- WEthTrcv

SchM\_Exit\_- WEthTrcv

WEth\_Read-

WEth\_Write-

<span id="page-32-1"></span>⌋()

<span id="page-32-2"></span>⌋()

*API Function Header File Description*

EthIf.h

Sch

Sch

**8.7.2 Optional Interfaces**

functionality of the module.

**[SWS\_WEthTrcv\_00120]**⌈

**8.7.3 Configurable interfaces**

M\_<Mip>.h

area.

the receiver

TrcvRegs WEth.h Reads a transceiver register

*API Function Header File Description*

33 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

The Wireless Ethernet Transceiver driver will interact with Ethernet Interface in the same way as the Ethernet Transceiver driver, see sequence diagrams in [\[5\].](#page-6-6) Note:

there is no Link State Change event in Wireless Ethernet Transceiver driver.

<span id="page-33-0"></span>**9 Sequence diagrams**

34 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-34-0"></span>**10 Configuration specification**

**10.1Containers and configuration parameters**

*SWS Item* **ECUC\_WEthTrcv\_10023 :** 

*Container Name Multiplicity Scope / Dependency* 

*Module Name WEthTrcv*

*Post-Build Variant Support* true

The following chapters summarize all configuration parameters.

*Module Description* Configuration of Ethernet Transceiver Driver module

Wireless Ethernet Transceiver Driver.

<span id="page-34-1"></span>Ethernet Transceiver Driver.

<span id="page-34-2"></span>implementation. ⌋()

**10.1.1 WEthTrcv**

*Included Containers* 

Chapter 10.1 specifies the structure (containers) and the parameters of the module

Chapter 10.2 specifies additionally published information of the module Wireless

[SWS\_WEthTrcv\_00094] ⌈ The Wireless Ethernet Transceiver Driver module shall

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

WEthTrcvConfigSet <sup>1</sup>This container contains the configuration parameters and sub

WEthTrcvGeneral 1 General configuration of Wireless Ethernet Transceiver Driver

containers of the AUTOSAR WEthTrcv module.

WEthTrcvAntennaConfigSet 1 This container contains the antenna configurations.

module WEthTrcvRadioConfigSet 1..\* This container contains the radio configurations.

reject configurations with partition mappings, which are not supported by the

35 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

+subContainer

+subContainer

WEthTrcv: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

WEthTrcvGeneral: EcucParamConfContainerDef

+container

36 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

WEthTrcvMaxTrcvsSupported: EcucIntegerParamDef

WEthTrcvAntennaConfigSet: EcucParamConfContainerDef

WEthTrcvRadioConfigSet: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container +subContainer

WEthTrcvConfigSet: EcucParamConfContainerDef

WEthTrcvVersionInfoApi: EcucBooleanParamDef defaultValue = false

WEthTrcvSetTransceiverModeApi: EcucBooleanParamDef

> WEthTrcvIndex: EcucIntegerParamDef

WEthTrcvMainFunctionPeriod: EcucFloatParamDef

WEthTrcvEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 255

+parameter

+reference

+parameter

+parameter

+container

+container

+parameter

+parameter

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = 1 max = 255 min = 0

AUTOSAR CP R19-11

WEthTrcvDevErrorDetect: EcucBooleanParamDef defaultValue = false

WEthTrcvAntennaConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

WEthTrcvRadioConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

WEthTrcvConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

WEthTrcvVersionInfoApiMacro: EcucBooleanParamDef defaultValue = false

WEthTrcvGetTransceiverModeApi: EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

+destination

WEthTrcvGetLinkStateApi: EcucBooleanParamDef

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*Description* This container contains the configuration parameters and sub containers of

*Description* Specifies the hardware id used for lower level bus interface access (e.g.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

MII would have been used.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Specifies the instance ID of the configured transceiver.

*Value Configuration Class Pre-compile time* X All Variants

MII/SPI) to the transceiver's hardware module. For example the MII index if

the AUTOSAR WEthTrcv module.

WEthTrcvConfig 1..\* Configuration of the individual transceiver

<span id="page-36-0"></span>**10.1.2 WEthTrcvConfigSet**

*Configuration Parameters* 

<span id="page-36-1"></span>**10.1.3 WEthTrcvConfig**

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* WEthTrcvId *Parent Container* WEthTrcvConfig

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_WEthTrcv\_00024 :** 

*Included Containers* 

*Parent Container* WEthTrcv

*SWS Item* **ECUC\_WEthTrcv\_00016 :** 

*SWS Item* **ECUC\_WEthTrcv\_00012 :** 

*SWS Item* **ECUC\_WEthTrcv\_00015 :** 

*Container Name* WEthTrcvConfig *Parent Container* WEthTrcvConfigSet

*Name* WEthTrcvBusId *Parent Container* WEthTrcvConfig

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_WEthTrcv\_00013 :** 

*Container Name Multiplicity Scope / Dependency* 

*Description* Configuration of the individual transceiver

*Container Name* WEthTrcvConfigSet

37 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Name* WEthTrcvPhysLayerType

*Type* EcucEnumerationParamDef

scope: local

*Parent Container* WEthTrcvConfig

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Multiplicity* 1

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* WEthTrcvConfig

*Name* WEthTrcvCtrlRef *Parent Container* WEthTrcvConfig

*Post-Build Variant* 

*SWS Item* **ECUC\_WEthTrcv\_10025 :**  *Name* WEthTrcvConfigEcucPartitionRef

*Type* Reference to [ EcucPartition ]

*SWS Item* **ECUC\_WEthTrcv\_10022 :** 

*SWS Item* **ECUC\_WEthTrcv\_10001 :**  *Name* WEthTrcvRadioConfigSetRef

*Description* Specifies the physical layer type of the Wireless Ethernet transceiver link.

*Range* TRCV\_PHYS\_LAYER\_TYPE\_80211\_P 802.11p physical layer

*Description* Maps one Wireless Ethernet transceiver to zero or one ECUC partitions.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Specifies a reference to the wireless ethernet controller used for lower layer bus interface access to the transceiver.

> *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ WEthCtrlConfig ]

*Description* Reference to a WEthTrcvRadioConfigSet.

the Wireless Ethernet transceiver driver is mapped to.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

The ECUC partition referenced is a subset of the ECUC partitions where

*Parent Container* WEthTrcvConfig

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

38 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-specific error references.

*Type* Reference to [ WEthTrcvRadioConfigSet ]

*Container Name Multiplicity Scope / Dependency* 

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

0..1

*Post-Build Variant Value* false

WEthTrcvDemEventParameterRef

*Scope / Dependency* 

*Included Containers* 

s

39 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

+subContainer

+subContainer

WEthTrcv: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

WEthTrcvGeneral: EcucParamConfContainerDef

+container

40 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

WEthTrcvMaxTrcvsSupported: EcucIntegerParamDef

WEthTrcvAntennaConfigSet: EcucParamConfContainerDef

WEthTrcvRadioConfigSet: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container +subContainer

WEthTrcvConfigSet: EcucParamConfContainerDef

WEthTrcvVersionInfoApi: EcucBooleanParamDef defaultValue = false

WEthTrcvSetTransceiverModeApi: EcucBooleanParamDef

> WEthTrcvIndex: EcucIntegerParamDef

WEthTrcvMainFunctionPeriod: EcucFloatParamDef

WEthTrcvEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 255

+parameter

+reference

+parameter

+parameter

+container

+container

+parameter

+parameter

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = 1 max = 255 min = 0

AUTOSAR CP R19-11

WEthTrcvDevErrorDetect: EcucBooleanParamDef defaultValue = false

WEthTrcvAntennaConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

WEthTrcvRadioConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

WEthTrcvConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

WEthTrcvVersionInfoApiMacro: EcucBooleanParamDef defaultValue = false

WEthTrcvGetTransceiverModeApi: EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

+destination

WEthTrcvGetLinkStateApi: EcucBooleanParamDef

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

error occurs. The EventId is taken from the referenced

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

[SWS\_WEthTrcv\_CONSTR\_00097] ⌈The ECUC partitions referenced by WEthTrcvConfigEcucPartitionRef shall be a subset of the ECUC partitions

[SWS\_WEthTrcv\_CONSTR\_00098] ⌈If WEthEcucPartitionRef references one or more ECUC partitions, WEthTrcvConfigEcucPartitionRef shall have a multiplicity of

referenced by WEthTrcvEcucPartitionRef.⌋()

**10.1.4 WEthTrcvDemEventParameterRefs**

*Parent Container* WEthTrcvConfig

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

<span id="page-40-1"></span>**10.1.5 WEthTrcvRadioConfigSet**

*Parent Container* WEthTrcv

*Configuration Parameters* 

*Included Containers* 

*SWS Item* **ECUC\_WEthTrcv\_10002 :**  *Container Name* WEthTrcvRadioConfigSet

*Description* This container contains the radio configurations.

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_WEthTrcv\_00017 :** 

*SWS Item* **ECUC\_WEthTrcv\_00018 :**  *Name* WETHTRCV\_E\_ACCESS

*Parent Container* WEthTrcvDemEventParameterRefs

*Container Name* WEthTrcvDemEventParameterRefs

specific error references.

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the DemEventParameter which shall be issued when the error "Transceiver access failed" has occurred.

<span id="page-40-0"></span>one and reference one of these ECUC partitions as well.⌋()

41 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

*Container Name Multiplicity Scope / Dependency* 

*Description* Configuration of the individual radio (PHY + MAC).

BW\_20MHZ -- BW\_40MHZ -- BW\_5MHZ --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Description* Specifies the threshold for carrier sense (CS) power of the physical

*Link time* -- *Post-build time* --

*SWS Item* **ECUC\_WEthTrcv\_10003 :**  *Container Name* WEthTrcvRadioConfig *Parent Container* WEthTrcvRadioConfigSet

*SWS Item* **ECUC\_WEthTrcv\_10007 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_WEthTrcv\_10012 :** 

*SWS Item* **ECUC\_WEthTrcv\_10006 :**  *Name* WEthTrcvRadioChannelFreq *Parent Container* WEthTrcvRadioConfig

*Type* EcucIntegerParamDef

*Parent Container* WEthTrcvRadioConfig

*Type* EcucFloatParamDef

*Range* [-100 .. 100]

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 0 ..

*Default value* --

*Name* WEthTrcvRadioChannelCsPowerThreshold

channel [dBm].

*Value Configuration Class Pre-compile time* X All Variants

*Description* Specifies the frequency of the physical channel [Hz].

18446744073709551615

*Parent Container* WEthTrcvRadioConfig

*Name* WEthTrcvRadioChannelBandwidth

*Description* Specifies the bandwidth of the physical channel.

*Range* BW\_10MHZ --

<span id="page-41-0"></span>**10.1.6 WEthTrcvRadioConfig**

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

WEthTrcvRadioConfig 1..\* Configuration of the individual radio (PHY + MAC).

42 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

*Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_WEthTrcv\_10005 :**  *Name* WEthTrcvRadioMode *Parent Container* WEthTrcvRadioConfig

*Type* EcucEnumerationParamDef

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Name* WEthTrcvRadioId *Parent Container* WEthTrcvRadioConfig

*Scope / Dependency* scope: local

*Range* [-100 .. 100]

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_WEthTrcv\_10011 :** 

*SWS Item* **ECUC\_WEthTrcv\_10010 :** 

*SWS Item* **ECUC\_WEthTrcv\_10004 :** 

*Parent Container* WEthTrcvRadioConfig

*Type* EcucFloatParamDef

*Name* WEthTrcvRadioChannelTxDatarate

*Parent Container* WEthTrcvRadioConfig

*Type* EcucFloatParamDef

*Name* WEthTrcvRadioChannelMaxTxPower

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Specifies the instance ID of the configured radio.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Specifies the transmit power of the physical channel [dBm].

*Link time* -- *Post-build time* --

*Description* Specifies the transmit datarate of the physical channel. [bit/s]

*Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Description* Specifies the mode of the radio within a WEthTrcvRadioConfig. Inside of a

43 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

are possible. The WEthTrcvRadioConfigSet can be selected at runtime.

WEthTrcvRadioConfigSet different modes for the respective WEthTrcvRadioConfigs

1..\* Configuration of the individual EDCA transmit queue

*Range* OFF --

scope: local

*Parent Container* WEthTrcvRadioConfig

*Multiplicity* 1

*Multiplicity* 1

*Included Containers* 

g

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

WEthTrcvRadioChannelTxQueueConfi

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_WEthTrcv\_10009 :** 

*SWS Item* **ECUC\_WEthTrcv\_10008 :** 

*Parent Container* WEthTrcvRadioConfig

*Name* WEthTrcvRadioChannelTxAntenna

channel.

*Type* Reference to [ WEthTrcvAntennaConfig ]

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency*

*Name* WEthTrcvRadioChannelRxAntenna

channel.

*Type* Reference to [ WEthTrcvAntennaConfig ]

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency*  RX\_ON -- RX\_TX\_ON -- TX\_ON -- USED\_FOR\_CHANNEL\_SWITCHING --

*Link time* -- *Post-build time* --

*Description* Specifies the antenna used for reception of packets of the physical

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Specifies the antenna used for transmission of packets to the physical

*Pre-compile time* X All Variants

44 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

of a channel.

OFF: EcucEnumerationLiteralDef RX\_ON: EcucEnumerationLiteralDef TX\_ON: EcucEnumerationLiteralDef RX\_TX\_ON: EcucEnumerationLiteralDef USED\_FOR\_CHANNEL\_SWITCHING: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

BW\_40MHZ: EcucEnumerationLiteralDef BW\_20MHZ: EcucEnumerationLiteralDef BW\_10MHZ: EcucEnumerationLiteralDef BW\_5MHZ: EcucEnumerationLiteralDef

WEthTrcvRadioChannelMaxTxPower: EcucFloatParamDef

WEthTrcvAntennaConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

WEthTrcvRadioChannelTxQueueId: EcucIntegerParamDef

WEthTrcvRadioChannelTxQueueAifsn: EcucIntegerParamDef

WEthTrcvRadioChannelTxQueueCwMin: EcucIntegerParamDef

WEthTrcvRadioChannelTxQueueCwMax: EcucIntegerParamDef

WEthTrcvRadioChannelTxQueueTxOpDurationLimit: EcucFloatParamDef

min = -100 max = 100

+destination

+destination

+parameter

min = 0 max = 255

min = 0 max = 15

min = 0 max = 255

min = 0 max = 255

min = 0.000032 max = 0.008160

WEthTrcv: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

WEthTrcvRadioConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

WEthTrcvRadioId: EcucIntegerParamDef

WEthTrcvRadioMode: EcucEnumerationParamDef

WEthTrcvRadioChannelFreq: EcucIntegerParamDef

max = 18446744073709551615

WEthTrcvRadioChannelBandwidth: EcucEnumerationParamDef

WEthTrcvRadioChannelTxAntenna: EcucReferenceDef

WEthTrcvRadioChannelRxAntenna: EcucReferenceDef

WEthTrcvRadioChannelTxDatarate: EcucFloatParamDef

WEthTrcvRadioChannelCsPowerThreshold: EcucFloatParamDef

WEthTrcvRadioChannelTxQueueConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+parameter +subContainer

min = 0 max = INF

+reference

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

min = -100 max = 100

min = 0

min = 0 max = 255 symbolicNameValue = true

WEthTrcvRadioConfigSet: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

+subContainer

45 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

+parameter

+parameter

+parameter

+parameter

<span id="page-45-0"></span>**10.1.7 WEthTrcvRadioChannelTxQueueConfig**

*SWS Item* **ECUC\_WEthTrcv\_10013 :** 

*SWS Item* **ECUC\_WEthTrcv\_10015 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_WEthTrcv\_10017 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_WEthTrcv\_10016 :** 

*Type* EcucIntegerParamDef

*Name* WEthTrcvRadioChannelTxQueueAifsn *Parent Container* WEthTrcvRadioChannelTxQueueConfig

*Value Configuration Class Pre-compile time* X All Variants

*Name* WEthTrcvRadioChannelTxQueueCwMax *Parent Container* WEthTrcvRadioChannelTxQueueConfig

*Value Configuration Class Pre-compile time* X All Variants

*Name* WEthTrcvRadioChannelTxQueueCwMin *Parent Container* WEthTrcvRadioChannelTxQueueConfig

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* WEthTrcvRadioConfig

*Post-Build Variant* 

*Class* 

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 0 .. 15 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Container Name* WEthTrcvRadioChannelTxQueueConfig

*Description* Configuration of the individual EDCA transmit queue of a channel.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Description* Specifies the arbitration inter frame space number (AIFSN) of the queue.

*Description* Specifies the maximum size of the contention windows (CW) of the queue.

46 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

*Description* Specifies the minimum size of the contention windows (CW) of the queue.

*SWS Item* **ECUC\_WEthTrcv\_10014 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_WEthTrcv\_10018 :** 

*Type* EcucFloatParamDef *Range* [3.2E-5 .. 0.00816]

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

<span id="page-46-0"></span>**10.1.8 WEthTrcvAntennaConfigSet**

*Parent Container* WEthTrcv

<span id="page-46-1"></span>**10.1.9 WEthTrcvAntennaConfig**

*Configuration Parameters* 

*Configuration Parameters* 

*Included Containers* 

*SWS Item* **ECUC\_WEthTrcv\_10019 :**  *Container Name* WEthTrcvAntennaConfigSet

*SWS Item* **ECUC\_WEthTrcv\_10020 :**  *Container Name* WEthTrcvAntennaConfig *Parent Container* WEthTrcvAntennaConfigSet

*Name* WEthTrcvRadioChannelTxQueueId *Parent Container* WEthTrcvRadioChannelTxQueueConfig *Description* Specifies the ID (equals priority) of the queue.

*Value Configuration Class Pre-compile time* X All Variants

*Name* WEthTrcvRadioChannelTxQueueTxOpDurationLimit

*Parent Container* WEthTrcvRadioChannelTxQueueConfig

*Value Configuration Class Pre-compile time* X All Variants

*Description* This container contains the antenna configurations.

WEthTrcvAntennaConfig 1..\* Configuration of the individual antenna.

*Container Name Multiplicity Scope / Dependency* 

*Description* Configuration of the individual antenna.

*Link time* -- *Post-build time* --

*Description* Specifies the transmit operation duration limit of the queue in [s].

*Link time* -- *Post-build time* --

47 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

*SWS Item* **ECUC\_WEthTrcv\_10021 :** 

*Description* Specifies the instance ID of the configured antenna.

*Value Configuration Class Pre-compile time* X All Variants

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Name* WEthTrcvAntennaId *Parent Container* WEthTrcvAntennaConfig

*Multiplicity* 1

*No Included Containers* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

lowerMultiplicity = 0 upperMultiplicity = \*

WEthTrcvAntennaConfig: EcucParamConfContainerDef

WEthTrcvAntennaConfigSet: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-47-0"></span>**10.1.10 WEthTrcvGeneral**

*Parent Container* WEthTrcv

*Configuration Parameters* 

*SWS Item* **ECUC\_WEthTrcv\_00001 :** 

*Container Name* WEthTrcvGeneral

+subContainer

+container

WEthTrcv: EcucModuleDef

48 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

*Description* General configuration of Wireless Ethernet Transceiver Driver module

+parameter

AUTOSAR CP R19-11

WEthTrcvAntennaId: EcucIntegerParamDef

symbolicNameValue = true

min = 0 max = 255

*SWS Item* **ECUC\_WEthTrcv\_00003 :**  *Name* WEthTrcvDevErrorDetect

OFF.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables WEthTrcv\_GetLinkState API

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enables / Disables WEthTrcv\_GetTransceiverMode API

*Link time* -- *Post-build time* --

present it shall have the Id 0.

*Description* Switches the Default Error Tracer (Det) detection and notification ON or

true: detection and notification is enabled.

false: detection and notification is disabled.

*Parent Container* WEthTrcvGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_WEthTrcv\_00009 :**  *Name* WEthTrcvGetLinkStateApi

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Name* WEthTrcvIndex *Parent Container* WEthTrcvGeneral

*Parent Container* WEthTrcvGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_WEthTrcv\_00020 :** 

*Type* EcucIntegerParamDef

*Parent Container* WEthTrcvGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_WEthTrcv\_00007 :**  *Name* WEthTrcvGetTransceiverModeApi

49 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

*Description* Specifies the InstanceId of this module instance. If only one instance is

*Link time* -- *Post-build time* --

*Description* Specifies the period of main function WEthTrcv\_MainFunction in seconds.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enables / Disables WEthTrcv\_SetTransceiverMode API

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Description* -- *Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 0 .. 255 *Default value* 1 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* WEthTrcvGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_WEthTrcv\_00004 :**  *Name* WEthTrcvVersionInfoApi *Parent Container* WEthTrcvGeneral

*Description* Enables / Disables version info API

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Parent Container* WEthTrcvGeneral

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_WEthTrcv\_00006 :**  *Name* WEthTrcvSetTransceiverModeApi

*SWS Item* **ECUC\_WEthTrcv\_00002 :**  *Name* WEthTrcvMaxTrcvsSupported

*Parent Container* WEthTrcvGeneral

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_WEthTrcv\_00032 :**  *Name* WEthTrcvMainFunctionPeriod

50 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_WEthTrcv\_00005 :**  *Name* WEthTrcvVersionInfoApiMacro

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

of the partitions.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Enables / Disables version info API macro implementation

*Link time* -- *Post-build time* --

*Description* Maps the Wireless Ethernet transceiver driver to zero or multiple ECUC

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

[SWS\_WEthTrcv\_CONSTR\_00095] ⌈ The module will operate as an independent instance in each of the partitions, means the called API will only target the partition it

[SWS\_WEthTrcv\_CONSTR\_00096] ⌈ WEthTrcvConfig and WEthCtrlConfig of one

communication channel shall all reference the same ECUC partition. ⌋()

partitions to make the modules API available in this partition. The Wireless Ethernet transceiver driver will operate as an independent instance in each

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Post-Build Variant* 

*No Included Containers* 

is called in.⌋()

*Class* 

*Scope / Dependency* scope: local

*Parent Container* WEthTrcvGeneral

*Scope / Dependency* scope: local

*Parent Container* WEthTrcvGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_WEthTrcv\_10024 :**  *Name* WEthTrcvEcucPartitionRef

*Type* Reference to [ EcucPartition ]

51 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-51-0"></span>**10.2Published Information**

Additional module-specific published parameters are listed below if applicable.

52 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-52-0"></span>**11 Not applicable requirements**

53 of 53 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -