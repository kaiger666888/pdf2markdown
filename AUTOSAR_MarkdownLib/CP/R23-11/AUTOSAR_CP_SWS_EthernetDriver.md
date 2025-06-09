**Document Title** Specification of Ethernet Driver

**Document Change History**

• Adaptation to the Deterministic Communication with TSN

• New runtime error and return code

• Support SPI interface for external

• Eth\_GeneralTypes removed from

• EthGetDropCountApi renamed to

• Details MII Read/Right for Clause 22

EthGetCounterValuesApi

• Silent communication added

• EthGetRxStatsApi added

imported module list

• Buffer handling

5

1 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

• WakeOnDataLine

• Editorial changes

• Entrency limitation

• Editorial changes

handling modified

devices

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 430

• 2500Mbit Ethernet Support

defined

published

Switches

into Eth\_Init API

Default Error Tracer

Asynchronous API

Handling Registers

Networks)

5

2 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

• Editorial changes

• IRQ handler API removed

• gPTP Timestamp Support

• Enhanced Production Errors

• Introduction of periodic call to Eth\_SetControllerMode

• Changed Access to Statistic Frame

• Support of VLANs (Virtual Local Area

• Change from Synchronous to

cores

• Eth\_TimeStampQualType base type

• Changed Document Status from final to

• Support of host controllers with multiple

• Asynchronous frame transmission

• Multicast MAC address handling in

• Minor corrections and adaptions

• Quality of Service (QoS) suppor

• Ethernet statistics counter access

• Eth\_ControllerInit functionality merged

• Development Error Tracer renamed to

• Timestamp improvements

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-29 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

• Introduction of Eth\_GeneralTypes.h

• Changes in API of EthIf\_ProvideTxBuffer

• Support of API deviation for asynchronous implementation

and EthIf\_SetPhysAddr

• Removed chapter(s) on change

• Configurable MAC address based

• Detection of lost Ethernet frames

• Description of buffer behaviour in Eth\_SetControllerMode extended

• Further post-build configurable

• Additional development error in Eth\_GetVersionInfo API

• Improved description of 'XxxCtrlIdx'

• 'Instance ID' removed from Version Info (concerns Eth\_GetVersionInfo API)

• Enhanced development error detection for active controller before controller

• Buffer handling enhancement

• Editorial changes

documentation

filtering

access

parameters

semantics

Administration • Initial Release

3 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

4

AUTOSAR Release Management

Administration

Administration

Administration

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-9-0) 10

[2 Acronyms, Abbreviations and Definition](#page-11-0) 12

[3 Related documentation](#page-12-0) 13

[4 Constraints and assumptions](#page-14-0) 15

[5 Dependencies to other modules](#page-15-0) 16

[6 Requirements Tracing](#page-16-0) 17

[7 Functional specification](#page-20-0) 21

5 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

[7.1 Ethernet BSW stack](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.1.1 Switch](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.1.2 External MAC](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.1.3 Indexing scheme](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.1.4 Requirements](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.1.5 Communication](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.1.5.1 Transmission](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . 26 [7.1.5.2 Transmission confirmation](#page-29-0) . . . . . . . . . . . . . . . 30 [7.1.5.3 Reception](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.1.5.4 Hardware supported data transfer](#page-31-0) . . . . . . . . . . 32 [7.1.6 Queue handling](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.1.6.1 Ingress queue](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . 33 [7.1.6.2 Egress queue](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . 37 [7.1.7 Buffer handling](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.1.8 HW Clock Handling](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . 44 [7.1.8.1 HW Timestamping](#page-43-1) . . . . . . . . . . . . . . . . . . . 44 [7.1.8.2 Adjustable PTP HW Clock \(PHC\)](#page-43-2) . . . . . . . . . . . 44 [7.1.8.3 Generation of a Pulse-Per-Second \(PPS\) Signal](#page-46-0) . . 47 [7.1.9 Configuration description](#page-47-0) . . . . . . . . . . . . . . . . . . . . 48 [7.2 Error Classification](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.2.1 Development Errors](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . 49 [7.2.2 Runtime Errors](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 50

[4.1 Limitations](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.2 Applicability to car domains](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . 15

[5.1 Driver Services](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[3.1 Input documents](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [3.2 Related standards and norms](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . 14 [3.3 Related specification](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[2.1 Acronyms and Abbreviations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2 Definitions](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2.1 Hardware supported data transfert](#page-11-3) . . . . . . . . . . . . . . . 12 [2.2.2 Data transfer session handle](#page-11-4) . . . . . . . . . . . . . . . . . . 12

**Contents**

[7.2.3 Transient Faults](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.2.4 Production Errors](#page-49-2) . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.2.5 Extended Production Errors](#page-49-3) . . . . . . . . . . . . . . . . . . . 50

[8 API specification](#page-54-0) 55

6 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

[8.1 Imported types](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [8.2 Type definitions](#page-54-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [8.2.1 Eth\\_ConfigType](#page-54-3) . . . . . . . . . . . . . . . . . . . . . . . . . 55 [8.2.2 Eth\\_ModeType](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.2.3 Eth\\_StateType](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.2.4 Eth\\_FrameType](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . 57 [8.2.5 Eth\\_DataType](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [8.2.6 Eth\\_BufIdxType](#page-56-2) . . . . . . . . . . . . . . . . . . . . . . . . . 57 [8.2.7 Eth\\_RxStatusType](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . 58 [8.2.8 Eth\\_FilterActionType](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . . 58 [8.2.9 Eth\\_TimeStampQualType](#page-57-2) . . . . . . . . . . . . . . . . . . . . 58 [8.2.10 Eth\\_TimeStampType](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . 59 [8.2.11 Eth\\_TimeIntDiffType](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . 59 [8.2.12 Eth\\_RateRatioType](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . 60 [8.2.13 Eth\\_MacVlanType](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . . 60 [8.2.14 Eth\\_CounterType](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . 61 [8.2.15 Eth\\_RxStatsType](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . 63 [8.2.16 Eth\\_TxStatsType](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . 65 [8.2.17 Eth\\_TxErrorCounterValuesType](#page-64-1) . . . . . . . . . . . . . . . . 65 [8.2.18 Eth\\_SpiStatusType](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . 66 [8.2.19 Eth\\_RateDeviationType](#page-66-0) . . . . . . . . . . . . . . . . . . . . . 67 [8.2.20 Eth\\_RateDeviationStatusType](#page-67-0) . . . . . . . . . . . . . . . . . 68 [8.3 Function definitions](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [8.3.1 Eth\\_Init](#page-67-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [8.3.2 Eth\\_SetControllerMode](#page-69-0) . . . . . . . . . . . . . . . . . . . . . 70 [8.3.3 Eth\\_GetControllerMode](#page-70-0) . . . . . . . . . . . . . . . . . . . . . 71 [8.3.4 Eth\\_GetPhysAddr](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.3.5 Eth\\_SetPhysAddr](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . 73 [8.3.6 Eth\\_UpdatePhysAddrFilter](#page-73-0) . . . . . . . . . . . . . . . . . . . 74 [8.3.7 Eth\\_WriteMii](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [8.3.8 Eth\\_ReadMii](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [8.3.9 Eth\\_GetCounterValues](#page-76-0) . . . . . . . . . . . . . . . . . . . . . 77 [8.3.10 Eth\\_GetRxStats](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.3.11 Eth\\_GetTxStats](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.3.12 Eth\\_GetTxErrorCounterValues](#page-79-0) . . . . . . . . . . . . . . . . . 80 [8.3.13 Eth\\_GetSpiStatus](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . 81 [8.3.14 Eth\\_GetCurrentTime](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . 82 [8.3.15 Eth\\_GetCurrentTimeTuple](#page-82-0) . . . . . . . . . . . . . . . . . . . 83 [8.3.16 Eth\\_SetPhcTime](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . 84 [8.3.17 Eth\\_SetPhcCorrection](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . 85 [8.3.18 Eth\\_GetPhcTime](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . . 86

[8.3.19 Eth\\_SetPpsSignalMode](#page-87-0) . . . . . . . . . . . . . . . . . . . . . 88 [8.3.20 Eth\\_EnableEgressTimeStamp](#page-87-1) . . . . . . . . . . . . . . . . . 88 [8.3.21 Eth\\_GetEgressTimeStamp](#page-88-0) . . . . . . . . . . . . . . . . . . . 89 [8.3.22 Eth\\_GetIngressTimeStamp](#page-89-0) . . . . . . . . . . . . . . . . . . . 90 [8.3.23 Eth\\_ProvideTxBuffer](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . 91 [8.3.24 Eth\\_Transmit](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [8.3.25 Eth\\_Receive](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [8.3.26 Eth\\_ImmediateTransmit](#page-94-0) . . . . . . . . . . . . . . . . . . . . . 95 [8.3.27 Eth\\_ReleaseRxBuffer](#page-94-1) . . . . . . . . . . . . . . . . . . . . . . 95 [8.3.28 Eth\\_TxConfirmation](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . 96 [8.3.29 Eth\\_GetVersionInfo](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . 97 [8.4 Callback notifications](#page-96-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 97 [8.5 Scheduled functions](#page-96-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 97 [8.5.1 Eth\\_MainFunction](#page-96-3) . . . . . . . . . . . . . . . . . . . . . . . . 97 [8.6 Expected interfaces](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 98 [8.6.1 Mandatory Interfaces](#page-97-1) . . . . . . . . . . . . . . . . . . . . . . 98 [8.6.2 Optional Interfaces](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . . 99 [8.6.3 Configurable interfaces](#page-99-0) . . . . . . . . . . . . . . . . . . . . . 100 [8.6.3.1 Eth\\_<IngressQueueHandlerFunction>](#page-99-1) . . . . . . . . 100

[9 Sequence diagrams](#page-100-0) 101

[10 Configuration specification](#page-101-0) 102

[10.1 How to read this chapter](#page-101-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 102 [10.2 Containers and configuration parameters](#page-101-2) . . . . . . . . . . . . . . . . . 102 [10.2.1 Eth](#page-101-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 102 [10.2.2 EthConfigSet](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 103 [10.2.3 EthCtrlConfig](#page-102-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 103 [10.2.4 EthCtrlClk and EthClkUnit](#page-110-0) . . . . . . . . . . . . . . . . . . . . 111 [10.2.5 EthCtrlPulsePerSecondConfig](#page-114-0) . . . . . . . . . . . . . . . . . 115 [10.2.6 EthCtrlConfigEgress](#page-116-0) . . . . . . . . . . . . . . . . . . . . . . . 117 [10.2.6.1 EthCtrlConfigEgressFifo - OBSOLETE](#page-118-0) . . . . . . . . 119 [10.2.6.2 EthCtrlConfigEgressQueue - DRAFT](#page-120-0) . . . . . . . . . 121

[10.2.6.3 EthCtrlConfigEgressQueueTransmissionSelection -](#page-122-0)

[10.2.6.5 EthCtrlConfigScheduler](#page-126-0) . . . . . . . . . . . . . . . . 127 [10.2.6.6 EthCtrlConfigSchedulerPredecessor](#page-126-1) . . . . . . . . . 127 [10.2.6.7 EthCtrlConfigShaper](#page-127-0) . . . . . . . . . . . . . . . . . . 128 [10.2.7 EthCtrlConfigIngress](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . 129 [10.2.7.1 EthCtrlConfigIngressFifo - OBSOLETE](#page-131-0) . . . . . . . . 132 [10.2.7.2 EthCtrlConfigIngressQueue - DRAFT](#page-133-0) . . . . . . . . . 134 [10.2.8 EthCtrlConfigSpiConfiguration](#page-140-0) . . . . . . . . . . . . . . . . . 141 [10.2.9 EthDemEventParameterRefs](#page-146-0) . . . . . . . . . . . . . . . . . . 147 [10.2.10 EthGeneral](#page-150-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [10.2.10.1 EthCtrlOffloading](#page-156-0) . . . . . . . . . . . . . . . . . . . . 157

[10.2.6.4 EthCtrlConfigEgressQueueTransmissionSelection](#page-123-0)

7 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

[DRAFT](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . . . 123

[CBSConfig - DRAFT](#page-123-0) . . . . . . . . . . . . . . . . . . 124

[10.3 Published Information](#page-157-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 158

[lease R23-11](#page-159-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 160 [B.1.1 Added Specification Items in R23-11](#page-159-2) . . . . . . . . . . . . . . 160 [B.1.2 Changed Specification Items in R23-11](#page-159-3) . . . . . . . . . . . . 160 [B.1.3 Deleted Specification Items in R23-11](#page-160-0) . . . . . . . . . . . . . 161 [B.1.4 Added Constraints in R23-11](#page-160-1) . . . . . . . . . . . . . . . . . . 161 [B.1.5 Changed Constraints in R23-11](#page-160-2) . . . . . . . . . . . . . . . . 161 [B.1.6 Deleted Constraints in R23-11](#page-160-3) . . . . . . . . . . . . . . . . . 161

[A Not applicable requirements](#page-158-0) 159

[B Change history of AUTOSAR traceable items](#page-159-0) 160

8 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-159-1)

**Known Limitations**

version check will extend the chapter.

Currently, chapter [5](#page-15-0) does not describe the versions of dependent modules. Thus, a

9 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-9-0"></span>**1 Introduction and functional overview**

Basic Software module Ethernet Driver.

This indicates the main task of the Ethernet Driver:

This specification specifies the functionality, API and the configuration of the AUTOSAR

In the AUTOSAR Layered Software Architecture, the Ethernet Driver belongs to the Microcontroller Abstraction Layer, or more precisely, to the Communication Drivers.

Provide to the upper layer (Ethernet Interface) a hardware independent interface comprising multiple equal controllers. This interface shall be uniform for all controllers. Thus, the upper layer (Ethernet Interface) may access the underlying bus system in a uniform manner. The interface provides functionality for initialization, configuration and data transmission. The configuration of the Ethernet Driver however is bus specific,

A single Ethernet Driver module supports only one type of controller hardware, but several controllers of the same type. Additionally, the Ethernet Driver has to be able to be interoperable with the Switch Driver, if it is in a managed mode. In this case, a special treatment of the Ethernet frame might be necessary to fit a specific interpretation by a Switch device afterwards. The Ethernet Driver's prefix requires a unique namespace. The Ethernet Interface can access different controller types using different Ethernet Drivers using this prefix. The decision which driver to use to access a

Figure [1.1](#page-10-0) depicts the lower part of the Ethernet stack. One Ethernet Interface ac-

10 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

since it takes into account the specific features of the communication controller.

particular controller is a configuration parameter of the Ethernet Interface.

cesses several controllers using one or several Ethernet Drivers.

<span id="page-10-0"></span>**Figure 1.1: Ethernet stack module overview**

**Note:** The Ethernet Driver is specified in a way that allows for object code delivery of the code module, following the "one-fits-all" principle, i.e. the entire configuration of the Ethernet Interface can be carried out without modifying any source code. Thus, the configuration of the Ethernet Driver can be carried out largely without detailed knowl-

11 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

edge of the Ethernet Driver software.

provided by Ethernet controllers to access Ethernet

"10BASE-T1x MACPHY Serial interface"

"Automotive Ethernet Sleep/Wake-Up"

<span id="page-11-0"></span>**2 Acronyms, Abbreviations and Definition**

Driver module that are not included in the *AUTOSAR glossary* [\[1\]](#page-12-2).

ISR Interrupt Service Routine

MCG Module Configuration Generator

TCP Transmission Control Protocol UDP User Datagram Protocol

Eth Ethernet Driver (AUTOSAR BSW module) EthIf Ethernet Interface (AUTOSAR BSW module)

OA TC06 OPEN ALLIANCE Technical Committee 6

OA TC10 [\[2\]](#page-12-3) OPEN ALLIANCE Technical Committee 10

PLCA Physical Layer Collision Avoidance - Media acces

A "Hardware supported data transfer" represents a copy action where data is transferred from a source address to an destination address asynchronously by hardware

A "Data transfer session handle" represents an id to identify a specific hardware supported data transfer. This id could be used by hardware to confirm the finalization of

12 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

EthTrcv Ethernet Transceiver Driver (AUTOSAR BSW module)

MACPHY Ethernet controller and PHY integrated in one module

MII Media Independent Interface (standardized Interface

transceivers)

Abbreviation / Acronym: Description: EC Ethernet controller

The glossary below includes acronyms and abbreviations relevant to the Ethernet

<span id="page-11-1"></span>**2.1 Acronyms and Abbreviations**

<span id="page-11-2"></span>**2.2 Definitions**

(e.g. DMA)

the data transfer.

<span id="page-11-3"></span>**2.2.1 Hardware supported data transfert**

<span id="page-11-4"></span>**2.2.2 Data transfer session handle**

<span id="page-12-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-12-3"></span>[2] OPEN Sleep/Wake-up Specification for Automotive Ethernet <http://www.opensig.org/Automotive-Ethernet-Specifications/>

<span id="page-12-4"></span>[3] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-12-6"></span>[5] Specification of Ethernet Transceiver Driver

<span id="page-12-7"></span>[6] Specification of Ethernet Switch Driver

AUTOSAR\_CP\_SRS\_SPALGeneral

<span id="page-12-9"></span>[8] Specification of ECU State Manager

AUTOSAR\_CP\_SRS\_Ethernet

<span id="page-12-13"></span>[12] Specification of Default Error Tracer

<https://www.ieee802.org/3/>

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-12-15"></span>[14] Explanation of Time Sensitive Network features

<https://www.rfc-editor.org/info/rfc2819>

<https://www.ieee802.org/3/>

<span id="page-12-11"></span>[10] IEEE 802.3cg-2019

<span id="page-12-14"></span>[13] IEEE 802.1as-2011

<span id="page-12-16"></span>[15] IEEE 802.3-2015

<span id="page-12-17"></span>[16] STD 59 RFC 2819

<span id="page-12-8"></span>[7] General Requirements on SPAL

AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-12-10"></span>[9] Requirements on Ethernet Support in AUTOSAR

<span id="page-12-12"></span>[11] OPEN ALLIANCE 10BASE-T1S MACPHY Serial interface (Sep 2020)

13 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<http://www.opensig.org/Automotive-Ethernet-Specifications/>

[https://standards.ieee.org/standard/802\\_1AS-2011.html](https://standards.ieee.org/standard/802_1AS-2011.html)

AUTOSAR\_FO\_EXP\_TimeSensitiveNetworkFeatures

<span id="page-12-5"></span>[4] Specification of Ethernet Interface

<span id="page-12-1"></span>**3.1 Input documents**

<span id="page-12-2"></span>[1] Glossary

<span id="page-13-0"></span>**3.2 Related standards and norms**

*General*, [\[3\]](#page-12-4), which is also valid for Ethernet Driver.

AUTOSAR provides a General Specification on Basic Software modules *SWS BSW*

Thus, the specification SWS BSW General shall be considered as additional and re-

14 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-13-1"></span>**3.3 Related specification**

quired specification for Ethernet Driver.

<span id="page-14-0"></span>**4 Constraints and assumptions**

It is not possible to transmit data which exceeds the available buffer size of the used controller. Longer data has to be transmitted using the Internet Protocol (IP) or Trans-

Depending on the Ethernet hardware, it may become necessary that implementations deviate from API specifications in respect to the asynchronous/synchronous behaviour.

The Ethernet BSW stack is intended to be used wherever high data rates are required but no hard real-time is required. Of course, it can also be used for less-demanding

15 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-14-1"></span>**4.1 Limitations**

mission Control Protocol (TCP).

use cases, i.e. for low data rates.

<span id="page-14-2"></span>**4.2 Applicability to car domains**

<span id="page-15-0"></span>**5 Dependencies to other modules**

• Ethernet Transceiver Driver (EthTrcv see [\[5\]](#page-12-6))

components but requires their preceding initialization.

not use any service of other drivers.c*[\(SRS\\_BSW\\_00005\)](#page-16-1)*

• Ethernet Switch Driver (EthSwt, see [\[6\]](#page-12-7))

Modules used by the Ethernet Driver module:

Dependencies to other Modules:

<span id="page-15-1"></span>**5.1 Driver Services**

**Note:** Not in case of MACPHY

port driver.c*[\(SRS\\_BSW\\_00377\)](#page-16-2)*

partly specified in *SWS ECUStateManager* [\[8\]](#page-12-9).

net module.

*[\(SRS\\_BSW\\_00005\)](#page-16-1)*

Modules that use Ethernet Driver module:

• Ethernet Interface (EthIf, see [\[4\]](#page-12-5))

This chapter lists the modules interacting with the Ethernet Driver module.

• BSW Scheduler mechanisms for data consistency and main function handling.

• On certain systems the controller might share resources with other components (e.g. the MCU, Port), and may depend on their configuration. If those resources are within scope of the other modules (e.g. PLL configuration, memory mapping, etc.) the Ethernet Driver module does not take care of configuring those

<span id="page-15-2"></span>**[SWS\_Eth\_00282]**{DRAFT} dIf the Ethernet controller is on-chip, the Eth module shall

<span id="page-15-5"></span>**[SWS\_Eth\_00283]**{DRAFT} dThe function Eth\_Init shall initialize all on-chip hardware resources that are used by the Ethernet controller. The only exception to this is the digital I/O pin configuration (of pins used by Ethernet controller), which is done by the

<span id="page-15-3"></span>**[SWS\_Eth\_00284]**{DRAFT} dThe Mcu module (SPAL see *SPAL General*[\[7\]](#page-12-8)) shall configure register settings that are "shared" with other modules.c*[\(SRS\\_BSW\\_00005\)](#page-16-1)*

**Implementation hint:** The Mcu module shall be initialized before initializing the Ether-

<span id="page-15-4"></span>**[SWS\_Eth\_00285]**{DRAFT} dIf an off-chip Ethernet controller is used (i.e. MACPHY), the Ethernet controller module shall use services of other MCAL drivers (e.g. SPI).c

**Implementation hint:** If the Ethernet driver module uses services of other MCAL drivers (e.g. SPI), it must be ensured that these drivers are up and running before initializing the Ethernet module. The sequence of initialization of different drivers is

16 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

[\[SWS\\_Eth\\_00282\]](#page-15-2) [\[SWS\\_Eth\\_00284\]](#page-15-3)

[\[SWS\\_Eth\\_00248\]](#page-79-1) [\[SWS\\_Eth\\_00252\]](#page-79-2) [\[SWS\\_Eth\\_00292\]](#page-80-1) [\[SWS\\_Eth\\_00364\]](#page-86-0)

[\[SWS\\_Eth\\_00349\]](#page-83-1) [\[SWS\\_Eth\\_00355\]](#page-84-1) [\[SWS\\_Eth\\_00363\]](#page-86-1) [\[SWS\\_Eth\\_00368\]](#page-87-2)

[\[SWS\\_Eth\\_00249\]](#page-79-3) [\[SWS\\_Eth\\_00250\]](#page-79-4) [\[SWS\\_Eth\\_00253\]](#page-80-2) [\[SWS\\_Eth\\_00254\]](#page-80-3) [\[SWS\\_Eth\\_00293\]](#page-80-4) [\[SWS\\_Eth\\_00294\]](#page-80-5)

[\[SWS\\_Eth\\_00313\]](#page-26-0) [\[SWS\\_Eth\\_00314\]](#page-26-1) [\[SWS\\_Eth\\_00315\]](#page-26-2) [\[SWS\\_Eth\\_00316\]](#page-27-0) [\[SWS\\_Eth\\_00317\]](#page-28-0) [\[SWS\\_Eth\\_00318\]](#page-29-1) [\[SWS\\_Eth\\_00319\]](#page-32-2) [\[SWS\\_Eth\\_00320\]](#page-32-3) [\[SWS\\_Eth\\_00321\]](#page-29-2) [\[SWS\\_Eth\\_00322\]](#page-30-1) [\[SWS\\_Eth\\_00323\]](#page-30-2) [\[SWS\\_Eth\\_00324\]](#page-30-3) [\[SWS\\_Eth\\_00325\]](#page-34-0) [\[SWS\\_Eth\\_00327\]](#page-30-4) [\[SWS\\_Eth\\_00328\]](#page-30-5) [\[SWS\\_Eth\\_00329\]](#page-31-1) [\[SWS\\_Eth\\_00331\]](#page-33-0) [\[SWS\\_Eth\\_00332\]](#page-33-1) [\[SWS\\_Eth\\_00333\]](#page-36-1) [\[SWS\\_Eth\\_00334\]](#page-34-1) [\[SWS\\_Eth\\_00335\]](#page-35-0) [\[SWS\\_Eth\\_00336\]](#page-36-2) [\[SWS\\_Eth\\_CONSTR\\_00004\]](#page-37-1) [\[SWS\\_Eth\\_CONSTR\\_00005\]](#page-34-2) [\[SWS\\_Eth\\_CONSTR\\_00006\]](#page-34-3) [\[SWS\\_Eth\\_CONSTR\\_00007\]](#page-34-4) [\[SWS\\_Eth\\_CONSTR\\_00008\]](#page-34-5) [\[SWS\\_Eth\\_CONSTR\\_00009\]](#page-37-2)

[\[SWS\\_Eth\\_00249\]](#page-79-3) [\[SWS\\_Eth\\_00250\]](#page-79-4) [\[SWS\\_Eth\\_00253\]](#page-80-2) [\[SWS\\_Eth\\_00254\]](#page-80-3) [\[SWS\\_Eth\\_00293\]](#page-80-4) [\[SWS\\_Eth\\_00294\]](#page-80-5)

[\[SWS\\_Eth\\_00283\]](#page-15-5)

5

17 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

[\[SWS\\_Eth\\_00285\]](#page-15-4)

[\[SWS\\_Eth\\_00296\]](#page-101-4)

[\[SWS\\_Eth\\_00372\]](#page-85-1)

<span id="page-16-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[9\]](#page-12-10) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

<span id="page-16-4"></span>**[RS\_TS\_20075]** Rate Ratio Calculation [\[SWS\\_Eth\\_91015\]](#page-66-1) [\[SWS\\_Eth\\_91016\]](#page-67-3)

**Requirement Description Satisfied by**

horizontal interfaces

(MCAL) may not have hard coded

Software shall support a tool based

component that is not required in the ECU shall be configurable at

Modules shall check passed API

Modules shall allow the enabling/ disabling of detection and reporting of

Modules shall not return specific development error codes via the API

a module specific types

able to initialize variables and hardware in a separate initialization

<span id="page-16-1"></span>**[SRS\_BSW\_00005]** Modules of the µC Abstraction Layer

<span id="page-16-5"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-16-9"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

<span id="page-16-8"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-16-6"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-16-3"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-16-7"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-16-2"></span>**[SRS\_BSW\_00377]** A Basic Software Module can return

configuration

pre-compile-time

parameters for validity

development errors.

[\[SWS\\_Eth\\_00313\]](#page-26-0) [\[SWS\\_Eth\\_00314\]](#page-26-1) [\[SWS\\_Eth\\_00315\]](#page-26-2) [\[SWS\\_Eth\\_00316\]](#page-27-0) [\[SWS\\_Eth\\_00317\]](#page-28-0) [\[SWS\\_Eth\\_00318\]](#page-29-1) [\[SWS\\_Eth\\_00319\]](#page-32-2) [\[SWS\\_Eth\\_00320\]](#page-32-3) [\[SWS\\_Eth\\_00321\]](#page-29-2) [\[SWS\\_Eth\\_00322\]](#page-30-1) [\[SWS\\_Eth\\_00323\]](#page-30-2) [\[SWS\\_Eth\\_00324\]](#page-30-3) [\[SWS\\_Eth\\_00325\]](#page-34-0) [\[SWS\\_Eth\\_00327\]](#page-30-4) [\[SWS\\_Eth\\_00328\]](#page-30-5) [\[SWS\\_Eth\\_00329\]](#page-31-1) [\[SWS\\_Eth\\_00331\]](#page-33-0) [\[SWS\\_Eth\\_00332\]](#page-33-1) [\[SWS\\_Eth\\_00333\]](#page-36-1) [\[SWS\\_Eth\\_00334\]](#page-34-1) [\[SWS\\_Eth\\_00335\]](#page-35-0) [\[SWS\\_Eth\\_00336\]](#page-36-2) [\[SWS\\_Eth\\_00345\]](#page-82-1) [\[SWS\\_Eth\\_00346\]](#page-82-2) [\[SWS\\_Eth\\_00347\]](#page-83-2) [\[SWS\\_Eth\\_00348\]](#page-83-3) [\[SWS\\_Eth\\_00352\]](#page-83-4) [\[SWS\\_Eth\\_00353\]](#page-84-2) [\[SWS\\_Eth\\_00354\]](#page-84-3) [\[SWS\\_Eth\\_00358\]](#page-86-2) [\[SWS\\_Eth\\_00359\]](#page-86-3) [\[SWS\\_Eth\\_00360\]](#page-86-4) [\[SWS\\_Eth\\_00361\]](#page-86-5) [\[SWS\\_Eth\\_00362\]](#page-86-6) [\[SWS\\_Eth\\_00366\]](#page-87-3) [\[SWS\\_Eth\\_00367\]](#page-87-4) [\[SWS\\_Eth\\_00369\]](#page-85-2) [\[SWS\\_Eth\\_00370\]](#page-85-3)

[\[SWS\\_Eth\\_00371\]](#page-85-4) [\[SWS\\_Eth\\_CONSTR\\_00004\]](#page-37-1)

[\[SWS\\_Eth\\_CONSTR\\_00005\]](#page-34-2) [\[SWS\\_Eth\\_CONSTR\\_00006\]](#page-34-3) [\[SWS\\_Eth\\_CONSTR\\_00007\]](#page-34-4) [\[SWS\\_Eth\\_CONSTR\\_00008\]](#page-34-5) [\[SWS\\_Eth\\_CONSTR\\_00009\]](#page-37-2)

[\[SWS\\_Eth\\_00248\]](#page-79-1) [\[SWS\\_Eth\\_00252\]](#page-79-2)

[\[SWS\\_Eth\\_00351\]](#page-83-5) [\[SWS\\_Eth\\_00357\]](#page-84-4) [\[SWS\\_Eth\\_00365\]](#page-86-7) [\[SWS\\_Eth\\_00387\]](#page-85-5)

[\[SWS\\_Eth\\_00026\]](#page-54-4) [\[SWS\\_Eth\\_00226\]](#page-76-1) [\[SWS\\_Eth\\_00233\]](#page-77-1) [\[SWS\\_Eth\\_91002\]](#page-62-1) [\[SWS\\_Eth\\_91003\]](#page-64-2) [\[SWS\\_Eth\\_91004\]](#page-64-3) [\[SWS\\_Eth\\_91005\]](#page-78-1) [\[SWS\\_Eth\\_91006\]](#page-79-6)

[\[SWS\\_Eth\\_00350\]](#page-68-0)

[\[SWS\\_Eth\\_00292\]](#page-80-1)

[\[SWS\\_Eth\\_91001\]](#page-59-2)

4

**Requirement Description Satisfied by**

detecting an error

<span id="page-17-5"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

<span id="page-17-6"></span>**[SRS\_BSW\_00416]** The sequence of modules to be

<span id="page-17-8"></span>**[SRS\_BSW\_00459]** It shall be possible to concurrently

<span id="page-17-3"></span>**[SRS\_Eth\_00072]** The Ethernet Interface shall provide VLAN support

<span id="page-17-1"></span>**[SRS\_Eth\_00127]** The Ethernet Driver shall provide

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

initialized shall be configurable

<span id="page-17-2"></span>**[SRS\_Eth\_00121]** Configuration of forwarding rules [\[SWS\\_Eth\\_91001\]](#page-59-2)

statistic counter values

execute a service offered by a BSW module in different partitions

<span id="page-17-7"></span>**[SRS\_Eth\_00053]** SWS shall specify configuration [\[SWS\\_Eth\\_00251\]](#page-79-5) [\[SWS\\_Eth\\_00255\]](#page-80-6)

<span id="page-17-4"></span>**[SRS\_Eth\_00120]** Hardware access via MII and/or SPI [\[SWS\\_Eth\\_91012\]](#page-80-7) [\[SWS\\_Eth\\_91013\]](#page-65-1)

5

18 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

configuration and conditions for

<span id="page-17-0"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

[\[SWS\\_Eth\\_00263\]](#page-38-0) [\[SWS\\_Eth\\_00264\]](#page-39-0) [\[SWS\\_Eth\\_00265\]](#page-40-0) [\[SWS\\_Eth\\_00266\]](#page-40-1) [\[SWS\\_Eth\\_00267\]](#page-41-0) [\[SWS\\_Eth\\_00268\]](#page-41-1) [\[SWS\\_Eth\\_00269\]](#page-41-2) [\[SWS\\_Eth\\_00270\]](#page-41-3) [\[SWS\\_Eth\\_00271\]](#page-42-0) [\[SWS\\_Eth\\_00272\]](#page-42-1) [\[SWS\\_Eth\\_00279\]](#page-76-2) [\[SWS\\_Eth\\_00287\]](#page-75-1) [\[SWS\\_Eth\\_00288\]](#page-75-2) [\[SWS\\_Eth\\_00289\]](#page-75-3) [\[SWS\\_Eth\\_00290\]](#page-76-3) [\[SWS\\_Eth\\_00291\]](#page-76-4) [\[SWS\\_Eth\\_00295\]](#page-81-1) [\[SWS\\_Eth\\_00297\]](#page-39-1) [\[SWS\\_Eth\\_00298\]](#page-39-2) [\[SWS\\_Eth\\_00299\]](#page-38-1) [\[SWS\\_Eth\\_00302\]](#page-39-3) [\[SWS\\_Eth\\_00303\]](#page-39-4) [\[SWS\\_Eth\\_00304\]](#page-39-5) [\[SWS\\_Eth\\_00305\]](#page-40-2) [\[SWS\\_Eth\\_00306\]](#page-40-3) [\[SWS\\_Eth\\_00307\]](#page-41-4) [\[SWS\\_Eth\\_00308\]](#page-41-5) [\[SWS\\_Eth\\_00309\]](#page-41-6) [\[SWS\\_Eth\\_00310\]](#page-42-2) [\[SWS\\_Eth\\_00311\]](#page-42-3) [\[SWS\\_Eth\\_CONSTR\\_00002\]](#page-38-2) [\[SWS\\_Eth\\_CONSTR\\_00003\]](#page-38-3)

[\[SWS\\_Eth\\_00290\]](#page-76-3) [\[SWS\\_Eth\\_00291\]](#page-76-4) [\[SWS\\_Eth\\_00295\]](#page-81-1) [\[SWS\\_Eth\\_91012\]](#page-80-7)

[\[SWS\\_Eth\\_00278\]](#page-74-2) [\[SWS\\_Eth\\_00279\]](#page-76-2) [\[SWS\\_Eth\\_00288\]](#page-75-2) [\[SWS\\_Eth\\_00289\]](#page-75-3) [\[SWS\\_Eth\\_00290\]](#page-76-3) [\[SWS\\_Eth\\_00291\]](#page-76-4)

[\[SWS\\_Eth\\_00341\]](#page-46-1) [\[SWS\\_Eth\\_00373\]](#page-44-0) [\[SWS\\_Eth\\_00374\]](#page-44-1) [\[SWS\\_Eth\\_00375\]](#page-44-2) [\[SWS\\_Eth\\_91018\]](#page-83-6) [\[SWS\\_Eth\\_91019\]](#page-84-5) [\[SWS\\_Eth\\_CONSTR\\_00010\]](#page-44-3) [\[SWS\\_Eth\\_CONSTR\\_00011\]](#page-44-4)

[\[SWS\\_Eth\\_00342\]](#page-46-2) [\[SWS\\_Eth\\_00343\]](#page-47-1) [\[SWS\\_Eth\\_00344\]](#page-47-2) [\[SWS\\_Eth\\_00376\]](#page-47-3) [\[SWS\\_Eth\\_00377\]](#page-46-3) [\[SWS\\_Eth\\_00378\]](#page-47-4)

[\[SWS\\_Eth\\_00325\]](#page-34-0) [\[SWS\\_Eth\\_00331\]](#page-33-0) [\[SWS\\_Eth\\_00332\]](#page-33-1) [\[SWS\\_Eth\\_00333\]](#page-36-1) [\[SWS\\_Eth\\_00334\]](#page-34-1) [\[SWS\\_Eth\\_00335\]](#page-35-0)

[\[SWS\\_Eth\\_00317\]](#page-28-0) [\[SWS\\_Eth\\_00318\]](#page-29-1) [\[SWS\\_Eth\\_00319\]](#page-32-2) [\[SWS\\_Eth\\_00320\]](#page-32-3)

[\[SWS\\_Eth\\_00313\]](#page-26-0) [\[SWS\\_Eth\\_00314\]](#page-26-1) [\[SWS\\_Eth\\_00315\]](#page-26-2) [\[SWS\\_Eth\\_00316\]](#page-27-0) [\[SWS\\_Eth\\_00317\]](#page-28-0) [\[SWS\\_Eth\\_00318\]](#page-29-1) [\[SWS\\_Eth\\_00321\]](#page-29-2) [\[SWS\\_Eth\\_00322\]](#page-30-1) [\[SWS\\_Eth\\_00323\]](#page-30-2) [\[SWS\\_Eth\\_00324\]](#page-30-3) [\[SWS\\_Eth\\_00327\]](#page-30-4) [\[SWS\\_Eth\\_00328\]](#page-30-5) [\[SWS\\_Eth\\_00329\]](#page-31-1) [\[SWS\\_Eth\\_91022\]](#page-94-3)

[\[SWS\\_Eth\\_91017\]](#page-82-3) [\[SWS\\_Eth\\_91020\]](#page-85-6)

[\[SWS\\_Eth\\_CONSTR\\_00005\]](#page-34-2) [\[SWS\\_Eth\\_CONSTR\\_00006\]](#page-34-3) [\[SWS\\_Eth\\_CONSTR\\_00007\]](#page-34-4) [\[SWS\\_Eth\\_CONSTR\\_00008\]](#page-34-5) [\[SWS\\_Eth\\_CONSTR\\_00009\]](#page-37-2)

[\[SWS\\_Eth\\_91023\]](#page-94-2)

[\[SWS\\_Eth\\_91024\]](#page-99-2)

[\[SWS\\_Eth\\_00379\]](#page-47-5) [\[SWS\\_Eth\\_CONSTR\\_00012\]](#page-46-4)

[\[SWS\\_Eth\\_00336\]](#page-36-2) [\[SWS\\_Eth\\_CONSTR\\_00004\]](#page-37-1)

[\[SWS\\_Eth\\_91013\]](#page-65-1)

4

<span id="page-18-6"></span>**[SRS\_Eth\_00147]** The Ethernet Driver shall support SPI [\[SWS\\_Eth\\_00287\]](#page-75-1) [\[SWS\\_Eth\\_00288\]](#page-75-2)

<span id="page-18-7"></span>**[SRS\_Eth\_00148]** The Ethernet Driver shall support MII [\[SWS\\_Eth\\_00273\]](#page-74-1) [\[SWS\\_Eth\\_00274\]](#page-76-5)

<span id="page-18-4"></span>**[SRS\_Eth\_00167]** PTP Physical Clock Adjustment [\[SWS\\_Eth\\_00339\]](#page-45-0) [\[SWS\\_Eth\\_00340\]](#page-45-1)

**Requirement Description Satisfied by**

10BASE-T1S support

<span id="page-18-3"></span>**[SRS\_Eth\_00146]** The Ethernet Driver shall provide

<span id="page-18-5"></span>**[SRS\_Eth\_00168]** Pulse Per Second Signal

Configuration

<span id="page-18-2"></span>**[SRS\_Eth\_00171]** Ethernet Driver ingress and egress queues

<span id="page-18-1"></span>**[SRS\_Eth\_00172]** Ethernet Driver hardware supported data transfer

requests with direct data provision

access to PTP Physical Clocks

5

19 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-18-0"></span>**[SRS\_Eth\_00173]** Ethernet Driver transmission

<span id="page-18-9"></span>**[SRS\_Eth\_00174]** Ethernet Driver ingress queue handling

<span id="page-18-8"></span>**[SRS\_Eth\_00175]** The Ethernet Interface shall support

4

**Table 6.1: RequirementsTracing**

20 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

[\[SWS\\_Eth\\_91021\]](#page-87-5)

**Requirement Description Satisfied by**

control of pulse per second signal

<span id="page-19-0"></span>**[SRS\_Eth\_00176]** The Ethernet Interface shall support

generation

<span id="page-20-0"></span>**7 Functional specification**

As part of the AUTOSAR Layered Software Architecture according to Figure [7.1,](#page-20-3) the Ethernet BSW modules also form a layered software stack. Figure [7.1](#page-20-3) depicts the basic structure of this Ethernet BSW stack. The Ethernet Interface module accesses several controllers using the Ethernet Driver layer, which can be made up of several

<span id="page-20-3"></span>**Figure 7.1: Basic Structure of the Ethernet BSW stack**

Furthermore a Switch device might be connected to a dedicated controller index of an Ethernet Driver. This scenario leads to additional interaction between the Switch Driver and the Ethernet Driver (Figure [7.2\)](#page-21-1). The Ethernet Driver ask the Switch Driver for a special treatment to ensure that the current Ethernet frame could be managed in the

21 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-20-1"></span>**7.1 Ethernet BSW stack**

Ethernet Drivers modules.

<span id="page-20-2"></span>**7.1.1 Switch**

Switch later on.

<span id="page-21-1"></span>**Figure 7.2: HW/SW basic structure including Switch device**

In case of MACPHY (external mac controller) the data and management are done via

22 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-21-0"></span>**7.1.2 External MAC**

the SPI module (see [\[10\]](#page-12-11) and [\[11\]](#page-12-12)) (Figure [7.3\)](#page-22-1).

<span id="page-22-1"></span>**Figure 7.3: External MAC Controller**

Users of the Ethernet Driver identify controller resources using an indexing scheme as

23 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-22-0"></span>**7.1.3 Indexing scheme**

depicted in Figure [7.4.](#page-23-1)

<span id="page-23-1"></span>**Figure 7.4: Ethernet Driver indexing scheme**

**[SWS\_Eth\_00003]** dThe Ethernet Driver is using a zero-based index to abstract the access for upper software layers. The parameter EthCtrlIdx [\[ECUC\\_Eth\\_00007\]](#page-105-0) within

**[SWS\_Eth\_00004]** dA buffer index (BufIdx) identifies an Ethernet buffer processed by Ethernet Driver API functions. Each controller's buffers are identified by buffer indexes 0 to (n-1) where n is the number of buffers processed by the corresponding controller. Buffer indexes are valid within a tuple <CtrlIdx, BufIdx> only. A BufIdx uniquely identi-

This chapter lists requirements that shall be fulfilled by Ethernet Driver module imple-

The Ethernet Driver module environment comprises all modules which are calling in-

**[SWS\_Eth\_00005]** dThe Ethernet Driver module shall support pre-compile time, link

**[SWS\_Eth\_00006]** dThe header file Eth.h shall include a software and specification

24 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

configuration corresponds to parameter CtrlIdx used in the API.c*()*

fies the buffer used for an Ethernet Driver.c*()*

terfaces of the Ethernet Driver module.

time and post-build time configuration.c*()*

<span id="page-23-0"></span>**7.1.4 Requirements**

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

25 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

a) for IPv4 frames if EthCtrlEnableOffloadChecksumIPv4 is set to TRUE

c) for TCP frames if EthCtrlEnableOffloadChecksumTCP is set to TRUE

d) for UDP frames if EthCtrlEnableOffloadChecksumUDP is set to TRUE.

a) for IPv4 frames if EthCtrlEnableOffloadChecksumIPv4 is set to TRUE

c) for TCP frames if EthCtrlEnableOffloadChecksumTCP is set to TRUE

d) for UDP frames if EthCtrlEnableOffloadChecksumUDP is set to TRUE.

**[SWS\_Eth\_00247]** dThe Switch Driver management API's:

• EthSwt\_EthRxProcessFrame(),

• EthSwt\_EthTxPrepareFrame(),

• EthSwt\_EthRxFinishedIndication(),

• EthSwt\_EthTxAdaptBufferLength(),

b) for ICMP frames if EthCtrlEnableOffloadChecksumICMP is set to TRUE

b) for ICMP frames if EthCtrlEnableOffloadChecksumICMP is set to TRUE

DET API functions are specified in *SWS Default Error Tracer* [\[12\]](#page-12-13).

AUTOSAR data types of the respective platform.c*()*

of related code files and header files.c*()*

report detected errors to the DET.c*()*

variables.c*()*

lowing list:

to the following list:

fields.c*()*

• EthSwt\_EthTxProcessFrame() and

• EthSwt\_EthTxFinishedIndication()

[\[4\]](#page-12-5)).c*()*

<span id="page-25-0"></span>**7.1.5 Communication**

<span id="page-25-1"></span>**7.1.5.1 Transmission**

**7.1.5.1.1 Indirect data provision**

to transmit the egress queue element:

content of the egress buffer

**7.1.5.1.2 Direct data provision**

data to the provided egress buffer

shall be used to to inform the Switch Driver about a required special treatment for Switch management purpose (see document *AUTOSAR\_SWS\_EthernetInterface*

The Ethernet driver provides two approaches to handle transmission requests.

Transmission request with indirect data provision: splits the request for available egress queue resources and the transmission request in two API calls. The upper layer has to request for an available egress queue element of the corresponding [EthCtrlCon](#page-120-1)[figEgressQueue](#page-120-1) at the corresponding Ethernet controller. If the Ethernet driver is able to provide an egress queue element, then the requester (upper layer) can update this egress queue element with data. A second call from the upper layer would request

1. An upper layer call Eth\_ProvideTxBuffer to request an egress buffer at the Ethernet driver according the given priority. After return, the upper layer copies

2. An upper layer call [Eth\\_Transmit](#page-92-1) to request the Ethernet driver to transmit the

Specification for transmission can be found in [subsection](#page-92-0) [8.3.24](#page-92-0) and [subsection](#page-90-0) [8.3.23](#page-90-0)

Transmission request with direct data provision: Performs the data and transmission request in one API call. The upper layer call [Eth\\_ImmediateTransmit](#page-94-4) provides a list of headers as single linked list and the payload with payload length. All headers of the single linked list together with the payload form an entire Ethernet frame. Each element of the list contains a pointer to data, data length and a pointer to the next element. The Ethernet driver has to traverse from the head to the last element (tail) and copy data of each header to an egress queue element. After the last element has been reached, the payload is added to the egress queue element. If the data transfer is finished, the entire Ethernet frame resides in the egress queue element. The Ethernet

26 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

driver triggers a transmission of the Ethernet frame to convey the data on the Ethernet

<span id="page-26-0"></span>**[SWS\_Eth\_00313]**{DRAFT} dIf Eth\_ImmediateTransmission has been called and the given CtlrIdx has an [EthCtrlConfigEgressQueue](#page-120-1) configured, then the Ethernet driver shall perform the following precondition checks in the following order:

1. If the configured [EthCtrlConfigEgressQueuePriorityAssignment](#page-121-0) matches to the given priority, then proceed. Otherwise return with E\_NOT\_OK or, if [EthDevErrorDetect](#page-150-1) is set to TRUE, call Det\_ReportError

2. If an element of [EthCtrlConfigEgressQueue](#page-120-1) is available, then proceed. Otherwise report an runtime error error code [ETH\\_E\\_EGRESS\\_QUEUE\\_OCCUPIED](#page-49-4)

If all precondition checks passed successfully, then proceed with evaluation of the Eth-

<span id="page-26-1"></span>**[SWS\_Eth\_00314]**{DRAFT} dIf Eth\_ImmediateTransmission has been called, an element in the [EthCtrlConfigEgressQueue](#page-120-1) is reserved and the Ethernet driver is requested to evaluate the given Ethernet frame parts (according to [\[SWS\\_Eth\\_00313\]](#page-26-0)), then the Ethernet driver shall evaluate the given single linked list given with HeaderListPtr and the payload PayloadPtr and payload length PayloadLength by

1. Traverse the single linked list given with HeaderListPtr by starting with the first element HeaderListPtr and continue with next element of the single linked list given with NextListElemPtr until an element of the single linked list is reached where NextListElemPtr is set to NUL\_PTR. Perform the following action at

• Store the the given data location (DataPtr) and the given data length (

2. calculate the overall length by considering accumulated DataLength of all single linked list elements and the length of payload given with PayloadLength

If the calculated Ethernet frame length is larger then the available egress queue element, then abort the evaluation and return with E\_NOT\_OK, or if [EthDevErrorDe](#page-150-1)[tect](#page-150-1) is set to TRUE, Eth driver shall call Det\_ReportError with the error code [ETH\\_E\\_EXCEED\\_EGRESS\\_QUEUE\\_ELEMENT](#page-48-2). Otherwise proceed with construction of

<span id="page-26-2"></span>**[SWS\_Eth\_00315]**{DRAFT} dIf Eth\_ImmediateTransmission has been called, an element in the [EthCtrlConfigEgressQueue](#page-120-1) is reserved, the Ethernet driver is requested to construct the Ethernet frame (according to [\[SWS\\_Eth\\_00314\]](#page-26-1)) and [EthC](#page-103-0)[trlEnableEgressHardwareSupportedDataTransfer](#page-103-0) is set to FALSE, then the

27 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

the Ethernet frame.c*[\(SRS\\_Eth\\_00173,](#page-18-0) [SRS\\_BSW\\_00350,](#page-16-3) [SRS\\_BSW\\_00386\)](#page-17-0)*

Ethernet driver shall consider the following construction steps:

with the error code ETH\_E\_UNKNOWN\_PRIORITY\_TX\_FAILED

ernet frame.c*[\(SRS\\_Eth\\_00173,](#page-18-0) [SRS\\_BSW\\_00350,](#page-16-3) [SRS\\_BSW\\_00386\)](#page-17-0)*

and return with E\_NOT\_OK

considering the following steps:

DataLength)

each element of the single linked list:

• accumulate the DataLength)

network.

• iterate over the stored list of header pointers (see [\[SWS\\_Eth\\_00314\]](#page-26-1)) and per-

• copy payload data from the given location PayloadPtr with respect to the given length (PayloadLength) to the next available position in [EthCtrlConfigE-](#page-120-1)

• trigger a transmission for content of this [EthCtrlConfigEgressQueue](#page-120-1) ele-

• store the given TxHandleId with the used [EthCtrlConfigEgressQueue](#page-120-1) ele-

<span id="page-27-0"></span>**[SWS\_Eth\_00316]**{DRAFT} dIf Eth\_ImmediateTransmission has been called, an element in the [EthCtrlConfigEgressQueue](#page-120-1) is reserved, the Ethernet driver is requested to construct the Ethernet frame (according to [\[SWS\\_Eth\\_00314\]](#page-26-1)) and [EthC](#page-103-0)[trlEnableEgressHardwareSupportedDataTransfer](#page-103-0) is set to TRUE, then the

• iterate over the stored list of header pointers (see [\[SWS\\_Eth\\_00314\]](#page-26-1))and perform

**–** if the given header length (DataLength) of a list element exceeds the configured [EthCtrEgressHardwareSupportedDataTrans](#page-102-2)[ferThreshold](#page-102-2), then the Ethernet driver shall prepare a hardware supported transfer with respect to the given header length (DataLength) and header location (DataPtr), trigger the data transfer and reserve space according the given DataLength in the [EthCtrlConfigEgressQueue](#page-120-1) element, store the data transfer session handle (by considering given TxHandleId, CtrlIdx and [EthCtrlConfigEgressQueue](#page-120-1) element) and continue at next available position + DataLength + 1 of the [EthCtrlCon-](#page-120-1)

**–** if the given length (DataLength) is equal or smaller than the configured [EthCtrEgressHardwareSupportedDataTransferThreshold](#page-102-2), then the Ethernet driver shall copy data from the given header location (DataPtr) with respect to the given header length (DataLength) to the next available position in [EthCtrlConfigEgressQueue](#page-120-1) element in consecu-

**–** if the given payload length (PayloadLength) of a list element exceeds the configured [EthCtrEgressHardwareSupportedDataTrans](#page-102-2)[ferThreshold](#page-102-2), then the Ethernet driver shall prepare a hardware sup-

28 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

[gressQueue](#page-120-1) element in consecutive order without gaps

c*[\(SRS\\_Eth\\_00173,](#page-18-0) [SRS\\_BSW\\_00350,](#page-16-3) [SRS\\_BSW\\_00386\)](#page-17-0)*

Ethernet driver shall consider the following construction steps:

for each header to the following steps:

[figEgressQueue](#page-120-1) element

tive order and continue

• check the payload length given with (PayloadLength)

**–** Copy data from the given data location (DataPtr) with respect to the given data length (DataLength) to the next available position in [EthCtrlCon](#page-120-1)[figEgressQueue](#page-120-1) element in consecutive order without gaps and continue

form for each header the following step:

ment and the given CtrlIdx

ment

ported transfer with respect to the given payload length (PayloadLength) and payload location (PayloadPtr), trigger the data transfer and reserve space according the given PayloadLengthin the [EthCtrlConfigE](#page-120-1)[gressQueue](#page-120-1) element, store the data transfer session handle (by considering given TxHandleId, CtrlIdx and [EthCtrlConfigEgressQueue](#page-120-1)

**–** if the given payload length (PayloadLength) is equal or smaller than the configured [EthCtrEgressHardwareSupportedDataTrans](#page-102-2)[ferThreshold](#page-102-2), then the Ethernet driver shall copy the payload from the given payload location (PayloadPtr) with respect to the given payload length (PayloadLength) to the next available position in [EthCtrlCon-](#page-120-1)

• store the given TxHandleId with the used [EthCtrlConfigEgressQueue](#page-120-1) ele-

Note: The mapping of TxHandleId with the used [EthCtrlConfigEgressQueue](#page-120-1) element and the given CtrlIdx are used to identify the provided TxHandleId, which is needed if confirmation of the transmission has to be indicated via

All sessions for hardware supported data transfer which relate to the same [EthC](#page-120-1)[trlConfigEgressQueue](#page-120-1) element need to be confirmed by hardware. Therefore the Ethernet driver needs to supervise the state of triggered hardware supported data transfer in relation to the affected TxHandleId, CtrlIdx and [EthCtrlConfigE](#page-120-1)[gressQueue](#page-120-1) element. After all data transfers which relate to the same [EthCtrlCon](#page-120-1)[figEgressQueue](#page-120-1) element have been finalized, the transmission for this [EthCtrl-](#page-120-1)

<span id="page-28-0"></span>**[SWS\_Eth\_00317]**{DRAFT} dIf Eth\_ImmediateTransmission has been called, [EthCtrlEnableEgressHardwareSupportedDataTransfer](#page-103-0) is set to TRUE and all data transfer sessions have confirmed successful transfer for a specific [EthCtrl-](#page-120-1)[ConfigEgressQueue](#page-120-1) element, then the Ethernet driver shall perform the following

• remove all data transfer session handles which are associated with this [EthC-](#page-120-1)

• trigger a transmission of the content of this [EthCtrlConfigEgressQueue](#page-120-1) ele-

Please note: Mapping of [EthCtrlConfigEgressQueue](#page-120-1) element and the given CtrlIdx to TxHandleId is needed for asynchronous check in the EthIf\_MainFunc-

29 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

c*[\(SRS\\_Eth\\_00172,](#page-18-1) [SRS\\_Eth\\_00173,](#page-18-0) [SRS\\_BSW\\_00350,](#page-16-3) [SRS\\_BSW\\_00386\)](#page-17-0)*

[figEgressQueue](#page-120-1) element in consecutive order

c*[\(SRS\\_Eth\\_00173,](#page-18-0) [SRS\\_BSW\\_00350,](#page-16-3) [SRS\\_BSW\\_00386\)](#page-17-0)*

[ConfigEgressQueue](#page-120-1) element can be triggered.

[trlConfigEgressQueue](#page-120-1) element

element)

Eth\_TxTransmission

actions:

ment

tionTx or within an interrupt.

ment and the given CtrlIdx

<span id="page-29-0"></span>**7.1.5.2 Transmission confirmation**

to E\_NOT\_OK if the transmission failed.c*()*

**7.1.5.2.1 Indirect data provision**

*[00173,](#page-18-0) [SRS\\_BSW\\_00350,](#page-16-3) [SRS\\_BSW\\_00386\)](#page-17-0)*

**7.1.5.2.2 Direct data provision**

*[SRS\\_BSW\\_00350,](#page-16-3) [SRS\\_BSW\\_00386\)](#page-17-0)*

dleId to this [EthCtrlConfigEgressQueue](#page-120-1) element

has been enabled).c*()*

**[SWS\_Eth\_00243]** dEthernet SW Driver shall call EthIf\_TxConfirmation with Result set to E\_OK to indicate a successful transmission; either from the Interrupt routine (in interrupt mode) or from the Eth\_TxConfirmation routine in polling mode (if the notification

**[SWS\_Eth\_00256]** dEthernet SW Driver shall call EthIf\_TxConfirmation with Result set

The call to EthIf\_TxConfirmation with Result set to E\_NOT\_OK shall allow the upper layer to implement a simple locking scheme. It can rely on the fact that every time Eth\_

A transmission requests with indirect data provision uses Eth\_ProvideTxBuffer as first call to reserve an [EthCtrlConfigEgressQueue](#page-120-1) element with a specific Priority at a dedicated Ethernet controller. The function returns a BufIdxPtr. The tuple of Ethernet controller and BufIdxPtr is used as unique identification of the [EthCtrlConfigEgressQueue](#page-120-1) element. If a transmission of an Ethernet frame was successful, the Ethernet driver calls EthIf\_TxConfirmation with BufIdxPtr

<span id="page-29-1"></span>**[SWS\_Eth\_00318]**{DRAFT} dIf Eth\_ProvideTxBuffer was called and returned a BufPtrIdx for a specific [EthCtrlConfigEgressQueue](#page-120-1) element at the given CtrlIdx and a subsequent Eth\_Transmit request for a transmission for this BufPtrIdx at the same CtrlIdx and with TxConfirmation set to TRUE is performed, then the Ethernet driver shall call EthIf\_TxConfirmation with a BufPtrIdx which refers to this [EthCtrlConfigEgressQueue](#page-120-1) element.c*[\(SRS\\_Eth\\_00172,](#page-18-1) [SRS\\_Eth\\_-](#page-18-0)*

<span id="page-29-2"></span>**[SWS\_Eth\_00321]**{DRAFT} dIf Eth\_ImmediateTransmission was called and returned with E\_OK, and the Ethernet driver detected the finalization of the transmission (either successful or not), then the Ethernet driver shall call [Eth\\_TxConfirmation](#page-95-1) with TxHandleId provided in the previous call of Eth\_ImmediateTransmission which refer to the same [EthCtrlConfigEgressQueue](#page-120-1) element.c*[\(SRS\\_Eth\\_00173,](#page-18-0)*

Note: A call of Eth\_ImmediateTransmission which return E\_OK reserved a [EthC](#page-120-1)[trlConfigEgressQueue](#page-120-1) element at the given CtrlIdx and map the given TxHan-

30 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

and CtrlIdx that refers to the [EthCtrlConfigEgressQueue](#page-120-1) element.

Transmit is called, EthIf\_TxConfirmation will be called afterwards.

<span id="page-30-1"></span>**[SWS\_Eth\_00322]**{DRAFT} dIf Eth\_ImmediateTransmission has been called, [EthCtrlEnableEgressHardwareSupportedDataTransfer](#page-103-0) is set to TRUE and the hardware report for at least one data transfer sessions of a specific [EthCtrl-](#page-120-1)[ConfigEgressQueue](#page-120-1) element unsuccessful transfer, then the Ethernet driver shall

• remove all data transfer session handles from this [EthCtrlConfigE-](#page-120-1)

• call EthIf\_TxConfirmation with BufIdx set to TxHandleId and result

An Ethernet controller receives frames in the configured [EthCtrlConfigIn](#page-133-1)[gressQueue](#page-133-1). The arrival of an Ethernet frame at an [EthCtrlConfigIn](#page-133-1)[gressQueue](#page-133-1) could signal a receive interrupt if interrupt mode is configured for the Ethernet controller or individually for this [EthCtrlConfigIngressQueue](#page-133-1) (see [sub](#page-32-0)[section](#page-32-0) [7.1.6](#page-32-0) for more details). Otherwise the [EthCtrlConfigIngressQueue](#page-133-1)s are polled. Independent from the handling, the Ethernet driver will call EthIf\_RxIndi-

**[SWS\_Eth\_00244]** dEthernet SW Driver shall call EthIf\_RxIndication to indicate a successful reception either from the Interrupt routine (in interrupt mode) or from the Eth\_

**[SWS\_Eth\_00153]** dWhen calling the callback function EthIf\_RxIndication broadcast

<span id="page-30-2"></span>**[SWS\_Eth\_00323]**{DRAFT} dWhen calling the callback function EthIf\_RxIndication and [EthGlobalTimeSupport](#page-151-0) set to TRUE, then the Ethernet driver shall provide the ingress timestamp as tuple of type TimeTupleType with API parameter IngressTimeTuplePtr.c*[\(SRS\\_Eth\\_00173,](#page-18-0) [SRS\\_BSW\\_00350,](#page-16-3) [SRS\\_BSW\\_00386\)](#page-17-0)*

<span id="page-30-3"></span>**[SWS\_Eth\_00324]**{DRAFT} dWhen calling the callback function EthIf\_RxIndication and [EthGlobalTimeSupport](#page-151-0) set to FALSE, then the Ethernet driver shall provide the ingress timestamp as tuple of type TimeTupleType with API parameter IngressTimeTuplePtr, where the included TimeStampQualType is set to IN-

<span id="page-30-4"></span>**[SWS\_Eth\_00327]**{DRAFT} dWhen calling the callback function EthIf\_RxIndication, then the Ethernet driver shall provide an unique id as RxHandleId which is associated with the affected [EthCtrlConfigIngressQueue](#page-133-1) element and the corre-

<span id="page-30-5"></span>**[SWS\_Eth\_00328]**{DRAFT} dWhen calling the callback function EthIf\_RxIndi[c](#page-133-1)ation, then the Ethernet driver shall keep the affected [EthCtrlConfigIn-](#page-133-1)

31 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

sponding CtrlIdx.c*[\(SRS\\_Eth\\_00173,](#page-18-0) [SRS\\_BSW\\_00350,](#page-16-3) [SRS\\_BSW\\_00386\)](#page-17-0)*

Receive routine in polling mode (please refer to [\[SWS\\_Eth\\_00096\]](#page-36-3)).c*()*

frames shall be indicated to the Ethernet Interface (see [\[4\]](#page-12-5)).c*()*

VALID.c*[\(SRS\\_Eth\\_00173,](#page-18-0) [SRS\\_BSW\\_00350,](#page-16-3) [SRS\\_BSW\\_00386\)](#page-17-0)*

perform the following actions:

set to E\_NOT\_OK

<span id="page-30-0"></span>**7.1.5.3 Reception**

[gressQueue](#page-120-1) element

c*[\(SRS\\_Eth\\_00173,](#page-18-0) [SRS\\_BSW\\_00350,](#page-16-3) [SRS\\_BSW\\_00386\)](#page-17-0)*

cation to indicate the reception of Ethernet frame.

[gressQueue](#page-133-1) element locked, until [Eth\\_ReleaseRxBuffer](#page-94-5) is called with [Rx-](#page-94-6)[HandleId](#page-94-6) associated with the affected [EthCtrlConfigIngressQueue](#page-133-1) element.c

<span id="page-31-1"></span>**[SWS\_Eth\_00329]**{DRAFT} dIf [Eth\\_ReleaseRxBuffer](#page-94-5) indicate to release the [EthCtrlConfigIngressQueue](#page-133-1) element associated with the given [RxHandleId](#page-94-6) and the unique [RxHandleId](#page-94-6) is associated with a [EthCtrlConfigIngressQueue](#page-133-1) element of the given [CtrlIdx](#page-94-7), then the Ethernet driver shall release the [EthC](#page-133-1)[trlConfigIngressQueue](#page-133-1) element and the association with the unique [RxHan](#page-94-6)[dleId](#page-94-6). Otherwise the Ethernet driver shall ignore this call and return, or, if [EthDe](#page-150-1)[vErrorDetect](#page-150-1) is set to TRUE, the Ethernet driver shall call Det\_ReportError with the error code [ETH\\_E\\_RX\\_HANDLE\\_ID\\_NOT\\_ASSOCIATED](#page-48-3).c*[\(SRS\\_Eth\\_00173,](#page-18-0)*

It is possible to configure a hardware supported data transfer (e.g. DMA), to transfer data from the upper layer to an [EthCtrlConfigEgressQueue](#page-120-1) element, if hardware supports this feature. A hardware supported data transfer should preserve CPU load. It is assumed that the preparation for each data transfer increase the load on the CPU. If a preparation wastes the same amount of CPU resource as the data transfer itself (or in worst case wastes more), then the CPU performance is negatively impacted. The usage of hardware supported data transfer has to consider a proper tradeoff between either using CPU or hardware for data transfer. The Ethernet driver supports to configure a data length related threshold to balance between usage of CPU and hardware supported data transfer. Usage and data length related threshold in bytes can be configured per Ethernet controller with [EthCtrlEnableEgressHard](#page-103-0)[wareSupportedDataTransfer](#page-103-0) and [EthCtrEgressHardwareSupportedData-](#page-102-2)

• Hardware supported data transfer could be triggered in context of the Ethernet driver, if [Eth\\_ImmediateTransmit](#page-94-4) is used (direct data provision approach). If using approach for indirect data provision ([Eth\\_ProvideTxBuffer](#page-90-1) in combination with [Eth\\_Transmit](#page-92-1)), a hardware supported data transfer could be triggered

• Hardware supported data transfer for received data could be triggered by destination module. The Ethernet driver support this approach by providing [Eth\\_ReleaseRxBuffer](#page-94-5). The Ethernet driver keep the [EthCtrlConfigIn](#page-133-1)[gressQueue](#page-133-1) element locked, until [Eth\\_ReleaseRxBuffer](#page-94-5). A destination module could trigger hardware supported data transfer and request afterwards

32 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

*[\(SRS\\_Eth\\_00173,](#page-18-0) [SRS\\_BSW\\_00350,](#page-16-3) [SRS\\_BSW\\_00386\)](#page-17-0)*

*[SRS\\_BSW\\_00350,](#page-16-3) [SRS\\_BSW\\_00386\)](#page-17-0)*

[TransferThreshold](#page-102-2).

Note:

<span id="page-31-0"></span>**7.1.5.4 Hardware supported data transfer**

in the context of the calling upper layer.

to release the [EthCtrlConfigIngressQueue](#page-133-1) element

<span id="page-32-2"></span>**[SWS\_Eth\_00319]**{DRAFT} dIf a specific Ethernet controller has [EthCtrlEnableE](#page-103-0)[gressHardwareSupportedDataTransfer](#page-103-0) set to TRUE and the length of data to be transferred exceeds the configured [EthCtrEgressHardwareSupportedData-](#page-102-2)[TransferThreshold](#page-102-2), then the Ethernet driver shall prepare and trigger a hardware supported data transfer for this Ethernet controller. Otherwise a CPU driven data transfer shall be performed (e.g. memcpy).c*[\(SRS\\_Eth\\_00172,](#page-18-1) [SRS\\_BSW\\_00350,](#page-16-3) [SRS\\_-](#page-17-0)*

<span id="page-32-3"></span>**[SWS\_Eth\_00320]**{DRAFT} dIf a specific Ethernet controller has triggered a hardware supported data transfer and the according hardware reject the hardware supported data transfer, then the Ethernet driver shall release all resources needed for this data transfer and if [EthDevErrorDetect](#page-150-1) is set to TRUE, then the Ethernet driver shall call Det\_ReportError with error code [ETH\\_E\\_HW\\_SUPPORTED\\_DATA\\_TRANSFER\\_RE-](#page-48-4)

The Ethernet driver provide the possibility to configure queues for transmission ([EthC](#page-133-1)[trlConfigIngressQueue](#page-133-1)) and for reception ([EthCtrlConfigEgressQueue](#page-120-1)) of Ethernet frames. A single Ethernet controller is represented as [EthCtrlConfig](#page-102-3). An [EthCtrlConfig](#page-102-3) could have multiple queues configured. A queue exist of elements. One element hold one Ethernet frame. The size of an element is configured with [EthC](#page-120-2)[trlConfigEgressQueueBufLenByte](#page-120-2) in bytes. The total amount elements of one queue is configured with [EthCtrlConfigEgressQueueBufTotal](#page-120-3). Thus, the total size in bytes of one queue is calculated as [EthCtrlConfigEgressQueueBufLen-](#page-120-2)[Byte](#page-120-2) multiplied with [EthCtrlConfigEgressQueueBufTotal](#page-120-3). The following subchapters describe the specific properties of [EthCtrlConfigIngressQueue](#page-133-1)s and

An [EthCtrlConfig](#page-102-3) could have 1 or more [EthCtrlConfigIngressQueue](#page-133-1)s configured. For each [EthCtrlConfigIngressQueue](#page-133-1) a [EthCtrlConfigIn](#page-136-0)[gressQueueSortingType](#page-136-0) could be assigned. [EthCtrlConfigIngressQueue-](#page-136-0)[SortingType](#page-136-0) represents a Ethernet frame attribute used as filter to identify received Ethernet frame. Ethernet frames attributes of the received Ethernet frame which match to the configured [EthCtrlConfigIngressQueueSortingType](#page-136-0) of [EthCtrlCon](#page-133-1)[figIngressQueue](#page-133-1) are sorted in that [EthCtrlConfigIngressQueue](#page-133-1). The follow-

• Destination MAC address ([EthCtrlIngressQueueSortingMacDestina-](#page-136-1)

33 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

• VLAN-ID ([EthCtrlIngressQueueSortingVlanIdAssignment](#page-137-0))

[JECTED](#page-48-4)c*[\(SRS\\_Eth\\_00172,](#page-18-1) [SRS\\_BSW\\_00350,](#page-16-3) [SRS\\_BSW\\_00386\)](#page-17-0)*

*[BSW\\_00386\)](#page-17-0)*

<span id="page-32-0"></span>**7.1.6 Queue handling**

[EthCtrlConfigEgressQueue](#page-120-1)s.

ing sorting types are supported:

[tionAssignment](#page-136-1))

<span id="page-32-1"></span>**7.1.6.1 Ingress queue**

• VLAN priority ([EthCtrlIngressQueueSortingVlanPriorityAssign-](#page-137-1)

• EtherType ([EthCtrlIngressQueueSortingEtherTypeAssignment](#page-136-2))

*[Eth\\_00171,](#page-18-2) [SRS\\_BSW\\_00350,](#page-16-3) [SRS\\_BSW\\_00386\)](#page-17-0)*

*[SRS\\_BSW\\_00350,](#page-16-3) [SRS\\_BSW\\_00386\)](#page-17-0)*

frame, the Ethernet frame will be dropped.

[ingVlanIdAssignment](#page-137-0) set to 0x0FF (12bit value)

• [SortingPriorityEtherTypeAssignment](#page-129-1) has priority 0

• [SortingPriorityVlanIdAssignment](#page-130-0) has priority 1

in [EthCtrlConfigIngressQueue](#page-133-1) B

<span id="page-33-0"></span>**[SWS\_Eth\_00331]**{DRAFT} dThe configured [EthCtrlConfigIngressQueueSort](#page-136-0)[ingType](#page-136-0) of an [EthCtrlConfigIngressQueue](#page-133-1) shall be applied as filter on an Ethernet frame to identify a match. If a match is identified, then this Ethernet frame shall be enqueued in the affected [EthCtrlConfigIngressQueue](#page-133-1).c*[\(SRS\\_-](#page-18-2)*

<span id="page-33-1"></span>**[SWS\_Eth\_00332]**{DRAFT} dIf an Ethernet frame could not be identified as match to be enqueued in any configured [EthCtrlConfigIngressQueue](#page-133-1) at the same Ethernet controller, then the Ethernet frame shall be dropped, and, if [EthDevErrorDe](#page-150-1)[tect](#page-150-1) is set to TRUE, the Ethernet driver shall call Det\_ReportError with the error code [ETH\\_E\\_NO\\_MATCHING\\_INGRESS\\_QUEUE\\_IDENTIFIED](#page-48-5).c*[\(SRS\\_Eth\\_00171,](#page-18-2)*

Example: If a [EthCtrlConfigIngressQueue](#page-133-1) has [EthCtrlIngressQueueSort](#page-137-0)[ingVlanIdAssignment](#page-137-0) set to 0x0FF (12bit value), then all receiving Ethernet frames, where VLAN-ID is set to 0x0FF are enqueued in this [EthCtrlConfigIn-](#page-133-1)

If multiple queues configured at the same [EthCtrlConfigIngressQueue](#page-133-1) with different [EthCtrlConfigIngressQueueSortingType](#page-136-0)s, then the Ethernet controller need an prioritization in which order the sorting type should be applied to identify a match. Therefore a sorting priority has to be configured [EthCtrlConfigIn](#page-129-0)[gressQueueSortingPriority](#page-129-0). If no match is found for an receiving Ethernet

• [EthCtrlConfigIngressQueue](#page-133-1) A has [EthCtrlIngressQueueSort-](#page-137-0)

• [EthCtrlConfigIngressQueue](#page-133-1) B has [EthCtrlIngressQueue-](#page-136-2)

• An Ethernet frame with EtherType set to 0x22F0 is sorted in [EthCtrlConfig-](#page-133-1)

• An Ethernet frame with EtherType set to 0x8100 and VLAN-ID set 0x0FF is sorted

34 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

[SortingEtherTypeAssignment](#page-136-2) set to 0x22F0 (AVTP EtherType)

[ment](#page-137-1))

[gressQueue](#page-133-1)

Example

Configuration:

Expected runtime behavior:

[IngressQueue](#page-133-1) A

• An Ethernet frame with EtherType set to 0x8100 and VLAN-ID set 0x001 is

<span id="page-34-2"></span>**[SWS\_Eth\_CONSTR\_00005]**{DRAFT} dIf an [EthCtrlConfigIngress](#page-128-1) of the same Ethernet controller have at least two [EthCtrlConfigIngressQueue](#page-133-1)s with different [EthCtrlConfigIngressQueueSortingType](#page-136-0)s configured, then a [EthC](#page-129-0)[trlConfigIngressQueueSortingPriority](#page-129-0) shall be configured where the configured [EthCtrlConfigIngressQueueSortingType](#page-136-0) are prioritized.c*[\(SRS\\_Eth\\_-](#page-18-2)*

<span id="page-34-3"></span>**[SWS\_Eth\_CONSTR\_00006]**{DRAFT} dAn Ethernet Controller shall have at most one [EthCtrlConfigIngressQueue](#page-133-1) with the same value of [EthCtrlConfigIn](#page-136-0)[gressQueueSortingType](#page-136-0) configuredc*[\(SRS\\_Eth\\_00171,](#page-18-2) [SRS\\_BSW\\_00350,](#page-16-3) [SRS\\_-](#page-17-0)*

Note: Multiple [EthCtrlConfigIngressQueue](#page-133-1) with the same value of [EthCtrl-](#page-136-0)[ConfigIngressQueueSortingType](#page-136-0) (e.g. two egress queues with sorting type

<span id="page-34-0"></span>**[SWS\_Eth\_00325]**{DRAFT} dIf an [EthCtrlConfig](#page-102-3) have multiple [EthCtrlCon](#page-133-1)[figIngressQueue](#page-133-1)s with different [EthCtrlConfigIngressQueueSortingType](#page-136-0)s configured, then the [EthCtrlConfigIngressQueueSortingType](#page-136-0) with the highest priority [EthCtrlConfigIngressQueueSortingPriority](#page-129-0) shall be applied to identify a match for this Ethernet frame. If no match could be identified, proceed in descending order with the next sorting [EthCtrlConfigIngressQueueSorting-](#page-136-0)

<span id="page-34-4"></span>**[SWS\_Eth\_CONSTR\_00007]**{DRAFT} dAn [EthCtrlConfigIngressQueue](#page-133-1) with no [EthCtrlConfigIngressQueueSortingType](#page-136-0) configured, shall always have the lowest [EthCtrlConfigIngressQueueSortingPriority](#page-129-0).c*[\(SRS\\_Eth\\_00171,](#page-18-2)*

<span id="page-34-5"></span>**[SWS\_Eth\_CONSTR\_00008]**{DRAFT} dAn [EthCtrlConfig](#page-102-3) shall have at most one [EthCtrlConfigIngressQueue](#page-133-1) with no [EthCtrlConfigIngressQueueSort](#page-136-0)[ingType](#page-136-0)s configured.c*[\(SRS\\_Eth\\_00171,](#page-18-2) [SRS\\_BSW\\_00350,](#page-16-3) [SRS\\_BSW\\_00386\)](#page-17-0)*

Note: A [EthCtrlConfigIngressQueue](#page-133-1) with no [EthCtrlConfigIngressQueue-](#page-136-0)[SortingType](#page-136-0) configured, could be used as default ingress queue where all Ethernet

The Ethernet driver provide the possibility to configure the enqueueing behavior if an Ethernet controller is identified as matching Ethernet frame and all elements of the affected [EthCtrlConfigIngressQueue](#page-133-1) are occupied. Either the Ethernet controller discard the Ethernet frame or the eldest available Ethernet frame in this [EthCtrlCon](#page-133-1)[figIngressQueue](#page-133-1), which is not processed for reception, is overwritten. For some use cases it may be beneficial to allow overwriting of existing Ethernet frames (e.g.

<span id="page-34-1"></span>**[SWS\_Eth\_00334]**{DRAFT} dIf an Ethernet frame is identified to match an [EthCtrl-](#page-136-0)[ConfigIngressQueueSortingType](#page-136-0) of an [EthCtrlConfigIngressQueue](#page-133-1) at an

35 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

[Type](#page-136-0).c*[\(SRS\\_Eth\\_00171,](#page-18-2) [SRS\\_BSW\\_00350,](#page-16-3) [SRS\\_BSW\\_00386\)](#page-17-0)*

frames are added which could not be sorted in other ingress queues.

dropped

*[BSW\\_00386\)](#page-17-0)*

audio streaming).

*[00171,](#page-18-2) [SRS\\_BSW\\_00350,](#page-16-3) [SRS\\_BSW\\_00386\)](#page-17-0)*

EtherType configured to 0x22F0) are invalid.

*[SRS\\_BSW\\_00350,](#page-16-3) [SRS\\_BSW\\_00386\)](#page-17-0)*

particular Ethernet controller, all elements of this [EthCtrlConfigIngressQueue](#page-133-1) are occupied and [EthCtrlConfigIngressQueueOverwriteEnabled](#page-135-0) of this [EthC](#page-133-1)[trlConfigIngressQueue](#page-133-1) is set to FALSE, then this Ethernet frame shall be discarded and a runtime error with error code ETH\_E\_INGRESS\_QUEUE\_OCCUPIED shall

<span id="page-35-0"></span>**[SWS\_Eth\_00335]**{DRAFT} dIf an Ethernet frame is identified to match an [EthCtrl-](#page-136-0)[ConfigIngressQueueSortingType](#page-136-0) of an [EthCtrlConfigIngressQueue](#page-133-1) at an particular Ethernet controller, all elements of this [EthCtrlConfigIngressQueue](#page-133-1) are occupied and [EthCtrlConfigIngressQueueOverwriteEnabled](#page-135-0) of this [EthC](#page-133-1)[trlConfigIngressQueue](#page-133-1) is set to TRUE, then this Ethernet frame shall be enqueued by overwriting the [EthCtrlConfigIngressQueue](#page-133-1) element where the eldest Ethernet frame reside which is not locked for reception.c*[\(SRS\\_Eth\\_00171,](#page-18-2) [SRS\\_-](#page-16-3)*

An Ethernet controller receive an Ethernet frame, try to find a matching ingress queue and if an matching queue is found, enqueue this Ethernet frame in the according Ethernet ingress queue. An enqueuing of an Ethernet frame could be signaled as interrupt or the upper layer of the Ethernet driver is polling the ingress queues. Independent on the approach either "interrupt driven" or "polling", the communication stack need to dequeue the received Ethernet frames from the configures ingress queues. Therefore a so-called "ingress queue handler" is needed. An ingress queue handler is implementation specific. The Ethernet driver provide the possibility to configure polling and interrupt driven approaches, and to define an entry where to implement the ingress

The following points summarize the possibility how [EthCtrlConfigIngressQueue](#page-133-1)s

• Interrupt driven approach by setting EthCtrlEnableRxInterrupt to TRUE: enqueuing of an Ethernet frame at any [EthCtrlConfigIngressQueue](#page-133-1) of the same Ethernet controller, signal an receive interrupt. A ingress queue handler is

• Interrupt and polling driven approach by setting EthCtrlEnableRxInterrupt to FALSE and for specific [EthCtrlConfigIngressQueue](#page-133-1)s, [EthC](#page-135-1)[trlEnableIngressQueueInterrupt](#page-135-1) to TRUE: enqueuing of an Ethernet frame at specific [EthCtrlConfigIngressQueue](#page-133-1)s signal an receive interrupt. An ingress queue handler is executed in the context of the ISR. The remaining [EthCtrlConfigIngressQueue](#page-133-1)s are polled in the context of the EthIf\_RxMainFunction. An ingress queue handler is executed in the con-

• Polling specific and polling driven approach by setting EthCtrlEnableRxInterrupt to FALSE and for specific [EthCtrlConfigIngressQueue](#page-133-1)s config-

36 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

be reported.c*[\(SRS\\_Eth\\_00171,](#page-18-2) [SRS\\_BSW\\_00350,](#page-16-3) [SRS\\_BSW\\_00386\)](#page-17-0)*

*[BSW\\_00350,](#page-16-3) [SRS\\_BSW\\_00386\)](#page-17-0)*

**7.1.6.1.1 Ingress queue handler**

executed in the context of the ISR.

text of the EthIf\_RxMainFunction

queue handler.

could be processed:

ure a [EthCtrlConfigIngressQueueHandlerFunction](#page-134-0): Ethernet frame at specific [EthCtrlConfigIngressQueue](#page-133-1)s are polled in the configured [EthC](#page-134-0)[trlConfigIngressQueueHandlerFunction](#page-134-0). An ingress queue handler is executed in each configured [EthCtrlConfigIngressQueueHandlerFunc](#page-134-0)[tion](#page-134-0). The [EthCtrlConfigIngressQueueHandlerFunction](#page-134-0) may scheduled by a CDD according to an external hardware unit (e.g. media clock). The remaining [EthCtrlConfigIngressQueue](#page-133-1)s are polled in the context of the EthIf\_RxMainFunction. An ingress queue handler is executed in the con-

• Polling specific and polling driven approach by setting EthCtrlEnableRx-Interrupt to FALSE and for specific [EthCtrlConfigIngressQueue](#page-133-1)s configure at an EthIfPhysController multiple EthIfPhysCtrlRxMainFunctionIngressProcessing which could reference multiple [EthCtrlConfig-](#page-133-1)[IngressQueue](#page-133-1)s. An ingress queue handler is executed in each configured EthIf\_MainFunctionRx\_<IngressQueueProcessing ShortName>. The remaining [EthCtrlConfigIngressQueue](#page-133-1)s are polled in the context of the EthIf\_RxMainFunction. An ingress queue handler is executed in the con-

<span id="page-36-1"></span>**[SWS\_Eth\_00333]**{DRAFT} dAn [EthCtrlConfigIngressQueue](#page-133-1) with [EthCtrl-](#page-134-0)[ConfigIngressQueueHandlerFunction](#page-134-0) configured, shall be processed in the context of the generated ingress queue handler function.c*[\(SRS\\_Eth\\_00171,](#page-18-2) [SRS\\_-](#page-16-3)*

<span id="page-36-2"></span>**[SWS\_Eth\_00336]**{DRAFT} dAn [EthCtrlConfigIngressQueue](#page-133-1) with [EthCtrlEn](#page-135-1)[ableIngressQueueInterrupt](#page-135-1) set to TRUE, shall be processed in the context of the signaled interrupt service routine.c*[\(SRS\\_Eth\\_00171,](#page-18-2) [SRS\\_BSW\\_00350,](#page-16-3) [SRS\\_BSW\\_-](#page-17-0)*

Ingress queues, which are polled by the upper layer (e.g. EthIf), call [Eth\\_Receive](#page-93-1) to

<span id="page-36-3"></span>**[SWS\_Eth\_00096]**{OBSOLETE} dThe function shall read the next frame from the receive buffers. The function passes the received frame to the Ethernet interface using the callback function EthIf\_RxIndication and indicates if there are more frames in the

<span id="page-36-4"></span>**[SWS\_Eth\_00337]**{DRAFT} dA call of [Eth\\_Receive](#page-93-1) shall read the next frame from the receive buffers. The function passes the received frame to the Ethernet interface using the callback function EthIf\_RxIndication and indicates if there are more frames

An [EthCtrlConfig](#page-102-3) could have 1 to 8 [EthCtrlConfigEgressQueue](#page-120-1)s configured. For each EthCtrlConfigEngressQueue one or multiple [EthCtrlConfigE](#page-121-0)[gressQueuePriorityAssignment](#page-121-0) could be assigned. Ethernet Frames which are

37 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

text of the EthIf\_RxMainFunction

text of the EthIf\_RxMainFunction

*[BSW\\_00350,](#page-16-3) [SRS\\_BSW\\_00386\)](#page-17-0)*

enqueue Ethernet frames.

receive buffers.c*()*

in the receive buffers.c*()*

<span id="page-36-0"></span>**7.1.6.2 Egress queue**

*[00386\)](#page-17-0)*

requested to be transmitted with the given VLAN priority that match to the [EthCtrl-](#page-121-0)[ConfigEgressQueuePriorityAssignment](#page-121-0) of a [EthCtrlConfigEgressQueue](#page-120-1) are added to this [EthCtrlConfigEgressQueue](#page-120-1). Ethernet frames with VLAN priority that match to the configured [EthCtrlConfigEgressQueuePriorityAssign](#page-121-0)[ment](#page-121-0) of a [EthCtrlConfigEgressQueue](#page-120-1) are sorted in that [EthCtrlConfigIn-](#page-133-1)

<span id="page-37-2"></span>**[SWS\_Eth\_CONSTR\_00009]**{DRAFT} dAn Ethernet Controller shall have at most one [EthCtrlConfigEgressQueue](#page-120-1) with the same value of VLAN priority ([EthCtrl-](#page-121-0)[ConfigEgressQueuePriorityAssignment](#page-121-0)) configuredc*[\(SRS\\_Eth\\_00171,](#page-18-2) [SRS\\_-](#page-16-3)*

Note: Multiple [EthCtrlConfigEgressQueue](#page-120-1)s with the same value of VLAN priority (e.g. 2 egress queues with same VLAN priority set to 0x04 configured) are invalid.

<span id="page-37-1"></span>**[SWS\_Eth\_CONSTR\_00004]**{DRAFT} dAn [EthCtrlConfig](#page-102-3) shall have at most one [EthCtrlConfigEgressQueue](#page-120-1) with no [EthCtrlConfigEgressQueuePri](#page-121-0)[orityAssignment](#page-121-0)s configured.c*[\(SRS\\_Eth\\_00171,](#page-18-2) [SRS\\_BSW\\_00350,](#page-16-3) [SRS\\_BSW\\_-](#page-17-0)*

Note: A [EthCtrlConfigEgressQueue](#page-120-1) with no VLAN priority configured, represents

It is possible to use an optional software buffer handling mechanism. Buffer handling by software is needed in case no hardware feature is available that ensures a fair traffic scheduling. Fair traffic scheduling is needed to avoid uncontrolled postponement of

The optional SW buffer handling is based on the so-called Credit Based Shaper algorithm (CBS). A CBS algorithm distributes Ethernet frames into dedicated SW queues

The CBS algorithm uses credits given in Bytes in order to ensure a fair distribution of

The SW buffer (SW Buffer Pools) and physical memory on PHY level (HW queue) used normally are expanded with the CBS on basis of so-called SW queue. A transmission

• Call of *Eth\_ProvideTxBuffer()* will reserve a SW buffer pool of the SW buffer, store the given priority, return a pointer to the particular SW buffer pool and the unique

• After data to transmit has been copied to the given SW buffer pool, the upper layer will call *Eth\_Transmit()* with the according buffer index. The Ethernet driver

38 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

• The upper layer will copy the transmission data to the given SW buffer pool

a queue where all Ethernet frames added, independent of the VLAN priority.

[gressQueue](#page-133-1).

*[00386\)](#page-17-0)*

<span id="page-37-0"></span>**7.1.7 Buffer handling**

based on their priority.

messages due to (too) strict priority handling.

transmission chances among the different SW queues.

procedure consider at least the following points:

buffer index of this SW buffer pool.

*[BSW\\_00350,](#page-16-3) [SRS\\_BSW\\_00386\)](#page-17-0)*

will add the given buffer index to the SW queue according to the provided priority,

• SW queue are handled according to the CBS algorithm. If an element of the SW queue is rated to be transmitted by the CBS, the SW buffer pool which corresponds to the buffer index (given by the element of the SW queue) is copied to the HW queue. The SW buffer pool is released and available for further transmission

The CBS, its elements and the different API calls involved are depicted in the following

**Figure 7.5: CBS algorithm**

<span id="page-38-0"></span>**[SWS\_Eth\_00263]** dIf the configuration parameter EthCtrlConfigSwBufferHandling is set to TRUE, then the optional SW buffer handling shall be enabled.c*[\(SRS\\_Eth\\_00146\)](#page-18-3)*

**Note:** If buffer handling is supported by hardware, it is recommended to deactivate the

<span id="page-38-1"></span>**[SWS\_Eth\_00299]**{OBSOLETE} dIf the configuration parameter EthCtrlConfigSw BufferHandling is set to TRUE, then one SW FIFO shall be available per configured

<span id="page-38-2"></span>**[SWS\_Eth\_CONSTR\_00002]**{DRAFT} dIf the configuration parameter EthCtrlConfigSwBufferHandling is set to TRUE, then one SW queue per configured EthCtrlCon-

<span id="page-38-3"></span>**[SWS\_Eth\_CONSTR\_00003]**{DRAFT} dIf the configuration parameter EthCtrlConfigSwBufferHandling is set to TRUE, then at least two egress queues (via EthCtrlCon-

39 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

software buffer handling by setting EthCtrlConfigSwBufferHandling to FALSE.

EthCtrlConfigEgressFifo.c*[\(SRS\\_Eth\\_00146\)](#page-18-3)*

figEgressQueue shall be available.c*[\(SRS\\_Eth\\_00146\)](#page-18-3)*

figEgressQueue) shall be configured.c*[\(SRS\\_Eth\\_00146\)](#page-18-3)*

which was previously given within the call of *Eth\_ProvideTxBuffer()*

requests.

graphic:

**Note:** Each SW queue configuration is derived from exactly one given EthCtrlConfigE-

<span id="page-39-2"></span>**[SWS\_Eth\_00298]**{OBSOLETE} dIf the configuration parameter EthCtrlConfigSw BufferHandling is set to TRUE, then each SW FIFO shall handle frames according to the configured priorities given by EthCtrlConfigEgressFifoPriorityAssignment aggregated by the according EthCtrlConfigEgressFifo. If no EthCtrlConfigEgressFifoPriorityAssignment is configured, then any priority shall be handled by this SW FIFO.c

<span id="page-39-3"></span>**[SWS\_Eth\_00302]**{DRAFT} dIf the configuration parameter EthCtrlConfigSwBuffer Handling is set to TRUE, then each SW queue shall handle frames according to the configured priorities given by EthCtrlConfigEgressQueuePriorityAssignment aggregated by the according EthCtrlConfigEgressQueue. If no EthCtrlConfigEgressQueue PriorityAssignment is configured, then any priority shall be handled by this SW queue.c

**Note:** It is recommended to assign exactly one priority per EthCtrlConfigEgressQueue

<span id="page-39-0"></span>**[SWS\_Eth\_00264]**{OBSOLETE} dIf the config parameter EthCtrlConfigSwBufferHandling is set to TRUE, then each SW FIFO shall have the total amount of elements given by EthCtrlConfigEgressFifoBufTotal ( [\[ECUC\\_Eth\\_00050\]](#page-119-0)). Each element shall be of

<span id="page-39-4"></span>**[SWS\_Eth\_00303]**{DRAFT} dIf the configuration parameter EthCtrlConfigSwBuffer Handling is set to TRUE, then each SW queue shall have the total amount of elements given by EthCtrlConfigEgressQueueBufTotal (see t.b.d.). Each element shall be

**Note:** SW queues have to store the buffer index which was reserved in a previous call

<span id="page-39-1"></span>**[SWS\_Eth\_00297]**{OBSOLETE} dIf the config parameter EthCtrlConfigSwBufferHandling is set to TRUE, then a SW buffer shall be provided with a size according to all configured EthCtrlConfigEgressFifo's. The size of each EthCtrlConfigEgressFifo shall be calculated in bytes by considering the following formula: size of one EthCtrlConfigEgressFifo = EthCtrlConfigEgressFifoBufTotal \* EthCtrlConfigEgressFifoBufLenByte.c

<span id="page-39-5"></span>**[SWS\_Eth\_00304]**{DRAFT} dIf the config parameter EthCtrlConfigSwBufferHandling is set to TRUE, then a SW buffer shall be provided with a size according to all configured EthCtrlConfigEgressQueue's. The size of each EthCtrlConfigEgressQueue shall be calculated in bytes by considering the following formula: size of one EthCtrlConfigEgressQueue = EthCtrlConfigEgressQueueBufTotal \* EthCtrlConfigEgressQueue-

**Note:** Along with the SW buffer, the Ethernet driver has to handle the mapping between the given priority (provided by *Eth\_ProvideTxBuffer*) and the according buffer index of

40 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

to support the performance of a software shaping algorithm.

type Eth\_BufIdxType.c*[\(SRS\\_Eth\\_00146\)](#page-18-3)*

of type Eth\_BufIdxType.c*[\(SRS\\_Eth\\_00146\)](#page-18-3)*

of *Eth\_ProvideTxBuffer()*.

*[\(SRS\\_Eth\\_00146\)](#page-18-3)*

BufLenByte.c*[\(SRS\\_Eth\\_00146\)](#page-18-3)*

the reserved SW puffer pool.

gressFifo.

*[\(SRS\\_Eth\\_00146\)](#page-18-3)*

*[\(SRS\\_Eth\\_00146\)](#page-18-3)*

<span id="page-40-0"></span>**[SWS\_Eth\_00265]**{OBSOLETE} dAll SW FIFOs shall follow the criteria listed here:

• The SW FIFOs shall support independent configuration regardless of any settings

• The SW queue shall support independent configuration regardless of any settings

**Note:** Regarding last bulletin point, it is recommended to use different settings of EthCtrlConfigEgressQueueCreditBasedShaperIdleSlope and EthCtrlConfigEgressQueue-CreditBasedShaperSendSlope per SW queue. Those two configuration parameters

<span id="page-40-1"></span>**[SWS\_Eth\_00266]**{OBSOLETE} dSW FIFOs shall be iterated and their credits account

• Credits are only accumulated for SW FIFOs which have at least one message queued inside them. Empty SW FIFOs do not accumulate credits and their credits

• Iterate through all SW FIFOs, starting at the highest priority SW FIFO and descending, and add the amount of credits accumulated since the last *Eth\_MainFunction()* call. The amount of credits accumulated is given by EthCtrl-

• If a SW FIFO reaches EthCtrlConfigShaperMaxCredit then the credit accumula-

tion shall stop at that point and the next SW FIFO in the row is handled.

<span id="page-40-3"></span>**[SWS\_Eth\_00306]**{DRAFT} dSW queue shall be iterated and their credits account be

• Credits are only accumulated for SW queues which have at least one message queued inside them. Empty SW queues do not accumulate credits and their

• Iterate through all SW queues, starting at the highest priority SW queue and descending, and add the amount of credits accumulated since the last *Eth\_MainFunction()* call. The amount of credits accumulated is given by EthCtrl-

41 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

can be used to freely configure the output rate of the SW queue as demanded.

• Each SW FIFO shall be filled and read out according to FIFO principles.

<span id="page-40-2"></span>**[SWS\_Eth\_00305]**{DRAFT} dAll SW queues shall follow the criteria listed here:

• Each SW queue shall be filled and read out according to FIFO principles.

on the rest of SW FIFOs.

on the rest of SW queue.

be updated in the following way and order:

counter shall be set to 0.

ConfigShaperIdleSlope.

updated in the following way and order:

credits counter shall be set to 0.

ConfigEgressQueueCreditBasedShaperIdleSlope.

c*[\(SRS\\_Eth\\_00146\)](#page-18-3)*

c*[\(SRS\\_Eth\\_00146\)](#page-18-3)*

c*[\(SRS\\_Eth\\_00146\)](#page-18-3)*

• If a SW queue reaches EthCtrlConfigQueueCreditBasedShaperMaxCredit then the credit accumulation shall stop at that point and the next SW queue in the row

<span id="page-41-0"></span>**[SWS\_Eth\_00267]** dIf Eth\_ProvideTxBuffer() is called and EthCtrlConfigSwBufferHandling is set to TRUE, a tuple of BuffIdx pointer to the SW buffer pool (which is returned) and priority (provided by argument of the current function call) shall be stored.c*[\(SRS\\_-](#page-18-3)*

<span id="page-41-1"></span>**[SWS\_Eth\_00268]**{OBSOLETE} dWhen *Eth\_Transmit()* is called and EthCrtlConfigSwBufferHandling is set to TRUE, the given BuffIdx pointer shall be assigned to the SW FIFO with the EthCtrlConfigEgressFifoPriorityAssignment which matches the priority given previously by the previous Eth\_ProvideTxBuffer() call (see

<span id="page-41-4"></span>**[SWS\_Eth\_00307]**{DRAFT} dWhen *Eth\_Transmit()* is called and EthCtrlConfigSwBufferHandling is set to TRUE, the given BuffIdx pointer shall be assigned to the SW queue with the EthCtrlConfigEgressQueuePriorityAssignment which matches the priority given previously by the previous Eth\_ProvideTxBuffer() call (see

<span id="page-41-2"></span>**[SWS\_Eth\_00269]**{OBSOLETE} dUpon calling *Eth\_Transmit()*, messages from the SW FIFOs shall be moved to the HW FIFO as described in [\[SWS\\_Eth\\_00271\]](#page-42-0).c*[\(SRS\\_-](#page-18-3)*

<span id="page-41-5"></span>**[SWS\_Eth\_00308]**{DRAFT} dUpon calling *Eth\_Transmit()*, messages from the SW queue shall be moved to the HW queue as described in [\[SWS\\_Eth\\_00310\]](#page-42-2).c*[\(SRS\\_-](#page-18-3)*

<span id="page-41-3"></span>**[SWS\_Eth\_00270]**{OBSOLETE} dIn the context of *Eth\_MainFunction()*, the following

• All SW FIFOs shall be iterated and their credits account updated as specified in

• All SW FIFOs shall be iterated and checked for messages which are ready for

• For each SW FIFO iterated, transmission shall be attempeted as specified in

<span id="page-41-6"></span>**[SWS\_Eth\_00309]**{DRAFT} dIn the context of *Eth\_MainFunction()*, the following ac-

42 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

• All SW queue shall be iterated and their credits account updated as specified in

is handled.

[\[SWS\\_Eth\\_00267\]](#page-41-0)).c*[\(SRS\\_Eth\\_00146\)](#page-18-3)*

[\[SWS\\_Eth\\_00267\]](#page-41-0)).c*[\(SRS\\_Eth\\_00146\)](#page-18-3)*

actions shall be executed in the given order:

tions shall be executed in the given order:

[\[SWS\\_Eth\\_00266\]](#page-40-1).

[\[SWS\\_Eth\\_00271\]](#page-42-0).

[\[SWS\\_Eth\\_00306\]](#page-40-3).

transmission.

c*[\(SRS\\_Eth\\_00146\)](#page-18-3)*

c*[\(SRS\\_Eth\\_00146\)](#page-18-3)*

*[Eth\\_00146\)](#page-18-3)*

*[Eth\\_00146\)](#page-18-3)*

*[Eth\\_00146\)](#page-18-3)*

• All SW queue shall be iterated and checked for messages which are ready for

• For each SW queue iterated, transmission shall be attempeted as specified in

<span id="page-42-0"></span>**[SWS\_Eth\_00271]**{OBSOLETE} dMessages queued inside SW FIFOs shall be moved

• Loop through each SW FIFO, starting at the highest priority in descending order.

• Move the first message inside a SW FIFO whose credit account is at least Eth

• If EthTrcvPhysLayerPLCAMaxBurstCount is set to 0 then only one message is moved to the HW FIFO and the iteration to the next SW FIFOs is stopped.

• Reduce the SW FIFOs credits based on its EthCtrlConfigShaperSendSlope con-

• If EthTrcvPhysLayerPLCAMaxBurstCount is higher than 0 then proceed on top

<span id="page-42-2"></span>**[SWS\_Eth\_00310]**{DRAFT} dMessages queued inside SW queue shall be moved to

• Loop through each SW queue, starting at the highest priority in descending order.

• Move the first message inside a SW queue whose credit account is at least Eth

• If EthTrcvPhysLayerPLCAMaxBurstCount is set to 0 then only one message is moved to the HW queue and the iteration to the next SW queue is stopped.

• Reduce the SW FIFOs credits based on its EthCtrlConfigEgressQueueCredit-

• If EthTrcvPhysLayerPLCAMaxBurstCount is higher than 0 then proceed on top

<span id="page-42-1"></span>**[SWS\_Eth\_00272]**{OBSOLETE} dIf EthTrcvPhysLayerPLCAMaxBurstCount is higher than 0, as many messages as EthTrcvPhysLayerPLCAMaxBurstCount indicates shall be moved additionally to the HW FIFO. The selection of each message shall be based

<span id="page-42-3"></span>**[SWS\_Eth\_00311]**{DRAFT} dIf EthTrcvPhysLayerPLCAMaxBurstCount is higher than 0, as many messages as EthTrcvPhysLayerPLCAMaxBurstCount indicates shall be

43 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

CtrlConfigEgressQueueCreditBasedShaperMinCredit to the HW queue.

transmission.

c*[\(SRS\\_Eth\\_00146\)](#page-18-3)*

figuration.

c*[\(SRS\\_Eth\\_00146\)](#page-18-3)*

c*[\(SRS\\_Eth\\_00146\)](#page-18-3)*

[\[SWS\\_Eth\\_00310\]](#page-42-2).

to the HW FIFO in the following way and order:

as specified in [\[SWS\\_Eth\\_00272\]](#page-42-1).

the HW queue in the following way and order:

BasedShaperSendSlope configuration.

on the requirements in [\[SWS\\_Eth\\_00271\]](#page-42-0).c*[\(SRS\\_Eth\\_00146\)](#page-18-3)*

as specified in [\[SWS\\_Eth\\_00311\]](#page-42-3).

CtrlConfigShaperMinCredit to the HW FIFO.

moved additionally to the HW queue. The selection of each message shall be based

If HW Timestamping support is enabled ([EthGlobalTimeSupport](#page-151-0) is set to TRUE), it is expected, that the Ethernet Controller supports a HW clock to perform HW timestamping for Timesync frames (Ethertype = 0x88F7) ingressed and egressed on the

In addition, if supported by the Ethernet Controller, the Ethernet Driver may support an adjustable PTP HW clock (PHC), i.e., a clock that is adjustable in rate and offset. (refer

Finally, if a PHC is supported, the Ethernet Driver may also support the generation of

<span id="page-43-3"></span>**[SWS\_Eth\_00176]**{OBSOLETE} dThe Global Time interfaces shall be used to access

If the Ethernet Controller supports HW timestamping (refer to [EthGlobalTimeSup](#page-151-0)[port](#page-151-0)), the Ethernet Driver module will provide the following APIs to the upper layer to

• [Eth\\_GetIngressTimeStamp](#page-89-1) to read the ingress timestamp of a received frame

• [Eth\\_GetEgressTimeStamp](#page-88-1) to read the egress timestamp of a transmitted

• [Eth\\_GetCurrentTimeTuple](#page-82-4) to read the current value of the timestamping HW

If the Ethernet Controller supports an adjustable PTP HW Clock (refer to [EthPhcSup](#page-153-0)[port](#page-153-0)), the Ethernet Driver allows the upper layer to read and set the PHC using the

44 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

• [Eth\\_EnableEgressTimeStamp](#page-87-6) to enable timestamping for a frame

clock and, if supported, the current value of the PTP HW clock (PHC)

• [Eth\\_GetPhcTime](#page-85-7) to read the current value of the PHC

• [Eth\\_SetPhcTime](#page-83-7) to set the current value of the PHC

a Pulse-Per-Second (PPS) signal (refer to chapter [subsubsection](#page-46-0) [7.1.8.3\)](#page-46-0)

the time synchronization functionalities (see document [\[13\]](#page-12-14)).c*()*

on the requirements in [\[SWS\\_Eth\\_00310\]](#page-42-2).c*[\(SRS\\_Eth\\_00146\)](#page-18-3)*

<span id="page-43-0"></span>**7.1.8 HW Clock Handling**

to chapter [subsubsection](#page-43-2) [7.1.8.2\)](#page-43-2).

<span id="page-43-1"></span>**7.1.8.1 HW Timestamping**

enable HW timestamping:

<span id="page-43-2"></span>**7.1.8.2 Adjustable PTP HW Clock (PHC)**

frame.

following APIs:

controller port (refer to [subsubsection](#page-43-1) [7.1.8.1\)](#page-43-1).

• [Eth\\_SetPhcCorrection](#page-84-6) to apply a given rate and offset value as correction

[Eth\\_SetPhcTime](#page-83-7) is used to set an absolute value of a PHC. [Eth\\_SetPhcCorrec](#page-84-6)[tion](#page-84-6) is used to apply rate and offset correction to an PHC. [Eth\\_SetPhcTime](#page-83-7) is typically called if the upper layer detect a jump of the synchronized time (e.g. after first reception of a time sync message from a global time provider). Afterwards the PHC is adjusted with rate deviation and offset correction values which are calculated by the upper layer as deviation from a global time provider. The upper layer is responsible to

<span id="page-44-3"></span>**[SWS\_Eth\_CONSTR\_00010]**{DRAFT} dIf [EthGlobalTimeSupport](#page-151-0) is set to FALSE,

<span id="page-44-0"></span>**[SWS\_Eth\_00373]**{DRAFT} dIf [Eth\\_SetPhcTime](#page-83-7) or [Eth\\_SetPhcCorrection](#page-84-6) is called and the given [EthClkUnitIdx](#page-112-0) address an [EthClkUnit](#page-112-1) where all referenced [EthCtrlClk](#page-111-0)s have [EthCtrlClkAdjustmentEnable](#page-111-1) set to FALSE, then the Ethernet driver shall return with E\_NOT\_OK, or, if development error detection is enabled [\(](#page-150-1) [EthDevErrorDetect](#page-150-1) set to TRUE), the Ethernet driver shall report development error

<span id="page-44-1"></span>**[SWS\_Eth\_00374]**{DRAFT} dIf [Eth\\_SetPhcTime](#page-83-7) is called and the given [EthClkU](#page-112-0)[nitIdx](#page-112-0) address an [EthClkUnit](#page-112-1) where a referenced [EthCtrlClk](#page-111-0) has [EthCtrl-](#page-111-1)[ClkAdjustmentEnable](#page-111-1) set to TRUE, then the Ethernet driver shall apply the times-

<span id="page-44-2"></span>**[SWS\_Eth\_00375]**{DRAFT} dIf [Eth\\_SetPhcCorrection](#page-84-6) is called and the given [EthClkUnitIdx](#page-112-0) address an [EthClkUnit](#page-112-1) where a referenced [EthCtrlClk](#page-111-0) has [EthCtrlClkAdjustmentEnable](#page-111-1) set to TRUE, then the Ethernet driver shall apply the value for rate deviation given with [rateDeviation](#page-84-7) and the value for offset correc-

<span id="page-44-4"></span>**[SWS\_Eth\_CONSTR\_00011]**{DRAFT} dTwo different [EthCtrlClk](#page-111-0)s which are referenced by the same [EthClkUnit](#page-112-1) via [EthClkUnitTimePhcRef](#page-113-0) and [EthClkUnit-](#page-113-1)[TimeStampingRef](#page-113-1) shall allow one of the following configurations, all other constella-

• both [EthCtrlClk](#page-111-0)s have [EthCtrlClkAdjustmentEnable](#page-111-1) set to FALSE

• [EthCtrlClk](#page-111-0) referenced via [EthClkUnitTimePhcRef](#page-113-0) shall have [EthCtrl-](#page-111-1)[ClkAdjustmentEnable](#page-111-1) set to TRUE and [EthCtrlClk](#page-111-0) referenced via [Eth-](#page-113-1)[ClkUnitTimeStampingRef](#page-113-1) shall have [EthCtrlClkAdjustmentEnable](#page-111-1) set

45 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

tamp value given with [timeStampPtr](#page-83-8) to this [EthCtrlClk](#page-111-0).c*[\(SRS\\_Eth\\_00167\)](#page-18-4)*

call [Eth\\_SetPhcTime](#page-83-7) and [Eth\\_SetPhcCorrection](#page-84-6) in a sensible way.

then [EthPhcSupport](#page-153-0) shall be set to FALSEc*[\(SRS\\_Eth\\_00167\)](#page-18-4)*

[ETH\\_E\\_CLOCK\\_ADJUSTMENT\\_FAILED](#page-48-6).c*[\(SRS\\_Eth\\_00167\)](#page-18-4)*

tion given with [offset](#page-84-8) to this [EthCtrlClk](#page-111-0).c*[\(SRS\\_Eth\\_00167\)](#page-18-4)*

tions shall be rejected as invalid:

to FALSE.

c*[\(SRS\\_Eth\\_00167\)](#page-18-4)*

for the PHC

**7.1.8.2.1 Cross-Timestamping of PTP HW Clock and Timestamping Clock**

a crosstimestamping of the two clocks.

[ClkUnitTimePhcRef](#page-113-0)

not further detailed in this document.

c*[\(SRS\\_Eth\\_00167\)](#page-18-4)*

[TimePhcRef](#page-113-0)

c*[\(SRS\\_Eth\\_00167\)](#page-18-4)*

[TimeStampingRef](#page-113-1)

for reading

enced via [EthClkUnitTimeStampingRef](#page-113-1).

[TimeTuplePtr](#page-82-5) of [Eth\\_GetCurrentTimeTuple](#page-82-4) by

timestamped value of the PTP HW clock

[TimeTuplePtr](#page-82-5) of [Eth\\_GetCurrentTimeTuple](#page-82-4) by

timestamped value of the PTP HW clock

timestamped value of the timestamping HW clock

timestamped value of the timestamping HW clock

read

If a PHC is supported, the upper layer time synchronization protocol that makes use of it needs to correlate the PHC value to the timestamping clock value, i.e., it needs to do

<span id="page-45-0"></span>**[SWS\_Eth\_00339]**{DRAFT} dIf [EthClkUnitCrossTimestampingSupport](#page-112-2) is set to [HW\\_XTIMESTAMPING](#page-112-3), then the Ethernet Driver shall trigger the cross-timestamping in HW in the context of [Eth\\_GetCurrentTimeTuple](#page-82-4) of the given [EthClkUnit](#page-112-1) and

• the cross-timestamped value of the PTP HW clock which is referenced via [Eth-](#page-113-0)

• and the cross-timestamped value of the timestamping HW clock which is refer-

• setting the disciplinedClockValue of TimeTupleType to the cross-

• and setting the timestampClockValue of TimeTupleType to the cross-

**Note:** HW supported cross-timestamping is a very HW dependend feature, which is

<span id="page-45-1"></span>**[SWS\_Eth\_00340]**{DRAFT} dIf [EthClkUnitCrossTimestampingSupport](#page-112-2) is set to [SW\\_XTIMESTAMPING](#page-112-4), then the Ethernet Driver shall perform two consecutive read operations of the given [EthClkUnit](#page-112-1) in the context of [Eth\\_GetCurrentTimeTuple](#page-82-4)

• the value of the PTP HW clock which is referenced via [EthClkUnit-](#page-113-0)

• the value of the timestamping HW clock which is referenced via [EthClkUnit-](#page-113-1)

• setting the disciplinedClockValue of TimeTupleType to the cross-

• and setting the timestampClockValue of TimeTupleType to the cross-

46 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

and return the values as TimeTupleType addressed via out parameter [current-](#page-82-5)

and return the values as TimeTupleType addressed via out paramter [current-](#page-82-5)

<span id="page-46-1"></span>**[SWS\_Eth\_00341]**{DRAFT} dIf [EthClkUnitCrossTimestampingSupport](#page-112-2) is set to [NO\\_XTIMESTAMPING](#page-112-5), then the Ethernet Driver shall read the value of the timestamping HW clock, which is referenced via [EthClkUnitTimeStampingRef](#page-113-1) by the given [EthClkUnit](#page-112-1), in context of [Eth\\_GetCurrentTimeTuple](#page-82-4) and return the value as TimeTupleType addressed via out parameter [currentTimeTuplePtr](#page-82-5) of [Eth\\_GetCurrentTimeTuple](#page-82-4), where disciplinedClockValue and timestampClockValue of TimeTupleType are set to same value read from the timestamping

A Pulse-Per-Second signal allows to compare the phase of a HW clock to a reference clock. Refer to [\[14,](#page-12-15) FO\_EXP\_TimeSensitiveNetworkFeatures] for more details. It is assumed that the PPS signal gerneration as configured by the [EthCtrlPulsePer-](#page-114-1)

<span id="page-46-4"></span>**[SWS\_Eth\_CONSTR\_00012]**{DRAFT} dA [EthCtrlPulsePerSecondConfig](#page-114-1) configuration shall be rejected as invalid, if the affected Ethernet controller hardware do

<span id="page-46-2"></span>**[SWS\_Eth\_00342]**{DRAFT} dIf [EthCtrlPulsePerSecondConfig](#page-114-1) is configured and the affected Ethernet controller support PPS signal generation and PPS signal output property configuration ([EthCtrlPulsePerSecondDutyCycle](#page-114-2), [EthC](#page-115-0)[trlPulsePerSecondFrequency](#page-115-0) and [EthCtrlPulsePerSecondStartEnum](#page-115-1)), then the Ethernet Driver shall use the configuration [EthCtrlPulsePerSecondCon](#page-114-1)[fig](#page-114-1) to configure the PHC (referenced by [EthCtrlPulsePerSecondClockRef](#page-115-2) such

<span id="page-46-3"></span>**[SWS\_Eth\_00377]**{DRAFT} dIf [EthCtrlPulsePerSecondConfig](#page-114-1) is configured and the affected Ethernet controller is limited to PPS signal generation and has no capability to configure the PPS signal output properties ([EthCtrlPulsePerSecond-](#page-114-2)[DutyCycle](#page-114-2), [EthCtrlPulsePerSecondFrequency](#page-115-0) and [EthCtrlPulsePerSec](#page-115-1)[ondStartEnum](#page-115-1)), then the Ethernet Driver shall consider only those PPS signal output

**Note**: If an Ethernet controller hardware is limited to generate a PPS signal without having capability to configure the PPS signal output properties (e.g. frequency, duty cycle), then it should still be possible to use this PPS signal generation. It is recommended to use configured PPS signal output properties for hardware configuration only. It is not recommended to cover missing hardware capabilities for PPS signal

47 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

configuration properties which are supported by hardware.c*[\(SRS\\_Eth\\_00168\)](#page-18-5)*

[SecondConfig](#page-114-1) is derived automatically from the PHC and driven in hardware.

• with a duty cycle of [EthCtrlPulsePerSecondDutyCycle](#page-114-2)

• and a frequency of [EthCtrlPulsePerSecondFrequency](#page-115-0)

HW clockc*[\(SRS\\_Eth\\_00167\)](#page-18-4)*

that it generates

c*[\(SRS\\_Eth\\_00168\)](#page-18-5)*

• a square wave PPS signal

<span id="page-46-0"></span>**7.1.8.3 Generation of a Pulse-Per-Second (PPS) Signal**

not support PPS signal generation.c*[\(SRS\\_Eth\\_00168\)](#page-18-5)*

output property configuration in software, since this could impact accuracy of the PPS

<span id="page-47-3"></span>**[SWS\_Eth\_00376]**{DRAFT} dIf [EthCtrlPulsePerSecondConfig](#page-114-1) has [EthC](#page-115-1)[trlPulsePerSecondStartEnum](#page-115-1) set to RISING\_EDGE and the Ethernet contoller hardware support configure PPS signal output properties, then the periode of the square wave PPS signal shall start with a rising edge. Otherwise the square wave

**Note:** The HW will only start/stop generation of the PPS signal, if explicitly requested

<span id="page-47-1"></span>**[SWS\_Eth\_00343]**{DRAFT} dIf [Eth\\_SetPpsSignalMode](#page-87-7) is called with [signalMode](#page-87-8) set to TRUE and [EthCtrlPulsePerSecondConfig](#page-114-1) is configured for the given [Ctr](#page-87-9)[lIdx](#page-87-9), then the Ethernet Driver shall start the PPS signal generation in hardware.c

<span id="page-47-4"></span>**[SWS\_Eth\_00378]**{DRAFT} dIf [Eth\\_SetPpsSignalMode](#page-87-7) is called with [signalMode](#page-87-8) set to FALSE and [EthCtrlPulsePerSecondConfig](#page-114-1) is configured for the given [Ctr](#page-87-9)[lIdx](#page-87-9), then the Ethernet Driver shall stop the PPS signal generation in hardware.c

<span id="page-47-5"></span>**[SWS\_Eth\_00379]**{DRAFT} dIf [Eth\\_SetPpsSignalMode](#page-87-7) is called and [EthC](#page-114-1)[trlPulsePerSecondConfig](#page-114-1) is configured for the given [CtrlIdx](#page-87-9) and the affected hardware has already reached the requested [signalMode](#page-87-8) mode, then the Ethernet

<span id="page-47-2"></span>**[SWS\_Eth\_00344]**{DRAFT} dIf [Eth\\_SetPpsSignalMode](#page-87-7) is called and [EthC](#page-114-1)[trlPulsePerSecondConfig](#page-114-1) is NOT configured for the given [CtrlIdx](#page-87-9), then the

**[SWS\_Eth\_00012]** dThe Ethernet Driver module shall provide an XML file that contains the data, which is required for the SW identification (it shall contain the vendor identification, module ID and software version information), configuration and integration process. This file should describe vendor specific configuration parameters as well

**[SWS\_Eth\_00125]** dThe MCG shall read the ECU configuration description of the Ethernet Driver module(s). Ethernet Driver related configuration data is contained in the

**[SWS\_Eth\_00126]** dThe MCG shall ensure the consistency of the generated configu-

**[SWS\_Eth\_00013]** dThe configuration of the Ethernet Driver module shall be calculated at ECU configuration time. None of the communication parameters shall be cal-

48 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

Driver shall ignore the mode request and return with E\_OK.c*[\(SRS\\_Eth\\_00168\)](#page-18-5)*

Ethernet Driver shall return with E\_NOT\_OK.c*[\(SRS\\_Eth\\_00168\)](#page-18-5)*

as it should contain recommended configuration parameter values.c*()*

Ethernet Driver module configuration description.c*()*

PPS signal shall start with a falling edge.c*[\(SRS\\_Eth\\_00168\)](#page-18-5)*

signal generation.

*[\(SRS\\_Eth\\_00168\)](#page-18-5)*

*[\(SRS\\_Eth\\_00168\)](#page-18-5)*

ration data.c*()*

culated at runtime.c*()*

by [Eth\\_SetPpsSignalMode](#page-87-7)

<span id="page-47-0"></span>**7.1.9 Configuration description**

**[SWS\_Eth\_00014]** dThe start address of post-build time configuration data shall be

An assignment of those configuration classes to configuration parameters can be found

A detailed description of all Ethernet Driver related configuration parameters can be

Section 7.2 "Error Handling" of the document *"General Specification of Basic Software Modules"* [\[3\]](#page-12-4), describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error value* Invalid controller index ETH\_E\_INV\_CTRL\_IDX 0x01 Eth module or controller was not initialized ETH\_E\_UNINIT 0x02 Invalid pointer in parameter list ETH\_E\_PARAM\_POINTER 0x03 Invalid parameter ETH\_E\_INV\_PARAM 0x04 Invalid mode ETH\_E\_INV\_MODE 0x05 Invalid clock unit index ETH\_E\_INV\_CLKUNIT\_IDX 0x06

No egress queue for requested priority available ETH\_E\_UNKNOWN\_EGRESS\_PRIORITY 0x08

REJECTED

<span id="page-48-5"></span>IDENTIFIED

49 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

ETH\_E\_CLOCK\_ADJUSTMENT\_FAILED 0x07

ETH\_E\_EXCEED\_EGRESS\_QUEUE\_ELEMENT 0x09

ETH\_E\_RX\_HANDLE\_ID\_NOT\_ASSOCIATED 0x0B

<span id="page-48-6"></span><span id="page-48-3"></span><span id="page-48-2"></span>0x0A

0x0C

<span id="page-48-4"></span>ETH\_E\_HW\_SUPPORTED\_DATA\_TRANSFER\_

ETH\_E\_NO\_MATCHING\_INGRESS\_QUEUE\_

<span id="page-48-7"></span>**[SWS\_Eth\_00016] Definiton of development errors in module Eth** d

*Note:* For more details regarding the intialization please refer to section [8.3.1.](#page-67-2)

passed during module initialization.c*()*

found in chapter [10](#page-101-0) of this document.

<span id="page-48-0"></span>**7.2 Error Classification**

the respective subsections below.

Clock adjustment in absolut value or rate/offset

The size of the Ethernet frame exceed the available egress queue element size

A requested hardware supported data transfer

A rx handle id is not associated with an ingress

A received Ethernet frame could not be enqueued

<span id="page-48-1"></span>**7.2.1 Development Errors**

in chapter [10.](#page-101-0)

BSW modules.

correction failed

queue element.

c*()*

in any ingress queue

was rejected by hardware

<span id="page-49-0"></span>**7.2.2 Runtime Errors**

Ethernet Controller

c*()*

Failure or incorrect communication with the

<span id="page-49-1"></span>**7.2.3 Transient Faults**

There are no transient faults.

<span id="page-49-2"></span>**7.2.4 Production Errors**

the module via Dem.h.

**[SWS\_Eth\_00173]** d

Detection Criteria:

c*()*

There are no production errors.

<span id="page-49-3"></span>**7.2.5 Extended Production Errors**

Error Name: ETH\_E\_ACCESS

Secondary Parameters: None. Time Required: None. Monitor Frequency None.

Short Description: Ethernet Controller Access Failure.

Long Description: Monitors the access to the Ethernet Controller.

<span id="page-49-5"></span>**[SWS\_Eth\_91014] Definiton of runtime errors in module Eth** d

*Type of error Related error code Error value* All egress queue elements are occupied ETH\_E\_EGRESS\_QUEUE\_OCCUPIED 0x01 All ingress queues elements are occupied ETH\_E\_INRESS\_QUEUE\_OCCUPIED 0x02

Extended production errors are handled as events of the Diagnostic Event Manager. The event IDs are defined in the following tables, while the actual values are assigned externally by the configuration of the Diagnostic Event Manager, and are included in

50 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

Fail When access to the Ethernet

Pass When access to the Ethernet

Controller fails the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_

Controller succeds the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREPASSED to DEM.

PREFAILED to DEM.

<span id="page-49-4"></span>ETH\_E\_COMMUNICATION 0x06

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED

successfully initialized the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREPASSED to DEM.

successfully initialized the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREPASSED to DEM.

Fail When lost frames are detected the

Fail When invalid frames are detected the

Pass When Ethernet Controller is

to DEM.

to DEM.

Pass When Ethernet Controller is

to DEM.

**[SWS\_Eth\_00174]** d

**[SWS\_Eth\_00219]** d

**[SWS\_Eth\_00220]** d

Detection Criteria:

Detection Criteria:

c*()*

c*()*

Error Name: ETH\_E\_RX\_FRAMES\_LOST Short Description: Ethernet Frames Lost.

Secondary Parameters: None. Time Required: None. Monitor Frequency None.

Error Name: ETH\_E\_CRC Short Description: CRC Failure

Secondary Parameters: None. Time Required: None. Monitor Frequency None.

Error Name: ETH\_E\_UNDERSIZEFRAME Short Description: Frame Size Underflow

Long Description: Monitors undersize Ethernet frames during reception.

Detection Criteria: Fail When invalid frames are detected the

5

51 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

Long Description: Monitors the loss of Ethernet frames during reception.

Long Description: Monitors invalid Ethernet frames during reception.

successfully initialized the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREPASSED to DEM.

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED

successfully initialized the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREPASSED to DEM.

successfully initialized the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREPASSED to DEM.

4

Secondary Parameters: None. Time Required: None.

Monitor Frequency None.

Secondary Parameters: None. Time Required: None. Monitor Frequency None.

Secondary Parameters: None. Time Required: None. Monitor Frequency None.

Error Name: ETH\_E\_ALIGNMENT Short Description: Frame Alignment Error Long Description: Monitors alignment errors.

Error Name: ETH\_E\_OVERSIZEFRAME Short Description: Frame Size Overflow

Long Description: Monitors oversize Ethernet frames during reception.

**[SWS\_Eth\_00221]** d

**[SWS\_Eth\_00222]** d

Detection Criteria:

Detection Criteria:

c*()*

c*()*

c*()*

Pass When Ethernet Controller is

Fail When invalid frames are detected the

Fail When invalid frames are detected the

Pass When Ethernet Controller is

52 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

to DEM.

Pass When Ethernet Controller is

to DEM.

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED

successfully initialized the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREPASSED to DEM.

successfully initialized the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREPASSED to DEM.

Fail When frame collisions are detected the

Fail When fram collisions are detected the

Pass When Ethernet Controller is

to DEM.

to DEM.

Pass When Ethernet Controller is

to DEM.

**[SWS\_Eth\_00223]** d

**[SWS\_Eth\_00224]** d

**[SWS\_Eth\_00225]** d

Detection Criteria:

Detection Criteria:

c*()*

c*()*

Error Name: ETH\_E\_SINGLECOLLISION Short Description: Single Frame Collision

Error Name: ETH\_E\_MULTIPLECOLLISION Short Description: Multiple Frame Collision

Long Description: Monitors Ethernet multiple frame collision.

Secondary Parameters: None. Time Required: None. Monitor Frequency None.

Secondary Parameters: None. Time Required: None. Monitor Frequency None.

Error Name: ETH\_E\_LATECOLLISION Short Description: Late Frame Collision

Long Description: Monitors Ethernet late frame collision.

Detection Criteria: Fail When frame collisions are detected the

5

53 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

Long Description: Monitors Ethernet single frame collision.

successfully initialized the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREPASSED to DEM.

4

54 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

Secondary Parameters: None. Time Required: None. Monitor Frequency None.

c*()*

Pass When Ethernet Controller is

<span id="page-54-0"></span>**8 API specification**

This chapter lists all types included from the following modules:

*Module Header File Imported Type*

Dem Rte\_Dem\_Type.h Dem\_EventIdType

Icu Icu.h Icu\_ChannelType

Std Std\_Types.h Std\_ReturnType

**[SWS\_Eth\_00156] Definition of datatype Eth\_ConfigType** d

*Description* Implementation specific structure of the post build configuration

55 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-54-4"></span>**[SWS\_Eth\_00026] Definition of imported datatypes of module Eth** d

ComStack\_Types.h BufReq\_ReturnType ComStack\_Types.h ListElemStructType (draft) ComStackTypes.h TimeStampQualType (draft) ComStackTypes.h TimeStampType (draft)

ComStackTypes.h TimeTupleType (draft)

Rte\_Dem\_Type.h Dem\_EventStatusType

Spi.h Spi\_ChannelType Spi.h Spi\_DataBufferType Spi.h Spi\_NumberOfDataType Spi.h Spi\_SequenceType

Spi.h Spi\_StatusType

Std\_Types.h Std\_VersionInfoType

<span id="page-54-1"></span>**8.1 Imported types**

ComStack\_Types

c*[\(SRS\\_Eth\\_00127\)](#page-17-1)*

<span id="page-54-2"></span>**8.2 Type definitions**

<span id="page-54-5"></span>*Name* Eth\_ConfigType *Kind* Structure

<span id="page-54-3"></span>**8.2.1 Eth\_ConfigType**

*Available via* Eth.h

c*()*

Spi

and set its corresponding hardware to a low-power sleep mode and initiate a sleep process, if the Ethernet hardware provides such a feature. E.g. request a sleep on data line for OA TC10 compatible Ethernet

and set its corresponding hardware to a

note, this is only used in EthIf to support silent communicaton (see COMM\_SILENT\_ COMMUNICATION). In silent communication all transmission requests are rejected

set its corresponding Ethernet hardware to a power-on mode and request an wake-up on the network, if the Ethernet hardware provides a wake-up feature. E.g. wake-up on data line for OA TC10 compatible Ethernet

<span id="page-55-0"></span>**8.2.2 Eth\_ModeType**

*Range*

c*()*

c*()*

*Name* Eth\_ModeType *Kind* Enumeration

**[SWS\_Eth\_91011] Definition of datatype Eth\_ModeType** d

ETH\_MODE\_ACTIVE\_ WITH\_WAKEUP\_ REQUEST

ETH\_MODE\_ACTIVE\_TX\_

OFFLINE

(see OA TC10)

debugging.

**[SWS\_Eth\_00159] Definition of datatype Eth\_StateType** d

*Range* ETH\_STATE\_UNINIT 0x00 Driver is not yet configured

ETH\_STATE\_INIT 0x01 Driver is configured

56 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

*Description* Status supervision used for Development Error Detection. The state shall be available for

*Available via* Eth\_GeneralTypes.h

<span id="page-55-1"></span>**8.2.3 Eth\_StateType**

*Name* Eth\_StateType *Kind* Enumeration

*Available via* Eth\_GeneralTypes.h

<span id="page-55-2"></span>ETH\_MODE\_DOWN 0x00 disable the Ethernet Rx/Tx communication

ETH\_MODE\_ACTIVE 0x01 enable the Ethernet Rx/Tx communication

EthSwt, EthTrcv) to enable and disable, respectively, the Ethernet communcation channel and set the corresponding hardware (e.g. Ethernet controller, Ethernet Switch port, Ethernet transceiver) to a low-power sleep and power on mode, respectively. The type also supports to transfer a wake-up request from the services layer (ComM) to the communication drivers (EthTrcv). This could be used e.g. for Ethernet hardware that has the capability to wake-up and sleep on data line

*Description* This is an generic type and used in the layers of the Ethernet communication stack (e.g. EthIf, Eth,

hardware

hardware

power-on mode

0x02 enable the Ethernet Rx/Tx communication,

0x03 disable the Tx communication path. Please

<span id="page-56-0"></span>**8.2.4 Eth\_FrameType**

*Kind* Type *Derived from* uint16

<span id="page-56-1"></span>**8.2.5 Eth\_DataType**

*Kind* Type

<span id="page-56-2"></span>**8.2.6 Eth\_BufIdxType**

*Kind* Type *Derived from* uint32

*Name* Eth\_BufIdxType

*Available via* Eth\_GeneralTypes.h

*Description* Ethernet buffer identifier type.

*Derived from*

c*()*

c*()*

*Name* Eth\_DataType

*Available via* Eth\_GeneralTypes.h

<span id="page-56-3"></span>used CPU.

c*()*

<span id="page-56-5"></span>*Name* Eth\_FrameType

*Available via* Eth\_GeneralTypes.h

**[SWS\_Eth\_00160] Definition of datatype Eth\_FrameType** d

**[SWS\_Eth\_00161] Definition of datatype Eth\_DataType** d

<span id="page-56-4"></span>*Basetype Variation* uint16 8 or 16 bit CPU uint32 32 bit CPU

**[SWS\_Eth\_00175] Definition of datatype Eth\_BufIdxType** d

uint8 8, 16 or 32 bit CPU

*Description* This type defines the Ethernet data type used for data transmission. Its definition depends on the

57 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

*Description* This type defines the Ethernet frame type used in the Ethernet frame header

<span id="page-57-0"></span>**8.2.7 Eth\_RxStatusType**

*Range*

c*()*

*Range*

c*()*

*Range*

*Name* Eth\_RxStatusType *Kind* Enumeration

*Available via* Eth\_GeneralTypes.h

<span id="page-57-1"></span>**8.2.8 Eth\_FilterActionType**

*Name* Eth\_FilterActionType *Kind* Enumeration

*Available via* Eth\_GeneralTypes.h

<span id="page-57-2"></span>**8.2.9 Eth\_TimeStampQualType**

*Kind* Enumeration

*Name* Eth\_TimeStampQualType (obsolete)

**[SWS\_Eth\_00162] Definition of datatype Eth\_RxStatusType** d

ETH\_RECEIVED\_MORE\_ DATA\_AVAILABLE

ETH\_REMOVE\_FROM\_

given in \*PhysAddrPtr.

FILTER

<span id="page-57-4"></span>ETH\_RECEIVED 0x00 Ethernet frame has been received, no further

ETH\_NOT\_RECEIVED 0x01 Ethernet frame has not been received, no

ETH\_ADD\_TO\_FILTER 0x00 add the MAC address to the filter, meaning

allow reception

layer

<span id="page-57-3"></span>0x01 remove the MAC address from the filter,

meaning reception is blocked in the lower

*Description* Used as out parameter in Eth\_Receive() indicates whether a frame has been received and if so,

*Description* The Enumeration Type Eth\_FilterActionType describes the action to be taklen for the MAC address

<span id="page-57-5"></span>**[SWS\_Eth\_00177]**{OBSOLETE} **Definition of datatype Eth\_TimeStampQualType** d

5

58 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

ETH\_VALID 0 – ETH\_INVALID 1 –

ETH\_UNCERTAIN 2 –

whether more frames are available or frames got lost.

**[SWS\_Eth\_00163] Definition of datatype Eth\_FilterActionType** d

frames available

further frames available

0x02 Ethernet frame has been received, more frames are available

4 *Description* Depending on the HW, quality information regarding the evaluated time stamp might be supported.

<span id="page-58-4"></span>**[SWS\_Eth\_00178]**{OBSOLETE} **Definition of datatype Eth\_TimeStampType** d

*Comment* Nanoseconds part of the time

*Comment* 32 bit LSB of the 48 bits Seconds part of the time

*Comment* 16 bit MSB of the 48 bits Seconds part of the time

0 to 999999999ns [0x3B9A C9FF] invalid value in nanoseconds: [0x3B9A CA00] to [0x3FFF

*Description* Variables of this type are used for expressing time stamps including relative time and absolute

0 to 281474976710655s == 3257812230d [0xFFFF FFFF FFFF]

<span id="page-58-5"></span>**[SWS\_Eth\_00179]**{OBSOLETE} **Definition of datatype Eth\_TimeIntDiffType** d

<span id="page-58-3"></span>5

59 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

*Type* [Eth\\_TimeStampType](#page-58-2) *Comment* time difference

*Type* boolean

calendar time. The absolute time starts at 1970-01-01.

shall discard the time stamp. **Tags:** atp.Status=obsolete

*Available via* Eth\_GeneralTypes.h

<span id="page-58-0"></span>**8.2.10 Eth\_TimeStampType**

*Kind* Structure

*Name* Eth\_TimeStampType (obsolete)

<span id="page-58-2"></span>nanoseconds

seconds

secondsHi

*Available via* Eth\_GeneralTypes.h

<span id="page-58-1"></span>**8.2.11 Eth\_TimeIntDiffType**

*Kind* Structure

*Name* Eth\_TimeIntDiffType (obsolete)

diff

sign

*Type* uint32

*Type* uint32

*Type* uint16

FFFF] Bit 30 and 31 reserved, default: 0

**Tags:** atp.Status=obsolete

c*()*

*Elements*

c*()*

*Elements*

If not supported, the value shall be always Valid. For Uncertain and Invalid values, the upper layer

4

*Comment* Positive (True) / negative (False) time

<span id="page-59-3"></span>**[SWS\_Eth\_00180]**{OBSOLETE} **Definition of datatype Eth\_RateRatioType** d

*Comment* IngressTimeStampSync2 - IngressTimeStampSync1

*Comment* OriginTimeStampSync2[FUP2] - OriginTimeStampSync1[FUP1]

*Comment* Specifies the MAC address [0..255,0..255,0..255,0..255,0..255,0..255]

*Comment* Specifies the ports of the switch as bit mask (0x00000001->Port0,

0x80000001->Port31+Port0)

*Type* [Eth\\_TimeIntDiffType](#page-58-3)

*Type* [Eth\\_TimeIntDiffType](#page-58-3)

*Description* Variables of this type are used to express time differences. **Tags:** atp.Status=obsolete

*Available via* Eth\_GeneralTypes.h

<span id="page-59-0"></span>**8.2.12 Eth\_RateRatioType**

*Kind* Structure

*Available via* Eth\_GeneralTypes.h

<span id="page-59-1"></span>**8.2.13 Eth\_MacVlanType**

*Kind* Structure

*Name* Eth\_MacVlanType

MacAddr

VlanId

SwitchPort

*Name* Eth\_RateRatioType (obsolete)

IngressTimeStampDelta

OriginTimeStampDelta

*Description* Variables of this type are used to express frequency ratios. **Tags:** atp.Status=obsolete

<span id="page-59-2"></span>**[SWS\_Eth\_91001] Definition of datatype Eth\_MacVlanType** d

*Type* Array of uint8

*Comment* Specifies the VLAN address 0..65535

5

60 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

*Size* 6

*Type* uint16

*Type* uint32

c*()*

*Elements*

c*()*

*Elements*

4 *Description* This type is used to read out addresses from the address resolution logic (ARL) table of the switch.

*Available via* Eth\_GeneralTypes.h

<span id="page-60-0"></span>**8.2.14 Eth\_CounterType**

*Kind* Structure

*Elements*

*Name* Eth\_CounterType

c*[\(SRS\\_Eth\\_00121,](#page-17-2) [SRS\\_Eth\\_00072\)](#page-17-3)*

**[SWS\_Eth\_91007] Definition of datatype Eth\_CounterType** d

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

RFC 2233 ifInDiscards)

5

61 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

(excluding framing bits, but including FCS octets) and were otherwise

(excluding framing bits, but including FCS octets) and were otherwise

not an integral number of octets in length and do not pass the CRC.

even though no errors had been detected to prevent their being deliverable to a higher-layer protocol. One possible reason for discarding such a packet could be to free up buffer space. (see IETF

<span id="page-60-1"></span>DropPktBufOverrun

DropPktCrc

UndersizePkt

OversizePkt

AlgnmtErr

SqeTestErr

DiscInbdPkt

ErrInbdPkt

typedef struct { uint8 MacAddr[6U]; uint16 VlanId; uint32 SwitchPort; } Eth\_MacVlanType; In case of Macaddr contains a Multicast Address MacVlanType.SwitchPort shall be handled as Bitmask, each bit represents a Switch Port, Bit 0 represents EthSwichtPortIdx = 0 , Bit 1 represents EthSwichtPortIdx = 1 and so on. In case of Macaddr contains not a Multicast Address MacVlanType.SwitchPort shall be handled as a value representing the EthSwitchPortIdx.

4

*Comment* total number of erroneous inbound packets

*Comment* total number of erroneous outbound packets

Transmissions)

*Comment* hardware dependent counter value

*Comment* hardware dependent counter value

*Comment* hardware dependent counter value

*Comment* hardware dependent counter value

62 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

*Comment* The number of outbound packets which were chosen to be discarded

*Comment* Single collision frames: A count of successfully transmitted frames on

*Comment* Multiple collision frames: A count of successfully transmitted frames on

*Comment* Number of deferred transmission: A count of frames for which the first

*Comment* Number of late collisions: The number of times that a collision is

even though no errors had been detected to prevent their being transmitted. One possible reason for discarding such a packet could be to free up buffer space. (see IETF RFC 2233 ifOutDiscards)

a particular interface for which transmission is inhibited by exactly one collision. (see IETF RFC1643 dot3StatsSingleCollisionFrames)

a particular interface for which transmission is inhibited by more than one collision. (see IETF RFC1643 dot3StatsMultipleCollisionFrames)

transmission attempt on a particular interface is delayed because the

detected on a particular interface later than 512 bit-times into the transmission of a packet. (see IETF RFC1643 dot3StatsLateCollisions)

medium is busy. (see IETF RFC1643 dot3StatsDeferred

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

*Type* uint32

DiscOtbdPkt

ErrOtbdPkt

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

c*()*

<span id="page-62-0"></span>**8.2.15 Eth\_RxStatsType**

*Kind* Structure

*Elements*

*Name* Eth\_RxStatsType

<span id="page-62-1"></span>**[SWS\_Eth\_91002] Definition of datatype Eth\_RxStatsType** d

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

*Comment* The total number of events in which packets were dropped by the

*Comment* The total number of octets of data (including those in bad packets)

*Comment* The total number of packets (including bad packets, broadcast

*Comment* The total number of good packets received that were directed to the

*Comment* The total number of good packets received that were directed to a

*Comment* The total number of packets received that had a length of bertween 64

*Comment* The total number of packets received that were less than 64 octets

*Comment* The total number of packets received that were longer than 1518

StatsUndersizePkts.

StatsOversizePkts

5

63 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

IETF RFC 2819 MIB etherStatsCRCAlignErrors

2819 MIB etherStatsPkts

BroadcastPkts

MulticastPkts.

etherStatsDropEvents.

probe due to lack of resources. Also described in IETF RFC 2819 MIB

received on the network (excluding framing bits but including FCS octets). Also described in IETF RFC 2819 MIB etherStatsOctets.

packets, and multicast packets) received. Also described in IETF RFC

broadcast address. Also described in IETF RFC 2819 MIB etherStats

multicast address. Also described in IETF RFC 2819 MIB etherStats

and 1518 octets that had either a bad Frame Check Sequence (FCS) with an integral number of octets (FCS Error) or a bad FCS with a non-integral number of octets (Alignment Error). Also described in

long (excluding framing bits, but including FCS octets) and were otherwise well formed. Also described in IETF RFC 2819 MIB ether

octets (excluding framing bits, but including FCS octets) and were otherwise well formed. Also described in IETF RFC 2819 MIB ether

<span id="page-62-2"></span>RxStatsDropEvents

RxStatsOctets

RxStatsPkts

4

Fragments.

*Comment* The total number of packets received that were less than 64 octets in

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

64 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

2819 MIB etherStatsPkts256to511Octets

2819 MIB etherStatsPkts128to255Octets

2819 MIB etherStatsPkts65to127Octets

MIB etherStatsJabbers.

Pkts64Octets

length (excluding framing bits but including FCS octets) and had either a bad Frame Check Sequence (FCS) with an integral number of octets (FCS Error) or a bad FCS with a non-integral number of octets (Alignment Error). Also described in IETF RFC 2819 MIB etherStats

octets, and had either a bad Frame Check Sequence (FCS) with an integral number of octets (FCS Error) or a bad FCS with a non-integral number of octets (Alignment Error). Also described in IETF RFC 2819

segment. Also described in IETF RFC 2819 MIB etherStatsCollisions

64 octets in length. Also described in IETF RFC 2819 MIB etherStats

between 65 and 127 octets in length. Also described in IETF RFC

between 128 and 255 octets in length. Also described in IETF RFC

between 256 and 511 octets in length. Also described in IETF RFC

between 512 and 1023 octets in length. Also described in IETF RFC

between 1024 and 1518 octets in length. Also described in IETF RFC

protocol. Also described in IETF RFC1213 MIB ifInUcastPkts

*Type* uint32

*Type* uint32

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

RxStatsJabbers

RxStatsCollisions

RxStatsPkts64Octets

c*[\(SRS\\_Eth\\_00127\)](#page-17-1)*

*Elements*

<span id="page-64-0"></span>**8.2.16 Eth\_TxStatsType**

*Name* Eth\_TxStatsType *Kind* Structure

<span id="page-64-2"></span>**[SWS\_Eth\_91003] Definition of datatype Eth\_TxStatsType** d

*Type* uint32

*Type* uint32

*Type* uint32

*Comment* The total number of octets transmitted out of the interface, including

*Comment* The total number of packets that higher-level protocols requested be

*Comment* The total number of packets that higher-level protocols requested be

*Comment* The number of outbound packets which were chosen to be discarded

*Comment* transmitted because of errors. Also described in IETF RFC1213 MIB if

<span id="page-64-5"></span>even though no errors had been detected to prevent their being transmitted. One possible reason for discarding such a packet could be to free up buffer space. Also described in IETF RFC1213 MIB ifOut

UcastPkts.

<span id="page-64-3"></span>**[SWS\_Eth\_91004] Definition of datatype Eth\_TxErrorCounterValuesType** d

Discards

OutErrors

5

65 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

framing characters. Also described in IETF RFC1213 MIB ifOutOctets.

transmitted to a subnetwork-unicast address, including those that were discarded or not sent. Also described in IETF RFC1213 MIB ifOut

transmitted to a non-unicast (i.e., a subnetwork-broadcast or subnetwork-multicast) address, including those that were discarded or not sent. Also described in IETF RFC1213 MIB ifOutNUcastPkts

<span id="page-64-4"></span>TxNumberOfOctets

TxNUcastPkts

TxUniCastPkts

*Description* Statistic counter for diagnostics.

<span id="page-64-1"></span>**8.2.17 Eth\_TxErrorCounterValuesType**

*Name* Eth\_TxErrorCounterValuesType

TxDroppedNoErrorPkts

TxDroppedErrorPkts

TxDeferredTrans

*Type* uint32

*Type* uint32

*Type* uint32

*Available via* Eth\_GeneralTypes.h

c*[\(SRS\\_Eth\\_00127\)](#page-17-1)*

*Kind* Structure

*Elements*

4

TxSingleCollision

TxMultipleCollision

TxLateCollision

TxExcessiveCollison

*Description* Statistic counters for diagnostics.

*Available via* Eth\_GeneralTypes.h

<span id="page-65-0"></span>**8.2.18 Eth\_SpiStatusType**

*Kind* Structure

*Elements* SpiStatusRegister

*Name* Eth\_SpiStatusType (draft)

c*[\(SRS\\_Eth\\_00127\)](#page-17-1)*

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

<span id="page-65-1"></span>**[SWS\_Eth\_91013]**{DRAFT} **Definition of datatype Eth\_SpiStatusType** d

<span id="page-65-2"></span>5

66 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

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

<span id="page-66-1"></span>**[SWS\_Eth\_91015]**{DRAFT} **Definition of datatype Eth\_RateDeviationType** d

*Comment* Rate deviation value (resolution: 2 -41) 5

67 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

Sync

*Available via* Eth.h

c*[\(SRS\\_Eth\\_00147,](#page-18-6) [SRS\\_Eth\\_00120\)](#page-17-4)*

*Name* Eth\_RateDeviationType (draft)

rateDeviationValue

*Type* sint32

<span id="page-66-0"></span>**8.2.19 Eth\_RateDeviationType**

*Kind* Structure

*Elements*

*Type* boolean

*Type* uint8

*Type* uint8

*Description* Returns the Spi status, errors and configuration state. **Tags:** atp.Status=draft

BufferStatusTxCredit

BufferStatusRxCredit

available/calculated

available/calculated

value exceeds limits

<span id="page-67-4"></span>0xFE No valid rate deviation value

4

*Comment* Current state of the rate deviation calculation

<span id="page-67-3"></span>**[SWS\_Eth\_91016]**{DRAFT} **Definition of datatype Eth\_RateDeviationStatusType** d

ETH\_RATE\_OK 0x00 A valid rate deviaton value is

ETH\_RATE\_EXCEEDED 0xFF The calculated rate deviation

*Type* [Eth\\_RateDeviationStatusType](#page-67-4)

rateDeviationStatus

**Tags:** atp.Status=draft

*Description* Rate deviation value and status

<span id="page-67-0"></span>**8.2.20 Eth\_RateDeviationStatusType**

*Name* Eth\_RateDeviationStatusType (draft)

ETH\_RATE\_NOT\_ AVAILABLE

**Tags:** atp.Status=draft

*Description* Type that indicates the current status of the rate calculation

This is a list of functions provided for upper layer modules.

**[SWS\_Eth\_00027] Definition of API function Eth\_Init** d

[const Eth\\_ConfigType\\*](#page-54-5) CfgPtr

5

68 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

*Available via* Eth.h

*Kind* Type *Derived from* uint8

*Available via* Eth.h

<span id="page-67-1"></span>**8.3 Function definitions**

*Service Name* Eth\_Init

*Service ID [hex]* 0x01

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Eth\_Init (

)

c*[\(RS\\_TS\\_20075\)](#page-16-4)*

<span id="page-67-2"></span>**8.3.1 Eth\_Init**

*Range*

c*[\(RS\\_TS\\_20075\)](#page-16-4)*

4

**[SWS\_Eth\_00028]** dThe function shall store the access to the configuration structure

**[SWS\_Eth\_00275]** dThe function shall for all configured Ethernet controllers in the

• Configure all controller configuration parameters (e.g. interrupts, frame length,

**Note:** The implementation has to ensure that the control capabilities (e.g. MDIO) provided by an Ethernet controller which are used by other driver modules (e.g. Ethernet switch driver) are always available independent of the requested mode (ETH\_MODE\_ DOWN or ETH\_MODE\_ACTIVE). Therefore the Ethernet driver may initialize the con-

**[SWS\_Eth\_00300]**{OBSOLETE} dIf the config parameter EthCtrlConfigSwBufferHandling is set to TRUE, then all SW FIFOs and SW buffer pools shall be initialized with

**[SWS\_Eth\_00312]**{DRAFT} dIf the config parameter EthCtrlConfigSwBufferHandling is set to TRUE, then all SW queues and SW buffer pools shall be initialized with '0'.c*()*

<span id="page-68-0"></span>**[SWS\_Eth\_00350]**{DRAFT} dIf the config parameter [EthPhcSupport](#page-153-0) is set to TRUE, then the Ethernet driver shall check for all configured Ethernet controllers if [EthCtrl-](#page-111-0)[Clk](#page-111-0)s are configured. If [EthCtrlClk](#page-111-0)s are configured, then the Ethernet driver shall initialize the Ethernet controller hardware clocks, set the intialization value to zero and

**[SWS\_Eth\_00029]** dThe function shall change the state of the component from ETH\_

69 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

*Parameters (in)* CfgPtr Points to the implementation specific structure

• Disable Rx/Tx communication of all Ethernet controllers

• delete all pending transmit and receive requests.

*Note:* For more details see [7.1.7](#page-37-0) Buffer handling.

start the hardware clock.c*[\(SRS\\_BSW\\_00406\)](#page-17-5)*

STATE\_UNINIT to ETH\_STATE\_INIT.c*()*

• Configure all transmit / receive resources (e.g. buffer initialization)

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Eth.h

for subsequent API calls.c*()*

current EthConfigSet:

frame filter, ...)

trol capabilities within Eth\_Init.

c*()*

c*()*

'0'c*()*

*Description* Initializes the Ethernet Driver

• Clear pending Ethernet interrupts

**[SWS\_Eth\_00039]** dThe function shall check the access to the Ethernet controller. If

the check fails, the function shall raise the production error ETH\_E\_ACCESS.c*()*

**[SWS\_Eth\_00031]** d*Eth\_Init()* shall be called during initialization.c*()*

*Syntax* Std\_ReturnType Eth\_SetControllerMode ( uint8 CtrlIdx, [Eth\\_ModeType](#page-55-2) CtrlMode

*Return value* Std\_ReturnType E\_OK: success

• Upon mode ETH\_MODE\_DOWN the driver shall:

**–** Enable all transmit and receive buffers

and reception requests)

• Upon mode ETH\_MODE\_ACTIVE:

the development error ETH\_E\_UNINIT.c*()*

*Description* Enables / Disables Rx/Tx communication of the indexed controller

**[SWS\_Eth\_91009] Definition of API function Eth\_SetControllerMode** d

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

controller

controller

**[SWS\_Eth\_00276]** dThe function shall put the controller in the specified mode given in

**–** Reset all transmit and receive buffers (i.e. ignore all pending transmission

**–** Disable Tx/Rx communication of the Ethernet controller

**–** Activate Rx/Tx communication of the Ethernet controller

**[SWS\_Eth\_00043]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

70 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

CtrlMode ETH\_MODE\_DOWN: Disable Rx/Tx communication of the

ETH\_MODE\_ACTIVE: Enable Rx/Tx communication of the

E\_NOT\_OK: controller mode could not be changed

<span id="page-69-0"></span>**8.3.2 Eth\_SetControllerMode**

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* Eth.h

the parameter 'CtrlMode':

c*()*

c*()*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service Name* Eth\_SetControllerMode

)

**[SWS\_Eth\_00044]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00301]** dIf development error detection is enabled: the function shall check the parameter CtrlMode. If the given mode is other than ETH\_MODE\_ACTIVE or ETH\_MODE\_DOWN, the function shall raise the develop-

**[SWS\_Eth\_00168]** dThe function shall check the access to the Ethernet controller. If the check fails, the function shall raise the production error ETH\_E\_ACCESS and

**[SWS\_Eth\_00045]** d*Eth\_Init()* shall be called before *Eth\_SetControllerMode()*.c*()*

**[SWS\_Eth\_91010] Definition of API function Eth\_GetControllerMode** d

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Parameters (out)* CtrlModePtr ETH\_MODE\_DOWN: the Rx/Tx communication of the controller is disabled

is enabled

**[SWS\_Eth\_00277]** dThe function shall read the current Rx/Tx communication state of

**[SWS\_Eth\_00048]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00049]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

71 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

ETH\_MODE\_ACTIVE: the Rx/Tx communication of the controller

E\_NOT\_OK: controller mode could not be obtained

[Eth\\_ModeType\\*](#page-55-2) CtrlModePtr

development error ETH\_E\_INV\_CTRL\_IDX.c*()*

ment error ETH\_E\_INV\_MODE.c*()*

<span id="page-70-0"></span>**8.3.3 Eth\_GetControllerMode**

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* Eth.h

the indexed controller.c*()*

the development error ETH\_E\_UNINIT.c*()*

development error ETH\_E\_INV\_CTRL\_IDX.c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Eth\_GetControllerMode

)

*Syntax* Std\_ReturnType Eth\_GetControllerMode ( uint8 CtrlIdx,

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the communication state of the indexed controller

return E\_NOT\_OK.c*()*

**[SWS\_Eth\_00050]** dIf development error detection is enabled: the function shall check the parameter CtrlModePtr for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00051]** d*Eth\_Init()* shall be called before *Eth\_GetControllerMode()*.c*()*

**[SWS\_Eth\_00052] Definition of API function Eth\_GetPhysAddr** d

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Description* Obtains the physical source address used by the indexed controller

*Parameters (out)* PhysAddrPtr Physical source address (MAC address) in network byte order.

**[SWS\_Eth\_00053]** dThe function shall read the source address used by the indexed

**[SWS\_Eth\_00054]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00055]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00056]** dIf development error detection is enabled: the function shall check the parameter PhysAddrPtr for being valid. If the check fails, the function shall raise

72 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**[SWS\_Eth\_00057]** d*Eth\_Init()* shall be called before *Eth\_GetPhysAddr()*.c*()*

uint8 CtrlIdx, uint8\* PhysAddrPtr

development error ETH\_E\_PARAM\_POINTER.c*()*

<span id="page-71-0"></span>**8.3.4 Eth\_GetPhysAddr**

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

<span id="page-72-0"></span>**8.3.5 Eth\_SetPhysAddr**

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

**[SWS\_Eth\_00151] Definition of API function Eth\_SetPhysAddr** d

const uint8\* PhysAddrPtr

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver.

**[SWS\_Eth\_00139]** dThe function shall update the source address used by the indexed

**[SWS\_Eth\_00140]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00141]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00142]** dIf development error detection is enabled: the function shall check the parameter PhysAddrPtr for being valid. If the check fails, the function shall raise

73 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**[SWS\_Eth\_00143]** d*Eth\_Init()* shall be called before *Eth\_SetPhysAddr()*.c*()*

PhysAddrPtr Pointer to memory containing the physical source address (MAC address) in network byte order.

uint8 CtrlIdx,

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

*Description* Sets the physical source address used by the indexed controller

<span id="page-73-0"></span>**8.3.6 Eth\_UpdatePhysAddrFilter**

*Service Name* Eth\_UpdatePhysAddrFilter

)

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

*Syntax* Std\_ReturnType Eth\_UpdatePhysAddrFilter ( uint8 CtrlIdx,

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

const uint8\* PhysAddrPtr, [Eth\\_FilterActionType](#page-57-3) Action

*Return value* Std\_ReturnType E\_OK: filter was successfully changed

If the matching is negative, the frame shall be discarded.c*()*

**[SWS\_Eth\_00152] Definition of API function Eth\_UpdatePhysAddrFilter** d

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

74 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

PhysAddrPtr Pointer to memory containing the physical destination address

destination address of the layer 2 packet.

E\_NOT\_OK: filter could not be changed

(MAC address) in network byte order. This is the multicast

**[SWS\_Eth\_00167]** d*Eth\_Init()* shall be called before *Eth\_UpdatePhysAddrFilter()*.c*()*

FF:FF:FF, this shall completely open the filter.c*()*

end promiscuous mode if it was turned on.c*()*

*Syntax* Std\_ReturnType Eth\_WriteMii (

)

<span id="page-74-0"></span>**8.3.7 Eth\_WriteMii**

*Service Name* Eth\_WriteMii

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* Eth.h

*Parameters (in)*

c*()*

*[00148\)](#page-18-7)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

promiscuous mode shall be enabled during initialization.c*()*

**[SWS\_Eth\_00058] Definition of API function Eth\_WriteMii** d

uint8 CtrlIdx, uint8 TrcvIdx, uint8 RegIdx, uint16 RegVal

*Return value* Std\_ReturnType E\_OK: Service accepted

ETH\_E\_COMMUNICATION and return E\_NOT\_OK.c*()*

the annex 22D [\[15\]](#page-12-16).c*[\(SRS\\_Eth\\_00148\)](#page-18-7)*

*Description* Configures a transceiver register or triggers a function offered by the receiver

**[SWS\_Eth\_00286]**{DRAFT} dThe function shall check the communication with the Ethernet Controller. If the check fails, the function shall report the runtime error code

<span id="page-74-2"></span>**[SWS\_Eth\_00278]**{DRAFT} dThe function shall write the specified transceiver register through the MII according to Clause 22 [\[15\]](#page-12-16) for the indexed controller.c*[\(SRS\\_Eth\\_-](#page-18-7)*

<span id="page-74-1"></span>**[SWS\_Eth\_00273]** dIf Clause 45 registers need to be writen via this access mechanism, the API shall use the register 13 and 14 to access them as explicitly specified by

75 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**[SWS\_Eth\_00144]** dIf the physical source address (MAC address) is set to FF:FF:FF:

**[SWS\_Eth\_00146]** dIf this API is used and the hardware does not support filtering,

**[SWS\_Eth\_00147]** dIf the physical source address (MAC address) is set to 00:00:00: 00:00:00, this shall reduce the filter to the controllers unique unicast MAC address and

> CtrlIdx Index of the controller within the context of the Ethernet Driver TrcvIdx Index of the transceiver on the MII (see [21] for details)

RegIdx Index of the transceiver register on the MII (see [21] for details)

RegVal Value to be written into the indexed register (see [21] for details)

E\_NOT\_OK: Service denied

<span id="page-75-1"></span>**[SWS\_Eth\_00287]**{DRAFT} dIf EthCtrlEnableSpiInterface is TRUE, the function shall process the write request as described in the TC6 [\[11\]](#page-12-12).c*[\(SRS\\_Eth\\_00147,](#page-18-6) [SRS\\_Eth\\_-](#page-18-3)*

<span id="page-75-2"></span>**[SWS\_Eth\_00288]**{DRAFT} dThe function shall call EthTrcv\_WriteMiiIndication when the PHY register access finished.c*[\(SRS\\_Eth\\_00148,](#page-18-7) [SRS\\_Eth\\_00147,](#page-18-6) [SRS\\_Eth\\_-](#page-18-3)*

**[SWS\_Eth\_00060]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00061]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00062]** dThe function shall be pre compile time configurable On/Off by the

CtrlIdx Index of the controller within the context of the Ethernet Driver TrcvIdx Index of the transceiver on the MII (see [21] for details)

RegIdx Index of the transceiver register on the MII (see [21] for details)

E\_NOT\_OK: Service denied

*Parameters (out)* RegValPtr Filled with the register content of the indexed register (see [21] for details)

<span id="page-75-3"></span>**[SWS\_Eth\_00289]**{DRAFT} dThe function shall check the communication with the Ethernet Controller. If the check fails, the function shall report the runtime error

76 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

configuration parameter: EthCtrlEnableMii [\[ECUC\\_Eth\\_00012\]](#page-103-1).c*()*

**[SWS\_Eth\_00064] Definition of API function Eth\_ReadMii** d

uint8 CtrlIdx, uint8 TrcvIdx, uint8 RegIdx, uint16\* RegValPtr

*Return value* Std\_ReturnType E\_OK: Service accepted

**[SWS\_Eth\_00063]** d*Eth\_Init()* shall be called before *Eth\_WriteMii()*.c*()*

*[00146\)](#page-18-3)*

*[00146\)](#page-18-3)*

<span id="page-75-0"></span>**8.3.8 Eth\_ReadMii**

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

code ETH\_E\_COMMUNICATION and return E\_NOT\_OK.c*[\(SRS\\_Eth\\_00148,](#page-18-7) [SRS\\_-](#page-18-3)*

<span id="page-76-2"></span>**[SWS\_Eth\_00279]**{DRAFT} dThe function shall read the specified transceiver register through the MII according to Clause 22 [\[15\]](#page-12-16) for the indexed controller.c*[\(SRS\\_Eth\\_-](#page-18-7)*

<span id="page-76-5"></span>**[SWS\_Eth\_00274]** dIf Clause 45 registers need to be read via this access mechanism, the API shall use the register 13 and 14 to access them as explicitly specified by the

<span id="page-76-3"></span>**[SWS\_Eth\_00290]**{DRAFT} dIf EthCtrEnableSpiInterface is TRUE, the function shall process the read request as described in the TC6 [\[11\]](#page-12-12).c*[\(SRS\\_Eth\\_00148,](#page-18-7) [SRS\\_Eth\\_-](#page-18-3)*

<span id="page-76-4"></span>**[SWS\_Eth\_00291]**{DRAFT} dThe function shall call EthTrcv\_ReadMiiIndication when the PHY register access finished.c*[\(SRS\\_Eth\\_00148,](#page-18-7) [SRS\\_Eth\\_00146,](#page-18-3) [SRS\\_Eth\\_-](#page-18-6)*

**[SWS\_Eth\_00066]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00067]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00068]** dIf development error detection is enabled: the function shall check the parameter RegValPtr for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00069]** dThe function shall be pre compile time configurable On/Off by the

*[Eth\\_00146\)](#page-18-3)*

*[00147\)](#page-18-6)*

*[00148,](#page-18-7) [SRS\\_Eth\\_00146\)](#page-18-3)*

*[00146,](#page-18-3) [SRS\\_Eth\\_00147\)](#page-18-6)*

annex 22D [\[15\]](#page-12-16).c*[\(SRS\\_Eth\\_00148\)](#page-18-7)*

the development error ETH\_E\_UNINIT.c*()*

<span id="page-76-0"></span>**8.3.9 Eth\_GetCounterValues**

*Service ID [hex]* 0x14

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Eth\_GetCounterValues

)

*Syntax* Std\_ReturnType Eth\_GetCounterValues ( uint8 CtrlIdx,

development error ETH\_E\_INV\_CTRL\_IDX.c*()*

development error ETH\_E\_PARAM\_POINTER.c*()*

configuration parameter: EthCtrlEnableMii [\[ECUC\\_Eth\\_00012\]](#page-103-1).c*()*

**[SWS\_Eth\_00070]** d*Eth\_Init()* shall be called before *Eth\_ReadMii()*.c*()*

<span id="page-76-1"></span>**[SWS\_Eth\_00226] Definition of API function Eth\_GetCounterValues** d

[Eth\\_CounterType\\*](#page-60-1) CounterPtr

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

5

77 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

4

*Parameters (out)* CounterPtr counter values according to IETF RFC 1757, RFC 1643 and RFC 2233.

*Description* Reads a list with drop counter values of the corresponding controller. The meaning of these

**[SWS\_Eth\_00227]** dThe function shall read a list of values from the indexed controller.c

**[SWS\_Eth\_00228]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00229]** dIf dev development elopment error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function

**[SWS\_Eth\_00230]** dIf development error detection is enabled: the function shall check the parameter CounterPtr for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00231]** dThe function Eth\_GetCounterValues shall be pre compile time configurable On/Off by the configuration parameter: EthGetCounterValuesApi

**[SWS\_Eth\_00232]** d*Eth\_Init()* shall be called before *Eth\_GetCounterValues()*.c*()*

<span id="page-77-1"></span>**[SWS\_Eth\_00233] Definition of API function Eth\_GetRxStats** d

[Eth\\_RxStatsType\\*](#page-62-2) RxStats

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Parameters (out)* RxStats List of values according to IETF RFC 2819 (Remote Network

5

78 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

Monitoring Management Information Base)

values is described at Eth\_CounterType.

shall raise the development error ETH\_E\_INV\_CTRL\_IDX.c*()*

development error ETH\_E\_PARAM\_POINTER.c*()*

*Syntax* Std\_ReturnType Eth\_GetRxStats (

)

uint8 CtrlIdx,

E\_NOT\_OK: counter values read failure

*Parameters (inout)* None

*Available via* Eth.h

c*[\(SRS\\_Eth\\_00127\)](#page-17-1)*

[\[ECUC\\_Eth\\_00035\]](#page-150-2).c*()*

<span id="page-77-0"></span>**8.3.10 Eth\_GetRxStats**

*Service ID [hex]* 0x15

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Eth\_GetRxStats

*()*

*Return value* Std\_ReturnType E\_OK: success

the development error ETH\_E\_UNINIT.c*()*

4

*Description* Returns the following list according to IETF RFC2819, where the maximal possible value shall

<span id="page-78-2"></span>**[SWS\_Eth\_00234]** dThe function shall read a list of values from the indexed controller

**[SWS\_Eth\_00235]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00236]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00237]** dIf development error detection is enabled: the function shall check the parameter RxStats for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00238]** dThe function Eth\_GetRxStats shall be pre compile time config-

urable On/Off by the configuration parameter: EthGetRxStatsApi.c*()*

<span id="page-78-1"></span>**[SWS\_Eth\_91005] Definition of API function Eth\_GetTxStats** d

[Eth\\_TxStatsType\\*](#page-64-4) TxStats

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Parameters (out)* TxStats List of values to read statistic values for transmission.

5

79 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

E\_NOTOK: Tx-statistics could not be obtained

E\_NOT\_OK: drop counter could not be obtained

denote an invalid value, e.g. if this counter is not available: 1. etherStatsDropEvents 2. ether StatsOctets 3. etherStatsPkts 4. etherStatsBroadcastPkts 5. etherStatsMulticastPkts 6. ether StatsCrcAlignErrors 7. etherStatsUndersizePkts 8. etherStatsOversizePkts 9. etherStats Fragments 10. etherStatsJabbers 11. etherStatsCollisions 12. etherStatsPkts64Octets 13.

Pkts256to511Octets 16. etherStatsPkts512to1023Octets 17. etherStatsPkts1024to1518Octets

etherStatsPkts65to127Octets 14. etherStatsPkts128to255Octets 15. etherStats

*Return value* Std\_ReturnType E\_OK: success

*Available via* Eth.h

<span id="page-78-0"></span>**8.3.11 Eth\_GetTxStats**

*Service ID [hex]* 0x1c

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Eth\_GetTxStats

the development error ETH\_E\_UNINIT.c*()*

development error ETH\_E\_INV\_CTRL\_IDX.c*()*

development error ETH\_E\_PARAM\_POINTER.c*()*

*Syntax* Std\_ReturnType Eth\_GetTxStats (

*Return value* Std\_ReturnType E\_OK: success,

)

uint8 CtrlIdx,

c*[\(SRS\\_Eth\\_00127\)](#page-17-1)*

according to [\[16\]](#page-12-17).c*()*

4 *Description* Returns the list of Transmission Statistics out of IETF RFC1213 defined with Eth\_TxStatsType,

<span id="page-79-1"></span>**[SWS\_Eth\_00248]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

<span id="page-79-3"></span>**[SWS\_Eth\_00249]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error ETH\_E\_INV\_CTRL\_IDX.c*[\(SRS\\_BSW\\_00323,](#page-16-6) [SRS\\_BSW\\_00369\)](#page-16-7)*

<span id="page-79-4"></span>**[SWS\_Eth\_00250]** dIf development error detection is enabled: the function shall check the parameter TxStats for being valid. If the check fails, the function shall raise the development error ETH\_E\_PARAM\_POINTER.c*[\(SRS\\_BSW\\_00323,](#page-16-6) [SRS\\_BSW\\_00369\)](#page-16-7)*

<span id="page-79-5"></span>**[SWS\_Eth\_00251]** dThe function Eth\_GetTxStats shall be pre compile time configurable On/Off by the configuration parameter: EthGetTxStatsApi [\[ECUC\\_Eth\\_00060\]](#page-151-1).c

<span id="page-79-6"></span>**[SWS\_Eth\_91006] Definition of API function Eth\_GetTxErrorCounterValues** d

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Parameters (out)* TxErrorCounterValues List of values to read statistic error counter values for

value, e.g. this counter is not available.

*Description* Returns the list of Transmission Error Counters out of IETF RFC1213 and RFC1643 defined

<span id="page-79-2"></span>**[SWS\_Eth\_00252]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

80 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

the development error ETH\_E\_UNINIT.c*[\(SRS\\_BSW\\_00101,](#page-16-5) [SRS\\_BSW\\_00416\)](#page-17-6)*

[Eth\\_TxErrorCounterValuesType\\*](#page-64-5) TxErrorCounterValues

transmission.

E\_NOTOK: Tx-statistics could not be obtained

with Eth\_TxErrorCounterValuesType, where the maximal possible value shall denote an invalid

the development error ETH\_E\_UNINIT.c*[\(SRS\\_BSW\\_00101,](#page-16-5) [SRS\\_BSW\\_00416\)](#page-17-6)*

available.

*Available via* Eth.h

c*[\(SRS\\_Eth\\_00127\)](#page-17-1)*

*[\(SRS\\_Eth\\_00053\)](#page-17-7)*

<span id="page-79-0"></span>**8.3.12 Eth\_GetTxErrorCounterValues**

*Service Name* Eth\_GetTxErrorCounterValues

)

*Return value* Std\_ReturnType E\_OK: success,

*Service ID [hex]* 0x1d

*Parameters (inout)* None

*Available via* Eth.h

c*[\(SRS\\_Eth\\_00127\)](#page-17-1)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType Eth\_GetTxErrorCounterValues ( uint8 CtrlIdx,

where the maximal possible value shall denote an invalid value, e.g. this counter is not

<span id="page-80-2"></span>**[SWS\_Eth\_00253]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error ETH\_E\_INV\_CTRL\_IDX.c*[\(SRS\\_BSW\\_00323,](#page-16-6) [SRS\\_BSW\\_00369\)](#page-16-7)*

<span id="page-80-3"></span>**[SWS\_Eth\_00254]** dIf development error detection is enabled: the function shall check the parameter TxStats for being valid. If the check fails, the function shall raise the development error ETH\_E\_PARAM\_POINTER.c*[\(SRS\\_BSW\\_00323,](#page-16-6) [SRS\\_BSW\\_00369\)](#page-16-7)*

<span id="page-80-6"></span>**[SWS\_Eth\_00255]** dThe function Eth\_GetTxErrorCounterValues shall be pre compile time configurable On/Off by the configuration parameter: EthGetTxErrorCounterValues

<span id="page-80-7"></span>**[SWS\_Eth\_91012]**{DRAFT} **Definition of API function Eth\_GetSpiStatus** d

[Eth\\_SpiStatusType\\*](#page-65-2) SpiStatusType

*Parameters (in)* CtrlIdx Index of the controller within the context of the Ethernet Driver

*Description* Returns the status defined by OA TC6 [26] to identify if an error can occured at the SPI

<span id="page-80-1"></span>**[SWS\_Eth\_00292]**{DRAFT} dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise the development error ETH\_E\_UNINIT.c*[\(SRS\\_BSW\\_00101,](#page-16-5) [SRS\\_-](#page-17-6)*

<span id="page-80-4"></span>**[SWS\_Eth\_00293]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error ETH\_E\_INV\_CTRL\_IDX.c*[\(SRS\\_BSW\\_00323,](#page-16-6)*

<span id="page-80-5"></span>**[SWS\_Eth\_00294]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter SpiStatusType for being valid. If the check fails, the function shall raise the development error ETH\_E\_PARAM\_POINTER.c*[\(SRS\\_BSW\\_-](#page-16-6)*

81 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

E\_NOT\_OK: Status could not be obtained

Api [\[ECUC\\_Eth\\_00061\]](#page-151-2).c*[\(SRS\\_Eth\\_00053\)](#page-17-7)*

*Service Name* Eth\_GetSpiStatus (draft)

)

*Syntax* Std\_ReturnType Eth\_GetSpiStatus ( uint8 CtrlIdx,

*Parameters (out)* SpiStatusType MACPHY status *Return value* Std\_ReturnType E\_OK: success,

**Tags:** atp.Status=draft

interface.

<span id="page-80-0"></span>**8.3.13 Eth\_GetSpiStatus**

*Service ID [hex]* 0x1E *Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None

*Available via* Eth.h

*[BSW\\_00416\)](#page-17-6)*

*[SRS\\_BSW\\_00369\)](#page-16-7)*

*[00323,](#page-16-6) [SRS\\_BSW\\_00369\)](#page-16-7)*

c*[\(SRS\\_Eth\\_00147,](#page-18-6) [SRS\\_Eth\\_00120\)](#page-17-4)*

<span id="page-81-1"></span>**[SWS\_Eth\_00295]**{DRAFT} dThe function Eth\_GetSpiStatus shall be pre compile time configurable On/Off by the configuration parameter: EthCtrlEnableSpiInter-

<span id="page-81-2"></span>**[SWS\_Eth\_00181]**{OBSOLETE} **Definition of API function Eth\_GetCurrentTime** d

face[\[ECUC\\_Eth\\_00073\]](#page-104-0).c*[\(SRS\\_Eth\\_00146,](#page-18-3) [SRS\\_Eth\\_00147\)](#page-18-6)*

(OBSOLETE, replaced by Eth\_GetCurrentTimeTuple (SWS\_Eth\_91017))

TimeStampQualType\* timeQualPtr, TimeStampType\* timeStampPtr

*Parameters (out)* timeQualPtr quality of HW time stamp, e.g. based on current drift timeStampPtr current time stamp

E\_NOT\_OK: failed

Important Note: Eth\_GetCurrentTime may be called within an exclusive area.

resolution is lower than the Eth\_TimeStampType resolution resp. range, than an the remaining

*Description* Returns a time value out of the HW registers according to the capability of the HW. Is the HW

<span id="page-81-3"></span>**[SWS\_Eth\_00182]**{OBSOLETE} dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the

<span id="page-81-4"></span>**[SWS\_Eth\_00183]**{OBSOLETE} dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function

<span id="page-81-5"></span>**[SWS\_Eth\_00184]**{OBSOLETE} dIf development error detection is enabled: the function shall check the parameter timeQualPtr and timeStampPtr for being valid. If the check fails, the function shall raise the development error ETH\_E\_PARAM\_POINTER.c

<span id="page-81-6"></span>**[SWS\_Eth\_00210]**{OBSOLETE} dThe function shall be pre compile time configurable

82 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

*Parameters (in)* CtrlIdx Index of the addresses controller.

<span id="page-81-0"></span>**8.3.14 Eth\_GetCurrentTime**

*Service ID [hex]* 0x16

*Parameters (inout)* None

*Available via* Eth.h

c*()*

*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Eth\_GetCurrentTime (obsolete)

)

*Syntax* Std\_ReturnType Eth\_GetCurrentTime ( uint8 CtrlIdx,

*Return value* Std\_ReturnType E\_OK: successful

bits will be filled with 0.

**Tags:** atp.Status=obsolete

function shall raise the development error ETH\_E\_UNINIT.c*()*

shall raise the development error ETH\_E\_INV\_CTRL\_IDX.c*()*

On/Off by the configuration parameter: [EthGlobalTimeSupport](#page-151-0).c*()*

<span id="page-82-6"></span>**[SWS\_Eth\_00185]**{OBSOLETE} d*Eth\_Init()* shall be called before *Eth\_GetCurrent-*

In case the Com-Stack is distributed across several partitions, the Ethernet stack could reside in a different partition than the StbM module calling Eth\_GetCurrentTime (via EthIf\_GetCurrentTime) API, means the call of Eth\_GetCurrentTime could happen in

<span id="page-82-7"></span>**[SWS\_Eth\_00262]**{OBSOLETE} dThe Eth module shall apply appropriate mechanisms to allow calls of Eth\_GetCurrentTime API from other partitions than its main

<span id="page-82-3"></span>**[SWS\_Eth\_91017]**{DRAFT} **Definition of API function Eth\_GetCurrentTimeTuple** d

CtrlIdx Index of Ethernet Controller within the context of the Ethernet driver which owns the clock unit

provide the time tuple

• value of adjustable PHC

*Description* Reads the time tuple of the current time of the timestamp clock and the current time of the PHC

<span id="page-82-1"></span>**[SWS\_Eth\_00345]**{DRAFT} dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the func-

<span id="page-82-2"></span>**[SWS\_Eth\_00346]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

83 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

tion shall raise the development error ETH\_E\_UNINIT.c*[\(SRS\\_BSW\\_00386\)](#page-17-0)*

raise the development error ETH\_E\_INV\_CTRL\_IDX.c*[\(SRS\\_BSW\\_00386\)](#page-17-0)*

E\_NOT\_OK: PHC could not be set

in an atomic operation. If no PHC is supported, the PHC value will be a copy of the timestamp

ClkUnitIdx Index oft the Clock Unit within the context of the Ethernet driver to

<span id="page-82-5"></span>• value of the clock used for timestamping

<span id="page-82-4"></span>TimeTupleType\* currentTimeTuplePtr

*Time()*.c*()*

another partition.

function, e.g. by providing an Eth satellite.c*()*

*Service Name* Eth\_GetCurrentTimeTuple (draft)

)

*Service ID [hex]* 0x21

*Parameters (inout)* None

*Available via* Eth.h

c*[\(SRS\\_Eth\\_00175\)](#page-18-8)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType Eth\_GetCurrentTimeTuple ( uint8 CtrlIdx, uint8 ClkUnitIdx,

*Parameters (out)* currentTimeTuplePtr Current time tuple with the

*Return value* Std\_ReturnType E\_OK: PHC successfully set

**Tags:** atp.Status=draft

clock value.

<span id="page-82-0"></span>**8.3.15 Eth\_GetCurrentTimeTuple**

<span id="page-83-2"></span>**[SWS\_Eth\_00347]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter ClkUnitIdx for being valid. If the check fails, the function shall raise the development error ETH\_E\_INV\_CLKUNIT\_IDX.c*[\(SRS\\_BSW\\_00386\)](#page-17-0)*

<span id="page-83-3"></span>**[SWS\_Eth\_00348]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter currentTimeTuplePtr for being valid. If the check fails, the function shall raise the development error ETH\_E\_PARAM\_POINTER.c*[\(SRS\\_BSW\\_-](#page-17-0)*

<span id="page-83-1"></span>**[SWS\_Eth\_00349]**{DRAFT} dThe function shall be pre compile time configurable On/

In case the Com-Stack is distributed across several partitions, the Ethernet stack could reside in a different partition than the StbM module calling Eth\_GetCurrentTimeTuple (via EthIf\_GetCurrentTimeTuple) API, means the call of Eth\_GetCurrentTimeTuple

<span id="page-83-5"></span>**[SWS\_Eth\_00351]**{DRAFT} dThe Eth module shall apply appropriate mechanisms to allow calls of Eth\_GetCurrentTimeTuple API from other partitions than its main function,

Off by the configuration parameter: [EthPhcSupport](#page-153-0).c*[\(SRS\\_BSW\\_00171\)](#page-16-8)*

<span id="page-83-6"></span>**[SWS\_Eth\_91018]**{DRAFT} **Definition of API function Eth\_SetPhcTime** d

const TimeStampType\* timeStampPtr

*Parameters (out)* timeStampPtr Time value, by which the PHC is requested to be updated.

<span id="page-83-4"></span>**[SWS\_Eth\_00352]**{DRAFT} dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the func-

84 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

tion shall raise the development error ETH\_E\_UNINIT.c*[\(SRS\\_BSW\\_00386\)](#page-17-0)*

CtrlIdx Index of Ethernet Controller within the context of the Ethernet driver which owns the clock unit

<span id="page-83-8"></span>ClkUnitIdx Index oft the Clock Unit within the context of the Ethernet driver which is addressed to be adjusted

E\_NOT\_OK: PHC could not be set

*[00386\)](#page-17-0)*

could happen in another partition.

<span id="page-83-0"></span>**8.3.16 Eth\_SetPhcTime**

*Service ID [hex]* 0x22

*Parameters (inout)* None

*Available via* Eth.h

c*[\(SRS\\_Eth\\_00167\)](#page-18-4)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Eth\_SetPhcTime (draft)

)

*Description* Sets the absolute time of the PHC.

e.g. by providing an Eth satellite.c*[\(SRS\\_BSW\\_00459\)](#page-17-8)*

*Syntax* Std\_ReturnType Eth\_SetPhcTime (

<span id="page-83-7"></span>uint8 CtrlIdx, uint8 ClkUnitIdx,

*Return value* Std\_ReturnType E\_OK: PHC successfully set

**Tags:** atp.Status=draft

<span id="page-84-2"></span>**[SWS\_Eth\_00353]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-84-3"></span>**[SWS\_Eth\_00354]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter ClkUnitIdx for being valid. If the check fails, the function shall raise the development error ETH\_E\_INV\_CLKUNIT\_IDX.c*[\(SRS\\_BSW\\_00386\)](#page-17-0)*

<span id="page-84-1"></span>**[SWS\_Eth\_00355]**{DRAFT} dThe function shall be pre compile time configurable On/

In case the Com-Stack is distributed across several partitions, the Ethernet stack could reside in a different partition than the StbM module calling Eth\_SetPhcTime (via EthIf\_ SetPhcTime) API, means the call of Eth\_SetPhcTime could happen in another parti-

<span id="page-84-4"></span>**[SWS\_Eth\_00357]**{DRAFT} dThe Eth module shall apply appropriate mechanisms to allow calls of Eth\_SetPhcTime API from other partitions than its main function, e.g. by

<span id="page-84-5"></span>**[SWS\_Eth\_91019]**{DRAFT} **Definition of API function Eth\_SetPhcCorrection** d

CtrlIdx Index of Ethernet Controller within the context of the Ethernet Interface which owns the clock unit ClkUnitIdx Index of the Clock Unit within the context of the Ethernet Interface

<span id="page-84-7"></span>rateDeviation Rate deviation (resolution: 2-41), by which the PHC is requested

E\_NOT\_OK:PHC could not be set

<span id="page-84-8"></span>offset Time offset, by which the PHC is requested to be updated.

to provide the time tuple

to be corrected

85 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

raise the development error ETH\_E\_INV\_CTRL\_IDX.c*[\(SRS\\_BSW\\_00386\)](#page-17-0)*

Off by the configuration parameter: [EthPhcSupport](#page-153-0).c*[\(SRS\\_BSW\\_00171\)](#page-16-8)*

providing an Eth satellite.c*[\(SRS\\_BSW\\_00459\)](#page-17-8)*

*Service Name* Eth\_SetPhcCorrection (draft)

)

*Syntax* Std\_ReturnType Eth\_SetPhcCorrection ( uint8 CtrlIdx, uint8 ClkUnitIdx, sint32 rateDeviation,

<span id="page-84-6"></span>sint32 offset

*Return value* Std\_ReturnType E\_OK: PHC successfully set

*Description* Sets PHC parameters to adapt rate and offset of the PHC. **Tags:** atp.Status=draft

<span id="page-84-0"></span>**8.3.17 Eth\_SetPhcCorrection**

*Service ID [hex]* 0x23

*Parameters (inout)* None *Parameters (out)* None

*Available via* Eth.h

c*[\(SRS\\_Eth\\_00167\)](#page-18-4)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

tion.

<span id="page-85-2"></span>**[SWS\_Eth\_00369]**{DRAFT} dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the func-

<span id="page-85-3"></span>**[SWS\_Eth\_00370]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-85-4"></span>**[SWS\_Eth\_00371]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter ClkUnitIdx for being valid. If the check fails, the function shall raise the development error ETH\_E\_INV\_CLKUNIT\_IDX.c*[\(SRS\\_BSW\\_00386\)](#page-17-0)*

<span id="page-85-1"></span>**[SWS\_Eth\_00372]**{DRAFT} dThe function shall be pre compile time configurable On/

In case the Com-Stack is distributed across several partitions, the Ethernet stack could reside in a different partition than the StbM module calling Eth\_SetPhcCorrection (via EthIf\_SetPhcCorrection) API, means the call of Eth\_SetPhcCorrection could happen

<span id="page-85-5"></span>**[SWS\_Eth\_00387]**{DRAFT} dThe Eth module shall apply appropriate mechanisms to allow calls of Eth\_SetPhcCorrection API from other partitions than its main function,

tion shall raise the development error ETH\_E\_UNINIT.c*[\(SRS\\_BSW\\_00386\)](#page-17-0)*

raise the development error ETH\_E\_INV\_CTRL\_IDX.c*[\(SRS\\_BSW\\_00386\)](#page-17-0)*

Off by the configuration parameter: [EthPhcSupport](#page-153-0).c*[\(SRS\\_BSW\\_00171\)](#page-16-8)*

<span id="page-85-6"></span>**[SWS\_Eth\_91020]**{DRAFT} **Definition of API function Eth\_GetPhcTime** d

TimeStampQualType\* timeQualPtr, TimeStampType\* timeStampPtr

timeStampPtr current time stamp

5

86 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

*Return value* Std\_ReturnType E\_OK: PHC value successfully retrieved

CtrlIdx Index of Ethernet Controller within the context of the Ethernet driver which owns the clock unit ClkUnitIdx Index oft the Clock Unit within the context of the Ethernet driver to

E\_NOT\_OK: PHC value could not be retrieved

provide the time tuple timeQualPtr quality of HW time stamp, e.g. based on current drift

e.g. by providing an Eth satellite.c*[\(SRS\\_BSW\\_00459\)](#page-17-8)*

*Syntax* Std\_ReturnType Eth\_GetPhcTime (

<span id="page-85-7"></span>uint8 CtrlIdx, uint8 ClkUnitIdx,

in another partition.

<span id="page-85-0"></span>**8.3.18 Eth\_GetPhcTime**

*Service ID [hex]* 0x24

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Eth\_GetPhcTime (draft)

)

4

<span id="page-86-2"></span>**[SWS\_Eth\_00358]**{DRAFT} dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the func-

<span id="page-86-3"></span>**[SWS\_Eth\_00359]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-86-4"></span>**[SWS\_Eth\_00360]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter ClkUnitIdx for being valid. If the check fails, the function shall raise the development error ETH\_E\_INV\_CLKUNIT\_IDX.c*[\(SRS\\_BSW\\_00386\)](#page-17-0)*

<span id="page-86-5"></span>**[SWS\_Eth\_00361]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter timeQualPtr and timeStampPtr for being valid. If the check fails, the function shall raise the development error ETH\_E\_PARAM\_POINTER.c

<span id="page-86-6"></span>**[SWS\_Eth\_00362]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter timeStampPtr and timeStampPtr for being valid. If the check fails, the function shall raise the development error ETH\_E\_PARAM\_POINTER.c

<span id="page-86-1"></span>**[SWS\_Eth\_00363]**{DRAFT} dThe function shall be pre compile time configurable On/

<span id="page-86-0"></span>**[SWS\_Eth\_00364]**{DRAFT} d*Eth\_Init()* shall be called before *Eth\_GetPhcTime()*.c

In case the Com-Stack is distributed across several partitions, the Ethernet stack could reside in a different partition than the StbM module calling Eth\_GetPhcTime (via Eth If\_GetPhcTime) API, means the call of Eth\_GetPhcTime could happen in another par-

<span id="page-86-7"></span>**[SWS\_Eth\_00365]**{DRAFT} dThe Eth module shall apply appropriate mechanisms to allow calls of Eth\_GetPhcTime API from other partitions than its main function, e.g. by

87 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

Off by the configuration parameter: [EthPhcSupport](#page-153-0).c*[\(SRS\\_BSW\\_00171\)](#page-16-8)*

tion shall raise the development error ETH\_E\_UNINIT.c*[\(SRS\\_BSW\\_00386\)](#page-17-0)*

raise the development error ETH\_E\_INV\_CTRL\_IDX.c*[\(SRS\\_BSW\\_00386\)](#page-17-0)*

*Description* Returns the current time value out of the HW registers of the PHC.

**Tags:** atp.Status=draft

*Available via* Eth.h

c*[\(SRS\\_Eth\\_00175\)](#page-18-8)*

*[\(SRS\\_BSW\\_00386\)](#page-17-0)*

*[\(SRS\\_BSW\\_00386\)](#page-17-0)*

*[\(SRS\\_BSW\\_00101\)](#page-16-5)*

providing an Eth satellite.c*[\(SRS\\_BSW\\_00459\)](#page-17-8)*

tition.

<span id="page-87-0"></span>**8.3.19 Eth\_SetPpsSignalMode**

*Service ID [hex]* 0x25

*Parameters (inout)* None *Parameters (out)* None

*Available via* Eth.h

<span id="page-87-1"></span>**8.3.20 Eth\_EnableEgressTimeStamp**

*Service Name* Eth\_EnableEgressTimeStamp

)

*Service ID [hex]* 0x17

*Syntax* void Eth\_EnableEgressTimeStamp (

uint8 CtrlIdx, [Eth\\_BufIdxType](#page-56-3) BufIdx

c*[\(SRS\\_Eth\\_00176\)](#page-19-0)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Eth\_SetPpsSignalMode (draft)

<span id="page-87-7"></span>)

*Syntax* Std\_ReturnType Eth\_SetPpsSignalMode ( uint8 CtrlIdx, uint8 ClkUnitIdx, boolean signalMode

*Return value* Std\_ReturnType E\_OK: PHC successfully set

*Description* Enables/disables the generation of a PPS signal **Tags:** atp.Status=draft

<span id="page-87-5"></span>**[SWS\_Eth\_91021]**{DRAFT} **Definition of API function Eth\_SetPpsSignalMode** d

<span id="page-87-9"></span>CtrlIdx Index of Ethernet Controller within the context of the Ethernet driver which owns the clock unit ClkUnitIdx Index oft the Clock Unit within the context of the Ethernet driver to drive the PPS signal generation

E\_NOT\_OK: PHC could not be set

FALSE: PPS signal generation is disabled

<span id="page-87-8"></span>signalMode TRUE: PPS signal generation is enabled

<span id="page-87-3"></span>**[SWS\_Eth\_00366]**{DRAFT} dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the func-

<span id="page-87-4"></span>**[SWS\_Eth\_00367]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-87-2"></span>**[SWS\_Eth\_00368]**{DRAFT} dThe function shall be pre compile time configurable On/

**[SWS\_Eth\_00186] Definition of API function Eth\_EnableEgressTimeStamp** d

<span id="page-87-6"></span>5

88 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

tion shall raise the development error ETH\_E\_UNINIT.c*[\(SRS\\_BSW\\_00386\)](#page-17-0)*

raise the development error ETH\_E\_INV\_CTRL\_IDX.c*[\(SRS\\_BSW\\_00386\)](#page-17-0)*

Off by the configuration parameter: [EthPhcSupport](#page-153-0).c*[\(SRS\\_BSW\\_00171\)](#page-16-8)*

4

*Description* Activates egress time stamping on a dedicated message object. Some HW does store once the

**[SWS\_Eth\_00187]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00188]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00211]** dThe function shall be pre compile time configurable On/Off by the

**[SWS\_Eth\_00189]** d*Eth\_Init()* shall be called before *Eth\_EnableEgressTimeStamp()*.c

BufIdx Index of the message buffer, where Application expects egress

time stamping

5

89 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

configuration parameter: EthGlobalTimeSupport [\[ECUC\\_Eth\\_00037\]](#page-151-3).c*()*

<span id="page-88-2"></span>**[SWS\_Eth\_00190] Definition of API function Eth\_GetEgressTimeStamp** d

TimeStampQualType\* timeQualPtr, TimeStampType\* timeStampPtr

*Parameters (out)* timeQualPtr quality of HW time stamp, e.g. based on current drift

time stamping

BufIdx Index of the message buffer, where Application expects egress

egress time stamp marker and some HW needs it always before transmission. There will be no "disable" functionality, due to the fact, that the message type is always "time stamped" by

*Parameters (in)* CtrlIdx Index of the addresses controller.

network design.

the development error ETH\_E\_UNINIT.c*()*

<span id="page-88-0"></span>**8.3.21 Eth\_GetEgressTimeStamp**

*Service Name* Eth\_GetEgressTimeStamp

)

*Service ID [hex]* 0x18

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType Eth\_GetEgressTimeStamp ( uint8 CtrlIdx,

<span id="page-88-1"></span>[Eth\\_BufIdxType](#page-56-3) BufIdx,

*Parameters (in)* CtrlIdx Index of the addresses controller.

development error ETH\_E\_INV\_CTRL\_IDX.c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Eth.h

c*()*

*()*

4

*Description* Reads back the egress time stamp on a dedicated message object. It must be called within the

**[SWS\_Eth\_00191]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00192]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00193]** dIf development error detection is enabled: the function shall check the parameter timeQualPtr and timeStampPtr for being valid. If the check fails, the

**[SWS\_Eth\_00212]** dThe function shall be pre compile time configurable On/Off by the

**[SWS\_Eth\_00194]** d*Eth\_Init()* shall be called before *Eth\_GetEgressTimeStamp()*.c*()*

DataPtr Pointer to the message buffer, where Application expects ingress

E\_NOT\_OK: failed to read time stamp.

time stamping

5

90 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-89-2"></span>**[SWS\_Eth\_00195] Definition of API function Eth\_GetIngressTimeStamp** d

*Parameters (out)* timeQualPtr quality of HW time stamp, e.g. based on current drift timeStampPtr current time stamp

<span id="page-89-1"></span>[const Eth\\_DataType\\*](#page-56-4) DataPtr, TimeStampQualType\* timeQualPtr, TimeStampType\* timeStampPtr

*Parameters (in)* CtrlIdx Index of the addresses controller.

*Return value* Std\_ReturnType E\_OK: success

function shall raise the development error ETH\_E\_PARAM\_POINTER.c*()*

configuration parameter: EthGlobalTimeSupport [\[ECUC\\_Eth\\_00037\]](#page-151-3).c*()*

E\_NOT\_OK: failed to read time stamp.

timeStampPtr current time stamp

*Return value* Std\_ReturnType E\_OK: success

the development error ETH\_E\_UNINIT.c*()*

<span id="page-89-0"></span>**8.3.22 Eth\_GetIngressTimeStamp**

*Service Name* Eth\_GetIngressTimeStamp

)

*Service ID [hex]* 0x19

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType Eth\_GetIngressTimeStamp ( uint8 CtrlIdx,

development error ETH\_E\_INV\_CTRL\_IDX.c*()*

*Available via* Eth.h

c*()*

TxConfirmation() function.

4 *Description* Reads back the ingress time stamp on a dedicated message object. It must be called within the

**[SWS\_Eth\_00196]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00197]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00198]** dIf development error detection is enabled: the function shall check the parameter DataPtr, timeQualPtr and timeStampPtr for being valid. If the check fails,

**[SWS\_Eth\_00213]** dThe function shall be pre compile time configurable On/Off by the

**[SWS\_Eth\_00199]** d*Eth\_Init()* shall be called before *Eth\_GetIngressTimeStamp()*.c*()*

the function shall raise the development error ETH\_E\_PARAM\_POINTER.c*()*

configuration parameter: EthGlobalTimeSupport [\[ECUC\\_Eth\\_00037\]](#page-151-3).c*()*

**[SWS\_Eth\_00077] Definition of API function Eth\_ProvideTxBuffer** d

<span id="page-90-1"></span>[Eth\\_BufIdxType\\*](#page-56-3) BufIdxPtr,

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Parameters (inout)* LenBytePtr In: desired length in bytes, out: granted length in bytes

BufPtr Pointer to the granted buffer

*Description* Provides access to a transmit buffer of the queue related to the specified priority

Priority Frame priority for transmit buffer queue selection

requests

91 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

BufIdxPtr Index to the granted buffer resource. To be used for subsequent

BUFREQ\_E\_NOT\_OK: request not accepted. BUFREQ\_E\_BUSY: all buffers in use BUFREQ\_E\_OVFL: requested buffer too large

*Syntax* BufReq\_ReturnType Eth\_ProvideTxBuffer ( uint8 CtrlIdx, uint8 Priority,

> uint8\*\* BufPtr, uint16\* LenBytePtr

*Return value* BufReq\_ReturnType BUFREQ\_OK: success

RxIndication() function.

*Available via* Eth.h

the development error ETH\_E\_UNINIT.c*()*

<span id="page-90-0"></span>**8.3.23 Eth\_ProvideTxBuffer**

*Service ID [hex]* 0x09

*Available via* Eth.h

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Eth\_ProvideTxBuffer

)

development error ETH\_E\_INV\_CTRL\_IDX.c*()*

c*()*

**[SWS\_Eth\_00078]** dThe function shall provide a transmit buffer resource. The Ethernet Driver shall lock the buffer until it receives a subsequent call of Eth\_Transmit

**[SWS\_Eth\_00280]** dAll locked transmit buffers shall be released if the Rx/Tx commu-

**[SWS\_Eth\_00079]** dIf a buffer requested with Eth\_ProvideTxBuffer that is larger than the available buffer length, the buffer shall not be locked but return the available length

**[SWS\_Eth\_00080]** dIf all available buffers are in use the component shall return

**[SWS\_Eth\_00081]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00082]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00083]** dIf development error detection is enabled: the function shall check the parameter BufIdxPtr for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00084]** dIf development error detection is enabled: the function shall check the parameter BufPtr for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00085]** dIf development error detection is enabled: the function shall check the parameter LenBytePtr for being valid. If the check fails, the function shall raise the

92 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**[SWS\_Eth\_00086]** d*Eth\_Init()* shall be called before *Eth\_ProvideTxBuffer()*.c*()*

service with the buffer index returned in the BufIdxPtr parameter.c*()*

nication of the indexed controller is disabled via Eth\_SetControllerMode.c*()*

c*()*

and BUFREQ\_E\_OVFL.c*()*

the development error ETH\_E\_UNINIT.c*()*

development error ETH\_E\_INV\_CTRL\_IDX.c*()*

development error ETH\_E\_PARAM\_POINTER.c*()*

development error ETH\_E\_PARAM\_POINTER.c*()*

development error ETH\_E\_PARAM\_POINTER.c*()*

BUFREQ\_E\_BUSY.c*()*

<span id="page-92-0"></span>**8.3.24 Eth\_Transmit**

*Service ID [hex]* 0xA

*Parameters (inout)* None *Parameters (out)* None

*Available via* Eth.h

transmit buffer.c*()*

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

*Service Name* Eth\_Transmit

**[SWS\_Eth\_00087] Definition of API function Eth\_Transmit** d

[Eth\\_BufIdxType](#page-56-3) BufIdx, [Eth\\_FrameType](#page-56-5) FrameType , boolean TxConfirmation,

const uint8\* PhysAddrPtr

CtrlIdx Index of the controller within the context of the Driver

PhysAddrPtr Physical target address (MAC address) in network byte order

E\_NOT\_OK: transmission failed

BufIdx Index of the buffer resource FrameType Ethernet frame type

LenByte Data length in byte

TxConfirmation Activates transmission confirmation

**[SWS\_Eth\_00088]** dThe function shall build the Ethernet header with the given physical target address (MAC address) and trigger the transmission of a previously filled

After transmission, the driver needs to release the allocated buffer. It is up to the implementation when the actual buffer release shall occur, e.g. within the context of the Eth\_TxConfirmation, the Eth\_MainFunction, or during the next Eth\_ProvideTxBuffer.

**[SWS\_Eth\_00281]** dAll pending transmit buffers shall be released if the Rx/Tx commu-

**[SWS\_Eth\_00090]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00091]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00092]** dIf development error detection is enabled: the function shall check the parameter BufIdx for being valid. If the check fails, the function shall raise the

93 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

nication of the indexed controller is disabled via Eth\_SetControllerMode.c*()*

<span id="page-92-1"></span>uint8 CtrlIdx,

uint16 LenByte,

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

*Return value* Std\_ReturnType E\_OK: success

the development error ETH\_E\_UNINIT.c*()*

development error ETH\_E\_INV\_CTRL\_IDX.c*()*

development error ETH\_E\_INV\_PARAM.c*()*

*Description* Triggers transmission of a previously filled transmit buffer

*Syntax* Std\_ReturnType Eth\_Transmit (

)

**[SWS\_Eth\_00093]** dIf development error detection is enabled: the function shall check the parameter PhysAddrPtr for being valid. If the check fails, the function shall raise

**[SWS\_Eth\_00129]** dIf development error detection is enabled: the function shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails, the func-

**[SWS\_Eth\_00094]** d*Eth\_ProvideTxBuffer()* shall be called before *Eth\_Transmit*.c*()*

the development error ETH\_E\_PARAM\_POINTER.c*()*

<span id="page-93-0"></span>**8.3.25 Eth\_Receive**

*Service Name* Eth\_Receive

*Sync/Async* Synchronous

*Service ID [hex]* 0xB

*Parameters (inout)* None

*Return value* None

*Available via* Eth.h

c*()*

*Syntax* void Eth\_Receive (

)

*Description* Receive a frame from the related queue.

the development error ETH\_E\_UNINIT.c*()*

development error ETH\_E\_INV\_CTRL\_IDX.c*()*

tion shall raise the development error ETH\_E\_INV\_MODE.c*()*

**[SWS\_Eth\_00099]** d*Eth\_Init()* shall be called before *Eth\_Receive()*.c*()*

tion shall raise the development error ETH\_E\_INV\_MODE.c*()*

**[SWS\_Eth\_00095] Definition of API function Eth\_Receive** d

[Eth\\_RxStatusType\\*](#page-57-4) RxStatusPtr

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver QueueIdx Specifies the related queue

*Parameters (out)* RxStatusPtr Indicates whether a frame has been received and if so, whether

**[SWS\_Eth\_00097]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00098]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00132]** dIf development error detection is enabled: the function shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails, the func-

94 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

more frames are available for the related queue.

*Reentrancy* Reentrant for different queues. Non Reentrant for the same queue.

<span id="page-93-1"></span>uint8 CtrlIdx, uint8 QueueIdx,

<span id="page-94-0"></span>**8.3.26 Eth\_ImmediateTransmit**

*Service Name* Eth\_ImmediateTransmit (draft)

)

*Service ID [hex]* 0x26

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

<span id="page-94-1"></span>**8.3.27 Eth\_ReleaseRxBuffer**

*Service ID [hex]* 0x27

*Sync/Async* Synchronous

*Service Name* Eth\_ReleaseRxBuffer (draft) *Syntax* void Eth\_ReleaseRxBuffer (

)

c*[\(SRS\\_Eth\\_00173\)](#page-18-0)*

*Parameters (in)*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType Eth\_ImmediateTransmit ( uint8 CtrlIdx,

uint8 Priority,

*Reentrancy* Reentrant for different Tx handle ids and Ctrl indexes

**Tags:** atp.Status=draft

<span id="page-94-5"></span>uint8 CtrlIdx,

*Reentrancy* Reentrant for different Rx handle ids and Ctrl indexes

[Eth\\_BufIdxType](#page-56-3) RxHandleId

uint8\* PayloadPtr, uint16 PayloadLength

<span id="page-94-4"></span>[Eth\\_BufIdxType](#page-56-3) TxHandleId,

ListElemStructType\* HeaderListPtr,

Priority Ethernet frame VLAN-priority

*Description* Request transmission of an Ethernet frame, where each upper layer a header part as element

<span id="page-94-2"></span>**[SWS\_Eth\_91023]**{DRAFT} **Definition of API function Eth\_ReleaseRxBuffer** d

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

5

95 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

PayloadLength Length of the payload

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

<span id="page-94-3"></span>**[SWS\_Eth\_91022]**{DRAFT} **Definition of API function Eth\_ImmediateTransmit** d

CtrlIdx Index of the controller within the context of the Driver

PayloadPtr Pointer to the payload of the Ethernet frame

TxHandleId Unique transmit handle id provided by the Ethernet Interface, to

E\_NOT\_OK:Transmit request has been rejected.

HeaderListPtr Pointer to first Ethernet frame header of a single linked list.

of a single linked list. All headers together with the payload form an entire Ethernet frame

<span id="page-94-7"></span><span id="page-94-6"></span>RxHandleId Unique receive handle id provided by the Ethernet Driver in a

element per physical Ethernet controller

previous call of EthIf\_RxIndication, to identify the ingress queue

identify the transmission request per physical Ethernet controller

4

*Description* Indication from the upper layer to release the reception buffer (ingress queue element) of the

given physical Ethernet controller.

**[SWS\_Eth\_00100] Definition of API function Eth\_TxConfirmation** d

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

**[SWS\_Eth\_00101]** dThe function shall check all filled transmit buffers for successful transmission. The function issues transmit confirmation for each transmitted frame using the callback function EthIf\_TxConfirmation if requested by the previous call of

**[SWS\_Eth\_00102]** dIf transmission confirmation was enabled by a previous call to Eth\_

**[SWS\_Eth\_00103]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the function shall raise

**[SWS\_Eth\_00104]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the

**[SWS\_Eth\_00134]** dIf development error detection is enabled: the function shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails, the func-

96 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

Transmit function the function shall release the buffer resource.c*()*

tion shall raise the development error ETH\_E\_INV\_MODE.c*()*

**Tags:** atp.Status=draft

<span id="page-95-1"></span>uint8 CtrlIdx

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

<span id="page-95-0"></span>**8.3.28 Eth\_TxConfirmation**

*Service ID [hex]* 0xC

*Parameters (inout)* None *Parameters (out)* None

*Available via* Eth.h

Eth\_Transmit service.c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Eth\_TxConfirmation

*Syntax* void Eth\_TxConfirmation (

*Return value* void None *Description* Triggers frame transmission confirmation

the development error ETH\_E\_UNINIT.c*()*

development error ETH\_E\_INV\_CTRL\_IDX.c*()*

)

c*[\(SRS\\_Eth\\_00172\)](#page-18-1)*

**[SWS\_Eth\_00105]** d*Eth\_Init()* shall be called before *Eth\_TxConfirmation*.c*()*

**[SWS\_Eth\_00106] Definition of API function Eth\_GetVersionInfo** d

*Parameters (out)* VersionInfoPtr Version information of this module

Std\_VersionInfoType\* VersionInfoPtr

**[SWS\_Eth\_00136]** dIf development error detection is enabled: the function shall check the parameter VersionInfoPtr for being valid. If the check fails, the function shall raise

This chapter lists all functions provided by the Ethernet controller module to lower layer modules. The lower layer module of Eth module is the SPI module. The SPI module, which is part of the MCAL, may used to exchange data between the microcontroller

**[SWS\_Eth\_00171] Definition of scheduled function Eth\_MainFunction** d

5

97 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-96-0"></span>**8.3.29 Eth\_GetVersionInfo**

*Service ID [hex]* 0xD

*Available via* Eth.h

<span id="page-96-1"></span>**8.4 Callback notifications**

<span id="page-96-2"></span>**8.5 Scheduled functions**

*Service Name* Eth\_MainFunction

*Syntax* void Eth\_MainFunction ( void )

<span id="page-96-3"></span>**8.5.1 Eth\_MainFunction**

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* Eth\_GetVersionInfo

*Syntax* void Eth\_GetVersionInfo (

*Return value* void None

*Description* Returns the version information of this module

the development error ETH\_E\_PARAM\_POINTER.c*()*

and an external Ethernet controller (i.e. MACPHY [\[11\]](#page-12-12)).

)

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

out. Triggered by previous <EthDrv>\_SetController Mode call. Can directly be called within the trigger

issues reception indications in polling mode.

received by the indexed controller

polling mode. It checks also for transceiver state

4

*Description* The function checks for controller errors and lost frames. Used for polling state changes. Calls EthIf\_CtrlModeIndication when the controller mode changed.

**[SWS\_Eth\_00169]** dThe function shall check for lost frames. If the check fails, the function shall raise the extended production error event ETH\_E\_RX\_FRAMES\_LOST.c

**[SWS\_Eth\_00172]** dThe function shall check for controller errors (e.g. CRC errors). If the check fails, the function shall raise the extended production error event as defined

**[SWS\_Eth\_00240]** dUsed for polling state changes. Calls EthIf\_CtrlModeIndication

This chapter defines all interfaces required to fulfill the core functionality of the module.

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

EthIf\_CtrlModeIndication EthIf.h Called asynchronously when mode has been read

EthIf\_GetVersionInfo EthIf.h Returns the version information of this module EthIf\_MainFunctionRx SchM\_EthIf.h The function checks for new received frames and

EthIf\_MainFunctionTx SchM\_EthIf.h The function issues transmission confirmations in

EthIf\_RxIndication EthIf.h Receive indication of an Ethernet frame which was

5

98 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

functions.

changes.

<span id="page-97-2"></span>**[SWS\_Eth\_00119] Definition of mandatory interfaces in module Eth** d

in section Extended Production Errors (e.g. ETH\_E\_CRC).c*()*

This chapter lists all interfaces required from other modules.

*API Function Header File Description*

*Service ID [hex]* 0x20

c*()*

*()*

*Available via* SchM\_Eth.h

when the controller mode changed.c*()*

<span id="page-97-0"></span>**8.6 Expected interfaces**

<span id="page-97-1"></span>**8.6.1 Mandatory Interfaces**

specific Ethernet frame, which results in providing the management information retrieved during Eth

data pointer for management information and stores it for later use in EthSwt\_EthRxFinishedIndication().

communication (frame shall be handled by switch according to the common address resolution behavior) and stores the information for processing

from an IB SPI Handler/Driver Channel specified by

for the EB SPI Handler/Driver Channel specified.

Handler/Driver Channel specified by parameter.

of EthSwt\_EthTxFinishedIndication().

Swt\_EthRxProcessFrame().

management information.

specific Ethernet frame.

Ethernet frame.

module status.

parameter.

channel.

4

SchM\_Enter\_Eth SchM\_<Mip>.h Invokes the SchM\_Enter function to enter a module

SchM\_Exit\_Eth SchM\_<Mip>.h Invokes the SchM\_Exit function to exit an exclusive

This chapter defines all interfaces required to fulfill an optional functionality of the mod-

EthSwt\_EthRxProcessFrame EthSwt\_Eth.h Function inspects the Ethernet frame passed by the

EthSwt\_EthTxAdaptBufferLength EthSwt\_Eth.h Modifies the buffer length to be able to insert

EthSwt\_EthTxFinishedIndication EthSwt\_Eth.h Indication for a finished transmit process for a

EthSwt\_EthTxPrepareFrame EthSwt\_Eth.h Prepares the Ethernet frame for common Ethernet

EthSwt\_EthTxProcessFrame EthSwt\_Eth.h Function inserts management information into the

Icu\_DisableNotification Icu.h This function disables the notification of a channel. Icu\_EnableNotification Icu.h This function enables the notification on the given

Spi\_GetStatus Spi.h Service returns the SPI Handler/Driver software

Spi\_ReadIB Spi.h Service for reading synchronously one or more data

Spi\_SetupEB Spi.h Service to setup the buffers and the length of data

Spi\_WriteIB Spi.h Service for writing one or more data to an IB SPI

99 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

Spi\_SyncTransmit Spi.h Service to transmit data on the SPI bus

**[SWS\_Eth\_00120] Definition of optional interfaces in module Eth** d

Det\_ReportError Det.h Service to report development errors. EthSwt\_EthRxFinishedIndication EthSwt\_Eth.h Indication for a finished receive process for a

*API Function Header File Description*

controller

area.

local exclusive area.

EthIf\_TxConfirmation EthIf.h Confirms frame transmission by the indexed

*API Function Header File Description*

c*()*

ule.

c*()*

<span id="page-98-0"></span>**8.6.2 Optional Interfaces**

<span id="page-99-0"></span>**8.6.3 Configurable interfaces**

this case not reentrant).

**QueueHandlerFunction>(void)** d

*Sync/Async* –

*Available via*

c*[\(SRS\\_Eth\\_00174\)](#page-18-9)*

*Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

Terms and definitions:

are not fixed because they are configurable.

• **Reentrant:** interface is expected to be reentrant

<span id="page-99-1"></span>**8.6.3.1 Eth\_<IngressQueueHandlerFunction>**

*Service Name* Eth\_<IngressQueueHandlerFunction>(void) (draft)

void )

*Description* Function to handle a specific ingress queue

**Tags:** atp.Status=draft

*Syntax* void Eth\_<IngressQueueHandlerFunction>(void) (

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

• **Don't care:** reentrancy of interface not relevant for this module (in general it is in

<span id="page-99-2"></span>**[SWS\_Eth\_91024]**{DRAFT} **Definition of configurable interface Eth\_<Ingress**

100 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-100-0"></span>**9 Sequence diagrams**

Interface.

The usage of the Ethernet Driver is depicted in the sequence diagrams of the Ethernet

101 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-101-0"></span>**10 Configuration specification**

<span id="page-101-1"></span>**10.1 How to read this chapter**

*SWS\_BSWGeneral* [\[3\]](#page-12-4).

*[BSW\\_00159\)](#page-16-9)*

<span id="page-101-3"></span>**10.2.1 Eth**

Eth.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10](#page-101-0) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-101-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

**[SWS\_Eth\_00257]** dThe Ethernet Driver module shall reject configurations with parti-

**[SWS\_Eth\_00258]** dIf the driver manages several Ethernet controllers and if a subset of these controllers share peripheral resources or are somehow coupled (E.g. Communication control can only be done globally for all controllers), Ethernet driver shall emulate independent controllers to the upper layers. The coordination (E.g. Commu-

<span id="page-101-4"></span>**[SWS\_Eth\_00296]**{DRAFT} dThe code configuration of the Eth module is Ethernet controller specific. If the Ethernet controller is sited on-chip, the code generation tool for the Eth module is microcontroller specific. If the Ethernet controller is an external device (i.e. MACPHY), the generation tool must not be microcontroller specific.c*[\(SRS\\_-](#page-16-9)*

<span id="page-101-5"></span>5

102 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

intend to leave Chapter [10](#page-101-0) in the specification to guarantee comprehension.

Chapter [10.3](#page-157-0) specifies published information of the module Eth.

<span id="page-101-2"></span>**10.2 Containers and configuration parameters**

tion mappings which are not supported by the implementation.c*()*

nication control) has to be done by the upper layer modules.c*()*

**Description** Configuration of the Eth (Ethernet Driver) module.

of the parameters describe Chapter [1](#page-9-0) and Chapter [8.](#page-54-0)

**SWS Item [ECUC\_Eth\_00038]**

**Module Name** Eth

4

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[EthConfigSet](#page-102-4) 1 This container contains the configuration parameters and sub

**Description** This container contains the configuration parameters and sub containers of the

<span id="page-102-4"></span>AUTOSAR Eth module.

[EthCtrlConfig](#page-102-3) 1..\* Configuration of the individual controller

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of the individual controller

**Parameter Name** EthCtrEgressHardwareSupportedDataTransferThreshold

**Tags:** atp.Status=draft

**Description** EthCtrEgressHardwareSupportedDataTransferThreshold define a threshold in bytes, if

<span id="page-102-2"></span>5

103 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

the corresponding egress queue (e.g. via DMA instruction).

<span id="page-102-3"></span>data, which is requested to be transmitted, shall be transfered perfromed with an hardware supported instruction (e.g. DMA) or via CPU copying process.

If given data length for transmission exceeds the configured threshold, then the Eth driver shall initiate a hardware supported data transfer from the given source address(es) to the used egress queue entry (e.g. via DMA instruction). Otherwise the Eth driver shall perform a CPU driven copy of data to the used egress queue entry to

[EthGeneral](#page-150-3) 1 General configuration of Ethernet Driver module

containers of the AUTOSAR Eth module.

**Container Name Multiplicity Scope / Dependency**

**Post-Build Variant Support** true

**SWS Item [ECUC\_Eth\_00015] Container Name** EthConfigSet

**SWS Item [ECUC\_Eth\_00006] Container Name** EthCtrlConfig **Parent Container** [EthConfigSet](#page-102-4)

**SWS Item [ECUC\_Eth\_00135]**

**Parent Container** [EthCtrlConfig](#page-102-3)

**Multiplicity** 1

**Included Containers**

<span id="page-102-0"></span>**10.2.2 EthConfigSet**

**Configuration Parameters**

<span id="page-102-1"></span>**10.2.3 EthCtrlConfig**

**Configuration Parameters**

**Included Containers**

**Parent Container** [Eth](#page-101-5)

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Eth driver shall use hardware supported data transfer form the upper layers to the

**Link time** –

<span id="page-103-1"></span>**Post-build time** –

**Description** Enables / Disables Media Independent Interface (MII) for transceiver access.

5

104 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

command.

<span id="page-103-0"></span>corresponding egress queue (e.g. via DMA instruction) true: hardware supported data transfer is enabled false: hardware supported data transfer is disabled

**Pre-compile time** X All Variants

Note: In case a MACPHY (external Ethernet controller) is use this parameter has to be enabled to ensure the existence of Eth\_WriteMii and Eth\_ReadMii. Within the function call of Eth\_WriteMii and Eth\_ReadMii, the register access is transformed to an SPI

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [EthCtrlConfig](#page-102-3)

**Scope / Dependency** scope: local

**Parent Container** [EthCtrlConfig](#page-102-3)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Multiplicity** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00012] Parameter Name** EthCtrlEnableMii **Parent Container** [EthCtrlConfig](#page-102-3)

**SWS Item [ECUC\_Eth\_00130]**

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00071]**

**Type** EcucBooleanParamDef

**Parameter Name** EthCtrlConfigSwBufferHandling

**Description** Enables / Disables SW buffer management

**Parameter Name** EthCtrlEnableEgressHardwareSupportedDataTransfer

**Tags:** atp.Status=draft

**Default value** 0 **Post-Build Variant Value** false

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

EnableIngressQueueInterrupt need to be set to TRUE.

**Pre-compile time** X All Variants

**Link time** –

<span id="page-104-0"></span>**Post-build time** –

**Description** This optional parameter enables the processing of control data and Ethernet frames

**Link time** –

**Post-build time** –

5

105 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

the respect of the SPI protocol described in TC6 [26].

**Pre-compile time** X All Variants

dependency: This parameter shall be set to TRUE, if EthCtrlEnableSpiInterface is set

Note: If this parameter is set to TRUE, then all ingress queues are handled in interrupt mode. If specific ingress queue need to be handled in interrupt mode, then this global parameter need to be set to FALSE and the specific ingress queue parameter EthCtrl

over the SPI interface specific for MACPHY device. The use of this parameter implies

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthCtrlConfig](#page-102-3)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthCtrlConfig](#page-102-3)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [EthCtrlConfig](#page-102-3)

**SWS Item [ECUC\_Eth\_00011] Parameter Name** EthCtrlEnableTxInterrupt

**Description** Enables / Disables transmit interrupt

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00073] Parameter Name** EthCtrlEnableSpiInterface

**Type** EcucBooleanParamDef

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00010] Parameter Name** EthCtrlEnableRxInterrupt

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Type** EcucBooleanParamDef

to TRUE

**Description** Enables / Disables receive interrupt.

4

**Link time** –

<span id="page-105-0"></span>**Post-build time** –

**Description** Specifies the instance ID of the configured controller.

withAuto = true

ETH\_MAC\_LAYER\_ SPEED\_100M

ETH\_MAC\_LAYER\_ SPEED\_2500M

**Description** Defines the baud rate of the MAC layer.

**Type** EcucEnumerationParamDef

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

ETH\_MAC\_LAYER\_SPEED\_10G – ETH\_MAC\_LAYER\_SPEED\_10M – ETH\_MAC\_LAYER\_SPEED\_1G –

**Post-build time** –

**Post-build time** –

106 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

–

–

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthCtrlIdx **Parent Container** [EthCtrlConfig](#page-102-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [EthCtrlConfig](#page-102-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_Eth\_00063] Parameter Name** EthCtrlMacLayerSpeed

**SWS Item [ECUC\_Eth\_00007]**

**Value Configuration Class**

**Type** EcucBooleanParamDef

VARIANT-POST-BUILD

VARIANT-POST-BUILD

s (e.g. GMII, RGMII, SGMII, RvGMII, USGMII)

10-100Mbit/s (e.g. MII, RMII, RvMII, SMII)

MAC layer interface (data) bandwith class

**SWS Item [ECUC\_Eth\_00062] Parameter Name** EthCtrlMacLayerSubType

**Type** EcucEnumerationParamDef

**Description** Defines the MAC layer subtype of a switch port

REDUCED – REVERSED – SERIAL – STANDARD –

UNIVERSAL\_SERIAL –

**Post-build time** –

**Post-build time** –

**Description** Defines the physical MAC/PHY Ethernet Interface type of the ethernet controller.

ETH\_MAC\_LAYER\_TYPE\_

XXGMII

byte order.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

ETH\_MAC\_LAYER\_TYPE\_XGMII MAC layer interface (data) bandwith class 1Gbit/

ETH\_MAC\_LAYER\_TYPE\_XMII MAC layer interface (data) bandwith class

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Specifies the unique 48-bit physical address (MAC address) of the controller in network

5

107 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

10Gbit/s

**Parent Container** [EthCtrlConfig](#page-102-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Eth\_00020] Parameter Name** EthCtrlPhyAddress **Parent Container** [EthCtrlConfig](#page-102-3)

**Type** EcucStringParamDef

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00039] Parameter Name** EthCtrlMacLayerType **Parent Container** [EthCtrlConfig](#page-102-3)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**Range**

4

**Description** Maps the Ethernet controller to zero or one ECUC partitions. The ECUC partition

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[EthClkUnit](#page-112-1) 0..\* This container contains the configuration of HW clock unit in the

[EthCtrlClk](#page-111-0) 0..\* This container contains the configuration of a HW clock in the

[EthCtrlConfigEgress](#page-116-1) 1 Configuration of one Ethernet controler egress behavior. [EthCtrlConfigIngress](#page-128-1) 1 Configuration of one Ethernet controler ingress behavior. 5

108 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

follow the PTP time. **Tags:** atp.Status=draft

Ethernet Controller.

**Tags:** atp.Status=draft

cross-timestamping is needed.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

referenced is a subset of the ECUC partitions where the Ethernet driver is mapped to.

Ethernet Controller, which encapsulates a HW clock for ingress/ egress timestamping and optionally an adjustable HW clock to

Please note: It is recommended to always use the same hardware clock tree of the used platform for Ethernet hardware

clocks which refer to the same EthClkUnit, otherwise

**Default value** – **Length** 17-17

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [EthCtrlConfig](#page-102-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_Eth\_00065] Parameter Name** EthCtrlEcucPartitionRef

**Type** Reference to EcucPartition

**Container Name Multiplicity Scope / Dependency**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Regular Expression** ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

use). Configured only if EthCtrlEnableSpiInterface is set to

Second (PPS) feature. If not defined the PPS feature is not used.

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

can be extended by vendor-specific error references.

4

[EthCtrlConfigSpiConfiguration](#page-140-1) 0..\* SPI Interface configuration of one Ethernet controller (MACPHY

[EthCtrlPulsePerSecondConfig](#page-114-1) 0..1 This container contains the configuration of a HW Pulse per

[EthDemEventParameterRefs](#page-146-1) 0..1 Container for the references to DemEventParameter elements

**[SWS\_Eth\_00260]** dThe ECUC partitions referenced by EthCtrlEcucPartitionRef shall

**[SWS\_Eth\_00261]** dEthCtrlConfig, EthTrcvConfig and EthSwtConfig (if existent in configuration) of one communication channel shall all reference the same ECUC partition.c

**[SWS\_Eth\_CONSTR\_00001]** dIf EthCtrlEcucPartitionRef references one or more ECUC partitions, EthCtrlEcucPartitionRef shall have a multiplicity of one and reference

109 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

be a subset of the ECUC partitions referenced by EthEcucPartitionRef.c*()*

TRUE.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

one of these ECUC partitions as well.c*()*

**Included Containers**

*()*

EthCtrlEnableRxInterrupt: EcucBooleanParamDef

EthCtrlConfigEgress: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1 maxLength = 17 minLength = 17

+literal

+literal

+literal

+literal

+literal

+subContainer

+parameter

+parameter

+literal

+literal

+literal

+literal

+literal

+destination

+literal

+literal

+literal

+parameter

EthCtrlPhyAddress: EcucStringParamDef regularExpression = ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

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

EthCtrlEnableTxInterrupt: EcucBooleanParamDef

EthCtrlEnableMii: EcucBooleanParamDef

EthCtrlMacLayerType: EcucEnumerationParamDef

EthCtrlMacLayerSubType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthCtrlMacLayerSpeed: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthCtrlEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

EthCtrlConfigSwBufferHandling: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.1: Overview EthCtrlConfig configuration**

110 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

EthCtrlConfigIngress: EcucParamConfContainerDef

+subContainer

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

+parameter

+parameter

min = 0 max = 255 withAuto = true symbolicNameValue = true

EthClkUnitIdx: EcucIntegerParamDef

EthClkUnitTimeStampingRef: EcucReferenceDef

EthClkUnitTimePhcRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

EthCtrlClkIdx: EcucIntegerParamDef

+literal

+literal

+literal

EthCtrlClkAdjustmentEnable: EcucBooleanParamDef defaultValue = false

min = 0 max = 255

+parameter

+parameter

+destination

+destination

HW\_XTIMESTAMPING: EcucEnumerationLiteralDef

SW\_XTIMESTAMPING: EcucEnumerationLiteralDef

NO\_XTIMESTAMPING: EcucEnumerationLiteralDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

<span id="page-110-0"></span>**10.2.4 EthCtrlClk and EthClkUnit**

+subContainer

EthClkUnit: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthCtrlClk: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

EthCtrlPulsePerSecondConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false

min = 0 max = 65535 defaultValue = 0

+parameter

+subContainer

+subContainer

+parameter

EthCtrEgressHardwareSupportedDataTransferThreshold: EcucIntegerParamDef

**Figure 10.2: Overview EthCtrlClk and EthClkUnit**

111 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

EthCtrlEnableEgressHardwareSupportedDataTransfer: EcucBooleanParamDef

EthClkUnitCrossTimestampingSupport: EcucEnumerationParamDef defaultValue = NO\_XTIMESTAMPING

+reference

+reference

+parameter

EthCtrlConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

EthConfigSet: EcucParamConfContainerDef

**SWS Item [ECUC\_Eth\_00115]**

**SWS Item [ECUC\_Eth\_00114] Parameter Name** EthCtrlClkAdjustmentEnable

**Type** EcucBooleanParamDef

**Parent Container** [EthCtrlClk](#page-111-0)

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Default value** false **Post-Build Variant Multiplicity** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Eth\_00113] Parameter Name** EthCtrlClkIdx **Parent Container** [EthCtrlClk](#page-111-0)

**Type** EcucIntegerParamDef

Controller.

**Tags:** atp.Status=draft

**Description** This container contains the configuration of a HW clock in the Ethernet Controller.

otherwise cross-timestamping is needed.

**Link time** –

<span id="page-111-1"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Zero-based consecutive index of the HW clocks in the Ethernet Controller. Upper layer

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

112 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

BSW modules and the Eth itself use this index to identify a clock in the Ethernet

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Description** Defines whether clock adjustment is enabled for this EthCtrlClk. **Tags:** atp.Status=draft

<span id="page-111-0"></span>Please note: It is recommended to always use the same hardware clock tree of the used platform for Ethernet hardware clocks which refer to the same EthClkUnit,

**Container Name** EthCtrlClk **Parent Container** [EthCtrlConfig](#page-102-3)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Eth\_00120]**

**SWS Item [ECUC\_Eth\_00119]**

**Type** EcucEnumerationParamDef

**Default value** [NO\\_XTIMESTAMPING](#page-112-5)

**Post-Build Variant Value** false

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Eth\_00118] Parameter Name** EthClkUnitIdx **Parent Container** [EthClkUnit](#page-112-1)

Controller.

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Value Configuration Class**

**Parent Container** [EthClkUnit](#page-112-1)

**Multiplicity** 1

**Range**

**Parameter Name** EthClkUnitCrossTimestampingSupport

Controller.

**Tags:** atp.Status=draft

**Description** This container contains the configuration of HW clock unit in the Ethernet Controller,

**Pre-compile time** X All Variants

adjustable HW clock to follow the PTP time.

**Link time** –

**Post-build time** –

**Description** Defines the type of cross-timestamping between 2 HW clocks in the Ethernet

**Tags:** atp.Status=draft

<span id="page-112-1"></span>which encapsulates a HW clock for ingress/egress timestamping and optionally an

HW\_XTIMESTAMPING Cross-timestamping is supported by HW of the

NO\_XTIMESTAMPING No cross-timestamping is done (e.g. if only 1 HW clock is supported). **Tags:** atp.Status=draft

> <span id="page-112-4"></span>Ethernet Driver. **Tags:** atp.Status=draft

<span id="page-112-0"></span>layer BSW modules and the Eth itself use this index to identify a clock in the Ethernet

SW\_XTIMESTAMPING Cross-timestamping is done by SW of the

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Zero-based consecutive index of the HW clock units in the Ethernet Controller. Upper

5

113 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-112-5"></span><span id="page-112-3"></span><span id="page-112-2"></span>Ethernet Controller. **Tags:** atp.Status=draft

**Container Name** EthClkUnit **Parent Container** [EthCtrlConfig](#page-102-3)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

4

**Link time** –

**Post-build time** –

**Description** Reference to a HW clock in the Ethernet controller, which can be configured as PTP

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to a HW clock in the Ethernet controller, which is used by the Ethernet

**Link time** –

**Post-build time** –

114 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Tags:** atp.Status=draft

<span id="page-113-1"></span>Controller for ingress/egrees timestamping of frames.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-113-0"></span>withAuto = true

hardware clock (PHC). **Tags:** atp.Status=draft

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Parent Container** [EthClkUnit](#page-112-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [EthClkUnit](#page-112-1)

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Eth\_00116]**

**Type** Reference to [EthCtrlClk](#page-111-0)

**Parameter Name** EthClkUnitTimeStampingRef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00117] Parameter Name** EthClkUnitTimePhcRef

**Type** Reference to [EthCtrlClk](#page-111-0)

**Pre-compile time** X All Variants

RISING\_EDGE: EcucEnumerationLiteralDef

+literal

+literal

FALLING\_EDGE: EcucEnumerationLiteralDef

+subContainer

<span id="page-114-0"></span>**10.2.5 EthCtrlPulsePerSecondConfig**

EthCtrlPulsePerSecondFrequency: EcucIntegerParamDef

EthCtrlPulsePerSecondDutyCycle: EcucIntegerParamDef

EthCtrlPulsePerSecondStartEnum: EcucEnumerationParamDef

<span id="page-114-1"></span>EthCtrlPulsePerSecondClockRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.3: EthCtrlPulsePerSecondConfig**

**Description** This container contains the configuration of a HW Pulse per Second (PPS) feature. If not defined the PPS feature is not used.

**Link time** –

<span id="page-114-2"></span>**Post-build time** –

**Pre-compile time** X All Variants

min = 0 max = 100

min = 0 max = 100

**Tags:** atp.Status=draft

**Description** Configuration how long each Pulse shall be defined in percent. **Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

5

115 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

+parameter

+parameter

+parameter

+reference

**SWS Item [ECUC\_Eth\_00111]**

**SWS Item [ECUC\_Eth\_00110]**

**Type** EcucIntegerParamDef

**Parameter Name** EthCtrlPulsePerSecondDutyCycle **Parent Container** [EthCtrlPulsePerSecondConfig](#page-114-1)

**Parent Container** [EthCtrlConfig](#page-102-3)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Range** 0 .. 100 **Default value** – **Post-Build Variant Value** false

**Configuration Parameters**

**Container Name** EthCtrlPulsePerSecondConfig

EthCtrlConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthCtrlPulsePerSecondConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

AUTOSAR CP R23-11

EthCtrlClk: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

<span id="page-115-0"></span>4

**Post-build time** –

**Description** Configuration how many Pulse per Second pulses shall be created per second.

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

FALLING\_EDGE PPS starts with a falling edge.

RISING\_EDGE PPS starts with a rising edge.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

PPS (Pulse Per Second). **Tags:** atp.Status=draft

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Description** Reference to a HW clock in the Ethernet controller, which is taken as the source for the

5

116 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-115-1"></span>**Tags:** atp.Status=draft

<span id="page-115-2"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Description** Defines whether the pulse starts with a rising or a falling edge. **Tags:** atp.Status=draft

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 100 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00112]**

**Type** Reference to [EthCtrlClk](#page-111-0)

**Parameter Name** EthCtrlPulsePerSecondClockRef **Parent Container** [EthCtrlPulsePerSecondConfig](#page-114-1)

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_Eth\_00108]**

**Parameter Name** EthCtrlPulsePerSecondStartEnum **Parent Container** [EthCtrlPulsePerSecondConfig](#page-114-1)

**Type** EcucEnumerationParamDef

**SWS Item [ECUC\_Eth\_00109]**

**Type** EcucIntegerParamDef

**Parameter Name** EthCtrlPulsePerSecondFrequency **Parent Container** [EthCtrlPulsePerSecondConfig](#page-114-1)

4

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** –

<span id="page-116-1"></span>**Post-build time** –

**Description** Configuration of one Ethernet controler egress behavior.

**Description** Reference to the scheduler which is the last in the egress structure.

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

117 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Tags:** atp.Status=draft

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**Included Containers**

**Multiplicity** 1

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

<span id="page-116-0"></span>**10.2.6 EthCtrlConfigEgress**

**SWS Item [ECUC\_Eth\_00046] Container Name** EthCtrlConfigEgress **Parent Container** [EthCtrlConfig](#page-102-3)

**SWS Item [ECUC\_Eth\_00052]**

**Parent Container** [EthCtrlConfigEgress](#page-116-1)

**Parameter Name** EthCtrlConfigEgressLastSchedulerRef

**Type** Reference to [EthCtrlConfigScheduler](#page-126-2)

**Container Name Multiplicity Scope / Dependency**

[EthCtrlConfigEgressFifo](#page-118-1) 0..\* Represents a Fifo at the egress side.

[EthCtrlConfigEgressQueue](#page-120-1) 1..8 Represents a queue at the egress side.

[EthCtrlConfigScheduler](#page-126-2) 1..\* Represents a Scheduler on the egress side. [EthCtrlConfigShaper](#page-127-1) 0..\* Represents a Shaper an the egress side.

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

+parameter

**Figure 10.4: Overview EthCtrlConfigEgress configuration - OBSOLETE**

118 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

+parameter

+parameter

+destination

+parameter

min = 0 max = 65535

min = 0 max = 255

+parameter

+reference

+parameter

+parameter

EthCtrlConfigEgressFifo: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

EthCtrlConfigShaper: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthCtrlConfigEgress: EcucParamConfContainerDef

EthCtrlConfigSchedulerPredecessorRef: EcucChoiceReferenceDef

+reference

EthCtrlConfigEgress: EcucParamConfContainerDef

+subContainer

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Range** 0 .. 65535

**Multiplicity Configuration Class**

**Configuration Parameters**

+subContainer

+reference

+destination

EthCtrlConfigEgressLastSchedulerRef: EcucReferenceDef

> EthCtrlConfigSchedulerPredecessor: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+destination

<span id="page-118-1"></span>**Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

119 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

+destination

EthCtrlConfigSchedulerPredecessorOrder: EcucIntegerParamDef

+parameter

**Figure 10.5: Overview EthCtrlConfigEgress configuration - DRAFT**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

EthCtrlConfigScheduler: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthCtrlConfigEgressQueue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 8

<span id="page-118-0"></span>**10.2.6.1 EthCtrlConfigEgressFifo - OBSOLETE**

**Description** Represents a Fifo at the egress side.

**SWS Item [ECUC\_Eth\_00047]** (Obsolete) **Container Name** EthCtrlConfigEgressFifo **Parent Container** [EthCtrlConfigEgress](#page-116-1)

**SWS Item [ECUC\_Eth\_00051]** (Obsolete) **Parameter Name** EthCtrlConfigEgressFifoBufLenByte

**Description** Length of Fifo elements in bytes.

**Parent Container** [EthCtrlConfigEgressFifo](#page-118-1)

**Type** EcucIntegerParamDef

4

**Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

120 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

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

**Parent Container** [EthCtrlConfigEgressFifo](#page-118-1)

**Type** EcucIntegerParamDef

**Parameter Name** EthCtrlConfigEgressFifoPriorityAssignment

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00048]** (Obsolete) **Parameter Name** EthCtrlConfigEgressFifoIdx **Parent Container** [EthCtrlConfigEgressFifo](#page-118-1) **Description** Egress Fifo index.

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_Eth\_00050]** (Obsolete) **Parameter Name** EthCtrlConfigEgressFifoBufTotal

**Parent Container** [EthCtrlConfigEgressFifo](#page-118-1) **Description** Fifo buffer count.

**Type** EcucIntegerParamDef

<span id="page-119-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

4

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

<span id="page-120-0"></span>**10.2.6.2 EthCtrlConfigEgressQueue - DRAFT**

**Description** Represents a queue at the egress side.

**Parameter Name** EthCtrlConfigEgressQueueBufLenByte

**Description** Defines the length of one queue element in bytes.

<span id="page-120-2"></span>**Tags:** atp.Status=draft

<span id="page-120-1"></span>**Tags:** atp.Status=draft

**SWS Item [ECUC\_Eth\_00090] Container Name** EthCtrlConfigEgressQueue **Parent Container** [EthCtrlConfigEgress](#page-116-1)

**SWS Item [ECUC\_Eth\_00092]**

**Type** EcucIntegerParamDef

**Parent Container** [EthCtrlConfigEgressQueue](#page-120-1)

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

<span id="page-120-3"></span>5

121 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Parent Container** [EthCtrlConfigEgressQueue](#page-120-1)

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

122 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

1 Represents the transmission selection of a queue at the egress

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00091]**

**Parameter Name** EthCtrlConfigEgressQueueIdx **Parent Container** [EthCtrlConfigEgressQueue](#page-120-1) **Description** Defines the queue index.

**Tags:** atp.Status=draft

<span id="page-121-0"></span>withAuto = true

**Parameter Name** EthCtrlConfigEgressQueuePriorityAssignment

**Description** Defines the egress queue priority assignment.

**Container Name Multiplicity Scope / Dependency**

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

[EthCtrlConfigEgressQueue](#page-122-1) [TransmissionSelection](#page-122-1)

**SWS Item [ECUC\_Eth\_00094]**

**Type** EcucIntegerParamDef

**Parent Container** [EthCtrlConfigEgressQueue](#page-120-1)

**Value Configuration Class**

Ethernet frames are selected from the egress queue for transmission according the asynchronous traffic shaping algorithm.

Ethernet frames are selected from the egress queue for transmission according the credit

Ethernet frames are selected from the egress queue for transmission according the enhanced

<span id="page-122-2"></span>Ethernet frames are selected from the egress queue for transmission in an unshaped manner. Please note: IEEE802.1Q uses the term "strict priority". Term "UNSHAPED" is used to avoid confusion with strict priority in context of EthCtrl

**Tags:** atp.Status=draft

based shaping algorithm. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

ConfigScheduler. **Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

123 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

dependency: If EthCtrlConfigSwBufferHandling is set to TRUE, then EthCtrlConfig EgressQueueTransmissionSelectionAlgorithm shall be set to ETH\_TRANSMISSION\_

transmission selection algorithm.

<span id="page-122-0"></span>**10.2.6.3 EthCtrlConfigEgressQueueTransmissionSelection - DRAFT**

**Description** Represents the transmission selection of a queue at the egress side.

**Description** Represents the transmission selection of a queue at the egress side.

<span id="page-122-1"></span>**Tags:** atp.Status=draft

**Parameter Name** EthCtrlConfigEgressQueueTransmissionSelectionAlgorithm

**Tags:** atp.Status=draft

ETH\_TRANSMISSION\_ SELECTION\_ATS

ETH\_TRANSMISSION\_ SELECTION\_CBS

ETH\_TRANSMISSION\_ SELECTION\_ETS

ETH\_TRANSMISSION\_ SELECTION\_UNSHAPED

**Default value** [ETH\\_TRANSMISSION\\_SELECTION\\_UNSHAPED](#page-122-2)

SELECTION\_CBS.

**Parent Container** [EthCtrlConfigEgressQueueTransmissionSelection](#page-122-1)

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

**Parent Container** [EthCtrlConfigEgressQueue](#page-120-1)

transmission selection algorithm for an queue at the egress side. This configuration is used if the EthCtrlConfigEgressQueue

0..1 Represents the configuration of a credit based shaper

This configuration is used if the EthCtrlConfigEgressQueueTransmissionSelection

Note: this parameter maps to IEEE802.1Q parameter "ieee8021FqtssAdminIdleSlope

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-123-1"></span>**Tags:** atp.Status=draft

<span id="page-123-0"></span>**10.2.6.4 EthCtrlConfigEgressQueueTransmissionSelectionCBSConfig - DRAFT**

**Description** Represents the configuration of a credit based shaper transmission selection algorithm

Ms" and "ieee8021FqtssAdminIdleSlopeLs".

5

124 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

Algorithm is set to ETH\_TRANSMISSION\_SELECTION\_CBS.

**Container Name** EthCtrlConfigEgressQueueTransmissionSelectionCBSConfig

**Tags:** atp.Status=draft

**Parameter Name** EthCtrlConfigEgressQueueCreditBasedShaperIdleSlope **Parent Container** [EthCtrlConfigEgressQueueTransmissionSelectionCBSConfig](#page-123-1) **Description** Defines the increase of credit in bits per second for the AVB shaper.

**Tags:** atp.Status=draft

**Parameter Name** EthCtrlConfigEgressQueueCreditBasedShaperMaxCredit **Parent Container** [EthCtrlConfigEgressQueueTransmissionSelectionCBSConfig](#page-123-1)

for an queue at the egress side.

**Parent Container** [EthCtrlConfigEgressQueueTransmissionSelection](#page-122-1)

TransmissionSelectionAlgorithm is set to ETH\_ TRANSMISSION\_SELECTION\_CBS.

**Included Containers**

[EthCtrlConfigEgressQueue](#page-123-1) [TransmissionSelectionCBSConfig](#page-123-1)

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

125 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Tags:** atp.Status=draft

**Parameter Name** EthCtrlConfigEgressQueueCreditBasedShaperMinCredit **Parent Container** [EthCtrlConfigEgressQueueTransmissionSelectionCBSConfig](#page-123-1)

**Tags:** atp.Status=draft

**Parameter Name** EthCtrlConfigEgressQueueCreditBasedShaperSendSlope **Parent Container** [EthCtrlConfigEgressQueueTransmissionSelectionCBSConfig](#page-123-1)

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

max = 18446744073709551615 lowerMultiplicity = 0 upperMultiplicity = 1

max = 18446744073709551615

min = 0

+literal

+literal

+literal

+literal

**Figure 10.6: Overview EthCtrlConfigEgressQueue configuration - DRAFT**

126 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

min = 0

+parameter

+parameter

+parameter

+parameter

min = 0

min = 0

+parameter

+parameter

EthCtrlConfigEgressQueueBufLenByte: EcucIntegerParamDef

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 8

min = 0 max = 65535

4

**Link time** –

**Post-build time** –

EthCtrlConfigEgressQueueIdx: EcucIntegerParamDef

EthCtrlConfigEgressQueueBufTotal: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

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

<span id="page-126-3"></span><span id="page-126-2"></span>1..\* Defines an ordered list of predecessors for this scheduler.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Type** Choice reference to [ [EthCtrlConfigEgressFifo,](#page-118-1) [EthCtrlConfigEgressQueue,](#page-120-1) [EthCtrl](#page-126-2) [ConfigScheduler,](#page-126-2) [EthCtrlConfigShaper](#page-127-1) ]

**Link time** –

**Post-build time** –

5

127 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Pre-compile time** X All Variants

<span id="page-126-0"></span>**10.2.6.5 EthCtrlConfigScheduler**

**Configuration Parameters**

**Included Containers**

[EthCtrlConfigScheduler](#page-126-3)

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00056]**

**Parameter Name** EthCtrlConfigSchedulerPredecessorRef **Parent Container** [EthCtrlConfigSchedulerPredecessor](#page-126-3)

**Description** Choice reference to the scheduler predecessor.

**Value Configuration Class**

[Predecessor](#page-126-3)

**SWS Item [ECUC\_Eth\_00053] Container Name** EthCtrlConfigScheduler **Parent Container** [EthCtrlConfigEgress](#page-116-1)

**Description** Represents a Scheduler on the egress side.

**Container Name Multiplicity Scope / Dependency**

<span id="page-126-1"></span>**10.2.6.6 EthCtrlConfigSchedulerPredecessor**

**Container Name** EthCtrlConfigSchedulerPredecessor

**Parameter Name** EthCtrlConfigSchedulerPredecessorOrder **Parent Container** [EthCtrlConfigSchedulerPredecessor](#page-126-3)

**Description** Defines the order of the scheduler predecessors.

**Description** Defines an ordered list of predecessors for this scheduler.

**SWS Item [ECUC\_Eth\_00054]**

**SWS Item [ECUC\_Eth\_00055]**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parent Container** [EthCtrlConfigScheduler](#page-126-2)

4

**Scope / Dependency** scope: local

<span id="page-127-0"></span>**10.2.6.7 EthCtrlConfigShaper**

**SWS Item [ECUC\_Eth\_00057]** (Obsolete)

**SWS Item [ECUC\_Eth\_00058]** (Obsolete) **Parameter Name** EthCtrlConfigShaperIdleSlope

**Description** Represents a Shaper an the egress side.

<span id="page-127-1"></span>**Tags:** atp.Status=obsolete

**Description** Defines the increase of credit in bits per second for the AVB shaper. **Tags:** atp.Status=obsolete

**Description** Maximum amount of credits that can be accumulated for a queue. **Tags:** atp.Status=obsolete

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

128 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Container Name** EthCtrlConfigShaper **Parent Container** [EthCtrlConfigEgress](#page-116-1)

**Parent Container** [EthCtrlConfigShaper](#page-127-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00069]** (Obsolete) **Parameter Name** EthCtrlConfigShaperMaxCredit

**Parent Container** [EthCtrlConfigShaper](#page-127-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**SWS Item [ECUC\_Eth\_00070]** (Obsolete) **Parameter Name** EthCtrlConfigShaperMinCredit

**Description** Minimum amount of credits in bytes that can be accumulated for a queue.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

<span id="page-128-1"></span>**Tags:** atp.Status=obsolete

**Tags:** atp.Status=draft

5

129 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Link time** –

**Post-build time** –

**Tags:** atp.Status=obsolete

**Parent Container** [EthCtrlConfigShaper](#page-127-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-128-0"></span>**10.2.7 EthCtrlConfigIngress**

**SWS Item [ECUC\_Eth\_00040] Container Name** EthCtrlConfigIngress **Parent Container** [EthCtrlConfig](#page-102-3)

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00059]** (Obsolete)

**Parent Container** [EthCtrlConfigShaper](#page-127-1)

**Parameter Name** EthCtrlConfigShaperPredecessorFifoRef

**Type** Reference to [EthCtrlConfigEgressFifo](#page-118-1)

**Description** Reference to the fifo which is the predecessor for this shaper. **Tags:** atp.Status=obsolete

**Description** Configuration of one Ethernet controler ingress behavior.

[EthCtrlConfigIngressFifo](#page-131-1) 0..\* Represents a Fifo at the ingress side.

[EthCtrlConfigIngressQueue](#page-133-1) 0..\* Represents a queue at the ingress side.

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

4

**Description** Defines the sorting priority of Ethernet frame attributes (priority, MacDstAddr, VlanId).

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

130 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

CtrlConfigIngressQueueSortingType.

**Link time** –

**Post-build time** –

0..1 Defines the sorting priority of Ethernet frame attributes (priority,

If an Ethernet frame is received and several ingress queues of the same EthCtrl have different EthCtrlConfigIngressQueueSortingTypes configured, then the Ethernet frames shall be sorted regarding the EthCtrlConfigIngressQueueSortingType set to the highest

If no matching queue was found, proceed in decending order with the next sorting Eth

If Ethernet frame could not be sorted in any ingress queue, then drop this Ethernet

If an Ethernet frame is received and several ingress queues of the same EthCtrl have different EthCtrlConfigIngressQueue SortingTypes configured, then the Ethernet frames shall be sorted regarding the EthCtrlConfigIngressQueueSortingType set

If no matching queue was found, proceed in decending order with the next sorting EthCtrlConfigIngressQueueSortingType. If Ethernet frame could not be sorted in any ingress queue, then

MacDstAddr, VlanId).

to the highest priority.

<span id="page-129-0"></span>drop this Ethernet frame. **Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

**Container Name** EthCtrlConfigIngressQueueSortingPriority

priority.

frame.

**Tags:** atp.Status=draft

**Included Containers**

[Priority](#page-129-0)

[EthCtrlConfigIngressQueueSorting](#page-129-0)

**SWS Item [ECUC\_Eth\_00132]**

**Parent Container** [EthCtrlConfigIngress](#page-128-1)

**SWS Item [ECUC\_Eth\_00124]**

**Type** EcucIntegerParamDef

**Parameter Name** SortingPriorityEtherTypeAssignment **Parent Container** [EthCtrlConfigIngressQueueSortingPriority](#page-129-0)

**Description** Defines the sorting priority for EtherType assignment.

<span id="page-129-1"></span>0 has the highest priority. **Tags:** atp.Status=draft

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 3 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Configuration Parameters**

**SWS Item [ECUC\_Eth\_00123]**

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 3 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 3 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 3 **Default value** – **Post-Build Variant Value** true

**SWS Item [ECUC\_Eth\_00121]**

**Type** EcucIntegerParamDef

**Parameter Name** SortingPriorityVlanPriorityAssignment **Parent Container** [EthCtrlConfigIngressQueueSortingPriority](#page-129-0)

**Description** Defines the sorting priority for VLAN priority assignment. 0 has the highest priority. **Tags:** atp.Status=draft

**SWS Item [ECUC\_Eth\_00122]**

**Type** EcucIntegerParamDef

**Parameter Name** SortingPriorityVlanIdAssignment

**Parent Container** [EthCtrlConfigIngressQueueSortingPriority](#page-129-0)

**Description** Defines the sorting priority for VLAN ID assignment.

<span id="page-130-0"></span>0 has the highest priority. **Tags:** atp.Status=draft

**Parameter Name** SortingPriorityMacDestinationAssignment **Parent Container** [EthCtrlConfigIngressQueueSortingPriority](#page-129-0)

**Description** Defines the sorting priority for MAC destination assignment. 0 has the highest priority. **Tags:** atp.Status=draft

> **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

131 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Scope / Dependency** scope: local

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Range** 0 .. 65535

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00044]** (Obsolete) **Parameter Name** EthCtrlConfigIngressFifoBufTotal

**Parent Container** [EthCtrlConfigIngressFifo](#page-131-1) **Description** Fifo buffer count.

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Configuration Parameters**

<span id="page-131-0"></span>**10.2.7.1 EthCtrlConfigIngressFifo - OBSOLETE**

**Description** Represents a Fifo at the ingress side.

<span id="page-131-1"></span>**Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

132 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**SWS Item [ECUC\_Eth\_00041]** (Obsolete) **Container Name** EthCtrlConfigIngressFifo **Parent Container** [EthCtrlConfigIngress](#page-128-1)

**SWS Item [ECUC\_Eth\_00045]** (Obsolete) **Parameter Name** EthCtrlConfigIngressFifoBufLenByte

**Parent Container** [EthCtrlConfigIngressFifo](#page-131-1) **Description** Length of Fifo elements in bytes.

**Type** EcucIntegerParamDef

**No Included Containers**

4

**Tags:** atp.Status=obsolete

withAuto = true

**Tags:** atp.Status=obsolete

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Scope / Dependency** scope: local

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

**Parent Container** [EthCtrlConfigIngressFifo](#page-131-1)

**Type** EcucIntegerParamDef

**Parameter Name** EthCtrlConfigIngressFifoPriorityAssignment

**Description** Message ingress prority assignment.

**SWS Item [ECUC\_Eth\_00043]** (Obsolete) **Parameter Name** EthCtrlConfigIngressFifoIdx **Parent Container** [EthCtrlConfigIngressFifo](#page-131-1) **Description** Ingress Fifo index.

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

133 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

EthCtrlConfigIngressFifoPriorityAssignment: EcucIntegerParamDef

EthCtrlConfigIngressFifoIdx: EcucIntegerParamDef

EthCtrlConfigIngressFifoBufLenByte: EcucIntegerParamDef

EthCtrlConfigIngressFifoBufTotal: EcucIntegerParamDef

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65535

min = 0 max = 65535

min = 0 max = 255 withAuto = true symbolicNameValue = true

+parameter

+parameter

+parameter

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Figure 10.7: Overview EthCtrlConfigIngress configuration - OBSOLETE**

The following parameter are introduced in [EthCtrlConfigIngressQueue](#page-133-1) [EthCtrlConfigIngressQueueOverwriteEnabled](#page-135-0) [EthCtrlEnableIn-](#page-135-1)

+parameter

EthCtrlConfigIngress: EcucParamConfContainerDef

[gressQueueInterrupt](#page-135-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Range** 0 .. 65535

**Multiplicity Configuration Class**

**Configuration Parameters**

+subContainer

<span id="page-133-0"></span>**10.2.7.2 EthCtrlConfigIngressQueue - DRAFT**

**Description** Represents a queue at the ingress side.

**Parameter Name** EthCtrlConfigIngressQueueBufLenByte

**Description** Defines the length of one queue element in bytes.

**Tags:** atp.Status=draft

5

134 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-133-1"></span>**Tags:** atp.Status=draft

**SWS Item [ECUC\_Eth\_00095] Container Name** EthCtrlConfigIngressQueue **Parent Container** [EthCtrlConfigIngress](#page-128-1)

**SWS Item [ECUC\_Eth\_00099]**

**Type** EcucIntegerParamDef

**Parent Container** [EthCtrlConfigIngressQueue](#page-133-1)

EthCtrlConfigIngressFifo: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

4

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item [ECUC\_Eth\_00096]**

**Parameter Name** EthCtrlConfigIngressQueueIdx **Parent Container** [EthCtrlConfigIngressQueue](#page-133-1) **Description** Defines the queue index.

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00134]**

**Parent Container** [EthCtrlConfigIngressQueue](#page-133-1)

**Type** EcucFunctionNameDef

**Parameter Name** EthCtrlConfigIngressQueueHandlerFunction

**Description** Specifies ingress queue handler function.

<span id="page-134-0"></span>**Tags:** atp.Status=draft

**SWS Item [ECUC\_Eth\_00098]**

**Type** EcucIntegerParamDef

**Parameter Name** EthCtrlConfigIngressQueueBufTotal

**Description** Defines the count of queue elements for one queue.

**Tags:** atp.Status=draft

**Parent Container** [EthCtrlConfigIngressQueue](#page-133-1)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

5

135 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

4

**Description** Defines the handling if all ingress queue elements are occupied and the Ethernet

controller needs to enqueue a further Ethernet frame.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

EnableRxInterrupt has to be set to FALSE.

136 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Link time** –

**Post-build time** –

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

FALSE: Overwrite of the eldest available (i.e. not locked by a reception process) ingress queue element disabled. Enqueueing of further Ethernet frames is rejected. TRUE: Overwrite of the eldest available (i.e. not locked by an repetion process) ingress

<span id="page-135-1"></span>Please note: This would enable an interrupt for this specific ingress queue upon reception of an Ethernet frame. Some ingress queue may be handled interrupt mode and some in polling mode. Therefore the global parameter EthCtrlEnableRxInterrupt, where all ingress queues are handled in interrupt mode, need to be set to FALSE.

dependency: If EthCtrlEnableIngressQueueInterrupt is set to TRUE, then EthCtrl

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00129]**

**Parent Container** [EthCtrlConfigIngressQueue](#page-133-1)

**Type** EcucBooleanParamDef

**Parameter Name** EthCtrlEnableIngressQueueInterrupt

**Description** Enables / Disables receive interrupt of this specific queue.

**Tags:** atp.Status=draft

**SWS Item [ECUC\_Eth\_00133]**

**Parent Container** [EthCtrlConfigIngressQueue](#page-133-1)

**Type** EcucBooleanParamDef

<span id="page-135-0"></span>withAuto = true

queue element enabled. **Tags:** atp.Status=draft

**Parameter Name** EthCtrlConfigIngressQueueOverwriteEnabled

**Value Configuration Class**

0..1 Defines one out of 4 possible sorting criteria for this ingress

queue.

<span id="page-136-0"></span>**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Included Containers**

[Type](#page-136-0)

[EthCtrlConfigIngressQueueSorting](#page-136-0)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Length** 17-17

**SWS Item [ECUC\_Eth\_00127]**

**Type** EcucStringParamDef

**Regular Expression** ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Eth\_00131]**

**SWS Item [ECUC\_Eth\_00128]**

**Type** EcucIntegerParamDef

**Parent Container** [EthCtrlConfigIngressQueue](#page-133-1)

**Container Name Multiplicity Scope / Dependency**

**Container Name** EthCtrlConfigIngressQueueSortingType

**Parameter Name** EthCtrlIngressQueueSortingEtherTypeAssignment

<span id="page-136-2"></span>**Tags:** atp.Status=draft

**Parent Container** [EthCtrlConfigIngressQueueSortingType](#page-136-0)

**Description** Defines one out of 4 possible sorting criteria for this ingress queue. **Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

**Description** Defines that the EtherType shall be used to assign frames to this ingress queue.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Defines that the Destination MAC Address shall be used to assign frames to this

<span id="page-136-1"></span>5

137 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Parameter Name** EthCtrlIngressQueueSortingMacDestinationAssignment

ingress queue. **Tags:** atp.Status=draft

**Parent Container** [EthCtrlConfigIngressQueueSortingType](#page-136-0)

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Defines that the VLAN ID shall be used to assign frames to this ingress queue.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Defines that the VLAN priority shall be used to assign frames to this ingress queue.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

138 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Parameter Name** EthCtrlIngressQueueSortingVlanPriorityAssignment

<span id="page-137-1"></span>**Tags:** atp.Status=draft

**Parent Container** [EthCtrlConfigIngressQueueSortingType](#page-136-0)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..8

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00125]**

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_Eth\_00126]**

**Type** EcucIntegerParamDef

**Parameter Name** EthCtrlIngressQueueSortingVlanIdAssignment **Parent Container** [EthCtrlConfigIngressQueueSortingType](#page-136-0)

<span id="page-137-0"></span>**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

4

139 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Scope / Dependency** scope: local

**No Included Containers**

EthCtrlIngressQueueSortingVlanPriorityAssignment: EcucIntegerParamDef

EthCtrlIngressQueueSortingEtherTypeAssignment: EcucIntegerParamDef

EthCtrlIngressQueueSortingVlanIdAssignment: EcucIntegerParamDef

regularExpression = ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

EthCtrlIngressQueueSortingMacDestinationAssignment: EcucStringParamDef

> min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 8

> min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

> min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

minLength = 17 maxLength = 17 lowerMultiplicity = 0 upperMultiplicity = 1

EthCtrlConfigIngressQueueIdx: EcucIntegerParamDef

EthCtrlConfigIngressQueueBufLenByte: EcucIntegerParamDef

EthCtrlEnableIngressQueueInterrupt: EcucBooleanParamDef EthCtrlConfigIngressQueueOverwriteEnabled: EcucBooleanParamDef

EthCtrlConfigIngressQueueHandlerFunction: EcucFunctionNameDef

EthCtrlConfigIngressQueueBufTotal: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

min = 0 max = 65535

defaultValue = false

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

min = 0 max = 65535

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

EthCtrlConfigIngress: EcucParamConfContainerDef

EthCtrlConfigIngressQueueSortingPriority: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

EthCtrlConfigIngressQueue: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

EthCtrlConfigIngressQueueSortingType: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

SortingPriorityMacDestinationAssignment: EcucIntegerParamDef

> SortingPriorityVlanIdAssignment: EcucIntegerParamDef

SortingPriorityVlanPriorityAssignment: EcucIntegerParamDef

SortingPriorityEtherTypeAssignment: EcucIntegerParamDef

**Figure 10.8: Overview EthCtrlConfigIngress configuration - DRAFT**

140 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

min = 0 max = 3

min = 0 max = 3

min = 0 max = 3

min = 0 max = 3

+parameter

+parameter

+parameter

+parameter

<span id="page-140-0"></span>**10.2.8 EthCtrlConfigSpiConfiguration**

**SWS Item [ECUC\_Eth\_00074]**

**SWS Item [ECUC\_Eth\_00079]**

**Type** EcucIntegerParamDef

**Parameter Name** EthCtrlConfigSpiChunkPayloadSize **Parent Container** [EthCtrlConfigSpiConfiguration](#page-140-1)

**Parent Container** [EthCtrlConfig](#page-102-3)

**Post-Build Variant Multiplicity** false

**Multiplicity** 1

**Value Configuration Class**

**Range** 8 .. 64 **Default value** 64 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**SWS Item [ECUC\_Eth\_00075]**

**Type** EcucIntegerParamDef

**Parameter Name** EthCtrlConfigSpiCommRetries **Parent Container** [EthCtrlConfigSpiConfiguration](#page-140-1)

**Configuration Parameters**

**Container Name** EthCtrlConfigSpiConfiguration

**Description** SPI Interface configuration of one Ethernet controller (MACPHY use). Configured only if EthCtrlEnableSpiInterface is set to TRUE.

**Description** Configures the size of the payload chunks which will be transferred over the SPI

**Description** Indicates the maximum number of communication retries in case of a failed SPI

expected to succeed at first try).

**Tags:** atp.Status=draft

interface. Note: The chunk is the basic element for data transaction over the SPI which can be a section of an Ethernet frame or management command. The configured value

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

communication (applies both to timed out communication and to errors/NACK in the response data). If configured value is '0', no retry is allowed (communication is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

141 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-140-1"></span>**Tags:** atp.Status=draft

has to be a multiple of 8. **Tags:** atp.Status=draft

to TRUE.

4

**Description** Indicates the maximum time allowed to the Ethernet controller for replying (either

**Pre-compile time** –

**Description** Enables the control data protection. When set, all control data written to and read from

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

142 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Tags:** atp.Status=draft

communication is executed at the best of the SPI HW capacity.

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set to TRUE. This parameter exists only if at least one SPI Sequence is referenced.

the MACPHY will be transferred with its complement for detection of bit errors as defined in OA TC6 [26]. FALSE: Control data read/write protection is disabled (unprotected). TRUE: Control data read/write rotection is enabled (protected).

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set to TRUE. This parameter exists only if at least one SPI Sequence is referenced.

positively or negatively) to a SPI command. Timeout is configured in seconds. Timeout value of '0' means that no specific timeout is to be used by Ethernet controller and the

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. 0.1] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00085]**

**Parameter Name** EthCtrlConfigSpiEnableRxCSAlign **Parent Container** [EthCtrlConfigSpiConfiguration](#page-140-1)

**SWS Item [ECUC\_Eth\_00081]**

**Type** EcucBooleanParamDef

**Parent Container** [EthCtrlConfigSpiConfiguration](#page-140-1)

**Parameter Name** EthCtrlConfigSpiEnableControlDataProtection

to TRUE

**Tags:** atp.Status=draft

**SWS Item [ECUC\_Eth\_00076]**

**Type** EcucFloatParamDef

**Parameter Name** EthCtrlConfigSpiCommTimeout **Parent Container** [EthCtrlConfigSpiConfiguration](#page-140-1)

4 **Description** Configures the CSn Align Receive frame. TRUE: all received Ethernet frames data

**Description** When supported by the HW, enables the cut through mode of frame from the network

**Description** Configures the zero-align receive frame. TRUE: all received Ethernet frames data shall

5

143 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

transaction when this bit is clear.

**Tags:** atp.Status=draft

to TRUE

to the SPI host. **Tags:** atp.Status=draft

to TRUE

**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**Parameter Name** EthCtrlConfigSpiEnableRxZeroAlign **Parent Container** [EthCtrlConfigSpiConfiguration](#page-140-1)

**Parameter Name** EthCtrlConfigSpiEnableRxCutThrough

**Parent Container** [EthCtrlConfigSpiConfiguration](#page-140-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** true

**SWS Item [ECUC\_Eth\_00084]**

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00082]**

**Type** EcucBooleanParamDef

**Type** EcucBooleanParamDef

shall start at the beginning of the first receive data chunk payload following CSn assertion FALSE: received frames may begin within any receive data chunk of the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

be aligned to start at the beginning of any receive data chunk payload. FALSE: Received frames may begin anywhere within the receive data chunk payload.

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

4

**Description** When supported by the HW, enables the transmit data sequence monitoring. FALSE:

**Description** Configures the CSn Align Receive frame. TRUE: all received Ethernet frames data

transaction when this bit is clear.

**Tags:** atp.Status=draft

sequence bit monitoring enabled.

**Tags:** atp.Status=draft

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00086]**

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00080]**

**Type** EcucBooleanParamDef

**Parent Container** [EthCtrlConfigSpiConfiguration](#page-140-1)

to TRUE

to TRUE

**Parameter Name** EthCtrlConfigSpiEnableTxChecksum **Parent Container** [EthCtrlConfigSpiConfiguration](#page-140-1)

**Parameter Name** EthCtrlConfigSpiEnableTransmitDataHdrSequence

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

transmit data header sequence bit monitoring disabled. TRUE: transmit data header

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

shall start at the beginning of the first receive data chunk payload following CSn assertion FALSE: received frames may begin within any receive data chunk of the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

144 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

4

**Description** When supported by the HW, enables the cut through mode of frame from SPI host to

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** When timestamp supported by the HW, selects size and format of the timestamps. FALSE: 32-bits timestamps TRUE: 64-bit timestamps

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

145 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00087]**

**Type** EcucBooleanParamDef

**Parameter Name** EthCtrlConfigSpiSelectTimeStamp **Parent Container** [EthCtrlConfigSpiConfiguration](#page-140-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00089]**

**Type** EcucBooleanParamDef

to TRUE

the network.

to TRUE

to TRUE

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Parameter Name** EthCtrlConfigSpiEnableTxCutThrough

**Parent Container** [EthCtrlConfigSpiConfiguration](#page-140-1)

**SWS Item [ECUC\_Eth\_00083]**

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

**Configuration Parameters**

**Range** 0 .. 3 **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00077] Container Name** EthCtrlConfigSpiSequence **Parent Container** [EthCtrlConfigSpiConfiguration](#page-140-1)

**SWS Item [ECUC\_Eth\_00078]**

**Parent Container** [EthCtrlConfigSpiSequence](#page-145-0)

**Parameter Name** EthCtrlConfigSpiAccessSynchronous

**Parameter Name** EthCtrlConfigSpiTransmitCreditThreshold

to TRUE.

**Container Name Multiplicity Scope / Dependency**

**Description** Configures the minimum of available transmit credit before the writing IRQn is

credits 2 = 8 credits 3 = 16 credits

**Tags:** atp.Status=draft

asserted. As per OA TC6, this information is notified by the TXC field. 0 = 1 credit 1 = 4

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

SPI sequence. One SPI sequence used by Ethernet controller driver is in exclusive use for it. No other driver is allowed to access this sequence. Ethernet controller driver may use one sequence to access n Ethernet controller hardwares chips of the same type or n sequences are used to access one single Ethernet controller hardware chip. If a Ethernet controller hardware has no SPI interface, there is no instance of this

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

[EthCtrlConfigSpiSequence](#page-145-0) 0..\* Container gives Ethernet controller driver information about one

container.

**Description** Container gives Ethernet controller driver information about one SPI sequence. One

**Tags:** atp.Status=draft

asynchronous. **Tags:** atp.Status=draft

**Description** This parameter is used to define whether the access to the Spi sequence is

5

146 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-145-0"></span>**Tags:** atp.Status=draft

SPI sequence used by Ethernet controller driver is in exclusive use for it. No other driver is allowed to access this sequence. Ethernet controller driver may use one sequence to access n Ethernet controller hardwares chips of the same type or n sequences are used to access one single Ethernet controller hardware chip. If a Ethernet controller hardware has no SPI interface, there is no instance of this container.

synchronous or asynchronous. true: SPI access is synchronous. false: SPI access is

**Parent Container** [EthCtrlConfigSpiConfiguration](#page-140-1)

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Container for the references to DemEventParameter elements which shall be invoked

147 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

vendor-specific error references.

<span id="page-146-1"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

dependency: SpiSequence

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-146-0"></span>**10.2.9 EthDemEventParameterRefs**

**SWS Item [ECUC\_Eth\_00016]**

**Parent Container** [EthCtrlConfig](#page-102-3)

**Container Name** EthDemEventParameterRefs

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**SWS Item [ECUC\_Eth\_00088]**

**Parameter Name** EthCtrlConfigSpiSequenceName **Parent Container** [EthCtrlConfigSpiSequence](#page-145-0)

to TRUE

**Description** Reference to a Spi sequence configuration container. **Tags:** atp.Status=draft

**Type** Symbolic name reference to SpiSequence

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_Eth\_00017] Parameter Name** ETH\_E\_ACCESS

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**SWS Item [ECUC\_Eth\_00023] Parameter Name** ETH\_E\_CRC

**Parent Container** [EthDemEventParameterRefs](#page-146-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00026] Parameter Name** ETH\_E\_ALIGNMENT **Parent Container** [EthDemEventParameterRefs](#page-146-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [EthDemEventParameterRefs](#page-146-1)

**Description** Reference to the DemEventParameter which shall be issued when the error "Controller

**Description** Reference to the DemEventParameter which shall be issued when the error "Alignment

**Description** Reference to the DemEventParameter which shall be issued when the error "CRC

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

148 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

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

access failed" has occured.

**Type** Symbolic name reference to DemEventParameter

Error" has occured.

**Type** Symbolic name reference to DemEventParameter

4

**Description** Reference to the DemEventParameter which shall be issued when the error "Late

**Description** Reference to the DemEventParameter which shall be issued when the error "Multiple

**Description** Reference to the DemEventParameter which shall be issued when the error "Oversized

5

149 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

Collisions" has occured.

Frame" has occured.

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**Type** Symbolic name reference to DemEventParameter

**Type** Symbolic name reference to DemEventParameter

Collisions" has occured.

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

**SWS Item [ECUC\_Eth\_00025] Parameter Name** ETH\_E\_OVERSIZEFRAME **Parent Container** [EthDemEventParameterRefs](#page-146-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00028]**

**Parameter Name** ETH\_E\_MULTIPLECOLLISION **Parent Container** [EthDemEventParameterRefs](#page-146-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00029] Parameter Name** ETH\_E\_LATECOLLISION **Parent Container** [EthDemEventParameterRefs](#page-146-1)

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

4

**Description** Reference to the DemEventParameter which shall be issued when the error "receive

**Description** Reference to the DemEventParameter which shall be issued when the error "Single

**Description** Reference to the DemEventParameter which shall be issued when the error "Undersized Frame" has occured.

5

150 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

Collisions" has occured.

**Type** Symbolic name reference to DemEventParameter

**Type** Symbolic name reference to DemEventParameter

frames lost" has occured.

**Type** Symbolic name reference to DemEventParameter

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true

**SWS Item [ECUC\_Eth\_00024]**

**Parameter Name** ETH\_E\_UNDERSIZEFRAME **Parent Container** [EthDemEventParameterRefs](#page-146-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00027]**

**Parameter Name** ETH\_E\_SINGLECOLLISION **Parent Container** [EthDemEventParameterRefs](#page-146-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00021]**

**Parameter Name** ETH\_E\_RX\_FRAMES\_LOST **Parent Container** [EthDemEventParameterRefs](#page-146-1)

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00001]**

**SWS Item [ECUC\_Eth\_00003] Parameter Name** EthDevErrorDetect **Parent Container** [EthGeneral](#page-150-3)

**Type** EcucBooleanParamDef

**Description** General configuration of Ethernet Driver module

**Description** Switches the development error detection and notification on or off.

<span id="page-150-3"></span><span id="page-150-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

<span id="page-150-2"></span>**Post-build time** –

**Link time** –

**Post-build time** –

5

151 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Container Name** EthGeneral **Parent Container** [Eth](#page-101-5)

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

<span id="page-150-0"></span>**10.2.10 EthGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthGeneral](#page-150-3)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00035] Parameter Name** EthGetCounterValuesApi

**Type** EcucBooleanParamDef

**Description** Enables / Disables Eth\_GetCounterValues API.

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

<span id="page-151-2"></span>**Post-build time** –

**Link time** –

<span id="page-151-1"></span>**Post-build time** –

**Link time** –

<span id="page-151-3"></span>**Post-build time** –

**Description** Enables/Disables the GlobalTime APIs used amongst others by Global Time Synchronization over Ethernet.

<span id="page-151-0"></span>5

152 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthGeneral](#page-150-3)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00060] Parameter Name** EthGetTxStatsApi **Parent Container** [EthGeneral](#page-150-3)

**Type** EcucBooleanParamDef

**Description** Enables/Disables Eth\_GetTxStats API.

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthGeneral](#page-150-3)

**Multiplicity** 1

**SWS Item [ECUC\_Eth\_00037] Parameter Name** EthGlobalTimeSupport

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**SWS Item [ECUC\_Eth\_00061]**

**Type** EcucBooleanParamDef

**Parameter Name** EthGetTxErrorCounterValuesApi

**Description** Enables/Disables Eth\_GetTxErrorCounterValues API.

**SWS Item [ECUC\_Eth\_00072] Parameter Name** EthGetRxStatsApi **Parent Container** [EthGeneral](#page-150-3)

**Type** EcucBooleanParamDef

**Description** Enables/Disables Eth\_GetRxStats API.

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Specifies the period of main function Eth\_MainFunction in seconds. Ethernet driver

**Link time** –

**Post-build time** –

5

153 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

does not require this information but the BSW scheduler.

**Pre-compile time** X All Variants

have the Id 0.

**Description** Specifies the InstanceId of this module instance. If only one instance is present it shall

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthIndex **Parent Container** [EthGeneral](#page-150-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthGeneral](#page-150-3)

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthGeneral](#page-150-3)

**Multiplicity** 1

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** false

**SWS Item [ECUC\_Eth\_00002] Parameter Name** EthMaxCtrlsSupported

**Type** EcucIntegerParamDef

**Description** Limits the total number of supported controllers.

**Value Configuration Class Pre-compile time** X All Variants

**Multiplicity** 1

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00022] Parameter Name** EthMainFunctionPeriod

**Type** EcucFloatParamDef

**SWS Item [ECUC\_Eth\_00018]**

**Type** EcucIntegerParamDef

**Value Configuration Class**

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

154 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

in each of the partitions.

**Description** Maps the Ethernet driver to zero or multiple ECUC partitions to make the modules API

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

available in this partition. The Ethernet driver will operate as an independent instance

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00064] Parameter Name** EthEcucPartitionRef **Parent Container** [EthGeneral](#page-150-3)

**Type** Reference to EcucPartition

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00004] Parameter Name** EthVersionInfoApi **Parent Container** [EthGeneral](#page-150-3)

**Type** EcucBooleanParamDef

**Description** Enables / Disables version info API

**Value Configuration Class**

**SWS Item [ECUC\_Eth\_00107] Parameter Name** EthPhcSupport **Parent Container** [EthGeneral](#page-150-3)

**Type** EcucBooleanParamDef

**Description** Enables/Disables the PTP HW Clock (PHC).

<span id="page-153-0"></span>**Tags:** atp.Status=draft

**Included Containers**

**Container Name Multiplicity Scope / Dependency**

[EthCtrlOffloading](#page-156-1) 1 Configuration of hardware offloading features.

**[SWS\_Eth\_00259]** dThe module will operate as an independent instance in each of

155 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

the partitions, means the called API will only target the partition it is called in.c*()*

EthMaxCtrlsSupported: EcucIntegerParamDef

EcucBooleanParamDef

EthPhcSupport: EcucBooleanParamDef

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

min = 0 max = INF

+parameter

+parameter

+parameter

+subContainer

+reference

+parameter

+module

+parameter

EthCtrlOffloading: EcucParamConfContainerDef

> EthEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.9: Overview Eth general configuration**

156 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

EthGetTxStatsApi: EcucBooleanParamDef defaultValue = false

EthGetRxStatsApi: EcucBooleanParamDef defaultValue = false

Eth: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

EthGeneral: EcucParamConfContainerDef

+container

<span id="page-156-0"></span>**10.2.10.1 EthCtrlOffloading**

**Configuration Parameters**

**SWS Item [ECUC\_Eth\_00030] Container Name** EthCtrlOffloading **Parent Container** [EthGeneral](#page-150-3)

**SWS Item [ECUC\_Eth\_00032]**

**Type** EcucBooleanParamDef

**Parent Container** [EthCtrlOffloading](#page-156-1)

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

**Parent Container** [EthCtrlOffloading](#page-156-1)

**Parameter Name** EthCtrlEnableOffloadChecksumTCP

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Eth\_00031]**

**Type** EcucBooleanParamDef

**Parent Container** [EthCtrlOffloading](#page-156-1)

**Parameter Name** EthCtrlEnableOffloadChecksumIPv4

**Value Configuration Class**

**Description** Configuration of hardware offloading features.

**Description** Enables / Disables hardware offloading for ICMP checksums.

**Description** Enables / Disables hardware offloading for IPv4 checksums.

**Description** Enables / Disables hardware offloading for TCP checksums.

<span id="page-156-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

157 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Parameter Name** EthCtrlEnableOffloadChecksumICMP

**SWS Item [ECUC\_Eth\_00034]**

**Type** EcucBooleanParamDef

**Parent Container** [EthCtrlOffloading](#page-156-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-157-0"></span>**10.3 Published Information**

**Value Configuration Class**

**No Included Containers**

**Parameter Name** EthCtrlEnableOffloadChecksumUDP

**Description** Enables / Disables hardware offloading for UDP checksums.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral [\[3\]](#page-12-4).

158 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-158-0"></span>**A Not applicable requirements**

159 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

No items.

<span id="page-159-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

[91024\]](#page-99-2)

[\[SWS\\_Eth\\_91014\]](#page-49-5)

**AUTOSAR Release R23-11**

<span id="page-159-2"></span>**B.1.1 Added Specification Items in R23-11**

<span id="page-159-3"></span>**B.1.2 Changed Specification Items in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-159-1"></span>**B.1 Traceable item history of this document according to**

[\[SWS\\_Eth\\_00313\]](#page-26-0) [\[SWS\\_Eth\\_00314\]](#page-26-1) [\[SWS\\_Eth\\_00315\]](#page-26-2) [\[SWS\\_Eth\\_00316\]](#page-27-0) [\[SWS\\_-](#page-28-0) [Eth\\_00317\]](#page-28-0) [\[SWS\\_Eth\\_00318\]](#page-29-1) [\[SWS\\_Eth\\_00319\]](#page-32-2) [\[SWS\\_Eth\\_00320\]](#page-32-3) [\[SWS\\_Eth\\_-](#page-29-2) [00321\]](#page-29-2) [\[SWS\\_Eth\\_00322\]](#page-30-1) [\[SWS\\_Eth\\_00323\]](#page-30-2) [\[SWS\\_Eth\\_00324\]](#page-30-3) [\[SWS\\_Eth\\_00325\]](#page-34-0) [\[SWS\\_Eth\\_00327\]](#page-30-4) [\[SWS\\_Eth\\_00328\]](#page-30-5) [\[SWS\\_Eth\\_00329\]](#page-31-1) [\[SWS\\_Eth\\_00331\]](#page-33-0) [\[SWS\\_-](#page-33-1) [Eth\\_00332\]](#page-33-1) [\[SWS\\_Eth\\_00333\]](#page-36-1) [\[SWS\\_Eth\\_00334\]](#page-34-1) [\[SWS\\_Eth\\_00335\]](#page-35-0) [\[SWS\\_Eth\\_-](#page-36-2) [00336\]](#page-36-2) [\[SWS\\_Eth\\_00337\]](#page-36-4) [\[SWS\\_Eth\\_00339\]](#page-45-0) [\[SWS\\_Eth\\_00340\]](#page-45-1) [\[SWS\\_Eth\\_00341\]](#page-46-1) [\[SWS\\_Eth\\_00342\]](#page-46-2) [\[SWS\\_Eth\\_00343\]](#page-47-1) [\[SWS\\_Eth\\_00344\]](#page-47-2) [\[SWS\\_Eth\\_00345\]](#page-82-1) [\[SWS\\_-](#page-82-2) [Eth\\_00346\]](#page-82-2) [\[SWS\\_Eth\\_00347\]](#page-83-2) [\[SWS\\_Eth\\_00348\]](#page-83-3) [\[SWS\\_Eth\\_00349\]](#page-83-1) [\[SWS\\_Eth\\_-](#page-68-0) [00350\]](#page-68-0) [\[SWS\\_Eth\\_00351\]](#page-83-5) [\[SWS\\_Eth\\_00352\]](#page-83-4) [\[SWS\\_Eth\\_00353\]](#page-84-2) [\[SWS\\_Eth\\_00354\]](#page-84-3) [\[SWS\\_Eth\\_00355\]](#page-84-1) [\[SWS\\_Eth\\_00357\]](#page-84-4) [\[SWS\\_Eth\\_00358\]](#page-86-2) [\[SWS\\_Eth\\_00359\]](#page-86-3) [\[SWS\\_-](#page-86-4) [Eth\\_00360\]](#page-86-4) [\[SWS\\_Eth\\_00361\]](#page-86-5) [\[SWS\\_Eth\\_00362\]](#page-86-6) [\[SWS\\_Eth\\_00363\]](#page-86-1) [\[SWS\\_Eth\\_-](#page-86-0) [00364\]](#page-86-0) [\[SWS\\_Eth\\_00365\]](#page-86-7) [\[SWS\\_Eth\\_00366\]](#page-87-3) [\[SWS\\_Eth\\_00367\]](#page-87-4) [\[SWS\\_Eth\\_00368\]](#page-87-2) [\[SWS\\_Eth\\_00369\]](#page-85-2) [\[SWS\\_Eth\\_00370\]](#page-85-3) [\[SWS\\_Eth\\_00371\]](#page-85-4) [\[SWS\\_Eth\\_00372\]](#page-85-1) [\[SWS\\_-](#page-44-0) [Eth\\_00373\]](#page-44-0) [\[SWS\\_Eth\\_00374\]](#page-44-1) [\[SWS\\_Eth\\_00375\]](#page-44-2) [\[SWS\\_Eth\\_00376\]](#page-47-3) [\[SWS\\_Eth\\_-](#page-46-3) [00377\]](#page-46-3) [\[SWS\\_Eth\\_00378\]](#page-47-4) [\[SWS\\_Eth\\_00379\]](#page-47-5) [\[SWS\\_Eth\\_00387\]](#page-85-5) [\[SWS\\_Eth\\_91015\]](#page-66-1) [\[SWS\\_Eth\\_91016\]](#page-67-3) [\[SWS\\_Eth\\_91017\]](#page-82-3) [\[SWS\\_Eth\\_91018\]](#page-83-6) [\[SWS\\_Eth\\_91019\]](#page-84-5) [\[SWS\\_-](#page-85-6) [Eth\\_91020\]](#page-85-6) [\[SWS\\_Eth\\_91021\]](#page-87-5) [\[SWS\\_Eth\\_91022\]](#page-94-3) [\[SWS\\_Eth\\_91023\]](#page-94-2) [\[SWS\\_Eth\\_-](#page-99-2)

[\[SWS\\_Eth\\_00016\]](#page-48-7) [\[SWS\\_Eth\\_00026\]](#page-54-4) [\[SWS\\_Eth\\_00096\]](#page-36-3) [\[SWS\\_Eth\\_00119\]](#page-97-2) [\[SWS\\_-](#page-43-3) [Eth\\_00176\]](#page-43-3) [\[SWS\\_Eth\\_00177\]](#page-57-5) [\[SWS\\_Eth\\_00178\]](#page-58-4) [\[SWS\\_Eth\\_00179\]](#page-58-5) [\[SWS\\_Eth\\_-](#page-59-3) [00180\]](#page-59-3) [\[SWS\\_Eth\\_00181\]](#page-81-2) [\[SWS\\_Eth\\_00182\]](#page-81-3) [\[SWS\\_Eth\\_00183\]](#page-81-4) [\[SWS\\_Eth\\_00184\]](#page-81-5) [\[SWS\\_Eth\\_00185\]](#page-82-6) [\[SWS\\_Eth\\_00190\]](#page-88-2) [\[SWS\\_Eth\\_00195\]](#page-89-2) [\[SWS\\_Eth\\_00210\]](#page-81-6) [\[SWS\\_-](#page-78-2) [Eth\\_00234\]](#page-78-2) [\[SWS\\_Eth\\_00262\]](#page-82-7) [\[SWS\\_Eth\\_00273\]](#page-74-1) [\[SWS\\_Eth\\_00274\]](#page-76-5) [\[SWS\\_Eth\\_-](#page-74-2) [00278\]](#page-74-2) [\[SWS\\_Eth\\_00279\]](#page-76-2) [\[SWS\\_Eth\\_00287\]](#page-75-1) [\[SWS\\_Eth\\_00290\]](#page-76-3) [\[SWS\\_Eth\\_00294\]](#page-80-5)

160 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-160-0"></span>**B.1.3 Deleted Specification Items in R23-11**

[\[SWS\\_Eth\\_CONSTR\\_00004\]](#page-37-1) [\[SWS\\_Eth\\_CONSTR\\_00005\]](#page-34-2) [\[SWS\\_Eth\\_CONSTR\\_-](#page-34-3) [00006\]](#page-34-3) [\[SWS\\_Eth\\_CONSTR\\_00007\]](#page-34-4) [\[SWS\\_Eth\\_CONSTR\\_00008\]](#page-34-5) [\[SWS\\_Eth\\_CON-](#page-37-2)[STR\\_00009\]](#page-37-2) [\[SWS\\_Eth\\_CONSTR\\_00010\]](#page-44-3) [\[SWS\\_Eth\\_CONSTR\\_00011\]](#page-44-4) [\[SWS\\_Eth\\_-](#page-46-4)

161 of 161 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-160-1"></span>**B.1.4 Added Constraints in R23-11**

<span id="page-160-2"></span>**B.1.5 Changed Constraints in R23-11**

<span id="page-160-3"></span>**B.1.6 Deleted Constraints in R23-11**

none

none

none

[CONSTR\\_00012\]](#page-46-4)