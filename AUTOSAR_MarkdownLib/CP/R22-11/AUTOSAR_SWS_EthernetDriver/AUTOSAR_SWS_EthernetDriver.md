**Document Title** Specification of Ethernet Driver

**Document Change History**

• Entrency limitation • Editorial changes

handling modified

imported module list

• Buffer handling • WakeOnDataLine

defined

to published

multiple cores

Switches

1 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

EthGetCounterValuesApi

• 2500Mbit Ethernet Support

devices

• New runtime error and return code

• Support SPI interface for external

• Eth\_GeneralTypes removed from

• EthGetDropCountApi renamed to

• Details MII Read/Right for Clause 22

• Eth\_TimeStampQualType base type

• Changed Document Status from final

• Support of host controllers with

• Timestamp improvements

• Asynchronous frame transmission

• Multicast MAC address handling in

• Silent communication added • EthGetRxStatsApi added

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-29 R19-11

2018-10-31 4.4.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 430

• Minor corrections and adaptions

• Quality of Service (QoS) suppor • Ethernet statistics counter access

• Eth\_ControllerInit functionality merged into Eth\_Init API

• Change from Synchronous to

• Introduction of periodic call to Eth\_SetControllerMode

• Support of VLANs (Virtual Local

• Introduction of Eth\_GeneralTypes.h

• Support of API deviation for asynchronous implementation

EthIf\_ProvideTxBuffer and

• Removed chapter(s) on change

• Configurable MAC address based

• Detection of lost Ethernet frames • Buffer handling enhancement

• Description of buffer behaviour in Eth\_SetControllerMode extended

to Default Error Tracer • IRQ handler API removed

Asynchronous API • gPTP Timestamp Support • Enhanced Production Errors

Handling Registers

Area Networks) • Editorial changes

• Changes in API of

documentation

filtering

EthIf\_SetPhysAddr • Editorial changes

• Development Error Tracer renamed

• Changed Access to Statistic Frame

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

2 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

• Enhanced development error

• Further post-build configurable

• Improved description of 'XxxCtrlIdx'

• 'Instance ID' removed from Version Info (concerns Eth\_GetVersionInfo

• Additional development error in Eth\_GetVersionInfo API

controller access

parameters

semantics

API)

Administration • Initial Release

3 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

detection for active controller before

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-8-0) 9

[2 Acronyms and Abbreviations](#page-10-0) 11

[3 Related documentation](#page-11-0) 12

[4 Constraints and assumptions](#page-13-0) 14

[5 Dependencies to other modules](#page-14-0) 15

[6 Requirements Tracing](#page-15-0) 16

[7 Functional specification](#page-17-0) 18

[8 API specification](#page-34-0) 35

5 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

[8.1 Imported types](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.2 Type definitions](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.2.1 Eth\\_ConfigType](#page-34-3) . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.2.2 Eth\\_ModeType](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.2.3 Eth\\_StateType](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.2.4 Eth\\_FrameType](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.2.5 Eth\\_DataType](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.2.6 Eth\\_BufIdxType](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.2.7 Eth\\_RxStatusType](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.2.8 Eth\\_FilterActionType](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . 38 [8.2.9 Eth\\_TimeStampQualType](#page-37-2) . . . . . . . . . . . . . . . . . . . . 38

[7.1 Ethernet BSW stack](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.1 Switch](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.2 External MAC](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.1.3 Indexing scheme](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.1.4 Requirements](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.1.5 Buffer handling](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.1.6 Configuration description](#page-28-0) . . . . . . . . . . . . . . . . . . . . 29 [7.2 Error Classification](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.2.1 Development Errors](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . 30 [7.2.2 Runtime Errors](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.2.3 Transient Faults](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.2.4 Production Errors](#page-29-3) . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.2.5 Extended Production Errors](#page-29-4) . . . . . . . . . . . . . . . . . . . 30

[4.1 Limitations](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 Applicability to car domains](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14

[5.1 Driver Services](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[3.1 Input documents](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [3.2 Related standards and norms](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . 12 [3.3 Related specification](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

**Contents**

[8.2.10 Eth\\_TimeStampType](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . 39 [8.2.11 Eth\\_TimeIntDiffType](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . 39 [8.2.12 Eth\\_RateRatioType](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . 40 [8.2.13 Eth\\_MacVlanType](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.2.14 Eth\\_CounterType](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.2.15 Eth\\_RxStatsType](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.2.16 Eth\\_TxStatsType](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.2.17 Eth\\_TxErrorCounterValuesType](#page-44-1) . . . . . . . . . . . . . . . . 45 [8.2.18 Eth\\_SpiStatusType](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . 46 [8.3 Function definitions](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.3.1 Eth\\_Init](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.3.2 Eth\\_SetControllerMode](#page-48-0) . . . . . . . . . . . . . . . . . . . . . 49 [8.3.3 Eth\\_GetControllerMode](#page-49-0) . . . . . . . . . . . . . . . . . . . . . 50 [8.3.4 Eth\\_GetPhysAddr](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . 51 [8.3.5 Eth\\_SetPhysAddr](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.3.6 Eth\\_UpdatePhysAddrFilter](#page-52-0) . . . . . . . . . . . . . . . . . . . 53 [8.3.7 Eth\\_WriteMii](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.3.8 Eth\\_ReadMii](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [8.3.9 Eth\\_GetCounterValues](#page-55-0) . . . . . . . . . . . . . . . . . . . . . 56 [8.3.10 Eth\\_GetRxStats](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . 57 [8.3.11 Eth\\_GetTxStats](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . 58 [8.3.12 Eth\\_GetTxErrorCounterValues](#page-58-0) . . . . . . . . . . . . . . . . . 59 [8.3.13 Eth\\_GetSpiStatus](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . 60 [8.3.14 Eth\\_GetCurrentTime](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . 61 [8.3.15 Eth\\_EnableEgressTimeStamp](#page-61-0) . . . . . . . . . . . . . . . . . 62 [8.3.16 Eth\\_GetEgressTimeStamp](#page-62-0) . . . . . . . . . . . . . . . . . . . 63 [8.3.17 Eth\\_GetIngressTimeStamp](#page-63-0) . . . . . . . . . . . . . . . . . . . 64 [8.3.18 Eth\\_ProvideTxBuffer](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . 65 [8.3.19 Eth\\_Transmit](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [8.3.20 Eth\\_Receive](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [8.3.21 Eth\\_TxConfirmation](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . 68 [8.3.22 Eth\\_GetVersionInfo](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . 69 [8.4 Callback notifications](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [8.5 Scheduled functions](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [8.5.1 Eth\\_MainFunction](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . 70 [8.6 Expected interfaces](#page-69-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [8.6.1 Mandatory Interfaces](#page-69-3) . . . . . . . . . . . . . . . . . . . . . . 70 [8.6.2 Optional Interfaces](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . 71 [8.6.3 Configurable interfaces](#page-71-0) . . . . . . . . . . . . . . . . . . . . . 72

[9 Sequence diagrams](#page-72-0) 73

[10 Configuration specification](#page-73-0) 74

6 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

[10.1 How to read this chapter](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [10.2 Containers and configuration parameters](#page-73-2) . . . . . . . . . . . . . . . . . 74 [10.2.1 Eth](#page-73-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [10.2.2 EthConfigSet](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 75

[10.2.3 EthCtrlConfig](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [10.2.4 EthCtrlConfigEgress](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . 82 [10.2.4.1 EthCtrlConfigEgressFifo - OBSOLETE](#page-83-0) . . . . . . . . 84 [10.2.4.2 EthCtrlConfigEgressQueue - DRAFT](#page-85-0) . . . . . . . . . 86

[10.2.4.3 EthCtrlConfigEgressQueueTransmissionSelection -](#page-87-0)

[10.2.4.5 EthCtrlConfigScheduler](#page-91-0) . . . . . . . . . . . . . . . . 92 [10.2.4.6 EthCtrlConfigSchedulerPredecessor](#page-91-1) . . . . . . . . . 92 [10.2.4.7 EthCtrlConfigShaper](#page-92-0) . . . . . . . . . . . . . . . . . . 93 [10.2.5 EthCtrlConfigIngress](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . 94 [10.2.5.1 EthCtrlConfigIngressFifo - OBSOLETE](#page-94-0) . . . . . . . . 95 [10.2.5.2 EthCtrlConfigIngressQueue - DRAFT](#page-96-0) . . . . . . . . . 97 [10.2.6 EthCtrlConfigSpiConfiguration](#page-98-0) . . . . . . . . . . . . . . . . . 99 [10.2.7 EthDemEventParameterRefs](#page-105-0) . . . . . . . . . . . . . . . . . . 106 [10.2.8 EthGeneral](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [10.2.8.1 EthCtrlOffloading](#page-114-0) . . . . . . . . . . . . . . . . . . . . 115

[10.2.4.4 EthCtrlConfigEgressQueueTransmissionSelection](#page-88-0)

[10.3 Published Information](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 116

[A Not applicable requirements](#page-116-0) 117

7 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

[DRAFT](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . . 88

[CBSConfig - DRAFT](#page-88-0) . . . . . . . . . . . . . . . . . . 89

**Known Limitations**

version check will extend the chapter.

Currently, chapter [5](#page-14-0) does not describe the versions of dependent modules. Thus, a

8 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

<span id="page-8-0"></span>**1 Introduction and functional overview**

Basic Software module Ethernet Driver.

This indicates the main task of the Ethernet Driver:

This specification specifies the functionality, API and the configuration of the AUTOSAR

In the AUTOSAR Layered Software Architecture, the Ethernet Driver belongs to the Microcontroller Abstraction Layer, or more precisely, to the Communication Drivers.

Provide to the upper layer (Ethernet Interface) a hardware independent interface comprising multiple equal controllers. This interface shall be uniform for all controllers. Thus, the upper layer (Ethernet Interface) may access the underlying bus system in a uniform manner. The interface provides functionality for initialization, configuration and data transmission. The configuration of the Ethernet Driver however is bus specific,

A single Ethernet Driver module supports only one type of controller hardware, but several controllers of the same type. Additionally, the Ethernet Driver has to be able to be interoperable with the Switch Driver, if it is in a managed mode. In this case, a special treatment of the Ethernet frame might be necessary to fit a specific interpretation by a Switch device afterwards. The Ethernet Driver's prefix requires a unique namespace. The Ethernet Interface can access different controller types using different Ethernet Drivers using this prefix. The decision which driver to use to access a

Figure [1.1](#page-9-0) depicts the lower part of the Ethernet stack. One Ethernet Interface ac-

9 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

since it takes into account the specific features of the communication controller.

particular controller is a configuration parameter of the Ethernet Interface.

cesses several controllers using one or several Ethernet Drivers.

<span id="page-9-0"></span>**Figure 1.1: Ethernet stack module overview**

**Note:** The Ethernet Driver is specified in a way that allows for object code delivery of the code module, following the "one-fits-all" principle, i.e. the entire configuration of the Ethernet Interface can be carried out without modifying any source code. Thus, the configuration of the Ethernet Driver can be carried out largely without detailed knowl-

10 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

edge of the Ethernet Driver software.

provided by Ethernet controllers to access Ethernet

"10BASE-T1x MACPHY Serial interface"

"Automotive Ethernet Sleep/Wake-Up"

<span id="page-10-0"></span>**2 Acronyms and Abbreviations**

Abbreviation / Acronym: Description: EC Ethernet controller

Driver module that are not included in the *AUTOSAR glossary* [\[1\]](#page-11-3).

ISR Interrupt Service Routine

MCG Module Configuration Generator

TCP Transmission Control Protocol UDP User Datagram Protocol

Eth Ethernet Driver (AUTOSAR BSW module) EthIf Ethernet Interface (AUTOSAR BSW module)

OA TC06 OPEN ALLIANCE Technical Committee 6

OA TC10 [\[2\]](#page-11-4) OPEN ALLIANCE Technical Committee 10

PLCA Physical Layer Collision Avoidance - Media acces

11 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

EthTrcv Ethernet Transceiver Driver (AUTOSAR BSW module)

MACPHY Ethernet controller and PHY integrated in one module

MII Media Independent Interface (standardized Interface

transceivers)

The glossary below includes acronyms and abbreviations relevant to the Ethernet

<span id="page-11-0"></span>**3 Related documentation**

<span id="page-11-1"></span>**3.1 Input documents**

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_BSWGeneral

<span id="page-11-6"></span>[4] Specification of Ethernet Interface

AUTOSAR\_SWS\_EthernetInterface

<span id="page-11-8"></span>[6] Specification of Ethernet Switch Driver AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-11-9"></span>[7] General Requirements on SPAL AUTOSAR\_SRS\_SPALGeneral

AUTOSAR\_SRS\_Ethernet

[20] IEEE 802.3-2015

[22] IETF RFC 2819

[24] IEEE 802.3cg-2019

<span id="page-11-12"></span>[10] Specification of Default Error Tracer

AUTOSAR\_SWS\_DefaultErrorTracer

<span id="page-11-2"></span>**3.2 Related standards and norms**

[21] IEC 7498-1 The Basic Model, IEC Norm, 1994

[23] IEEE Standard 802.1AS - 30 of March 2011

http://standards.ieee.org/getieee802/download/802.1AS-2011.pdf

http://www.opensig.org/Automotive-Ethernet-Specifications/

[25] OPEN ALLIANCE 10BASE-T1S MACPHY Serial interface (Sep 2020),

12 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

<span id="page-11-10"></span>[8] Specification of ECU State Manager AUTOSAR\_SWS\_ECUStateManager

<span id="page-11-11"></span>[9] Requirements on Ethernet Support in AUTOSAR

<span id="page-11-7"></span>[5] Specification of Ethernet Transceiver Driver AUTOSAR\_SWS\_EthernetTransceiverDriver

<span id="page-11-4"></span>[2] OPEN Sleep/Wake-up Specification for Automotive Ethernet <http://www.opensig.org/Automotive-Ethernet-Specifications/>

<span id="page-11-5"></span>[3] General Specification of Basic Software Modules

<span id="page-11-3"></span>[1] Glossary

<span id="page-12-0"></span>**3.3 Related specification**

quired specification for Ethernet Driver.

*General*, [\[3\]](#page-11-5), which is also valid for Ethernet Driver.

AUTOSAR provides a General Specification on Basic Software modules *SWS BSW*

Thus, the specification SWS BSW General shall be considered as additional and re-

13 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

<span id="page-13-0"></span>**4 Constraints and assumptions**

It is not possible to transmit data which exceeds the available buffer size of the used controller. Longer data has to be transmitted using the Internet Protocol (IP) or Trans-

Depending on the Ethernet hardware, it may become necessary that implementations deviate from API specifications in respect to the asynchronous/synchronous behaviour.

The Ethernet BSW stack is intended to be used wherever high data rates are required but no hard real-time is required. Of course, it can also be used for less-demanding

14 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

<span id="page-13-1"></span>**4.1 Limitations**

mission Control Protocol (TCP).

use cases, i.e. for low data rates.

<span id="page-13-2"></span>**4.2 Applicability to car domains**

<span id="page-14-0"></span>**5 Dependencies to other modules**

• Ethernet Transceiver Driver (EthTrcv see [\[5\]](#page-11-7))

components but requires their preceding initialization.

not use any service of other drivers.c*[\(SRS\\_BSW\\_00005\)](#page-15-1)*

• Ethernet Switch Driver (EthSwt, see [\[6\]](#page-11-8))

Modules used by the Ethernet Driver module:

Dependencies to other Modules:

<span id="page-14-1"></span>**5.1 Driver Services**

**Note:** Not in case of MACPHY

port driver.c*[\(SRS\\_BSW\\_00377\)](#page-15-2)*

partly specified in *SWS ECUStateManager* [\[8\]](#page-11-10).

net module.

*[\(SRS\\_BSW\\_00005\)](#page-15-1)*

Modules that use Ethernet Driver module:

• Ethernet Interface (EthIf, see [\[4\]](#page-11-6))

This chapter lists the modules interacting with the Ethernet Driver module.

• BSW Scheduler mechanisms for data consistency and main function handling.

• On certain systems the controller might share resources with other components (e.g. the MCU, Port), and may depend on their configuration. If those resources are within scope of the other modules (e.g. PLL configuration, memory mapping, etc.) the Ethernet Driver module does not take care of configuring those

<span id="page-14-2"></span>**[SWS\_Eth\_00282]**{DRAFT} dIf the Ethernet controller is on-chip, the Eth module shall

<span id="page-14-5"></span>**[SWS\_Eth\_00283]**{DRAFT} dThe function Eth\_Init shall initialize all on-chip hardware resources that are used by the Ethernet controller. The only exception to this is the digital I/O pin configuration (of pins used by Ethernet controller), which is done by the

<span id="page-14-3"></span>**[SWS\_Eth\_00284]**{DRAFT} dThe Mcu module (SPAL see *SPAL General*[\[7\]](#page-11-9)) shall configure register settings that are "shared" with other modules.c*[\(SRS\\_BSW\\_00005\)](#page-15-1)*

**Implementation hint:** The Mcu module shall be initialized before initializing the Ether-

<span id="page-14-4"></span>**[SWS\_Eth\_00285]**{DRAFT} dIf an off-chip Ethernet controller is used (i.e. MACPHY), the Ethernet controller module shall use services of other MCAL drivers (e.g. SPI).c

**Implementation hint:** If the Ethernet driver module uses services of other MCAL drivers (e.g. SPI), it must be ensured that these drivers are up and running before initializing the Ethernet module. The sequence of initialization of different drivers is

15 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

[\[SWS\\_Eth\\_00282\]](#page-14-2) [\[SWS\\_Eth\\_00284\]](#page-14-3)

[\[SWS\\_Eth\\_00248\]](#page-58-1) [\[SWS\\_Eth\\_00252\]](#page-58-2)

[\[SWS\\_Eth\\_00249\]](#page-58-3) [\[SWS\\_Eth\\_00250\]](#page-58-4) [\[SWS\\_Eth\\_00253\]](#page-59-2) [\[SWS\\_Eth\\_00254\]](#page-59-3) [\[SWS\\_Eth\\_00293\]](#page-59-4) [\[SWS\\_Eth\\_00294\]](#page-59-5)

[\[SWS\\_Eth\\_00249\]](#page-58-3) [\[SWS\\_Eth\\_00250\]](#page-58-4) [\[SWS\\_Eth\\_00253\]](#page-59-2) [\[SWS\\_Eth\\_00254\]](#page-59-3) [\[SWS\\_Eth\\_00293\]](#page-59-4) [\[SWS\\_Eth\\_00294\]](#page-59-5)

[\[SWS\\_Eth\\_00248\]](#page-58-1) [\[SWS\\_Eth\\_00252\]](#page-58-2)

[\[SWS\\_Eth\\_91012\]](#page-59-7) [\[SWS\\_Eth\\_91013\]](#page-45-1)

[\[SWS\\_Eth\\_00026\]](#page-34-4) [\[SWS\\_Eth\\_00226\]](#page-55-1) [\[SWS\\_Eth\\_00233\]](#page-56-1) [\[SWS\\_Eth\\_91002\]](#page-41-1) [\[SWS\\_Eth\\_91003\]](#page-44-2) [\[SWS\\_Eth\\_91004\]](#page-44-3) [\[SWS\\_Eth\\_91005\]](#page-57-1) [\[SWS\\_Eth\\_91006\]](#page-58-6)

[\[SWS\\_Eth\\_00263\]](#page-23-0) [\[SWS\\_Eth\\_00264\]](#page-24-0) [\[SWS\\_Eth\\_00265\]](#page-25-0) [\[SWS\\_Eth\\_00266\]](#page-25-1) [\[SWS\\_Eth\\_00267\]](#page-26-0) [\[SWS\\_Eth\\_00268\]](#page-26-1) [\[SWS\\_Eth\\_00269\]](#page-26-2) [\[SWS\\_Eth\\_00270\]](#page-26-3) [\[SWS\\_Eth\\_00271\]](#page-27-0) [\[SWS\\_Eth\\_00272\]](#page-27-1) [\[SWS\\_Eth\\_00279\]](#page-55-2) [\[SWS\\_Eth\\_00287\]](#page-54-1) [\[SWS\\_Eth\\_00288\]](#page-54-2) [\[SWS\\_Eth\\_00289\]](#page-54-3) [\[SWS\\_Eth\\_00290\]](#page-55-3) [\[SWS\\_Eth\\_00291\]](#page-55-4) [\[SWS\\_Eth\\_00295\]](#page-60-1) [\[SWS\\_Eth\\_00297\]](#page-24-1) [\[SWS\\_Eth\\_00298\]](#page-24-2) [\[SWS\\_Eth\\_00299\]](#page-23-1) [\[SWS\\_Eth\\_00302\]](#page-24-3) [\[SWS\\_Eth\\_00303\]](#page-24-4) [\[SWS\\_Eth\\_00304\]](#page-24-5) [\[SWS\\_Eth\\_00305\]](#page-25-2)

[\[SWS\\_Eth\\_00285\]](#page-14-4)

[\[SWS\\_Eth\\_00292\]](#page-59-1)

[\[SWS\\_Eth\\_00296\]](#page-73-4)

[\[SWS\\_Eth\\_00283\]](#page-14-5)

[\[SWS\\_Eth\\_00292\]](#page-59-1)

[\[SWS\\_Eth\\_91001\]](#page-39-2)

<span id="page-15-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[9\]](#page-11-11) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

hardware in a separate initialization function

parameters for validity

Layer (MCAL) may not have hard coded horizontal interfaces

be able to initialize variables and

Basic Software shall support a tool based configuration

Modules shall check passed API

Modules shall not return specific development error codes via the

return a module specific types

initialized shall be configurable

<span id="page-15-5"></span>**[SRS\_Eth\_00121]** Configuration of forwarding rules [\[SWS\\_Eth\\_91001\]](#page-39-2)

provide statistic counter values

provide 10BASE-T1S support

provide VLAN support

<span id="page-15-12"></span>**[SRS\_Eth\_00053]** SWS shall specify configuration [\[SWS\\_Eth\\_00251\]](#page-58-5) [\[SWS\\_Eth\\_00255\]](#page-59-6)

16 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

<span id="page-15-1"></span>**[SRS\_BSW\_00005]** Modules of the µC Abstraction

<span id="page-15-8"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall

<span id="page-15-13"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR

<span id="page-15-10"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-15-11"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

API

<span id="page-15-2"></span>**[SRS\_BSW\_00377]** A Basic Software Module can

<span id="page-15-9"></span>**[SRS\_BSW\_00416]** The sequence of modules to be

<span id="page-15-7"></span>**[SRS\_Eth\_00120]** Hardware access via MII and/or SPI

<span id="page-15-6"></span>**[SRS\_Eth\_00072]** The Ethernet Interface shall

<span id="page-15-4"></span>**[SRS\_Eth\_00127]** The Ethernet Driver shall

<span id="page-15-3"></span>**[SRS\_Eth\_00146]** The Ethernet Driver shall

[\[SWS\\_Eth\\_00306\]](#page-25-3) [\[SWS\\_Eth\\_00307\]](#page-26-4) [\[SWS\\_Eth\\_00308\]](#page-26-5) [\[SWS\\_Eth\\_00309\]](#page-26-6) [\[SWS\\_Eth\\_00310\]](#page-27-2) [\[SWS\\_Eth\\_00311\]](#page-27-3)

[\[SWS\\_Eth\\_00287\]](#page-54-1) [\[SWS\\_Eth\\_00288\]](#page-54-2) [\[SWS\\_Eth\\_00290\]](#page-55-3) [\[SWS\\_Eth\\_00291\]](#page-55-4) [\[SWS\\_Eth\\_00295\]](#page-60-1) [\[SWS\\_Eth\\_91012\]](#page-59-7)

[\[SWS\\_Eth\\_00273\]](#page-53-1) [\[SWS\\_Eth\\_00274\]](#page-55-5) [\[SWS\\_Eth\\_00278\]](#page-53-2) [\[SWS\\_Eth\\_00279\]](#page-55-2) [\[SWS\\_Eth\\_00288\]](#page-54-2) [\[SWS\\_Eth\\_00289\]](#page-54-3) [\[SWS\\_Eth\\_00290\]](#page-55-3) [\[SWS\\_Eth\\_00291\]](#page-55-4)

[\[SWS\\_Eth\\_CONSTR\\_00002\]](#page-23-2) [\[SWS\\_Eth\\_CONSTR\\_00003\]](#page-23-3)

[\[SWS\\_Eth\\_91013\]](#page-45-1)

17 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**Requirement Description Satisfied by**

<span id="page-16-0"></span>**[SRS\_Eth\_00147]** The Ethernet Driver shall

<span id="page-16-1"></span>**[SRS\_Eth\_00148]** The Ethernet Driver shall

support SPI

support MII

<span id="page-17-0"></span>**7 Functional specification**

As part of the AUTOSAR Layered Software Architecture according to Figure [7.1,](#page-17-3) the Ethernet BSW modules also form a layered software stack. Figure [7.1](#page-17-3) depicts the basic structure of this Ethernet BSW stack. The Ethernet Interface module accesses several controllers using the Ethernet Driver layer, which can be made up of several

<span id="page-17-3"></span>**Figure 7.1: Basic Structure of the Ethernet BSW stack**

Furthermore a Switch device might be connected to a dedicated controller index of an Ethernet Driver. This scenario leads to additional interaction between the Switch Driver and the Ethernet Driver (Figure [7.2\)](#page-18-1). The Ethernet Driver ask the Switch Driver for a special treatment to ensure that the current Ethernet frame could be managed in the

18 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

<span id="page-17-1"></span>**7.1 Ethernet BSW stack**

Ethernet Drivers modules.

<span id="page-17-2"></span>**7.1.1 Switch**

Switch later on.

<span id="page-18-1"></span>**Figure 7.2: HW/SW basic structure including Switch device**

In case of MACPHY (external mac controller) the data and management are done via

19 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

<span id="page-18-0"></span>**7.1.2 External MAC**

the SPI module (Figure [7.3\)](#page-19-1).

<span id="page-19-1"></span>**Figure 7.3: External MAC Controller**

Users of the Ethernet Driver identify controller resources using an indexing scheme as

20 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

<span id="page-19-0"></span>**7.1.3 Indexing scheme**

depicted in Figure [7.4.](#page-20-1)

<span id="page-20-1"></span>**Figure 7.4: Ethernet Driver indexing scheme**

**[SWS\_Eth\_00003]** dThe Ethernet Driver is using a zero-based index to abstract the access for upper software layers. The parameter EthCtrlIdx [\[ECUC\\_Eth\\_00007\]](#page-76-0) within

**[SWS\_Eth\_00004]** dA buffer index (BufIdx) indentifies an Ethernet buffer processed by Ethernet Driver API functions. Each controller's buffers are identified by buffer indexes 0 to (n-1) where n is the number of buffers processed by the corresponding controller. Buffer indexes are valid within a tuple <CtrlIdx, BufIdx> only. A BufIdx uniquely identi-

This chapter lists requirements that shall be fulfilled by Ethernet Driver module imple-

The Ethernet Driver module environment comprises all modules which are calling in-

**[SWS\_Eth\_00005]** dThe Ethernet Driver module shall support pre-compile time, link

**[SWS\_Eth\_00006]** dThe header file Eth.h shall include a software and specification

21 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

configuration corresponds to parameter CtrlIdx used in the API.c*()*

fies the buffer used for an Ethernet Driver.c*()*

terfaces of the Ethernet Driver module.

time and post-build time configuration.c*()*

<span id="page-20-0"></span>**7.1.4 Requirements**

mentations.

version number.c*()*

**[SWS\_Eth\_00007]** dThe Ethernet Driver module shall perform a consistency check between code files and header files based on pre-process-checking the version numbers

**[SWS\_Eth\_00008]** dIn case development error detection is enabled for the Ethernet Driver module: The Ethernet Driver module shall check API parameters for validity and

**[SWS\_Eth\_00011]** dNone of the Ethernet Driver module header files shall define global

**[SWS\_Eth\_00218]** dThe Ethernet Driver shall ensure that the base addresses of all reception and transmission buffers fulfill the memory alignment requirements for all

**[SWS\_Eth\_00216]** dFor transmissions the Ethernet Controller shall enable hardware capabilities for the calculation of protocol checksums (offloading) according to the fol-

In all other cases, the Ethernet Controller shall not manipulate the checksum fields.c*()*

**[SWS\_Eth\_00217]** dFor reception the Ethernet Controller shall enable hardware capabilities to discard frames with mismatching protocol checksums (offloading) according

In all other cases, the Ethernet Controller shall not consider the protocol checksum

**[SWS\_Eth\_00176]** dThe Global Time interfaces shall be used to access the time syn-

**[SWS\_Eth\_00243]** dEthernet SW Driver shall call EthIf\_TxConfirmation with Result set to E\_OK to indicate a successful transmission; either from the Interrupt routine (in interrupt mode) or from the Eth\_TxConfirmation routine in polling mode (if the notification

22 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

a) for IPv4 frames if EthCtrlEnableOffloadChecksumIPv4 is set to TRUE

c) for TCP frames if EthCtrlEnableOffloadChecksumTCP is set to TRUE

d) for UDP frames if EthCtrlEnableOffloadChecksumUDP is set to TRUE.

a) for IPv4 frames if EthCtrlEnableOffloadChecksumIPv4 is set to TRUE

c) for TCP frames if EthCtrlEnableOffloadChecksumTCP is set to TRUE

d) for UDP frames if EthCtrlEnableOffloadChecksumUDP is set to TRUE.

chronization functionalities (see document [23]).c*()*

b) for ICMP frames if EthCtrlEnableOffloadChecksumICMP is set to TRUE

b) for ICMP frames if EthCtrlEnableOffloadChecksumICMP is set to TRUE

DET API functions are specified in *SWS Default Error Tracer* [\[10\]](#page-11-12).

AUTOSAR data types of the respective platform.c*()*

of related code files and header files.c*()*

report detected errors to the DET.c*()*

variables.c*()*

lowing list:

to the following list:

has been enabled).c*()*

fields.c*()*

**[SWS\_Eth\_00256]** dEthernet SW Driver shall call EthIf\_TxConfirmation with Result set

The call to EthIf\_TxConfirmation with Result set to E\_NOT\_OK shall allow the upper layer to implement a simple locking scheme. It can rely on the fact that every time Eth\_

**[SWS\_Eth\_00244]** dEthernet SW Driver shall call EthIf\_RxIndication to indicate a successful reception either from the Interrupt routine (in interrupt mode) or from the Eth\_

shall be used to to inform the Switch Driver about a required special treatment for Switch management purpose (see document *AUTOSAR\_SWS\_EthernetInterface*

It is possible to use an optional software buffer handling mechanism. Buffer handling by software is needed in case no hardware feature is available that ensures a fair traffic scheduling. Fair traffic scheduling is needed to avoid uncontrolled postponement of

The optional SW buffer handling is based on the so-called Credit Based Shaper algorithm (CBS). A CBS algorithm distributes Ethernet frames into dedicated SW queues

The CBS algorithm uses credits given in Bytes in order to ensure a fair distribution of

The SW buffer (SW Buffer Pools) and physical memory on PHY level (HW queue) used normally are expanded with the CBS on basis of so-called SW queue. A transmission

• Call of *Eth\_ProvideTxBuffer()* will reserve a SW buffer pool of the SW buffer, store the given priority, return a pointer to the particular SW buffer pool and the unique

• The upper layer will copy the transmission data to the given SW buffer pool

23 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

Transmit is called, EthIf\_TxConfirmation will be called afterwards.

**[SWS\_Eth\_00247]** dThe Switch Driver management API's:

Receive routine in polling mode (please refer to [\[SWS\\_Eth\\_00096\]](#page-67-1)).c*()*

to E\_NOT\_OK if the transmission failed.c*()*

• EthSwt\_EthRxProcessFrame(),

• EthSwt\_EthTxPrepareFrame(),

• EthSwt\_EthRxFinishedIndication(),

• EthSwt\_EthTxAdaptBufferLength(),

• EthSwt\_EthTxProcessFrame() and

• EthSwt\_EthTxFinishedIndication()

messages due to (too) strict priority handling.

transmission chances among the different SW queues.

procedure consider at least the following points:

buffer index of this SW buffer pool.

[\[4\]](#page-11-6)).c*()*

<span id="page-22-0"></span>**7.1.5 Buffer handling**

based on their priority.

• After data to transmit has been copied to the given SW buffer pool, the upper layer will call *Eth\_Transmit()* with the according buffer index. The Ethernet driver will add the given buffer index to the SW queue according to the provided priority,

• SW queue are handled according to the CBS algorithm. If an element of the SW queue is rated to be transmitted by the CBS, the SW buffer pool which corresponds to the buffer index (given by the element of the SW queue) is copied to the HW queue. The SW buffer pool is released and available for further transmission

The CBS, its elements and the different API calls involved are depicted in the following

**Figure 7.5**

<span id="page-23-0"></span>**[SWS\_Eth\_00263]** dIf the configuration parameter EthCtrlConfigSwBufferHandling is set to TRUE, then the optional SW buffer handling shall be enabled.c*[\(SRS\\_Eth\\_00146\)](#page-15-3)*

**Note:** If buffer handling is supported by hardware, it is recommended to deactivate the

<span id="page-23-1"></span>**[SWS\_Eth\_00299]**{OBSOLETE} dIf the configuration parameter EthCtrlConfigSw BufferHandling is set to TRUE, then one SW FIFO shall be available per configured

<span id="page-23-2"></span>**[SWS\_Eth\_CONSTR\_00002]**{DRAFT} dIf the configuration parameter EthCtrlConfigSwBufferHandling is set to TRUE, then one SW queue per configured EthCtrlCon-

<span id="page-23-3"></span>**[SWS\_Eth\_CONSTR\_00003]**{DRAFT} dIf the configuration parameter EthCtrlConfigSwBufferHandling is set to TRUE, then at least two egress queues (via EthCtrlCon-

24 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

software buffer handling by setting EthCtrlConfigSwBufferHandling to FALSE.

EthCtrlConfigEgressFifo.c*[\(SRS\\_Eth\\_00146\)](#page-15-3)*

figEgressQueue shall be available.c*[\(SRS\\_Eth\\_00146\)](#page-15-3)*

figEgressQueue) shall be configured.c*[\(SRS\\_Eth\\_00146\)](#page-15-3)*

which was previously given within the call of *Eth\_ProvideTxBuffer()*

requests.

graphic:

**Note:** Each SW queue configuration is derived from exactly one given EthCtrlConfigE-

<span id="page-24-2"></span>**[SWS\_Eth\_00298]**{OBSOLETE} dIf the configuration parameter EthCtrlConfigSw BufferHandling is set to TRUE, then each SW FIFO shall handle frames according to the configured priorities given by EthCtrlConfigEgressFifoPriorityAssignment aggregated by the according EthCtrlConfigEgressFifo. If no EthCtrlConfigEgressFifoPriorityAssignment is configured, then any priority shall be handled by this SW FIFO.c

<span id="page-24-3"></span>**[SWS\_Eth\_00302]**{DRAFT} dIf the configuration parameter EthCtrlConfigSwBuffer Handling is set to TRUE, then each SW queue shall handle frames according to the configured priorities given by EthCtrlConfigEgressQueuePriorityAssignment aggregated by the according EthCtrlConfigEgressQueue. If no EthCtrlConfigEgressQueue PriorityAssignment is configured, then any priority shall be handled by this SW queue.c

**Note:** It is recommended to assign exactly one priority per EthCtrlConfigEgressQueue

<span id="page-24-0"></span>**[SWS\_Eth\_00264]**{OBSOLETE} dIf the config parameter EthCtrlConfigSwBufferHandling is set to TRUE, then each SW FIFO shall have the total amount of elements given by EthCtrlConfigEgressFifoBufTotal ( [\[ECUC\\_Eth\\_00050\]](#page-84-0)). Each element shall be of

<span id="page-24-4"></span>**[SWS\_Eth\_00303]**{DRAFT} dIf the configuration parameter EthCtrlConfigSwBuffer Handling is set to TRUE, then each SW queue shall have the total amount of elements given by EthCtrlConfigEgressQueueBufTotal (see t.b.d.). Each element shall be

**Note:** SW queues have to store the buffer index which was reserved in a previous call

<span id="page-24-1"></span>**[SWS\_Eth\_00297]**{OBSOLETE} dIf the config parameter EthCtrlConfigSwBufferHandling is set to TRUE, then a SW buffer shall be provided with a size according to all configured EthCtrlConfigEgressFifo's. The size of each EthCtrlConfigEgressFifo shall be calculated in bytes by considering the following formula: size of one EthCtrlConfigEgressFifo = EthCtrlConfigEgressFifoBufTotal \* EthCtrlConfigEgressFifoBufLenByte.c

<span id="page-24-5"></span>**[SWS\_Eth\_00304]**{DRAFT} dIf the config parameter EthCtrlConfigSwBufferHandling is set to TRUE, then a SW buffer shall be provided with a size according to all configured EthCtrlConfigEgressQueue's. The size of each EthCtrlConfigEgressQueue shall be calculated in bytes by considering the following formula: size of one EthCtrlConfigEgressQueue = EthCtrlConfigEgressQueueBufTotal \* EthCtrlConfigEgressQueue-

**Note:** Along with the SW buffer, the Ethernet driver has to handle the mapping between the given priority (provided by *Eth\_ProvideTxBuffer*) and the according buffer index of

25 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

to support the performance of a software shaping algorithm.

type Eth\_BufIdxType.c*[\(SRS\\_Eth\\_00146\)](#page-15-3)*

of type Eth\_BufIdxType.c*[\(SRS\\_Eth\\_00146\)](#page-15-3)*

of *Eth\_ProvideTxBuffer()*.

*[\(SRS\\_Eth\\_00146\)](#page-15-3)*

BufLenByte.c*[\(SRS\\_Eth\\_00146\)](#page-15-3)*

the reserved SW puffer pool.

gressFifo.

*[\(SRS\\_Eth\\_00146\)](#page-15-3)*

*[\(SRS\\_Eth\\_00146\)](#page-15-3)*

<span id="page-25-0"></span>**[SWS\_Eth\_00265]**{OBSOLETE} dAll SW FIFOs shall follow the criteria listed here:

• The SW FIFOs shall support independent configuration regardless of any settings

• The SW queue shall support independent configuration regardless of any settings

**Note:** Regarding last bulletin point, it is recommended to use different settings of EthCtrlConfigEgressQueueCreditBasedShaperIdleSlope and EthCtrlConfigEgressQueue-CreditBasedShaperSendSlope per SW queue. Those two configuration parameters

<span id="page-25-1"></span>**[SWS\_Eth\_00266]**{OBSOLETE} dSW FIFOs shall be iterated and their credits account

• Credits are only accumulated for SW FIFOs which have at least one message queued inside them. Empty SW FIFOs do not accumulate credits and their credits

• Iterate through all SW FIFOs, starting at the highest priority SW FIFO and descending, and add the amount of credits accumulated since the last *Eth\_MainFunction()* call. The amount of credits accumulated is given by EthCtrl-

• If a SW FIFO reaches EthCtrlConfigShaperMaxCredit then the credit accumula-

tion shall stop at that point and the next SW FIFO in the row is handled.

<span id="page-25-3"></span>**[SWS\_Eth\_00306]**{DRAFT} dSW queue shall be iterated and their credits account be

• Credits are only accumulated for SW queues which have at least one message queued inside them. Empty SW queues do not accumulate credits and their

• Iterate through all SW queues, starting at the highest priority SW queue and descending, and add the amount of credits accumulated since the last *Eth\_MainFunction()* call. The amount of credits accumulated is given by EthCtrl-

26 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

can be used to freely configure the output rate of the SW queue as demanded.

• Each SW FIFO shall be filled and read out according to FIFO principles.

<span id="page-25-2"></span>**[SWS\_Eth\_00305]**{DRAFT} dAll SW queues shall follow the criteria listed here:

• Each SW queue shall be filled and read out according to FIFO principles.

on the rest of SW FIFOs.

on the rest of SW queue.

be updated in the following way and order:

counter shall be set to 0.

ConfigShaperIdleSlope.

updated in the following way and order:

credits counter shall be set to 0.

ConfigEgressQueueCreditBasedShaperIdleSlope.

c*[\(SRS\\_Eth\\_00146\)](#page-15-3)*

c*[\(SRS\\_Eth\\_00146\)](#page-15-3)*

c*[\(SRS\\_Eth\\_00146\)](#page-15-3)*

• If a SW queue reaches EthCtrlConfigQueueCreditBasedShaperMaxCredit then the credit accumulation shall stop at that point and the next SW queue in the row

<span id="page-26-0"></span>**[SWS\_Eth\_00267]** dIf Eth\_ProvideTxBuffer() is called and EthCtrlConfigSwBufferHandling is set to TRUE, a tuple of BuffIdx pointer to the SW buffer pool (which is returned) and priority (provided by argument of the current function call) shall be stored.c*[\(SRS\\_-](#page-15-3)*

<span id="page-26-1"></span>**[SWS\_Eth\_00268]**{OBSOLETE} dWhen *Eth\_Transmit()* is called and EthCrtlConfigSwBufferHandling is set to TRUE, the given BuffIdx pointer shall be assigned to the SW FIFO with the EthCtrlConfigEgressFifoPriorityAssignment which matches the priority given previously by the previous Eth\_ProvideTxBuffer() call (see

<span id="page-26-4"></span>**[SWS\_Eth\_00307]**{DRAFT} dWhen *Eth\_Transmit()* is called and EthCtrlConfigSwBufferHandling is set to TRUE, the given BuffIdx pointer shall be assigned to the SW queue with the EthCtrlConfigEgressQueuePriorityAssignment which matches the priority given previously by the previous Eth\_ProvideTxBuffer() call (see

<span id="page-26-2"></span>**[SWS\_Eth\_00269]**{OBSOLETE} dUpon calling *Eth\_Transmit()*, messages from the SW FIFOs shall be moved to the HW FIFO as described in [\[SWS\\_Eth\\_00271\]](#page-27-0).c*[\(SRS\\_-](#page-15-3)*

<span id="page-26-5"></span>**[SWS\_Eth\_00308]**{DRAFT} dUpon calling *Eth\_Transmit()*, messages from the SW queue shall be moved to the HW queue as described in [\[SWS\\_Eth\\_00310\]](#page-27-2).c*[\(SRS\\_-](#page-15-3)*

<span id="page-26-3"></span>**[SWS\_Eth\_00270]**{OBSOLETE} dIn the context of *Eth\_MainFunction()*, the following

• All SW FIFOs shall be iterated and their credits account updated as specified in

• All SW FIFOs shall be iterated and checked for messages which are ready for

• For each SW FIFO iterated, transmission shall be attempeted as specified in

<span id="page-26-6"></span>**[SWS\_Eth\_00309]**{DRAFT} dIn the context of *Eth\_MainFunction()*, the following ac-

27 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

• All SW queue shall be iterated and their credits account updated as specified in

is handled.

[\[SWS\\_Eth\\_00267\]](#page-26-0)).c*[\(SRS\\_Eth\\_00146\)](#page-15-3)*

[\[SWS\\_Eth\\_00267\]](#page-26-0)).c*[\(SRS\\_Eth\\_00146\)](#page-15-3)*

actions shall be executed in the given order:

tions shall be executed in the given order:

[\[SWS\\_Eth\\_00266\]](#page-25-1).

[\[SWS\\_Eth\\_00271\]](#page-27-0).

[\[SWS\\_Eth\\_00306\]](#page-25-3).

transmission.

c*[\(SRS\\_Eth\\_00146\)](#page-15-3)*

c*[\(SRS\\_Eth\\_00146\)](#page-15-3)*

*[Eth\\_00146\)](#page-15-3)*

*[Eth\\_00146\)](#page-15-3)*

*[Eth\\_00146\)](#page-15-3)*

• All SW queue shall be iterated and checked for messages which are ready for

• For each SW queue iterated, transmission shall be attempeted as specified in

<span id="page-27-0"></span>**[SWS\_Eth\_00271]**{OBSOLETE} dMessages queued inside SW FIFOs shall be moved

• Loop through each SW FIFO, starting at the highest priority in descending order.

• Move the first message inside a SW FIFO whose credit account is at least Eth

• If EthTrcvPhysLayerPLCAMaxBurstCount is set to 0 then only one message is moved to the HW FIFO and the iteration to the next SW FIFOs is stopped.

• Reduce the SW FIFOs credits based on its EthCtrlConfigShaperSendSlope con-

• If EthTrcvPhysLayerPLCAMaxBurstCount is higher than 0 then proceed on top

<span id="page-27-2"></span>**[SWS\_Eth\_00310]**{DRAFT} dMessages queued inside SW queue shall be moved to

• Loop through each SW queue, starting at the highest priority in descending order.

• Move the first message inside a SW queue whose credit account is at least Eth

• If EthTrcvPhysLayerPLCAMaxBurstCount is set to 0 then only one message is moved to the HW queue and the iteration to the next SW queue is stopped.

• Reduce the SW FIFOs credits based on its EthCtrlConfigEgressQueueCredit-

• If EthTrcvPhysLayerPLCAMaxBurstCount is higher than 0 then proceed on top

<span id="page-27-1"></span>**[SWS\_Eth\_00272]**{OBSOLETE} dIf EthTrcvPhysLayerPLCAMaxBurstCount is higher than 0, as many messages as EthTrcvPhysLayerPLCAMaxBurstCount indicates shall be moved additionally to the HW FIFO. The selection of each message shall be based

<span id="page-27-3"></span>**[SWS\_Eth\_00311]**{DRAFT} dIf EthTrcvPhysLayerPLCAMaxBurstCount is higher than 0, as many messages as EthTrcvPhysLayerPLCAMaxBurstCount indicates shall be

28 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

CtrlConfigEgressQueueCreditBasedShaperMinCredit to the HW queue.

transmission.

c*[\(SRS\\_Eth\\_00146\)](#page-15-3)*

figuration.

c*[\(SRS\\_Eth\\_00146\)](#page-15-3)*

c*[\(SRS\\_Eth\\_00146\)](#page-15-3)*

[\[SWS\\_Eth\\_00310\]](#page-27-2).

to the HW FIFO in the following way and order:

as specified in [\[SWS\\_Eth\\_00272\]](#page-27-1).

the HW queue in the following way and order:

BasedShaperSendSlope configuration.

on the requirements in [\[SWS\\_Eth\\_00271\]](#page-27-0).c*[\(SRS\\_Eth\\_00146\)](#page-15-3)*

as specified in [\[SWS\\_Eth\\_00311\]](#page-27-3).

CtrlConfigShaperMinCredit to the HW FIFO.

moved additionally to the HW queue. The selection of each message shall be based

**[SWS\_Eth\_00012]** dThe Ethernet Driver module shall provide an XML file that contains the data, which is required for the SW identification (it shall contain the vendor identification, module ID and software version information), configuration and integration process. This file should describe vendor specific configuration parameters as well

**[SWS\_Eth\_00125]** dThe MCG shall read the ECU configuration description of the Ethernet Driver module(s). Ethernet Driver related configuration data is contained in the

**[SWS\_Eth\_00126]** dThe MCG shall ensure the consistency of the generated configu-

**[SWS\_Eth\_00013]** dThe configuration of the Ethernet Driver module shall be calculated at ECU configuration time. None of the communication parameters shall be cal-

**[SWS\_Eth\_00014]** dThe start address of post-build time configuration data shall be

An assignment of those configuration classes to configuration parameters can be found

A detailed description of all Ethernet Driver related configuration parameters can be

Section 7.2 "Error Handling" of the document *"General Specification of Basic Software Modules"* [\[3\]](#page-11-5), describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

29 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Note:* For more details regarding the intialization please refer to section [8.3.1.](#page-47-0)

on the requirements in [\[SWS\\_Eth\\_00310\]](#page-27-2).c*[\(SRS\\_Eth\\_00146\)](#page-15-3)*

as it should contain recommended configuration parameter values.c*()*

Ethernet Driver module configuration description.c*()*

<span id="page-28-0"></span>**7.1.6 Configuration description**

ration data.c*()*

in chapter [10.](#page-73-0)

BSW modules.

culated at runtime.c*()*

passed during module initialization.c*()*

found in chapter [10](#page-73-0) of this document.

<span id="page-28-1"></span>**7.2 Error Classification**

the respective subsections below.

<span id="page-29-0"></span>**7.2.1 Development Errors**

*Type of error Related error code Error value* Invalid controller index ETH\_E\_INV\_CTRL\_IDX 0x01 Eth module or controller was not initialized ETH\_E\_UNINIT 0x02 Invalid pointer in parameter list ETH\_E\_PARAM\_POINTER 0x03 Invalid parameter ETH\_E\_INV\_PARAM 0x04 Invalid mode ETH\_E\_INV\_MODE 0x05

*Type of error Related error code Error value*

Extended production errors are handled as events of the Diagnostic Event Manager. The event IDs are defined in the following tables, while the actual values are assigned externally by the configuration of the Diagnostic Event Manager, and are included in

30 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

ETH\_E\_COMMUNICATION 0x06

**[SWS\_Eth\_00016]** d

<span id="page-29-1"></span>**7.2.2 Runtime Errors**

<span id="page-29-2"></span>**7.2.3 Transient Faults**

There are no transient faults.

<span id="page-29-3"></span>**7.2.4 Production Errors**

the module via Dem.h.

There are no production errors.

<span id="page-29-4"></span>**7.2.5 Extended Production Errors**

Failure or incorrect communication with the

**[SWS\_Eth\_91014]** d

Ethernet Controller

c*()*

c*()*

Controller fails the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_

Controller succeds the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREPASSED to DEM.

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED

successfully initialized the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREPASSED to DEM.

PREFAILED to DEM.

Fail When access to the Ethernet

Pass When access to the Ethernet

Fail When lost frames are detected the

Pass When Ethernet Controller is

to DEM.

to DEM.

**[SWS\_Eth\_00173]** d

**[SWS\_Eth\_00174]** d

**[SWS\_Eth\_00219]** d

Detection Criteria:

Detection Criteria:

c*()*

c*()*

Error Name: ETH\_E\_ACCESS

Secondary Parameters: None. Time Required: None. Monitor Frequency None.

Secondary Parameters: None. Time Required: None. Monitor Frequency None.

Error Name: ETH\_E\_CRC Short Description: CRC Failure

Short Description: Ethernet Controller Access Failure.

Error Name: ETH\_E\_RX\_FRAMES\_LOST Short Description: Ethernet Frames Lost.

Long Description: Monitors the loss of Ethernet frames during reception.

Long Description: Monitors invalid Ethernet frames during reception.

Detection Criteria: Fail When invalid frames are detected the

5

31 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

Long Description: Monitors the access to the Ethernet Controller.

successfully initialized the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREPASSED to DEM.

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED

successfully initialized the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREPASSED to DEM.

successfully initialized the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREPASSED to DEM.

4

Secondary Parameters: None. Time Required: None. Monitor Frequency None.

Secondary Parameters: None. Time Required: None.

Monitor Frequency None.

Secondary Parameters: None. Time Required: None. Monitor Frequency None.

Error Name: ETH\_E\_OVERSIZEFRAME Short Description: Frame Size Overflow

Long Description: Monitors oversize Ethernet frames during reception.

**[SWS\_Eth\_00221]** d

Detection Criteria:

Error Name: ETH\_E\_UNDERSIZEFRAME Short Description: Frame Size Underflow

Long Description: Monitors undersize Ethernet frames during reception.

c*()*

c*()*

c*()*

**[SWS\_Eth\_00220]** d

Detection Criteria:

Pass When Ethernet Controller is

Fail When invalid frames are detected the

Fail When invalid frames are detected the

Pass When Ethernet Controller is

32 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

to DEM.

Pass When Ethernet Controller is

to DEM.

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED

successfully initialized the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREPASSED to DEM.

successfully initialized the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREPASSED to DEM.

Fail When invalid frames are detected the

Fail When frame collisions are detected the

Pass When Ethernet Controller is

to DEM.

to DEM.

Pass When Ethernet Controller is

to DEM.

**[SWS\_Eth\_00222]** d

**[SWS\_Eth\_00223]** d

**[SWS\_Eth\_00224]** d

Detection Criteria:

Detection Criteria:

c*()*

c*()*

Error Name: ETH\_E\_ALIGNMENT Short Description: Frame Alignment Error Long Description: Monitors alignment errors.

Secondary Parameters: None. Time Required: None. Monitor Frequency None.

Secondary Parameters: None. Time Required: None. Monitor Frequency None.

Error Name: ETH\_E\_SINGLECOLLISION Short Description: Single Frame Collision

Error Name: ETH\_E\_MULTIPLECOLLISION Short Description: Multiple Frame Collision

Long Description: Monitors Ethernet multiple frame collision.

Detection Criteria: Fail When fram collisions are detected the

5

33 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

Long Description: Monitors Ethernet single frame collision.

successfully initialized the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREPASSED to DEM.

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED

successfully initialized the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREPASSED to DEM.

4

34 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

Secondary Parameters: None. Time Required: None. Monitor Frequency None.

Secondary Parameters: None. Time Required: None. Monitor Frequency None.

Error Name: ETH\_E\_LATECOLLISION Short Description: Late Frame Collision

Long Description: Monitors Ethernet late frame collision.

c*()*

c*()*

**[SWS\_Eth\_00225]** d

Detection Criteria:

Pass When Ethernet Controller is

Fail When frame collisions are detected the

Pass When Ethernet Controller is

to DEM.

<span id="page-34-0"></span>**8 API specification**

This chapter lists all types included from the following modules:

Rte\_Dem\_Type.h Dem\_EventStatusType

Spi.h Spi\_ChannelType Spi.h Spi\_DataBufferType Spi.h Spi\_NumberOfDataType Spi.h Spi\_SequenceType

Spi.h Spi\_StatusType

Std\_Types.h Std\_VersionInfoType

*Module Header File Imported Type* ComStack\_Types ComStack\_Types.h BufReq\_ReturnType Dem Rte\_Dem\_Type.h Dem\_EventIdType

Icu Icu.h Icu\_ChannelType

Std Std\_Types.h Std\_ReturnType

*Description* Implementation specific structure of the post build configuration

35 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

<span id="page-34-1"></span>**8.1 Imported types**

<span id="page-34-4"></span>**[SWS\_Eth\_00026]** d

c*[\(SRS\\_Eth\\_00127\)](#page-15-4)*

<span id="page-34-2"></span>**8.2 Type definitions**

<span id="page-34-5"></span>*Name* Eth\_ConfigType *Kind* Structure

<span id="page-34-3"></span>**8.2.1 Eth\_ConfigType**

*Available via* Eth.h

c*()*

**[SWS\_Eth\_00156]** d

Spi

and set its corresponding hardware to a low-power sleep mode and initiate a sleep process, if the Ethernet hardware provides such a feature. E.g. request a sleep on data line for OA TC10 compatible Ethernet

and set its corresponding hardware to a

note, this is only used in EthIf to support silent communicaton (see COMM\_SILENT\_ COMMUNICATION). In silent communication all transmission requests are rejected

set its corresponding Ethernet hardware to a power-on mode and request an wake-up on the network, if the Ethernet hardware provides a wake-up feature. E.g. wake-up on data line for OA TC10 compatible Ethernet

<span id="page-35-2"></span>ETH\_MODE\_DOWN 0x00 disable the Ethernet Rx/Tx communication

ETH\_MODE\_ACTIVE 0x01 enable the Ethernet Rx/Tx communication

EthSwt, EthTrcv) to enable and disable, respectively, the Ethernet communcation channel and set the corresponding hardware (e.g. Ethernet controller, Ethernet Switch port, Ethernet transceiver) to a low-power sleep and power on mode, respectively. The type also supports to transfer a wake-up request from the services layer (ComM) to the communication drivers (EthTrcv). This could be used e.g. for Ethernet hardware that has the capability to wake-up and sleep on data line

*Description* This is an generic type and used in the layers of the Ethernet communication stack (e.g. EthIf, Eth,

*Range* ETH\_STATE\_UNINIT 0x00 Driver is not yet configured

ETH\_STATE\_INIT 0x01 Driver is configured

36 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Description* Status supervision used for Development Error Detection. The state shall be available for

hardware

hardware

power-on mode

0x02 enable the Ethernet Rx/Tx communication,

0x03 disable the Tx communication path. Please

<span id="page-35-0"></span>**8.2.2 Eth\_ModeType**

*Name* Eth\_ModeType *Kind* Enumeration

> ETH\_MODE\_ACTIVE\_ WITH\_WAKEUP\_ REQUEST

ETH\_MODE\_ACTIVE\_TX\_

OFFLINE

(see OA TC10)

debugging.

*Available via* Eth\_GeneralTypes.h

<span id="page-35-1"></span>**8.2.3 Eth\_StateType**

**[SWS\_Eth\_00159]** d

*Name* Eth\_StateType *Kind* Enumeration

*Available via* Eth\_GeneralTypes.h

**[SWS\_Eth\_91011]** d

*Range*

c*()*

c*()*

<span id="page-36-0"></span>**8.2.4 Eth\_FrameType**

<span id="page-36-5"></span>*Name* Eth\_FrameType

*Available via* Eth\_GeneralTypes.h

*Description* This type defines the Ethernet frame type used in the Ethernet frame header

<span id="page-36-4"></span>*Basetype Variation* uint16 8 or 16 bit CPU uint32 32 bit CPU

uint8 8, 16 or 32 bit CPU

*Description* This type defines the Ethernet data type used for data transmission. Its definition depends on the

37 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**[SWS\_Eth\_00160]** d

*Kind* Type *Derived from* uint16

<span id="page-36-1"></span>**8.2.5 Eth\_DataType**

**[SWS\_Eth\_00161]** d

*Kind* Type

<span id="page-36-2"></span>**8.2.6 Eth\_BufIdxType**

*Name* Eth\_BufIdxType

*Available via* Eth\_GeneralTypes.h

*Description* Ethernet buffer identifier type.

**[SWS\_Eth\_00175]** d

*Kind* Type *Derived from* uint32

*Derived from*

c*()*

c*()*

*Name* Eth\_DataType

*Available via* Eth\_GeneralTypes.h

<span id="page-36-3"></span>used CPU.

c*()*

<span id="page-37-5"></span>ETH\_RECEIVED 0x00 Ethernet frame has been received, no further

ETH\_NOT\_RECEIVED 0x01 Ethernet frame has not been received, no

ETH\_ADD\_TO\_FILTER 0x00 add the MAC address to the filter, meaning

allow reception

layer

<span id="page-37-3"></span>0x01 remove the MAC address from the filter,

meaning reception is blocked in the lower

*Description* Used as out parameter in Eth\_Receive() indicates whether a frame has been received and if so,

*Description* The Enumeration Type Eth\_FilterActionType describes the action to be taklen for the MAC address

<span id="page-37-4"></span>ETH\_VALID 0 – ETH\_INVALID 1 –

ETH\_UNCERTAIN 2 –

shall discard the time stamp.

*Description* Depending on the HW, quality information regarding the evaluated time stamp might be supported.

38 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

If not supported, the value shall be always Valid. For Uncertain and Invalid values, the upper layer

whether more frames are available or frames got lost.

frames available

further frames available

0x02 Ethernet frame has been received, more frames are available

<span id="page-37-0"></span>**8.2.7 Eth\_RxStatusType**

*Name* Eth\_RxStatusType *Kind* Enumeration

*Available via* Eth\_GeneralTypes.h

<span id="page-37-1"></span>**8.2.8 Eth\_FilterActionType**

*Name* Eth\_FilterActionType *Kind* Enumeration

*Available via* Eth\_GeneralTypes.h

<span id="page-37-2"></span>**8.2.9 Eth\_TimeStampQualType**

*Name* Eth\_TimeStampQualType

*Available via* Eth\_GeneralTypes.h

*Kind* Enumeration

**[SWS\_Eth\_00177]** d

**[SWS\_Eth\_00163]** d

ETH\_RECEIVED\_MORE\_ DATA\_AVAILABLE

ETH\_REMOVE\_FROM\_

given in \*PhysAddrPtr.

FILTER

**[SWS\_Eth\_00162]** d

*Range*

c*()*

*Range*

c*()*

*Range*

c*()*

<span id="page-38-0"></span>**8.2.10 Eth\_TimeStampType**

*Name* Eth\_TimeStampType

*Available via* Eth\_GeneralTypes.h

<span id="page-38-1"></span>**8.2.11 Eth\_TimeIntDiffType**

*Name* Eth\_TimeIntDiffType

*Available via* Eth\_GeneralTypes.h

<span id="page-38-3"></span>diff

sign

*Kind* Structure

**[SWS\_Eth\_00179]** d

*Elements*

c*()*

<span id="page-38-2"></span>nanoseconds

seconds

secondsHi

*Type* uint32

*Type* uint32

*Type* uint16

FFFF] Bit 30 and 31 reserved, default: 0

*Type* [Eth\\_TimeStampType](#page-38-2) *Comment* time difference

*Comment* Positive (True) / negative (False) time

39 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Type* boolean

*Description* Variables of this type are used to express time differences.

*Comment* Nanoseconds part of the time

*Comment* 32 bit LSB of the 48 bits Seconds part of the time

*Comment* 16 bit MSB of the 48 bits Seconds part of the time

0 to 999999999ns [0x3B9A C9FF] invalid value in nanoseconds: [0x3B9A CA00] to [0x3FFF

*Description* Variables of this type are used for expressing time stamps including relative time and absolute

0 to 281474976710655s == 3257812230d [0xFFFF FFFF FFFF]

calendar time. The absolute time starts at 1970-01-01.

**[SWS\_Eth\_00178]** d

*Elements*

c*()*

*Kind* Structure

<span id="page-39-0"></span>**8.2.12 Eth\_RateRatioType**

*Kind* Structure

*Name* Eth\_RateRatioType

*Available via* Eth\_GeneralTypes.h

<span id="page-39-1"></span>**8.2.13 Eth\_MacVlanType**

*Kind* Structure

*Name* Eth\_MacVlanType

*Available via* Eth\_GeneralTypes.h

c*[\(SRS\\_Eth\\_00121,](#page-15-5) [SRS\\_Eth\\_00072\)](#page-15-6)*

MacAddr

VlanId

SwitchPort

<span id="page-39-2"></span>**[SWS\_Eth\_91001]** d

*Elements*

IngressTimeStampDelta

OriginTimeStampDelta

*Description* Variables of this type are used to express frequency ratios.

*Type* Array of uint8

*Comment* Specifies the VLAN address 0..65535

*Description* This type is used to read out addresses from the address resolution logic (ARL) table of the switch.

40 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Size* 6

*Type* uint16

*Type* uint32

*Type* [Eth\\_TimeIntDiffType](#page-38-3)

*Type* [Eth\\_TimeIntDiffType](#page-38-3)

*Comment* IngressTimeStampSync2 - IngressTimeStampSync1

*Comment* OriginTimeStampSync2[FUP2] - OriginTimeStampSync1[FUP1]

*Comment* Specifies the MAC address [0..255,0..255,0..255,0..255,0..255,0..255]

*Comment* Specifies the ports of the switch as bit mask (0x00000001->Port0,

typedef struct { uint8 MacAddr[6U]; uint16 VlanId; uint32 SwitchPort; } Eth\_MacVlanType; In case of Macaddr contains a Multicast Address MacVlanType.SwitchPort shall be handled as Bitmask, each bit represents a Switch Port, Bit 0 represents EthSwichtPortIdx = 0 , Bit 1 represents EthSwichtPortIdx = 1 and so on. In case of Macaddr contains not a Multicast Address MacVlanType.SwitchPort shall be handled as a value representing the EthSwitchPortIdx.

0x80000001->Port31+Port0)

**[SWS\_Eth\_00180]** d

*Elements*

c*()*

<span id="page-40-0"></span>**8.2.14 Eth\_CounterType**

*Kind* Structure

*Name* Eth\_CounterType

<span id="page-40-1"></span>DropPktBufOverrun

DropPktCrc

UndersizePkt

OversizePkt

AlgnmtErr

SqeTestErr

DiscInbdPkt

ErrInbdPkt

DiscOtbdPkt

ErrOtbdPkt

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Comment* dropped packets due to buffer overrun

*Comment* dropped packets due to CRC errors

*Comment* number of undersize packets which were less than 64 octets long

well formed. (see IETF RFC 1757)

*Comment* number of oversize packets which are longer than 1518 octets

well formed. (see IETF RFC 1757)

*Comment* number of alignment errors, i.e. packets which are received and are

*Comment* SQE test error according to IETF RFC1643 dot3StatsSQETestErrors

*Comment* The number of inbound packets which were chosen to be discarded

*Comment* The number of outbound packets which were chosen to be discarded

RFC 2233 ifInDiscards)

*Comment* total number of erroneous inbound packets

*Comment* total number of erroneous outbound packets 5

41 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

(excluding framing bits, but including FCS octets) and were otherwise

(excluding framing bits, but including FCS octets) and were otherwise

not an integral number of octets in length and do not pass the CRC.

even though no errors had been detected to prevent their being deliverable to a higher-layer protocol. One possible reason for discarding such a packet could be to free up buffer space. (see IETF

even though no errors had been detected to prevent their being transmitted. One possible reason for discarding such a packet could be to free up buffer space. (see IETF RFC 2233 ifOutDiscards)

**[SWS\_Eth\_91007]** d

*Elements*

4

Transmissions)

*Comment* hardware dependent counter value

*Comment* hardware dependent counter value

*Comment* hardware dependent counter value

*Comment* hardware dependent counter value

5

42 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Comment* Single collision frames: A count of successfully transmitted frames on

*Comment* Multiple collision frames: A count of successfully transmitted frames on

*Comment* Number of deferred transmission: A count of frames for which the first

*Comment* Number of late collisions: The number of times that a collision is

a particular interface for which transmission is inhibited by exactly one collision. (see IETF RFC1643 dot3StatsSingleCollisionFrames)

a particular interface for which transmission is inhibited by more than one collision. (see IETF RFC1643 dot3StatsMultipleCollisionFrames)

transmission attempt on a particular interface is delayed because the

detected on a particular interface later than 512 bit-times into the transmission of a packet. (see IETF RFC1643 dot3StatsLateCollisions)

medium is busy. (see IETF RFC1643 dot3StatsDeferred

SnglCollPkt

MultCollPkt

DfrdPkt

LatCollPkt

HwDepCtr0

HwDepCtr1

HwDepCtr2

HwDepCtr3

*Description* Statistic counter for diagnostics.

*Available via* Eth\_GeneralTypes.h

<span id="page-41-0"></span>**8.2.15 Eth\_RxStatsType**

*Kind* Structure

*Name* Eth\_RxStatsType

*Elements* RxStatsDropEvents

<span id="page-41-1"></span>**[SWS\_Eth\_91002]** d

c*()*

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

<span id="page-41-2"></span>*Type* uint32

4

RxStatsOctets

RxStatsPkts

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

RxStatsBroadcastPkts

RxStatsMulticastPkts

RxStatsCrcAlignErrors

RxStatsUndersizePkts

RxStatsOversizePkts

RxStatsFragments

RxStatsJabbers

etherStatsDropEvents.

*Comment* The total number of events in which packets were dropped by the

*Comment* The total number of octets of data (including those in bad packets)

*Comment* The total number of packets (including bad packets, broadcast

*Comment* The total number of good packets received that were directed to the

*Comment* The total number of good packets received that were directed to a

*Comment* The total number of packets received that had a length of bertween 64

*Comment* The total number of packets received that were less than 64 octets

*Comment* The total number of packets received that were longer than 1518

*Comment* The total number of packets received that were less than 64 octets in

StatsUndersizePkts.

StatsOversizePkts

Fragments.

5

43 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

IETF RFC 2819 MIB etherStatsCRCAlignErrors

2819 MIB etherStatsPkts

BroadcastPkts

MulticastPkts.

probe due to lack of resources. Also described in IETF RFC 2819 MIB

received on the network (excluding framing bits but including FCS octets). Also described in IETF RFC 2819 MIB etherStatsOctets.

packets, and multicast packets) received. Also described in IETF RFC

broadcast address. Also described in IETF RFC 2819 MIB etherStats

multicast address. Also described in IETF RFC 2819 MIB etherStats

and 1518 octets that had either a bad Frame Check Sequence (FCS) with an integral number of octets (FCS Error) or a bad FCS with a non-integral number of octets (Alignment Error). Also described in

long (excluding framing bits, but including FCS octets) and were otherwise well formed. Also described in IETF RFC 2819 MIB ether

octets (excluding framing bits, but including FCS octets) and were otherwise well formed. Also described in IETF RFC 2819 MIB ether

length (excluding framing bits but including FCS octets) and had either a bad Frame Check Sequence (FCS) with an integral number of octets (FCS Error) or a bad FCS with a non-integral number of octets (Alignment Error). Also described in IETF RFC 2819 MIB etherStats

4

Pkts64Octets

RxStatsCollisions

RxStatsPkts64Octets

*Type* uint32

*Type* uint32

RxStatsPkts65to127Octets *Type* uint32

RxStatsPkts128to255Octets *Type* uint32

RxStatsPkts256to511Octets *Type* uint32

RxStatsPkts512to1023Octets *Type* uint32

RxStatsPkts1024to1518Octets *Type* uint32

*Type* uint32

RxUnicastFrames

*Description* Statistic counter for diagnostics.

*Available via* Eth\_GeneralTypes.h

c*[\(SRS\\_Eth\\_00127\)](#page-15-4)*

MIB etherStatsJabbers.

*Comment* The total number of packets received that were longer than 1518

*Comment* The best estimate of the total number of collisions on this Ethernet

*Comment* The total number of packets (including bad packets) received that were

*Comment* The total number of packets (including bad packets) received that were

*Comment* The total number of packets (including bad packets) received that were

*Comment* The total number of packets (including bad packets) received that were

*Comment* The total number of packets (including bad packets) received that were

2819 MIB etherStatsPkts512to1023Octets

*Comment* The total number of packets (including bad packets) received that were

2819 MIB etherStatsPkts1024to1518Octets

*Comment* The number of subnetwork-unicast packets delivered to a higher-layer

44 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

2819 MIB etherStatsPkts256to511Octets

2819 MIB etherStatsPkts128to255Octets

2819 MIB etherStatsPkts65to127Octets

octets, and had either a bad Frame Check Sequence (FCS) with an integral number of octets (FCS Error) or a bad FCS with a non-integral number of octets (Alignment Error). Also described in IETF RFC 2819

segment. Also described in IETF RFC 2819 MIB etherStatsCollisions

64 octets in length. Also described in IETF RFC 2819 MIB etherStats

between 65 and 127 octets in length. Also described in IETF RFC

between 128 and 255 octets in length. Also described in IETF RFC

between 256 and 511 octets in length. Also described in IETF RFC

between 512 and 1023 octets in length. Also described in IETF RFC

between 1024 and 1518 octets in length. Also described in IETF RFC

protocol. Also described in IETF RFC1213 MIB ifInUcastPkts

<span id="page-44-0"></span>**8.2.16 Eth\_TxStatsType**

*Name* Eth\_TxStatsType *Kind* Structure

<span id="page-44-4"></span>TxNumberOfOctets

TxNUcastPkts

TxUniCastPkts

*Description* Statistic counter for diagnostics.

<span id="page-44-1"></span>**8.2.17 Eth\_TxErrorCounterValuesType**

*Name* Eth\_TxErrorCounterValuesType

TxDroppedNoErrorPkts

TxDroppedErrorPkts

TxDeferredTrans

*Type* uint32

*Type* uint32

*Type* uint32

*Available via* Eth\_GeneralTypes.h

c*[\(SRS\\_Eth\\_00127\)](#page-15-4)*

<span id="page-44-3"></span>**[SWS\_Eth\_91004]** d

*Elements*

*Kind* Structure

*Type* uint32

*Type* uint32

*Type* uint32

*Comment* The total number of octets transmitted out of the interface, including

*Comment* The total number of packets that higher-level protocols requested be

*Comment* The total number of packets that higher-level protocols requested be

*Comment* The number of outbound packets which were chosen to be discarded

*Comment* transmitted because of errors. Also described in IETF RFC1213 MIB if

<span id="page-44-5"></span>even though no errors had been detected to prevent their being transmitted. One possible reason for discarding such a packet could be to free up buffer space. Also described in IETF RFC1213 MIB ifOut

UcastPkts.

Discards

OutErrors

5

45 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

framing characters. Also described in IETF RFC1213 MIB ifOutOctets.

transmitted to a subnetwork-unicast address, including those that were discarded or not sent. Also described in IETF RFC1213 MIB ifOut

transmitted to a non-unicast (i.e., a subnetwork-broadcast or subnetwork-multicast) address, including those that were discarded or not sent. Also described in IETF RFC1213 MIB ifOutNUcastPkts

<span id="page-44-2"></span>**[SWS\_Eth\_91003]** d

*Elements*

4

TxSingleCollision

TxMultipleCollision

TxLateCollision

TxExcessiveCollison

*Description* Statistic counters for diagnostics.

*Available via* Eth\_GeneralTypes.h

<span id="page-45-0"></span>**8.2.18 Eth\_SpiStatusType**

<span id="page-45-1"></span>**[SWS\_Eth\_91013]**{DRAFT} d

*Elements* SpiStatusRegister

*Kind* Structure

*Name* Eth\_SpiStatusType (draft)

c*[\(SRS\\_Eth\\_00127\)](#page-15-4)*

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

DeferredTransmissions

*Comment* A count of frames for which the first transmission attempt on a

*Comment* A count of successfully transmitted frames on a particular interface for

*Comment* A count of successfully transmitted frames on a particular interface for

dot3StatsSingleCollisionFrames

MultipleCollisionFrames.

*Comment* The number of times that a collision is detected on a particular

RFC1643 MIB dot3StatsLateCollisions

*Comment* A count of frames for which transmission on a particular interface fails

dot3StatsExcessiveCollisions

<span id="page-45-2"></span>5

46 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

particular interface is delayed because the medium is busy. The count represented by an instance of this object does not include frames involved in collisions. Also described in IETF RFC1643 MIB dot3Stats

which transmission is inhibited by exactly one collision. A frame that is

which transmission is inhibited by more than one collision. A frame that is counted by an instance of this object is also counted by the corresponding instance of either the TxUniCastPkts and TxNUcast Pkts and is not counted by the corresponding instance of the TxSingle Collision object. Also described in IETF RFC1643 MIB dot3Stats

interface later than 512 bit-times into the transmission of a packet. Five hundred and twelve bit-times corresponds to 51.2 microseconds on a 10 Mbit/s system. A (late) collision included in a count represented by an instance of this object is also considered as a (generic) collision for purposes of other collision-related statistics. Also described in IETF

due to excessive collisions. Also described in IETF RFC1643 MIB

counted by an instance of this object is also counted by the corresponding instance of either the TxUniCastPkts and TxNUcast Pkts and is not counted by the corresponding instance of the Tx MultipleCollision object. Also described in IETF RFC1643 MIB

4

information: (Pos : description)

*Comment* Bit mapped status defined by OA TC6 [26] to notify following

0x00: Transmit\_Protocol\_Error, 0x01: Transmit\_Buffer\_Overflow\_Error, 0x02: Transmit\_Buffer\_Underflow\_Error, 0x03: Receive\_Buffer\_Overflow\_Error,

0x04: Loss\_Framing\_error, 0x05: Header\_Error, 0x06: Reset\_Complete, 0x07: PHY\_Interrupt,

0x08: Transmit\_Timestamp Capture\_Available\_A, 0x09: Transmit\_Timestamp Capture\_Available\_B, 0x0A: Transmit\_Timestamp Capture\_Available\_C, 0x0B: Transmit\_Frame\_Check\_Sequence\_Error,

0x0C: Control\_Data\_Protection\_Error,

*Comment* Synchronization configuration as defined in the OA TC6 [26]. TRUE:

*Comment* Contains the number of consecutive transmited data chunks of

*Comment* Contains the number of additional received data chunks of Ethernet frame currently available for the SPI host to read.

MACPHY has been reset and is not configured. FALSE: MACPHY is

Ethernet frame the SPI host can write without overflowing the MAC.

0x0D - 0xFF: Reserved.

configured.

47 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

Sync

*Available via* Eth.h

c*[\(SRS\\_Eth\\_00147,](#page-16-0) [SRS\\_Eth\\_00120\)](#page-15-7)*

<span id="page-46-0"></span>**8.3 Function definitions**

*Type* boolean

*Type* uint8

*Type* uint8

*Description* Returns the Spi status, errors and configuration state. **Tags:** atp.Status=draft

This is a list of functions provided for upper layer modules.

BufferStatusTxCredit

BufferStatusRxCredit

<span id="page-47-0"></span>**8.3.1 Eth\_Init**

**[SWS\_Eth\_00027]** d

*Service Name* Eth\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Eth.h

for subsequent API calls.c*()*

current EthConfigSet:

frame filter, ...)

trol capabilities within Eth\_Init.

c*()*

c*()*

'0'c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Eth\_Init (

)

*Description* Initializes the Ethernet Driver

• Clear pending Ethernet interrupts

[const Eth\\_ConfigType\\*](#page-34-5) CfgPtr

*Parameters (in)* CfgPtr Points to the implementation specific structure

• Disable Rx/Tx communication of all Ethernet controllers

• delete all pending transmit and receive requests.

*Note:* For more details see [7.1.5](#page-22-0) Buffer handling.

• Configure all transmit / receive resources (e.g. buffer initialization)

**[SWS\_Eth\_00028]** dThe function shall store the access to the configuration structure

**[SWS\_Eth\_00275]** dThe function shall for all configured Ethernet controllers in the

• Configure all controller configuration parameters (e.g. interrupts, frame length,

**Note:** The implementation has to ensure that the control capabilities (e.g. MDIO) provided by an Ethernet controller which are used by other driver modules (e.g. Ethernet switch driver) are always available independent of the requested mode (ETH\_MODE\_ DOWN or ETH\_MODE\_ACTIVE). Therefore the Ethernet driver may initialize the con-

**[SWS\_Eth\_00300]**{OBSOLETE} dIf the config parameter EthCtrlConfigSwBufferHandling is set to TRUE, then all SW FIFOs and SW buffer pools shall be initialized with

**[SWS\_Eth\_00312]**{DRAFT} dIf the config parameter EthCtrlConfigSwBufferHandling is set to TRUE, then all SW queues and SW buffer pools shall be initialized with '0'.c*()*

48 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**[SWS\_Eth\_00029]** dThe function shall change the state of the component from ETH\_

**[SWS\_Eth\_00039]** dThe function shall check the access to the Ethernet controller. If

the check fails, the function shall raise the production error ETH\_E\_ACCESS.c*()*

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

controller

controller

**[SWS\_Eth\_00276]** dThe function shall put the controller in the specified mode given in

**–** Reset all transmit and receive buffers (i.e. ignore all pending transmission

**–** Disable Tx/Rx communication of the Ethernet controller

**–** Activate Rx/Tx communication of the Ethernet controller

49 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

CtrlMode ETH\_MODE\_DOWN: Disable Rx/Tx communication of the

ETH\_MODE\_ACTIVE: Enable Rx/Tx communication of the

E\_NOT\_OK: controller mode could not be changed

**[SWS\_Eth\_00031]** d*Eth\_Init()* shall be called during initialization.c*()*

*Syntax* Std\_ReturnType Eth\_SetControllerMode ( uint8 CtrlIdx, [Eth\\_ModeType](#page-35-2) CtrlMode

*Return value* Std\_ReturnType E\_OK: success

• Upon mode ETH\_MODE\_DOWN the driver shall:

**–** Enable all transmit and receive buffers

and reception requests)

• Upon mode ETH\_MODE\_ACTIVE:

*Description* Enables / Disables Rx/Tx communication of the indexed controller

STATE\_UNINIT to ETH\_STATE\_INIT.c*()*

<span id="page-48-0"></span>**8.3.2 Eth\_SetControllerMode**

*Service Name* Eth\_SetControllerMode

)

**[SWS\_Eth\_91009]** d

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* Eth.h

the parameter 'CtrlMode':

c*()*

c*()*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

**[SWS\_Eth\_00043]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00044]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00301]** dIf development error detection is enabled: the function shall check the parameter CtrlMode. If the given mode is other than ETH\_MODE\_ACTIVE or ETH\_MODE\_DOWN, the function shall raise the develop-

**[SWS\_Eth\_00168]** dThe function shall check the access to the Ethernet controller. If the check fails, the function shall raise the production error ETH\_E\_ACCESS and

**[SWS\_Eth\_00045]** d*Eth\_Init()* shall be called before *Eth\_SetControllerMode()*.c*()*

the development error ETH\_E\_UNINIT.c*()*

ment error ETH\_E\_INV\_MODE.c*()*

<span id="page-49-0"></span>**8.3.3 Eth\_GetControllerMode**

*Service Name* Eth\_GetControllerMode

)

*Syntax* Std\_ReturnType Eth\_GetControllerMode ( uint8 CtrlIdx,

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the communication state of the indexed controller

[Eth\\_ModeType\\*](#page-35-2) CtrlModePtr

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Parameters (out)* CtrlModePtr ETH\_MODE\_DOWN: the Rx/Tx communication of the controller is disabled

is enabled

**[SWS\_Eth\_00277]** dThe function shall read the current Rx/Tx communication state of

**[SWS\_Eth\_00048]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

50 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

ETH\_MODE\_ACTIVE: the Rx/Tx communication of the controller

E\_NOT\_OK: controller mode could not be obtained

return E\_NOT\_OK.c*()*

**[SWS\_Eth\_91010]** d

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* Eth.h

the indexed controller.c*()*

the development error ETH\_E\_UNINIT.c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

development error ETH\_E\_INV\_CTRL\_IDX.c*()*

**[SWS\_Eth\_00049]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00050]** dIf development error detection is enabled: the function shall check the parameter CtrlModePtr for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00051]** d*Eth\_Init()* shall be called before *Eth\_GetControllerMode()*.c*()*

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Description* Obtains the physical source address used by the indexed controller

*Parameters (out)* PhysAddrPtr Physical source address (MAC address) in network byte order.

**[SWS\_Eth\_00053]** dThe function shall read the source address used by the indexed

**[SWS\_Eth\_00054]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00055]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00056]** dIf development error detection is enabled: the function shall check the parameter PhysAddrPtr for being valid. If the check fails, the function shall raise

51 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**[SWS\_Eth\_00057]** d*Eth\_Init()* shall be called before *Eth\_GetPhysAddr()*.c*()*

development error ETH\_E\_INV\_CTRL\_IDX.c*()*

development error ETH\_E\_PARAM\_POINTER.c*()*

<span id="page-50-0"></span>**8.3.4 Eth\_GetPhysAddr**

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Available via* Eth.h

c*()*

controller.c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Eth\_GetPhysAddr

*Syntax* void Eth\_GetPhysAddr (

)

*Return value* void None

the development error ETH\_E\_UNINIT.c*()*

development error ETH\_E\_INV\_CTRL\_IDX.c*()*

the development error ETH\_E\_PARAM\_POINTER.c*()*

uint8 CtrlIdx, uint8\* PhysAddrPtr

**[SWS\_Eth\_00052]** d

<span id="page-51-0"></span>**8.3.5 Eth\_SetPhysAddr**

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Eth.h

c*()*

controller.c*()*

*Sync/Async* Synchronous

*Service Name* Eth\_SetPhysAddr

*Syntax* void Eth\_SetPhysAddr (

)

the development error ETH\_E\_UNINIT.c*()*

development error ETH\_E\_INV\_CTRL\_IDX.c*()*

the development error ETH\_E\_PARAM\_POINTER.c*()*

uint8 CtrlIdx,

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

*Description* Sets the physical source address used by the indexed controller

const uint8\* PhysAddrPtr

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver.

**[SWS\_Eth\_00139]** dThe function shall update the source address used by the indexed

**[SWS\_Eth\_00140]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00141]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00142]** dIf development error detection is enabled: the function shall check the parameter PhysAddrPtr for being valid. If the check fails, the function shall raise

52 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**[SWS\_Eth\_00143]** d*Eth\_Init()* shall be called before *Eth\_SetPhysAddr()*.c*()*

PhysAddrPtr Pointer to memory containing the physical source address (MAC address) in network byte order.

**[SWS\_Eth\_00151]** d

<span id="page-52-0"></span>**8.3.6 Eth\_UpdatePhysAddrFilter**

*Service Name* Eth\_UpdatePhysAddrFilter

)

*Syntax* Std\_ReturnType Eth\_UpdatePhysAddrFilter ( uint8 CtrlIdx,

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

const uint8\* PhysAddrPtr, [Eth\\_FilterActionType](#page-37-3) Action

*Return value* Std\_ReturnType E\_OK: filter was successfully changed

If the matching is negative, the frame shall be discarded.c*()*

CtrlIdx Index of the controller within the context of the Driver

Action Add or remove the address from the controllers filter.

*Description* Update the physical source address to/from the indexed controller filter. If the controller is not capable to do the filtering, the software has to do this.

**[SWS\_Eth\_00150]** dThe function shall update the physical address receive filter of the

**[SWS\_Eth\_00245]** dThe Ethernet driver module will receive a frame when the destination Address match the PhyAddrPtr passed here. (e.g matching can be done via hash

**Note:** Underlying HW mechanism can be used if available. Otherwise the Ethernet

**[SWS\_Eth\_00246]** dIf the matching is positive, the upper layer shall be notified by

**[SWS\_Eth\_00164]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00165]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00166]** dIf development error detection is enabled the function shall check the parameter PhysAddrPtr for being valid. If the check fails, the function shall raise

53 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

PhysAddrPtr Pointer to memory containing the physical destination address

destination address of the layer 2 packet.

E\_NOT\_OK: filter could not be changed

(MAC address) in network byte order. This is the multicast

**[SWS\_Eth\_00152]** d

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Available via* Eth.h

table or simple pattern matching)c*()*

driver needs to do this by software.

the development error ETH\_E\_UNINIT.c*()*

development error ETH\_E\_INV\_CTRL\_IDX.c*()*

the development error ETH\_E\_PARAM\_POINTER.c*()*

calling RxIndication() callback.

indexed controller.c*()*

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

**[SWS\_Eth\_00167]** d*Eth\_Init()* shall be called before *Eth\_UpdatePhysAddrFilter()*.c*()*

FF:FF:FF, this shall completely open the filter.c*()*

end promiscuous mode if it was turned on.c*()*

*Syntax* Std\_ReturnType Eth\_WriteMii (

)

uint8 CtrlIdx, uint8 TrcvIdx, uint8 RegIdx, uint16 RegVal

*Return value* Std\_ReturnType E\_OK: Service accepted

ETH\_E\_COMMUNICATION and return E\_NOT\_OK.c*()*

the annex 22D [20].c*[\(SRS\\_Eth\\_00148\)](#page-16-1)*

*Description* Configures a transceiver register or triggers a function offered by the receiver

**[SWS\_Eth\_00286]**{DRAFT} dThe function shall check the communication with the Ethernet Controller. If the check fails, the function shall report the runtime error code

<span id="page-53-2"></span>**[SWS\_Eth\_00278]**{DRAFT} dThe function shall write the specified transceiver register through the MII according to Clause 22 [20] for the indexed controller.c*[\(SRS\\_Eth\\_-](#page-16-1)*

<span id="page-53-1"></span>**[SWS\_Eth\_00273]** dIf Clause 45 registers need to be writen via this access mechanism, the API shall use the register 13 and 14 to access them as explicitly specified by

54 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

<span id="page-53-0"></span>**8.3.7 Eth\_WriteMii**

**[SWS\_Eth\_00058]** d

*Service Name* Eth\_WriteMii

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* Eth.h

*Parameters (in)*

c*()*

*[00148\)](#page-16-1)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

promiscuous mode shall be enabled during initialization.c*()*

**[SWS\_Eth\_00144]** dIf the physical source address (MAC address) is set to FF:FF:FF:

**[SWS\_Eth\_00146]** dIf this API is used and the hardware does not support filtering,

**[SWS\_Eth\_00147]** dIf the physical source address (MAC address) is set to 00:00:00: 00:00:00, this shall reduce the filter to the controllers unique unicast MAC address and

> CtrlIdx Index of the controller within the context of the Ethernet Driver TrcvIdx Index of the transceiver on the MII (see [21] for details)

RegIdx Index of the transceiver register on the MII (see [21] for details)

RegVal Value to be written into the indexed register (see [21] for details)

E\_NOT\_OK: Service denied

<span id="page-54-1"></span>**[SWS\_Eth\_00287]**{DRAFT} dIf EthCtrlEnableSpiInterface is TRUE, the function shall process the write request as described in the TC6 [25].c*[\(SRS\\_Eth\\_00147,](#page-16-0) [SRS\\_Eth\\_-](#page-15-3)*

<span id="page-54-2"></span>**[SWS\_Eth\_00288]**{DRAFT} dThe function shall call EthTrcv\_WriteMiiIndication when the PHY register access finished.c*[\(SRS\\_Eth\\_00148,](#page-16-1) [SRS\\_Eth\\_00147,](#page-16-0) [SRS\\_Eth\\_-](#page-15-3)*

**[SWS\_Eth\_00060]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00061]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00062]** dThe function shall be pre compile time configurable On/Off by the

CtrlIdx Index of the controller within the context of the Ethernet Driver TrcvIdx Index of the transceiver on the MII (see [21] for details)

RegIdx Index of the transceiver register on the MII (see [21] for details)

E\_NOT\_OK: Service denied

*Parameters (out)* RegValPtr Filled with the register content of the indexed register (see [21] for details)

<span id="page-54-3"></span>**[SWS\_Eth\_00289]**{DRAFT} dThe function shall check the communication with the Ethernet Controller. If the check fails, the function shall report the runtime error

55 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

configuration parameter: EthCtrlEnableMii [\[ECUC\\_Eth\\_00012\]](#page-75-0).c*()*

**[SWS\_Eth\_00063]** d*Eth\_Init()* shall be called before *Eth\_WriteMii()*.c*()*

*[00146\)](#page-15-3)*

*[00146\)](#page-15-3)*

<span id="page-54-0"></span>**8.3.8 Eth\_ReadMii**

**[SWS\_Eth\_00064]** d

*Service Name* Eth\_ReadMii

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Available via* Eth.h

*Parameters (in)*

c*()*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

the development error ETH\_E\_UNINIT.c*()*

development error ETH\_E\_INV\_CTRL\_IDX.c*()*

*Syntax* Std\_ReturnType Eth\_ReadMii (

)

*Description* Reads a transceiver register

uint8 CtrlIdx, uint8 TrcvIdx, uint8 RegIdx, uint16\* RegValPtr

*Return value* Std\_ReturnType E\_OK: Service accepted

code ETH\_E\_COMMUNICATION and return E\_NOT\_OK.c*[\(SRS\\_Eth\\_00148,](#page-16-1) [SRS\\_-](#page-15-3)*

<span id="page-55-2"></span>**[SWS\_Eth\_00279]**{DRAFT} dThe function shall read the specified transceiver register through the MII according to Clause 22 [20] for the indexed controller.c*[\(SRS\\_Eth\\_-](#page-16-1)*

<span id="page-55-5"></span>**[SWS\_Eth\_00274]** dIf Clause 45 registers need to be read via this access mechanism, the API shall use the register 13 and 14 to access them as explicitly specified by the

<span id="page-55-3"></span>**[SWS\_Eth\_00290]**{DRAFT} dIf EthCtrEnableSpiInterface is TRUE, the function shall process the read request as described in the TC6 [25].c*[\(SRS\\_Eth\\_00148,](#page-16-1) [SRS\\_Eth\\_-](#page-15-3)*

<span id="page-55-4"></span>**[SWS\_Eth\_00291]**{DRAFT} dThe function shall call EthTrcv\_ReadMiiIndication when the PHY register access finished.c*[\(SRS\\_Eth\\_00148,](#page-16-1) [SRS\\_Eth\\_00146,](#page-15-3) [SRS\\_Eth\\_-](#page-16-0)*

**[SWS\_Eth\_00066]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00067]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00068]** dIf development error detection is enabled: the function shall check the parameter RegValPtr for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00069]** dThe function shall be pre compile time configurable On/Off by the

*[Eth\\_00146\)](#page-15-3)*

*[00147\)](#page-16-0)*

*[00148,](#page-16-1) [SRS\\_Eth\\_00146\)](#page-15-3)*

*[00146,](#page-15-3) [SRS\\_Eth\\_00147\)](#page-16-0)*

annex 22D [20].c*[\(SRS\\_Eth\\_00148\)](#page-16-1)*

the development error ETH\_E\_UNINIT.c*()*

<span id="page-55-0"></span>**8.3.9 Eth\_GetCounterValues**

*Service Name* Eth\_GetCounterValues

)

*Syntax* Std\_ReturnType Eth\_GetCounterValues ( uint8 CtrlIdx,

<span id="page-55-1"></span>**[SWS\_Eth\_00226]** d

*Service ID [hex]* 0x14

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

development error ETH\_E\_INV\_CTRL\_IDX.c*()*

development error ETH\_E\_PARAM\_POINTER.c*()*

configuration parameter: EthCtrlEnableMii [\[ECUC\\_Eth\\_00012\]](#page-75-0).c*()*

**[SWS\_Eth\_00070]** d*Eth\_Init()* shall be called before *Eth\_ReadMii()*.c*()*

[Eth\\_CounterType\\*](#page-40-1) CounterPtr

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

5

56 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

4

*Parameters (out)* CounterPtr counter values according to IETF RFC 1757, RFC 1643 and RFC 2233.

*Description* Reads a list with drop counter values of the corresponding controller. The meaning of these

**[SWS\_Eth\_00227]** dThe function shall read a list of values from the indexed controller.c

**[SWS\_Eth\_00228]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00229]** dIf dev development elopment error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function

**[SWS\_Eth\_00230]** dIf development error detection is enabled: the function shall check the parameter CounterPtr for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00231]** dThe function Eth\_GetCounterValues shall be pre compile time configurable On/Off by the configuration parameter: EthGetCounterValuesApi

**[SWS\_Eth\_00232]** d*Eth\_Init()* shall be called before *Eth\_GetCounterValues()*.c*()*

values is described at Eth\_CounterType.

shall raise the development error ETH\_E\_INV\_CTRL\_IDX.c*()*

development error ETH\_E\_PARAM\_POINTER.c*()*

*Syntax* Std\_ReturnType Eth\_GetRxStats (

)

uint8 CtrlIdx,

[Eth\\_RxStatsType\\*](#page-41-2) RxStats

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Parameters (out)* RxStats List of values according to IETF RFC 2819 (Remote Network

5

57 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

Monitoring Management Information Base)

E\_NOT\_OK: counter values read failure

*Parameters (inout)* None

*Available via* Eth.h

c*[\(SRS\\_Eth\\_00127\)](#page-15-4)*

[\[ECUC\\_Eth\\_00035\]](#page-109-1).c*()*

<span id="page-56-0"></span>**8.3.10 Eth\_GetRxStats**

*Service ID [hex]* 0x15

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Eth\_GetRxStats

<span id="page-56-1"></span>**[SWS\_Eth\_00233]** d

*()*

*Return value* Std\_ReturnType E\_OK: success

the development error ETH\_E\_UNINIT.c*()*

4

*Description* Returns the following list according to IETF RFC2819, where the maximal possible value shall

**[SWS\_Eth\_00234]** dThe function shall read a list of values from the indexed controller

**[SWS\_Eth\_00235]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00236]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00237]** dIf development error detection is enabled: the function shall check the parameter RxStats for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00238]** dThe function Eth\_GetRxStats shall be pre compile time config-

urable On/Off by the configuration parameter: EthGetRxStatsApi.c*()*

E\_NOT\_OK: drop counter could not be obtained

denote an invalid value, e.g. if this counter is not available: 1. etherStatsDropEvents 2. ether StatsOctets 3. etherStatsPkts 4. etherStatsBroadcastPkts 5. etherStatsMulticastPkts 6. ether StatsCrcAlignErrors 7. etherStatsUndersizePkts 8. etherStatsOversizePkts 9. etherStats Fragments 10. etherStatsJabbers 11. etherStatsCollisions 12. etherStatsPkts64Octets 13.

Pkts256to511Octets 16. etherStatsPkts512to1023Octets 17. etherStatsPkts1024to1518Octets

etherStatsPkts65to127Octets 14. etherStatsPkts128to255Octets 15. etherStats

*Return value* Std\_ReturnType E\_OK: success

*Available via* Eth.h

<span id="page-57-0"></span>**8.3.11 Eth\_GetTxStats**

*Service ID [hex]* 0x1c

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Eth\_GetTxStats

<span id="page-57-1"></span>**[SWS\_Eth\_91005]** d

the development error ETH\_E\_UNINIT.c*()*

development error ETH\_E\_INV\_CTRL\_IDX.c*()*

development error ETH\_E\_PARAM\_POINTER.c*()*

*Syntax* Std\_ReturnType Eth\_GetTxStats (

*Return value* Std\_ReturnType E\_OK: success,

)

uint8 CtrlIdx,

[Eth\\_TxStatsType\\*](#page-44-4) TxStats

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Parameters (out)* TxStats List of values to read statistic values for transmission.

5

58 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

E\_NOTOK: Tx-statistics could not be obtained

c*[\(SRS\\_Eth\\_00127\)](#page-15-4)*

according to [22].c*()*

4 *Description* Returns the list of Transmission Statistics out of IETF RFC1213 defined with Eth\_TxStatsType,

<span id="page-58-1"></span>**[SWS\_Eth\_00248]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

<span id="page-58-3"></span>**[SWS\_Eth\_00249]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error ETH\_E\_INV\_CTRL\_IDX.c*[\(SRS\\_BSW\\_00323,](#page-15-10) [SRS\\_BSW\\_00369\)](#page-15-11)*

<span id="page-58-4"></span>**[SWS\_Eth\_00250]** dIf development error detection is enabled: the function shall check the parameter TxStats for being valid. If the check fails, the function shall raise the development error ETH\_E\_PARAM\_POINTER.c*[\(SRS\\_BSW\\_00323,](#page-15-10) [SRS\\_BSW\\_00369\)](#page-15-11)*

<span id="page-58-5"></span>**[SWS\_Eth\_00251]** dThe function Eth\_GetTxStats shall be pre compile time configurable On/Off by the configuration parameter: EthGetTxStatsApi [\[ECUC\\_Eth\\_00060\]](#page-110-0).c

[Eth\\_TxErrorCounterValuesType\\*](#page-44-5) TxErrorCounterValues

transmission.

E\_NOTOK: Tx-statistics could not be obtained

with Eth\_TxErrorCounterValuesType, where the maximal possible value shall denote an invalid

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Parameters (out)* TxErrorCounterValues List of values to read statistic error counter values for

value, e.g. this counter is not available.

*Description* Returns the list of Transmission Error Counters out of IETF RFC1213 and RFC1643 defined

<span id="page-58-2"></span>**[SWS\_Eth\_00252]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

59 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

the development error ETH\_E\_UNINIT.c*[\(SRS\\_BSW\\_00101,](#page-15-8) [SRS\\_BSW\\_00416\)](#page-15-9)*

the development error ETH\_E\_UNINIT.c*[\(SRS\\_BSW\\_00101,](#page-15-8) [SRS\\_BSW\\_00416\)](#page-15-9)*

available.

*Available via* Eth.h

c*[\(SRS\\_Eth\\_00127\)](#page-15-4)*

*[\(SRS\\_Eth\\_00053\)](#page-15-12)*

<span id="page-58-6"></span>**[SWS\_Eth\_91006]** d

*Service ID [hex]* 0x1d

*Parameters (inout)* None

*Available via* Eth.h

c*[\(SRS\\_Eth\\_00127\)](#page-15-4)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-58-0"></span>**8.3.12 Eth\_GetTxErrorCounterValues**

*Service Name* Eth\_GetTxErrorCounterValues

)

*Return value* Std\_ReturnType E\_OK: success,

*Syntax* Std\_ReturnType Eth\_GetTxErrorCounterValues ( uint8 CtrlIdx,

where the maximal possible value shall denote an invalid value, e.g. this counter is not

<span id="page-59-2"></span>**[SWS\_Eth\_00253]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error ETH\_E\_INV\_CTRL\_IDX.c*[\(SRS\\_BSW\\_00323,](#page-15-10) [SRS\\_BSW\\_00369\)](#page-15-11)*

<span id="page-59-3"></span>**[SWS\_Eth\_00254]** dIf development error detection is enabled: the function shall check the parameter TxStats for being valid. If the check fails, the function shall raise the development error ETH\_E\_PARAM\_POINTER.c*[\(SRS\\_BSW\\_00323,](#page-15-10) [SRS\\_BSW\\_00369\)](#page-15-11)*

<span id="page-59-6"></span>**[SWS\_Eth\_00255]** dThe function Eth\_GetTxErrorCounterValues shall be pre compile time configurable On/Off by the configuration parameter: EthGetTxErrorCounterValues

[Eth\\_SpiStatusType\\*](#page-45-2) SpiStatusType

*Parameters (in)* CtrlIdx Index of the controller within the context of the Ethernet Driver

*Description* Returns the status defined by OA TC6 [26] to identify if an error can occured at the SPI

<span id="page-59-1"></span>**[SWS\_Eth\_00292]**{DRAFT} dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise the development error ETH\_E\_UNINIT.c*[\(SRS\\_BSW\\_00101,](#page-15-8) [SRS\\_-](#page-15-9)*

<span id="page-59-4"></span>**[SWS\_Eth\_00293]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error ETH\_E\_INV\_CTRL\_IDX.c*[\(SRS\\_BSW\\_00323,](#page-15-10)*

<span id="page-59-5"></span>**[SWS\_Eth\_00294]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter TxStats for being valid. If the check fails, the function shall raise the development error ETH\_E\_PARAM\_POINTER.c*[\(SRS\\_BSW\\_00323,](#page-15-10) [SRS\\_-](#page-15-11)*

60 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

E\_NOT\_OK: Status could not be obtained

Api [\[ECUC\\_Eth\\_00061\]](#page-110-1).c*[\(SRS\\_Eth\\_00053\)](#page-15-12)*

<span id="page-59-0"></span>**8.3.13 Eth\_GetSpiStatus**

<span id="page-59-7"></span>**[SWS\_Eth\_91012]**{DRAFT} d

*Service ID [hex]* 0x1E *Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None

*Available via* Eth.h

*[BSW\\_00416\)](#page-15-9)*

*[BSW\\_00369\)](#page-15-11)*

*[SRS\\_BSW\\_00369\)](#page-15-11)*

c*[\(SRS\\_Eth\\_00147,](#page-16-0) [SRS\\_Eth\\_00120\)](#page-15-7)*

*Service Name* Eth\_GetSpiStatus (draft)

)

*Syntax* Std\_ReturnType Eth\_GetSpiStatus ( uint8 CtrlIdx,

*Parameters (out)* SpiStatusType MACPHY status *Return value* Std\_ReturnType E\_OK: success,

**Tags:** atp.Status=draft

interface.

<span id="page-60-1"></span>**[SWS\_Eth\_00295]**{DRAFT} dThe function Eth\_GetSpiStatus shall be pre compile time configurable On/Off by the configuration parameter: EthCtrlEnableSpiInter-

> [Eth\\_TimeStampQualType\\*](#page-37-4) timeQualPtr, [Eth\\_TimeStampType\\*](#page-38-2) timeStampPtr

*Parameters (out)* timeQualPtr quality of HW time stamp, e.g. based on current drift timeStampPtr current time stamp

E\_NOT\_OK: failed

Important Note: Eth\_GetCurrentTime may be called within an exclusive area.

resolution is lower than the Eth\_TimeStampType resolution resp. range, than an the remaining

*Description* Returns a time value out of the HW registers according to the capability of the HW. Is the HW

**[SWS\_Eth\_00182]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00183]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00184]** dIf development error detection is enabled: the function shall check the parameter timeQualPtr and timeStampPtr for being valid. If the check fails, the

**[SWS\_Eth\_00210]** dThe function shall be pre compile time configurable On/Off by the

In case the Com-Stack is distributed across several partitions, the Ethernet stack could reside in a different partition than the StbM module calling Eth\_GetCurrentTime (via

61 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

function shall raise the development error ETH\_E\_PARAM\_POINTER.c*()*

configuration parameter: EthGlobalTimeSupport [\[ECUC\\_Eth\\_00037\]](#page-110-2).c*()*

**[SWS\_Eth\_00185]** d*Eth\_Init()* shall be called before *Eth\_GetCurrentTime()*.c*()*

face[\[ECUC\\_Eth\\_00073\]](#page-75-1).c*[\(SRS\\_Eth\\_00146,](#page-15-3) [SRS\\_Eth\\_00147\)](#page-16-0)*

*Syntax* Std\_ReturnType Eth\_GetCurrentTime ( uint8 CtrlIdx,

*Return value* Std\_ReturnType E\_OK: successful

bits will be filled with 0.

*Parameters (in)* CtrlIdx Index of the addresses controller.

<span id="page-60-0"></span>**8.3.14 Eth\_GetCurrentTime**

*Service Name* Eth\_GetCurrentTime

)

the development error ETH\_E\_UNINIT.c*()*

development error ETH\_E\_INV\_CTRL\_IDX.c*()*

**[SWS\_Eth\_00181]** d

*Service ID [hex]* 0x16

*Parameters (inout)* None

*Available via* Eth.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

EthIf\_GetCurrentTime) API, means the call of Eth\_GetCurrentTime could happen in

**[SWS\_Eth\_00262]** dThe Eth module shall apply appropriate mechanisms to allow calls of Eth\_GetCurrentTime API from other partitions than its main function, e.g. by provid-

BufIdx Index of the message buffer, where Application expects egress

egress time stamp marker and some HW needs it always before transmission. There will be no "disable" functionality, due to the fact, that the message type is always "time stamped" by

time stamping

*Description* Activates egress time stamping on a dedicated message object. Some HW does store once the

**[SWS\_Eth\_00187]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00188]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00211]** dThe function shall be pre compile time configurable On/Off by the

**[SWS\_Eth\_00189]** d*Eth\_Init()* shall be called before *Eth\_EnableEgressTimeStamp()*.c

62 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

configuration parameter: EthGlobalTimeSupport [\[ECUC\\_Eth\\_00037\]](#page-110-2).c*()*

another partition.

ing an Eth satellite.c*()*

**[SWS\_Eth\_00186]** d

*Service ID [hex]* 0x17

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Eth.h

c*()*

*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-61-0"></span>**8.3.15 Eth\_EnableEgressTimeStamp**

*Service Name* Eth\_EnableEgressTimeStamp

)

*Syntax* void Eth\_EnableEgressTimeStamp (

network design.

the development error ETH\_E\_UNINIT.c*()*

development error ETH\_E\_INV\_CTRL\_IDX.c*()*

uint8 CtrlIdx, [Eth\\_BufIdxType](#page-36-3) BufIdx

*Parameters (in)* CtrlIdx Index of the addresses controller.

<span id="page-62-0"></span>**8.3.16 Eth\_GetEgressTimeStamp**

*Service Name* Eth\_GetEgressTimeStamp

)

*Syntax* Std\_ReturnType Eth\_GetEgressTimeStamp ( uint8 CtrlIdx,

[Eth\\_BufIdxType](#page-36-3) BufIdx,

*Parameters (in)* CtrlIdx Index of the addresses controller.

*Return value* Std\_ReturnType E\_OK: success

the development error ETH\_E\_UNINIT.c*()*

development error ETH\_E\_INV\_CTRL\_IDX.c*()*

TxConfirmation() function.

[Eth\\_TimeStampQualType\\*](#page-37-4) timeQualPtr, [Eth\\_TimeStampType\\*](#page-38-2) timeStampPtr

*Parameters (out)* timeQualPtr quality of HW time stamp, e.g. based on current drift timeStampPtr current time stamp

BufIdx Index of the message buffer, where Application expects egress

E\_NOT\_OK: failed to read time stamp.

time stamping

*Description* Reads back the egress time stamp on a dedicated message object. It must be called within the

**[SWS\_Eth\_00191]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00192]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00193]** dIf development error detection is enabled: the function shall check the parameter timeQualPtr and timeStampPtr for being valid. If the check fails, the

**[SWS\_Eth\_00212]** dThe function shall be pre compile time configurable On/Off by the

**[SWS\_Eth\_00194]** d*Eth\_Init()* shall be called before *Eth\_GetEgressTimeStamp()*.c*()*

63 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

function shall raise the development error ETH\_E\_PARAM\_POINTER.c*()*

configuration parameter: EthGlobalTimeSupport [\[ECUC\\_Eth\\_00037\]](#page-110-2).c*()*

**[SWS\_Eth\_00190]** d

*Service ID [hex]* 0x18

*Parameters (inout)* None

*Available via* Eth.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-63-0"></span>**8.3.17 Eth\_GetIngressTimeStamp**

*Service Name* Eth\_GetIngressTimeStamp

)

*Syntax* Std\_ReturnType Eth\_GetIngressTimeStamp ( uint8 CtrlIdx,

> [const Eth\\_DataType\\*](#page-36-4) DataPtr, [Eth\\_TimeStampQualType\\*](#page-37-4) timeQualPtr, [Eth\\_TimeStampType\\*](#page-38-2) timeStampPtr

*Parameters (out)* timeQualPtr quality of HW time stamp, e.g. based on current drift timeStampPtr current time stamp

DataPtr Pointer to the message buffer, where Application expects ingress

E\_NOT\_OK: failed to read time stamp.

time stamping

*Description* Reads back the ingress time stamp on a dedicated message object. It must be called within the

**[SWS\_Eth\_00196]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00197]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00198]** dIf development error detection is enabled: the function shall check the parameter DataPtr, timeQualPtr and timeStampPtr for being valid. If the check fails,

**[SWS\_Eth\_00213]** dThe function shall be pre compile time configurable On/Off by the

**[SWS\_Eth\_00199]** d*Eth\_Init()* shall be called before *Eth\_GetIngressTimeStamp()*.c*()*

64 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

the function shall raise the development error ETH\_E\_PARAM\_POINTER.c*()*

configuration parameter: EthGlobalTimeSupport [\[ECUC\\_Eth\\_00037\]](#page-110-2).c*()*

*Parameters (in)* CtrlIdx Index of the addresses controller.

*Return value* Std\_ReturnType E\_OK: success

the development error ETH\_E\_UNINIT.c*()*

development error ETH\_E\_INV\_CTRL\_IDX.c*()*

RxIndication() function.

**[SWS\_Eth\_00195]** d

*Service ID [hex]* 0x19

*Parameters (inout)* None

*Available via* Eth.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-64-0"></span>**8.3.18 Eth\_ProvideTxBuffer**

*Service Name* Eth\_ProvideTxBuffer

)

*Syntax* BufReq\_ReturnType Eth\_ProvideTxBuffer ( uint8 CtrlIdx, uint8 Priority,

> uint8\*\* BufPtr, uint16\* LenBytePtr

*Return value* BufReq\_ReturnType BUFREQ\_OK: success

[Eth\\_BufIdxType\\*](#page-36-3) BufIdxPtr,

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Parameters (inout)* LenBytePtr In: desired length in bytes, out: granted length in bytes

BufPtr Pointer to the granted buffer

*Description* Provides access to a transmit buffer of the queue related to the specified priority

service with the buffer index returned in the BufIdxPtr parameter.c*()*

nication of the indexed controller is disabled via Eth\_SetControllerMode.c*()*

Priority Frame priority for transmit buffer queue selection

requests

**[SWS\_Eth\_00078]** dThe function shall provide a transmit buffer resource. The Ethernet Driver shall lock the buffer until it receives a subsequent call of Eth\_Transmit

**[SWS\_Eth\_00280]** dAll locked transmit buffers shall be released if the Rx/Tx commu-

**[SWS\_Eth\_00079]** dIf a buffer requested with Eth\_ProvideTxBuffer that is larger than the available buffer length, the buffer shall not be locked but return the available length

**[SWS\_Eth\_00080]** dIf all available buffers are in use the component shall return

**[SWS\_Eth\_00081]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00082]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

65 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

BufIdxPtr Index to the granted buffer resource. To be used for subsequent

BUFREQ\_E\_NOT\_OK: request not accepted. BUFREQ\_E\_BUSY: all buffers in use BUFREQ\_E\_OVFL: requested buffer too large

**[SWS\_Eth\_00077]** d

*Service ID [hex]* 0x09

*Available via* Eth.h

and BUFREQ\_E\_OVFL.c*()*

the development error ETH\_E\_UNINIT.c*()*

development error ETH\_E\_INV\_CTRL\_IDX.c*()*

BUFREQ\_E\_BUSY.c*()*

*Parameters (out)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

**[SWS\_Eth\_00083]** dIf development error detection is enabled: the function shall check the parameter BufIdxPtr for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00084]** dIf development error detection is enabled: the function shall check the parameter BufPtr for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00085]** dIf development error detection is enabled: the function shall check the parameter LenBytePtr for being valid. If the check fails, the function shall raise the

CtrlIdx Index of the controller within the context of the Driver

PhysAddrPtr Physical target address (MAC address) in network byte order

E\_NOT\_OK: transmission failed

BufIdx Index of the buffer resource FrameType Ethernet frame type

LenByte Data length in byte

TxConfirmation Activates transmission confirmation

**[SWS\_Eth\_00088]** dThe function shall build the Ethernet header with the given physical target address (MAC address) and trigger the transmission of a previously filled

66 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**[SWS\_Eth\_00086]** d*Eth\_Init()* shall be called before *Eth\_ProvideTxBuffer()*.c*()*

development error ETH\_E\_PARAM\_POINTER.c*()*

development error ETH\_E\_PARAM\_POINTER.c*()*

development error ETH\_E\_PARAM\_POINTER.c*()*

*Syntax* Std\_ReturnType Eth\_Transmit (

)

uint8 CtrlIdx,

uint16 LenByte,

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

*Return value* Std\_ReturnType E\_OK: success

*Description* Triggers transmission of a previously filled transmit buffer

[Eth\\_BufIdxType](#page-36-3) BufIdx, [Eth\\_FrameType](#page-36-5) FrameType , boolean TxConfirmation,

const uint8\* PhysAddrPtr

<span id="page-65-0"></span>**8.3.19 Eth\_Transmit**

**[SWS\_Eth\_00087]** d

*Service ID [hex]* 0xA

*Parameters (inout)* None *Parameters (out)* None

*Available via* Eth.h

transmit buffer.c*()*

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

*Service Name* Eth\_Transmit

After transmission, the driver needs to release the allocated buffer. It is up to the implementation when the actual buffer release shall occur, e.g. within the context of the Eth\_TxConfirmation, the Eth\_MainFunction, or during the next Eth\_ProvideTxBuffer.

**[SWS\_Eth\_00281]** dAll pending transmit buffers shall be released if the Rx/Tx commu-

**[SWS\_Eth\_00090]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00091]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00092]** dIf development error detection is enabled: the function shall check the parameter BufIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00093]** dIf development error detection is enabled: the function shall check the parameter PhysAddrPtr for being valid. If the check fails, the function shall raise

**[SWS\_Eth\_00129]** dIf development error detection is enabled: the function shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails, the func-

**[SWS\_Eth\_00094]** d*Eth\_ProvideTxBuffer()* shall be called before *Eth\_Transmit*.c*()*

nication of the indexed controller is disabled via Eth\_SetControllerMode.c*()*

the development error ETH\_E\_UNINIT.c*()*

development error ETH\_E\_INV\_CTRL\_IDX.c*()*

development error ETH\_E\_INV\_PARAM.c*()*

<span id="page-66-0"></span>**8.3.20 Eth\_Receive**

**[SWS\_Eth\_00095]** d

*Service Name* Eth\_Receive

*Sync/Async* Synchronous

*Service ID [hex]* 0xB

*Parameters (inout)* None

*Return value* None

*Available via* Eth.h

*Syntax* void Eth\_Receive (

)

*Description* Receive a frame from the related queue.

the development error ETH\_E\_PARAM\_POINTER.c*()*

tion shall raise the development error ETH\_E\_INV\_MODE.c*()*

uint8 CtrlIdx, uint8 QueueIdx,

[Eth\\_RxStatusType\\*](#page-37-5) RxStatusPtr

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver QueueIdx Specifies the related queue

*Parameters (out)* RxStatusPtr Indicates whether a frame has been received and if so, whether

67 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

more frames are available for the related queue.

*Reentrancy* Reentrant for different queues. Non Reentrant for the same queue.

<span id="page-67-1"></span>**[SWS\_Eth\_00096]** dThe function shall read the next frame from the receive buffers. The function passes the received frame to the Ethernet interface using the callback function EthIf\_RxIndication and indicates if there are more frames in the receive

**[SWS\_Eth\_00097]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00098]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00132]** dIf development error detection is enabled: the function shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails, the func-

**[SWS\_Eth\_00153]** dWhen calling the callback function EthIf\_RxIndication broadcast

c*()*

buffers.c*()*

the development error ETH\_E\_UNINIT.c*()*

<span id="page-67-0"></span>**8.3.21 Eth\_TxConfirmation**

*Service Name* Eth\_TxConfirmation

*Syntax* void Eth\_TxConfirmation (

*Return value* void None *Description* Triggers frame transmission confirmation

)

uint8 CtrlIdx

**[SWS\_Eth\_00100]** d

*Service ID [hex]* 0xC

*Parameters (inout)* None *Parameters (out)* None

*Available via* Eth.h

Eth\_Transmit service.c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

development error ETH\_E\_INV\_CTRL\_IDX.c*()*

tion shall raise the development error ETH\_E\_INV\_MODE.c*()*

frames shall be indicated to the Ethernet Interface (see [\[4\]](#page-11-6)).c*()*

**[SWS\_Eth\_00099]** d*Eth\_Init()* shall be called before *Eth\_Receive()*.c*()*

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

**[SWS\_Eth\_00101]** dThe function shall check all filled transmit buffers for successful transmission. The function issues transmit confirmation for each transmitted frame using the callback function EthIf\_TxConfirmation if requested by the previous call of

68 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**[SWS\_Eth\_00102]** dIf transmission confirmation was enabled by a previous call to Eth\_

**[SWS\_Eth\_00103]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00104]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00134]** dIf development error detection is enabled: the function shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails, the func-

**[SWS\_Eth\_00105]** d*Eth\_Init()* shall be called before *Eth\_TxConfirmation*.c*()*

Std\_VersionInfoType\* VersionInfoPtr

**[SWS\_Eth\_00136]** dIf development error detection is enabled: the function shall check the parameter VersionInfoPtr for being valid. If the check fails, the function shall raise

This chapter lists all functions provided by the Ethernet controller module to lower layer modules. The lower layer module of Eth module is the SPI module. The SPI module, which is part of the MCAL, may used to exchange data between the microcontroller

69 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

*Parameters (out)* VersionInfoPtr Version information of this module

Transmit function the function shall release the buffer resource.c*()*

tion shall raise the development error ETH\_E\_INV\_MODE.c*()*

the development error ETH\_E\_UNINIT.c*()*

<span id="page-68-0"></span>**8.3.22 Eth\_GetVersionInfo**

*Service Name* Eth\_GetVersionInfo

*Syntax* void Eth\_GetVersionInfo (

*Return value* void None

*Description* Returns the version information of this module

the development error ETH\_E\_PARAM\_POINTER.c*()*

and an external Ethernet controller (i.e. MACPHY [25]).

)

**[SWS\_Eth\_00106]** d

*Service ID [hex]* 0xD

*Available via* Eth.h

<span id="page-68-1"></span>**8.4 Callback notifications**

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

development error ETH\_E\_INV\_CTRL\_IDX.c*()*

<span id="page-69-0"></span>**8.5 Scheduled functions**

*Service Name* Eth\_MainFunction

*Syntax* void Eth\_MainFunction ( void )

*Description* The function checks for controller errors and lost frames. Used for polling state changes. Calls EthIf\_CtrlModeIndication when the controller mode changed.

**[SWS\_Eth\_00169]** dThe function shall check for lost frames. If the check fails, the function shall raise the extended production error event ETH\_E\_RX\_FRAMES\_LOST.c

**[SWS\_Eth\_00172]** dThe function shall check for controller errors (e.g. CRC errors). If the check fails, the function shall raise the extended production error event as defined

**[SWS\_Eth\_00240]** dUsed for polling state changes. Calls EthIf\_CtrlModeIndication

This chapter defines all interfaces required to fulfill the core functionality of the module.

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

5

70 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

in section Extended Production Errors (e.g. ETH\_E\_CRC).c*()*

This chapter lists all interfaces required from other modules.

*API Function Header File Description*

<span id="page-69-1"></span>**8.5.1 Eth\_MainFunction**

*Service ID [hex]* 0x20

c*()*

*()*

*Available via* SchM\_Eth.h

when the controller mode changed.c*()*

<span id="page-69-2"></span>**8.6 Expected interfaces**

<span id="page-69-3"></span>**8.6.1 Mandatory Interfaces**

**[SWS\_Eth\_00119]** d

**[SWS\_Eth\_00171]** d

out. Triggered by previous <EthDrv>\_SetController Mode call. Can directly be called within the trigger

issues reception indications in polling mode.

polling mode. It checks also for transceiver state

specific Ethernet frame, which results in providing the management information retrieved during Eth

data pointer for management information and stores it for later use in EthSwt\_EthRxFinishedIndication().

communication (frame shall be handled by switch according to the common address resolution behavior) and stores the information for processing

of EthSwt\_EthTxFinishedIndication().

Swt\_EthRxProcessFrame().

management information.

specific Ethernet frame.

Ethernet frame.

channel.

4

EthIf\_CtrlModeIndication EthIf.h Called asynchronously when mode has been read

EthIf\_GetVersionInfo EthIf.h Returns the version information of this module EthIf\_MainFunctionRx SchM\_EthIf.h The function checks for new received frames and

EthIf\_MainFunctionTx SchM\_EthIf.h The function issues transmission confirmations in

EthIf\_RxIndication EthIf.h Handles a received frame received by the indexed

SchM\_Enter\_Eth SchM\_<Mip>.h Invokes the SchM\_Enter function to enter a module

SchM\_Exit\_Eth SchM\_<Mip>.h Invokes the SchM\_Exit function to exit an exclusive

This chapter defines all interfaces required to fulfill an optional functionality of the mod-

EthSwt\_EthRxProcessFrame EthSwt\_Eth.h Function inspects the Ethernet frame passed by the

EthSwt\_EthTxAdaptBufferLength EthSwt\_Eth.h Modifies the buffer length to be able to insert

EthSwt\_EthTxFinishedIndication EthSwt\_Eth.h Indication for a finished transmit process for a

EthSwt\_EthTxPrepareFrame EthSwt\_Eth.h Prepares the Ethernet frame for common Ethernet

EthSwt\_EthTxProcessFrame EthSwt\_Eth.h Function inserts management information into the

Icu\_DisableNotification Icu.h This function disables the notification of a channel. Icu\_EnableNotification Icu.h This function enables the notification on the given

5

71 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

Det\_ReportError Det.h Service to report development errors. EthSwt\_EthRxFinishedIndication EthSwt\_Eth.h Indication for a finished receive process for a

EthIf\_TxConfirmation EthIf.h Confirms frame transmission by the indexed

functions.

changes.

controller

controller

area.

local exclusive area.

*API Function Header File Description*

*API Function Header File Description*

c*()*

ule.

<span id="page-70-0"></span>**8.6.2 Optional Interfaces**

**[SWS\_Eth\_00120]** d

from an IB SPI Handler/Driver Channel specified by

for the EB SPI Handler/Driver Channel specified.

Handler/Driver Channel specified by parameter.

4

Spi\_ReadIB Spi.h Service for reading synchronously one or more data

Spi\_SetupEB Spi.h Service to setup the buffers and the length of data

Spi\_WriteIB Spi.h Service for writing one or more data to an IB SPI

• **Don't care:** reentrancy of interface not relevant for this module (in general it is in

72 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

Spi\_SyncTransmit Spi.h Service to transmit data on the SPI bus

module status.

parameter.

Spi\_GetStatus Spi.h Service returns the SPI Handler/Driver software

*API Function Header File Description*

The Ethernet Driver does not use configurable interfaces.

• **Reentrant:** interface is expected to be reentrant

c*()*

<span id="page-71-0"></span>**8.6.3 Configurable interfaces**

this case not reentrant).

Terms and definitions:

<span id="page-72-0"></span>**9 Sequence diagrams**

Interface.

The usage of the Ethernet Driver is depicted in the sequence diagrams of the Ethernet

73 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

<span id="page-73-0"></span>**10 Configuration specification**

<span id="page-73-1"></span>**10.1 How to read this chapter**

*SWS\_BSWGeneral* [\[3\]](#page-11-5).

*[BSW\\_00159\)](#page-15-13)*

<span id="page-73-3"></span>**10.2.1 Eth**

Eth.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10](#page-73-0) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-73-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

**[SWS\_Eth\_00257]** dThe Ethernet Driver module shall reject configurations with parti-

**[SWS\_Eth\_00258]** dIf the driver manages several Ethernet controllers and if a subset of these controllers share peripheral resources or are somehow coupled (E.g. Communication control can only be done globally for all controllers), Ethernet driver shall emulate independent controllers to the upper layers. The coordination (E.g. Commu-

<span id="page-73-4"></span>**[SWS\_Eth\_00296]**{DRAFT} dThe code configuration of the Eth module is Ethernet controller specific. If the Ethernet controller is sited on-chip, the code generation tool for the Eth module is microcontroller specific. If the Ethernet controller is an external device (i.e. MACPHY), the generation tool must not be microcontroller specific.c*[\(SRS\\_-](#page-15-13)*

<span id="page-73-5"></span>5

74 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

intend to leave Chapter [10](#page-73-0) in the specification to guarantee comprehension.

Chapter [10.3](#page-115-0) specifies published information of the module Eth.

<span id="page-73-2"></span>**10.2 Containers and configuration parameters**

tion mappings which are not supported by the implementation.c*()*

nication control) has to be done by the upper layer modules.c*()*

**Description** Configuration of the Eth (Ethernet Driver) module.

of the parameters describe Chapter [1](#page-8-0) and Chapter [8.](#page-34-0)

**SWS Item [ECUC\_Eth\_00038]**

**Module Name** Eth

4

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[EthConfigSet](#page-74-2) 1 This container contains the configuration parameters and sub

**Description** This container contains the configuration parameters and sub containers of the

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

75 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

<span id="page-74-3"></span><span id="page-74-2"></span>AUTOSAR Eth module.

[EthCtrlConfig](#page-74-3) 1..\* Configuration of the individual controller

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of the individual controller

**Description** Enables / Disables SW buffer management

[EthGeneral](#page-109-2) 1 General configuration of Ethernet Driver module

containers of the AUTOSAR Eth module.

**Container Name Multiplicity Scope / Dependency**

**Post-Build Variant Support** true

**SWS Item [ECUC\_Eth\_00015] Container Name** EthConfigSet

**SWS Item [ECUC\_Eth\_00006] Container Name** EthCtrlConfig **Parent Container** [EthConfigSet](#page-74-2)

**SWS Item [ECUC\_Eth\_00071]**

**Type** EcucBooleanParamDef

**Parent Container** [EthCtrlConfig](#page-74-3)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parameter Name** EthCtrlConfigSwBufferHandling

**Included Containers**

<span id="page-74-0"></span>**10.2.2 EthConfigSet**

**Configuration Parameters**

<span id="page-74-1"></span>**10.2.3 EthCtrlConfig**

**Configuration Parameters**

**Included Containers**

**Parent Container** [Eth](#page-73-5)

**SWS Item [ECUC\_Eth\_00012] Parameter Name** EthCtrlEnableMii **Parent Container** [EthCtrlConfig](#page-74-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthCtrlConfig](#page-74-3)

**Scope / Dependency** scope: local

**Parent Container** [EthCtrlConfig](#page-74-3)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00073] Parameter Name** EthCtrlEnableSpiInterface

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00010] Parameter Name** EthCtrlEnableRxInterrupt

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Description** Enables / Disables Media Independent Interface (MII) for transceiver access.

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-75-1"></span>**Post-build time** –

**Description** This optional parameter enables the processing of control data and Ethernet frames

**Link time** –

**Post-build time** –

76 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

the respect of the SPI protocol described in TC6 [26].

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

command.

to TRUE

**Description** Enables / Disables receive interrupt

<span id="page-75-0"></span>Note: In case a MACPHY (external Ethernet controller) is use this parameter has to be enabled to ensure the existence of Eth\_WriteMii and Eth\_ReadMii. Within the function call of Eth\_WriteMii and Eth\_ReadMii, the register access is transformed to an SPI

dependency: This parameter shall be set to TRUE, if EthCtrlEnableSpiInterface is set

over the SPI interface specific for MACPHY device. The use of this parameter implies

**SWS Item [ECUC\_Eth\_00011] Parameter Name** EthCtrlEnableTxInterrupt

**Type** EcucBooleanParamDef

**Description** Enables / Disables transmit interrupt

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

–

–

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

**Link time** –

<span id="page-76-0"></span>**Post-build time** –

**Description** Specifies the instance ID of the configured controller.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

ETH\_MAC\_LAYER\_SPEED\_10G – ETH\_MAC\_LAYER\_SPEED\_10M – ETH\_MAC\_LAYER\_SPEED\_1G –

**Post-build time** – **Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

77 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**Parent Container** [EthCtrlConfig](#page-74-3)

**Scope / Dependency** scope: local

**Parameter Name** EthCtrlIdx **Parent Container** [EthCtrlConfig](#page-74-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [EthCtrlConfig](#page-74-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Range**

**SWS Item [ECUC\_Eth\_00063] Parameter Name** EthCtrlMacLayerSpeed

**Description** Defines the baud rate of the MAC layer.

ETH\_MAC\_LAYER\_ SPEED\_100M

ETH\_MAC\_LAYER\_ SPEED\_2500M

**Type** EcucEnumerationParamDef

**SWS Item [ECUC\_Eth\_00007]**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

s (e.g. GMII, RGMII, SGMII, RvGMII, USGMII)

10-100Mbit/s (e.g. MII, RMII, RvMII, SMII)

MAC layer interface (data) bandwith class

4

**Post-build time** –

REDUCED – REVERSED – SERIAL – STANDARD –

UNIVERSAL\_SERIAL –

**Post-build time** –

**Post-build time** –

**Description** Defines the physical MAC/PHY Ethernet Interface type of the ethernet controller.

ETH\_MAC\_LAYER\_TYPE\_

XXGMII

**Scope / Dependency** scope: ECU

**Parent Container** [EthCtrlConfig](#page-74-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00039] Parameter Name** EthCtrlMacLayerType **Parent Container** [EthCtrlConfig](#page-74-3)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**Range**

**SWS Item [ECUC\_Eth\_00062] Parameter Name** EthCtrlMacLayerSubType

**Type** EcucEnumerationParamDef

**Description** Defines the MAC layer subtype of a switch port

**Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

ETH\_MAC\_LAYER\_TYPE\_XGMII MAC layer interface (data) bandwith class 1Gbit/

ETH\_MAC\_LAYER\_TYPE\_XMII MAC layer interface (data) bandwith class

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

78 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

10Gbit/s

**SWS Item [ECUC\_Eth\_00020] Parameter Name** EthCtrlPhyAddress **Parent Container** [EthCtrlConfig](#page-74-3)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Length** 17-17 **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [EthCtrlConfig](#page-74-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_Eth\_00065] Parameter Name** EthCtrlEcucPartitionRef

**Type** Reference to EcucPartition

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

byte order.

**Description** Specifies the unique 48-bit physical address (MAC address) of the controller in network

Regular Expression: [0-9a-fA-F]{2}[[:-][0-9a-fA-F]{2}]{5}

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

referenced is a subset of the ECUC partitions where the Ethernet driver is mapped to.

use). Configured only if EthCtrlEnableSpiInterface is set to

**Description** Maps the Ethernet controller to zero or one ECUC partitions. The ECUC partition

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[EthCtrlConfigEgress](#page-81-1) 1 Configuration of one Ethernet controler egress behavior. [EthCtrlConfigIngress](#page-93-1) 1 Configuration of one Ethernet controler ingress behavior. [EthCtrlConfigSpiConfiguration](#page-98-1) 0..\* SPI Interface configuration of one Ethernet controller (MACPHY

TRUE.

5

79 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

can be extended by vendor-specific error references.

4

[EthDemEventParameterRefs](#page-105-1) 0..1 Container for the references to DemEventParameter elements

**[SWS\_Eth\_00260]** dThe ECUC partitions referenced by EthCtrlEcucPartitionRef shall

**[SWS\_Eth\_00261]** dEthCtrlConfig, EthTrcvConfig and EthSwtConfig (if existent in configuration) of one communication channel shall all reference the same ECUC partition.c

**[SWS\_Eth\_CONSTR\_00001]** dIf EthCtrlEcucPartitionRef references one or more ECUC partitions, EthCtrlEcucPartitionRef shall have a multiplicity of one and reference

80 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

be a subset of the ECUC partitions referenced by EthEcucPartitionRef.c*()*

**Container Name Multiplicity Scope / Dependency**

one of these ECUC partitions as well.c*()*

**Included Containers**

*()*

EthCtrlEnableRxInterrupt: EcucBooleanParamDef

EthCtrlPhyAddress: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1 maxLength = 17 minLength = 17

+parameter

+parameter

+subContainer

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+parameter

+destination

+literal

EthCtrlConfigEgress: EcucParamConfContainerDef

> ETH\_MAC\_LAYER\_TYPE\_XXGMII: EcucEnumerationLiteralDef

STANDARD: EcucEnumerationLiteralDef REDUCED: EcucEnumerationLiteralDef

REVERSED: EcucEnumerationLiteralDef SERIAL: EcucEnumerationLiteralDef

> UNIVERSAL\_SERIAL: EcucEnumerationLiteralDef

ETH\_MAC\_LAYER\_SPEED\_10M: EcucEnumerationLiteralDef ETH\_MAC\_LAYER\_SPEED\_100M: EcucEnumerationLiteralDef

ETH\_MAC\_LAYER\_SPEED\_1G: EcucEnumerationLiteralDef

ETH\_MAC\_LAYER\_SPEED\_2500M: EcucEnumerationLiteralDef

ETH\_MAC\_LAYER\_SPEED\_10G: EcucEnumerationLiteralDef EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthCtrlEnableSpiInterface: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

ETH\_MAC\_LAYER\_TYPE\_XGMII: EcucEnumerationLiteralDef

ETH\_MAC\_LAYER\_TYPE\_XMII: EcucEnumerationLiteralDef

EthCtrlConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthCtrlIdx: EcucIntegerParamDef

symbolicNameValue = true

EthCtrlEnableTxInterrupt: EcucBooleanParamDef

EthCtrlEnableMii: EcucBooleanParamDef

EthCtrlMacLayerType: EcucEnumerationParamDef

EthCtrlMacLayerSubType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+reference

EthCtrlMacLayerSpeed: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthCtrlEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

EthCtrlConfigSwBufferHandling: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.1: Overview EthCtrlConfig configuration**

81 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

EthCtrlConfigIngress: EcucParamConfContainerDef

min = 0 max = 255

+parameter

+subContainer

+parameter

+parameter

+parameter

<span id="page-81-0"></span>**10.2.4 EthCtrlConfigEgress**

**Configuration Parameters**

**Value Configuration Class**

**Included Containers**

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00046] Container Name** EthCtrlConfigEgress **Parent Container** [EthCtrlConfig](#page-74-3)

**SWS Item [ECUC\_Eth\_00052]**

**Parent Container** [EthCtrlConfigEgress](#page-81-1)

**Parameter Name** EthCtrlConfigEgressLastSchedulerRef

**Type** Reference to [EthCtrlConfigScheduler](#page-91-2)

**Container Name Multiplicity Scope / Dependency**

[EthCtrlConfigEgressFifo](#page-83-1) 0..\* Represents a Fifo at the egress side.

[EthCtrlConfigEgressQueue](#page-85-1) 1..8 Represents a queue at the egress side.

[EthCtrlConfigScheduler](#page-91-2) 1..\* Represents a Scheduler on the egress side. [EthCtrlConfigShaper](#page-92-1) 0..\* Represents a Shaper an the egress side.

**Description** Configuration of one Ethernet controler egress behavior.

**Description** Reference to the scheduler which is the last in the egress structure.

**Link time** –

**Post-build time** –

<span id="page-81-1"></span>**Pre-compile time** X All Variants

**Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

82 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**Tags:** atp.Status=draft

EthCtrlConfigShaperIdleSlope: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthCtrlConfigShaperMaxCredit: EcucIntegerParamDef lowerMultiplicity = 1 upperMultiplicity = 1

EthCtrlConfigShaperMinCredit: EcucIntegerParamDef lowerMultiplicity = 1 upperMultiplicity = 1

EthCtrlConfigEgressFifoPriorityAssignment: EcucIntegerParamDef

EthCtrlConfigEgressFifoBufLenByte: EcucIntegerParamDef

EthCtrlConfigEgressFifoBufTotal: EcucIntegerParamDef

EthCtrlConfigEgressFifoIdx: EcucIntegerParamDef

EthCtrlConfigShaperPredecessorFifoRef: EcucReferenceDef

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65535

min = 0 max = 65535

min = 0 max = 255

+destination

+parameter

+parameter

+parameter

**Figure 10.2: Overview EthCtrlConfigEgress configuration - OBSOLETE**

83 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

+parameter

+reference

+parameter

+parameter

+parameter

EthCtrlConfigEgressFifo: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthCtrlConfigShaper: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthCtrlConfigEgress: EcucParamConfContainerDef

+subContainer

+subContainer

EthCtrlConfigSchedulerPredecessorRef: EcucChoiceReferenceDef

+reference

EthCtrlConfigEgress: EcucParamConfContainerDef

+reference

+destination

+subContainer

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Range** 0 .. 65535

**Multiplicity Configuration Class**

**Configuration Parameters**

+subContainer

EthCtrlConfigEgressLastSchedulerRef: EcucReferenceDef

> EthCtrlConfigSchedulerPredecessor: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+destination

+destination

<span id="page-83-1"></span>**Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

84 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

EthCtrlConfigSchedulerPredecessorOrder: EcucIntegerParamDef

+parameter

**Figure 10.3: Overview EthCtrlConfigEgress configuration - DRAFT**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

EthCtrlConfigScheduler: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthCtrlConfigEgressQueue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 8

<span id="page-83-0"></span>**10.2.4.1 EthCtrlConfigEgressFifo - OBSOLETE**

**Description** Represents a Fifo at the egress side.

**SWS Item [ECUC\_Eth\_00047]** (Obsolete) **Container Name** EthCtrlConfigEgressFifo **Parent Container** [EthCtrlConfigEgress](#page-81-1)

**SWS Item [ECUC\_Eth\_00051]** (Obsolete) **Parameter Name** EthCtrlConfigEgressFifoBufLenByte

**Description** Length of Fifo elements in bytes.

**Parent Container** [EthCtrlConfigEgressFifo](#page-83-1)

**Type** EcucIntegerParamDef

4

**Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

85 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**SWS Item [ECUC\_Eth\_00049]** (Obsolete)

**Description** Message egress prority assignment.

**Parent Container** [EthCtrlConfigEgressFifo](#page-83-1)

**Type** EcucIntegerParamDef

**Parameter Name** EthCtrlConfigEgressFifoPriorityAssignment

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00048]** (Obsolete) **Parameter Name** EthCtrlConfigEgressFifoIdx **Parent Container** [EthCtrlConfigEgressFifo](#page-83-1) **Description** Egress Fifo index.

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_Eth\_00050]** (Obsolete) **Parameter Name** EthCtrlConfigEgressFifoBufTotal

**Parent Container** [EthCtrlConfigEgressFifo](#page-83-1) **Description** Fifo buffer count.

**Type** EcucIntegerParamDef

<span id="page-84-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

4

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

<span id="page-85-0"></span>**10.2.4.2 EthCtrlConfigEgressQueue - DRAFT**

**Description** Represents a queue at the egress side.

**Parameter Name** EthCtrlConfigEgressQueueBufLenByte

**Description** Defines the length of one queue element in bytes.

**Tags:** atp.Status=draft

<span id="page-85-1"></span>**Tags:** atp.Status=draft

**SWS Item [ECUC\_Eth\_00090] Container Name** EthCtrlConfigEgressQueue **Parent Container** [EthCtrlConfigEgress](#page-81-1)

**SWS Item [ECUC\_Eth\_00092]**

**Type** EcucIntegerParamDef

**Parent Container** [EthCtrlConfigEgressQueue](#page-85-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00093]**

**Type** EcucIntegerParamDef

**Parameter Name** EthCtrlConfigEgressQueueBufTotal

**Description** Defines the count of queue elements for one queue.

**Tags:** atp.Status=draft

5

86 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**Parent Container** [EthCtrlConfigEgressQueue](#page-85-1)

**Multiplicity Configuration Class**

**Configuration Parameters**

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

side.

87 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

1 Represents the transmission selection of a queue at the egress

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00091]**

**Parameter Name** EthCtrlConfigEgressQueueIdx **Parent Container** [EthCtrlConfigEgressQueue](#page-85-1) **Description** Defines the queue index.

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..8

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

[EthCtrlConfigEgressQueue](#page-87-1) [TransmissionSelection](#page-87-1)

**SWS Item [ECUC\_Eth\_00094]**

**Type** EcucIntegerParamDef

**Parent Container** [EthCtrlConfigEgressQueue](#page-85-1)

**Parameter Name** EthCtrlConfigEgressQueuePriorityAssignment

**Description** Defines the egress queue priority assignment.

**Container Name Multiplicity Scope / Dependency**

**Tags:** atp.Status=draft

**Value Configuration Class**

Ethernet frames are selected from the egress queue for transmission according the asynchronous traffic shaping algorithm.

Ethernet frames are selected from the egress queue for transmission according the credit

Ethernet frames are selected from the egress queue for transmission according the enhanced

<span id="page-87-2"></span>Ethernet frames are selected from the egress queue for transmission in an unshaped manner. Please note: IEEE802.1Q uses the term "strict priority". Term "UNSHAPED" is used to avoid confusion with strict priority in context of EthCtrl

**Tags:** atp.Status=draft

based shaping algorithm. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

ConfigScheduler. **Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

88 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

dependency: If EthCtrlConfigSwBufferHandling is set to TRUE, then EthCtrlConfig EgressQueueTransmissionSelectionAlgorithm shall be set to ETH\_TRANSMISSION\_

transmission selection algorithm.

<span id="page-87-0"></span>**10.2.4.3 EthCtrlConfigEgressQueueTransmissionSelection - DRAFT**

**Description** Represents the transmission selection of a queue at the egress side.

**Description** Represents the transmission selection of a queue at the egress side.

<span id="page-87-1"></span>**Tags:** atp.Status=draft

**Parameter Name** EthCtrlConfigEgressQueueTransmissionSelectionAlgorithm

**Tags:** atp.Status=draft

ETH\_TRANSMISSION\_ SELECTION\_ATS

ETH\_TRANSMISSION\_ SELECTION\_CBS

ETH\_TRANSMISSION\_ SELECTION\_ETS

ETH\_TRANSMISSION\_ SELECTION\_UNSHAPED

**Default value** [ETH\\_TRANSMISSION\\_SELECTION\\_UNSHAPED](#page-87-2)

SELECTION\_CBS.

**Parent Container** [EthCtrlConfigEgressQueueTransmissionSelection](#page-87-1)

**Container Name** EthCtrlConfigEgressQueueTransmissionSelection

**SWS Item [ECUC\_Eth\_00100]**

**SWS Item [ECUC\_Eth\_00106]**

**Type** EcucEnumerationParamDef

**Configuration Parameters**

**Range**

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parent Container** [EthCtrlConfigEgressQueue](#page-85-1)

transmission selection algorithm for an queue at the egress side. This configuration is used if the EthCtrlConfigEgressQueue

0..1 Represents the configuration of a credit based shaper

This configuration is used if the EthCtrlConfigEgressQueueTransmissionSelection

Note: this parameter maps to IEEE802.1Q parameter "ieee8021FqtssAdminIdleSlope

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-88-1"></span>**Tags:** atp.Status=draft

<span id="page-88-0"></span>**10.2.4.4 EthCtrlConfigEgressQueueTransmissionSelectionCBSConfig - DRAFT**

**Description** Represents the configuration of a credit based shaper transmission selection algorithm

Ms" and "ieee8021FqtssAdminIdleSlopeLs".

5

89 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

Algorithm is set to ETH\_TRANSMISSION\_SELECTION\_CBS.

**Container Name** EthCtrlConfigEgressQueueTransmissionSelectionCBSConfig

**Tags:** atp.Status=draft

**Parameter Name** EthCtrlConfigEgressQueueCreditBasedShaperIdleSlope **Parent Container** [EthCtrlConfigEgressQueueTransmissionSelectionCBSConfig](#page-88-1) **Description** Defines the increase of credit in bits per second for the AVB shaper.

**Tags:** atp.Status=draft

**Parameter Name** EthCtrlConfigEgressQueueCreditBasedShaperMaxCredit **Parent Container** [EthCtrlConfigEgressQueueTransmissionSelectionCBSConfig](#page-88-1)

for an queue at the egress side.

**Parent Container** [EthCtrlConfigEgressQueueTransmissionSelection](#page-87-1)

TransmissionSelectionAlgorithm is set to ETH\_ TRANSMISSION\_SELECTION\_CBS.

**Included Containers**

[EthCtrlConfigEgressQueue](#page-88-1) [TransmissionSelectionCBSConfig](#page-88-1)

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_Eth\_00101]**

**SWS Item [ECUC\_Eth\_00103]**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00102]**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Defines the maximum amount of credits that can be accumulated for a queue.

**Link time** –

**Post-build time** –

**Description** Defines the minimum amount of credits that can be accumulated for a queue.

**Link time** –

**Post-build time** –

5

90 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**Tags:** atp.Status=draft

**Parameter Name** EthCtrlConfigEgressQueueCreditBasedShaperMinCredit **Parent Container** [EthCtrlConfigEgressQueueTransmissionSelectionCBSConfig](#page-88-1)

**Tags:** atp.Status=draft

**Parameter Name** EthCtrlConfigEgressQueueCreditBasedShaperSendSlope **Parent Container** [EthCtrlConfigEgressQueueTransmissionSelectionCBSConfig](#page-88-1)

**Tags:** atp.Status=draft

**Description** Defines the send slope of queue at egress side.

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**SWS Item [ECUC\_Eth\_00105]**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00104]**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

EthCtrlConfigEgressQueuePriorityAssignment: EcucIntegerParamDef

EthCtrlConfigEgressQueueCreditBasedShaperSendSlope: EcucIntegerParamDef

EthCtrlConfigEgressQueueCreditBasedShaperMaxCredit: EcucIntegerParamDef

EthCtrlConfigEgressQueueCreditBasedShaperIdleSlope: EcucIntegerParamDef

EthCtrlConfigEgressQueueCreditBasedShaperMinCredit: EcucIntegerParamDef

max = 18446744073709551615 lowerMultiplicity = 0 upperMultiplicity = 1

ETH\_TRANSMISSION\_SELECTION\_UNSHAPED: EcucEnumerationLiteralDef ETH\_TRANSMISSION\_SELECTION\_CBS: EcucEnumerationLiteralDef ETH\_TRANSMISSION\_SELECTION\_ETS: EcucEnumerationLiteralDef ETH\_TRANSMISSION\_SELECTION\_ATS: EcucEnumerationLiteralDef

max = 18446744073709551615 lowerMultiplicity = 0 upperMultiplicity = 1

max = 18446744073709551615

max = 18446744073709551615 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0

+literal

+literal

+literal

+literal

**Figure 10.4: Overview EthCtrlConfigEgressQueue configuration - DRAFT**

91 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

min = 0

min = 0

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0

EthCtrlConfigEgressQueueBufLenByte: EcucIntegerParamDef

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 8

min = 0 max = 65535

4

**Link time** –

**Post-build time** –

EthCtrlConfigEgressQueueIdx: EcucIntegerParamDef

symbolicNameValue = true

EthCtrlConfigEgressQueueBufTotal: EcucIntegerParamDef

min = 0 max = 255

min = 0 max = 65535

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

+subContainer

+subContainer

+parameter

EthCtrlConfigEgress: EcucParamConfContainerDef

EthCtrlConfigEgressQueue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 8

EthCtrlConfigEgressQueueTransmissionSelection: EcucParamConfContainerDef

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

EthCtrlConfigEgressQueueTransmissionSelectionCBSConfig: EcucParamConfContainerDef

+parameter

+parameter

EthCtrlConfigEgressQueueTransmissionSelectionAlgorithm: EcucEnumerationParamDef defaultValue = ETH\_TRANSMISSION\_SELECTION\_UNSHAPED

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-91-3"></span><span id="page-91-2"></span>1..\* Defines an ordered list of predecessors for this scheduler.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Type** Choice reference to [ [EthCtrlConfigEgressFifo,](#page-83-1) [EthCtrlConfigEgressQueue,](#page-85-1) [EthCtrl](#page-91-2) [ConfigScheduler,](#page-91-2) [EthCtrlConfigShaper](#page-92-1) ]

**Link time** –

**Post-build time** –

5

92 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**Pre-compile time** X All Variants

<span id="page-91-0"></span>**10.2.4.5 EthCtrlConfigScheduler**

**Configuration Parameters**

**Included Containers**

[EthCtrlConfigScheduler](#page-91-3)

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00056]**

**Parameter Name** EthCtrlConfigSchedulerPredecessorRef **Parent Container** [EthCtrlConfigSchedulerPredecessor](#page-91-3)

**Description** Choice reference to the scheduler predecessor.

**Value Configuration Class**

[Predecessor](#page-91-3)

**SWS Item [ECUC\_Eth\_00053] Container Name** EthCtrlConfigScheduler **Parent Container** [EthCtrlConfigEgress](#page-81-1)

**Description** Represents a Scheduler on the egress side.

**Container Name Multiplicity Scope / Dependency**

<span id="page-91-1"></span>**10.2.4.6 EthCtrlConfigSchedulerPredecessor**

**Container Name** EthCtrlConfigSchedulerPredecessor

**Parameter Name** EthCtrlConfigSchedulerPredecessorOrder **Parent Container** [EthCtrlConfigSchedulerPredecessor](#page-91-3)

**Description** Defines the order of the scheduler predecessors.

**Description** Defines an ordered list of predecessors for this scheduler.

**SWS Item [ECUC\_Eth\_00054]**

**SWS Item [ECUC\_Eth\_00055]**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parent Container** [EthCtrlConfigScheduler](#page-91-2)

4

**Scope / Dependency** scope: local

<span id="page-92-0"></span>**10.2.4.7 EthCtrlConfigShaper**

**SWS Item [ECUC\_Eth\_00057]** (Obsolete)

**SWS Item [ECUC\_Eth\_00058]** (Obsolete) **Parameter Name** EthCtrlConfigShaperIdleSlope

**Description** Represents a Shaper an the egress side.

<span id="page-92-1"></span>**Tags:** atp.Status=obsolete

**Description** Defines the increase of credit in bits per second for the AVB shaper. **Tags:** atp.Status=obsolete

**Description** Maximum amount of credits that can be accumulated for a queue. **Tags:** atp.Status=obsolete

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

93 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**Container Name** EthCtrlConfigShaper **Parent Container** [EthCtrlConfigEgress](#page-81-1)

**Parent Container** [EthCtrlConfigShaper](#page-92-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00069]** (Obsolete) **Parameter Name** EthCtrlConfigShaperMaxCredit

**Parent Container** [EthCtrlConfigShaper](#page-92-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**SWS Item [ECUC\_Eth\_00070]** (Obsolete) **Parameter Name** EthCtrlConfigShaperMinCredit

**Description** Minimum amount of credits in bytes that can be accumulated for a queue.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

<span id="page-93-1"></span>**Tags:** atp.Status=obsolete

**Tags:** atp.Status=draft

94 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**Link time** –

**Post-build time** –

**Tags:** atp.Status=obsolete

**Parent Container** [EthCtrlConfigShaper](#page-92-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-93-0"></span>**10.2.5 EthCtrlConfigIngress**

**SWS Item [ECUC\_Eth\_00040] Container Name** EthCtrlConfigIngress **Parent Container** [EthCtrlConfig](#page-74-3)

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00059]** (Obsolete)

**Parent Container** [EthCtrlConfigShaper](#page-92-1)

**Parameter Name** EthCtrlConfigShaperPredecessorFifoRef

**Type** Reference to [EthCtrlConfigEgressFifo](#page-83-1)

**Description** Reference to the fifo which is the predecessor for this shaper. **Tags:** atp.Status=obsolete

**Description** Configuration of one Ethernet controler ingress behavior.

[EthCtrlConfigIngressFifo](#page-94-1) 0..\* Represents a Fifo at the ingress side.

[EthCtrlConfigIngressQueue](#page-96-1) 0..\* Represents a queue at the ingress side.

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

<span id="page-94-0"></span>**10.2.5.1 EthCtrlConfigIngressFifo - OBSOLETE**

**Description** Represents a Fifo at the ingress side.

<span id="page-94-1"></span>**Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

95 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**SWS Item [ECUC\_Eth\_00041]** (Obsolete) **Container Name** EthCtrlConfigIngressFifo **Parent Container** [EthCtrlConfigIngress](#page-93-1)

**SWS Item [ECUC\_Eth\_00045]** (Obsolete) **Parameter Name** EthCtrlConfigIngressFifoBufLenByte

**Parent Container** [EthCtrlConfigIngressFifo](#page-94-1) **Description** Length of Fifo elements in bytes.

**Type** EcucIntegerParamDef

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00043]** (Obsolete) **Parameter Name** EthCtrlConfigIngressFifoIdx **Parent Container** [EthCtrlConfigIngressFifo](#page-94-1)

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00044]** (Obsolete) **Parameter Name** EthCtrlConfigIngressFifoBufTotal

**Parent Container** [EthCtrlConfigIngressFifo](#page-94-1) **Description** Fifo buffer count.

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Configuration Parameters**

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

96 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** Ingress Fifo index.

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Eth\_00042]** (Obsolete)

**Parent Container** [EthCtrlConfigIngressFifo](#page-94-1)

**Type** EcucIntegerParamDef

**Parameter Name** EthCtrlConfigIngressFifoPriorityAssignment

**Description** Message ingress prority assignment.

EthCtrlConfigIngressFifoPriorityAssignment: EcucIntegerParamDef

EthCtrlConfigIngressFifoIdx: EcucIntegerParamDef

EthCtrlConfigIngressFifoBufLenByte: EcucIntegerParamDef

EthCtrlConfigIngressFifoBufTotal: EcucIntegerParamDef

symbolicNameValue = true

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65535

min = 0 max = 65535

+parameter

+parameter

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

97 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**Figure 10.5: Overview EthCtrlConfigIngress configuration - OBSOLETE**

+parameter

+parameter

min = 0 max = 255

EthCtrlConfigIngress: EcucParamConfContainerDef

+subContainer

<span id="page-96-0"></span>**10.2.5.2 EthCtrlConfigIngressQueue - DRAFT**

**Description** Represents a queue at the ingress side.

**Parameter Name** EthCtrlConfigIngressQueueBufLenByte

**Description** Defines the length of one queue element in bytes.

**Tags:** atp.Status=draft

<span id="page-96-1"></span>**Tags:** atp.Status=draft

**SWS Item [ECUC\_Eth\_00095] Container Name** EthCtrlConfigIngressQueue **Parent Container** [EthCtrlConfigIngress](#page-93-1)

**SWS Item [ECUC\_Eth\_00099]**

**Type** EcucIntegerParamDef

**Parent Container** [EthCtrlConfigIngressQueue](#page-96-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Configuration Parameters**

EthCtrlConfigIngressFifo: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

**SWS Item [ECUC\_Eth\_00098]**

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..8

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**SWS Item [ECUC\_Eth\_00097]**

**Type** EcucIntegerParamDef

**Parent Container** [EthCtrlConfigIngressQueue](#page-96-1)

**Parameter Name** EthCtrlConfigIngressQueuePriorityAssignment

**Description** Defines the ingress queue priority assignment.

**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

98 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00096]**

**Parameter Name** EthCtrlConfigIngressQueueIdx **Parent Container** [EthCtrlConfigIngressQueue](#page-96-1) **Description** Defines the queue index.

**Parameter Name** EthCtrlConfigIngressQueueBufTotal

**Description** Defines the count of queue elements for one queue.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

**Parent Container** [EthCtrlConfigIngressQueue](#page-96-1)

EthCtrlConfigIngressQueuePriorityAssignment: EcucIntegerParamDef

EthCtrlConfigIngressQueueIdx: EcucIntegerParamDef

EthCtrlConfigIngressQueueBufLenByte: EcucIntegerParamDef

EthCtrlConfigIngressQueueBufTotal: EcucIntegerParamDef

symbolicNameValue = true

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 8

min = 0 max = 65535

interface. Note: The chunk is the basic element for data transaction over the SPI which can be a section of an Ethernet frame or management command. The configured value

min = 0 max = 65535

min = 0 max = 255

4

EthCtrlConfigIngressQueue: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Scope / Dependency** scope: local

**No Included Containers**

EthCtrlConfigIngress: EcucParamConfContainerDef

+subContainer

<span id="page-98-0"></span>**10.2.6 EthCtrlConfigSpiConfiguration**

**SWS Item [ECUC\_Eth\_00074]**

**SWS Item [ECUC\_Eth\_00079]**

**Type** EcucIntegerParamDef

**Parameter Name** EthCtrlConfigSpiChunkPayloadSize **Parent Container** [EthCtrlConfigSpiConfiguration](#page-98-1)

**Parent Container** [EthCtrlConfig](#page-74-3)

**Post-Build Variant Multiplicity** false

**Multiplicity** 1

**Range** 8 .. 64

**Configuration Parameters**

**Container Name** EthCtrlConfigSpiConfiguration

**Post-build time** X VARIANT-POST-BUILD

+parameter

+parameter

+parameter

**Figure 10.6: Overview EthCtrlConfigIngress configuration - DRAFT**

**Description** SPI Interface configuration of one Ethernet controller (MACPHY use). Configured only if EthCtrlEnableSpiInterface is set to TRUE.

**Description** Configures the size of the payload chunks which will be transferred over the SPI

5

99 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

<span id="page-98-1"></span>**Tags:** atp.Status=draft

has to be a multiple of 8. **Tags:** atp.Status=draft

+parameter

4

**Description** Indicates the maximum number of communication retries in case of a failed SPI

**Description** Indicates the maximum time allowed to the Ethernet controller for replying (either

**Pre-compile time** –

5

100 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**Tags:** atp.Status=draft

expected to succeed at first try).

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

communication (applies both to timed out communication and to errors/NACK in the response data). If configured value is '0', no retry is allowed (communication is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

communication is executed at the best of the SPI HW capacity.

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set to TRUE. This parameter exists only if at least one SPI Sequence is referenced.

positively or negatively) to a SPI command. Timeout is configured in seconds. Timeout value of '0' means that no specific timeout is to be used by Ethernet controller and the

**Default value** 64 **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. 0.1] **Default value** – **Post-Build Variant Value** true

**SWS Item [ECUC\_Eth\_00076]**

**Type** EcucFloatParamDef

**Parameter Name** EthCtrlConfigSpiCommTimeout **Parent Container** [EthCtrlConfigSpiConfiguration](#page-98-1)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00075]**

**Type** EcucIntegerParamDef

**Parameter Name** EthCtrlConfigSpiCommRetries **Parent Container** [EthCtrlConfigSpiConfiguration](#page-98-1)

to TRUE.

**Value Configuration Class**

4

**Description** Enables the control data protection. When set, all control data written to and read from

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Configures the CSn Align Receive frame. TRUE: all received Ethernet frames data

**Description** When supported by the HW, enables the cut through mode of frame from the network

5

101 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

transaction when this bit is clear.

**Tags:** atp.Status=draft

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set to TRUE. This parameter exists only if at least one SPI Sequence is referenced.

the MACPHY will be transferred with its complement for detection of bit errors as defined in OA TC6 [26]. FALSE: Control data read/write protection is disabled (unprotected). TRUE: Control data read/write rotection is enabled (protected).

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

shall start at the beginning of the first receive data chunk payload following CSn assertion FALSE: received frames may begin within any receive data chunk of the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**SWS Item [ECUC\_Eth\_00082]**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00085]**

**Type** EcucBooleanParamDef

**Parameter Name** EthCtrlConfigSpiEnableRxCSAlign **Parent Container** [EthCtrlConfigSpiConfiguration](#page-98-1)

**SWS Item [ECUC\_Eth\_00081]**

**Type** EcucBooleanParamDef

**Parent Container** [EthCtrlConfigSpiConfiguration](#page-98-1)

**Parameter Name** EthCtrlConfigSpiEnableControlDataProtection

to TRUE

to TRUE

to the SPI host. **Tags:** atp.Status=draft

**Parameter Name** EthCtrlConfigSpiEnableRxCutThrough

**Parent Container** [EthCtrlConfigSpiConfiguration](#page-98-1)

**Tags:** atp.Status=draft

4

**Description** Configures the zero-align receive frame. TRUE: all received Ethernet frames data shall

**Description** When supported by the HW, enables the transmit data sequence monitoring. FALSE:

sequence bit monitoring enabled.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

102 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

be aligned to start at the beginning of any receive data chunk payload. FALSE: Received frames may begin anywhere within the receive data chunk payload.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

transmit data header sequence bit monitoring disabled. TRUE: transmit data header

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Type** EcucBooleanParamDef

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**SWS Item [ECUC\_Eth\_00080]**

**Type** EcucBooleanParamDef

**Parent Container** [EthCtrlConfigSpiConfiguration](#page-98-1)

**SWS Item [ECUC\_Eth\_00084]**

**Type** EcucBooleanParamDef

to TRUE

to TRUE

**Parameter Name** EthCtrlConfigSpiEnableTransmitDataHdrSequence

**Tags:** atp.Status=draft

**Parameter Name** EthCtrlConfigSpiEnableRxZeroAlign **Parent Container** [EthCtrlConfigSpiConfiguration](#page-98-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Description** Configures the CSn Align Receive frame. TRUE: all received Ethernet frames data

transaction when this bit is clear.

**Tags:** atp.Status=draft

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00089]**

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00086]**

**Type** EcucBooleanParamDef

to TRUE

to TRUE

the network.

**Tags:** atp.Status=draft

**Parameter Name** EthCtrlConfigSpiEnableTxCutThrough

**Parent Container** [EthCtrlConfigSpiConfiguration](#page-98-1)

**Parameter Name** EthCtrlConfigSpiEnableTxChecksum **Parent Container** [EthCtrlConfigSpiConfiguration](#page-98-1)

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

shall start at the beginning of the first receive data chunk payload following CSn assertion FALSE: received frames may begin within any receive data chunk of the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** When supported by the HW, enables the cut through mode of frame from SPI host to

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

103 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

4

**Description** When timestamp supported by the HW, selects size and format of the timestamps. FALSE: 32-bits timestamps TRUE: 64-bit timestamps

**Description** Configures the minimum of available transmit credit before the writing IRQn is

credits 2 = 8 credits 3 = 16 credits

**Tags:** atp.Status=draft

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

asserted. As per OA TC6, this information is notified by the TXC field. 0 = 1 credit 1 = 4

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

104 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 3 **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00083]**

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00087]**

**Type** EcucBooleanParamDef

**Parameter Name** EthCtrlConfigSpiSelectTimeStamp **Parent Container** [EthCtrlConfigSpiConfiguration](#page-98-1)

to TRUE

to TRUE

to TRUE.

**Parameter Name** EthCtrlConfigSpiTransmitCreditThreshold

**Parent Container** [EthCtrlConfigSpiConfiguration](#page-98-1)

**Tags:** atp.Status=draft

SPI sequence. One SPI sequence used by Ethernet controller driver is in exclusive use for it. No other driver is allowed to access this sequence. Ethernet controller driver may use one sequence to access n Ethernet controller hardwares chips of the same type or n sequences are used to access one single Ethernet controller hardware chip. If a Ethernet controller hardware has no SPI interface, there is no instance of this

**Included Containers**

**Configuration Parameters**

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_Eth\_00077] Container Name** EthCtrlConfigSpiSequence **Parent Container** [EthCtrlConfigSpiConfiguration](#page-98-1)

**SWS Item [ECUC\_Eth\_00078]**

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00088]**

**Parameter Name** EthCtrlConfigSpiSequenceName **Parent Container** [EthCtrlConfigSpiSequence](#page-104-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [EthCtrlConfigSpiSequence](#page-104-0)

**Type** EcucBooleanParamDef

**Parameter Name** EthCtrlConfigSpiAccessSynchronous

[EthCtrlConfigSpiSequence](#page-104-0) 0..\* Container gives Ethernet controller driver information about one

container.

**Description** Container gives Ethernet controller driver information about one SPI sequence. One

**Tags:** atp.Status=draft

asynchronous. **Tags:** atp.Status=draft

to TRUE

**Description** This parameter is used to define whether the access to the Spi sequence is

<span id="page-104-0"></span>**Tags:** atp.Status=draft

SPI sequence used by Ethernet controller driver is in exclusive use for it. No other driver is allowed to access this sequence. Ethernet controller driver may use one sequence to access n Ethernet controller hardwares chips of the same type or n sequences are used to access one single Ethernet controller hardware chip. If a Ethernet controller hardware has no SPI interface, there is no instance of this container.

synchronous or asynchronous. true: SPI access is synchronous. false: SPI access is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

105 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Container for the references to DemEventParameter elements which shall be invoked

**Description** Reference to the DemEventParameter which shall be issued when the error "Controller

106 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

vendor-specific error references.

access failed" has occured.

**Type** Symbolic name reference to DemEventParameter

<span id="page-105-1"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

dependency: SpiSequence

**Description** Reference to a Spi sequence configuration container. **Tags:** atp.Status=draft

**Type** Symbolic name reference to SpiSequence

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-105-0"></span>**10.2.7 EthDemEventParameterRefs**

**SWS Item [ECUC\_Eth\_00016]**

**SWS Item [ECUC\_Eth\_00017] Parameter Name** ETH\_E\_ACCESS

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [EthDemEventParameterRefs](#page-105-1)

**Parent Container** [EthCtrlConfig](#page-74-3)

**Container Name** EthDemEventParameterRefs

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**SWS Item [ECUC\_Eth\_00026] Parameter Name** ETH\_E\_ALIGNMENT **Parent Container** [EthDemEventParameterRefs](#page-105-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**SWS Item [ECUC\_Eth\_00029] Parameter Name** ETH\_E\_LATECOLLISION **Parent Container** [EthDemEventParameterRefs](#page-105-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00023] Parameter Name** ETH\_E\_CRC

**Parent Container** [EthDemEventParameterRefs](#page-105-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Reference to the DemEventParameter which shall be issued when the error "Alignment

**Description** Reference to the DemEventParameter which shall be issued when the error "CRC

**Description** Reference to the DemEventParameter which shall be issued when the error "Late

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

107 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

Collisions" has occured.

**Type** Symbolic name reference to DemEventParameter

Failure" has occured.

**Type** Symbolic name reference to DemEventParameter

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

Error" has occured.

**Type** Symbolic name reference to DemEventParameter

4

**Description** Reference to the DemEventParameter which shall be issued when the error "Multiple

**Description** Reference to the DemEventParameter which shall be issued when the error "Oversized

**Description** Reference to the DemEventParameter which shall be issued when the error "receive

5

108 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

frames lost" has occured.

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**Type** Symbolic name reference to DemEventParameter

Collisions" has occured.

Frame" has occured.

**Type** Symbolic name reference to DemEventParameter

**Type** Symbolic name reference to DemEventParameter

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**SWS Item [ECUC\_Eth\_00021]**

**Parameter Name** ETH\_E\_RX\_FRAMES\_LOST **Parent Container** [EthDemEventParameterRefs](#page-105-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00025] Parameter Name** ETH\_E\_OVERSIZEFRAME **Parent Container** [EthDemEventParameterRefs](#page-105-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00028]**

**Parameter Name** ETH\_E\_MULTIPLECOLLISION **Parent Container** [EthDemEventParameterRefs](#page-105-1)

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

4

**Description** Reference to the DemEventParameter which shall be issued when the error "Single

**Description** Reference to the DemEventParameter which shall be issued when the error "Undersized Frame" has occured.

Collisions" has occured.

**Type** Symbolic name reference to DemEventParameter

**Type** Symbolic name reference to DemEventParameter

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Eth\_00024]**

**Parameter Name** ETH\_E\_UNDERSIZEFRAME **Parent Container** [EthDemEventParameterRefs](#page-105-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00027]**

**Parameter Name** ETH\_E\_SINGLECOLLISION **Parent Container** [EthDemEventParameterRefs](#page-105-1)

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

109 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

<span id="page-109-0"></span>**10.2.8 EthGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthGeneral](#page-109-2)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00072] Parameter Name** EthGetRxStatsApi **Parent Container** [EthGeneral](#page-109-2)

**Type** EcucBooleanParamDef

**Description** Enables/Disables Eth\_GetRxStats API.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00035] Parameter Name** EthGetCounterValuesApi

**Type** EcucBooleanParamDef

**Description** Enables / Disables Eth\_GetCounterValues API.

**SWS Item [ECUC\_Eth\_00001]**

**SWS Item [ECUC\_Eth\_00003] Parameter Name** EthDevErrorDetect **Parent Container** [EthGeneral](#page-109-2)

**Type** EcucBooleanParamDef

**Description** General configuration of Ethernet Driver module

**Description** Switches the development error detection and notification on or off.

<span id="page-109-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

<span id="page-109-1"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

110 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**Container Name** EthGeneral **Parent Container** [Eth](#page-73-5)

**SWS Item [ECUC\_Eth\_00061]**

**Type** EcucBooleanParamDef

**Parent Container** [EthGeneral](#page-109-2)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00060] Parameter Name** EthGetTxStatsApi **Parent Container** [EthGeneral](#page-109-2)

**Type** EcucBooleanParamDef

**Description** Enables/Disables Eth\_GetTxStats API.

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthGeneral](#page-109-2)

**Scope / Dependency** scope: local

**Parameter Name** EthIndex **Parent Container** [EthGeneral](#page-109-2)

**Multiplicity** 1

**Range** 0 .. 255

**SWS Item [ECUC\_Eth\_00018]**

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00037] Parameter Name** EthGlobalTimeSupport

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Parameter Name** EthGetTxErrorCounterValuesApi

**Description** Enables/Disables Eth\_GetTxErrorCounterValues API.

<span id="page-110-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

<span id="page-110-0"></span>**Post-build time** –

**Link time** –

<span id="page-110-2"></span>**Post-build time** –

**Description** Enables/Disables the GlobalTime APIs used amongst others by Global Time Synchronization over Ethernet.

**Link time** –

**Post-build time** –

have the Id 0.

**Description** Specifies the InstanceId of this module instance. If only one instance is present it shall

5

111 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

4

**Link time** –

**Post-build time** –

**Description** Specifies the period of main function Eth\_MainFunction in seconds. Ethernet driver

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

112 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

does not require this information but the BSW scheduler.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthGeneral](#page-109-2)

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthGeneral](#page-109-2)

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**SWS Item [ECUC\_Eth\_00004] Parameter Name** EthVersionInfoApi **Parent Container** [EthGeneral](#page-109-2)

**Type** EcucBooleanParamDef

**Description** Enables / Disables version info API

**SWS Item [ECUC\_Eth\_00002] Parameter Name** EthMaxCtrlsSupported

**Type** EcucIntegerParamDef

**Description** Limits the total number of supported controllers.

**Multiplicity** 1

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00022] Parameter Name** EthMainFunctionPeriod

**Type** EcucFloatParamDef

**Value Configuration Class**

4

**Description** Maps the Ethernet driver to zero or multiple ECUC partitions to make the modules API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[SWS\_Eth\_00259]** dThe module will operate as an independent instance in each of

113 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

the partitions, means the called API will only target the partition it is called in.c*()*

[EthCtrlOffloading](#page-114-1) 1 Configuration of hardware offloading features.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

in each of the partitions.

available in this partition. The Ethernet driver will operate as an independent instance

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_Eth\_00064] Parameter Name** EthEcucPartitionRef **Parent Container** [EthGeneral](#page-109-2)

**Type** Reference to EcucPartition

**Container Name Multiplicity Scope / Dependency**

EthMaxCtrlsSupported: EcucIntegerParamDef

EcucBooleanParamDef

EthGetCounterValuesApi: EcucBooleanParamDef

EthGlobalTimeSupport: EcucBooleanParamDef

EthCtrlEnableOffloadChecksumIPv4: EcucBooleanParamDef

EthGetTxErrorCounterValuesApi: EcucBooleanParamDef defaultValue = false

EthCtrlEnableOffloadChecksumICMP: EcucBooleanParamDef

EthCtrlEnableOffloadChecksumTCP: EcucBooleanParamDef

EthCtrlEnableOffloadChecksumUDP: EcucBooleanParamDef

+parameter

+destination

+parameter

+parameter

+parameter

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 1 max = 255

defaultValue = false EthVersionInfoApi:

+parameter

+parameter

+parameter

+parameter

+parameter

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

+reference

+subContainer

+parameter

min = 0 max = INF

EthCtrlOffloading: EcucParamConfContainerDef

> EthEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.7: Overview Eth general configuration**

114 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

EthGetTxStatsApi: EcucBooleanParamDef defaultValue = false

EthGetRxStatsApi: EcucBooleanParamDef defaultValue = false

Eth: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

EthGeneral: EcucParamConfContainerDef

+container

<span id="page-114-0"></span>**10.2.8.1 EthCtrlOffloading**

**Configuration Parameters**

**SWS Item [ECUC\_Eth\_00030] Container Name** EthCtrlOffloading **Parent Container** [EthGeneral](#page-109-2)

**SWS Item [ECUC\_Eth\_00032]**

**Type** EcucBooleanParamDef

**Parent Container** [EthCtrlOffloading](#page-114-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00033]**

**Type** EcucBooleanParamDef

**Parent Container** [EthCtrlOffloading](#page-114-1)

**Parameter Name** EthCtrlEnableOffloadChecksumTCP

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00031]**

**Type** EcucBooleanParamDef

**Parent Container** [EthCtrlOffloading](#page-114-1)

**Parameter Name** EthCtrlEnableOffloadChecksumIPv4

**Value Configuration Class**

**Description** Configuration of hardware offloading features.

**Description** Enables / Disables hardware offloading for ICMP checksums.

**Description** Enables / Disables hardware offloading for IPv4 checksums.

**Description** Enables / Disables hardware offloading for TCP checksums.

<span id="page-114-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

115 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

**Parameter Name** EthCtrlEnableOffloadChecksumICMP

**SWS Item [ECUC\_Eth\_00034]**

**Type** EcucBooleanParamDef

**Parent Container** [EthCtrlOffloading](#page-114-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-115-0"></span>**10.3 Published Information**

**Value Configuration Class**

**No Included Containers**

**Parameter Name** EthCtrlEnableOffloadChecksumUDP

**Description** Enables / Disables hardware offloading for UDP checksums.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral [\[3\]](#page-11-5).

116 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

<span id="page-116-0"></span>**A Not applicable requirements**

117 of 117 Document ID 430: AUTOSAR\_SWS\_EthernetDriver

No items.