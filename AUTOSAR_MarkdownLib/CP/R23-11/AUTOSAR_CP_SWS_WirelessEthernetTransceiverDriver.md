• WEthTrcvId, WEthTrcvRadioId and WEthTrcvAntennaId no anymore

• Figures are now at the begin of a

• Fixed text alignment of some artifacts.

• Fixed some incorrect trace references.

• Changed Document Status from Final to

• Basic Software Multicore Distribution

manually configured

• Header File Cleanup

• Editorial changes

• Editorial changes

published

(DRAFT).

5

1 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

• editorial changes

• Fixed configuration ranges

• Partition handling released

chapter.

Ethernet Transceiver Driver

**Document Title** Specification of Wireless

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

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

4

2 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

• Initial Release.

AUTOSAR Release Management

2016-11-30 4.3.0

Driver

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Driver

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-6-0) 7

[3 Related documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-8-0) 9

[5 Dependencies to other modules](#page-9-0) 10

[6 Requirements Tracing](#page-10-0) 11

[7 Functional specification](#page-11-0) 12

[8 API specification](#page-17-0) 18

4 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

[8.1 Imported types](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.2 Type definitions](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.2.1 WEthTrcv\\_ConfigType](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . 19 [8.2.2 WEthTrcv\\_SetRadioParamIdType](#page-18-1) . . . . . . . . . . . . . . . . 19 [8.2.3 WEthTrcv\\_SetChanRxParamIdType](#page-18-2) . . . . . . . . . . . . . . . 19 [8.2.4 WEthTrcv\\_SetChanTxParamIdType](#page-19-0) . . . . . . . . . . . . . . . 20 [8.2.5 WEthTrcv\\_GetChanRxParamIdType](#page-20-0) . . . . . . . . . . . . . . . 21 [8.2.6 WEthTrcv\\_BandwidthType](#page-20-1) . . . . . . . . . . . . . . . . . . . . 21 [8.2.7 WEthTrcv\\_TxPwrLvlType](#page-21-0) . . . . . . . . . . . . . . . . . . . . . 22 [8.2.8 WEthTrcv\\_RssiType](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.9 WEthTrcv\\_RadioModeType](#page-21-2) . . . . . . . . . . . . . . . . . . . . 22

[7.1 Wireless Ethernet BSW stack](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.1.1 Indexing scheme](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.1.2 Requirements](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.1.3 Transceiver Parameters](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.4 Key/Value Parameter Mapping](#page-12-1) . . . . . . . . . . . . . . . . . . 13 [7.1.5 MainFunction](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.6 V2X Specific Transceiver Requirements](#page-14-1) . . . . . . . . . . . . . 15 [7.1.7 Wake-up support](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2 Error Classification](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2.1 Development Errors](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2.2 Runtime Errors](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2.3 Transient Faults](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2.4 Production Errors](#page-15-4) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2.5 Extended Production Errors](#page-15-5) . . . . . . . . . . . . . . . . . . . . 16 [7.3 Security Events](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . . 8 [3.2 Related specification](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Contents**

Driver

[8.3 Function definitions](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3.1 WEthTrcv\\_Init](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3.2 WEthTrcv\\_SetTransceiverMode](#page-23-0) . . . . . . . . . . . . . . . . . 24 [8.3.3 WEthTrcv\\_GetTransceiverMode](#page-24-0) . . . . . . . . . . . . . . . . . 25 [8.3.4 WEthTrcv\\_GetLinkState](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . 26 [8.3.5 WEthTrcv\\_SetRadioParams](#page-26-0) . . . . . . . . . . . . . . . . . . . 27 [8.3.6 WEthTrcv\\_SetChanRxParams](#page-27-0) . . . . . . . . . . . . . . . . . . 28 [8.3.7 WEthTrcv\\_SetChanTxParams](#page-28-0) . . . . . . . . . . . . . . . . . . 29 [8.3.8 WEthTrcv\\_GetChanRxParams](#page-29-0) . . . . . . . . . . . . . . . . . . 30 [8.3.9 WEthTrcv\\_GetVersionInfo](#page-30-0) . . . . . . . . . . . . . . . . . . . . . 31 [8.4 Callback notifications](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.5 Scheduled functions](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.5.1 WEthTrcv\\_MainFunction](#page-31-2) . . . . . . . . . . . . . . . . . . . . . 32 [8.6 Expected interfaces](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.6.1 Mandatory interfaces](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . 34 [8.6.2 Optional interfaces](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.6.3 Configurable interfaces](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . 34 [8.7 Service Interfaces](#page-33-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34

[9 Sequence diagrams](#page-34-0) 35

[10 Configuration specification](#page-35-0) 36

[A Change history of AUTOSAR traceable items](#page-54-0) 55

5 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

[lease R23-11](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [A.1.1 Added Specification Items in R23-11](#page-54-2) . . . . . . . . . . . . . . . 55 [A.1.2 Changed Specification Items in R23-11](#page-54-3) . . . . . . . . . . . . . 55 [A.1.3 Deleted Specification Items in R23-11](#page-54-4) . . . . . . . . . . . . . . 55 [A.1.4 Added Constraints in R23-11](#page-54-5) . . . . . . . . . . . . . . . . . . . 55 [A.1.5 Changed Constraints in R23-11](#page-54-6) . . . . . . . . . . . . . . . . . 55 [A.1.6 Deleted Constraints in R23-11](#page-54-7) . . . . . . . . . . . . . . . . . . 55

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-54-1)

[10.1 How to read this chapter](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [10.2 Containers and configuration parameters](#page-35-2) . . . . . . . . . . . . . . . . . . 36 [10.2.1 WEthTrcv](#page-35-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [10.2.2 WEthTrcvConfigSet](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . 38 [10.2.3 WEthTrcvConfig](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [10.2.4 WEthTrcvDemEventParameterRefs](#page-41-0) . . . . . . . . . . . . . . . 42 [10.2.5 WEthTrcvRadioConfigSet](#page-41-1) . . . . . . . . . . . . . . . . . . . . . 42 [10.2.6 WEthTrcvRadioConfig](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . 43 [10.2.7 WEthTrcvRadioChannelTxQueueConfig](#page-47-0) . . . . . . . . . . . . . 48 [10.2.8 WEthTrcvAntennaConfigSet](#page-48-0) . . . . . . . . . . . . . . . . . . . 49 [10.2.9 WEthTrcvAntennaConfig](#page-49-0) . . . . . . . . . . . . . . . . . . . . . 50 [10.2.10 WEthTrcvGeneral](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . 51 [10.3 Published Information](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54

Driver

<span id="page-5-0"></span>**1 Introduction and functional overview**

Basic Software module Ethernet Wireless driver.

munication Drivers.

nication controller.

parameter of the Ethernet Interface.

Each transceiver may support multiple radio configurations.

This specification specifies the functionality, API and the configuration of the AUTOSAR

In the AUTOSAR Layered Software Architecture, the Wireless Ethernet Transceiver driver belongs to the Microcontroller Abstraction Layer, or more precisely, to the Com-

Provide to the upper layer (Ethernet Interface) a hardware independent interface comprising multiple equal transceivers. This interface shall be uniform for all transceivers. Thus, the upper layer (Ethernet Interface) may access the underlying bus system in a uniform manner. The interface provides functionality for initialization, configuration and data transmission. The configuration of the Wireless Ethernet Transceiver driver however is bus specific, since it takes into account the specific features of the commu-

A single Wireless Ethernet Transceiver driver module supports only one type of transceiver hardware. The Wireless Ethernet Transceiver driver's prefix requires a unique namespace. The Ethernet Interface can access different Wireless Ethernet controller types using different Wireless Ethernet Transceiver drivers using this prefix. The decision which driver to use to access a particular transceiver is a configuration

Figure [1.1](#page-5-1) depicts the lower part of the Wireless Ethernet stack. One Ethernet Interface can access several transceivers using several Wireless Ethernet Transceiver drivers.

<span id="page-5-1"></span>**Figure 1.1: Wireless Ethernet module overview**

6 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

This indicates the main task of the Wireless Ethernet Transceiver driver:

Driver

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

AIFS Arbitration Inter Frame Space

EthIf Ethernet Interface (AUTOSAR BSW module) Eth Ethernet Driver (AUTOSAR BSW module)

EthTrcv Ethernet Transceiver Driver (AUTOSAR BSW module)

WEth Wireless Ethernet Driver (AUTOSAR BSW module) WEthTrcv Wireless Ethernet Transceiver (AUTOSAR BSW module)

**Abbreviation / Acronym: Description:**

CBR Channel Busy Ratio CIT Channel Idle Time CW Contention Window DP DCC Profile

ISR Interrupt Service Routine MCG Module Configuration Generator

The glossary below includes acronyms and abbreviations relevant to the Wireless Ethernet Transceiver Driver module that are not included in the [\[1,](#page-7-3) AUTOSAR glossary].

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

7 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

Driver

<span id="page-7-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-7-5"></span>[3] Specification of Ethernet Driver

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_EthernetDriver

AUTOSAR\_CP\_SRS\_BSWGeneral

<span id="page-7-4"></span>[2] General Specification of Basic Software Modules

<span id="page-7-6"></span>[4] General Requirements on Basic Software Modules

AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

General], which is also valid for Wireless Ethernet Transceiver.

quired specification for Wireless Ethernet Transceiver.

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-7-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

Furthermore, this document uses the Ethernet Transceiver Driver as a base for the requirements, APIs and configuration, because the wired and the wireless use case have many things (but not all) in common. The term "Ethernet Transceiver Driver" as used in this document describes the class of Ethernet drivers regardless of the used physical layer and means Wireless as well as Wired Ethernet Transceiver Drivers.

8 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

<span id="page-7-7"></span>[5] Requirements on Vehicle-2-X Communication AUTOSAR\_CP\_SRS\_V2XCommunication

<span id="page-7-8"></span>[6] Specification of Ethernet Transceiver Driver

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-7-9"></span>[7] Specification of Default Error Tracer

<span id="page-7-10"></span>[8] Specification of Ethernet Interface

<span id="page-7-2"></span>**3.2 Related specification**

<span id="page-7-3"></span>[1] Glossary

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

Driver

<span id="page-8-0"></span>**4 Constraints and assumptions**

<span id="page-8-2"></span>**4.2 Applicability to car domains**

The Microcontroller Abstraction Layer Multi-Core Distribution Concept is implemented

The Wireless Ethernet Transceiver Driver is intended to be used for wireless access of customer hardware (Access Point mode) and to abstract the hardware for wireless access of Vehicle-2-X (V2X) applications / BSW Modules (using a meshed network).

9 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

as "draft" in this software specification. Refer to chapter [10](#page-35-0) for more information.

<span id="page-8-1"></span>**4.1 Limitations**

Driver

<span id="page-9-0"></span>**5 Dependencies to other modules**

• Ethernet Interface (EthIf)

an transceiver dependent interface

Modules that use Wireless Ethernet Transceiver Driver module:

Modules used by the Wireless Ethernet Transceiver Driver module:

module.

This chapter lists the modules interacting with the Wireless Ethernet Transceiver Driver

• Wireless Ethernet Controller Driver (WEth) to abstract the hardware access via

• Typically the V2X modem and/or the transceiver hardware is an external device

10 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

that is accessed by an existing communication driver such as SPI.

Driver

Requirement IDs within this document have an encoding to state where each require-

• SWS items starting with a leading 0 (SWS\_WEth\_0xxxx) are inherited from the

• SWS items starting with a leading 1 (SWS\_WEth\_1xxxx) are module specific and

• SWS items starting with a leading 2 (SWS\_WEth\_2xxxx) are inherited from C2C-

[\[SWS\\_WEthTrcv\\_00007\]](#page-11-4)

[\[SWS\\_WEthTrcv\\_00105\]](#page-16-1)

[\[SWS\\_WEthTrcv\\_10057\]](#page-14-3)

[\[SWS\\_WEthTrcv\\_10059\]](#page-12-2)

[\[SWS\\_WEthTrcv\\_20246\]](#page-14-6)

[\[SWS\\_WEthTrcv\\_10057\]](#page-14-3)

[\[SWS\\_WEthTrcv\\_10066\]](#page-12-9)

[\[SWS\\_WEthTrcv\\_00003\]](#page-11-5) [\[SWS\\_WEthTrcv\\_10001\]](#page-11-6)

[\[SWS\\_WEthTrcv\\_10027\]](#page-26-1) [\[SWS\\_WEthTrcv\\_10034\]](#page-27-1) [\[SWS\\_WEthTrcv\\_10042\]](#page-28-1) [\[SWS\\_WEthTrcv\\_10050\]](#page-30-1)

[\[SWS\\_WEthTrcv\\_20226\]](#page-14-4) [\[SWS\\_WEthTrcv\\_20244\]](#page-14-5)

[\[SWS\\_WEthTrcv\\_10026\]](#page-12-3) [\[SWS\\_WEthTrcv\\_10039\]](#page-12-4) [\[SWS\\_WEthTrcv\\_10041\]](#page-12-5) [\[SWS\\_WEthTrcv\\_10049\]](#page-12-6) [\[SWS\\_WEthTrcv\\_10058\]](#page-12-7) [\[SWS\\_WEthTrcv\\_10059\]](#page-12-2) [\[SWS\\_WEthTrcv\\_10060\]](#page-12-8) [\[SWS\\_WEthTrcv\\_10061\]](#page-13-0) [\[SWS\\_WEthTrcv\\_10062\]](#page-13-1) [\[SWS\\_WEthTrcv\\_10063\]](#page-13-2) [\[SWS\\_WEthTrcv\\_10064\]](#page-13-3) [\[SWS\\_WEthTrcv\\_10065\]](#page-14-7)

The following tables reference the requirements specified in [\[4\]](#page-7-6), [\[5\]](#page-7-7) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

parameters for validity

Modules shall check passed API

<span id="page-10-9"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_WEthTrcv\\_00017\]](#page-15-6)

instances of BSW modules shall be

processing functions for read/receive and write/transmit data path

<span id="page-10-0"></span>**6 Requirements Tracing**

[\[3,](#page-7-5) SWS Ethernet Driver].

CC Basic System Profile

<span id="page-10-2"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-10-10"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-10-1"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

done

<span id="page-10-6"></span>**[SRS\_BSW\_00432]** Modules should have separate main

<span id="page-10-11"></span>**[SRS\_BSW\_00487]** Errors for module initialization shall

<span id="page-10-7"></span>**[SRS\_V2X\_00010]** The implementation of the V2X

<span id="page-10-8"></span>**[SRS\_V2X\_00245]** The V2X system shall support

<span id="page-10-5"></span>**[SRS\_V2X\_00322]** The V2X system shall provide

follow a naming rule

of the shared media

be ITS-G5 compliant

requirements

<span id="page-10-4"></span>**[SRS\_V2X\_00232]** The V2X system shall cooperate with

control

<span id="page-10-3"></span>**[SRS\_V2X\_00391]** The V2X system's access layer shall

system shall follow additional guidance given by C2C-CC

tolling zone stations in vicinity

per-packet transmission power

services to avoid channel congestion

**Table 6.1: RequirementsTracing**

11 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

ment has its origin:

not inherited.

Driver

<span id="page-11-0"></span>**7 Functional specification**

<span id="page-11-1"></span>**7.1 Wireless Ethernet BSW stack**

tions.

ules.

<span id="page-11-2"></span>**7.1.1 Indexing scheme**

API.c*[\(SRS\\_BSW\\_00413\)](#page-10-1)*

<span id="page-11-3"></span>**7.1.2 Requirements**

Driver module implementations.

the DET.c*[\(SRS\\_BSW\\_00323\)](#page-10-2)*

calling interfaces of the Wireless Ethernet Driver module.

DET API functions are specified in the [\[7,](#page-7-9) SWS Default Error Tracer].

*[BSW\\_00413\)](#page-10-1)*

The Wireless Ethernet Transceiver driver sets up the radio for wireless communica-

As part of the AUTOSAR Layered Software Architecture (see Figure [1.1\)](#page-5-1), the Wireless Ethernet BSW modules also form a layered software stack. The Ethernet Interface module accesses several transeivers using the Wireless Ethernet tranceiver Driver layer, which can be made up of several Wireless Ethernet Transceiver Drivers mod-

Users of the Wireless Ethernet Driver identify controller resources using an indexing

<span id="page-11-5"></span>**[SWS\_WEthTrcv\_00003]** dThe Wireless Ethernet Transceiver Driver is using a zerobased index to abstract the access for upper software layers. The parameter WEthTrcvId within configuration corresponds to parameter TrcvId used in the API.c*[\(SRS\\_-](#page-10-1)*

<span id="page-11-6"></span>**[SWS\_WEthTrcv\_10001]** dThe Wireless Ethernet Transceiver Driver is using a zerobased index to abstract the access to Radios for upper software layers. The parameter WEthTrcvRadioId within configuration corresponds to parameter RadioId used in the

This chapter lists requirements that shall be fulfilled by Wireless Ethernet Transceiver

The Wireless Ethernet Driver module environment comprises all modules which are

<span id="page-11-4"></span>**[SWS\_WEthTrcv\_00007]** dIn case development error detection is enabled for the Wireless Ethernet Transceiver Driver module: The Wireless Ethernet Transceiver Driver module shall check API parameters for validity and report detected errors to

12 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

scheme as described in the [\[6,](#page-7-8) SWS Ethernet Transceiver Driver].

Driver

<span id="page-12-3"></span>**[SWS\_WEthTrcv\_10026]** dThe function WEthTrcv\_SetRadioParams shall set properties of type WEthTrcv\_SetRadioParamIdType to the access layer of a specific wireless

<span id="page-12-4"></span>**[SWS\_WEthTrcv\_10039]** dThe function WEthTrcv\_SetChanRxParams shall set properties of type WEthTrcv\_SetChanRxParamIdType to a specific wireless channel within

<span id="page-12-5"></span>**[SWS\_WEthTrcv\_10041]** dThe function WEthTrcv\_SetChanTxParams shall set of type WEthTrcv\_SetChanTxParamIdType to a specific wireless channel within a wireless ra-

<span id="page-12-6"></span>**[SWS\_WEthTrcv\_10049]** dThe function EthTrcv\_GetChanRxParams shall provide properties of type WEthTrcv\_GetChanRxParamIdType of a specific wireless channel

<span id="page-12-9"></span>**[SWS\_WEthTrcv\_10066]** dFor unique reference to transmission and reception parameters, unique enumeration IDs shall be used within this module.c*[\(SRS\\_V2X\\_00391\)](#page-10-3)*

<span id="page-12-7"></span>**[SWS\_WEthTrcv\_10058]** dFunctions using the type WEthTrcv\_SetRadioParamIdType shall use a generic list of uint32 values for the list of corresponding values.c*[\(SRS\\_-](#page-10-3)*

Functions using the WEthTrcv\_SetRadioParamIdType shall use the type mapping provided by

<span id="page-12-8"></span>**[SWS\_WEthTrcv\_10060]** dFunctions using the type WEthTrcv\_SetChanRxParamIdType shall use a generic list of uint32 values for

13 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

<span id="page-12-0"></span>**7.1.3 Transceiver Parameters**

radio indexed by RadioId.c*[\(SRS\\_V2X\\_00391\)](#page-10-3)*

dio indexed by RadioId.c*[\(SRS\\_V2X\\_00391\)](#page-10-3)*

<span id="page-12-1"></span>**7.1.4 Key/Value Parameter Mapping**

*[V2X\\_00391\)](#page-10-3)*

<span id="page-12-2"></span>**[SWS\_WEthTrcv\_10059]** d

a wireless radio indexed by RadioId.c*[\(SRS\\_V2X\\_00391\)](#page-10-3)*

within a wireless radio indexed by RadioId.c*[\(SRS\\_V2X\\_00391\)](#page-10-3)*

ParamId ParamValue Type

WETHTRCV\_SETRADIOPID\_SEL\_TRCV\_CHCFG uint8 WETHTRCV\_SETRADIOPID\_SET\_CHCFGID uint8 WETHTRCV\_SETRADIOPID\_TOLLINGZONE\_INFO uint8

the list of corresponding values.c*[\(SRS\\_V2X\\_00391\)](#page-10-3)*

the table above for the corresponding values.

c*[\(SRS\\_V2X\\_00232,](#page-10-4) [SRS\\_V2X\\_00391\)](#page-10-3)*

Driver

<span id="page-13-0"></span>**[SWS\_WEthTrcv\_10061]** d

c*[\(SRS\\_V2X\\_00391\)](#page-10-3)*

<span id="page-13-2"></span>**[SWS\_WEthTrcv\_10063]** d

ParamId ParamValue Type

WETHTRCV\_SETCHRXPID\_CSPWRTRESH WEthTrcv\_RssiType WETHTRCV\_SETCHRXPID\_RADIO\_MODE WEthTrcv\_RadioModeType

WETHTRCV\_SETCHRXPID\_BANDWIDTH WEthTrcv\_BandwidthType

Functions using the WEthTrcv\_SetChanRxParamIdType shall use the type mapping provided

<span id="page-13-1"></span>**[SWS\_WEthTrcv\_10062]** dFunctions using the type WEthTrcv\_SetChanTxParamIdType shall use a generic list of uint32 values for

Functions using the WEthTrcv\_SetChanTxParamIdType shall use the type mapping provided

<span id="page-13-3"></span>**[SWS\_WEthTrcv\_10064]** dFunctions using the type WEthTrcv\_GetChanRxParamIdType shall use a generic list of uint32 values for

14 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

WETHTRCV\_SETCHRXPID\_BITRATE uint8

WETHTRCV\_SETCHRXPID\_FREQ uint16

WETHTRCV\_SETCHRXPID\_ANTENNA uint8

the list of corresponding values.c*[\(SRS\\_V2X\\_00391\)](#page-10-3)*

WETHTRCV\_SETCHTXPID\_BITRATE uint8

WETHTRCV\_SETCHTXPID\_DCC\_CBR uint8 WETHTRCV\_SETCHTXPID\_TXQSEL uint8 WETHTRCV\_SETCHTXPID\_TXQCFG\_AIFSN uint8 WETHTRCV\_SETCHTXPID\_TXQCFG\_CWMIN uint8 WETHTRCV\_SETCHTXPID\_TXQCFG\_CWMAX uint16 WETHTRCV\_SETCHTXPID\_TXQCFG\_TXOP uint8

WETHTRCV\_SETCHTXPID\_ANTENNA uint8 WETHTRCV\_SETCHTXPID\_PACKET\_INTERVAL uint16 WETHTRCV\_SETCHTXPID\_DCC\_STATE uint8

by the table above for the corresponding values.

the list of corresponding values.c*[\(SRS\\_V2X\\_00391\)](#page-10-3)*

c*[\(SRS\\_V2X\\_00391\)](#page-10-3)*

ParamId ParamValue Type

WETHTRCV\_SETCHTXPID\_BANDWIDTH WEthTrcv\_BandwidthType WETHTRCV\_SETCHTXPID\_TXPOWER WEthTrcv\_TxPwrLvlType

WETHTRCV\_SETCHTXPID\_RADIO\_MODE WEthTrcv\_RadioModeType

by the table above for the corresponding values.

Driver

<span id="page-14-7"></span>**[SWS\_WEthTrcv\_10065]** d

c*[\(SRS\\_V2X\\_00391\)](#page-10-3)*

<span id="page-14-0"></span>**7.1.5 MainFunction**

justable.c*[\(SRS\\_V2X\\_00010\)](#page-10-7)*

mum message rates:

c*[\(SRS\\_V2X\\_00010\)](#page-10-7)*

this restriction.c*[\(SRS\\_V2X\\_00245\)](#page-10-8)*

Wireless Wake-up is therefore not supported.

<span id="page-14-2"></span>**7.1.7 Wake-up support**

ParamId ParamValue Type

Functions using the WEthTrcv\_GetChanRxParamIdType shall use the type mapping provided

<span id="page-14-3"></span>**[SWS\_WEthTrcv\_10057]** dThe MainFunction is used for hardware / software imple-

In case of V2X the MainFunction is used to get Information of the current wireless transceiver channel status (CBR) if the transceiver is not indirectly accessed via the

<span id="page-14-4"></span>**[SWS\_WEthTrcv\_20226]** dRF output power of the WEthTrcv module shall be ad-

<span id="page-14-5"></span>**[SWS\_WEthTrcv\_20244]** dThe WEthTrcv module shall abide by the following maxi-

<span id="page-14-6"></span>**[SWS\_WEthTrcv\_20246]** dThe WEthTrcv module shall reduce its transmission power to PToll = 10 dBm as soon as the protected communication zone is entered, and without changing any other DCC transmission parameters. DP0 messages are excluded from

There is currently no efficient concept for technologies like Wake on Wireless LAN.

15 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

• For the relaxed state: the sum of all messages sent on DP1, DP2 and DP3 while in relaxed state shall not surpass Rmax\_relaxed = 16.7 messages per second. Message bursts are allowed for DP0 with RBurst = 20 messages per second, with a maximum duration of TBurst = 1 seconds, and may only take place every TBurstPeriod = 10 seconds. Thus, adding DP0 messages, the maximum message

wireless Ethernet driver.c*[\(SRS\\_V2X\\_00322,](#page-10-5) [SRS\\_BSW\\_00432\)](#page-10-6)*

rate amounts to Rmax\_relaxed = 36.7 messages per second.

WETHTRCV\_GETCHRXPID\_CBR uint8 WETHTRCV\_GETCHRXPID\_CIT uint16

by the table above for the corresponding values.

mentation specific execution of cyclic tasks.

<span id="page-14-1"></span>**7.1.6 V2X Specific Transceiver Requirements**

Driver

Section "Error Handling" of the document [\[2\]](#page-7-4) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-15-6"></span>**[SWS\_WEthTrcv\_00017] Definiton of development errors in module WEthTrcv** d

Extended production errors are handled as events of the Diagnostic Event Manager. The event IDs are defined in the following tables, while the actual values are assigned externally by the configuration of the Diagnostic Event Manager, and are included in

16 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

*Type of error Related error code Error value* Invalid transceiver index WETHTRCV\_E\_INV\_TRCV\_ID 0x01 WEthTrcv module was not initialized WETHTRCV\_E\_UNINIT 0x02 Invalid pointer in parameter list WETHTRCV\_E\_PARAM\_POINTER 0x03

<span id="page-15-0"></span>**7.2 Error Classification**

the respective subsections below.

<span id="page-15-1"></span>**7.2.1 Development Errors**

c*[\(SRS\\_BSW\\_00327\)](#page-10-9)*

<span id="page-15-2"></span>**7.2.2 Runtime Errors**

<span id="page-15-3"></span>**7.2.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-15-4"></span>**7.2.4 Production Errors**

the module via Dem.h.

There are no production errors.

<span id="page-15-5"></span>**7.2.5 Extended Production Errors**

BSW modules.

Driver

<span id="page-16-1"></span>**[SWS\_WEthTrcv\_00105]** d

Secondary Parameters: None. Time Required: None. Monitor Frequency None.

The module does not report security events.

c*[\(SRS\\_BSW\\_00339\)](#page-10-10)*

<span id="page-16-0"></span>**7.3 Security Events**

Detection Criteria:

Error Name: WETHTRCV\_E\_ACCESS

Short Description: Wireless Ethernet Transceiver Access Failure.

Long Description: Monitors the access to the Wireless Ethernet Transceiver if a transceiver hardware

17 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

is seperate from the baseband modem hardware.

Fail When access to the Wireless Ethernet

Pass When access to the Wireless Ethernet

Driver

AUTOSAR CP R23-11

Transceiver fails the module shall report the extended production error

DEM\_EVENT\_STATUS\_PREFAILED

Transceiver succeds the module shall report the extended production error

DEM\_EVENT\_STATUS\_PREPASSED

with event status

with event status

to DEM.

to DEM.

<span id="page-17-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type* Dem Rte\_Dem\_Type.h Dem\_EventIdType

Eth Eth\_GeneralTypes.h Eth\_ModeType EthTrcv Eth\_GeneralTypes.h EthTrcv\_LinkStateType Std Std\_Types.h Std\_ReturnType

**[SWS\_WEthTrcv\_00027] Definition of imported datatypes of module WEthTrcv** d

«type» WEthTrcv\_Types::WEthTrcv\_RadioModeType

**Figure 8.1**

18 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

«type» Platform\_Types::uint8

+ WETHTRCV\_MODE\_OFF: uint32 = 0x00 + WETHTRCV\_MODE\_RX: uint32 = 0x01 + WETHTRCV\_MODE\_RX\_TX: uint32 = 0x03 + WETHTRCV\_MODE\_SWITCHED: uint32 = 0x04 + WETHTRCV\_MODE\_TX: uint32 = 0x02

«range» + 0x05..0xFF: uint32

Rte\_Dem\_Type.h Dem\_EventStatusType

Std\_Types.h Std\_VersionInfoType

+ UINT8\_MAX: uint8 = 255 + UINT8\_MIN: uint8 = 0

<span id="page-17-1"></span>**8.1 Imported types**

<span id="page-17-2"></span>**8.2 Type definitions**

c*()*

Driver

<span id="page-18-4"></span>0x01 Select which channel config within the

0x02 Switch to another channel config in single

0x03 Information of entering and leaving a Tolling

channel config in transceiver)

context mode

Zone Area

transceiver should be set within multichannel

channel context mode or in multichannel context mode (requires previous selection of

<span id="page-18-0"></span>**8.2.1 WEthTrcv\_ConfigType**

*Kind* Structure

*Available via* WEthTrcv.h

*Kind* Enumeration

c*()*

d

*Range*

c*()*

**Type** d

*Range*

<span id="page-18-3"></span>*Name* WEthTrcv\_ConfigType

<span id="page-18-1"></span>**8.2.2 WEthTrcv\_SetRadioParamIdType**

*Name* WEthTrcv\_SetRadioParamIdType

WETHTRCV\_ SETRADIOPID\_SEL\_ TRCV\_CHCFG

WETHTRCV\_ SETRADIOPID\_SET\_

WETHTRCV\_ SETRADIOPID\_ TOLLINGZONE\_INFO

*Description* Wireless radio settings for the transceiver

<span id="page-18-2"></span>**8.2.3 WEthTrcv\_SetChanRxParamIdType**

*Name* WEthTrcv\_SetChanRxParamIdType

WETHTRCV\_

WETHTRCV\_ SETCHRXPID\_ BANDWIDTH

WETHTRCV\_ SETCHRXPID\_FREQ

SETCHRXPID\_BITRATE

*Kind* Enumeration

*Available via* WEth\_GeneralTypes.h

CHCFGID

**[SWS\_WEthTrcv\_00098] Definition of datatype WEthTrcv\_ConfigType** d

**[SWS\_WEthTrcv\_10008] Definition of datatype WEthTrcv\_SetRadioParamIdType**

**[SWS\_WEthTrcv\_10009] Definition of datatype WEthTrcv\_SetChanRxParamId**

5

19 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

<span id="page-18-5"></span>0x00 Bitrate

0x01 Bandwidth

0x02 Center frequency of a channel

*Description* Implementation specific structure of the post build configuration

Driver

0x03 Parameter for Rx busy detection

0x04 Param for Rx Radio Mode

0x05 Rx Antenna Id

4

**[SWS\_WEthTrcv\_10011] Definition of datatype WEthTrcv\_SetChanTxParamId**

<span id="page-19-1"></span>0x00 Bitrate

0x01 Bandwidth

0x02 Transmission power

0x06 Contention window min

0x07 Contention window max

0x09 Param for Tx Radio Mode

0x0A Tx Antenna Id

5

20 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

0x03 Param for Channel Busy Ratio for DCC

0x05 Arbitration inter-frame-spacing number

0x08 TXOP duration limit [µs] divided by 32

0x0C Packet interval for transmission interspace

0x04 Selection of the transmit queue for that the settings should be set

(multiplier with value of 0 to 15)

WETHTRCV\_ SETCHRXPID\_ CSPWRTRESH

WETHTRCV\_

WETHTRCV\_

<span id="page-19-0"></span>**8.2.4 WEthTrcv\_SetChanTxParamIdType**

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

WETHTRCV\_ SETCHTXPID\_RADIO\_

WETHTRCV\_

WETHTRCV\_

INTERVAL

AIFSN

CWMIN

CWMAX

TXOP

MODE

SETCHTXPID\_BITRATE

SETCHTXPID\_TXPOWER

SETCHTXPID\_DCC\_CBR

SETCHTXPID\_TXQSEL

SETCHTXPID\_TXQCFG\_

SETCHTXPID\_TXQCFG\_

SETCHTXPID\_TXQCFG\_

SETCHTXPID\_TXQCFG\_

SETCHTXPID\_ANTENNA

SETCHTXPID\_PACKET\_

*Kind* Enumeration

*Description* Wireless channel settings for the receive side

MODE

*Available via* WEth\_GeneralTypes.h

c*()*

**Type** d

*Range*

SETCHRXPID\_RADIO\_

SETCHRXPID\_ANTENNA

Driver

0x0D State of DCC state machine

<span id="page-20-2"></span>0x01 Parameter Id for Channel Idle Time

4

**[SWS\_WEthTrcv\_10007] Definition of datatype WEthTrcv\_GetChanRxParamId**

*Range* 0x00 Parameter Id for Channel Busy Ratio

**[SWS\_WEthTrcv\_10012] Definition of datatype WEthTrcv\_BandwidthType** d

0x0000004..0xFFFFFFF – Invalid

21 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

WETHTRCV\_BW\_5MHz 0x00 Indicates 5 MHz WETHTRCV\_BW\_10MHz 0x01 Indicates 10 MHz WETHTRCV\_BW\_20MHz 0x02 Indicates 20 MHz

WETHTRCV\_BW\_40MHz 0x03 Indicates 40 MHz

WETHTRCV\_

<span id="page-20-0"></span>**8.2.5 WEthTrcv\_GetChanRxParamIdType**

*Name* WEthTrcv\_GetChanRxParamIdType

WETHTRCV\_ GETCHRXPID\_CBR

WETHTRCV\_ GETCHRXPID\_CIT

*Description* Wireless channel properties of the receive side

*Kind* Enumeration

*Available via* WEth\_GeneralTypes.h

<span id="page-20-1"></span>**8.2.6 WEthTrcv\_BandwidthType**

*Name* WEthTrcv\_BandwidthType

*Description* Bandwidth of a radio channel *Available via* WEth\_GeneralTypes.h

*Kind* Type *Derived from* uint32

*Available via* WEth\_GeneralTypes.h

*Description* –

c*()*

**Type** d

c*()*

*Range*

c*()*

SETCHTXPID\_DCC\_STATE

Driver

offset of -100dBm

offset of -100dBm

0x03 Receive and Transmit is on

0x04 Radio channel switching is on

<span id="page-21-0"></span>**8.2.7 WEthTrcv\_TxPwrLvlType**

*Name* WEthTrcv\_TxPwrLvlType

*Available via* WEth\_GeneralTypes.h

<span id="page-21-1"></span>**8.2.8 WEthTrcv\_RssiType**

*Kind* Type *Derived from* uint16

*Name* WEthTrcv\_RssiType

*Available via* WEth\_GeneralTypes.h

<span id="page-21-2"></span>**8.2.9 WEthTrcv\_RadioModeType**

*Name* WEthTrcv\_RadioModeType

TX

*Available via* WEth\_GeneralTypes.h

WETHTRCV\_MODE\_RX\_

*Description* Radio operation mode with multiple radio channel configurations

WETHTRCV\_MODE\_

SWITCHED

*Kind* Type *Derived from* uint8

*Kind* Type *Derived from* uint16

*Range*

c*()*

*Range*

c*()*

*Range*

**[SWS\_WEthTrcv\_10014] Definition of datatype WEthTrcv\_TxPwrLvlType** d

400..65535 – Invalid

400..65535 – Invalid

**[SWS\_WEthTrcv\_10018] Definition of datatype WEthTrcv\_RadioModeType** d

0x05..0xFF – Invalid WETHTRCV\_MODE\_OFF 0x00 Radio is off WETHTRCV\_MODE\_RX 0x01 Receive is on WETHTRCV\_MODE\_TX 0x02 Transmit is on

22 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

*Description* Power of frame, in 0.5 dBm units, raw value 0 equals -100 dBm

*Description* Power of frame, in 0.5 dBm units, raw value 0 equals -100 dBm

**[SWS\_WEthTrcv\_10016] Definition of datatype WEthTrcv\_RssiType** d

0..399 – Valid values of 0.5db with an

0..399 – Valid values of 0.5db with an

Driver

c*()*

c*()*

<span id="page-22-0"></span>**8.3 Function definitions**

*Service Name* WEthTrcv\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* WEthTrcv.h

structure for subsequent API calls.c*()*

*Syntax* void WEthTrcv\_Init (

)

<span id="page-22-1"></span>**8.3.1 WEthTrcv\_Init**

This is a list of functions provided for upper layer modules.

*Description* Initializes the Wireless Ethernet Transceiver Driver

**[SWS\_WEthTrcv\_00028] Definition of API function WEthTrcv\_Init** d

[const WEthTrcv\\_ConfigType\\*](#page-18-3) CfgPtr

*Parameters (in)* CfgPtr Points to the implementation specific structure

parameters (e.g. baud rate, duplex mode, automatic negotiation, ...)c*()*

WETHTRCV\_STATE\_UNINIT to WETHTRCV\_STATE\_INIT.c*()*

WETHTRCV\_E\_ACCESS and return E\_OK.c*()*

**[SWS\_WEthTrcv\_10022]** dThe function shall store the access to the configuration

**[SWS\_WEthTrcv\_00035]** dThe function shall configure all transceiver configuration

**[SWS\_WEthTrcv\_00030]** dThe function shall change the state of the component from

**[SWS\_WEthTrcv\_00040]** dThe function shall check the access to the Wireless Ethernet Transceiver. If the check fails, the function shall raise the production error WETHTRCV\_E\_ACCESS and return E\_NOT\_OK, otherwise pass the production error

**[SWS\_WEthTrcv\_00032]** dCaveat: The API has to be called during initialization.c*()*

23 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

Driver

**[SWS\_WEthTrcv\_00042] Definition of API function WEthTrcv\_SetTransceiver**

TrcvId Index of the transceiver within the context of the Ethernet Transceiver Driver

E\_NOT\_OK: Service denied

**[SWS\_WEthTrcv\_10023]** dThe function shall put the index transceiver in the specified mode and indicate the new mode by the API EthIf\_TrcvModeIndication latest during

**[SWS\_WEthTrcv\_00044]** dIf development error detection is enabled: The function

If the check fails, the function shall raise the development error

**[SWS\_WEthTrcv\_00045]** dIf development error detection is enabled: The function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is dis-

**[SWS\_WEthTrcv\_00046]** dThe function shall be pre compile time configurable On/Off

**[SWS\_WEthTrcv\_00107]** dIf the transceiver is already in the requested mode E\_OK

**[SWS\_WEthTrcv\_00104]** dThe function shall check the access to the Wireless Ethernet transceiver. If the check fails, the function shall raise the production error WETHTRCV\_E\_ACCESS and return E\_NOT\_OK, otherwise pass the production error

24 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

WETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.c*()*

TrcvMode ETH\_MODE\_DOWN: disable the wireless Ethernet transceiver

ETH\_MODE\_ACTIVE: enable the wireless Ethernet transceiver

<span id="page-23-0"></span>**8.3.2 WEthTrcv\_SetTransceiverMode**

*Service Name* WEthTrcv\_SetTransceiverMode

)

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* WEthTrcv.h

abled) return E\_NOT\_OK.c*()*

the next WEthTrcv\_MainFunction.c*()*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType WEthTrcv\_SetTransceiverMode ( uint8 TrcvId,

*Return value* Std\_ReturnType E\_OK: Service accepted

shall check that the service WEthTrcv\_Init was previously called.

by the configuration parameter: WEthTrcvSetTransceiverModeApi.c*()*

shall be returned and no development error shall be raised.c*()*

WETHTRCV\_E\_ACCESS and return E\_OK.c*()*

*Description* Enables / disables the indexed transceiver

Eth\_ModeType TrcvMode

**Mode** d

*Parameters (in)*

c*()*

Driver

disabled ETH\_MODE\_ACTIVE: the wireless Ethernet transceiver

E\_NOT\_OK: wireless Ethernet transceiver could not be initialized

**[SWS\_WEthTrcv\_00047]** dCaveat: The function requires previous transceiver initial-

**[SWS\_WEthTrcv\_00048] Definition of API function WEthTrcv\_GetTransceiver**

*Parameters (in)* TrcvId Index of the transceiver within the context of the Wireless

*Parameters (out)* TrcvModePtr ETH\_MODE\_DOWN: the wireless Ethernet transceiver is

**[SWS\_WEthTrcv\_10024]** dThe function shall read the current transceiver mode.c*()*

**[SWS\_WEthTrcv\_00050]** dIf development error detection is enabled: The function

If the check fails, the function shall raise the development error

**[SWS\_WEthTrcv\_00051]** dIf development error detection is enabled: The function

If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.c*()*

**[SWS\_WEthTrcv\_00052]** dIf development error detection is enabled: The function

If the check fails, the function shall raise the development error WETHTRCV\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.c

**[SWS\_WEthTrcv\_00053]** dThe function shall be pre compile time configurable On/Off

25 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

by the configuration parameter: WEthTrcvGetTransceiverModeApi.c*()*

WETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.c*()*

is enabled

Ethernet Transceiver Driver

ization (EthTrcv\_Init).c*()*

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* WEthTrcv.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**Mode** d

c*()*

*()*

<span id="page-24-0"></span>**8.3.3 WEthTrcv\_GetTransceiverMode**

*Service Name* WEthTrcv\_GetTransceiverMode

)

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the state of the indexed transceiver

shall check the parameter TrcvIdx for being valid.

shall check the parameter TrcvModePtr for being valid.

shall check that the service EthTrcv\_Init was previously called.

*Syntax* Std\_ReturnType WEthTrcv\_GetTransceiverMode ( uint8 TrcvId,

Eth\_ModeType\* TrcvModePtr

Driver

ETHTRCV\_LINK\_STATE\_ACTIVE: transceiver is connected

E\_NOT\_OK: transceiver could not be initialized

**[SWS\_WEthTrcv\_00054]** dCaveat: The function requires previous transceiver initial-

**[SWS\_WEthTrcv\_00061] Definition of API function WEthTrcv\_GetLinkState** d

EthTrcv\_LinkStateType\* LinkStatePtr

*Parameters (in)* TrcvId Index of the transceiver within the context of the Ethernet

*Parameters (out)* LinkStatePtr ETHTRCV\_LINK\_STATE\_DOWN: transceiver is disconnected

**[SWS\_WEthTrcv\_10073]** dThe function shall read the current transceiver link state.c*()*

**[SWS\_WEthTrcv\_00063]** dIf development error detection is enabled: The function

If the check fails, the function shall raise the development error

**[SWS\_WEthTrcv\_00064]** dIf development error detection is enabled: The function

If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK.c*()*

**[SWS\_WEthTrcv\_00065]** dIf development error detection is enabled: The function

If the check fails, the function shall raise the development error WETHTRCV\_E\_PARAM\_POINTER otherwise (if DET is disabled) return E\_NOT\_OK.c

**[SWS\_WEthTrcv\_00066]** dThe function shall be pre compile time configurable On/Off

26 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

WETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK.c*()*

Transceiver Driver

ization (WEthTrcv\_Init).c*()*

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Available via* WEthTrcv.h

c*()*

*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-25-0"></span>**8.3.4 WEthTrcv\_GetLinkState**

*Service Name* WEthTrcv\_GetLinkState

)

*Syntax* Std\_ReturnType WEthTrcv\_GetLinkState ( uint8 TrcvId,

*Return value* Std\_ReturnType E\_OK: success

shall check the parameter TrcvIdx for being valid.

shall check the parameter LinkStatePtr for being valid.

by the configuration parameter: WEthTrcvGetLinkStateApi.c*()*

*Description* Obtains the link state of the indexed transceiver

shall check that the service WEthTrcv\_Init was previously called.

Driver

**[SWS\_WEthTrcv\_00067]** dCaveat: The function requires previous transceiver initial-

**[SWS\_WEthTrcv\_10025] Definition of API function WEthTrcv\_SetRadioParams** d

[const WEthTrcv\\_SetRadioParamIdType\\*](#page-18-4) ParamIds,

ization (WEthTrcv\_Init).c*()*

*Service ID [hex]* 0x30

*Parameters (inout)* None *Parameters (out)* None

*Available via* WEthTrcv.h

abled) return E\_NOT\_OK.c*()*

disabled) return E\_NOT\_OK.c*()*

*Parameters (in)*

c*()*

*[00487\)](#page-10-11)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-26-0"></span>**8.3.5 WEthTrcv\_SetRadioParams**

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

<span id="page-26-1"></span>**[SWS\_WEthTrcv\_10027]** dIf development error detection is enabled: The function shall check that the service WEthTrcv\_Init was previously called. If the check fails, the function shall raise the development error WETHTRCV\_E\_UNINIT.c*[\(SRS\\_BSW\\_-](#page-10-11)*

**[SWS\_WEthTrcv\_10028]** dIf development error detection is enabled: The function shall check the parameter TrcvId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_TRCV\_ID otherwise (if DET is dis-

**[SWS\_WEthTrcv\_10029]** dIf development error detection is enabled: The function shall check the parameter RadioId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_PARAM otherwise (if DET is

27 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

SWS\_WEthTrcv\_10059 for the ParamIds and ParamValues parameters.c*()*

E\_NOT\_OK: failed writing parameters

Driver

**[SWS\_WEthTrcv\_10030]** dIf development error detection is enabled: The function shall check the parameter ParamIds for being valid. If the check fails, the function

**[SWS\_WEthTrcv\_10031]** dIf development error detection is enabled: The function shall check the parameter ParamValues for being valid. If the check fails, the func-

**[SWS\_WEthTrcv\_10033] Definition of API function WEthTrcv\_SetChanRxParams**

[const WEthTrcv\\_SetChanRxParamIdType\\*](#page-18-5) ParamIds,

RadioId Index of the Transceiver's Radio (including channel)

E\_NOT\_OK: failed writing parameters

shall raise the development error WETHTRCV\_E\_PARAM\_POINTER.c*()*

<span id="page-27-0"></span>**8.3.6 WEthTrcv\_SetChanRxParams**

*Service Name* WEthTrcv\_SetChanRxParams

)

*Service ID [hex]* 0x31

*Parameters (inout)* None *Parameters (out)* None

*Available via* WEthTrcv.h

abled) return E\_NOT\_OK.c*()*

*Parameters (in)*

c*()*

*[00487\)](#page-10-11)*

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

<span id="page-27-1"></span>**[SWS\_WEthTrcv\_10034]** dIf development error detection is enabled: The function shall check that the service WEthTrcv\_Init was previously called. If the check fails, the function shall raise the development error WETHTRCV\_E\_UNINIT.c*[\(SRS\\_BSW\\_-](#page-10-11)*

**[SWS\_WEthTrcv\_10035]** dIf development error detection is enabled: The function shall check the parameter TrcvId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_TRCV\_ID otherwise (if DET is dis-

28 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

could be a channel parameter like the frequency.

SWS\_WEthTrcv\_10061 for the ParamIds and ParamValues parameters.c*()*

d

tion shall raise the development error WETHTRCV\_E\_PARAM\_POINTER.c*()*

Driver

**[SWS\_WEthTrcv\_10036]** dIf development error detection is enabled: The function shall check the parameter RadioId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_PARAM otherwise (if DET is

**[SWS\_WEthTrcv\_10037]** dIf development error detection is enabled: The function shall check the parameter ParamIds for being valid. If the check fails, the function

**[SWS\_WEthTrcv\_10038]** dIf development error detection is enabled: The function shall check the parameter ParamValues for being valid. If the check fails, the func-

**[SWS\_WEthTrcv\_10040] Definition of API function WEthTrcv\_SetChanTxParams**

[const WEthTrcv\\_SetChanTxParamIdType\\*](#page-19-1) TxParamIds,

RadioId Index of the Transceiver's Radio (including channel)

E\_NOT\_OK: failed writing parameters

shall raise the development error WETHTRCV\_E\_PARAM\_POINTER.c*()*

tion shall raise the development error WETHTRCV\_E\_PARAM\_POINTER.c*()*

disabled) return E\_NOT\_OK.c*()*

<span id="page-28-0"></span>**8.3.7 WEthTrcv\_SetChanTxParams**

*Service Name* WEthTrcv\_SetChanTxParams

)

*Service ID [hex]* 0x32

*Parameters (inout)* None *Parameters (out)* None

*Available via* WEthTrcv.h

*Parameters (in)*

c*()*

*[00487\)](#page-10-11)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType WEthTrcv\_SetChanTxParams ( uint8 TrcvId, uint8 RadioId,

uint8 NumParams

*Return value* Std\_ReturnType E\_OK: success

this could be the bitrate of a channel.

const uint32\* ParamValues,

TrcvId Index of the transceiver

TxParamIds IDs of the Parameters to set ParamValues Values of the Parameters to set

NumParams Number of Parameters to set

*Description* Set values related to the transmit direction of a transceiver's wireless channel. For example,

**[SWS\_WEthTrcv\_10069]** dThe function shall use the type mapping from

<span id="page-28-1"></span>**[SWS\_WEthTrcv\_10042]** dIf development error detection is enabled: The function shall check that the service WEthTrcv\_Init was previously called. If the check fails, the function shall raise the development error WETHTRCV\_E\_UNINIT.c*[\(SRS\\_BSW\\_-](#page-10-11)*

29 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

SWS\_WEthTrcv\_10063 for the TxParamIds and ParamValues parameters.c*()*

d

Driver

**[SWS\_WEthTrcv\_10043]** dIf development error detection is enabled: The function shall check the parameter TrcvId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_TRCV\_ID otherwise (if DET is dis-

**[SWS\_WEthTrcv\_10044]** dIf development error detection is enabled: The function shall check the parameter RadioId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_PARAM otherwise (if DET is

**[SWS\_WEthTrcv\_10045]** dIf development error detection is enabled: The function shall check the parameter TxParamIds for being valid. If the check fails, the function

**[SWS\_WEthTrcv\_10046]** dIf development error detection is enabled: The function shall check the parameter ParamValues for being valid. If the check fails, the func-

**[SWS\_WEthTrcv\_10048] Definition of API function WEthTrcv\_GetChanRxParams**

[const WEthTrcv\\_GetChanRxParamIdType\\*](#page-20-2) ParamIds,

RadioId Index of the Transceiver's Radio ( including channel)

E\_NOT\_OK: failed reading parameters

TrcvId Index of the transceiver

ParamIds IDs of the Parameters to read

NumParams Number of Parameters to read

*Description* Read values related to the receive direction of the transceiver. For example, this could be a Channel Busy Ratio (CBR) or the average Channel Idle Time (CIT).

**[SWS\_WEthTrcv\_10070]** dThe function shall use the type mapping from

30 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

SWS\_WEthTrcv\_10065 for the ParamIds and ParamValues parameters.c*()*

shall raise the development error WETHTRCV\_E\_PARAM\_POINTER.c*()*

tion shall raise the development error WETHTRCV\_E\_PARAM\_POINTER.c*()*

abled) return E\_NOT\_OK.c*()*

disabled) return E\_NOT\_OK.c*()*

<span id="page-29-0"></span>**8.3.8 WEthTrcv\_GetChanRxParams**

*Service Name* WEthTrcv\_GetChanRxParams

)

*Service ID [hex]* 0x33

*Parameters (inout)* None

*Available via* WEthTrcv.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType WEthTrcv\_GetChanRxParams ( uint8\* TrcvId, uint8 RadioId,

> uint32\* ParamValues, uint8 NumParams

*Parameters (out)* ParamValues Values of the requested Parameters

*Return value* Std\_ReturnType E\_OK: success

d

Driver

<span id="page-30-1"></span>**[SWS\_WEthTrcv\_10050]** dIf development error detection is enabled: The function shall check that the service WEthTrcv\_Init was previously called. If the check fails, the function shall raise the development error WETHTRCV\_E\_UNINIT.c*[\(SRS\\_BSW\\_-](#page-10-11)*

**[SWS\_WEthTrcv\_10051]** dIf development error detection is enabled: The function shall check the parameter TrcvId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_TRCV\_ID otherwise (if DET is dis-

**[SWS\_WEthTrcv\_10052]** dIf development error detection is enabled: The function shall check the parameter RadioId for being valid. If the check fails, the function shall raise the development error WETHTRCV\_E\_INV\_PARAM otherwise (if DET is

**[SWS\_WEthTrcv\_10053]** dIf development error detection is enabled: The function shall check the parameter ParamIds for being valid. If the check fails, the function

**[SWS\_WEthTrcv\_10054]** dIf development error detection is enabled: The function shall check the parameter ParamValues for being valid. If the check fails, the func-

**[SWS\_WEthTrcv\_00082] Definition of API function WEthTrcv\_GetVersionInfo** d

**[SWS\_WEthTrcv\_00093]** dIf development error detection is enabled: The function shall check the parameter VersionInfoPtr for being valid. If the check fails, the func-

31 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

tion shall raise the development error WETHTRCV\_E\_PARAM\_POINTER.c*()*

Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out)* VersionInfoPtr Version information of this module

shall raise the development error WETHTRCV\_E\_PARAM\_POINTER.c*()*

tion shall raise the development error WETHTRCV\_E\_PARAM\_POINTER.c*()*

*[00487\)](#page-10-11)*

abled) return E\_NOT\_OK.c*()*

disabled) return E\_NOT\_OK.c*()*

<span id="page-30-0"></span>**8.3.9 WEthTrcv\_GetVersionInfo**

*Service ID [hex]* 0x0b

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

c*()*

*Available via* WEthTrcv.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* WEthTrcv\_GetVersionInfo

)

*Syntax* void WEthTrcv\_GetVersionInfo (

*Description* Returns the version information of this module

Driver

<span id="page-31-0"></span>**8.4 Callback notifications**

<span id="page-31-1"></span>**8.5 Scheduled functions**

<span id="page-31-2"></span>**8.5.1 WEthTrcv\_MainFunction**

*Service Name* WEthTrcv\_MainFunction

*Available via* SchM\_WEthTrcv.h

*Service ID [hex]* 0x0c

*Syntax* void WEthTrcv\_MainFunction ( void )

changed.

**tion** d

c*()*

The Wireless Ethernet Transceiver Driver does not provide any callback functions.

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

**[SWS\_WEthTrcv\_00106] Definition of scheduled function WEthTrcv\_MainFunc-**

*Description* Used for polling state changes. Calls EthIf\_TrcvModeIndication when the transceiver mode

32 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

Driver

«realize»

<span id="page-32-0"></span>**8.6 Expected interfaces**

WEth\_WriteTrcvRegs

WEth\_ReadTrcvRegs

EthIf\_TrcvModeIndication

Dem\_SetEventStatus

Det\_ReportError

WEthTrcv\_Init

«derived\_generic\_interface» SchM\_Enter\_WEthTrcv

«derived\_generic\_interface» SchM\_Exit\_WEthTrcv

«optional»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

**Figure 8.2**

33 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

«realize»

«realize»

«realize»

WEthTrcv\_MainFunction

WEthTrcv\_SetChanTxParams

WEthTrcv\_SetRadioParams

WEthTrcv\_SetChanRxParams

WEthTrcv\_GetLinkState

WEthTrcv\_GetChanRxParams

WEthTrcv\_GetTransceiverMode

WEthTrcv\_SetTransceiverMode

WEthTrcv\_GetVersionInfo

In this chapter all external interfaces required from other modules are listed.

«module» WEthTrcv Driver

AUTOSAR CP R23-11

WEthTrcv\_Types

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

been read out. If the function is triggered by previous call of EthTrcv\_SetTransceiverMode it can directly be called within the trigger function.

local exclusive area.

function offered by the receiver

area.

Note: This section defines all interfaces, which are required to fulfill the core function-

**[SWS\_WEthTrcv\_00085] Definition of mandatory interfaces in module WEthTrcv**

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

EthIf\_TrcvModeIndication EthIf.h Called asynchronously when a mode change has

SchM\_Enter\_WEthTrcv SchM\_<Mip>.h Invokes the SchM\_Enter function to enter a module

SchM\_Exit\_WEthTrcv SchM\_<Mip>.h Invokes the SchM\_Exit function to exit an exclusive

WEth\_WriteTrcvRegs WEth.h Configures a transceivers registers or triggers a

This section defines all interfaces, which are required to fulfill an optional functionality

**[SWS\_WEthTrcv\_00120] Definition of optional interfaces in module WEthTrcv** d

Det\_ReportError Det.h Service to report development errors.

The Wireless Ethernet Transceiver Driver does not use configurable interfaces.

The Wireless Ethernet Transceiver Driver does not provide any Service Interface.

34 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

WEth\_ReadTrcvRegs WEth.h Reads a transceiver register

*API Function Header File Description*

*API Function Header File Description*

<span id="page-33-0"></span>**8.6.1 Mandatory interfaces**

ality of the module.

d

c*()*

c*()*

<span id="page-33-1"></span>**8.6.2 Optional interfaces**

<span id="page-33-2"></span>**8.6.3 Configurable interfaces**

<span id="page-33-3"></span>**8.7 Service Interfaces**

of the module.

Driver

The Wireless Ethernet Transceiver driver will interact with Ethernet Interface in the same way as the Ethernet Transceiver driver, see sequence diagrams in [\[8,](#page-7-10) SWS Ethernet Interface]. Note: There is no Link State Change event in Wireless Ethernet

35 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

<span id="page-34-0"></span>**9 Sequence diagrams**

Transceiver driver.

Driver

<span id="page-35-0"></span>**10 Configuration specification**

Wireless Ethernet Transceiver Driver.

<span id="page-35-1"></span>**10.1 How to read this chapter**

<span id="page-35-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-11-0) and Chapter [8.](#page-17-0)

**SWS Item [ECUC\_WEthTrcv\_10023]**

**Description** Configuration of Ethernet Transceiver Driver module

**Container Name Multiplicity Scope / Dependency**

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[WEthTrcvAntennaConfigSet](#page-48-1) 1 This container contains the antenna configurations.

[WEthTrcvRadioConfigSet](#page-41-2) 1..\* This container contains the radio configurations.

[WEthTrcvConfigSet](#page-37-2) 1 This container contains the configuration parameters and sub

[WEthTrcvGeneral](#page-50-1) 1 General configuration of Wireless Ethernet Transceiver Driver module

36 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

<span id="page-35-4"></span>containers of the AUTOSAR WEthTrcv module.

**Module Name** WEthTrcv

**Post-Build Variant Support** true

Transceiver Driver.

SWS\_BSWGeneral.

tation.c*()*

<span id="page-35-3"></span>**10.2.1 WEthTrcv**

**Included Containers**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-35-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-35-2) specifies the structure (containers) and the parameters of the module

Chapter [10.3](#page-53-0) specifies published information of the module Wireless Ethernet

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

**[SWS\_WEthTrcv\_00094]** dThe Wireless Ethernet Transceiver Driver module shall reject configurations with partition mappings, which are not supported by the implemen-

intend to leave Chapter [10.1](#page-35-1) in the specification to guarantee comprehension.

Driver

WEthTrcvDevErrorDetect: EcucBooleanParamDef defaultValue = false

WEthTrcvAntennaConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

WEthTrcvRadioConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

WEthTrcvConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

WEthTrcvVersionInfoApiMacro: EcucBooleanParamDef defaultValue = false

WEthTrcvGetTransceiverModeApi: EcucBooleanParamDef

+parameter

+parameter

+destination

+parameter

+parameter

+subContainer

WEthTrcvGetLinkStateApi: EcucBooleanParamDef

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

WEthTrcv: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

WEthTrcvGeneral: EcucParamConfContainerDef

+container

WEthTrcvMaxTrcvsSupported: EcucIntegerParamDef defaultValue = 1 max = 255 min = 0

WEthTrcvAntennaConfigSet: EcucParamConfContainerDef

+container +subContainer

WEthTrcvRadioConfigSet: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

WEthTrcvConfigSet: EcucParamConfContainerDef

+subContainer +container

WEthTrcvVersionInfoApi: EcucBooleanParamDef defaultValue = false

WEthTrcvSetTransceiverModeApi: EcucBooleanParamDef

> WEthTrcvIndex: EcucIntegerParamDef

WEthTrcvMainFunctionPeriod: EcucFloatParamDef

WEthTrcvEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.1: WEthTrcv**

37 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

min = 0 max = 255

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

+container

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1 Driver

<span id="page-37-0"></span>**10.2.2 WEthTrcvConfigSet**

**Configuration Parameters**

<span id="page-37-1"></span>**10.2.3 WEthTrcvConfig**

**Configuration Parameters**

**Value Configuration Class**

**Included Containers**

**Parent Container** [WEthTrcv](#page-35-4)

**SWS Item [ECUC\_WEthTrcv\_00016] Container Name** WEthTrcvConfigSet

**SWS Item [ECUC\_WEthTrcv\_00012]**

**SWS Item [ECUC\_WEthTrcv\_00015]**

**Type** EcucIntegerParamDef

**Description** Configuration of the individual transceiver

**Container Name** WEthTrcvConfig **Parent Container** [WEthTrcvConfigSet](#page-37-2)

**Parameter Name** WEthTrcvBusId **Parent Container** [WEthTrcvConfig](#page-37-3)

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** WEthTrcvId **Parent Container** [WEthTrcvConfig](#page-37-3)

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**SWS Item [ECUC\_WEthTrcv\_00013]**

**Description** Specifies the instance ID of the configured transceiver.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

5

38 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

**Container Name Multiplicity Scope / Dependency**

**Description** This container contains the configuration parameters and sub containers of the

**Description** Specifies the hardware id used for lower level bus interface access (e.g. MII/SPI) to the

<span id="page-37-3"></span>transceiver's hardware module. For example the MII index if MII would have been used.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-37-2"></span>AUTOSAR WEthTrcv module.

[WEthTrcvConfig](#page-37-3) 1..\* Configuration of the individual transceiver

Driver

802.11p physical layer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

partition referenced is a subset of the ECUC partitions where the Wireless Ethernet

**Description** Maps one Wireless Ethernet transceiver to zero or one ECUC partitions. The ECUC

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

transceiver driver is mapped to.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Specifies a reference to the wireless ethernet controller used for lower layer bus interface access to the transceiver.

5

39 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

4

**Link time** –

**Post-build time** –

**Description** Specifies the physical layer type of the Wireless Ethernet transceiver link.

withAuto = true

TYPE\_80211\_P

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Parent Container** [WEthTrcvConfig](#page-37-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [WEthTrcvConfig](#page-37-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** WEthTrcvCtrlRef **Parent Container** [WEthTrcvConfig](#page-37-3)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_WEthTrcv\_10025] Parameter Name** WEthTrcvConfigEcucPartitionRef

**Type** Reference to EcucPartition

**SWS Item [ECUC\_WEthTrcv\_10022]**

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_WEthTrcv\_00024] Parameter Name** WEthTrcvPhysLayerType

**Type** EcucEnumerationParamDef **Range** TRCV\_PHYS\_LAYER\_

**Pre-compile time** X All Variants

Driver

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

can be extended by vendor-specific error references.

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[WEthTrcvDemEventParameterRefs](#page-41-3) 0..1 Container for the references to DemEventParameter elements

40 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency**

**Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [WEthTrcvConfig](#page-37-3)

**SWS Item [ECUC\_WEthTrcv\_10001] Parameter Name** WEthTrcvRadioConfigSetRef

**Value Configuration Class**

**Type** Symbolic name reference to WEthCtrlConfig

**Description** Reference to a WEthTrcvRadioConfigSet.

**Type** Reference to [WEthTrcvRadioConfigSet](#page-41-2)

**Container Name Multiplicity Scope / Dependency**

Driver

WEthTrcvId: EcucIntegerParamDef

WEthTrcvBusId: EcucIntegerParamDef

WEthTrcvPhysLayerType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

WEthTrcvDemEventParameterRefs: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer +reference

WEthTrcvConfigEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.2: WEthTrcvConfig**

**[SWS\_WEthTrcv\_CONSTR\_00097]** dThe ECUC partitions referenced by WEthTrcv-ConfigEcucPartitionRef shall be a subset of the ECUC partitions referenced by WEthTr-

**[SWS\_WEthTrcv\_CONSTR\_00098]** dIf WEthEcucPartitionRef references one or more ECUC partitions, WEthTrcvConfigEcucPartitionRef shall have a multiplicity of one and

41 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

WEthTrcvRadioConfigSetRef: EcucReferenceDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

min = 0 max = 255

+parameter

+parameter

+reference

+reference

reference one of these ECUC partitions as well.c*()*

+parameter

WEthTrcv: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

WEthTrcvConfigSet: EcucParamConfContainerDef

WEthTrcvConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

cvEcucPartitionRef.c*()*

+container

Driver

AUTOSAR CP R23-11

WEthTrcvCtrlRef: EcucReferenceDef requiresSymbolicNameValue = true

WEthCtrlConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+reference

+literal

+destination

+destination

TRCV\_PHYS\_LAYER\_TYPE\_80211\_P: EcucEnumerationLiteralDef

WETHTRCV\_E\_ACCESS: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

WEthTrcvRadioConfigSet: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

<span id="page-41-3"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-41-2"></span>**Post-build time** X VARIANT-POST-BUILD

<span id="page-41-0"></span>**10.2.4 WEthTrcvDemEventParameterRefs**

**SWS Item [ECUC\_WEthTrcv\_00017]**

**SWS Item [ECUC\_WEthTrcv\_00018] Parameter Name** WETHTRCV\_E\_ACCESS

**Parent Container** [WEthTrcvDemEventParameterRefs](#page-41-3)

**Type** Symbolic name reference to DemEventParameter

**Parent Container** [WEthTrcvConfig](#page-37-3)

**Configuration Parameters**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-41-1"></span>**10.2.5 WEthTrcvRadioConfigSet**

**Parent Container** [WEthTrcv](#page-35-4)

**SWS Item [ECUC\_WEthTrcv\_10002] Container Name** WEthTrcvRadioConfigSet

**Description** This container contains the radio configurations.

**Container Name Multiplicity Scope / Dependency**

[WEthTrcvRadioConfig](#page-42-1) 1..\* Configuration of the individual radio (PHY + MAC).

42 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Included Containers**

**Container Name** WEthTrcvDemEventParameterRefs

**Description** Container for the references to DemEventParameter elements which shall be invoked

vendor-specific error references.

**Description** Reference to the DemEventParameter which shall be issued when the error "Transceiver access failed" has occurred.

Driver

<span id="page-42-0"></span>**10.2.6 WEthTrcvRadioConfig**

**Configuration Parameters**

**Range**

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_WEthTrcv\_10006] Parameter Name** WEthTrcvRadioChannelFreq **Parent Container** [WEthTrcvRadioConfig](#page-42-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Description** Specifies the frequency of the physical channel [Hz].

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_WEthTrcv\_10003] Container Name** WEthTrcvRadioConfig **Parent Container** [WEthTrcvRadioConfigSet](#page-41-2)

**SWS Item [ECUC\_WEthTrcv\_10007] Parameter Name** WEthTrcvRadioChannelBandwidth

**Type** EcucEnumerationParamDef

**SWS Item [ECUC\_WEthTrcv\_10012]**

**Parent Container** [WEthTrcvRadioConfig](#page-42-1)

**Type** EcucFloatParamDef **Range** [-100 .. 100]

**Parameter Name** WEthTrcvRadioChannelCsPowerThreshold

**Parent Container** [WEthTrcvRadioConfig](#page-42-1)

**Description** Configuration of the individual radio (PHY + MAC).

**Description** Specifies the bandwidth of the physical channel.

<span id="page-42-1"></span>BW\_10MHZ – BW\_20MHZ – BW\_40MHZ –

BW\_5MHZ –

**Link time** –

**Post-build time** –

**Description** Specifies the threshold for carrier sense (CS) power of the physical channel [dBm].

**Link time** –

**Post-build time** –

5

43 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Driver

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

44 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Parameter Name** WEthTrcvRadioId **Parent Container** [WEthTrcvRadioConfig](#page-42-1)

**SWS Item [ECUC\_WEthTrcv\_10004]**

**Description** Specifies the instance ID of the configured radio.

**Scope / Dependency** scope: local

**SWS Item [ECUC\_WEthTrcv\_10010] Parameter Name** WEthTrcvRadioChannelTxDatarate

**Parent Container** [WEthTrcvRadioConfig](#page-42-1)

**Type** EcucFloatParamDef

**Value Configuration Class**

**SWS Item [ECUC\_WEthTrcv\_10011]**

**Parent Container** [WEthTrcvRadioConfig](#page-42-1)

**Type** EcucFloatParamDef **Range** [-100 .. 100]

**Parameter Name** WEthTrcvRadioChannelMaxTxPower

**Description** Specifies the transmit power of the physical channel [dBm].

**Description** Specifies the transmit datarate of the physical channel. [bit/s]

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Driver

RadioConfigSet different modes for the respective WEthTrcvRadioConfigs are possible.

–

4

**Description** Specifies the mode of the radio within a WEthTrcvRadioConfig. Inside of a WEthTrcv

OFF – RX\_ON – RX\_TX\_ON – TX\_ON –

**Link time** –

**Post-build time** –

**Description** Specifies the antenna used for reception of packets of the physical channel.

**Link time** –

**Post-build time** –

**Description** Specifies the antenna used for transmission of packets to the physical channel.

**Link time** –

**Post-build time** –

45 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

USED\_FOR\_CHANNEL\_

SWITCHING

The WEthTrcvRadioConfigSet can be selected at runtime.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

withAuto = true

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_WEthTrcv\_10008] Parameter Name** WEthTrcvRadioChannelTxAntenna

**Parent Container** [WEthTrcvRadioConfig](#page-42-1)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_WEthTrcv\_10009] Parameter Name** WEthTrcvRadioChannelRxAntenna

**Type** Reference to [WEthTrcvAntennaConfig](#page-49-1)

**Type** Reference to [WEthTrcvAntennaConfig](#page-49-1)

**Parent Container** [WEthTrcvRadioConfig](#page-42-1)

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_WEthTrcv\_10005] Parameter Name** WEthTrcvRadioMode **Parent Container** [WEthTrcvRadioConfig](#page-42-1)

**Type** EcucEnumerationParamDef

Driver

1..\* Configuration of the individual EDCA transmit queue of a

channel.

46 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

**Included Containers**

[Config](#page-47-1)

[WEthTrcvRadioChannelTxQueue](#page-47-1)

**Container Name Multiplicity Scope / Dependency**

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

+literal

+literal

+destination

+destination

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

min = 0 max = 255

+parameter

+parameter

+parameter

+reference

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0.000032 max = 0.008160

WEthTrcvRadioChannelCsPowerThreshold: EcucFloatParamDef

> WEthTrcvRadioChannelTxQueueId: EcucIntegerParamDef

WEthTrcvRadioChannelTxQueueCwMin: EcucIntegerParamDef

WEthTrcvRadioChannelTxQueueTxOpDurationLimit: EcucFloatParamDef

**Figure 10.3: WEthTrcvRadioConfig**

47 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

min = 0

min = 0 max = 255 withAuto = true symbolicNameValue = true Driver

<span id="page-47-0"></span>**10.2.7 WEthTrcvRadioChannelTxQueueConfig**

**Container Name** WEthTrcvRadioChannelTxQueueConfig

**Description** Configuration of the individual EDCA transmit queue of a channel.

**Link time** –

**Post-build time** –

**Description** Specifies the arbitration inter frame space number (AIFSN) of the queue.

**Link time** –

**Post-build time** –

**Description** Specifies the maximum size of the contention windows (CW) of the queue.

**Link time** –

**Post-build time** –

**Description** Specifies the minimum size of the contention windows (CW) of the queue.

5

48 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

<span id="page-47-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**SWS Item [ECUC\_WEthTrcv\_10013]**

**SWS Item [ECUC\_WEthTrcv\_10015]**

**Type** EcucIntegerParamDef

**Parameter Name** WEthTrcvRadioChannelTxQueueAifsn **Parent Container** [WEthTrcvRadioChannelTxQueueConfig](#page-47-1)

**Parent Container** [WEthTrcvRadioConfig](#page-42-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Range** 0 .. 15 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 0 .. 255

**SWS Item [ECUC\_WEthTrcv\_10016]**

**Type** EcucIntegerParamDef

**Parameter Name** WEthTrcvRadioChannelTxQueueCwMin **Parent Container** [WEthTrcvRadioChannelTxQueueConfig](#page-47-1)

**SWS Item [ECUC\_WEthTrcv\_10017]**

**Type** EcucIntegerParamDef

**Parameter Name** WEthTrcvRadioChannelTxQueueCwMax **Parent Container** [WEthTrcvRadioChannelTxQueueConfig](#page-47-1)

**Configuration Parameters**

**Value Configuration Class**

Driver

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-48-1"></span>**Post-build time** –

49 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-48-0"></span>**10.2.8 WEthTrcvAntennaConfigSet**

**Parent Container** [WEthTrcv](#page-35-4)

**SWS Item [ECUC\_WEthTrcv\_10019] Container Name** WEthTrcvAntennaConfigSet

**Description** This container contains the antenna configurations.

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**SWS Item [ECUC\_WEthTrcv\_10018]**

**Type** EcucFloatParamDef **Range** [3.2E-5 .. 0.00816]

**Parameter Name** WEthTrcvRadioChannelTxQueueTxOpDurationLimit

**Description** Specifies the transmit operation duration limit of the queue in [s].

**Parent Container** [WEthTrcvRadioChannelTxQueueConfig](#page-47-1)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_WEthTrcv\_10014] Parameter Name** WEthTrcvRadioChannelTxQueueId **Parent Container** [WEthTrcvRadioChannelTxQueueConfig](#page-47-1) **Description** Specifies the ID (equals priority) of the queue.

**Type** EcucIntegerParamDef

**Value Configuration Class**

Driver

**Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-49-0"></span>**10.2.9 WEthTrcvAntennaConfig**

**SWS Item [ECUC\_WEthTrcv\_10020] Container Name** WEthTrcvAntennaConfig **Parent Container** [WEthTrcvAntennaConfigSet](#page-48-1)

**SWS Item [ECUC\_WEthTrcv\_10021] Parameter Name** WEthTrcvAntennaId **Parent Container** [WEthTrcvAntennaConfig](#page-49-1)

**Description** Configuration of the individual antenna.

**Description** Specifies the instance ID of the configured antenna.

withAuto = true

WEthTrcv: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

WEthTrcvAntennaConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

WEthTrcvAntennaConfigSet: EcucParamConfContainerDef

+container

+subContainer

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-49-1"></span>**Pre-compile time** X All Variants

WEthTrcvAntennaId: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

+parameter

**Figure 10.4: WEthTrcvAntennaConfig**

50 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

**Container Name Multiplicity Scope / Dependency**

[WEthTrcvAntennaConfig](#page-49-1) 1..\* Configuration of the individual antenna.

Driver

<span id="page-50-0"></span>**10.2.10 WEthTrcvGeneral**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [WEthTrcvGeneral](#page-50-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_WEthTrcv\_00007] Parameter Name** WEthTrcvGetTransceiverModeApi

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [WEthTrcvGeneral](#page-50-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_WEthTrcv\_00001]**

**SWS Item [ECUC\_WEthTrcv\_00003] Parameter Name** WEthTrcvDevErrorDetect **Parent Container** [WEthTrcvGeneral](#page-50-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_WEthTrcv\_00009] Parameter Name** WEthTrcvGetLinkStateApi

**Description** Enables / Disables WEthTrcv\_GetLinkState API

**Description** Enables / Disables WEthTrcv\_GetTransceiverMode API

**Description** General configuration of Wireless Ethernet Transceiver Driver module

**Description** Switches the Default Error Tracer (Det) detection and notification ON or OFF. • true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

51 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-50-1"></span>**Container Name** WEthTrcvGeneral **Parent Container** [WEthTrcv](#page-35-4)

Driver

**SWS Item [ECUC\_WEthTrcv\_00020]**

**Type** EcucIntegerParamDef

have the Id 0.

**Description** Specifies the InstanceId of this module instance. If only one instance is present it shall

**Link time** –

**Post-build time** –

**Description** Specifies the period of main function WEthTrcv\_MainFunction in seconds.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

52 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** WEthTrcvIndex **Parent Container** [WEthTrcvGeneral](#page-50-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [WEthTrcvGeneral](#page-50-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [WEthTrcvGeneral](#page-50-1)

**Type** EcucIntegerParamDef

**Description** – **Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_WEthTrcv\_00002] Parameter Name** WEthTrcvMaxTrcvsSupported

**SWS Item [ECUC\_WEthTrcv\_00032] Parameter Name** WEthTrcvMainFunctionPeriod Driver

**SWS Item [ECUC\_WEthTrcv\_00006] Parameter Name** WEthTrcvSetTransceiverModeApi

**Description** Enables / Disables WEthTrcv\_SetTransceiverMode API

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

make the modules API available in this partition. The Wireless Ethernet transceiver

driver will operate as an independent instance in each of the partitions.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Maps the Wireless Ethernet transceiver driver to zero or multiple ECUC partitions to

5

53 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

**Description** Enables / Disables version info API macro implementation

**Parent Container** [WEthTrcvGeneral](#page-50-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_WEthTrcv\_00004] Parameter Name** WEthTrcvVersionInfoApi **Parent Container** [WEthTrcvGeneral](#page-50-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_WEthTrcv\_00005] Parameter Name** WEthTrcvVersionInfoApiMacro

**Description** Enables / Disables version info API

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [WEthTrcvGeneral](#page-50-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_WEthTrcv\_10024] Parameter Name** WEthTrcvEcucPartitionRef **Parent Container** [WEthTrcvGeneral](#page-50-1)

**Type** Reference to EcucPartition

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true

**Scope / Dependency** scope: local

**Value Configuration Class**

Driver

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[SWS\_WEthTrcv\_CONSTR\_00095]** dThe module will operate as an independent instance in each of the partitions, means the called API will only target the partition it is

**[SWS\_WEthTrcv\_CONSTR\_00096]** dWEthTrcvConfig and WEthCtrlConfig of one

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

54 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

Additional module-specific published parameters are listed below if applicable.

communication channel shall all reference the same ECUC partition.c*()*

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

<span id="page-53-0"></span>**10.3 Published Information**

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

called in.c*()*

Driver

<span id="page-54-0"></span>**A Change history of AUTOSAR traceable items**

**TOSAR Release R23-11**

none

none

none

none

none

none

<span id="page-54-2"></span>**A.1.1 Added Specification Items in R23-11**

<span id="page-54-3"></span>**A.1.2 Changed Specification Items in R23-11**

<span id="page-54-4"></span>**A.1.3 Deleted Specification Items in R23-11**

<span id="page-54-5"></span>**A.1.4 Added Constraints in R23-11**

<span id="page-54-6"></span>**A.1.5 Changed Constraints in R23-11**

<span id="page-54-7"></span>**A.1.6 Deleted Constraints in R23-11**

<span id="page-54-1"></span>**A.1 Traceable item history of this document according to AU-**

55 of 55 Document ID 799: AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

Driver