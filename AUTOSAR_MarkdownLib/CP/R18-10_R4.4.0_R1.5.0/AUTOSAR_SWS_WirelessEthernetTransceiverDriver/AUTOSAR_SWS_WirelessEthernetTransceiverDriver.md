Basic Software Multicore Distribution (DRAFT)

Editorial changes

Initial Release

Ethernet Transceiver Driver

**Document Title** Specification Wireless

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

**Document Identification No** 799

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

1 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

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

2 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

8.3.3 [WEthTrcv\\_GetTransceiverMode...........................................................](#page-20-1) 21 8.3.4 WEthTrcv\_GetLinkState [.......................................................................](#page-21-0) 22 8.3.5 WEthTrcv\_SetRadioParams [.................................................................](#page-21-1) 22 8.3.6 [WEthTrcv\\_SetChanRxParams..............................................................](#page-22-0) 23 8.3.7 [WEthTrcv\\_SetChanTxParams..............................................................](#page-24-0) 25 8.3.8 WEthTrcv\_GetChanRxParams [.............................................................](#page-25-0) 26 8.3.9 WEthTrcv\_GetVersionInfo [....................................................................](#page-26-0) 27 8.4 [Call-back notifications.................................................................................](#page-26-1) 27 8.5 Interrupt service routines [............................................................................](#page-26-2) 27 8.6 Scheduled functions [...................................................................................](#page-27-0) 28 8.6.1 [WEthTrcv\\_MainFunction.......................................................................](#page-27-1) 28 8.7 [Expected Interfaces....................................................................................](#page-27-2) 28 8.7.1 Mandatory Interfaces [............................................................................](#page-29-0) 30 8.7.2 [Optional Interfaces................................................................................](#page-29-1) 30 8.7.3 Configurable interfaces [.........................................................................](#page-29-2) 30

9 Sequence diagrams [.........................................................................................](#page-30-0) 31

10 Configuration specification [...............................................................................](#page-31-0) 32

11 [Not applicable requirements.............................................................................](#page-49-0) 50

10.1 [Containers and configuration parameters...................................................](#page-36-0) 37 10.1.1 [WEthTrcv...........................................................................................](#page-36-1) 37 10.1.2 WEthTrcvConfigSet [...........................................................................](#page-36-2) 37 10.1.3 WEthTrcvConfig [................................................................................](#page-36-3) 37 10.1.4 [WEthTrcvDemEventParameterRefs](#page-39-0) .................................................. 40 10.1.5 [WEthTrcvRadioConfigSet..................................................................](#page-39-1) 40 10.1.6 WEthTrcvRadioConfig [.......................................................................](#page-39-2) 40 10.1.7 [WEthTrcvRadioChannelTxQueueConfig](#page-42-0) ........................................... 43 10.1.8 [WEthTrcvAntennaConfigSet..............................................................](#page-44-0) 45 10.1.9 WEthTrcvAntennaConfig [...................................................................](#page-44-1) 45 10.1.10 WEthTrcvGeneral [..............................................................................](#page-44-2) 45 10.2 [Published Information.................................................................................](#page-48-0) 49

4 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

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

5 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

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

6 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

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

7 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-7-0"></span>**3.2 Related standards and norms**

<span id="page-7-1"></span>[16] IEEE 802.11-2012

**3.3 Related specification**

[15] IEC 7498-1 The Basic Model, IEC Norm, 1994

[\[3\]](#page-6-2) which is also valid for Wireless Ethernet Transceiver.

required specification for Wireless Ethernet Transceiver.

AUTOSAR provides a General Specification on Basic Software (SWS BSW General)

Thus, the specification SWS BSW General [\[3\]](#page-6-2) shall be considered as additional and

Furthermore, this document uses the Ethernet Transceiver Driver as a base for the requirements, APIs and configuration, because the wired and the wireless use case have many things (but not all) in common. The term "Ethernet Transceiver Driver" as used in this document describes the class of Ethernet drivers regardless of the used physical layer and means Wireless as well as Wired Ethernet Transceiver Drivers.

8 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-8-0"></span>**4 Constraints and assumptions**

The Microcontroller Abstraction Layer Multi-Core Distribution Concept is

The Wireless Ethernet Driver is intended to be used for wireless access of customer

hardware (Access Point mode) and for wireless access of Vehicle-2-X (V2X)

implemented as "draft" in this software specification. Refer to chapter 10 for

<span id="page-8-1"></span>**4.1 Limitations**

more information.

<span id="page-8-2"></span>**4.2 Applicability to car domains**

applications / BSW Modules (using a meshed network).

9 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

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

10 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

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

11 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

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

12 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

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

13 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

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

14 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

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

15 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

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

16 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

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

Rte\_Dem\_Type.h Dem\_EventStatusType

Eth\_GeneralTypes.h EthTrcv\_ModeType

StandardTypes.h Std\_VersionInfoType WEth\_GeneralTypes WEth\_GeneralTypes.h WEthTrcv\_GetChanRxParamIdType

> WEth\_GeneralTypes.h WEthTrcv\_SetChanRxParamIdType WEth\_GeneralTypes.h WEthTrcv\_SetChanTxParamIdType WEth\_GeneralTypes.h WEthTrcv\_SetRadioParamIdType

*Module Header File Imported Type* Dem Rte\_Dem\_Type.h Dem\_EventIdType

Std\_Types StandardTypes.h Std\_ReturnType

Eth\_GeneralTypes Eth\_GeneralTypes.h EthTrcv\_LinkStateType

<span id="page-16-1"></span>**8.1 Imported types** 

**[SWS\_WEthTrcv\_00027]** ⌈

**8.2 Type definitions**

<span id="page-16-3"></span>**8.2.1 WEthTrcv\_ConfigType**

*Name:* WEthTrcv\_ConfigType

*Range:* Implementation specific.

**8.2.2 WEthTrcv\_SetRadioParamIdType**

*Name:* WEthTrcv\_SetRadioParamIdType

**[SWS\_WEthTrcv\_00098]** ⌈

*Type:* Structure

*Available via:* WEthTrcv.h

**[SWS\_WEthTrcv\_10008]** ⌈

*Type:* Enumeration

<span id="page-16-2"></span>⌋ ()

<span id="page-16-4"></span>⌋ ()

17 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

*Range:* WETHTRCV\_SETRADIOPID\_SEL\_TRCV\_CHCFG 0x01Select which channel

*Description:* Implementation specific structure of the post build configuration

AUTOSAR CP Release 4.4.0

config within the

WETHTRCV\_SETRADIOPID\_SET\_CHCFGID 0x02Switch to another

WETHTRCV\_SETRADIOPID\_TOLLINGZONE\_INFO 0x03 Information of entering

WETHTRCV\_SETCHRXPID\_FREQ 0x02 Center frequency of a channel WETHTRCV\_SETCHRXPID\_CSPWRTRESH 0x03Parameter for Rx busy detection WETHTRCV\_SETCHRXPID\_RADIO\_MODE 0x04Param for Rx Radio Mode

*Description:* Wireless radio settings for the transceiver

*Name:* WEthTrcv\_SetChanRxParamIdType

*Range:* WETHTRCV\_SETCHRXPID\_BITRATE 0x00Bitrate

*Description:* Wireless channel settings for the receive side

WETHTRCV\_SETCHRXPID\_BANDWIDTH 0x01Bandwidth

WETHTRCV\_SETCHRXPID\_ANTENNA 0x05 Rx Antenna Id

WETHTRCV\_SETCHTXPID\_BANDWIDTH 0x01 Bandwidth

WETHTRCV\_SETCHTXPID\_TXPOWER 0x02 Transmission power WETHTRCV\_SETCHTXPID\_DCC\_CBR 0x03 Param for Channel Busy

WETHTRCV\_SETCHTXPID\_TXQSEL 0x04 Selection of the transmit

WETHTRCV\_SETCHTXPID\_TXQCFG\_AIFSN 0x05 Arbitration inter-frame-

WETHTRCV\_SETCHTXPID\_TXQCFG\_CWMIN 0x06 Contention window min WETHTRCV\_SETCHTXPID\_TXQCFG\_CWMAX 0x07 Contention window max WETHTRCV\_SETCHTXPID\_TXQCFG\_TXOP 0x08 TXOP duration limit [µs]

WETHTRCV\_SETCHTXPID\_RADIO\_MODE 0x09 Param for Tx Radio Mode

*Available via:* WEth\_GeneralTypes.h

**8.2.3 WEthTrcv\_SetChanRxParamIdType**

*Available via:* WEth\_GeneralTypes.h

**8.2.4 WEthTrcv\_SetChanTxParamIdType**

*Name:* WEthTrcv\_SetChanTxParamIdType

*Range:* WETHTRCV\_SETCHTXPID\_BITRATE 0x00 Bitrate

**[SWS\_WEthTrcv\_10009]** ⌈

**[SWS\_WEthTrcv\_10011]** ⌈

*Type:* Enumeration

*Type:* Enumeration

<span id="page-17-0"></span>⌋ ()

<span id="page-17-1"></span>⌋ ()

18 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

context mode

transceiver should be set within multichannel

channel config in single channel context mode or in multichannel context mode (requires previous selection of channel config in transceiver)

and leaving a Tolling

Zone Area

Ratio for DCC

should be set

divided by 32

queue for that the settings

spacing number (multiplier with value of 0 to 15)

WETHTRCV\_SETCHTXPID\_ANTENNA 0x0A Tx Antenna Id WETHTRCV\_SETCHTXPID\_PACKET\_INTERVAL 0x0C Packet interval for

*Range:* WETHTRCV\_GETCHRXPID\_CBR 0x00Parameter Id for Channel Busy Ratio

WETHTRCV\_BW\_5MHz 0x00 Indicates 5 MHz WETHTRCV\_BW\_10MHz 0x01 Indicates 10 MHz WETHTRCV\_BW\_20MHz 0x02 Indicates 20 MHz WETHTRCV\_BW\_40MHz 0x03 Indicates 40 MHz

*Range:* 0..399 -- Valid values of 0.5db with an offset of -100dBm

*Description:* Power of frame, in 0.5 dBm units, raw value 0 equals -100 dBm

400..65535 -- Invalid

WETHTRCV\_GETCHRXPID\_CIT 0x01Parameter Id for Channel Idle Time

*Description:* --

**[SWS\_WEthTrcv\_10007]** ⌈

*Type:* Enumeration

*Available via:* WEth\_GeneralTypes.h

**8.2.6 WEthTrcv\_BandwidthType**

*Name:* WEthTrcv\_BandwidthType

*Description:* Bandwidth of a radio channel *Available via:* WEth\_GeneralTypes.h

*Name:* WEthTrcv\_TxPwrLvlType

*Available via:* WEth\_GeneralTypes.h

*Name:* WEthTrcv\_RssiType

**8.2.7 WEthTrcv\_TxPwrLvlType**

**[SWS\_WEthTrcv\_10014]** ⌈

*Type:* uint16

**8.2.8 WEthTrcv\_RssiType**

**[SWS\_WEthTrcv\_10016]** ⌈

**[SWS\_WEthTrcv\_10012]** ⌈

*Type:* uint32

<span id="page-18-0"></span>⌋ ()

<span id="page-18-1"></span>⌋ ()

<span id="page-18-2"></span>⌋ ()

<span id="page-18-3"></span>⌋ ()

*Available via:* WEth\_GeneralTypes.h

**8.2.5 WEthTrcv\_GetChanRxParamIdType**

*Name:* WEthTrcv\_GetChanRxParamIdType

*Description:* Wireless channel properties of the receive side

*Range:* 0x0000004..0xFFFFFFF -- Invalid

WETHTRCV\_SETCHTXPID\_DCC\_STATE 0x0D State of DCC state

19 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

machine

transmission interspace

*Range:* 0..399 -- Valid values of 0.5db with an offset of -100dBm

*Description:* Power of frame, in 0.5 dBm units, raw value 0 equals -100 dBm

WETHTRCV\_MODE\_OFF 0x00 Radio is off WETHTRCV\_MODE\_RX 0x01 Receive is on WETHTRCV\_MODE\_TX 0x02 Transmit is on

*Description:* Radio operation mode with multiple radio channel configurations

WETHTRCV\_MODE\_RX\_TX 0x03 Receive and Transmit is on WETHTRCV\_MODE\_SWITCHED 0x04 Radio channel switching is on

const WEthTrcv\_ConfigType\* CfgPtr

400..65535 -- Invalid

*Type:* uint16

<span id="page-19-0"></span>⌋ ()

<span id="page-19-1"></span>⌋ ()

*Available via:* WEth\_GeneralTypes.h

*Name:* WEthTrcv\_RadioModeType

*Available via:* WEth\_GeneralTypes.h

*Syntax:* void WEthTrcv\_Init(

None

)

**8.3 Function definitions**

**8.3.1 WEthTrcv\_Init**

*Service ID[hex]:* 0x01

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋ ()

**[SWS\_WEthTrcv\_00028]** ⌈ *Service name:* WEthTrcv\_Init

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* WEthTrcv.h

**[SWS\_WEthTrcv\_10022]** ⌈

*Range:* 0x00000005..0xFFFFFFFF -- Invalid

<span id="page-19-2"></span>This is a list of functions provided for upper layer modules.

*Parameters (in):* CfgPtr Points to the implementation specific structure

*Description:* Initializes the Wireless Ethernet Transceiver Driver

be used. **SWS\_EthTrcv\_00115** does not apply. ⌋()

**8.2.9 WEthTrcv\_RadioModeType**

**[SWS\_WEthTrcv\_10018]** ⌈

*Type:* uint32

20 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

The function shall behave as EthTrcv\_Init in [\[7\],](#page-6-3) **SWS\_EthTrcv\_00028**. Instead of ETHTRCV\_E\_XXX the corresponding development error WETHTRCV\_E\_XXX shall

<span id="page-20-0"></span>**8.3.2 WEthTrcv\_SetTransceiverMode**

)

None

<span id="page-20-1"></span>**8.3.3 WEthTrcv\_GetTransceiverMode**

)

None

*Return value:* Std\_ReturnType E\_OK: success

*Description:* Obtains the state of the indexed transceiver

*Service name:* WEthTrcv\_GetTransceiverMode

*Return value:* Std\_ReturnType E\_OK: Service accepted

*Description:* Enables / disables the indexed transceiver

The function shall behave as EthTrcv\_SetTransceiverMode in [\[7\],](#page-6-3)

development error WETHTRCV\_E\_YYY shall be used. Instead of

**SWS\_EthTrcv\_00117** and **SWS\_EthTrcv\_00118** do not apply. ⌋()

*Syntax:* Std\_ReturnType WEthTrcv\_GetTransceiverMode(

EthTrcv\_ModeType\* TrcvModePtr

*Parameters (in):* TrcvId Index of the transceiver within the context of the Wireless Ethernet Transceiver Driver

*Parameters (out):* TrcvModePtr ETHTRCV\_MODE\_DOWN: the transceiver is disabled

uint8 TrcvId,

functions shall be used. Instead of ETHTRCV\_E\_YYY the corresponding

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

*Service name:* WEthTrcv\_SetTransceiverMode

*Syntax:* Std\_ReturnType WEthTrcv\_SetTransceiverMode(

EthTrcv\_ModeType CtrlMode

Transceiver Driver

TrcvId Index of the transceiver within the context of the Ethernet

ETHTRCV\_MODE\_ACTIVE: enable the transceiver

CtrlMode ETHTRCV\_MODE\_DOWN: disable the transceiver

E\_NOT\_OK: Service denied

**SWS\_EthTrcv\_00042**. Instead of EthTrcv\_XXX, the corresponding WEthTrcv\_XXX

EthTrcvSetTransceiverModeApi, WEthTrcvSetTransceiverModeApi shall be used.

uint8 TrcvId,

**[SWS\_WEthTrcv\_00042]** ⌈

*Service ID[hex]:* 0x03

*Parameters (out):* None

*Available via:* WEthTrcv.h

**[SWS\_WEthTrcv\_10023]** ⌈

**[SWS\_WEthTrcv\_00048]** ⌈

*Service ID[hex]:* 0x04

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* WEthTrcv.h

*Parameters (in):*

*Parameters (inout):*

⌋ ()

21 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

ETHTRCV\_MODE\_ACTIVE: the transceiver is enable

E\_NOT\_OK: transceiver could not be initialized

⌋ ()

**[SWS\_WEthTrcv\_10024]** ⌈

<span id="page-21-0"></span>**8.3.4 WEthTrcv\_GetLinkState**

*Service name:* WEthTrcv\_GetLinkState

)

None

*Return value:* Std\_ReturnType E\_OK: success

*Description:* Obtains the link state of the indexed transceiver

*Syntax:* Std\_ReturnType WEthTrcv\_SetRadioParams( uint8 TrcvId,

uint8 NumParams

const uint32\* ParamValue,

**[SWS\_WEthTrcv\_00061]** ⌈

*Service ID[hex]:* 0x06

*Parameters (inout):*

⌋ ()

<span id="page-21-1"></span>used. ⌋()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* WEthTrcv.h

**[SWS\_WEthTrcv\_10073]** ⌈

**[SWS\_WEthTrcv\_10025]** ⌈

*Service ID[hex]:* 0x30

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.5 WEthTrcv\_SetRadioParams**

)

*Service name:* WEthTrcv\_SetRadioParams

The function shall behave as EthTrcv\_GetTransceiverMode in [\[7\],](#page-6-3)

WEthTrcvGetTransceiverModeApi shall be used. ⌋()

*Syntax:* Std\_ReturnType WEthTrcv\_GetLinkState( uint8 TrcvId,

**SWS\_EthTrcv\_00048**. Instead of EthTrcv\_Init, the WEthTrcv\_Init function shall be

EthTrcv\_LinkStateType\* LinkStatePtr

*Parameters (in):* TrcvId Index of the transceiver within the context of the Ethernet Transceiver Driver

*Parameters (out):* LinkStatePtr ETHTRCV\_LINK\_STATE\_DOWN: transceiver is disconnected

The function shall behave as EthTrcv\_GetLinkState in [\[7\],](#page-6-3) **SWS\_EthTrcv\_00061**.

ETHTRCV\_E\_XXX the corresponding development error WETHTRCV\_E\_XXX shall be used. Instead of EthTrcvGetLinkStateApi, WEthTrcvGetLinkStateApi shall be

Instead of EthTrcv\_Init, the WEthTrcv\_Init function shall be used. Instead of

ETHTRCV\_LINK\_STATE\_ACTIVE: transceiver is connected

E\_NOT\_OK: transceiver could not be initialized

WETHTRCV\_E\_XXX shall be used. Instead of EthTrcvGetTransceiverModeApi,

used. Instead of ETHTRCV\_E\_XXX the corresponding development error

22 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

const WEthTrcv\_SetRadioParamIdType\* ParamIds,

E\_NOT\_OK: failed writing parameters

TrcvId Index of the transceiver ParamIds IDs of the Parameters to set ParamValue Values of the Parameters to set NumParams Number of Parameters to set

*Description:* Set values related to a transceiver's wireless radio. For example, this could be the

*Parameters (in):*

*Parameters (out):* None

*Available via:* WEthTrcv.h

**[SWS\_WEthTrcv\_10067]** ⌈

**[SWS\_WEthTrcv\_10027]** ⌈

**[SWS\_WEthTrcv\_10028]** ⌈

**[SWS\_WEthTrcv\_10029]** ⌈

**[SWS\_WEthTrcv\_10030]** ⌈

**[SWS\_WEthTrcv\_10031]** ⌈

**[SWS\_WEthTrcv\_10033]** ⌈

error WETHTRCV\_E\_PARAM\_POINTER. ⌋()

**8.3.6 WEthTrcv\_SetChanRxParams**

*Service name:* WEthTrcv\_SetChanRxParams

None

ParamIds and ParamValues parameters. ⌋()

*Return value:* Std\_ReturnType E\_OK: success

selection of the radio settings (channel, ...).

development error WETHTRCV\_E\_UNINIT. ⌋(**SRS\_BSW\_00487**)

The function shall use the type mapping from **SWS\_WEthTrcv\_10059** for the

If development error detection is enabled: the function shall check that the service WEthTrcv\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter TrcvId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_TRCV\_ID otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

If development error detection is enabled: the function shall check the parameter RadioId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_PARAM otherwise (if DET is disabled) return E\_NOT\_OK.

If development error detection is enabled: the function shall check the parameter ParamIds for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter

ParamValues for being valid. If the check fails, the function shall raise the

<span id="page-22-0"></span>development error WETHTRCV\_E\_PARAM\_POINTER. ⌋()

*Syntax:* Std\_ReturnType WEthTrcv\_SetChanRxParams( uint8 TrcvId, uint8 RadioId,

*Parameters (inout):*

⌋ ()

⌋()

23 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

const WEthTrcv\_SetChanRxParamIdType\* ParamIds,

RadioId Index of the Transceiver's Radio (including channel)

E\_NOT\_OK: failed writing parameters

const uint32\* ParamValues,

TrcvId Index of the transceiver

ParamIds IDs of the Parameters to set ParamValues Values of the Parameters to set NumParams Number of Parameters to set

*Description:* Set values related to the receive direction of a transceiver's wireless channel.For example, this could be a channel parameter like the frequency.

The function shall use the type mapping from **SWS\_WEthTrcv\_10061** for the

development error WETHTRCV\_E\_UNINIT. ⌋(**SRS\_BSW\_00487**)

If development error detection is enabled: the function shall check that the service WEthTrcv\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter TrcvId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_TRCV\_ID otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

If development error detection is enabled: the function shall check the parameter RadioId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_PARAM otherwise (if DET is disabled) return E\_NOT\_OK.

If development error detection is enabled: the function shall check the parameter ParamIds for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter

ParamValues for being valid. If the check fails, the function shall raise the

development error WETHTRCV\_E\_PARAM\_POINTER. ⌋()

uint8 NumParams

)

None

ParamIds and ParamValues parameters. ⌋()

*Return value:* Std\_ReturnType E\_OK: success

*Service ID[hex]:* 0x31

*Parameters (out):* None

*Available via:* WEthTrcv.h

**[SWS\_WEthTrcv\_10068]** ⌈

**[SWS\_WEthTrcv\_10034]** ⌈

**[SWS\_WEthTrcv\_10035]** ⌈

**[SWS\_WEthTrcv\_10036]** ⌈

**[SWS\_WEthTrcv\_10037]** ⌈

**[SWS\_WEthTrcv\_10038]** ⌈

error WETHTRCV\_E\_PARAM\_POINTER. ⌋()

*Parameters (in):*

*Parameters (inout):*

⌋ ()

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

24 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

const WEthTrcv\_SetChanTxParamIdType\* TxParamIds,

RadioId Index of the Transceiver's Radio (including channel)

E\_NOT\_OK: failed writing parameters

<span id="page-24-0"></span>**8.3.7 WEthTrcv\_SetChanTxParams**

)

None

*Return value:* Std\_ReturnType E\_OK: success

TxParamIds and ParamValues parameters. ⌋()

*Service name:* WEthTrcv\_SetChanTxParams

*Syntax:* Std\_ReturnType WEthTrcv\_SetChanTxParams( uint8 TrcvId, uint8 RadioId,

uint8 NumParams

const uint32\* ParamValues,

TrcvId Index of the transceiver

TxParamIds IDs of the Parameters to set ParamValues Values of the Parameters to set NumParams Number of Parameters to set

*Description:* Set values related to the transmit direction of a transceiver's wireless channel. For

example, this could be the bitrate of a channel.

The function shall use the type mapping from **SWS\_WEthTrcv\_10063** for the

development error WETHTRCV\_E\_UNINIT. ⌋(**SRS\_BSW\_00487**)

If development error detection is enabled: the function shall check that the service WEthTrcv\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter TrcvId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_TRCV\_ID otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

If development error detection is enabled: the function shall check the parameter RadioId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_PARAM otherwise (if DET is disabled) return E\_NOT\_OK.

If development error detection is enabled: the function shall check the parameter

TxParamIds for being valid. If the check fails, the function shall raise the

development error WETHTRCV\_E\_PARAM\_POINTER. ⌋()

**[SWS\_WEthTrcv\_10040]** ⌈

*Service ID[hex]:* 0x32

*Parameters (out):* None

*Available via:* WEthTrcv.h

**[SWS\_WEthTrcv\_10069]** ⌈

**[SWS\_WEthTrcv\_10042]** ⌈

**[SWS\_WEthTrcv\_10043]** ⌈

**[SWS\_WEthTrcv\_10044]** ⌈

**[SWS\_WEthTrcv\_10045]** ⌈

*Parameters (in):*

*Parameters (inout):*

⌋ ()

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

25 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

If development error detection is enabled: the function shall check the parameter

const WEthTrcv\_GetChanRxParamIdType\* ParamIds,

RadioId Index of the Transceiver's Radio ( including channel)

E\_NOT\_OK: failed reading parameters

could be a Channel Busy Ratio (CBR) or the average Channel Idle Time (CIT).

ParamValues for being valid. If the check fails, the function shall raise the

<span id="page-25-0"></span>development error WETHTRCV\_E\_PARAM\_POINTER. ⌋()

*Syntax:* Std\_ReturnType WEthTrcv\_GetChanRxParams( uint8\* TrcvId, uint8 RadioId,

> uint32\* ParamValues, uint8 NumParams

TrcvId Index of the transceiver

*Parameters (out):* ParamValues Values of the requested Parameters

ParamIds IDs of the Parameters to read NumParams Number of Parameters to read

*Description:* Read values related to the receive direction of the transceiver. For example, this

The function shall use the type mapping from **SWS\_WEthTrcv\_10065** for the

development error WETHTRCV\_E\_UNINIT. ⌋(**SRS\_BSW\_00487**)

If development error detection is enabled: the function shall check that the service WEthTrcv\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter TrcvId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_TRCV\_ID otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

If development error detection is enabled: the function shall check the parameter RadioId for being valid. If the check fails, the function shall raise the development

**[SWS\_WEthTrcv\_10046]** ⌈

**[SWS\_WEthTrcv\_10048]** ⌈

*Service ID[hex]:* 0x33

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* WEthTrcv.h

**[SWS\_WEthTrcv\_10070]** ⌈

**[SWS\_WEthTrcv\_10050]** ⌈

**[SWS\_WEthTrcv\_10051]** ⌈

**[SWS\_WEthTrcv\_10052]** ⌈

**8.3.8 WEthTrcv\_GetChanRxParams**

)

None

ParamIds and ParamValues parameters. ⌋()

*Return value:* Std\_ReturnType E\_OK: success

*Service name:* WEthTrcv\_GetChanRxParams

26 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

error WETHTRCV\_E\_INV\_PARAM otherwise (if DET is disabled) return E\_NOT\_OK.

If development error detection is enabled: the function shall check the parameter ParamIds for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter

Std\_VersionInfoType\* VersionInfoPtr

If development error detection is enabled: the function shall check the parameter

<span id="page-26-2"></span>The Wireless Ethernet Transceiver Driver does not provide any callback functions.

The Wireless Ethernet Transceiver Driver does not provide any interrupt service

VersionInfoPtr for being valid. If the check fails, the function shall raise the

ParamValues for being valid. If the check fails, the function shall raise the

*Parameters (out):* VersionInfoPtr Version information of this module

*Description:* Returns the version information of this module

<span id="page-26-1"></span>development error WETHTRCV\_E\_PARAM\_POINTER. ⌋()

<span id="page-26-0"></span>development error WETHTRCV\_E\_PARAM\_POINTER. ⌋()

⌋()

**[SWS\_WEthTrcv\_10053]** ⌈

**[SWS\_WEthTrcv\_10054]** ⌈

**[SWS\_WEthTrcv\_00082]** ⌈

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* WEthTrcv.h

**[SWS\_WEthTrcv\_00093]** ⌈

**8.4 Call-back notifications**

**8.5 Interrupt service routines**

*Service ID[hex]:* 0x0b

*Parameters (in):* None

*Return value:* None

*Parameters (inout):*

⌋ ()

routines.

**8.3.9 WEthTrcv\_GetVersionInfo**

*Service name:* WEthTrcv\_GetVersionInfo

None

)

*Syntax:* void WEthTrcv\_GetVersionInfo(

error WETHTRCV\_E\_PARAM\_POINTER. ⌋()

27 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-27-0"></span>**8.6 Scheduled functions**

<span id="page-27-1"></span>**8.6.1 WEthTrcv\_MainFunction**

*Service name:* WEthTrcv\_MainFunction

)

*Available via:* SchM\_WEthTrcv.h

**8.7 Expected Interfaces**

*Syntax:* void WEthTrcv\_MainFunction( void

transceiver mode changed.

*Description:* Used for polling state changes. Calls EthIf\_TrcvModeIndication when the

In this chapter all external interfaces required from other modules are listed.

**[SWS\_WEthTrcv\_00106]** ⌈

*Service ID[hex]:* 0x0c

<span id="page-27-2"></span>⌋ ()

28 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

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

29 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

«realize»

WEthTrcv\_Types

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value.

read out. If the function is triggered by previous call of EthTrcv\_SetTransceiverMode it can directly be called

This chapter defines all external interfaces which are required to fulfill the core

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

EthIf\_TrcvModeIndication EthIf.h Called asynchronously when a mode change has been

SchM\_Enter\_WEthTrcv SchM\_<Mip>.h Invokes the SchM\_Enter function to enter a module local exclusive area.

WEth\_WriteTrcvRegs WEth.h Configures a transceivers registers or triggers a function

SchM\_Exit\_WEthTrcv SchM\_<Mip>.h Invokes the SchM\_Exit function to exit an exclusive area.

This chapter defines all external interfaces which are required to fulfill an optional

Det\_ReportError Det.h Service to report development errors.

The Wireless Ethernet Transceiver Driver does not use configurable interfaces.

WEth\_ReadTrcvRegs WEth.h Reads a transceiver register

*API function Header File Description*

within the trigger function.

offered by the receiver

<span id="page-29-0"></span>**8.7.1 Mandatory Interfaces**

functionality of the module.

**[SWS\_WEthTrcv\_00085]** ⌈

**8.7.2 Optional Interfaces**

functionality of the module.

**[SWS\_WEthTrcv\_00120]** ⌈

**8.7.3 Configurable interfaces**

<span id="page-29-1"></span>⌋ ()

<span id="page-29-2"></span>⌋ ()

*API function Header File Description*

30 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

The Wireless Ethernet Transceiver driver will interact with Ethernet Interface in the same way as the Ethernet Transceiver driver, see sequence diagrams in [\[5\].](#page-6-6) Note:

there is no Link State Change event in Wireless Ethernet Transceiver driver.

<span id="page-30-0"></span>**9 Sequence diagrams**

31 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-31-0"></span>**10 Configuration specification**

32 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

+subContainer

+subContainer

WEthTrcv: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

WEthTrcvGeneral: EcucParamConfContainerDef

+container

33 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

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

AUTOSAR CP Release 4.4.0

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

Chapter 10.1 specifies the structure (containers) and the parameters of the module

WEthTrcvId: EcucIntegerParamDef

symbolicNameValue = true

WEthTrcvBusId: EcucIntegerParamDef

WEthTrcvPhysLayerType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

WEthTrcvDemEventParameterRefs: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

+reference

+reference

+parameter

+parameter

+parameter

WEthTrcvConfigEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

WEthTrcvRadioConfigSetRef: EcucReferenceDef

min = 0 max = 255

min = 0 max = 255

Wireless Ethernet Transceiver Driver.

WEthTrcv: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

WEthTrcvConfigSet: EcucParamConfContainerDef

+container

+subContainer

WEthTrcvConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

34 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

WEthTrcvCtrlRef: EcucReferenceDef requiresSymbolicNameValue = true

WEthCtrlConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

TRCV\_PHYS\_LAYER\_TYPE\_80211\_P: EcucEnumerationLiteralDef

> WETHTRCV\_E\_ACCESS: EcucReferenceDef

WEthTrcvRadioConfigSet: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

requiresSymbolicNameValue = true

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+reference

+literal

+destination

+reference

lowerMultiplicity = 0 upperMultiplicity = 1

+destination

Chapter 10.2 specifies additionally published information of the module Wireless

Ethernet Transceiver Driver.

lowerMultiplicity = 0 upperMultiplicity = \*

WEthTrcvAntennaConfig: EcucParamConfContainerDef

WEthTrcvAntennaConfigSet: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+container

WEthTrcv: EcucModuleDef

35 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

WEthTrcvAntennaId: EcucIntegerParamDef

symbolicNameValue = true

min = 0 max = 255

+parameter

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

36 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

+parameter

+parameter

+parameter

+parameter

<span id="page-36-0"></span>**10.1Containers and configuration parameters**

*SWS Item* **ECUC\_WEthTrcv\_10023 :** 

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_WEthTrcv\_00016 :** 

*SWS Item* **ECUC\_WEthTrcv\_00012 :** 

*SWS Item* **ECUC\_WEthTrcv\_00015 :** 

*Container Name* WEthTrcvConfig

*Name* WEthTrcvBusId

*Container Name Multiplicity Scope / Dependency* 

*Description* Configuration of the individual transceiver

*Container Name* WEthTrcvConfigSet

*Module Name WEthTrcv*

*Post-Build Variant Support* true

<span id="page-36-2"></span>**10.1.2 WEthTrcvConfigSet**

*Configuration Parameters* 

<span id="page-36-3"></span>**10.1.3 WEthTrcvConfig**

*Configuration Parameters* 

*Included Containers* 

<span id="page-36-1"></span>implementation. ⌋()

**10.1.1 WEthTrcv**

*Included Containers* 

The following chapters summarize all configuration parameters.

*Module Description* Configuration of Ethernet Transceiver Driver module

[SWS\_WEthTrcv\_00094] DRAFT ⌈ The Wireless Ethernet Transceiver Driver module shall reject configurations with partition mappings, which are not supported by the

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

WEthTrcvConfigSet 1 This container contains the configuration parameters and sub

WEthTrcvGeneral 1 General configuration of Wireless Ethernet Transceiver Driver

*Description* This container contains the configuration parameters and sub containers of

the AUTOSAR WEthTrcv module.

WEthTrcvConfig 1..\* Configuration of the individual transceiver

containers of the AUTOSAR WEthTrcv module.

WEthTrcvAntennaConfigSet 1 This container contains the antenna configurations.

module WEthTrcvRadioConfigSet 1..\* This container contains the radio configurations.

37 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

MII/SPI) to the transceiver's hardware module. For example the MII index if

*Description* Specifies the hardware id used for lower level bus interface access (e.g.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

MII would have been used.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Specifies the instance ID of the configured transceiver.

*Value Configuration Class Pre-compile time* X All Variants

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Description* Specifies the physical layer type of the Wireless Ethernet transceiver link.

*Range* TRCV\_PHYS\_LAYER\_TYPE\_80211\_P 802.11p physical layer

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

The ECUC partition referenced is a subset of the ECUC partitions where

*Parent Container* WEthTrcvConfig

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_WEthTrcv\_00013 :** 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* WEthTrcvId *Parent Container* WEthTrcvConfig

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* WEthTrcvConfig

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_WEthTrcv\_00024 :**  *Name* WEthTrcvPhysLayerType

*Type* EcucEnumerationParamDef

scope: local

*Parent Container* WEthTrcvConfig

*SWS Item* **ECUC\_WEthTrcv\_10025 :**  *Name* WEthTrcvConfigEcucPartitionRef

**Tags:**

atp.Status=draft

38 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

*Description* Maps one Wireless Ethernet transceiver to zero or one ECUC partitions.

the Wireless Ethernet transceiver driver is mapped to.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* -- *Post-build time* --

0..1

*Description* Specifies a reference to the wireless ethernet controller used for lower layer bus interface access to the transceiver.

> *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> > Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-specific error references.

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ WEthCtrlConfig ]

*Description* Reference to a WEthTrcvRadioConfigSet.

*Type* Reference to [ WEthTrcvRadioConfigSet ]

*Container Name Multiplicity Scope / Dependency* 

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Multiplicity* 1

*Multiplicity* 1

*Scope / Dependency* 

*Included Containers* 

s

*Post-Build Variant Value* false

WEthTrcvDemEventParameterRef

referenced by WEthTrcvEcucPartitionRef.⌋()

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* WEthTrcvConfig

*Name* WEthTrcvCtrlRef *Parent Container* WEthTrcvConfig

*Post-Build Variant* 

*Class* 

*Type* Reference to [ EcucPartition ]

*SWS Item* **ECUC\_WEthTrcv\_10022 :** 

*SWS Item* **ECUC\_WEthTrcv\_10001 :**  *Name* WEthTrcvRadioConfigSetRef

39 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

[SWS\_WEthTrcv\_CONSTR\_00097] DRAFT ⌈The ECUC partitions referenced by

WEthTrcvConfigEcucPartitionRef shall be a subset of the ECUC partitions

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

error occurs. The EventId is taken from the referenced

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

<span id="page-39-0"></span>**10.1.4 WEthTrcvDemEventParameterRefs**

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

<span id="page-39-1"></span>**10.1.5 WEthTrcvRadioConfigSet**

*SWS Item* **ECUC\_WEthTrcv\_10002 :**  *Container Name* WEthTrcvRadioConfigSet

*SWS Item* **ECUC\_WEthTrcv\_10003 :**  *Container Name* WEthTrcvRadioConfig

*Description* This container contains the radio configurations.

*Description* Configuration of the individual radio (PHY + MAC).

*Container Name Multiplicity Scope / Dependency* 

*No Included Containers* 

*Configuration Parameters* 

<span id="page-39-2"></span>**10.1.6 WEthTrcvRadioConfig**

*Configuration Parameters* 

*Included Containers* 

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

40 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

WEthTrcvRadioConfig 1..\* Configuration of the individual radio (PHY + MAC).

*SWS Item* **ECUC\_WEthTrcv\_10007 :**  *Name* WEthTrcvRadioChannelBandwidth

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_WEthTrcv\_10012 :** 

*SWS Item* **ECUC\_WEthTrcv\_10006 :**  *Name* WEthTrcvRadioChannelFreq *Parent Container* WEthTrcvRadioConfig

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_WEthTrcv\_10011 :** 

*Parent Container* WEthTrcvRadioConfig

*Type* EcucFloatParamDef

*Name* WEthTrcvRadioChannelMaxTxPower

*Parent Container* WEthTrcvRadioConfig

*Type* EcucFloatParamDef

*Range* [-100 .. 100]

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: local

*Range* [-100 .. 100]

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* --

*Name* WEthTrcvRadioChannelCsPowerThreshold

channel [dBm].

*Value Configuration Class Pre-compile time* X All Variants

*Description* Specifies the frequency of the physical channel [Hz].

18446744073709551615

*Link time* -- *Post-build time* --

*Description* Specifies the transmit power of the physical channel [dBm].

*Value Configuration Class Pre-compile time* X All Variants

*Description* Specifies the bandwidth of the physical channel.

BW\_20MHZ -- BW\_40MHZ -- BW\_5MHZ --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Description* Specifies the threshold for carrier sense (CS) power of the physical

*Link time* -- *Post-build time* --

*Range* BW\_10MHZ --

*Parent Container* WEthTrcvRadioConfig

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

41 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

*Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_WEthTrcv\_10005 :**  *Name* WEthTrcvRadioMode *Parent Container* WEthTrcvRadioConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_WEthTrcv\_10009 :** 

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Name* WEthTrcvRadioId *Parent Container* WEthTrcvRadioConfig

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_WEthTrcv\_10010 :** 

*SWS Item* **ECUC\_WEthTrcv\_10004 :** 

*Parent Container* WEthTrcvRadioConfig

*Type* EcucFloatParamDef

*Name* WEthTrcvRadioChannelTxDatarate

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Specifies the instance ID of the configured radio.

*Value Configuration Class Pre-compile time* X All Variants

*Range* OFF --

*Link time* -- *Post-build time* --

*Description* Specifies the transmit datarate of the physical channel. [bit/s]

*Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Description* Specifies the mode of the radio within a WEthTrcvRadioConfig. Inside of a

RX\_ON -- RX\_TX\_ON -- TX\_ON -- USED\_FOR\_CHANNEL\_SWITCHING --

*Link time* -- *Post-build time* --

WEthTrcvRadioConfigSet different modes for the respective WEthTrcvRadioConfigs

are possible. The WEthTrcvRadioConfigSet can be selected at runtime.

42 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

*Pre-compile time* X All Variants

1..\* Configuration of the individual EDCA transmit queue

*Name* WEthTrcvRadioChannelRxAntenna

channel.

*Type* Reference to [ WEthTrcvAntennaConfig ]

*Value Configuration Class Pre-compile time* X All Variants

*Description* Specifies the antenna used for reception of packets of the physical

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Configuration of the individual EDCA transmit queue of a channel.

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Description* Specifies the antenna used for transmission of packets to the physical

of a channel.

*Parent Container* WEthTrcvRadioConfig

*SWS Item* **ECUC\_WEthTrcv\_10008 :** 

*Parent Container* WEthTrcvRadioConfig

*Name* WEthTrcvRadioChannelTxAntenna

channel.

*Type* Reference to [ WEthTrcvAntennaConfig ]

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

<span id="page-42-0"></span>**10.1.7 WEthTrcvRadioChannelTxQueueConfig**

*SWS Item* **ECUC\_WEthTrcv\_10013 :** 

*SWS Item* **ECUC\_WEthTrcv\_10015 :** 

*Type* EcucIntegerParamDef

*Name* WEthTrcvRadioChannelTxQueueAifsn *Parent Container* WEthTrcvRadioChannelTxQueueConfig

*Value Configuration Class Pre-compile time* X All Variants

*Container Name* WEthTrcvRadioChannelTxQueueConfig

*Multiplicity* 1

*Multiplicity* 1

*Included Containers* 

*Post-Build Variant* 

*Class* 

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 15 *Default value* -- *Post-Build Variant Value* false

g

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

WEthTrcvRadioChannelTxQueueConfi

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

43 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

*Link time* --

*Description* Specifies the arbitration inter frame space number (AIFSN) of the queue.

*Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Specifies the transmit operation duration limit of the queue in [s].

*Description* Specifies the maximum size of the contention windows (CW) of the queue.

*Description* Specifies the minimum size of the contention windows (CW) of the queue.

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_WEthTrcv\_10017 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_WEthTrcv\_10016 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_WEthTrcv\_10014 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_WEthTrcv\_10018 :** 

*Type* EcucFloatParamDef *Range* [3.2E-5 .. 0.00816]

*Name* WEthTrcvRadioChannelTxQueueId *Parent Container* WEthTrcvRadioChannelTxQueueConfig *Description* Specifies the ID (equals priority) of the queue.

*Name* WEthTrcvRadioChannelTxQueueCwMax *Parent Container* WEthTrcvRadioChannelTxQueueConfig

*Value Configuration Class Pre-compile time* X All Variants

*Name* WEthTrcvRadioChannelTxQueueCwMin *Parent Container* WEthTrcvRadioChannelTxQueueConfig

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Name* WEthTrcvRadioChannelTxQueueTxOpDurationLimit

*Parent Container* WEthTrcvRadioChannelTxQueueConfig

*Value Configuration Class Pre-compile time* X All Variants

44 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Scope / Dependency* scope: local

<span id="page-44-0"></span>**10.1.8 WEthTrcvAntennaConfigSet**

<span id="page-44-1"></span>**10.1.9 WEthTrcvAntennaConfig**

*SWS Item* **ECUC\_WEthTrcv\_10019 :**  *Container Name* WEthTrcvAntennaConfigSet

*SWS Item* **ECUC\_WEthTrcv\_10020 :**  *Container Name* WEthTrcvAntennaConfig

*SWS Item* **ECUC\_WEthTrcv\_10021 :** 

*Name* WEthTrcvAntennaId *Parent Container* WEthTrcvAntennaConfig

*Description* This container contains the antenna configurations.

WEthTrcvAntennaConfig 1..\* Configuration of the individual antenna.

*Container Name Multiplicity Scope / Dependency* 

*Description* Configuration of the individual antenna.

*Description* Specifies the instance ID of the configured antenna.

*Value Configuration Class Pre-compile time* X All Variants

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*No Included Containers* 

*Configuration Parameters* 

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

<span id="page-44-2"></span>**10.1.10 WEthTrcvGeneral**

*SWS Item* **ECUC\_WEthTrcv\_00001 :** 

*Container Name* WEthTrcvGeneral

*Included Containers* 

45 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

*Description* General configuration of Wireless Ethernet Transceiver Driver module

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

46 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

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

47 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_WEthTrcv\_00005 :**  *Name* WEthTrcvVersionInfoApiMacro

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

of the partitions.

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

**Tags:**

*Type* Reference to [ EcucPartition ]

*Link time* -- *Post-build time* --

*Description* Enables / Disables version info API macro implementation

*Link time* -- *Post-build time* --

*Description* Maps the Wireless Ethernet transceiver driver to zero or multiple ECUC

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

[SWS\_WEthTrcv\_CONSTR\_00095] DRAFT ⌈ The module will operate as an

of one communication channel shall all reference the same ECUC partition. ⌋()

independent instance in each of the partitions, means the called API will only target

[SWS\_WEthTrcv\_CONSTR\_00096] DRAFT ⌈ WEthTrcvConfig and WEthCtrlConfig

partitions to make the modules API available in this partition. The Wireless Ethernet transceiver driver will operate as an independent instance in each

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Post-Build Variant* 

*No Included Containers* 

the partition it is called in.⌋()

*Class* 

*Scope / Dependency* scope: local

*Parent Container* WEthTrcvGeneral

*Scope / Dependency* scope: local

*Parent Container* WEthTrcvGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_WEthTrcv\_10024 :**  *Name* WEthTrcvEcucPartitionRef

48 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-48-0"></span>**10.2Published Information**

Additional module-specific published parameters are listed below if applicable.

49 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-49-0"></span>**11 Not applicable requirements**

50 of 50 Document ID 799: AUTOSAR\_SWS\_WirelessEthernetTransceiverDriver - AUTOSAR confidential -