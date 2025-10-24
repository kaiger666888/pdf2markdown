• Alignment of configuration to multicore

• WEthTrcvId, WEthTrcvRadioId and WEthTrcvAntennaId no anymore

• Figures are now at the begin of a

• Fixed text alignment of some artifacts.

• Fixed some incorrect trace references.

• Changed Document Status from Final to

• Basic Software Multicore Distribution

Ethernet Transceiver Driver

**Document Title** Specification of Wireless

**Document Change History**

partition

chapter.

• Editorial corrections

manually configured

• Header File Cleanup

• Editorial changes

• Editorial changes

published

(DRAFT).

5

1 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

• Fixed configuration ranges

• Partition handling released

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 799

Driver

• editorial changes

• Initial Release.

4

2 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

AUTOSAR Release Management

AUTOSAR Release Management

2017-12-08 4.3.1

2016-11-30 4.3.0

Driver

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Driver

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other modules](#page-10-0) 11

[6 Requirements Tracing](#page-11-0) 12

[7 Functional specification](#page-12-0) 13

[8 API specification](#page-19-0) 20

4 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

[8.1 Imported types](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.2 Type definitions](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.2.1 WEthTrcv\\_ConfigType](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.2 WEthTrcv\\_SetRadioParamIdType](#page-20-1) . . . . . . . . . . . . . . . . 21 [8.2.3 WEthTrcv\\_SetChanRxParamIdType](#page-20-2) . . . . . . . . . . . . . . . 21 [8.2.4 WEthTrcv\\_SetChanTxParamIdType](#page-21-0) . . . . . . . . . . . . . . . 22 [8.2.5 WEthTrcv\\_GetChanRxParamIdType](#page-22-0) . . . . . . . . . . . . . . . 23 [8.2.6 WEthTrcv\\_BandwidthType](#page-22-1) . . . . . . . . . . . . . . . . . . . . 23 [8.2.7 WEthTrcv\\_TxPwrLvlType](#page-23-0) . . . . . . . . . . . . . . . . . . . . . 24 [8.2.8 WEthTrcv\\_RssiType](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.9 WEthTrcv\\_RadioModeType](#page-24-0) . . . . . . . . . . . . . . . . . . . . 25 [8.3 Function definitions](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25

[7.1 Wireless Ethernet BSW stack](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.1 Indexing scheme](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.2 Requirements](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.3 Transceiver Parameters](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.4 Key/Value Parameter Mapping](#page-14-0) . . . . . . . . . . . . . . . . . . 15 [7.1.5 MainFunction](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.1.6 V2X Specific Transceiver Requirements](#page-16-1) . . . . . . . . . . . . . 17 [7.1.7 Wake-up support](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2 Error Classification](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.1 Development Errors](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.2 Runtime Errors](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.3 Production Errors](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.4 Extended Production Errors](#page-18-1) . . . . . . . . . . . . . . . . . . . . 19 [7.3 Security Events](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

Driver

[8.3.1 WEthTrcv\\_Init](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.3.2 WEthTrcv\\_SetTransceiverMode](#page-25-0) . . . . . . . . . . . . . . . . . 26 [8.3.3 WEthTrcv\\_GetTransceiverMode](#page-26-0) . . . . . . . . . . . . . . . . . 27 [8.3.4 WEthTrcv\\_GetLinkState](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.5 WEthTrcv\\_SetRadioParams](#page-29-0) . . . . . . . . . . . . . . . . . . . 30 [8.3.6 WEthTrcv\\_SetChanRxParams](#page-30-0) . . . . . . . . . . . . . . . . . . 31 [8.3.7 WEthTrcv\\_SetChanTxParams](#page-31-0) . . . . . . . . . . . . . . . . . . 32 [8.3.8 WEthTrcv\\_GetChanRxParams](#page-33-0) . . . . . . . . . . . . . . . . . . 34 [8.3.9 WEthTrcv\\_GetVersionInfo](#page-34-0) . . . . . . . . . . . . . . . . . . . . . 35 [8.4 Callback notifications](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.5 Scheduled functions](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.5.1 WEthTrcv\\_MainFunction](#page-35-0) . . . . . . . . . . . . . . . . . . . . . 36 [8.6 Expected interfaces](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.6.1 Mandatory interfaces](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . 38 [8.6.2 Optional interfaces](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.6.3 Configurable interfaces](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . 38 [8.7 Service Interfaces](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39

[9 Sequence diagrams](#page-39-0) 40

[10 Configuration specification](#page-40-0) 41

[A Change history of AUTOSAR traceable items](#page-65-0) 66

[lease R24-11](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [A.1.1 Added Specification Items in R24-11](#page-65-2) . . . . . . . . . . . . . . . 66 [A.1.2 Changed Specification Items in R24-11](#page-65-3) . . . . . . . . . . . . . 66 [A.1.3 Deleted Specification Items in R24-11](#page-65-4) . . . . . . . . . . . . . . 66 [A.1.4 Added Constraints in R24-11](#page-65-5) . . . . . . . . . . . . . . . . . . . 66 [A.1.5 Changed Constraints in R24-11](#page-65-6) . . . . . . . . . . . . . . . . . 66 [A.1.6 Deleted Constraints in R24-11](#page-65-7) . . . . . . . . . . . . . . . . . . 66

[lease R23-11](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [A.2.1 Added Specification Items in R23-11](#page-66-1) . . . . . . . . . . . . . . . 67

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-65-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-66-0)

5 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

[10.1 How to read this chapter](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [10.2 Containers and configuration parameters](#page-40-2) . . . . . . . . . . . . . . . . . . 41 [10.2.1 WEthTrcv](#page-40-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [10.2.2 WEthTrcvConfigSet](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . 43 [10.2.3 WEthTrcvConfig](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [10.2.4 WEthTrcvDemEventParameterRefs](#page-48-0) . . . . . . . . . . . . . . . 49 [10.2.5 WEthTrcvRadioConfigSet](#page-49-0) . . . . . . . . . . . . . . . . . . . . . 50 [10.2.6 WEthTrcvRadioConfig](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . 50 [10.2.7 WEthTrcvRadioChannelTxQueueConfig](#page-55-0) . . . . . . . . . . . . . 56 [10.2.8 WEthTrcvAntennaConfigSet](#page-57-0) . . . . . . . . . . . . . . . . . . . 58 [10.2.9 WEthTrcvAntennaConfig](#page-58-0) . . . . . . . . . . . . . . . . . . . . . 59 [10.2.10 WEthTrcvGeneral](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . 60 [10.3 Published Information](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65

Driver

[A.2.2 Changed Specification Items in R23-11](#page-66-2) . . . . . . . . . . . . . 67 [A.2.3 Deleted Specification Items in R23-11](#page-66-3) . . . . . . . . . . . . . . 67 [A.2.4 Added Constraints in R23-11](#page-66-4) . . . . . . . . . . . . . . . . . . . 67 [A.2.5 Changed Constraints in R23-11](#page-66-5) . . . . . . . . . . . . . . . . . 67 [A.2.6 Deleted Constraints in R23-11](#page-66-6) . . . . . . . . . . . . . . . . . . 67

6 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

Driver

<span id="page-6-0"></span>**1 Introduction and functional overview**

Basic Software module Ethernet Wireless driver.

munication Drivers.

nication controller.

parameter of the Ethernet Interface.

Each transceiver may support multiple radio configurations.

This specification specifies the functionality, API and the configuration of the AUTOSAR

In the AUTOSAR Layered Software Architecture, the Wireless Ethernet Transceiver driver belongs to the Microcontroller Abstraction Layer, or more precisely, to the Com-

Provide to the upper layer (Ethernet Interface) a hardware independent interface comprising multiple equal transceivers. This interface shall be uniform for all transceivers. Thus, the upper layer (Ethernet Interface) may access the underlying bus system in a uniform manner. The interface provides functionality for initialization, configuration and data transmission. The configuration of the Wireless Ethernet Transceiver driver however is bus specific, since it takes into account the specific features of the commu-

A single Wireless Ethernet Transceiver driver module supports only one type of transceiver hardware. The Wireless Ethernet Transceiver driver's prefix requires a unique namespace. The Ethernet Interface can access different Wireless Ethernet controller types using different Wireless Ethernet Transceiver drivers using this prefix. The decision which driver to use to access a particular transceiver is a configuration

Figure [1.1](#page-6-1) depicts the lower part of the Wireless Ethernet stack. One Ethernet Interface can access several transceivers using several Wireless Ethernet Transceiver drivers.

<span id="page-6-1"></span>**Figure 1.1: Wireless Ethernet module overview**

7 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

This indicates the main task of the Wireless Ethernet Transceiver driver:

Driver

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

AIFS Arbitration Inter Frame Space

EthIf Ethernet Interface (AUTOSAR BSW module) Eth Ethernet Driver (AUTOSAR BSW module)

EthTrcv Ethernet Transceiver Driver (AUTOSAR BSW module)

WEth Wireless Ethernet Driver (AUTOSAR BSW module) WEthTrcv Wireless Ethernet Transceiver (AUTOSAR BSW module)

**Abbreviation / Acronym: Description:**

CBR Channel Busy Ratio CIT Channel Idle Time CW Contention Window DP DCC Profile

ISR Interrupt Service Routine MCG Module Configuration Generator

The glossary below includes acronyms and abbreviations relevant to the Wireless Ethernet Transceiver Driver module that are not included in the [\[1,](#page-8-3) AUTOSAR glossary].

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

8 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

Driver

<span id="page-8-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-8-5"></span>[3] Specification of Ethernet Driver

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_EthernetDriver

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-8-9"></span>[7] Specification of Default Error Tracer

<span id="page-8-10"></span>[8] Specification of Ethernet Interface

<span id="page-8-2"></span>**3.2 Related specification**

<span id="page-8-4"></span>[2] General Specification of Basic Software Modules

<span id="page-8-6"></span>[4] General Requirements on Basic Software Modules

AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

General], which is also valid for Wireless Ethernet Transceiver.

quired specification for Wireless Ethernet Transceiver.

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-8-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

Furthermore, this document uses the Ethernet Transceiver Driver as a base for the requirements, APIs and configuration, because the wired and the wireless use case have many things (but not all) in common. The term "Ethernet Transceiver Driver" as used in this document describes the class of Ethernet drivers regardless of the used physical layer and means Wireless as well as Wired Ethernet Transceiver Drivers.

9 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

<span id="page-8-7"></span>[5] Requirements on Vehicle-2-X Communication AUTOSAR\_CP\_RS\_V2XCommunication

<span id="page-8-8"></span>[6] Specification of Ethernet Transceiver Driver

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-8-3"></span>[1] Glossary

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

Driver

<span id="page-9-0"></span>**4 Constraints and assumptions**

<span id="page-9-2"></span>**4.2 Applicability to car domains**

The Microcontroller Abstraction Layer Multi-Core Distribution Concept is implemented

The Wireless Ethernet Transceiver Driver is intended to be used for wireless access of customer hardware (Access Point mode) and to abstract the hardware for wireless access of Vehicle-2-X (V2X) applications / BSW Modules (using a meshed network).

10 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

as "draft" in this software specification. Refer to chapter [10](#page-40-0) for more information.

<span id="page-9-1"></span>**4.1 Limitations**

Driver

<span id="page-10-0"></span>**5 Dependencies to other modules**

• Ethernet Interface (EthIf)

an transceiver dependent interface

Modules that use Wireless Ethernet Transceiver Driver module:

Modules used by the Wireless Ethernet Transceiver Driver module:

module.

This chapter lists the modules interacting with the Wireless Ethernet Transceiver Driver

• Wireless Ethernet Controller Driver (WEth) to abstract the hardware access via

• Typically the V2X modem and/or the transceiver hardware is an external device

11 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

that is accessed by an existing communication driver such as SPI.

Driver

Requirement IDs within this document have an encoding to state where each require-

• SWS items starting with a leading 0 (SWS\_WEth\_0xxxx) are inherited from the

• SWS items starting with a leading 1 (SWS\_WEth\_1xxxx) are module specific and

• SWS items starting with a leading 2 (SWS\_WEth\_2xxxx) are inherited from C2C-

[\[SWS\\_WEthTrcv\\_00007\]](#page-13-1)

[\[SWS\\_WEthTrcv\\_00105\]](#page-18-3)

[\[SWS\\_WEthTrcv\\_10057\]](#page-16-2)

[\[SWS\\_WEthTrcv\\_10059\]](#page-14-1)

[\[SWS\\_WEthTrcv\\_20246\]](#page-17-5)

[\[SWS\\_WEthTrcv\\_10057\]](#page-16-2)

[\[SWS\\_WEthTrcv\\_10066\]](#page-14-5)

[\[SWS\\_WEthTrcv\\_00003\]](#page-12-4) [\[SWS\\_WEthTrcv\\_10001\]](#page-12-5)

[\[SWS\\_WEthTrcv\\_10027\]](#page-29-1) [\[SWS\\_WEthTrcv\\_10034\]](#page-31-1) [\[SWS\\_WEthTrcv\\_10042\]](#page-32-0) [\[SWS\\_WEthTrcv\\_10050\]](#page-33-1)

[\[SWS\\_WEthTrcv\\_20226\]](#page-16-3) [\[SWS\\_WEthTrcv\\_20244\]](#page-16-4)

[\[SWS\\_WEthTrcv\\_10026\]](#page-13-2) [\[SWS\\_WEthTrcv\\_10039\]](#page-13-3) [\[SWS\\_WEthTrcv\\_10041\]](#page-13-4) [\[SWS\\_WEthTrcv\\_10049\]](#page-13-5) [\[SWS\\_WEthTrcv\\_10058\]](#page-14-2) [\[SWS\\_WEthTrcv\\_10059\]](#page-14-1) [\[SWS\\_WEthTrcv\\_10060\]](#page-14-3) [\[SWS\\_WEthTrcv\\_10061\]](#page-14-4) [\[SWS\\_WEthTrcv\\_10062\]](#page-15-0) [\[SWS\\_WEthTrcv\\_10063\]](#page-15-1) [\[SWS\\_WEthTrcv\\_10064\]](#page-15-2) [\[SWS\\_WEthTrcv\\_10065\]](#page-16-5)

The following tables reference the requirements specified in [\[4\]](#page-8-6), [\[5\]](#page-8-7) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

parameters for validity

Modules shall check passed API

<span id="page-11-9"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_WEthTrcv\\_00017\]](#page-17-4)

instances of BSW modules shall be

processing functions for read/receive and write/transmit data path

<span id="page-11-0"></span>**6 Requirements Tracing**

[\[3,](#page-8-5) SWS Ethernet Driver].

CC Basic System Profile

<span id="page-11-2"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-11-10"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-11-1"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

done

<span id="page-11-6"></span>**[SRS\_BSW\_00432]** Modules should have separate main

<span id="page-11-11"></span>**[SRS\_BSW\_00487]** Errors for module initialization shall

<span id="page-11-7"></span>**[SRS\_V2X\_00010]** The implementation of the V2X

<span id="page-11-8"></span>**[SRS\_V2X\_00245]** The V2X system shall support

<span id="page-11-5"></span>**[SRS\_V2X\_00322]** The V2X system shall provide

follow a naming rule

of the shared media

be ITS-G5 compliant

requirements

<span id="page-11-4"></span>**[SRS\_V2X\_00232]** The V2X system shall cooperate with

control

<span id="page-11-3"></span>**[SRS\_V2X\_00391]** The V2X system's access layer shall

system shall follow additional guidance given by C2C-CC

tolling zone stations in vicinity

per-packet transmission power

services to avoid channel congestion

**Table 6.1: Requirements Tracing**

12 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

ment has its origin:

not inherited.

Driver

<span id="page-12-0"></span>**7 Functional specification**

<span id="page-12-1"></span>**7.1 Wireless Ethernet BSW stack**

tions.

ules.

<span id="page-12-2"></span>**7.1.1 Indexing scheme**

<span id="page-12-4"></span>**[SWS\_WEthTrcv\_00003]**

<span id="page-12-5"></span>**[SWS\_WEthTrcv\_10001]**

<span id="page-12-3"></span>**7.1.2 Requirements**

Driver module implementations.

*Upstream requirements:* [SRS\\_BSW\\_00413](#page-11-1)

*Upstream requirements:* [SRS\\_BSW\\_00413](#page-11-1)

responds to parameter TrcvId used in the API.c

The Wireless Ethernet Transceiver driver sets up the radio for wireless communica-

As part of the AUTOSAR Layered Software Architecture (see Figure [1.1\)](#page-6-1), the Wireless Ethernet BSW modules also form a layered software stack. The Ethernet Interface module accesses several transeivers using the Wireless Ethernet tranceiver Driver layer, which can be made up of several Wireless Ethernet Transceiver Drivers mod-

Users of the Wireless Ethernet Driver identify controller resources using an indexing

dThe Wireless Ethernet Transceiver Driver is using a zero-based index to abstract the access for upper software layers. The parameter WEthTrcvId within configuration cor-

dThe Wireless Ethernet Transceiver Driver is using a zero-based index to abstract the access to Radios for upper software layers. The parameter WEthTrcvRadioId within

This chapter lists requirements that shall be fulfilled by Wireless Ethernet Transceiver

The Wireless Ethernet Driver module environment comprises all modules which are

13 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

scheme as described in the [\[6,](#page-8-8) SWS Ethernet Transceiver Driver].

configuration corresponds to parameter RadioId used in the API.c

calling interfaces of the Wireless Ethernet Driver module.

Driver

<span id="page-13-1"></span>**[SWS\_WEthTrcv\_00007]**

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-11-2)

<span id="page-13-0"></span>**7.1.3 Transceiver Parameters**

*Upstream requirements:* [SRS\\_V2X\\_00391](#page-11-3)

*Upstream requirements:* [SRS\\_V2X\\_00391](#page-11-3)

*Upstream requirements:* [SRS\\_V2X\\_00391](#page-11-3)

*Upstream requirements:* [SRS\\_V2X\\_00391](#page-11-3)

<span id="page-13-2"></span>**[SWS\_WEthTrcv\_10026]**

indexed by RadioId.c

<span id="page-13-3"></span>**[SWS\_WEthTrcv\_10039]**

<span id="page-13-4"></span>**[SWS\_WEthTrcv\_10041]**

<span id="page-13-5"></span>**[SWS\_WEthTrcv\_10049]**

less radio indexed by RadioId.c

less radio indexed by RadioId.c

less radio indexed by RadioId.c

rameters for validity and report detected errors to the DET.c

DET API functions are specified in the [\[7,](#page-8-9) SWS Default Error Tracer].

dIn case development error detection is enabled for the Wireless Ethernet Transceiver Driver module: The Wireless Ethernet Transceiver Driver module shall check API pa-

dThe function WEthTrcv\_SetRadioParams shall set properties of type WEthTrcv\_SetRadioParamIdType to the access layer of a specific wireless radio

dThe function WEthTrcv\_SetChanRxParams shall set properties of type WEthTrcv\_SetChanRxParamIdType to a specific wireless channel within a wire-

dThe function WEthTrcv\_SetChanTxParams shall set of type WEthTrcv\_SetChanTxParamIdType to a specific wireless channel within a wire-

dThe function EthTrcv\_GetChanRxParams shall provide properties of type WEthTrcv\_GetChanRxParamIdType of a specific wireless channel within a wire-

14 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

Driver

<span id="page-14-0"></span>**7.1.4 Key/Value Parameter Mapping**

*Upstream requirements:* [SRS\\_V2X\\_00391](#page-11-3)

IDs shall be used within this module.c

*Upstream requirements:* [SRS\\_V2X\\_00391](#page-11-3)

uint32 values for the list of corresponding values.c

*Upstream requirements:* [SRS\\_V2X\\_00232,](#page-11-4) [SRS\\_V2X\\_00391](#page-11-3)

ParamId ParamValue Type

WETHTRCV\_SETRADIOPID\_SEL\_TRCV\_CHCFG uint8 WETHTRCV\_SETRADIOPID\_SET\_CHCFGID uint8 WETHTRCV\_SETRADIOPID\_TOLLINGZONE\_INFO uint8

the table above for the corresponding values.

*Upstream requirements:* [SRS\\_V2X\\_00391](#page-11-3)

*Upstream requirements:* [SRS\\_V2X\\_00391](#page-11-3)

of uint32 values for the list of corresponding values.c

ParamId ParamValue Type

WETHTRCV\_SETCHRXPID\_CSPWRTRESH WEthTrcv\_RssiType

WETHTRCV\_SETCHRXPID\_BANDWIDTH WEthTrcv\_BandwidthType

WETHTRCV\_SETCHRXPID\_BITRATE uint8

WETHTRCV\_SETCHRXPID\_FREQ uint16

dFor unique reference to transmission and reception parameters, unique enumeration

dFunctions using the type WEthTrcv\_SetRadioParamIdType shall use a generic list of

Functions using the WEthTrcv\_SetRadioParamIdType shall use the type mapping provided by

dFunctions using the type WEthTrcv\_SetChanRxParamIdType shall use a generic list

5

15 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

<span id="page-14-5"></span>**[SWS\_WEthTrcv\_10066]**

<span id="page-14-2"></span>**[SWS\_WEthTrcv\_10058]**

<span id="page-14-1"></span>**[SWS\_WEthTrcv\_10059]**

<span id="page-14-3"></span>**[SWS\_WEthTrcv\_10060]**

<span id="page-14-4"></span>**[SWS\_WEthTrcv\_10061]**

d

c

d

Driver

4

Functions using the WEthTrcv\_SetChanRxParamIdType shall use the type mapping provided

dFunctions using the type WEthTrcv\_SetChanTxParamIdType shall use a generic list

Functions using the WEthTrcv\_SetChanTxParamIdType shall use the type mapping provided

dFunctions using the type WEthTrcv\_GetChanRxParamIdType shall use a generic list

16 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

ParamId ParamValue Type

WETHTRCV\_SETCHRXPID\_ANTENNA uint8

by the table above for the corresponding values.

*Upstream requirements:* [SRS\\_V2X\\_00391](#page-11-3)

*Upstream requirements:* [SRS\\_V2X\\_00391](#page-11-3)

of uint32 values for the list of corresponding values.c

ParamId ParamValue Type

WETHTRCV\_SETCHTXPID\_BANDWIDTH WEthTrcv\_BandwidthType WETHTRCV\_SETCHTXPID\_TXPOWER WEthTrcv\_TxPwrLvlType

WETHTRCV\_SETCHTXPID\_RADIO\_MODE WEthTrcv\_RadioModeType

WETHTRCV\_SETCHTXPID\_BITRATE uint8

WETHTRCV\_SETCHTXPID\_DCC\_CBR uint8 WETHTRCV\_SETCHTXPID\_TXQSEL uint8 WETHTRCV\_SETCHTXPID\_TXQCFG\_AIFSN uint8 WETHTRCV\_SETCHTXPID\_TXQCFG\_CWMIN uint8 WETHTRCV\_SETCHTXPID\_TXQCFG\_CWMAX uint16 WETHTRCV\_SETCHTXPID\_TXQCFG\_TXOP uint8

WETHTRCV\_SETCHTXPID\_ANTENNA uint8 WETHTRCV\_SETCHTXPID\_PACKET\_INTERVAL uint16 WETHTRCV\_SETCHTXPID\_DCC\_STATE uint8

by the table above for the corresponding values.

*Upstream requirements:* [SRS\\_V2X\\_00391](#page-11-3)

of uint32 values for the list of corresponding values.c

<span id="page-15-2"></span>**[SWS\_WEthTrcv\_10064]**

<span id="page-15-0"></span>**[SWS\_WEthTrcv\_10062]**

<span id="page-15-1"></span>**[SWS\_WEthTrcv\_10063]**

c

d

c

WETHTRCV\_SETCHRXPID\_RADIO\_MODE WEthTrcv\_RadioModeType

Driver

<span id="page-16-5"></span>**[SWS\_WEthTrcv\_10065]**

<span id="page-16-0"></span>**7.1.5 MainFunction**

of cyclic tasks.

<span id="page-16-2"></span>**[SWS\_WEthTrcv\_10057]**

wireless Ethernet driver.c

<span id="page-16-3"></span>**[SWS\_WEthTrcv\_20226]**

<span id="page-16-4"></span>**[SWS\_WEthTrcv\_20244]**

d

c

*Upstream requirements:* [SRS\\_V2X\\_00391](#page-11-3)

ParamId ParamValue Type

*Upstream requirements:* [SRS\\_V2X\\_00322,](#page-11-5) [SRS\\_BSW\\_00432](#page-11-6)

<span id="page-16-1"></span>**7.1.6 V2X Specific Transceiver Requirements**

dRF output power of the WEthTrcv module shall be adjustable.c

dThe WEthTrcv module shall abide by the following maximum message rates:

rate amounts to Rmax\_relaxed = 36.7 messages per second.

• For the relaxed state: the sum of all messages sent on DP1, DP2 and DP3 while in relaxed state shall not surpass Rmax\_relaxed = 16.7 messages per second. Message bursts are allowed for DP0 with RBurst = 20 messages per second, with a maximum duration of TBurst = 1 seconds, and may only take place every TBurstPeriod = 10 seconds. Thus, adding DP0 messages, the maximum message

17 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

*Upstream requirements:* [SRS\\_V2X\\_00010](#page-11-7)

*Upstream requirements:* [SRS\\_V2X\\_00010](#page-11-7)

Functions using the WEthTrcv\_GetChanRxParamIdType shall use the type mapping provided

dThe MainFunction is used for hardware / software implementation specific execution

In case of V2X the MainFunction is used to get Information of the current wireless transceiver channel status (CBR) if the transceiver is not indirectly accessed via the

WETHTRCV\_GETCHRXPID\_CBR uint8 WETHTRCV\_GETCHRXPID\_CIT uint16

by the table above for the corresponding values.

Driver

c

<span id="page-17-5"></span>**[SWS\_WEthTrcv\_20246]**

<span id="page-17-0"></span>**7.1.7 Wake-up support**

<span id="page-17-1"></span>**7.2 Error Classification**

the respective subsections below.

*Upstream requirements:* [SRS\\_BSW\\_00327](#page-11-9)

<span id="page-17-2"></span>**7.2.1 Development Errors**

<span id="page-17-3"></span>**7.2.2 Runtime Errors**

There are no runtime errors.

BSW modules.

d

c

*Upstream requirements:* [SRS\\_V2X\\_00245](#page-11-8)

Wireless Wake-up is therefore not supported.

dThe WEthTrcv module shall reduce its transmission power to PToll = 10 dBm as soon as the protected communication zone is entered, and without changing any other DCC

There is currently no efficient concept for technologies like Wake on Wireless LAN.

Section "Error Handling" of the document [\[2\]](#page-8-4) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-17-4"></span>**[SWS\_WEthTrcv\_00017] Definiton of development errors in module WEthTrcv**

*Type of error Related error code Error value* Invalid transceiver index WETHTRCV\_E\_INV\_TRCV\_ID 0x01 WEthTrcv module was not initialized WETHTRCV\_E\_UNINIT 0x02 Invalid pointer in parameter list WETHTRCV\_E\_PARAM\_POINTER 0x03

18 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

transmission parameters. DP0 messages are excluded from this restriction.c

Driver

<span id="page-18-0"></span>**7.2.3 Production Errors**

the module via Dem.h.

d

c

Detection Criteria:

<span id="page-18-3"></span>**[SWS\_WEthTrcv\_00105]**

There are no production errors.

<span id="page-18-1"></span>**7.2.4 Extended Production Errors**

*Upstream requirements:* [SRS\\_BSW\\_00339](#page-11-10)

Secondary Parameters: None. Time Required: None. Monitor Frequency None.

<span id="page-18-2"></span>**7.3 Security Events**

The module does not report security events.

Error Name: WETHTRCV\_E\_ACCESS

Short Description: Wireless Ethernet Transceiver Access Failure.

Extended production errors are handled as events of the Diagnostic Event Manager. The event IDs are defined in the following tables, while the actual values are assigned externally by the configuration of the Diagnostic Event Manager, and are included in

Long Description: Monitors the access to the Wireless Ethernet Transceiver if a transceiver hardware

19 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

is seperate from the baseband modem hardware.

Fail When access to the Wireless Ethernet

Pass When access to the Wireless Ethernet

Transceiver fails the module shall report the extended production error

DEM\_EVENT\_STATUS\_PREFAILED

Transceiver succeds the module shall report the extended production error

DEM\_EVENT\_STATUS\_PREPASSED

with event status

with event status

to DEM.

to DEM.

Driver

<span id="page-19-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type* Dem Rte\_Dem\_Type.h Dem\_EventIdType

Eth Eth\_GeneralTypes.h Eth\_ModeType EthTrcv Eth\_GeneralTypes.h EthTrcv\_LinkStateType Std Std\_Types.h Std\_ReturnType

**[SWS\_WEthTrcv\_00027] Definition of imported datatypes of module WEthTrcv** d

«type» WEthTrcv\_Types::WEthTrcv\_RadioModeType

**Figure 8.1: WEthTrcv type definitions**

20 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

«type» Platform\_Types::uint8

+ WETHTRCV\_MODE\_OFF: uint32 = 0x00 + WETHTRCV\_MODE\_RX: uint32 = 0x01 + WETHTRCV\_MODE\_RX\_TX: uint32 = 0x03 + WETHTRCV\_MODE\_SWITCHED: uint32 = 0x04 + WETHTRCV\_MODE\_TX: uint32 = 0x02

«range» + 0x05..0xFF: uint32

Rte\_Dem\_Type.h Dem\_EventStatusType

Std\_Types.h Std\_VersionInfoType

+ UINT8\_MAX: uint8 = 255 + UINT8\_MIN: uint8 = 0

<span id="page-19-1"></span>**8.1 Imported types**

<span id="page-19-2"></span>**8.2 Type definitions**

c

Driver

<span id="page-20-4"></span>0x01 Select which channel config within the

0x02 Switch to another channel config in single

0x03 Information of entering and leaving a Tolling

channel config in transceiver)

context mode

Zone Area

transceiver should be set within multichannel

channel context mode or in multichannel context mode (requires previous selection of

<span id="page-20-0"></span>**8.2.1 WEthTrcv\_ConfigType**

<span id="page-20-3"></span>*Name* WEthTrcv\_ConfigType

<span id="page-20-1"></span>**8.2.2 WEthTrcv\_SetRadioParamIdType**

*Name* WEthTrcv\_SetRadioParamIdType

WETHTRCV\_ SETRADIOPID\_SEL\_ TRCV\_CHCFG

WETHTRCV\_ SETRADIOPID\_SET\_

WETHTRCV\_ SETRADIOPID\_ TOLLINGZONE\_INFO

*Description* Wireless radio settings for the transceiver

<span id="page-20-2"></span>**8.2.3 WEthTrcv\_SetChanRxParamIdType**

*Name* WEthTrcv\_SetChanRxParamIdType

SETCHRXPID\_BITRATE

*Kind* Enumeration *Range* WETHTRCV\_

*Available via* WEth\_GeneralTypes.h

CHCFGID

*Kind* Structure

*Available via* WEthTrcv.h

*Kind* Enumeration

c

d

c

**Type** d

*Range*

**[SWS\_WEthTrcv\_00098] Definition of datatype WEthTrcv\_ConfigType** d

**[SWS\_WEthTrcv\_10008] Definition of datatype WEthTrcv\_SetRadioParamIdType**

**[SWS\_WEthTrcv\_10009] Definition of datatype WEthTrcv\_SetChanRxParamId**

5

21 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

<span id="page-20-5"></span>0x00 Bitrate

*Description* Implementation specific structure of the post build configuration

Driver

4

**[SWS\_WEthTrcv\_10011] Definition of datatype WEthTrcv\_SetChanTxParamId**

5

22 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

<span id="page-21-1"></span>0x00 Bitrate

0x01 Bandwidth

0x02 Transmission power

0x06 Contention window min

0x07 Contention window max

0x03 Param for Channel Busy Ratio for DCC

0x05 Arbitration inter-frame-spacing number

0x08 TXOP duration limit [µs] divided by 32

0x04 Selection of the transmit queue for that the settings should be set

(multiplier with value of 0 to 15)

0x01 Bandwidth

0x02 Center frequency of a channel

0x03 Parameter for Rx busy detection

0x04 Param for Rx Radio Mode

0x05 Rx Antenna Id

WETHTRCV\_ SETCHRXPID\_ BANDWIDTH

WETHTRCV\_ SETCHRXPID\_FREQ

WETHTRCV\_ SETCHRXPID\_ CSPWRTRESH

WETHTRCV\_

WETHTRCV\_

<span id="page-21-0"></span>**8.2.4 WEthTrcv\_SetChanTxParamIdType**

*Name* WEthTrcv\_SetChanTxParamIdType

WETHTRCV\_

WETHTRCV\_ SETCHTXPID\_ BANDWIDTH

WETHTRCV\_

WETHTRCV\_

WETHTRCV\_

WETHTRCV\_

WETHTRCV\_

WETHTRCV\_

WETHTRCV\_

AIFSN

CWMIN

CWMAX

TXOP

SETCHTXPID\_BITRATE

SETCHTXPID\_TXPOWER

SETCHTXPID\_DCC\_CBR

SETCHTXPID\_TXQSEL

SETCHTXPID\_TXQCFG\_

SETCHTXPID\_TXQCFG\_

SETCHTXPID\_TXQCFG\_

SETCHTXPID\_TXQCFG\_

*Kind* Enumeration

*Description* Wireless channel settings for the receive side

MODE

*Available via* WEth\_GeneralTypes.h

c

**Type** d

*Range*

SETCHRXPID\_RADIO\_

SETCHRXPID\_ANTENNA

Driver

0x0C Packet interval for transmission interspace

0x09 Param for Tx Radio Mode

0x0D State of DCC state machine

<span id="page-22-2"></span>0x01 Parameter Id for Channel Idle Time

0x0A Tx Antenna Id

4

**[SWS\_WEthTrcv\_10007] Definition of datatype WEthTrcv\_GetChanRxParamId**

*Range* 0x00 Parameter Id for Channel Busy Ratio

**[SWS\_WEthTrcv\_10012] Definition of datatype WEthTrcv\_BandwidthType** d

0x0000004..0xFFFFFFF – Invalid

5

23 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

WETHTRCV\_BW\_5MHz 0x00 Indicates 5 MHz WETHTRCV\_BW\_10MHz 0x01 Indicates 10 MHz

WETHTRCV\_BW\_20MHz 0x02 Indicates 20 MHz

WETHTRCV\_ SETCHTXPID\_RADIO\_

WETHTRCV\_

WETHTRCV\_

WETHTRCV\_

INTERVAL

<span id="page-22-0"></span>**8.2.5 WEthTrcv\_GetChanRxParamIdType**

*Name* WEthTrcv\_GetChanRxParamIdType

WETHTRCV\_ GETCHRXPID\_CBR

WETHTRCV\_ GETCHRXPID\_CIT

*Description* Wireless channel properties of the receive side

*Kind* Enumeration

*Available via* WEth\_GeneralTypes.h

<span id="page-22-1"></span>**8.2.6 WEthTrcv\_BandwidthType**

*Name* WEthTrcv\_BandwidthType

*Kind* Type *Derived from* uint32

*Range*

*Available via* WEth\_GeneralTypes.h

*Description* –

c

**Type** d

c

SETCHTXPID\_ANTENNA

SETCHTXPID\_PACKET\_

SETCHTXPID\_DCC\_STATE

MODE

Driver

offset of -100dBm

offset of -100dBm

4

**[SWS\_WEthTrcv\_10014] Definition of datatype WEthTrcv\_TxPwrLvlType** d

400..65535 – Invalid

*Description* Power of frame, in 0.5 dBm units, raw value 0 equals -100 dBm

*Description* Power of frame, in 0.5 dBm units, raw value 0 equals -100 dBm

**[SWS\_WEthTrcv\_10016] Definition of datatype WEthTrcv\_RssiType** d

*Description* Bandwidth of a radio channel *Available via* WEth\_GeneralTypes.h

<span id="page-23-0"></span>**8.2.7 WEthTrcv\_TxPwrLvlType**

*Name* WEthTrcv\_TxPwrLvlType

*Available via* WEth\_GeneralTypes.h

<span id="page-23-1"></span>**8.2.8 WEthTrcv\_RssiType**

*Name* WEthTrcv\_RssiType

*Available via* WEth\_GeneralTypes.h

*Kind* Type *Derived from* uint16

*Kind* Type *Derived from* uint16

*Range*

*Range*

c

c

c

WETHTRCV\_BW\_40MHz 0x03 Indicates 40 MHz

0..399 – Valid values of 0.5db with an

0..399 – Valid values of 0.5db with an

400..65535 – Invalid

24 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

Driver

0x03 Receive and Transmit is on

0x04 Radio channel switching is on

<span id="page-24-0"></span>**8.2.9 WEthTrcv\_RadioModeType**

*Name* WEthTrcv\_RadioModeType

TX

*Available via* WEth\_GeneralTypes.h

<span id="page-24-1"></span>**8.3 Function definitions**

*Service Name* WEthTrcv\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* WEthTrcv.h

*Syntax* void WEthTrcv\_Init (

)

*Description* Initializes the Wireless Ethernet Transceiver Driver

<span id="page-24-2"></span>**8.3.1 WEthTrcv\_Init**

WETHTRCV\_MODE\_RX\_

*Description* Radio operation mode with multiple radio channel configurations

This is a list of functions provided for upper layer modules.

**[SWS\_WEthTrcv\_00028] Definition of API function WEthTrcv\_Init** d

[const WEthTrcv\\_ConfigType\\*](#page-20-3) CfgPtr

*Parameters (in)* CfgPtr Points to the implementation specific structure

25 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

WETHTRCV\_MODE\_

SWITCHED

*Kind* Type *Derived from* uint8

*Range*

c

c

**[SWS\_WEthTrcv\_10018] Definition of datatype WEthTrcv\_RadioModeType** d

0x05..0xFF – Invalid WETHTRCV\_MODE\_OFF 0x00 Radio is off WETHTRCV\_MODE\_RX 0x01 Receive is on WETHTRCV\_MODE\_TX 0x02 Transmit is on Driver

**[SWS\_WEthTrcv\_10022]** dThe function shall store the access to the configuration

**[SWS\_WEthTrcv\_00035]** dThe function shall configure all transceiver configuration

**[SWS\_WEthTrcv\_00030]** dThe function shall change the state of the component from

**[SWS\_WEthTrcv\_00040]** dThe function shall check the access to the Wireless Ethernet Transceiver. If the check fails, the function shall raise the production error WETHTRCV\_E\_ACCESS and return E\_NOT\_OK, otherwise pass the production error

**[SWS\_WEthTrcv\_00032]** dCaveat: The API has to be called during initialization.c

**[SWS\_WEthTrcv\_00042] Definition of API function WEthTrcv\_SetTransceiver**

TrcvId Index of the transceiver within the context of the Ethernet Transceiver Driver

E\_NOT\_OK: Service denied

**[SWS\_WEthTrcv\_10023]** dThe function shall put the index transceiver in the specified mode and indicate the new mode by the API EthIf\_TrcvModeIndication latest during

26 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

TrcvMode ETH\_MODE\_DOWN: disable the wireless Ethernet transceiver

ETH\_MODE\_ACTIVE: enable the wireless Ethernet transceiver

parameters (e.g. baud rate, duplex mode, automatic negotiation, ...)c

WETHTRCV\_STATE\_UNINIT to WETHTRCV\_STATE\_INIT.c

WETHTRCV\_E\_ACCESS and return E\_OK.c

<span id="page-25-0"></span>**8.3.2 WEthTrcv\_SetTransceiverMode**

*Service Name* WEthTrcv\_SetTransceiverMode

)

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* WEthTrcv.h

the next WEthTrcv\_MainFunction.c

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType WEthTrcv\_SetTransceiverMode ( uint8 TrcvId,

*Return value* Std\_ReturnType E\_OK: Service accepted

*Description* Enables / disables the indexed transceiver

Eth\_ModeType TrcvMode

**Mode** d

*Parameters (in)*

c

structure for subsequent API calls.c

Driver

**[SWS\_WEthTrcv\_00044]** dIf development error detection is enabled: The function

If the check fails, the function shall raise the development error

**[SWS\_WEthTrcv\_00045]** dIf development error detection is enabled: The function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is dis-

**[SWS\_WEthTrcv\_00046]** dThe function shall be pre compile time configurable On/Off

**[SWS\_WEthTrcv\_00107]** dIf the transceiver is already in the requested mode E\_OK

**[SWS\_WEthTrcv\_00104]** dThe function shall check the access to the Wireless Ethernet transceiver. If the check fails, the function shall raise the production error WETHTRCV\_E\_ACCESS and return E\_NOT\_OK, otherwise pass the production error

**[SWS\_WEthTrcv\_00047]** dCaveat: The function requires previous transceiver initial-

**[SWS\_WEthTrcv\_00048] Definition of API function WEthTrcv\_GetTransceiver**

*Parameters (in)* TrcvId Index of the transceiver within the context of the Wireless

5

27 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

Ethernet Transceiver Driver

WETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.c

shall check that the service WEthTrcv\_Init was previously called.

by the configuration parameter: WEthTrcvSetTransceiverModeApi.c

shall be returned and no development error shall be raised.c

WETHTRCV\_E\_ACCESS and return E\_OK.c

<span id="page-26-0"></span>**8.3.3 WEthTrcv\_GetTransceiverMode**

*Service Name* WEthTrcv\_GetTransceiverMode

)

*Syntax* Std\_ReturnType WEthTrcv\_GetTransceiverMode ( uint8 TrcvId,

Eth\_ModeType\* TrcvModePtr

abled) return E\_NOT\_OK.c

ization (EthTrcv\_Init).c

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**Mode** d

Driver

disabled ETH\_MODE\_ACTIVE: the wireless Ethernet transceiver

E\_NOT\_OK: wireless Ethernet transceiver could not be initialized

4

is enabled

*Parameters (out)* TrcvModePtr ETH\_MODE\_DOWN: the wireless Ethernet transceiver is

**[SWS\_WEthTrcv\_10024]** dThe function shall read the current transceiver mode.c

**[SWS\_WEthTrcv\_00050]** dIf development error detection is enabled: The function

If the check fails, the function shall raise the development error

**[SWS\_WEthTrcv\_00051]** dIf development error detection is enabled: The function

If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.c

**[SWS\_WEthTrcv\_00052]** dIf development error detection is enabled: The function

If the check fails, the function shall raise the development error WETHTRCV\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

**[SWS\_WEthTrcv\_00053]** dThe function shall be pre compile time configurable On/Off

**[SWS\_WEthTrcv\_00054]** dCaveat: The function requires previous transceiver initial-

28 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

by the configuration parameter: WEthTrcvGetTransceiverModeApi.c

WETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.c

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the state of the indexed transceiver

shall check the parameter TrcvIdx for being valid.

shall check the parameter TrcvModePtr for being valid.

shall check that the service EthTrcv\_Init was previously called.

*Available via* WEthTrcv.h

c

E\_NOT\_OK.c

ization (WEthTrcv\_Init).c

Driver

ETHTRCV\_LINK\_STATE\_ACTIVE: transceiver is connected

E\_NOT\_OK: transceiver could not be initialized

<span id="page-28-0"></span>**8.3.4 WEthTrcv\_GetLinkState**

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Available via* WEthTrcv.h

c

E\_NOT\_OK.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* WEthTrcv\_GetLinkState

)

*Syntax* Std\_ReturnType WEthTrcv\_GetLinkState ( uint8 TrcvId,

*Return value* Std\_ReturnType E\_OK: success

shall check the parameter TrcvIdx for being valid.

shall check the parameter LinkStatePtr for being valid.

by the configuration parameter: WEthTrcvGetLinkStateApi.c

*Description* Obtains the link state of the indexed transceiver

shall check that the service WEthTrcv\_Init was previously called.

**[SWS\_WEthTrcv\_00061] Definition of API function WEthTrcv\_GetLinkState** d

EthTrcv\_LinkStateType\* LinkStatePtr

*Parameters (in)* TrcvId Index of the transceiver within the context of the Ethernet

*Parameters (out)* LinkStatePtr ETHTRCV\_LINK\_STATE\_DOWN: transceiver is disconnected

**[SWS\_WEthTrcv\_10073]** dThe function shall read the current transceiver link state.c

**[SWS\_WEthTrcv\_00063]** dIf development error detection is enabled: The function

If the check fails, the function shall raise the development error

**[SWS\_WEthTrcv\_00064]** dIf development error detection is enabled: The function

If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.c

**[SWS\_WEthTrcv\_00065]** dIf development error detection is enabled: The function

If the check fails, the function shall raise the development error WETHTRCV\_E\_PARAM\_POINTER otherwise (if DET is disabled) return

**[SWS\_WEthTrcv\_00066]** dThe function shall be pre compile time configurable On/Off

29 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

WETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.c

Transceiver Driver

Driver

**[SWS\_WEthTrcv\_00067]** dCaveat: The function requires previous transceiver initial-

**[SWS\_WEthTrcv\_10025] Definition of API function WEthTrcv\_SetRadioParams** d

[const WEthTrcv\\_SetRadioParamIdType\\*](#page-20-4) ParamIds,

ization (WEthTrcv\_Init).c

*Service ID [hex]* 0x30

*Parameters (inout)* None *Parameters (out)* None

*Available via* WEthTrcv.h

<span id="page-29-1"></span>**[SWS\_WEthTrcv\_10027]**

abled) return E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_BSW\\_00487](#page-11-11)

development error WETHTRCV\_E\_UNINIT.c

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-29-0"></span>**8.3.5 WEthTrcv\_SetRadioParams**

*Service Name* WEthTrcv\_SetRadioParams

)

*Syntax* Std\_ReturnType WEthTrcv\_SetRadioParams ( uint8 TrcvId,

uint8 NumParams

*Return value* Std\_ReturnType E\_OK: success

the radio settings (channel, ...).

const uint32\* ParamValue,

TrcvId Index of the transceiver ParamIds IDs of the Parameters to set ParamValue Values of the Parameters to set

NumParams Number of Parameters to set

*Description* Set values related to a transceiver's wireless radio. For example, this could be the selection of

**[SWS\_WEthTrcv\_10067]** dThe function shall use the type mapping from

dIf development error detection is enabled: The function shall check that the service WEthTrcv\_Init was previously called. If the check fails, the function shall raise the

**[SWS\_WEthTrcv\_10028]** dIf development error detection is enabled: The function shall check the parameter TrcvId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_TRCV\_ID otherwise (if DET is dis-

30 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

SWS\_WEthTrcv\_10059 for the ParamIds and ParamValues parameters.c

E\_NOT\_OK: failed writing parameters

Driver

**[SWS\_WEthTrcv\_10029]** dIf development error detection is enabled: The function shall check the parameter RadioId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_PARAM otherwise (if DET is

**[SWS\_WEthTrcv\_10030]** dIf development error detection is enabled: The function shall check the parameter ParamIds for being valid. If the check fails, the function

**[SWS\_WEthTrcv\_10031]** dIf development error detection is enabled: The function shall check the parameter ParamValues for being valid. If the check fails, the func-

**[SWS\_WEthTrcv\_10033] Definition of API function WEthTrcv\_SetChanRxParams**

[const WEthTrcv\\_SetChanRxParamIdType\\*](#page-20-5) ParamIds,

RadioId Index of the Transceiver's Radio (including channel)

E\_NOT\_OK: failed writing parameters

shall raise the development error WETHTRCV\_E\_PARAM\_POINTER.c

tion shall raise the development error WETHTRCV\_E\_PARAM\_POINTER.c

disabled) return E\_NOT\_OK.c

<span id="page-30-0"></span>**8.3.6 WEthTrcv\_SetChanRxParams**

*Service Name* WEthTrcv\_SetChanRxParams

)

*Service ID [hex]* 0x31

*Parameters (inout)* None *Parameters (out)* None

*Available via* WEthTrcv.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType WEthTrcv\_SetChanRxParams ( uint8 TrcvId, uint8 RadioId,

uint8 NumParams

*Return value* Std\_ReturnType E\_OK: success

const uint32\* ParamValues,

TrcvId Index of the transceiver

ParamIds IDs of the Parameters to set ParamValues Values of the Parameters to set

NumParams Number of Parameters to set

*Description* Set values related to the receive direction of a transceiver's wireless channel.For example, this

**[SWS\_WEthTrcv\_10068]** dThe function shall use the type mapping from

31 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

could be a channel parameter like the frequency.

SWS\_WEthTrcv\_10061 for the ParamIds and ParamValues parameters.c

d

c

Driver

<span id="page-31-1"></span>**[SWS\_WEthTrcv\_10034]**

abled) return E\_NOT\_OK.c

disabled) return E\_NOT\_OK.c

<span id="page-31-0"></span>**8.3.7 WEthTrcv\_SetChanTxParams**

*Service Name* WEthTrcv\_SetChanTxParams

)

*Service ID [hex]* 0x32

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType WEthTrcv\_SetChanTxParams ( uint8 TrcvId, uint8 RadioId,

uint8 NumParams

*Parameters (in)* TrcvId Index of the transceiver

const uint32\* ParamValues,

d

*Upstream requirements:* [SRS\\_BSW\\_00487](#page-11-11)

development error WETHTRCV\_E\_UNINIT.c

dIf development error detection is enabled: The function shall check that the service WEthTrcv\_Init was previously called. If the check fails, the function shall raise the

**[SWS\_WEthTrcv\_10035]** dIf development error detection is enabled: The function shall check the parameter TrcvId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_TRCV\_ID otherwise (if DET is dis-

**[SWS\_WEthTrcv\_10036]** dIf development error detection is enabled: The function shall check the parameter RadioId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_PARAM otherwise (if DET is

**[SWS\_WEthTrcv\_10037]** dIf development error detection is enabled: The function shall check the parameter ParamIds for being valid. If the check fails, the function

**[SWS\_WEthTrcv\_10038]** dIf development error detection is enabled: The function shall check the parameter ParamValues for being valid. If the check fails, the func-

**[SWS\_WEthTrcv\_10040] Definition of API function WEthTrcv\_SetChanTxParams**

[const WEthTrcv\\_SetChanTxParamIdType\\*](#page-21-1) TxParamIds,

RadioId Index of the Transceiver's Radio (including channel)

5

32 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

shall raise the development error WETHTRCV\_E\_PARAM\_POINTER.c

tion shall raise the development error WETHTRCV\_E\_PARAM\_POINTER.c

Driver

4

E\_NOT\_OK: failed writing parameters

TxParamIds IDs of the Parameters to set ParamValues Values of the Parameters to set NumParams Number of Parameters to set

*Description* Set values related to the transmit direction of a transceiver's wireless channel. For example,

**[SWS\_WEthTrcv\_10069]** dThe function shall use the type mapping from

dIf development error detection is enabled: The function shall check that the service WEthTrcv\_Init was previously called. If the check fails, the function shall raise the

**[SWS\_WEthTrcv\_10043]** dIf development error detection is enabled: The function shall check the parameter TrcvId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_TRCV\_ID otherwise (if DET is dis-

**[SWS\_WEthTrcv\_10044]** dIf development error detection is enabled: The function shall check the parameter RadioId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_PARAM otherwise (if DET is

**[SWS\_WEthTrcv\_10045]** dIf development error detection is enabled: The function shall check the parameter TxParamIds for being valid. If the check fails, the function

**[SWS\_WEthTrcv\_10046]** dIf development error detection is enabled: The function shall check the parameter ParamValues for being valid. If the check fails, the func-

33 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

shall raise the development error WETHTRCV\_E\_PARAM\_POINTER.c

tion shall raise the development error WETHTRCV\_E\_PARAM\_POINTER.c

SWS\_WEthTrcv\_10063 for the TxParamIds and ParamValues parameters.c

*Parameters (inout)* None *Parameters (out)* None

*Available via* WEthTrcv.h

<span id="page-32-0"></span>**[SWS\_WEthTrcv\_10042]**

abled) return E\_NOT\_OK.c

disabled) return E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_BSW\\_00487](#page-11-11)

development error WETHTRCV\_E\_UNINIT.c

c

*Return value* Std\_ReturnType E\_OK: success

this could be the bitrate of a channel.

Driver

**[SWS\_WEthTrcv\_10048] Definition of API function WEthTrcv\_GetChanRxParams**

[const WEthTrcv\\_GetChanRxParamIdType\\*](#page-22-2) ParamIds,

RadioId Index of the Transceiver's Radio ( including channel)

E\_NOT\_OK: failed reading parameters

TrcvId Index of the transceiver

ParamIds IDs of the Parameters to read

NumParams Number of Parameters to read

*Description* Read values related to the receive direction of the transceiver. For example, this could be a Channel Busy Ratio (CBR) or the average Channel Idle Time (CIT).

**[SWS\_WEthTrcv\_10070]** dThe function shall use the type mapping from

dIf development error detection is enabled: The function shall check that the service WEthTrcv\_Init was previously called. If the check fails, the function shall raise the

**[SWS\_WEthTrcv\_10051]** dIf development error detection is enabled: The function shall check the parameter TrcvId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_TRCV\_ID otherwise (if DET is dis-

**[SWS\_WEthTrcv\_10052]** dIf development error detection is enabled: The function shall check the parameter RadioId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_PARAM otherwise (if DET is

34 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

SWS\_WEthTrcv\_10065 for the ParamIds and ParamValues parameters.c

<span id="page-33-0"></span>**8.3.8 WEthTrcv\_GetChanRxParams**

*Service Name* WEthTrcv\_GetChanRxParams

)

*Service ID [hex]* 0x33

*Parameters (inout)* None

*Available via* WEthTrcv.h

<span id="page-33-1"></span>**[SWS\_WEthTrcv\_10050]**

abled) return E\_NOT\_OK.c

disabled) return E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_BSW\\_00487](#page-11-11)

development error WETHTRCV\_E\_UNINIT.c

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType WEthTrcv\_GetChanRxParams ( uint8\* TrcvId, uint8 RadioId,

> uint32\* ParamValues, uint8 NumParams

*Parameters (out)* ParamValues Values of the requested Parameters

*Return value* Std\_ReturnType E\_OK: success

d

c

Driver

**[SWS\_WEthTrcv\_10053]** dIf development error detection is enabled: The function shall check the parameter ParamIds for being valid. If the check fails, the function

**[SWS\_WEthTrcv\_10054]** dIf development error detection is enabled: The function shall check the parameter ParamValues for being valid. If the check fails, the func-

**[SWS\_WEthTrcv\_00082] Definition of API function WEthTrcv\_GetVersionInfo** d

**[SWS\_WEthTrcv\_00093]** dIf development error detection is enabled: The function shall check the parameter VersionInfoPtr for being valid. If the check fails, the func-

The Wireless Ethernet Transceiver Driver does not provide any callback functions.

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

35 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

tion shall raise the development error WETHTRCV\_E\_PARAM\_POINTER.c

Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out)* VersionInfoPtr Version information of this module

shall raise the development error WETHTRCV\_E\_PARAM\_POINTER.c

tion shall raise the development error WETHTRCV\_E\_PARAM\_POINTER.c

<span id="page-34-0"></span>**8.3.9 WEthTrcv\_GetVersionInfo**

*Service Name* WEthTrcv\_GetVersionInfo

*Service ID [hex]* 0x0b

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

c

*Available via* WEthTrcv.h

<span id="page-34-1"></span>**8.4 Callback notifications**

<span id="page-34-2"></span>**8.5 Scheduled functions**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* void WEthTrcv\_GetVersionInfo (

*Description* Returns the version information of this module

Driver

**[SWS\_WEthTrcv\_00106] Definition of scheduled function WEthTrcv\_MainFunc-**

*Description* Used for polling state changes. Calls EthIf\_TrcvModeIndication when the transceiver mode

36 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

<span id="page-35-0"></span>**8.5.1 WEthTrcv\_MainFunction**

*Service Name* WEthTrcv\_MainFunction

*Available via* SchM\_WEthTrcv.h

*Service ID [hex]* 0x0c

*Syntax* void WEthTrcv\_MainFunction ( void )

changed.

**tion** d

c

Driver

«realize»

<span id="page-36-0"></span>**8.6 Expected interfaces**

WEth\_WriteTrcvRegs

WEth\_ReadTrcvRegs

EthIf\_TrcvModeIndication

Dem\_SetEventStatus

Det\_ReportError

WEthTrcv\_Init

«derived\_generic\_interface» SchM\_Enter\_WEthTrcv

«derived\_generic\_interface» SchM\_Exit\_WEthTrcv

WEthTrcv\_MainFunction

WEthTrcv\_SetChanTxParams

WEthTrcv\_SetRadioParams

WEthTrcv\_SetChanRxParams

WEthTrcv\_GetLinkState

WEthTrcv\_GetChanRxParams

WEthTrcv\_GetTransceiverMode

«realize»

«realize»

«realize»

«realize»

**Figure 8.2: Expected external interfaces**

37 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«optional»

«mandatory»

«mandatory»

WEthTrcv\_SetTransceiverMode

WEthTrcv\_GetVersionInfo

In this chapter all external interfaces required from other modules are listed.

«module» WEthTrcv Driver

AUTOSAR CP R24-11

WEthTrcv\_Types

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

been read out. If the function is triggered by previous call of EthTrcv\_SetTransceiverMode it can directly be called within the trigger function.

local exclusive area.

function offered by the receiver

area.

Note: This section defines all interfaces, which are required to fulfill the core function-

**[SWS\_WEthTrcv\_00085] Definition of mandatory interfaces required by module**

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

EthIf\_TrcvModeIndication EthIf.h Called asynchronously when a mode change has

SchM\_Enter\_WEthTrcv SchM\_<Mip>.h Invokes the SchM\_Enter function to enter a module

SchM\_Exit\_WEthTrcv SchM\_<Mip>.h Invokes the SchM\_Exit function to exit an exclusive

WEth\_WriteTrcvRegs WEth.h Configures a transceivers registers or triggers a

This section defines all interfaces, which are required to fulfill an optional functionality

**[SWS\_WEthTrcv\_00120] Definition of optional interfaces requested by module**

Det\_ReportError Det.h Service to report development errors.

The Wireless Ethernet Transceiver Driver does not use configurable interfaces.

38 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

WEth\_ReadTrcvRegs WEth.h Reads a transceiver register

*API Function Header File Description*

*API Function Header File Description*

<span id="page-37-0"></span>**8.6.1 Mandatory interfaces**

ality of the module.

**WEthTrcv** d

c

<span id="page-37-1"></span>**8.6.2 Optional interfaces**

<span id="page-37-2"></span>**8.6.3 Configurable interfaces**

of the module.

**WEthTrcv** d

c

Driver

The Wireless Ethernet Transceiver Driver does not provide any Service Interface.

39 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

<span id="page-38-0"></span>**8.7 Service Interfaces**

Driver

The Wireless Ethernet Transceiver driver will interact with Ethernet Interface in the same way as the Ethernet Transceiver driver, see sequence diagrams in [\[8,](#page-8-10) SWS Ethernet Interface]. Note: There is no Link State Change event in Wireless Ethernet

40 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

<span id="page-39-0"></span>**9 Sequence diagrams**

Transceiver driver.

Driver

<span id="page-40-0"></span>**10 Configuration specification**

Wireless Ethernet Transceiver Driver.

<span id="page-40-1"></span>**10.1 How to read this chapter**

<span id="page-40-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-12-0) and Chapter [8.](#page-19-0)

Transceiver Driver.

SWS\_BSWGeneral.

tation.c

<span id="page-40-3"></span>**10.2.1 WEthTrcv**

<span id="page-40-4"></span>**Module Name** WEthTrcv

**Post-Build Variant Support** true

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-40-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-40-2) specifies the structure (containers) and the parameters of the module

Chapter [10.3](#page-64-0) specifies published information of the module Wireless Ethernet

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

**[SWS\_WEthTrcv\_00094]** dThe Wireless Ethernet Transceiver Driver module shall reject configurations with partition mappings, which are not supported by the implemen-

**[ECUC\_WEthTrcv\_10023] Definition of EcucModuleDef WEthTrcv** d

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

41 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

**Description** Configuration of Ethernet Transceiver Driver module

intend to leave Chapter [10.1](#page-40-1) in the specification to guarantee comprehension.

Driver

containers of the AUTOSAR WEthTrcv module.

**Included Containers**

c

**Container Name Multiplicity Scope / Dependency**

[WEthTrcvAntennaConfigSet](#page-57-1) 1 This container contains the antenna configurations.

[WEthTrcvRadioConfigSet](#page-49-2) 1..\* This container contains the radio configurations.

[WEthTrcvConfigSet](#page-43-1) 1 This container contains the configuration parameters and sub

[WEthTrcvGeneral](#page-59-1) 1 General configuration of Wireless Ethernet Transceiver Driver module

42 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

Driver

WEthTrcvDevErrorDetect: EcucBooleanParamDef defaultValue = false

WEthTrcvAntennaConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

WEthTrcvRadioConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

WEthTrcvConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

WEthTrcvVersionInfoApiMacro: EcucBooleanParamDef defaultValue = false

WEthTrcvGetTransceiverModeApi: EcucBooleanParamDef

+parameter

+parameter

+parameter

+subContainer

+subContainer

+parameter

+destination

WEthTrcvGetLinkStateApi: EcucBooleanParamDef

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

WEthTrcv: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

WEthTrcvGeneral: EcucParamConfContainerDef

+container

<span id="page-42-0"></span>**10.2.2 WEthTrcvConfigSet**

**ConfigSet** d

WEthTrcvMaxTrcvsSupported: EcucIntegerParamDef defaultValue = 1 max = 255 min = 0

WEthTrcvAntennaConfigSet: EcucParamConfContainerDef

WEthTrcvRadioConfigSet: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

+container

+parameter

+parameter

+parameter

+parameter

WEthTrcvConfigSet: EcucParamConfContainerDef

+subContainer +container

WEthTrcvVersionInfoApi: EcucBooleanParamDef defaultValue = false

WEthTrcvSetTransceiverModeApi: EcucBooleanParamDef

> WEthTrcvIndex: EcucIntegerParamDef

WEthTrcvMainFunctionPeriod: EcucFloatParamDef

WEthTrcvEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.1: WEthTrcv**

**[ECUC\_WEthTrcv\_00016] Definition of EcucParamConfContainerDef WEthTrcv**

43 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

min = 0 max = 255

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+reference

Driver

**Container Name** WEthTrcvConfigSet

**Description** This container contains the configuration parameters and sub containers of the

**[ECUC\_WEthTrcv\_00012] Definition of EcucParamConfContainerDef WEthTrcv**

<span id="page-43-1"></span>AUTOSAR WEthTrcv module.

[WEthTrcvConfig](#page-43-2) 1..\* Configuration of the individual transceiver

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of the individual transceiver

**Container Name Multiplicity Scope / Dependency**

**Parameter Name Multiplicity ECUC ID**

[WEthTrcvBusId](#page-44-0) 1 [\[ECUC\\_WEthTrcv\\_00015\]](#page-44-1) [WEthTrcvId](#page-44-2) 1 [\[ECUC\\_WEthTrcv\\_00013\]](#page-44-3) [WEthTrcvPhysLayerType](#page-44-4) 0..1 [\[ECUC\\_WEthTrcv\\_00024\]](#page-44-5) [WEthTrcvConfigEcucPartitionRef](#page-45-0) 0..1 [\[ECUC\\_WEthTrcv\\_10025\]](#page-45-1) [WEthTrcvCtrlRef](#page-45-2) 1 [\[ECUC\\_WEthTrcv\\_10022\]](#page-45-3) [WEthTrcvRadioConfigSetRef](#page-46-0) 1 [\[ECUC\\_WEthTrcv\\_10001\]](#page-46-1)

[WEthTrcvDemEventParameterRefs](#page-48-1) 0..1 Container for the references to DemEventParameter elements

44 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

can be extended by vendor-specific error references.

**Parent Container** [WEthTrcv](#page-40-4)

**Configuration Parameters**

**No Included Parameters**

<span id="page-43-0"></span>**10.2.3 WEthTrcvConfig**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

<span id="page-43-2"></span>**Container Name** WEthTrcvConfig **Parent Container** [WEthTrcvConfigSet](#page-43-1)

**Included Containers**

c

**Config** d

Driver

<span id="page-44-0"></span>transceiver's hardware module. For example the MII index if MII would have been used.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-44-2"></span>**Post-build time** X VARIANT-POST-BUILD

<span id="page-44-1"></span>**[ECUC\_WEthTrcv\_00015] Definition of EcucIntegerParamDef WEthTrcvBusId** d

**Description** Specifies the hardware id used for lower level bus interface access (e.g. MII/SPI) to the

<span id="page-44-3"></span>**[ECUC\_WEthTrcv\_00013] Definition of EcucIntegerParamDef WEthTrcvId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Specifies the physical layer type of the Wireless Ethernet transceiver link.

<span id="page-44-5"></span>**[ECUC\_WEthTrcv\_00024] Definition of EcucEnumerationParamDef WEthTrcv**

5

45 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

<span id="page-44-4"></span>802.11p physical layer

**Pre-compile time** X All Variants

**Description** Specifies the instance ID of the configured transceiver.

withAuto = true

TYPE\_80211\_P

**Parameter Name** WEthTrcvBusId **Parent Container** [WEthTrcvConfig](#page-43-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** WEthTrcvId **Parent Container** [WEthTrcvConfig](#page-43-2)

**Multiplicity** 1

**Value Configuration Class**

**PhysLayerType** d

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** WEthTrcvPhysLayerType

**Type** EcucEnumerationParamDef **Range** TRCV\_PHYS\_LAYER\_

**Parent Container** [WEthTrcvConfig](#page-43-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true

Driver

4

<span id="page-45-1"></span>**[ECUC\_WEthTrcv\_10025] Definition of EcucReferenceDef WEthTrcvConfigEcuc**

**Description** Maps one Wireless Ethernet transceiver to zero or one ECUC partitions. The ECUC

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

transceiver driver is mapped to.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-45-3"></span>**[ECUC\_WEthTrcv\_10022] Definition of EcucReferenceDef WEthTrcvCtrlRef** d

**Description** Specifies a reference to the wireless ethernet controller used for lower layer bus interface access to the transceiver.

46 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

<span id="page-45-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-45-0"></span>partition referenced is a subset of the ECUC partitions where the Wireless Ethernet

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [WEthTrcvConfig](#page-43-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** WEthTrcvCtrlRef **Parent Container** [WEthTrcvConfig](#page-43-2)

**Type** Symbolic name reference to WEthCtrlConfig

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** WEthTrcvConfigEcucPartitionRef

**Type** Reference to EcucPartition

**Multiplicity Configuration Class**

**Value Configuration Class**

**PartitionRef** d

c

c

c

Driver

<span id="page-46-1"></span>**[ECUC\_WEthTrcv\_10001] Definition of EcucReferenceDef WEthTrcvRadioConfig**

<span id="page-46-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

47 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

**SetRef** d

**Parameter Name** WEthTrcvRadioConfigSetRef

**Description** Reference to a WEthTrcvRadioConfigSet.

**Type** Reference to [WEthTrcvRadioConfigSet](#page-49-2)

**Parent Container** [WEthTrcvConfig](#page-43-2)

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency**

c

**Post-Build Variant Value** false

Driver

WEthTrcvId: EcucIntegerParamDef

WEthTrcvBusId: EcucIntegerParamDef

WEthTrcvPhysLayerType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

WEthTrcvDemEventParameterRefs: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

WEthTrcvConfigEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.2: WEthTrcvConfig**

**[SWS\_WEthTrcv\_CONSTR\_00097]** dThe ECUC partitions referenced by WEthTrcv-ConfigEcucPartitionRef shall be a subset of the ECUC partitions referenced by WEthTr-

**[SWS\_WEthTrcv\_CONSTR\_00098]** dIf WEthEcucPartitionRef references one or more ECUC partitions, WEthTrcvConfigEcucPartitionRef shall have a multiplicity of one

48 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

WEthTrcvRadioConfigSetRef: EcucReferenceDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

min = 0 max = 255

+parameter

+parameter

+reference

+subContainer

+reference

and reference one of these ECUC partitions as well.c

+parameter

WEthTrcv: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

WEthTrcvConfigSet: EcucParamConfContainerDef

+container

+subContainer

cvEcucPartitionRef.c

WEthTrcvConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

Driver

AUTOSAR CP R24-11

WEthTrcvCtrlRef: EcucReferenceDef requiresSymbolicNameValue = true

WEthCtrlConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

TRCV\_PHYS\_LAYER\_TYPE\_80211\_P: EcucEnumerationLiteralDef

+literal

+destination

+reference

+destination

+reference

WETHTRCV\_E\_ACCESS: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

WEthTrcvRadioConfigSet: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

<span id="page-48-0"></span>**10.2.4 WEthTrcvDemEventParameterRefs**

**Container Name** WEthTrcvDemEventParameterRefs

**DemEventParameterRefs** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**CESS** d

**Parent Container** [WEthTrcvConfig](#page-43-2)

**Parameter Name** WETHTRCV\_E\_ACCESS

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [WEthTrcvDemEventParameterRefs](#page-48-1)

**Type** Symbolic name reference to DemEventParameter

**[ECUC\_WEthTrcv\_00017] Definition of EcucParamConfContainerDef WEthTrcv**

**Description** Container for the references to DemEventParameter elements which shall be invoked

vendor-specific error references.

[WETHTRCV\\_E\\_ACCESS](#page-48-2) 0..1 [\[ECUC\\_WEthTrcv\\_00018\]](#page-48-3)

**Description** Reference to the DemEventParameter which shall be issued when the error "Transceiver access failed" has occurred.

<span id="page-48-3"></span>**[ECUC\_WEthTrcv\_00018] Definition of EcucReferenceDef WETHTRCV\_E\_AC-**

<span id="page-48-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

49 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

**Parameter Name Multiplicity ECUC ID**

<span id="page-48-1"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

Driver

**[ECUC\_WEthTrcv\_10002] Definition of EcucParamConfContainerDef WEthTrcv**

<span id="page-49-0"></span>**10.2.5 WEthTrcvRadioConfigSet**

**Parent Container** [WEthTrcv](#page-40-4)

<span id="page-49-1"></span>**10.2.6 WEthTrcvRadioConfig**

<span id="page-49-3"></span>**Container Name** WEthTrcvRadioConfig **Parent Container** [WEthTrcvRadioConfigSet](#page-49-2)

<span id="page-49-2"></span>**Container Name** WEthTrcvRadioConfigSet

**Description** This container contains the radio configurations.

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of the individual radio (PHY + MAC).

**Container Name Multiplicity Scope / Dependency**

**Parameter Name Multiplicity ECUC ID**

[WEthTrcvRadioChannelBandwidth](#page-50-0) 1 [\[ECUC\\_WEthTrcv\\_10007\]](#page-50-1) [WEthTrcvRadioChannelCsPowerThreshold](#page-50-2) 1 [\[ECUC\\_WEthTrcv\\_10012\]](#page-50-3) [WEthTrcvRadioChannelFreq](#page-50-4) 1 [\[ECUC\\_WEthTrcv\\_10006\]](#page-50-5) [WEthTrcvRadioChannelMaxTxPower](#page-51-0) 1 [\[ECUC\\_WEthTrcv\\_10011\]](#page-51-1) [WEthTrcvRadioChannelTxDatarate](#page-51-2) 1 [\[ECUC\\_WEthTrcv\\_10010\]](#page-51-3) [WEthTrcvRadioId](#page-52-0) 1 [\[ECUC\\_WEthTrcv\\_10004\]](#page-52-1) [WEthTrcvRadioMode](#page-52-2) 1 [\[ECUC\\_WEthTrcv\\_10005\]](#page-52-3) [WEthTrcvRadioChannelRxAntenna](#page-53-0) 1 [\[ECUC\\_WEthTrcv\\_10009\]](#page-53-1) [WEthTrcvRadioChannelTxAntenna](#page-53-2) 1 [\[ECUC\\_WEthTrcv\\_10008\]](#page-53-3)

1..\* Configuration of the individual EDCA transmit queue of a

channel.

50 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

[WEthTrcvRadioConfig](#page-49-3) 1..\* Configuration of the individual radio (PHY + MAC).

**[ECUC\_WEthTrcv\_10003] Definition of EcucParamConfContainerDef WEthTrcv**

**RadioConfigSet** d

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**RadioConfig** d

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[Config](#page-55-1)

[WEthTrcvRadioChannelTxQueue](#page-55-1)

c

Driver

<span id="page-50-1"></span>**[ECUC\_WEthTrcv\_10007] Definition of EcucEnumerationParamDef WEthTrcvRa-**

<span id="page-50-0"></span>BW\_10MHZ – BW\_20MHZ – BW\_40MHZ –

BW\_5MHZ –

**Link time** –

<span id="page-50-2"></span>**Post-build time** –

<span id="page-50-3"></span>**[ECUC\_WEthTrcv\_10012] Definition of EcucFloatParamDef WEthTrcvRadioChan-**

**Description** Specifies the threshold for carrier sense (CS) power of the physical channel [dBm].

**Link time** –

**Post-build time** –

<span id="page-50-5"></span>**[ECUC\_WEthTrcv\_10006] Definition of EcucIntegerParamDef WEthTrcvRadio**

<span id="page-50-4"></span>5

51 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

c

**Range**

c

c

**dioChannelBandwidth** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**nelCsPowerThreshold** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** WEthTrcvRadioChannelFreq **Parent Container** [WEthTrcvRadioConfig](#page-49-3)

**Description** Specifies the frequency of the physical channel [Hz].

**Value Configuration Class**

**ChannelFreq** d

**Parameter Name** WEthTrcvRadioChannelBandwidth

**Description** Specifies the bandwidth of the physical channel.

**Parameter Name** WEthTrcvRadioChannelCsPowerThreshold

**Parent Container** [WEthTrcvRadioConfig](#page-49-3)

**Type** EcucFloatParamDef **Range** [-100 .. 100]

**Parent Container** [WEthTrcvRadioConfig](#page-49-3)

**Type** EcucEnumerationParamDef

Driver

4

**Pre-compile time** X All Variants

**Link time** –

<span id="page-51-0"></span>**Post-build time** –

<span id="page-51-1"></span>**[ECUC\_WEthTrcv\_10011] Definition of EcucFloatParamDef WEthTrcvRadioChan-**

**Pre-compile time** X All Variants

**Link time** –

<span id="page-51-2"></span>**Post-build time** –

<span id="page-51-3"></span>**[ECUC\_WEthTrcv\_10010] Definition of EcucFloatParamDef WEthTrcvRadioChan-**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

52 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** WEthTrcvRadioChannelMaxTxPower

**Parameter Name** WEthTrcvRadioChannelTxDatarate

**Description** Specifies the transmit datarate of the physical channel. [bit/s]

**Parent Container** [WEthTrcvRadioConfig](#page-49-3)

**Type** EcucFloatParamDef

**Description** Specifies the transmit power of the physical channel [dBm].

**Parent Container** [WEthTrcvRadioConfig](#page-49-3)

**Type** EcucFloatParamDef **Range** [-100 .. 100]

**Value Configuration Class**

**nelMaxTxPower** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Value Configuration Class**

**nelTxDatarate** d

c

c

c

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615 Driver

<span id="page-52-1"></span>**[ECUC\_WEthTrcv\_10004] Definition of EcucIntegerParamDef WEthTrcvRadioId** d

<span id="page-52-0"></span>**Pre-compile time** X All Variants

**Parameter Name** WEthTrcvRadioId **Parent Container** [WEthTrcvRadioConfig](#page-49-3)

**Multiplicity** 1

**Value Configuration Class**

c

**dioMode** d

**Range**

c

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** WEthTrcvRadioMode **Parent Container** [WEthTrcvRadioConfig](#page-49-3)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Description** Specifies the instance ID of the configured radio.

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-52-3"></span>**[ECUC\_WEthTrcv\_10005] Definition of EcucEnumerationParamDef WEthTrcvRa-**

**Description** Specifies the mode of the radio within a WEthTrcvRadioConfig. Inside of a WEthTrcv

OFF – RX\_ON – RX\_TX\_ON – TX\_ON –

**Link time** –

**Post-build time** –

53 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

USED\_FOR\_CHANNEL\_

SWITCHING

The WEthTrcvRadioConfigSet can be selected at runtime.

**Pre-compile time** X All Variants

<span id="page-52-2"></span>RadioConfigSet different modes for the respective WEthTrcvRadioConfigs are possible.

–

Driver

<span id="page-53-1"></span>**[ECUC\_WEthTrcv\_10009] Definition of EcucReferenceDef WEthTrcvRadioChan-**

<span id="page-53-0"></span>**Pre-compile time** X All Variants

**Description** Specifies the antenna used for reception of packets of the physical channel.

**Link time** –

**Post-build time** –

<span id="page-53-3"></span>**[ECUC\_WEthTrcv\_10008] Definition of EcucReferenceDef WEthTrcvRadioChan-**

<span id="page-53-2"></span>**Pre-compile time** X All Variants

**Description** Specifies the antenna used for transmission of packets to the physical channel.

**Link time** –

**Post-build time** –

54 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

**nelRxAntenna** d

**Parameter Name** WEthTrcvRadioChannelRxAntenna

**Type** Reference to [WEthTrcvAntennaConfig](#page-58-1)

**Parameter Name** WEthTrcvRadioChannelTxAntenna

**Type** Reference to [WEthTrcvAntennaConfig](#page-58-1)

**Parent Container** [WEthTrcvRadioConfig](#page-49-3)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [WEthTrcvRadioConfig](#page-49-3)

**Multiplicity** 1

**Value Configuration Class**

**nelTxAntenna** d

c

c

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

Driver

OFF: EcucEnumerationLiteralDef

min = 0 max = INF

+literal

+literal

+literal

+literal

+literal

+parameter

+literal

+literal

+destination

+destination

+parameter

+literal

+literal

WEthTrcvRadioChannelTxDatarate: EcucFloatParamDef

RX\_ON: EcucEnumerationLiteralDef

TX\_ON: EcucEnumerationLiteralDef

RX\_TX\_ON: EcucEnumerationLiteralDef

USED\_FOR\_CHANNEL\_SWITCHING: EcucEnumerationLiteralDef

BW\_40MHZ: EcucEnumerationLiteralDef

BW\_20MHZ: EcucEnumerationLiteralDef

BW\_10MHZ: EcucEnumerationLiteralDef

BW\_5MHZ: EcucEnumerationLiteralDef

WEthTrcvAntennaConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> min = -100 max = 100

> > min = 0 max = 15

min = 0 max = 255

max = 255 WEthTrcvRadioChannelTxQueueAifsn:

+parameter

+parameter

WEthTrcvRadioChannelMaxTxPower: EcucFloatParamDef

EcucIntegerParamDef

WEthTrcvRadioChannelTxQueueCwMax: EcucIntegerParamDef

WEthTrcvRadioConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

WEthTrcvRadioChannelTxQueueConfig: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

WEthTrcvRadioId: EcucIntegerParamDef

WEthTrcvRadioMode: EcucEnumerationParamDef

WEthTrcvRadioChannelFreq: EcucIntegerParamDef

max = 18446744073709551615

WEthTrcvRadioChannelBandwidth: EcucEnumerationParamDef

WEthTrcvRadioChannelTxAntenna: EcucReferenceDef

WEthTrcvRadioChannelRxAntenna: EcucReferenceDef

> min = -100 max = 100

> > min = 0

+parameter

+parameter

+parameter

min = 0 max = 255

min = 0.000032 max = 0.008160

WEthTrcvRadioChannelCsPowerThreshold: EcucFloatParamDef

> WEthTrcvRadioChannelTxQueueId: EcucIntegerParamDef

WEthTrcvRadioChannelTxQueueCwMin: EcucIntegerParamDef

WEthTrcvRadioChannelTxQueueTxOpDurationLimit: EcucFloatParamDef

**Figure 10.3: WEthTrcvRadioConfig**

55 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

min = 0

+parameter

+parameter

+parameter

+parameter

+reference

+reference

+parameter

min = 0 max = 255 withAuto = true symbolicNameValue = true Driver

<span id="page-55-0"></span>**10.2.7 WEthTrcvRadioChannelTxQueueConfig**

**Container Name** WEthTrcvRadioChannelTxQueueConfig

**Parameter Name** WEthTrcvRadioChannelTxQueueAifsn **Parent Container** [WEthTrcvRadioChannelTxQueueConfig](#page-55-1)

**Type** EcucIntegerParamDef

**RadioChannelTxQueueConfig** d

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**ChannelTxQueueAifsn** d

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 15 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

**Parent Container** [WEthTrcvRadioConfig](#page-49-3)

**[ECUC\_WEthTrcv\_10013] Definition of EcucParamConfContainerDef WEthTrcv**

<span id="page-55-1"></span>**Pre-compile time** X All Variants

**Description** Configuration of the individual EDCA transmit queue of a channel.

**Parameter Name Multiplicity ECUC ID**

**Link time** –

**Post-build time** –

[WEthTrcvRadioChannelTxQueueAifsn](#page-55-2) 1 [\[ECUC\\_WEthTrcv\\_10015\]](#page-55-3) [WEthTrcvRadioChannelTxQueueCwMax](#page-56-0) 1 [\[ECUC\\_WEthTrcv\\_10017\]](#page-56-1) [WEthTrcvRadioChannelTxQueueCwMin](#page-56-2) 1 [\[ECUC\\_WEthTrcv\\_10016\]](#page-56-3) [WEthTrcvRadioChannelTxQueueId](#page-56-4) 1 [\[ECUC\\_WEthTrcv\\_10014\]](#page-56-5) [WEthTrcvRadioChannelTxQueueTxOpDurationLimit](#page-57-2) 1 [\[ECUC\\_WEthTrcv\\_10018\]](#page-57-3)

<span id="page-55-3"></span>**[ECUC\_WEthTrcv\_10015] Definition of EcucIntegerParamDef WEthTrcvRadio**

<span id="page-55-2"></span>**Pre-compile time** X All Variants

**Description** Specifies the arbitration inter frame space number (AIFSN) of the queue.

**Link time** –

**Post-build time** –

56 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

Driver

<span id="page-56-1"></span>**[ECUC\_WEthTrcv\_10017] Definition of EcucIntegerParamDef WEthTrcvRadio**

**Pre-compile time** X All Variants

**Description** Specifies the maximum size of the contention windows (CW) of the queue.

**Link time** –

<span id="page-56-2"></span>**Post-build time** –

**Description** Specifies the minimum size of the contention windows (CW) of the queue.

**Link time** –

**Post-build time** –

<span id="page-56-5"></span>**[ECUC\_WEthTrcv\_10014] Definition of EcucIntegerParamDef WEthTrcvRadio**

<span id="page-56-4"></span>5

57 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

<span id="page-56-3"></span>**[ECUC\_WEthTrcv\_10016] Definition of EcucIntegerParamDef WEthTrcvRadio**

**Pre-compile time** X All Variants

**ChannelTxQueueCwMax** d

**Multiplicity** 1

**Value Configuration Class**

c

c

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**ChannelTxQueueCwMin** d

**Multiplicity** 1

**Value Configuration Class**

**ChannelTxQueueId** d

**Multiplicity** 1

**Range** 0 .. 255 **Default value** –

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

**Type** EcucIntegerParamDef

**Parameter Name** WEthTrcvRadioChannelTxQueueCwMax **Parent Container** [WEthTrcvRadioChannelTxQueueConfig](#page-55-1)

**Parameter Name** WEthTrcvRadioChannelTxQueueCwMin **Parent Container** [WEthTrcvRadioChannelTxQueueConfig](#page-55-1)

**Parameter Name** WEthTrcvRadioChannelTxQueueId **Parent Container** [WEthTrcvRadioChannelTxQueueConfig](#page-55-1) **Description** Specifies the ID (equals priority) of the queue.

**Type** EcucIntegerParamDef

<span id="page-56-0"></span>Driver

<span id="page-57-2"></span>4

<span id="page-57-3"></span>**[ECUC\_WEthTrcv\_10018] Definition of EcucFloatParamDef WEthTrcvRadioChan-**

**Pre-compile time** X All Variants

**Link time** –

<span id="page-57-1"></span>**Post-build time** –

**[ECUC\_WEthTrcv\_10019] Definition of EcucParamConfContainerDef WEthTrcv**

58 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

**Link time** –

**Post-build time** –

**Parameter Name** WEthTrcvRadioChannelTxQueueTxOpDurationLimit

**Description** Specifies the transmit operation duration limit of the queue in [s].

**Parent Container** [WEthTrcvRadioChannelTxQueueConfig](#page-55-1)

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**nelTxQueueTxOpDurationLimit** d

**Type** EcucFloatParamDef **Range** [3.2E-5 .. 0.00816]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-57-0"></span>**10.2.8 WEthTrcvAntennaConfigSet**

**Parent Container** [WEthTrcv](#page-40-4)

**Container Name** WEthTrcvAntennaConfigSet

**Description** This container contains the antenna configurations.

**Container Name Multiplicity Scope / Dependency**

[WEthTrcvAntennaConfig](#page-58-1) 1..\* Configuration of the individual antenna.

**Value Configuration Class**

**AntennaConfigSet** d

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**Value Configuration Class**

c

c

Driver

**[ECUC\_WEthTrcv\_10020] Definition of EcucParamConfContainerDef WEthTrcv**

<span id="page-58-0"></span>**10.2.9 WEthTrcvAntennaConfig**

<span id="page-58-1"></span>**Container Name** WEthTrcvAntennaConfig **Parent Container** [WEthTrcvAntennaConfigSet](#page-57-1)

**Parameter Name** WEthTrcvAntennaId **Parent Container** [WEthTrcvAntennaConfig](#page-58-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Description** Configuration of the individual antenna.

**Parameter Name Multiplicity ECUC ID**

**Description** Specifies the instance ID of the configured antenna.

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

59 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

[WEthTrcvAntennaId](#page-58-2) 1 [\[ECUC\\_WEthTrcv\\_10021\]](#page-58-3)

<span id="page-58-3"></span>**[ECUC\_WEthTrcv\_10021] Definition of EcucIntegerParamDef WEthTrcvAntenna**

<span id="page-58-2"></span>**Pre-compile time** X All Variants

**AntennaConfig** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Id** d

c

Driver

WEthTrcvAntennaId: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

+parameter

<span id="page-59-1"></span>**Figure 10.4: WEthTrcvAntennaConfig**

**[ECUC\_WEthTrcv\_00001] Definition of EcucParamConfContainerDef WEthTrcv**

**Description** General configuration of Wireless Ethernet Transceiver Driver module

[WEthTrcvDevErrorDetect](#page-60-0) 1 [\[ECUC\\_WEthTrcv\\_00003\]](#page-60-1) [WEthTrcvGetLinkStateApi](#page-60-2) 1 [\[ECUC\\_WEthTrcv\\_00009\]](#page-60-3) [WEthTrcvGetTransceiverModeApi](#page-60-4) 1 [\[ECUC\\_WEthTrcv\\_00007\]](#page-60-5) [WEthTrcvIndex](#page-61-0) 1 [\[ECUC\\_WEthTrcv\\_00020\]](#page-61-1) [WEthTrcvMainFunctionPeriod](#page-61-2) 0..1 [\[ECUC\\_WEthTrcv\\_00032\]](#page-61-3) [WEthTrcvMaxTrcvsSupported](#page-62-0) 1 [\[ECUC\\_WEthTrcv\\_00002\]](#page-62-1) [WEthTrcvSetTransceiverModeApi](#page-62-2) 1 [\[ECUC\\_WEthTrcv\\_00006\]](#page-62-3) [WEthTrcvVersionInfoApi](#page-62-4) 1 [\[ECUC\\_WEthTrcv\\_00004\]](#page-62-5) [WEthTrcvVersionInfoApiMacro](#page-63-0) 1 [\[ECUC\\_WEthTrcv\\_00005\]](#page-63-1) [WEthTrcvEcucPartitionRef](#page-63-2) 0..\* [\[ECUC\\_WEthTrcv\\_10024\]](#page-63-3)

60 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

**Parameter Name Multiplicity ECUC ID**

WEthTrcv: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

WEthTrcvAntennaConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

<span id="page-59-0"></span>**10.2.10 WEthTrcvGeneral**

**Container Name** WEthTrcvGeneral **Parent Container** [WEthTrcv](#page-40-4)

**General** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

+container

WEthTrcvAntennaConfigSet: EcucParamConfContainerDef Driver

<span id="page-60-1"></span>**[ECUC\_WEthTrcv\_00003] Definition of EcucBooleanParamDef WEthTrcvDevEr-**

<span id="page-60-0"></span>**Pre-compile time** X All Variants

**Description** Switches the Default Error Tracer (Det) detection and notification ON or OFF. • true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-60-3"></span>**[ECUC\_WEthTrcv\_00009] Definition of EcucBooleanParamDef WEthTrcvGetLink**

<span id="page-60-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-60-5"></span>**[ECUC\_WEthTrcv\_00007] Definition of EcucBooleanParamDef WEthTrcvGet**

<span id="page-60-4"></span>5

61 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

**rorDetect** d

**Parameter Name** WEthTrcvDevErrorDetect **Parent Container** [WEthTrcvGeneral](#page-59-1)

**Type** EcucBooleanParamDef

**Parameter Name** WEthTrcvGetLinkStateApi

**Type** EcucBooleanParamDef

**Parameter Name** WEthTrcvGetTransceiverModeApi

**Description** Enables / Disables WEthTrcv\_GetTransceiverMode API

**Value Configuration Class Pre-compile time** X All Variants

**Parent Container** [WEthTrcvGeneral](#page-59-1)

**Type** EcucBooleanParamDef

**Description** Enables / Disables WEthTrcv\_GetLinkState API

**Parent Container** [WEthTrcvGeneral](#page-59-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**TransceiverModeApi** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

c

c

**StateApi** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

Driver

4

<span id="page-61-1"></span>**[ECUC\_WEthTrcv\_00020] Definition of EcucIntegerParamDef WEthTrcvIndex** d

**Description** Specifies the InstanceId of this module instance. If only one instance is present it shall

**Link time** –

<span id="page-61-2"></span>**Post-build time** –

**Description** Specifies the period of main function WEthTrcv\_MainFunction in seconds.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

62 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

<span id="page-61-3"></span>**[ECUC\_WEthTrcv\_00032] Definition of EcucFloatParamDef WEthTrcvMainFunc-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-61-0"></span>have the Id 0.

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

**Parameter Name** WEthTrcvIndex **Parent Container** [WEthTrcvGeneral](#page-59-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** WEthTrcvMainFunctionPeriod

**Parent Container** [WEthTrcvGeneral](#page-59-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

c

**tionPeriod** d

Driver

<span id="page-62-1"></span>**[ECUC\_WEthTrcv\_00002] Definition of EcucIntegerParamDef WEthTrcvMaxTrcvs**

<span id="page-62-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-62-3"></span>**[ECUC\_WEthTrcv\_00006] Definition of EcucBooleanParamDef WEthTrcvSet**

<span id="page-62-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-62-5"></span>**[ECUC\_WEthTrcv\_00004] Definition of EcucBooleanParamDef WEthTrcvVersion**

**Supported** d

**Parameter Name** WEthTrcvMaxTrcvsSupported

**Parameter Name** WEthTrcvSetTransceiverModeApi

**Description** Enables / Disables WEthTrcv\_SetTransceiverMode API

**Parent Container** [WEthTrcvGeneral](#page-59-1)

**Type** EcucBooleanParamDef

**Parameter Name** WEthTrcvVersionInfoApi **Parent Container** [WEthTrcvGeneral](#page-59-1)

**Type** EcucBooleanParamDef

**Description** Enables / Disables version info API

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

<span id="page-62-4"></span>5

63 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

**Parent Container** [WEthTrcvGeneral](#page-59-1)

**Type** EcucIntegerParamDef

**Description** – **Multiplicity** 1

**Value Configuration Class**

**TransceiverModeApi** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**InfoApi** d

**Range** 0 .. 255 **Default value** 1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

Driver

<span id="page-63-0"></span>4

<span id="page-63-1"></span>**[ECUC\_WEthTrcv\_00005] Definition of EcucBooleanParamDef WEthTrcvVersion**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-63-3"></span>**[ECUC\_WEthTrcv\_10024] Definition of EcucReferenceDef WEthTrcvEcucParti-**

**Description** Maps the Wireless Ethernet transceiver driver to zero or multiple ECUC partitions to make the modules API available in this partition.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

communication channel shall all reference the same ECUC partition.c

**[SWS\_WEthTrcv\_CONSTR\_00096]** dWEthTrcvConfig and WEthCtrlConfig of one

64 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

<span id="page-63-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-build time** –

**Scope / Dependency** scope: local

**Parameter Name** WEthTrcvVersionInfoApiMacro

**Description** Enables / Disables version info API macro implementation

**Parent Container** [WEthTrcvGeneral](#page-59-1)

**Type** EcucBooleanParamDef

**Parameter Name** WEthTrcvEcucPartitionRef **Parent Container** [WEthTrcvGeneral](#page-59-1)

**Type** Reference to EcucPartition

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

c

**tionRef** d

**InfoApiMacro** d

Driver

<span id="page-64-0"></span>**10.3 Published Information**

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

65 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

Additional module-specific published parameters are listed below if applicable.

Driver

<span id="page-65-0"></span>**A Change history of AUTOSAR traceable items**

**TOSAR Release R24-11**

none

[10024\]](#page-63-3)

none

none

none

[SWS\_- WEthTrcv\_- CONSTR\_- 00095]

<span id="page-65-2"></span>**A.1.1 Added Specification Items in R24-11**

<span id="page-65-3"></span>**A.1.2 Changed Specification Items in R24-11**

<span id="page-65-4"></span>**A.1.3 Deleted Specification Items in R24-11**

<span id="page-65-5"></span>**A.1.4 Added Constraints in R24-11**

<span id="page-65-6"></span>**A.1.5 Changed Constraints in R24-11**

<span id="page-65-7"></span>**A.1.6 Deleted Constraints in R24-11**

**Number Heading**

**Number Heading**

[\[ECUC\\_WEthTrcv\\_-](#page-63-3)

<span id="page-65-1"></span>**A.1 Traceable item history of this document according to AU-**

Definition of EcucReferenceDef WEthTrcvEcucPartitionRef

**Table A.1: Changed Specification Items in R24-11**

**Table A.2: Deleted Constraints in R24-11**

66 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

Driver

<span id="page-66-0"></span>**A.2 Traceable item history of this document according to AU-**

67 of 67 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

**TOSAR Release R23-11**

none

none

none

none

none

none

<span id="page-66-1"></span>**A.2.1 Added Specification Items in R23-11**

<span id="page-66-2"></span>**A.2.2 Changed Specification Items in R23-11**

<span id="page-66-3"></span>**A.2.3 Deleted Specification Items in R23-11**

<span id="page-66-4"></span>**A.2.4 Added Constraints in R23-11**

<span id="page-66-5"></span>**A.2.5 Changed Constraints in R23-11**

<span id="page-66-6"></span>**A.2.6 Deleted Constraints in R23-11**

Driver