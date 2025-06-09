• Add EgressSchedulerAlgorithm at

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

1 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

• WakeOnDataLine

• Adaptation to the Deterministic Communication with TSN

Ethernet driver

• Editorial changes

• Entrency limitation

• Editorial changes

handling modified

devices

**Document Title** Specification of Ethernet Driver

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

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

2 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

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

3 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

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

4 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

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

[6 Requirements Tracing](#page-17-0) 18

[7 Functional specification](#page-20-0) 21

5 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

[7.1 Ethernet BSW stack](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.1.1 Switch](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.1.2 External MAC](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.1.3 Indexing scheme](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.1.4 Requirements](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.1.5 Initialization](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.1.6 Communication](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.1.6.1 Transmission](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . 26 [7.1.6.2 Transmission confirmation](#page-30-0) . . . . . . . . . . . . . . . 31 [7.1.6.3 Reception](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.1.6.4 Hardware supported data transfer](#page-33-0) . . . . . . . . . . 34 [7.1.7 Queue handling](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.1.7.1 Ingress queue](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . 36 [7.1.7.2 Egress queue](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . 41 [7.1.8 Support of frame preemption](#page-53-0) . . . . . . . . . . . . . . . . . . 54 [7.1.9 Buffer handling](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.1.10 HW Clock Handling](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . 63 [7.1.10.1 HW Timestamping](#page-62-1) . . . . . . . . . . . . . . . . . . . 63 [7.1.10.2 Adjustable PTP HW Clock \(PHC\)](#page-62-2) . . . . . . . . . . . 63 [7.1.10.3 Generation of a Pulse-Per-Second \(PPS\) Signal](#page-65-0) . . 66 [7.1.11 Configuration description](#page-68-0) . . . . . . . . . . . . . . . . . . . . 69 [7.2 Error Classification](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69

[4.1 Limitations](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.2 Applicability to car domains](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . 15

[5.1 Driver Services](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[3.1 Input documents](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [3.2 Related standards and norms](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . 14 [3.3 Related specification](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[2.1 Acronyms and Abbreviations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2 Definitions](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2.1 Hardware supported data transfert](#page-11-3) . . . . . . . . . . . . . . . 12 [2.2.2 Data transfer session handle](#page-11-4) . . . . . . . . . . . . . . . . . . 12

**Contents**

[7.2.1 Development Errors](#page-68-2) . . . . . . . . . . . . . . . . . . . . . . . 69 [7.2.2 Runtime Errors](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [7.2.3 Production Errors](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . 70 [7.2.4 Extended Production Errors](#page-69-2) . . . . . . . . . . . . . . . . . . . 70

[8 API specification](#page-74-0) 75

6 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

[8.1 API Parameters Checking](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . . . . 75 [8.2 Imported types](#page-74-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [8.3 Type definitions](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [8.3.1 Eth\\_ConfigType](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . . . 76 [8.3.2 Eth\\_ModeType](#page-75-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [8.3.3 Eth\\_StateType](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [8.3.4 Eth\\_FrameType](#page-76-1) . . . . . . . . . . . . . . . . . . . . . . . . . 77 [8.3.5 Eth\\_DataType](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.3.6 Eth\\_BufIdxType](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.3.7 Eth\\_RxStatusType](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.3.8 Eth\\_FilterActionType](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . 79 [8.3.9 Eth\\_TimeStampQualType](#page-79-0) . . . . . . . . . . . . . . . . . . . . 80 [8.3.10 Eth\\_TimeStampType](#page-79-1) . . . . . . . . . . . . . . . . . . . . . . 80 [8.3.11 Eth\\_TimeIntDiffType](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . 81 [8.3.12 Eth\\_RateRatioType](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . . 81 [8.3.13 Eth\\_MacVlanType](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . 82 [8.3.14 Eth\\_CounterType](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . . 82 [8.3.15 Eth\\_RxStatsType](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . 84 [8.3.16 Eth\\_TxStatsType](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . . 86 [8.3.17 Eth\\_TxErrorCounterValuesType](#page-86-0) . . . . . . . . . . . . . . . . 87 [8.3.18 Eth\\_SpiStatusType](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . 88 [8.3.19 Eth\\_RateDeviationType](#page-89-0) . . . . . . . . . . . . . . . . . . . . . 90 [8.3.20 Eth\\_RateDeviationStatusType](#page-89-1) . . . . . . . . . . . . . . . . . 90 [8.3.21 Eth\\_StreamStatisticCounterType](#page-90-0) . . . . . . . . . . . . . . . . 91 [8.4 Function definitions](#page-90-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [8.4.1 Eth\\_Init](#page-90-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [8.4.2 Eth\\_SetControllerMode](#page-92-0) . . . . . . . . . . . . . . . . . . . . . 93 [8.4.3 Eth\\_GetControllerMode](#page-93-0) . . . . . . . . . . . . . . . . . . . . . 94 [8.4.4 Eth\\_GetPhysAddr](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . 95 [8.4.5 Eth\\_SetPhysAddr](#page-94-1) . . . . . . . . . . . . . . . . . . . . . . . . 95 [8.4.6 Eth\\_UpdatePhysAddrFilter](#page-95-0) . . . . . . . . . . . . . . . . . . . 96 [8.4.7 Eth\\_WriteMii](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 97 [8.4.8 Eth\\_ReadMii](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 99 [8.4.9 Eth\\_GetCounterValues](#page-99-0) . . . . . . . . . . . . . . . . . . . . . 100 [8.4.10 Eth\\_GetRxStats](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . . . 101 [8.4.11 Eth\\_GetTxStats](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . . . 102 [8.4.12 Eth\\_GetTxErrorCounterValues](#page-101-1) . . . . . . . . . . . . . . . . . 102 [8.4.13 Eth\\_GetSpiStatus](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . 103 [8.4.14 Eth\\_GetCurrentTime](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . 104 [8.4.15 Eth\\_GetCurrentTimeTuple](#page-104-0) . . . . . . . . . . . . . . . . . . . 105

[8.4.16 Eth\\_SetPhcTime](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . 106 [8.4.17 Eth\\_SetPhcCorrection](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . 108 [8.4.18 Eth\\_GetPhcTime](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . . . 109 [8.4.19 Eth\\_SetPpsSignalMode](#page-109-0) . . . . . . . . . . . . . . . . . . . . . 110 [8.4.20 Eth\\_EnableEgressTimeStamp](#page-110-0) . . . . . . . . . . . . . . . . . 111 [8.4.21 Eth\\_GetEgressTimeStamp](#page-111-0) . . . . . . . . . . . . . . . . . . . 112 [8.4.22 Eth\\_GetIngressTimeStamp](#page-111-1) . . . . . . . . . . . . . . . . . . . 112 [8.4.23 Eth\\_ProvideTxBuffer](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . 113 [8.4.24 Eth\\_Transmit](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [8.4.25 Eth\\_Receive](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 116 [8.4.26 Eth\\_ImmediateTransmit](#page-116-0) . . . . . . . . . . . . . . . . . . . . . 117 [8.4.27 Eth\\_ReleaseRxBuffer](#page-117-0) . . . . . . . . . . . . . . . . . . . . . . 118 [8.4.28 Eth\\_TxConfirmation](#page-117-1) . . . . . . . . . . . . . . . . . . . . . . . 118 [8.4.29 Eth\\_GetVersionInfo](#page-118-0) . . . . . . . . . . . . . . . . . . . . . . . 119 [8.4.30 Eth\\_ReadMmd](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 120 [8.4.31 Eth\\_WriteMmd](#page-120-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 121 [8.5 Callback notifications](#page-120-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 121 [8.6 Scheduled functions](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [8.6.1 Eth\\_MainFunction](#page-121-1) . . . . . . . . . . . . . . . . . . . . . . . . 122 [8.7 Expected interfaces](#page-121-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [8.7.1 Mandatory Interfaces](#page-121-3) . . . . . . . . . . . . . . . . . . . . . . 122 [8.7.2 Optional Interfaces](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . . 123 [8.7.3 Configurable interfaces](#page-123-0) . . . . . . . . . . . . . . . . . . . . . 124 [8.7.3.1 Eth\\_<IngressQueueHandlerFunction>](#page-123-1) . . . . . . . . 124

[9 Sequence diagrams](#page-125-0) 126

[10 Configuration specification](#page-126-0) 127

[10.1 How to read this chapter](#page-126-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 127 [10.2 Containers and configuration parameters](#page-126-2) . . . . . . . . . . . . . . . . . 127 [10.2.1 Eth](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 128 [10.2.2 EthConfigSet](#page-127-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 128 [10.2.3 EthCtrlConfig](#page-127-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 128 [10.2.4 EthCtrlClk and EthClkUnit](#page-138-0) . . . . . . . . . . . . . . . . . . . . 139 [10.2.5 EthCtrlPulsePerSecondConfig](#page-143-0) . . . . . . . . . . . . . . . . . 144 [10.2.6 EthCtrlConfigEgress](#page-146-0) . . . . . . . . . . . . . . . . . . . . . . . 147 [10.2.6.1 EthCtrlConfigEgressFifo - OBSOLETE](#page-148-0) . . . . . . . . 149 [10.2.6.2 EthCtrlConfigEgressQueue - DRAFT](#page-151-0) . . . . . . . . . 152 [10.2.6.3 EthCtrlConfigEgressQueueSortingType - DRAFT](#page-153-0) . . 154 [10.2.6.4 EthCtrlConfigEgressQueueSortingEntry - DRAFT](#page-154-0) . . 155

[10.2.6.5 EthCtrlConfigEgressQueueTransmissionSelection -](#page-157-0)

[10.2.6.7 EthCtrlConfigScheduler](#page-164-0) . . . . . . . . . . . . . . . . 165 [10.2.6.8 EthCtrlConfigSchedulerPredecessor](#page-164-1) . . . . . . . . . 165 [10.2.6.9 EthCtrlConfigShaper](#page-166-0) . . . . . . . . . . . . . . . . . . 167

[10.2.6.6 EthCtrlConfigEgressQueueTransmissionSelection](#page-160-0)

7 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

[DRAFT](#page-157-0) . . . . . . . . . . . . . . . . . . . . . . . . . 158

[CBSConfig - DRAFT](#page-160-0) . . . . . . . . . . . . . . . . . . 161

[10.2.7 EthCtrlConfigIngress](#page-168-0) . . . . . . . . . . . . . . . . . . . . . . 169 [10.2.7.1 EthCtrlConfigIngressFifo - OBSOLETE](#page-172-0) . . . . . . . . 173 [10.2.7.2 EthCtrlConfigIngressQueue - DRAFT](#page-175-0) . . . . . . . . . 176 [10.2.8 EthCtrlConfigSpiConfiguration](#page-184-0) . . . . . . . . . . . . . . . . . 185 [10.2.9 EthDemEventParameterRefs](#page-194-0) . . . . . . . . . . . . . . . . . . 195 [10.2.10 EthGeneral](#page-198-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 199 [10.2.10.1 EthCtrlOffloading](#page-205-0) . . . . . . . . . . . . . . . . . . . . 206

[10.3 Published Information](#page-207-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 208

[lease R24-11](#page-209-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 210 [B.1.1 Added Specification Items in R24-11](#page-209-2) . . . . . . . . . . . . . . 210 [B.1.2 Changed Specification Items in R24-11](#page-209-3) . . . . . . . . . . . . 210 [B.1.3 Deleted Specification Items in R24-11](#page-209-4) . . . . . . . . . . . . . 210 [B.1.4 Added Constraints in R24-11](#page-210-0) . . . . . . . . . . . . . . . . . . 211 [B.1.5 Changed Constraints in R24-11](#page-210-1) . . . . . . . . . . . . . . . . 211 [B.1.6 Deleted Constraints in R24-11](#page-210-2) . . . . . . . . . . . . . . . . . 211

[lease R23-11](#page-210-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 211 [B.2.1 Added Specification Items in R23-11](#page-210-4) . . . . . . . . . . . . . . 211 [B.2.2 Changed Specification Items in R23-11](#page-211-0) . . . . . . . . . . . . 212 [B.2.3 Deleted Specification Items in R23-11](#page-211-1) . . . . . . . . . . . . . 212 [B.2.4 Added Constraints in R23-11](#page-211-2) . . . . . . . . . . . . . . . . . . 212 [B.2.5 Changed Constraints in R23-11](#page-211-3) . . . . . . . . . . . . . . . . 212 [B.2.6 Deleted Constraints in R23-11](#page-212-0) . . . . . . . . . . . . . . . . . 213

[A Not applicable requirements](#page-208-0) 209

[B Change history of AUTOSAR traceable items](#page-209-0) 210

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-209-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-210-3)

8 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Known Limitations**

version check will extend the chapter.

Currently, chapter [5](#page-15-0) does not describe the versions of dependent modules. Thus, a

9 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-9-0"></span>**1 Introduction and functional overview**

Basic Software module Ethernet Driver.

This indicates the main task of the Ethernet Driver:

This specification specifies the functionality, API and the configuration of the AUTOSAR

In the AUTOSAR Layered Software Architecture, the Ethernet Driver belongs to the Microcontroller Abstraction Layer, or more precisely, to the Communication Drivers.

Provide to the upper layer (Ethernet Interface) a hardware independent interface comprising multiple equal controllers. This interface shall be uniform for all controllers. Thus, the upper layer (Ethernet Interface) may access the underlying bus system in a uniform manner. The interface provides functionality for initialization, configuration and data transmission. The configuration of the Ethernet Driver however is bus specific,

A single Ethernet Driver module supports only one type of controller hardware, but several controllers of the same type. Additionally, the Ethernet Driver has to be able to be interoperable with the Switch Driver, if it is in a managed mode. In this case, a special treatment of the Ethernet frame might be necessary to fit a specific interpretation by a Switch device afterwards. The Ethernet Driver's prefix requires a unique namespace. The Ethernet Interface can access different controller types using different Ethernet Drivers using this prefix. The decision which driver to use to access a

Figure [1.1](#page-10-0) depicts the lower part of the Ethernet stack. One Ethernet Interface ac-

10 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

since it takes into account the specific features of the communication controller.

particular controller is a configuration parameter of the Ethernet Interface.

cesses several controllers using one or several Ethernet Drivers.

<span id="page-10-0"></span>**Figure 1.1: Ethernet stack module overview**

**Note:** The Ethernet Driver is specified in a way that allows for object code delivery of the code module, following the "one-fits-all" principle, i.e. the entire configuration of the Ethernet Interface can be carried out without modifying any source code. Thus, the configuration of the Ethernet Driver can be carried out largely without detailed knowl-

11 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

edge of the Ethernet Driver software.

provided by Ethernet controllers to access Ethernet

"10BASE-T1x MACPHY Serial interface"

"Automotive Ethernet Sleep/Wake-Up"

<span id="page-11-0"></span>**2 Acronyms, Abbreviations and Definition**

Driver module that are not included in the *AUTOSAR glossary* [\[1\]](#page-12-2).

ISR Interrupt Service Routine

MCG Module Configuration Generator

TCP Transmission Control Protocol UDP User Datagram Protocol MDIO Managment Data Input Ouput MMD MDIO Manageable Device

Eth Ethernet Driver (AUTOSAR BSW module) EthIf Ethernet Interface (AUTOSAR BSW module)

OA TC06 OPEN ALLIANCE Technical Committee 6

OA TC10 [\[2\]](#page-12-3) OPEN ALLIANCE Technical Committee 10

PLCA Physical Layer Collision Avoidance - Media acces

A "Hardware supported data transfer" represents a copy action where data is transferred from a source address to an destination address asynchronously by hardware

A "Data transfer session handle" represents an id to identify a specific hardware supported data transfer. This id could be used by hardware to confirm the finalization of

12 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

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

AUTOSAR\_CP\_RS\_SPALGeneral

<span id="page-12-9"></span>[8] Specification of ECU State Manager

AUTOSAR\_CP\_RS\_Ethernet

<https://www.ieee802.org/3/>

<span id="page-12-13"></span>[12] Specification of Default Error Tracer

Bridges and Bridged Networks <https://ieeexplore.ieee.org/>

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_TPS\_SystemTemplate

<https://standards.ieee.org/ieee/802.1AS/7121/>

AUTOSAR\_FO\_EXP\_TimeSensitiveNetworkFeatures

<span id="page-12-17"></span>[16] Explanation of Time Sensitive Network features

<span id="page-12-11"></span>[10] IEEE 802.3cg-2019

<span id="page-12-15"></span>[14] System Template

<span id="page-12-16"></span>[15] IEEE 802.1as-2020

<span id="page-12-8"></span>[7] General Requirements on SPAL

AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-12-10"></span>[9] Requirements on Ethernet Support in AUTOSAR

<span id="page-12-12"></span>[11] OPEN ALLIANCE 10BASE-T1S MACPHY Serial interface (Sep 2020)

<span id="page-12-14"></span>[13] IEEE 802.1Q-2022 - IEEE Standard for Local and Metropolitan Area Network -

13 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<http://www.opensig.org/Automotive-Ethernet-Specifications/>

<span id="page-12-5"></span>[4] Specification of Ethernet Interface

<span id="page-12-1"></span>**3.1 Input documents**

<span id="page-12-2"></span>[1] Glossary

<span id="page-13-2"></span>[17] IEEE 802.3-2015

<span id="page-13-3"></span>[18] STD 59 RFC 2819

<https://www.ieee802.org/3/>

<span id="page-13-1"></span>**3.3 Related specification**

quired specification for Ethernet Driver.

<https://www.rfc-editor.org/info/rfc2819>

<span id="page-13-0"></span>**3.2 Related standards and norms**

*General*, [\[3\]](#page-12-4), which is also valid for Ethernet Driver.

AUTOSAR provides a General Specification on Basic Software modules *SWS BSW*

Thus, the specification SWS BSW General shall be considered as additional and re-

14 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

Additional support added for clause 45 MII access defined by IEEE 802.3ae.

<span id="page-14-0"></span>**4 Constraints and assumptions**

It is not possible to transmit data which exceeds the available buffer size of the used controller. Longer data has to be transmitted using the Internet Protocol (IP) or Trans-

Depending on the Ethernet hardware, it may become necessary that implementations deviate from API specifications in respect to the asynchronous/synchronous behaviour.

The Ethernet BSW stack is intended to be used wherever high data rates are required but no hard real-time is required. Of course, it can also be used for less-demanding

15 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-14-1"></span>**4.1 Limitations**

mission Control Protocol (TCP).

use cases, i.e. for low data rates.

<span id="page-14-2"></span>**4.2 Applicability to car domains**

<span id="page-15-0"></span>**5 Dependencies to other modules**

• Ethernet Transceiver Driver (EthTrcv see [\[5\]](#page-12-6))

components but requires their preceding initialization.

• Ethernet Switch Driver (EthSwt, see [\[6\]](#page-12-7))

Modules used by the Ethernet Driver module:

Dependencies to other Modules:

<span id="page-15-1"></span>**5.1 Driver Services**

*Status:* DRAFT

**Note:** Not in case of MACPHY

*Status:* DRAFT

*Upstream requirements:* [SRS\\_BSW\\_00005](#page-17-1)

*Upstream requirements:* [SRS\\_BSW\\_00377](#page-17-2)

<span id="page-15-2"></span>**[SWS\_Eth\_00282]**

<span id="page-15-3"></span>**[SWS\_Eth\_00283]**

drivers.c

Modules that use Ethernet Driver module:

• Ethernet Interface (EthIf, see [\[4\]](#page-12-5))

This chapter lists the modules interacting with the Ethernet Driver module.

• BSW Scheduler mechanisms for data consistency and main function handling.

• On certain systems the controller might share resources with other components (e.g. the MCU, Port), and may depend on their configuration. If those resources are within scope of the other modules (e.g. PLL configuration, memory mapping, etc.) the Ethernet Driver module does not take care of configuring those

dIf the Ethernet controller is on-chip, the Eth module shall not use any service of other

dThe function Eth\_Init shall initialize all on-chip hardware resources that are used by the Ethernet controller. The only exception to this is the digital I/O pin configuration (of

16 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

pins used by Ethernet controller), which is done by the port driver.c

<span id="page-16-0"></span>**[SWS\_Eth\_00284]**

net module.

<span id="page-16-1"></span>**[SWS\_Eth\_00285]**

*Status:* DRAFT

are "shared" with other modules.c

*Status:* DRAFT

*Upstream requirements:* [SRS\\_BSW\\_00005](#page-17-1)

partly specified in *SWS ECUStateManager* [\[8\]](#page-12-9).

ule shall use services of other MCAL drivers (e.g. SPI).c

*Upstream requirements:* [SRS\\_BSW\\_00005](#page-17-1)

dThe Mcu module (SPAL see *SPAL General*[\[7\]](#page-12-8)) shall configure register settings that

**Implementation hint:** The Mcu module shall be initialized before initializing the Ether-

dIf an off-chip Ethernet controller is used (i.e. MACPHY), the Ethernet controller mod-

**Implementation hint:** If the Ethernet driver module uses services of other MCAL drivers (e.g. SPI), it must be ensured that these drivers are up and running before initializing the Ethernet module. The sequence of initialization of different drivers is

17 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

[\[SWS\\_Eth\\_00282\]](#page-15-2) [\[SWS\\_Eth\\_00284\]](#page-16-0)

[\[SWS\\_Eth\\_00349\]](#page-105-1) [\[SWS\\_Eth\\_00355\]](#page-106-0) [\[SWS\\_Eth\\_00363\]](#page-108-1) [\[SWS\\_Eth\\_00368\]](#page-110-1)

[\[SWS\\_Eth\\_00313\]](#page-27-0) [\[SWS\\_Eth\\_00314\]](#page-27-1) [\[SWS\\_Eth\\_00315\]](#page-28-0) [\[SWS\\_Eth\\_00316\]](#page-28-1) [\[SWS\\_Eth\\_00317\]](#page-30-1) [\[SWS\\_Eth\\_00318\]](#page-31-0) [\[SWS\\_Eth\\_00319\]](#page-34-1) [\[SWS\\_Eth\\_00320\]](#page-34-2) [\[SWS\\_Eth\\_00321\]](#page-31-1) [\[SWS\\_Eth\\_00322\]](#page-31-2) [\[SWS\\_Eth\\_00323\]](#page-32-1) [\[SWS\\_Eth\\_00324\]](#page-32-2) [\[SWS\\_Eth\\_00325\]](#page-37-0) [\[SWS\\_Eth\\_00327\]](#page-33-1) [\[SWS\\_Eth\\_00328\]](#page-33-2) [\[SWS\\_Eth\\_00329\]](#page-33-3) [\[SWS\\_Eth\\_00331\]](#page-35-1) [\[SWS\\_Eth\\_00332\]](#page-35-2) [\[SWS\\_Eth\\_00333\]](#page-39-0) [\[SWS\\_Eth\\_00334\]](#page-38-0) [\[SWS\\_Eth\\_00335\]](#page-38-1) [\[SWS\\_Eth\\_00336\]](#page-39-1) [\[SWS\\_Eth\\_00393\]](#page-25-3) [\[SWS\\_Eth\\_00413\]](#page-26-0) [\[SWS\\_Eth\\_00415\]](#page-41-0) [\[SWS\\_Eth\\_00416\]](#page-41-1)

[\[SWS\\_Eth\\_00417\]](#page-41-2) [\[SWS\\_Eth\\_CONSTR\\_00005\]](#page-36-0)

[\[SWS\\_Eth\\_00417\]](#page-41-2) [\[SWS\\_Eth\\_CONSTR\\_00005\]](#page-36-0)

5

[\[SWS\\_Eth\\_CONSTR\\_00006\]](#page-37-1) [\[SWS\\_Eth\\_CONSTR\\_00007\]](#page-37-2)

5

18 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

[\[SWS\\_Eth\\_CONSTR\\_00006\]](#page-37-1) [\[SWS\\_Eth\\_CONSTR\\_00007\]](#page-37-2) [\[SWS\\_Eth\\_CONSTR\\_00008\]](#page-37-3) [\[SWS\\_Eth\\_CONSTR\\_00018\]](#page-41-3) [\[SWS\\_Eth\\_CONSTR\\_00019\]](#page-41-4) [\[SWS\\_Eth\\_CONSTR\\_00020\]](#page-42-0)

[\[SWS\\_Eth\\_00313\]](#page-27-0) [\[SWS\\_Eth\\_00314\]](#page-27-1) [\[SWS\\_Eth\\_00315\]](#page-28-0) [\[SWS\\_Eth\\_00316\]](#page-28-1) [\[SWS\\_Eth\\_00317\]](#page-30-1) [\[SWS\\_Eth\\_00318\]](#page-31-0) [\[SWS\\_Eth\\_00319\]](#page-34-1) [\[SWS\\_Eth\\_00320\]](#page-34-2) [\[SWS\\_Eth\\_00321\]](#page-31-1) [\[SWS\\_Eth\\_00322\]](#page-31-2) [\[SWS\\_Eth\\_00323\]](#page-32-1) [\[SWS\\_Eth\\_00324\]](#page-32-2) [\[SWS\\_Eth\\_00325\]](#page-37-0) [\[SWS\\_Eth\\_00327\]](#page-33-1) [\[SWS\\_Eth\\_00328\]](#page-33-2) [\[SWS\\_Eth\\_00329\]](#page-33-3) [\[SWS\\_Eth\\_00331\]](#page-35-1) [\[SWS\\_Eth\\_00332\]](#page-35-2) [\[SWS\\_Eth\\_00333\]](#page-39-0) [\[SWS\\_Eth\\_00334\]](#page-38-0) [\[SWS\\_Eth\\_00335\]](#page-38-1) [\[SWS\\_Eth\\_00336\]](#page-39-1) [\[SWS\\_Eth\\_00393\]](#page-25-3) [\[SWS\\_Eth\\_00413\]](#page-26-0) [\[SWS\\_Eth\\_00415\]](#page-41-0) [\[SWS\\_Eth\\_00416\]](#page-41-1)

[\[SWS\\_Eth\\_00283\]](#page-15-3)

[\[SWS\\_Eth\\_00285\]](#page-16-1)

[\[SWS\\_Eth\\_00364\]](#page-109-1)

[\[SWS\\_Eth\\_00296\]](#page-126-3)

[\[SWS\\_Eth\\_00372\]](#page-107-1)

<span id="page-17-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[9\]](#page-12-10) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

<span id="page-17-5"></span>**[RS\_TS\_20075]** Rate Ratio Calculation [\[SWS\\_Eth\\_91015\]](#page-89-2) [\[SWS\\_Eth\\_91016\]](#page-89-3)

**Requirement Description Satisfied by**

horizontal interfaces

(MCAL) may not have hard coded

Software shall support a tool based

component that is not required in the ECU shall be configurable at

Modules shall allow the enabling/ disabling of detection and reporting of

able to initialize variables and hardware in a separate initialization

<span id="page-17-1"></span>**[SRS\_BSW\_00005]** Modules of the µC Abstraction Layer

<span id="page-17-7"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-17-8"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

<span id="page-17-6"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-17-2"></span>**[SRS\_BSW\_00377]** A Basic Software Module can return

<span id="page-17-4"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

a module specific types

detecting an error

configuration and conditions for

<span id="page-17-3"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

configuration

pre-compile-time

development errors.

4

[\[SWS\\_Eth\\_CONSTR\\_00008\]](#page-37-3) [\[SWS\\_Eth\\_CONSTR\\_00018\]](#page-41-3) [\[SWS\\_Eth\\_CONSTR\\_00019\]](#page-41-4) [\[SWS\\_Eth\\_CONSTR\\_00020\]](#page-42-0)

[\[SWS\\_Eth\\_00351\]](#page-105-2) [\[SWS\\_Eth\\_00357\]](#page-106-1) [\[SWS\\_Eth\\_00365\]](#page-109-2) [\[SWS\\_Eth\\_00387\]](#page-108-2)

[\[SWS\\_Eth\\_00026\]](#page-74-3) [\[SWS\\_Eth\\_00226\]](#page-99-1) [\[SWS\\_Eth\\_00233\]](#page-100-1) [\[SWS\\_Eth\\_91002\]](#page-83-1) [\[SWS\\_Eth\\_91003\]](#page-85-1) [\[SWS\\_Eth\\_91004\]](#page-86-1) [\[SWS\\_Eth\\_91005\]](#page-101-3) [\[SWS\\_Eth\\_91006\]](#page-101-4)

[\[SWS\\_Eth\\_00263\]](#page-55-0) [\[SWS\\_Eth\\_00264\]](#page-56-0) [\[SWS\\_Eth\\_00265\]](#page-57-0) [\[SWS\\_Eth\\_00266\]](#page-58-0) [\[SWS\\_Eth\\_00267\]](#page-59-0) [\[SWS\\_Eth\\_00268\]](#page-59-1) [\[SWS\\_Eth\\_00269\]](#page-59-2) [\[SWS\\_Eth\\_00270\]](#page-60-0) [\[SWS\\_Eth\\_00271\]](#page-60-1) [\[SWS\\_Eth\\_00272\]](#page-61-0) [\[SWS\\_Eth\\_00279\]](#page-98-1) [\[SWS\\_Eth\\_00287\]](#page-97-0) [\[SWS\\_Eth\\_00289\]](#page-98-2) [\[SWS\\_Eth\\_00290\]](#page-99-2) [\[SWS\\_Eth\\_00295\]](#page-103-1) [\[SWS\\_Eth\\_00297\]](#page-57-1) [\[SWS\\_Eth\\_00298\]](#page-56-1) [\[SWS\\_Eth\\_00299\]](#page-55-1) [\[SWS\\_Eth\\_00302\]](#page-56-2) [\[SWS\\_Eth\\_00303\]](#page-57-2) [\[SWS\\_Eth\\_00304\]](#page-57-3) [\[SWS\\_Eth\\_00305\]](#page-58-1) [\[SWS\\_Eth\\_00306\]](#page-58-2) [\[SWS\\_Eth\\_00307\]](#page-59-3) [\[SWS\\_Eth\\_00308\]](#page-59-4) [\[SWS\\_Eth\\_00309\]](#page-60-2) [\[SWS\\_Eth\\_00310\]](#page-61-1) [\[SWS\\_Eth\\_00311\]](#page-61-2) [\[SWS\\_Eth\\_00390\]](#page-97-1) [\[SWS\\_Eth\\_00391\]](#page-99-3) [\[SWS\\_Eth\\_CONSTR\\_00002\]](#page-55-2) [\[SWS\\_Eth\\_CONSTR\\_00003\]](#page-56-3)

[\[SWS\\_Eth\\_00295\]](#page-103-1) [\[SWS\\_Eth\\_00390\]](#page-97-1) [\[SWS\\_Eth\\_00391\]](#page-99-3) [\[SWS\\_Eth\\_91012\]](#page-102-2)

[\[SWS\\_Eth\\_00278\]](#page-97-3) [\[SWS\\_Eth\\_00279\]](#page-98-1) [\[SWS\\_Eth\\_00289\]](#page-98-2) [\[SWS\\_Eth\\_00290\]](#page-99-2) [\[SWS\\_Eth\\_00390\]](#page-97-1) [\[SWS\\_Eth\\_00391\]](#page-99-3)

[\[SWS\\_Eth\\_00341\]](#page-65-2) [\[SWS\\_Eth\\_00373\]](#page-63-0) [\[SWS\\_Eth\\_00374\]](#page-63-1) [\[SWS\\_Eth\\_00375\]](#page-63-2) [\[SWS\\_Eth\\_91018\]](#page-105-3) [\[SWS\\_Eth\\_91019\]](#page-107-2) [\[SWS\\_Eth\\_CONSTR\\_00010\]](#page-63-3) [\[SWS\\_Eth\\_CONSTR\\_00011\]](#page-64-1)

[\[SWS\\_Eth\\_00342\]](#page-66-0) [\[SWS\\_Eth\\_00343\]](#page-67-0) [\[SWS\\_Eth\\_00344\]](#page-67-1) [\[SWS\\_Eth\\_00376\]](#page-67-2) [\[SWS\\_Eth\\_00377\]](#page-66-1) [\[SWS\\_Eth\\_00378\]](#page-67-3)

[\[SWS\\_Eth\\_00379\]](#page-67-4) [\[SWS\\_Eth\\_CONSTR\\_00012\]](#page-66-2)

[\[SWS\\_Eth\\_91013\]](#page-87-1)

[\[SWS\\_Eth\\_00393\]](#page-25-3)

[\[SWS\\_Eth\\_91001\]](#page-81-2)

4

**Requirement Description Satisfied by**

<span id="page-18-9"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_Eth\\_00350\]](#page-91-0)

module shall return immediately

execute a service offered by a BSW module in different partitions

<span id="page-18-11"></span>**[SRS\_Eth\_00053]** SWS shall specify configuration [\[SWS\\_Eth\\_00251\]](#page-101-2) [\[SWS\\_Eth\\_00255\]](#page-102-1)

<span id="page-18-8"></span><span id="page-18-1"></span>**[SRS\_Eth\_00120]** Hardware access via MII and/or SPI [\[SWS\\_Eth\\_91012\]](#page-102-2) [\[SWS\\_Eth\\_91013\]](#page-87-1) **[SRS\_Eth\_00121]** Configuration of forwarding rules [\[SWS\\_Eth\\_00408\]](#page-50-0) [\[SWS\\_Eth\\_91001\]](#page-81-2)

<span id="page-18-7"></span>**[SRS\_Eth\_00147]** The Ethernet Driver shall support SPI [\[SWS\\_Eth\\_00287\]](#page-97-0) [\[SWS\\_Eth\\_00290\]](#page-99-2)

<span id="page-18-10"></span>**[SRS\_Eth\_00148]** The Ethernet Driver shall support MII [\[SWS\\_Eth\\_00273\]](#page-97-2) [\[SWS\\_Eth\\_00274\]](#page-98-3)

<span id="page-18-3"></span>**[SRS\_Eth\_00167]** PTP Physical Clock Adjustment [\[SWS\\_Eth\\_00339\]](#page-64-0) [\[SWS\\_Eth\\_00340\]](#page-65-1)

5

19 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-18-0"></span>**[SRS\_BSW\_00450]** A Main function of a un-initialized

<span id="page-18-12"></span>**[SRS\_BSW\_00459]** It shall be possible to concurrently

<span id="page-18-6"></span>**[SRS\_Eth\_00072]** The Ethernet Interface shall provide VLAN support

<span id="page-18-5"></span>**[SRS\_Eth\_00127]** The Ethernet Driver shall provide

<span id="page-18-2"></span>**[SRS\_Eth\_00146]** The Ethernet Driver shall provide

<span id="page-18-4"></span>**[SRS\_Eth\_00168]** Pulse Per Second Signal

Configuration

statistic counter values

10BASE-T1S support

[\[SWS\\_Eth\\_00325\]](#page-37-0) [\[SWS\\_Eth\\_00331\]](#page-35-1) [\[SWS\\_Eth\\_00332\]](#page-35-2) [\[SWS\\_Eth\\_00333\]](#page-39-0) [\[SWS\\_Eth\\_00334\]](#page-38-0) [\[SWS\\_Eth\\_00335\]](#page-38-1) [\[SWS\\_Eth\\_00336\]](#page-39-1) [\[SWS\\_Eth\\_00415\]](#page-41-0) [\[SWS\\_Eth\\_00416\]](#page-41-1) [\[SWS\\_Eth\\_00417\]](#page-41-2) [\[SWS\\_Eth\\_CONSTR\\_00005\]](#page-36-0) [\[SWS\\_Eth\\_CONSTR\\_00006\]](#page-37-1) [\[SWS\\_Eth\\_CONSTR\\_00007\]](#page-37-2) [\[SWS\\_Eth\\_CONSTR\\_00008\]](#page-37-3) [\[SWS\\_Eth\\_CONSTR\\_00018\]](#page-41-3) [\[SWS\\_Eth\\_CONSTR\\_00019\]](#page-41-4) [\[SWS\\_Eth\\_CONSTR\\_00020\]](#page-42-0)

[\[SWS\\_Eth\\_00317\]](#page-30-1) [\[SWS\\_Eth\\_00318\]](#page-31-0) [\[SWS\\_Eth\\_00319\]](#page-34-1) [\[SWS\\_Eth\\_00320\]](#page-34-2)

[\[SWS\\_Eth\\_00313\]](#page-27-0) [\[SWS\\_Eth\\_00314\]](#page-27-1) [\[SWS\\_Eth\\_00315\]](#page-28-0) [\[SWS\\_Eth\\_00316\]](#page-28-1) [\[SWS\\_Eth\\_00317\]](#page-30-1) [\[SWS\\_Eth\\_00318\]](#page-31-0) [\[SWS\\_Eth\\_00321\]](#page-31-1) [\[SWS\\_Eth\\_00322\]](#page-31-2) [\[SWS\\_Eth\\_00323\]](#page-32-1) [\[SWS\\_Eth\\_00324\]](#page-32-2) [\[SWS\\_Eth\\_00327\]](#page-33-1) [\[SWS\\_Eth\\_00328\]](#page-33-2) [\[SWS\\_Eth\\_00329\]](#page-33-3) [\[SWS\\_Eth\\_91022\]](#page-116-1)

[\[SWS\\_Eth\\_91017\]](#page-104-1) [\[SWS\\_Eth\\_91020\]](#page-108-3)

[\[SWS\\_Eth\\_00401\]](#page-44-0) [\[SWS\\_Eth\\_00402\]](#page-45-0) [\[SWS\\_Eth\\_00403\]](#page-46-0) [\[SWS\\_Eth\\_00404\]](#page-46-1) [\[SWS\\_Eth\\_00405\]](#page-46-2) [\[SWS\\_Eth\\_00406\]](#page-47-0) [\[SWS\\_Eth\\_00407\]](#page-50-1) [\[SWS\\_Eth\\_00409\]](#page-51-0) [\[SWS\\_Eth\\_00410\]](#page-51-1) [\[SWS\\_Eth\\_00411\]](#page-51-2)

[\[SWS\\_Eth\\_00403\]](#page-46-0) [\[SWS\\_Eth\\_00404\]](#page-46-1) [\[SWS\\_Eth\\_00405\]](#page-46-2) [\[SWS\\_Eth\\_00406\]](#page-47-0) [\[SWS\\_Eth\\_00407\]](#page-50-1) [\[SWS\\_Eth\\_00409\]](#page-51-0) [\[SWS\\_Eth\\_00410\]](#page-51-1) [\[SWS\\_Eth\\_00411\]](#page-51-2)

[\[SWS\\_Eth\\_CONSTR\\_00014\]](#page-48-0) [\[SWS\\_Eth\\_CONSTR\\_00015\]](#page-48-1) [\[SWS\\_Eth\\_CONSTR\\_00016\]](#page-49-0) [\[SWS\\_Eth\\_CONSTR\\_00017\]](#page-52-1)

[\[SWS\\_Eth\\_CONSTR\\_00022\]](#page-53-2)

[\[SWS\\_Eth\\_00413\]](#page-26-0) [\[SWS\\_Eth\\_00414\]](#page-113-0)

[\[SWS\\_Eth\\_00412\]](#page-52-0) [\[SWS\\_Eth\\_CONSTR\\_00013\]](#page-44-1)

[\[SWS\\_Eth\\_CONSTR\\_00014\]](#page-48-0) [\[SWS\\_Eth\\_CONSTR\\_00015\]](#page-48-1) [\[SWS\\_Eth\\_CONSTR\\_00016\]](#page-49-0) [\[SWS\\_Eth\\_CONSTR\\_00017\]](#page-52-1)

[\[SWS\\_Eth\\_00412\]](#page-52-0) [\[SWS\\_Eth\\_CONSTR\\_00013\]](#page-44-1)

[\[SWS\\_Eth\\_91023\]](#page-117-2)

[\[SWS\\_Eth\\_91024\]](#page-124-0)

[\[SWS\\_Eth\\_91021\]](#page-109-3)

[\[SWS\\_Eth\\_00408\]](#page-50-0)

[\[SWS\\_Eth\\_00408\]](#page-50-0)

4

**Requirement Description Satisfied by**

requests with direct data provision

access to PTP Physical Clocks

control of pulse per second signal

<span id="page-19-3"></span>**[SRS\_Eth\_00171]** Ethernet Driver ingress and egress queues

<span id="page-19-2"></span>**[SRS\_Eth\_00172]** Ethernet Driver hardware supported data transfer

<span id="page-19-1"></span>**[SRS\_Eth\_00173]** Ethernet Driver transmission

<span id="page-19-11"></span>**[SRS\_Eth\_00174]** Ethernet Driver ingress queue handling

<span id="page-19-4"></span>**[SRS\_Eth\_00177]** Ethernet Driver Transmission

<span id="page-19-6"></span>**[SRS\_Eth\_00179]** Ethernet Switch Transmission

<span id="page-19-0"></span>**[SRS\_Eth\_00188]** Ethernet Driver transmission

<span id="page-19-7"></span>**[SRS\_Eth\_00180]** Ethernet Switch port scheduling of egress queues

<span id="page-19-9"></span>**[SRS\_Eth\_00175]** The Ethernet Interface shall support

<span id="page-19-10"></span>**[SRS\_Eth\_00176]** The Ethernet Interface shall support

generation

Selection Algorithm

Selection Algorithm

<span id="page-19-5"></span>**[SRS\_Eth\_00184]** Ethernet Driver scheduler algorithm [\[SWS\\_Eth\\_00401\]](#page-44-0) [\[SWS\\_Eth\\_00402\]](#page-45-0)

<span id="page-19-8"></span>**[SRS\_Eth\_00185]** Ethernet Driver Frame Preemption [\[SWS\\_Eth\\_CONSTR\\_00021\]](#page-53-1)

**Table 6.1: Requirements Tracing**

20 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

requests with indirect data provision

<span id="page-20-0"></span>**7 Functional specification**

As part of the AUTOSAR Layered Software Architecture according to Figure [7.1,](#page-20-3) the Ethernet BSW modules also form a layered software stack. Figure [7.1](#page-20-3) depicts the basic structure of this Ethernet BSW stack. The Ethernet Interface module accesses several controllers using the Ethernet Driver layer, which can be made up of several

<span id="page-20-3"></span>**Figure 7.1: Basic Structure of the Ethernet BSW stack**

Furthermore a Switch device might be connected to a dedicated controller index of an Ethernet Driver. This scenario leads to additional interaction between the Switch Driver and the Ethernet Driver (Figure [7.2\)](#page-21-1). The Ethernet Driver ask the Switch Driver for a special treatment to ensure that the current Ethernet frame could be managed in the

21 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-20-1"></span>**7.1 Ethernet BSW stack**

Ethernet Drivers modules.

<span id="page-20-2"></span>**7.1.1 Switch**

Switch later on.

<span id="page-21-1"></span>**Figure 7.2: HW/SW basic structure including Switch device**

In case of MACPHY (external mac controller) the data and management are done via

22 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-21-0"></span>**7.1.2 External MAC**

the SPI module (see [\[10\]](#page-12-11) and [\[11\]](#page-12-12)) (Figure [7.3\)](#page-22-1).

<span id="page-22-1"></span>**Figure 7.3: External MAC Controller**

Users of the Ethernet Driver identify controller resources using an indexing scheme as

23 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-22-0"></span>**7.1.3 Indexing scheme**

depicted in Figure [7.4.](#page-23-1)

<span id="page-23-1"></span>**Figure 7.4: Ethernet Driver indexing scheme**

**[SWS\_Eth\_00003]** dThe Ethernet Driver is using a zero-based index to abstract the access for upper software layers. The parameter EthCtrlIdx [\[ECUC\\_Eth\\_00007\]](#page-133-0) within

**[SWS\_Eth\_00004]** dA buffer index (BufIdx) identifies an Ethernet buffer processed by Ethernet Driver API functions. Each controller's buffers are identified by buffer indexes 0 to (n-1) where n is the number of buffers processed by the corresponding controller. Buffer indexes are valid within a tuple <CtrlIdx, BufIdx> only. A BufIdx uniquely identi-

This chapter lists requirements that shall be fulfilled by Ethernet Driver module imple-

The Ethernet Driver module environment comprises all modules which are calling in-

**[SWS\_Eth\_00005]** dThe Ethernet Driver module shall support pre-compile time, link

24 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

configuration corresponds to parameter CtrlIdx used in the API.c

fies the buffer used for an Ethernet Driver.c

terfaces of the Ethernet Driver module.

time and post-build time configuration.c

<span id="page-23-0"></span>**7.1.4 Requirements**

mentations.

**[SWS\_Eth\_00008]** dIn case development error detection is enabled for the Ethernet Driver module: The Ethernet Driver module shall check API parameters for validity and

**[SWS\_Eth\_00011]** dNone of the Ethernet Driver module header files shall define

**[SWS\_Eth\_00218]** dThe Ethernet Driver shall ensure that the base addresses of all reception and transmission buffers fulfill the memory alignment requirements for all

**[SWS\_Eth\_00216]** dFor transmissions the Ethernet Controller shall enable hardware capabilities for the calculation of protocol checksums (offloading) according to the fol-

In all other cases, the Ethernet Controller shall not manipulate the checksum fields.c

**[SWS\_Eth\_00217]** dFor reception the Ethernet Controller shall enable hardware capabilities to discard frames with mismatching protocol checksums (offloading) according

In all other cases, the Ethernet Controller shall not consider the protocol checksum

25 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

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

b) for ICMP frames if EthCtrlEnableOffloadChecksumICMP is set to TRUE

b) for ICMP frames if EthCtrlEnableOffloadChecksumICMP is set to TRUE

DET API functions are specified in *SWS Default Error Tracer* [\[12\]](#page-12-13).

AUTOSAR data types of the respective platform.c

report detected errors to the DET.c

global variables.c

lowing list:

to the following list:

fields.c

• EthSwt\_EthTxAdaptBufferLength(),

• EthSwt\_EthTxProcessFrame() and

• EthSwt\_EthTxFinishedIndication()

the module has been properly initialized.

*Eth\_MainFunction()*) is called in uninitialized state.c

<span id="page-25-3"></span>**[SWS\_Eth\_00393] Eth Initialization**

[\[4\]](#page-12-5)).c

<span id="page-25-0"></span>**7.1.5 Initialization**

<span id="page-25-1"></span>**7.1.6 Communication**

<span id="page-25-2"></span>**7.1.6.1 Transmission**

**7.1.6.1.1 Indirect data provision**

to transmit the egress queue element:

shall be used to to inform the Switch Driver about a required special treatment for Switch management purpose (see document *AUTOSAR\_SWS\_EthernetInterface*

The Eth driver module is initialized via *Eth\_Init()*, and de-initialized via *Eth\_DeInit()*. Except for *Eth\_GetVersionInfo*, *Eth\_Init()* or any scheduled function (e.g. *Eth\_MainFunction()*) the API functions of the Eth driver module may only be called after

dIf development error reporting is enabled via [EthDevErrorDetect](#page-199-0), the Eth driver module shall call Det\_ReportError with the error code Eth\_E\_UNINIT when any API other than *Eth\_Init()*, *Eth\_GetVersionInfo* or any scheduled function (e.g.

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386,](#page-17-4) [SRS\\_BSW\\_00450](#page-18-0)

The Ethernet driver provides two approaches to handle transmission requests.

Transmission request with indirect data provision: splits the request for available egress queue resources and the transmission request in two API calls. The upper layer has to request for an available egress queue element of the corresponding [EthCtrlCon](#page-151-1)[figEgressQueue](#page-151-1) at the corresponding Ethernet controller. If the Ethernet driver is able to provide an egress queue element, then the requester (upper layer) can update this egress queue element with data. A second call from the upper layer would request

26 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

1. An upper layer call Eth\_ProvideTxBuffer to request an egress buffer at the Ethernet driver according the given priority. After return, the upper layer copies

2. An upper layer call [Eth\\_Transmit](#page-114-1) to request the Ethernet driver to transmit the

<span id="page-26-0"></span>**[SWS\_Eth\_00413] Precondition checks for transmission request with indirect**

dIf [Eth\\_ProvideTxBuffer](#page-112-1) has been called and the given CtlrIdx has an [EthC](#page-151-1)[trlConfigEgressQueue](#page-151-1) configured, then the Ethernet driver shall perform the following precondition checks in the following order, otherwise return with E\_NOT\_OK:

1. If the given priority matches the configured EthCtrlConfigEgressQueue-SortingType of an [EthCtrlConfigEgressQueue](#page-151-1) at the given [CtrlIdx](#page-112-2), then proceed. Otherwise report a runtime [ETH\\_E\\_UNKNOWN\\_EGRESS\\_PRIOR-](#page-69-3)

2. If the Ethernet frame could be enqueued in a [EthCtrlConfigEgressQueue](#page-151-1) at the given [CtrlIdx](#page-112-2) where no EthCtrlConfigEgressQueueSortingType is configured (i.e. try to enqueue the Ethernet frame in a default [EthCtrlCon](#page-151-1)[figEgressQueue](#page-151-1) (see [\[SWS\\_Eth\\_CONSTR\\_00020\]](#page-42-0))), then proceed. Other-

3. If an element of the identified [EthCtrlConfigEgressQueue](#page-151-1) is available, then proceed. Otherwise report a runtime error [ETH\\_E\\_EGRESS\\_QUEUE\\_OCCUPIED](#page-69-4)

If all precondition checks passed successfully, then proceed with evaluation of the Eth-

Transmission request with direct data provision: Performs the data and transmission request in one API call. The upper layer call [Eth\\_ImmediateTransmit](#page-116-2) provides a list of headers as single linked list and the payload with payload length. All headers of the single linked list together with the payload form an entire Ethernet frame. Each element of the list contains a pointer to data, data length and a pointer to the next element. The Ethernet driver has to traverse from the head to the last element (tail) and copy data of each header to an egress queue element. After the last element has been reached, the payload is added to the egress queue element. If the data transfer is finished, the entire Ethernet frame resides in the egress queue element. The Ethernet

27 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

Specification for transmission can be found in [Section](#page-114-0) [8.4.24](#page-114-0) and [Section](#page-112-0) [8.4.23](#page-112-0)

*Upstream requirements:* [SRS\\_Eth\\_00188,](#page-19-0) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

data to the provided egress buffer

content of the egress buffer

*Status:* DRAFT

[ITY](#page-69-3) and procceed.

wise return with E\_NOT\_OK.

and return with E\_NOT\_OK.

**7.1.6.1.2 Direct data provision**

**data provision**

ernet frame.c

driver triggers a transmission of the Ethernet frame to convey the data on the Ethernet

<span id="page-27-0"></span>**[SWS\_Eth\_00313] Precondition checks for transmission request with direct data**

dIf Eth\_ImmediateTransmission has been called and the given CtlrIdx has an [EthCtrlConfigEgressQueue](#page-151-1) configured, then the Ethernet driver shall perform the

1. If the Ethernet frame, which is requested to be transmitted, matches the configured EthCtrlConfigEgressQueueSortingType of an [EthCtrlConfigE](#page-151-1)[gressQueue](#page-151-1) at the given CtrlIdx, then proceed. Otherwise report runtime error ETH\_E\_NO\_MATCHING\_EGRESS\_QUEUE\_IDENTIFIED and procceed.

2. If the Ethernet frame could be enqueued in a [EthCtrlConfigEgressQueue](#page-151-1) at the given CtrlIdx where no EthCtrlConfigEgressQueueSortingType is configured (i.e. try to enqueue the Ethernet frame in a default [EthCtrlCon](#page-151-1)[figEgressQueue](#page-151-1) (see [\[SWS\\_Eth\\_CONSTR\\_00020\]](#page-42-0))), then proceed. Other-

3. If an element of the identified [EthCtrlConfigEgressQueue](#page-151-1) is available, then proceed. Otherwise report an runtime error error code [ETH\\_E\\_EGRESS\\_-](#page-69-4)

If all precondition checks passed successfully, then proceed with evaluation of the Eth-

dIf Eth\_ImmediateTransmission has been called, an element in the [EthCtrl-](#page-151-1)[ConfigEgressQueue](#page-151-1) is reserved and the Ethernet driver is requested to evaluate the given Ethernet frame parts (according to [\[SWS\\_Eth\\_00313\]](#page-27-0)), then the Ethernet driver shall evaluate the given single linked list given with HeaderListPtr and the payload PayloadPtr and payload length PayloadLength by considering the following steps:

1. Traverse the single linked list given with HeaderListPtr by starting with the first element HeaderListPtr and continue with next element of the single linked list given with NextListElemPtr until an element of the single linked list is reached where NextListElemPtr is set to NUL\_PTR. Perform the following action at

• Store the the given data location (DataPtr) and the given data length (

28 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

*Upstream requirements:* [SRS\\_Eth\\_00173,](#page-19-1) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

*Upstream requirements:* [SRS\\_Eth\\_00173,](#page-19-1) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

following precondition checks in the following order:

[QUEUE\\_OCCUPIED](#page-69-4) and return with E\_NOT\_OK

each element of the single linked list:

• accumulate the DataLength)

DataLength)

network.

**provision**

ernet frame.c

<span id="page-27-1"></span>**[SWS\_Eth\_00314]**

*Status:* DRAFT

*Status:* DRAFT

wise return with E\_NOT\_OK.

2. calculate the overall length by considering accumulated DataLength of all single linked list elements and the length of payload given with PayloadLength

If the calculated Ethernet frame length is larger then the available egress queue element, then abort the evaluation and return with E\_NOT\_OK, or if [EthDevErrorDe](#page-199-0)[tect](#page-199-0) is set to TRUE, Eth driver shall call Det\_ReportError with the error code [ETH\\_E\\_EXCEED\\_EGRESS\\_QUEUE\\_ELEMENT](#page-68-3). Otherwise proceed with construction of

dIf Eth\_ImmediateTransmission has been called, an element in the [EthCtrl-](#page-151-1)[ConfigEgressQueue](#page-151-1) is reserved, the Ethernet driver is requested to construct the Ethernet frame (according to [\[SWS\\_Eth\\_00314\]](#page-27-1)) and [EthCtrlEnableEgressHard](#page-130-0)[wareSupportedDataTransfer](#page-130-0) is set to FALSE, then the Ethernet driver shall con-

• iterate over the stored list of header pointers (see [\[SWS\\_Eth\\_00314\]](#page-27-1)) and per-

• copy payload data from the given location PayloadPtr with respect to the given length (PayloadLength) to the next available position in [EthCtrlConfigE-](#page-151-1)

• trigger a transmission for content of this [EthCtrlConfigEgressQueue](#page-151-1) ele-

• store the given TxHandleId with the used [EthCtrlConfigEgressQueue](#page-151-1) ele-

dIf Eth\_ImmediateTransmission has been called, an element in the [EthCtrl-](#page-151-1)[ConfigEgressQueue](#page-151-1) is reserved, the Ethernet driver is requested to construct the Ethernet frame (according to [\[SWS\\_Eth\\_00314\]](#page-27-1)) and [EthCtrlEnableEgressHard](#page-130-0)[wareSupportedDataTransfer](#page-130-0) is set to TRUE, then the Ethernet driver shall con-

• iterate over the stored list of header pointers (see [\[SWS\\_Eth\\_00314\]](#page-27-1))and perform

29 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**–** Copy data from the given data location (DataPtr) with respect to the given data length (DataLength) to the next available position in [EthCtrlCon](#page-151-1)[figEgressQueue](#page-151-1) element in consecutive order without gaps and continue

*Upstream requirements:* [SRS\\_Eth\\_00173,](#page-19-1) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

[gressQueue](#page-151-1) element in consecutive order without gaps

*Upstream requirements:* [SRS\\_Eth\\_00173,](#page-19-1) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

the Ethernet frame.c

<span id="page-28-0"></span>**[SWS\_Eth\_00315]**

ment

<span id="page-28-1"></span>**[SWS\_Eth\_00316]**

*Status:* DRAFT

sider the following construction steps:

for each header to the following steps:

c

*Status:* DRAFT

sider the following construction steps:

ment and the given CtrlIdx

form for each header the following step:

**–** if the given header length (DataLength) of a list element exceeds the configured [EthCtrEgressHardwareSupportedDataTrans](#page-129-0)[ferThreshold](#page-129-0), then the Ethernet driver shall prepare a hardware supported transfer with respect to the given header length (DataLength) and header location (DataPtr), trigger the data transfer and reserve space according the given DataLength in the [EthCtrlConfigEgressQueue](#page-151-1) element, store the data transfer session handle (by considering given TxHandleId, CtrlIdx and [EthCtrlConfigEgressQueue](#page-151-1) element) and continue at next available position + DataLength + 1 of the [EthCtrlCon-](#page-151-1)

**–** if the given length (DataLength) is equal or smaller than the configured [EthCtrEgressHardwareSupportedDataTransferThreshold](#page-129-0), then the Ethernet driver shall copy data from the given header location (DataPtr) with respect to the given header length (DataLength) to the next available position in [EthCtrlConfigEgressQueue](#page-151-1) element in consecu-

**–** if the given payload length (PayloadLength) of a list element exceeds the configured [EthCtrEgressHardwareSupportedDataTrans](#page-129-0)[ferThreshold](#page-129-0), then the Ethernet driver shall prepare a hardware supported transfer with respect to the given payload length (PayloadLength) and payload location (PayloadPtr), trigger the data transfer and reserve space according the given PayloadLengthin the [EthCtrlConfigE](#page-151-1)[gressQueue](#page-151-1) element, store the data transfer session handle (by considering given TxHandleId, CtrlIdx and [EthCtrlConfigEgressQueue](#page-151-1)

**–** if the given payload length (PayloadLength) is equal or smaller than the configured [EthCtrEgressHardwareSupportedDataTrans](#page-129-0)[ferThreshold](#page-129-0), then the Ethernet driver shall copy the payload from the given payload location (PayloadPtr) with respect to the given payload length (PayloadLength) to the next available position in [EthCtrlCon-](#page-151-1)

• store the given TxHandleId with the used [EthCtrlConfigEgressQueue](#page-151-1) ele-

Note: The mapping of TxHandleId with the used [EthCtrlConfigEgressQueue](#page-151-1) element and the given CtrlIdx are used to identify the provided TxHandleId, which is needed if confirmation of the transmission has to be indicated via

All sessions for hardware supported data transfer which relate to the same [EthC](#page-151-1)[trlConfigEgressQueue](#page-151-1) element need to be confirmed by hardware. Therefore the

30 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

[figEgressQueue](#page-151-1) element

tive order and continue

element)

Eth\_TxTransmission

c

ment and the given CtrlIdx

• check the payload length given with (PayloadLength)

[figEgressQueue](#page-151-1) element in consecutive order

Ethernet driver needs to supervise the state of triggered hardware supported data transfer in relation to the affected TxHandleId, CtrlIdx and [EthCtrlConfigE](#page-151-1)[gressQueue](#page-151-1) element. After all data transfers which relate to the same [EthCtrlCon](#page-151-1)[figEgressQueue](#page-151-1) element have been finalized, the transmission for this [EthCtrl-](#page-151-1)

*Upstream requirements:* [SRS\\_Eth\\_00172,](#page-19-2) [SRS\\_Eth\\_00173,](#page-19-1) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_-](#page-17-4)

dIf Eth\_ImmediateTransmission has been called, [EthCtrlEnableE](#page-130-0)[gressHardwareSupportedDataTransfer](#page-130-0) is set to TRUE and all data transfer sessions have confirmed successful transfer for a specific [EthCtrlConfigE](#page-151-1)[gressQueue](#page-151-1) element, then the Ethernet driver shall perform the following actions:

• remove all data transfer session handles which are associated with this [EthC-](#page-151-1)

• trigger a transmission of the content of this [EthCtrlConfigEgressQueue](#page-151-1) ele-

Please note: Mapping of [EthCtrlConfigEgressQueue](#page-151-1) element and the given CtrlIdx to TxHandleId is needed for asynchronous check in the EthIf\_MainFunc-

**[SWS\_Eth\_00243]** dEthernet SW Driver shall call EthIf\_TxConfirmation with Result set to E\_OK to indicate a successful transmission; either from the Interrupt routine (in interrupt mode) or from the Eth\_TxConfirmation routine in polling mode (if the notification

**[SWS\_Eth\_00256]** dEthernet SW Driver shall call EthIf\_TxConfirmation with Result

The call to EthIf\_TxConfirmation with Result set to E\_NOT\_OK shall allow the upper layer to implement a simple locking scheme. It can rely on the fact that every time Eth\_

31 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

Transmit is called, EthIf\_TxConfirmation will be called afterwards.

[ConfigEgressQueue](#page-151-1) element can be triggered.

[00386](#page-17-4)

[trlConfigEgressQueue](#page-151-1) element

<span id="page-30-1"></span>**[SWS\_Eth\_00317]**

ment

c

*Status:* DRAFT

tionTx or within an interrupt.

has been enabled).c

<span id="page-30-0"></span>**7.1.6.2 Transmission confirmation**

set to E\_NOT\_OK if the transmission failed.c

**7.1.6.2.1 Indirect data provision**

<span id="page-31-0"></span>**[SWS\_Eth\_00318]**

<span id="page-31-1"></span>**[SWS\_Eth\_00321]**

<span id="page-31-2"></span>**[SWS\_Eth\_00322]**

*Status:* DRAFT

*Status:* DRAFT

[figEgressQueue](#page-151-1) element.c

**7.1.6.2.2 Direct data provision**

*Status:* DRAFT

[trlConfigEgressQueue](#page-151-1) element.c

dleId to this [EthCtrlConfigEgressQueue](#page-151-1) element

[00386](#page-17-4)

A transmission requests with indirect data provision uses Eth\_ProvideTxBuffer as first call to reserve an [EthCtrlConfigEgressQueue](#page-151-1) element with a specific Priority at a dedicated Ethernet controller. The function returns a BufIdxPtr. The tuple of Ethernet controller and BufIdxPtr is used as unique identification of the [EthCtrlConfigEgressQueue](#page-151-1) element. If a transmission of an Ethernet frame was successful, the Ethernet driver calls EthIf\_TxConfirmation with BufIdxPtr

*Upstream requirements:* [SRS\\_Eth\\_00172,](#page-19-2) [SRS\\_Eth\\_00173,](#page-19-1) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_-](#page-17-4)

dIf Eth\_ProvideTxBuffer was called and returned a BufPtrIdx for a specific [EthCtrlConfigEgressQueue](#page-151-1) element at the given CtrlIdx and a subsequent Eth\_Transmit request for a transmission for this BufPtrIdx at the same CtrlIdx and with TxConfirmation set to TRUE is performed, then the Ethernet driver shall call EthIf\_TxConfirmation with a BufPtrIdx which refers to this [EthCtrlCon-](#page-151-1)

and CtrlIdx that refers to the [EthCtrlConfigEgressQueue](#page-151-1) element.

*Upstream requirements:* [SRS\\_Eth\\_00173,](#page-19-1) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

*Upstream requirements:* [SRS\\_Eth\\_00173,](#page-19-1) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

dIf Eth\_ImmediateTransmission was called and returned with E\_OK, and the Ethernet driver detected the finalization of the transmission (either successful or not), then the Ethernet driver shall call [Eth\\_TxConfirmation](#page-117-3) with TxHandleId provided in the previous call of Eth\_ImmediateTransmission which refer to the same [EthC-](#page-151-1)

Note: A call of Eth\_ImmediateTransmission which return E\_OK reserved a [EthC](#page-151-1)[trlConfigEgressQueue](#page-151-1) element at the given CtrlIdx and map the given TxHan-

dIf Eth\_ImmediateTransmission has been called, [EthCtrlEnableE](#page-130-0)[gressHardwareSupportedDataTransfer](#page-130-0) is set to TRUE and the hardware

32 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

report for at least one data transfer sessions of a specific [EthCtrlConfigE](#page-151-1)[gressQueue](#page-151-1) element unsuccessful transfer, then the Ethernet driver shall perform

• remove all data transfer session handles from this [EthCtrlConfigE-](#page-151-1)

• call EthIf\_TxConfirmation with BufIdx set to TxHandleId and result

An Ethernet controller receives frames in the configured [EthCtrlConfigIn](#page-175-1)[gressQueue](#page-175-1). The arrival of an Ethernet frame at an [EthCtrlConfigIn](#page-175-1)[gressQueue](#page-175-1) could signal a receive interrupt if interrupt mode is configured for the Ethernet controller or individually for this [EthCtrlConfigIngressQueue](#page-175-1) (see [Section](#page-34-0) [7.1.7](#page-34-0) for more details). Otherwise the [EthCtrlConfigIngressQueue](#page-175-1)s are polled. Independent from the handling, the Ethernet driver will call EthIf\_RxIndication to

**[SWS\_Eth\_00244]** dEthernet SW Driver shall call EthIf\_RxIndication to indicate a successful reception either from the Interrupt routine (in interrupt mode) or from the Eth\_

**[SWS\_Eth\_00153]** dWhen calling the callback function EthIf\_RxIndication broadcast

dWhen calling the callback function EthIf\_RxIndication and [EthGlobalTime-](#page-201-0)[Support](#page-201-0) set to TRUE, then the Ethernet driver shall provide the ingress timestamp as

dWhen calling the callback function EthIf\_RxIndication and [EthGlobalTime-](#page-201-0)[Support](#page-201-0) set to FALSE, then the Ethernet driver shall provide the ingress timestamp as tuple of type TimeTupleType with API parameter IngressTimeTuplePtr, where

33 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

tuple of type TimeTupleType with API parameter IngressTimeTuplePtr.c

Receive routine in polling mode (please refer to [\[SWS\\_Eth\\_00096\]](#page-40-1)).c

*Upstream requirements:* [SRS\\_Eth\\_00173,](#page-19-1) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

*Upstream requirements:* [SRS\\_Eth\\_00173,](#page-19-1) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

the included TimeStampQualType is set to INVALID.c

frames shall be indicated to the Ethernet Interface (see [\[4\]](#page-12-5)).c

the following actions:

<span id="page-32-0"></span>**7.1.6.3 Reception**

<span id="page-32-1"></span>**[SWS\_Eth\_00323]**

<span id="page-32-2"></span>**[SWS\_Eth\_00324]**

*Status:* DRAFT

*Status:* DRAFT

c

[gressQueue](#page-151-1) element

indicate the reception of Ethernet frame.

set to E\_NOT\_OK

<span id="page-33-1"></span>**[SWS\_Eth\_00327]**

<span id="page-33-2"></span>**[SWS\_Eth\_00328]**

EthIf\_RxIndication

*Status:* DRAFT

<span id="page-33-3"></span>**[SWS\_Eth\_00329]**

[SOCIATED](#page-69-5).c

*Status:* DRAFT

*Status:* DRAFT

[trlConfigIngressQueue](#page-175-1) element.c

<span id="page-33-0"></span>**7.1.6.4 Hardware supported data transfer**

*Upstream requirements:* [SRS\\_Eth\\_00173,](#page-19-1) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

[trlConfigIngressQueue](#page-175-1) element and the corresponding CtrlIdx.c

*Upstream requirements:* [SRS\\_Eth\\_00173,](#page-19-1) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

*Upstream requirements:* [SRS\\_Eth\\_00173,](#page-19-1) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

dWhen calling the callback function EthIf\_RxIndication, then the Ethernet driver shall provide an unique id as RxHandleId which is associated with the affected [EthC-](#page-175-1)

dWhen calling the callback function EthIf\_RxIndication, then the Ethernet driver shall keep the affected [EthCtrlConfigIngressQueue](#page-175-1) element locked, until [Eth\\_-](#page-117-4) [ReleaseRxBuffer](#page-117-4) is called with [RxHandleId](#page-117-5) associated with the affected [EthC-](#page-175-1)

Note: [Eth\\_ReleaseRxBuffer](#page-117-4) could be called by the upper layer in context of the

dIf [Eth\\_ReleaseRxBuffer](#page-117-4) indicate to release the [EthCtrlConfigIngressQueue](#page-175-1) element associated with the given [RxHandleId](#page-117-5) and the unique [RxHandleId](#page-117-5) is associated with a [EthCtrlConfigIngressQueue](#page-175-1) element of the given [CtrlIdx](#page-117-6), then the Ethernet driver shall release the [EthCtrlConfigIngressQueue](#page-175-1) element and the association with the unique [RxHandleId](#page-117-5). Otherwise the Ethernet driver shall ignore this call and return, or, if [EthDevErrorDetect](#page-199-0) is set to TRUE, the Ethernet driver shall call Det\_ReportError with the error code [ETH\\_E\\_RX\\_HANDLE\\_ID\\_NOT\\_AS-](#page-69-5)

It is possible to configure a hardware supported data transfer (e.g. DMA), to transfer data from the upper layer to an [EthCtrlConfigEgressQueue](#page-151-1) element, if hardware supports this feature. A hardware supported data transfer should preserve CPU load. It is assumed that the preparation for each data transfer increase the load on the CPU. If a preparation wastes the same amount of CPU resource as the data transfer itself (or in worst case wastes more), then the CPU performance is negatively impacted. The usage of hardware supported data transfer has to consider a proper tradeoff between either using CPU or hardware for data transfer. The Ethernet driver supports to configure a data length related threshold to balance between usage of CPU and hardware supported data transfer. Usage and data length related threshold in

34 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

bytes can be configured per Ethernet controller with [EthCtrlEnableEgressHard](#page-130-0)[wareSupportedDataTransfer](#page-130-0) and [EthCtrEgressHardwareSupportedData-](#page-129-0)

• Hardware supported data transfer could be triggered in context of the Ethernet driver, if [Eth\\_ImmediateTransmit](#page-116-2) is used (direct data provision approach). If using approach for indirect data provision ([Eth\\_ProvideTxBuffer](#page-112-1) in combination with [Eth\\_Transmit](#page-114-1)), a hardware supported data transfer could be triggered

• Hardware supported data transfer for received data could be triggered by destination module. The Ethernet driver support this approach by providing [Eth\\_ReleaseRxBuffer](#page-117-4). The Ethernet driver keep the [EthCtrlConfigIn](#page-175-1)[gressQueue](#page-175-1) element locked, until [Eth\\_ReleaseRxBuffer](#page-117-4). A destination module could trigger hardware supported data transfer and request afterwards

dIf a specific Ethernet controller has [EthCtrlEnableEgressHardwareSupport](#page-130-0)[edDataTransfer](#page-130-0) set to TRUE and the length of data to be transferred exceeds the configured [EthCtrEgressHardwareSupportedDataTransferThreshold](#page-129-0), then the Ethernet driver shall prepare and trigger a hardware supported data transfer for this Ethernet controller. Otherwise a CPU driven data transfer shall be performed (e.g.

dIf a specific Ethernet controller has triggered a hardware supported data transfer and the according hardware reject the hardware supported data transfer, then the Ethernet driver shall release all resources needed for this data transfer and if [EthDevErrorDe](#page-199-0)[tect](#page-199-0) is set to TRUE, then the Ethernet driver shall call Det\_ReportError with error

The Ethernet driver provide the possibility to configure queues for transmission ([EthC](#page-175-1)[trlConfigIngressQueue](#page-175-1)) and for reception ([EthCtrlConfigEgressQueue](#page-151-1)) of Ethernet frames. A single Ethernet controller is represented as [EthCtrlConfig](#page-128-0). An [EthCtrlConfig](#page-128-0) could have multiple queues configured. A queue exist of elements.

35 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

[TransferThreshold](#page-129-0).

<span id="page-34-1"></span>**[SWS\_Eth\_00319]**

memcpy).c

<span id="page-34-2"></span>**[SWS\_Eth\_00320]**

<span id="page-34-0"></span>**7.1.7 Queue handling**

*Status:* DRAFT

*Status:* DRAFT

in the context of the calling upper layer.

to release the [EthCtrlConfigIngressQueue](#page-175-1) element

*Upstream requirements:* [SRS\\_Eth\\_00172,](#page-19-2) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

*Upstream requirements:* [SRS\\_Eth\\_00172,](#page-19-2) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

code [ETH\\_E\\_HW\\_SUPPORTED\\_DATA\\_TRANSFER\\_REJECTED](#page-69-6)c

Note:

One element hold one Ethernet frame. The size of an element is configured with [EthC](#page-152-0)[trlConfigEgressQueueBufLenByte](#page-152-0) in bytes. The total amount elements of one queue is configured with [EthCtrlConfigEgressQueueBufTotal](#page-152-1). Thus, the total size in bytes of one queue is calculated as [EthCtrlConfigEgressQueueBufLen-](#page-152-0)[Byte](#page-152-0) multiplied with [EthCtrlConfigEgressQueueBufTotal](#page-152-1). The following subchapters describe the specific properties of [EthCtrlConfigIngressQueue](#page-175-1)s and

An [EthCtrlConfig](#page-128-0) could have 1 or more [EthCtrlConfigIngressQueue](#page-175-1)s configured. For each [EthCtrlConfigIngressQueue](#page-175-1) a [EthCtrlConfigIn](#page-179-0)[gressQueueSortingType](#page-179-0) could be assigned. [EthCtrlConfigIngressQueue-](#page-179-0)[SortingType](#page-179-0) represents a Ethernet frame attribute used as filter to identify received Ethernet frame. Ethernet frames attributes of the received Ethernet frame which match to the configured [EthCtrlConfigIngressQueueSortingType](#page-179-0) of [EthCtrlCon](#page-175-1)[figIngressQueue](#page-175-1) are sorted in that [EthCtrlConfigIngressQueue](#page-175-1). The follow-

• Destination MAC address ([EthCtrlIngressQueueSortingMacDestina-](#page-180-0)

• VLAN priority ([EthCtrlIngressQueueSortingVlanPriorityAssign-](#page-181-1)

• EtherType ([EthCtrlIngressQueueSortingEtherTypeAssignment](#page-179-1))

dThe configured [EthCtrlConfigIngressQueueSortingType](#page-179-0) of an [EthCtrl-](#page-175-1)[ConfigIngressQueue](#page-175-1) shall be applied as filter on an Ethernet frame to identify a match. If a match is identified, then this Ethernet frame shall be enqueued in the af-

dIf an Ethernet frame could not be identified as match to be enqueued in any configured [EthCtrlConfigIngressQueue](#page-175-1) at the same Ethernet controller, then the Ethernet frame shall be dropped, and, if [EthDevErrorDetect](#page-199-0) is set to TRUE, the Ethernet driver shall call Det\_ReportError with the error code [ETH\\_E\\_NO\\_MATCH-](#page-69-7)

36 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

• VLAN-ID ([EthCtrlIngressQueueSortingVlanIdAssignment](#page-181-0))

*Upstream requirements:* [SRS\\_Eth\\_00171,](#page-19-3) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

*Upstream requirements:* [SRS\\_Eth\\_00171,](#page-19-3) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

[EthCtrlConfigEgressQueue](#page-151-1)s.

ing sorting types are supported:

[tionAssignment](#page-180-0))

*Status:* DRAFT

*Status:* DRAFT

fected [EthCtrlConfigIngressQueue](#page-175-1).c

[ING\\_INGRESS\\_QUEUE\\_IDENTIFIED](#page-69-7).c

[ment](#page-181-1))

<span id="page-35-1"></span>**[SWS\_Eth\_00331]**

<span id="page-35-2"></span>**[SWS\_Eth\_00332]**

<span id="page-35-0"></span>**7.1.7.1 Ingress queue**

Example: If a [EthCtrlConfigIngressQueue](#page-175-1) has [EthCtrlIngressQueueSort](#page-181-0)[ingVlanIdAssignment](#page-181-0) set to 0x0FF (12bit value), then all receiving Ethernet frames, where VLAN-ID is set to 0x0FF are enqueued in this [EthCtrlConfigIn-](#page-175-1)

If multiple queues configured at the same [EthCtrlConfigIngressQueue](#page-175-1) with different [EthCtrlConfigIngressQueueSortingType](#page-179-0)s, then the Ethernet controller need an prioritization in which order the sorting type should be applied to identify a match. Therefore a sorting priority has to be configured [EthCtrlConfigIn](#page-169-0)[gressQueueSortingPriority](#page-169-0). If no match is found for an receiving Ethernet

• [EthCtrlConfigIngressQueue](#page-175-1) A has [EthCtrlIngressQueueSort-](#page-181-0)

• [EthCtrlConfigIngressQueue](#page-175-1) B has [EthCtrlIngressQueue-](#page-179-1)

• An Ethernet frame with EtherType set to 0x22F0 is sorted in [EthCtrlConfig-](#page-175-1)

• An Ethernet frame with EtherType set to 0x8100 and VLAN-ID set 0x0FF is sorted

• An Ethernet frame with EtherType set to 0x8100 and VLAN-ID set 0x001 is

dIf an [EthCtrlConfigIngress](#page-168-1) of the same Ethernet controller have at least two [EthCtrlConfigIngressQueue](#page-175-1)s with different [EthCtrlConfigIngressQueue-](#page-179-0)[SortingType](#page-179-0)s configured, then a [EthCtrlConfigIngressQueueSortingPri](#page-169-0)[ority](#page-169-0) shall be configured where the configured [EthCtrlConfigIngressQueue-](#page-179-0)

37 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

[SortingEtherTypeAssignment](#page-179-1) set to 0x22F0 (AVTP EtherType)

[gressQueue](#page-175-1)

Example

Configuration:

Expected runtime behavior:

[IngressQueue](#page-175-1) A

<span id="page-36-0"></span>**[SWS\_Eth\_CONSTR\_00005]** *Status:* DRAFT

[SortingType](#page-179-0) are prioritized.c

dropped

frame, the Ethernet frame will be dropped.

[ingVlanIdAssignment](#page-181-0) set to 0x0FF (12bit value)

• [SortingPriorityEtherTypeAssignment](#page-170-0) has priority 0

*Upstream requirements:* [SRS\\_Eth\\_00171,](#page-19-3) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

• [SortingPriorityVlanIdAssignment](#page-171-0) has priority 1

in [EthCtrlConfigIngressQueue](#page-175-1) B

<span id="page-37-1"></span>**[SWS\_Eth\_CONSTR\_00006]** *Status:* DRAFT

<span id="page-37-0"></span>**[SWS\_Eth\_00325]**

*Status:* DRAFT

<span id="page-37-2"></span>**[SWS\_Eth\_CONSTR\_00007]** *Status:* DRAFT

[gressQueueSortingPriority](#page-169-0).c

<span id="page-37-3"></span>**[SWS\_Eth\_CONSTR\_00008]** *Status:* DRAFT

EtherType configured to 0x22F0) are invalid.

ing [EthCtrlConfigIngressQueueSortingType](#page-179-0).c

*Upstream requirements:* [SRS\\_Eth\\_00171,](#page-19-3) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

*Upstream requirements:* [SRS\\_Eth\\_00171,](#page-19-3) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

*Upstream requirements:* [SRS\\_Eth\\_00171,](#page-19-3) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

*Upstream requirements:* [SRS\\_Eth\\_00171,](#page-19-3) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

no [EthCtrlConfigIngressQueueSortingType](#page-179-0)s configured.c

frames are added which could not be sorted in other ingress queues.

dAn Ethernet Controller shall have at most one [EthCtrlConfigIngressQueue](#page-175-1) with

Note: Multiple [EthCtrlConfigIngressQueue](#page-175-1) with the same value of [EthCtrl-](#page-179-0)[ConfigIngressQueueSortingType](#page-179-0) (e.g. two egress queues with sorting type

dIf an [EthCtrlConfig](#page-128-0) have multiple [EthCtrlConfigIngressQueue](#page-175-1)s with different [EthCtrlConfigIngressQueueSortingType](#page-179-0)s configured, then the [EthCtrl-](#page-179-0)[ConfigIngressQueueSortingType](#page-179-0) with the highest priority [EthCtrlConfigIn](#page-169-0)[gressQueueSortingPriority](#page-169-0) shall be applied to identify a match for this Ethernet frame. If no match could be identified, proceed in descending order with the next sort-

dAn [EthCtrlConfigIngressQueue](#page-175-1) with no [EthCtrlConfigIngressQueue-](#page-179-0)[SortingType](#page-179-0) configured, shall always have the lowest [EthCtrlConfigIn-](#page-169-0)

dAn [EthCtrlConfig](#page-128-0) shall have at most one [EthCtrlConfigIngressQueue](#page-175-1) with

Note: A [EthCtrlConfigIngressQueue](#page-175-1) with no [EthCtrlConfigIngressQueue-](#page-179-0)[SortingType](#page-179-0) configured, could be used as default ingress queue where all Ethernet

The Ethernet driver provide the possibility to configure the enqueueing behavior if an Ethernet controller is identified as matching Ethernet frame and all elements of the affected [EthCtrlConfigIngressQueue](#page-175-1) are occupied. Either the Ethernet controller discard the Ethernet frame or the eldest available Ethernet frame in this [EthCtrlCon](#page-175-1)[figIngressQueue](#page-175-1), which is not processed for reception, is overwritten. For some

38 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

the same value of [EthCtrlConfigIngressQueueSortingType](#page-179-0) configuredc

use cases it may be beneficial to allow overwriting of existing Ethernet frames (e.g.

dIf an Ethernet frame is identified to match an [EthCtrlConfigIngressQueueSort](#page-179-0)[ingType](#page-179-0) of an [EthCtrlConfigIngressQueue](#page-175-1) at an particular Ethernet controller, all elements of this [EthCtrlConfigIngressQueue](#page-175-1) are occupied and [EthCtrlCon](#page-178-0)[figIngressQueueOverwriteEnabled](#page-178-0) of this [EthCtrlConfigIngressQueue](#page-175-1) is set to FALSE, then this Ethernet frame shall be discarded and a runtime error with error

dIf an Ethernet frame is identified to match an [EthCtrlConfigIngressQueueSort](#page-179-0)[ingType](#page-179-0) of an [EthCtrlConfigIngressQueue](#page-175-1) at an particular Ethernet controller, all elements of this [EthCtrlConfigIngressQueue](#page-175-1) are occupied and [EthCtrlCon](#page-178-0)[figIngressQueueOverwriteEnabled](#page-178-0) of this [EthCtrlConfigIngressQueue](#page-175-1) is set to TRUE, then this Ethernet frame shall be enqueued by overwriting the [EthCtrl-](#page-175-1)[ConfigIngressQueue](#page-175-1) element where the eldest Ethernet frame reside which is not

An Ethernet controller receive an Ethernet frame, try to find a matching ingress queue and if an matching queue is found, enqueue this Ethernet frame in the according Ethernet ingress queue. An enqueuing of an Ethernet frame could be signaled as interrupt or the upper layer of the Ethernet driver is polling the ingress queues. Independent on the approach either "interrupt driven" or "polling", the communication stack need to dequeue the received Ethernet frames from the configures ingress queues. Therefore a so-called "ingress queue handler" is needed. An ingress queue handler is implementation specific. The Ethernet driver provide the possibility to configure polling and interrupt driven approaches, and to define an entry where to implement the ingress

The following points summarize the possibility how [EthCtrlConfigIngressQueue](#page-175-1)s

39 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

• Interrupt driven approach by setting EthCtrlEnableRxInterrupt to TRUE: enqueuing of an Ethernet frame at any [EthCtrlConfigIngressQueue](#page-175-1) of the same Ethernet controller, signal an receive interrupt. A ingress queue handler is

*Upstream requirements:* [SRS\\_Eth\\_00171,](#page-19-3) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

*Upstream requirements:* [SRS\\_Eth\\_00171,](#page-19-3) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

code ETH\_E\_INGRESS\_QUEUE\_OCCUPIED shall be reported.c

audio streaming).

<span id="page-38-0"></span>**[SWS\_Eth\_00334]**

<span id="page-38-1"></span>**[SWS\_Eth\_00335]**

locked for reception.c

queue handler.

could be processed:

*Status:* DRAFT

*Status:* DRAFT

**7.1.7.1.1 Ingress queue handler**

executed in the context of the ISR.

• Interrupt and polling driven approach by setting EthCtrlEnableRxInterrupt to FALSE and for specific [EthCtrlConfigIngressQueue](#page-175-1)s, [EthC](#page-178-1)[trlEnableIngressQueueInterrupt](#page-178-1) to TRUE: enqueuing of an Ethernet frame at specific [EthCtrlConfigIngressQueue](#page-175-1)s signal an receive interrupt. An ingress queue handler is executed in the context of the ISR. The remaining [EthCtrlConfigIngressQueue](#page-175-1)s are polled in the context of the EthIf\_RxMainFunction. An ingress queue handler is executed in the con-

• Polling specific and polling driven approach by setting EthCtrlEnableRxInterrupt to FALSE and for specific [EthCtrlConfigIngressQueue](#page-175-1)s configure a [EthCtrlConfigIngressQueueHandlerFunction](#page-177-0): Ethernet frame at specific [EthCtrlConfigIngressQueue](#page-175-1)s are polled in the configured [EthC](#page-177-0)[trlConfigIngressQueueHandlerFunction](#page-177-0). An ingress queue handler is executed in each configured [EthCtrlConfigIngressQueueHandlerFunc](#page-177-0)[tion](#page-177-0). The [EthCtrlConfigIngressQueueHandlerFunction](#page-177-0) may scheduled by a CDD according to an external hardware unit (e.g. media clock). The remaining [EthCtrlConfigIngressQueue](#page-175-1)s are polled in the context of the EthIf\_RxMainFunction. An ingress queue handler is executed in the con-

• Polling specific and polling driven approach by setting EthCtrlEnableRx-Interrupt to FALSE and for specific [EthCtrlConfigIngressQueue](#page-175-1)s configure at an EthIfPhysController multiple EthIfPhysCtrlRxMainFunctionIngressProcessing which could reference multiple [EthCtrlConfig-](#page-175-1)[IngressQueue](#page-175-1)s. An ingress queue handler is executed in each configured EthIf\_MainFunctionRx\_<IngressQueueProcessing ShortName>. The remaining [EthCtrlConfigIngressQueue](#page-175-1)s are polled in the context of the EthIf\_RxMainFunction. An ingress queue handler is executed in the con-

text of the EthIf\_RxMainFunction

text of the EthIf\_RxMainFunction

text of the EthIf\_RxMainFunction

*Upstream requirements:* [SRS\\_Eth\\_00171,](#page-19-3) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

*Upstream requirements:* [SRS\\_Eth\\_00171,](#page-19-3) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

dAn [EthCtrlConfigIngressQueue](#page-175-1) with [EthCtrlConfigIngressQueueHan](#page-177-0)[dlerFunction](#page-177-0) configured, shall be processed in the context of the generated ingress

dAn [EthCtrlConfigIngressQueue](#page-175-1) with [EthCtrlEnableIngressQueueInter](#page-178-1)[rupt](#page-178-1) set to TRUE, shall be processed in the context of the signaled interrupt service

40 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-39-0"></span>**[SWS\_Eth\_00333]**

*Status:* DRAFT

*Status:* DRAFT

queue handler function.c

<span id="page-39-1"></span>**[SWS\_Eth\_00336]**

routine.c

Ingress queues, which are polled by the upper layer (e.g. EthIf), call [Eth\\_Receive](#page-115-1) to

dThe function shall read the next frame from the receive buffers. The function passes the received frame to the Ethernet interface using the callback function EthIf\_RxIndi-

dA call of [Eth\\_Receive](#page-115-1) shall read the next frame from the receive buffers. The function passes the received frame to the Ethernet interface using the callback function Eth

An [EthCtrlConfig](#page-128-0) could have 1 or more [EthCtrlConfigEgressQueue](#page-151-1)s configured. For each [EthCtrlConfigEgressQueue](#page-151-1) a [EthCtrlConfigEgressQueue-](#page-153-1)[SortingType](#page-153-1) could be assigned. [EthCtrlConfigEgressQueueSortingType](#page-153-1) contains [EthCtrlConfigEgressQueueSortingEntry](#page-154-1) which represents a field of the sorting filter to transmit an Ethernet frame. Ethernet frames attributes of the transmitted Ethernet frame which match to the configured [EthCtrlConfigE](#page-154-1)[gressQueueSortingEntry](#page-154-1) of [EthCtrlConfigEgressQueue](#page-151-1) are sorted in that [EthCtrlConfigEgressQueue](#page-151-1). The following attributes are defining the sorting type

If\_RxIndication and indicates if there are more frames in the receive buffers.c

• Sorting Key ([EthCtrlConfigEgressQueueSortingKey](#page-155-0))

• Sorting Mask ([EthCtrlConfigEgressQueueSortingMask](#page-155-1))

• Sorting Size ([EthCtrlConfigEgressQueueSortingSize](#page-156-0))

• Sorting Offset ([EthCtrlConfigEgressQueueSortingOffset](#page-156-1))

Note: [EthCtrlConfigEgressQueueSortingType](#page-153-1) is optional for at most one [EthCtrlConfigEgressQueue](#page-151-1) at the same [EthCtrlConfig](#page-128-0) (see

41 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

cation and indicates if there are more frames in the receive buffers.c

enqueue Ethernet frames.

<span id="page-40-1"></span>**[SWS\_Eth\_00096]** *Status:* OBSOLETE

<span id="page-40-2"></span>**[SWS\_Eth\_00337]** *Status:* DRAFT

<span id="page-40-0"></span>**7.1.7.2 Egress queue**

[\[SWS\\_Eth\\_CONSTR\\_00020\]](#page-42-0)).

:

<span id="page-41-0"></span>**[SWS\_Eth\_00415] Apply [EthCtrlConfigEgressQueueSortingEntry](#page-154-1) of an**

dThe configured [EthCtrlConfigEgressQueueSortingEntry](#page-154-1) of an [EthCtrl-](#page-151-1)[ConfigEgressQueue](#page-151-1) shall be applied as filter on an Ethernet frame to identify a match. If a match is identified, then this Ethernet frame shall be enqueued in the af-

<span id="page-41-1"></span>**[SWS\_Eth\_00416] Error handling if an Ethernet frame could not be identified as**

dIf an Ethernet frame could not be identified as match to be enqueued in any configured [EthCtrlConfigEgressQueue](#page-151-1) at the same Ethernet controller, then the Ethernet frame shall be dropped and a runtime error with error code ETH\_E\_NO\_MATCHING\_-

<span id="page-41-3"></span>**[SWS\_Eth\_CONSTR\_00018] Prioritization of [EthCtrlConfigEgressQueue](#page-151-1)s to**

dIf an [EthCtrlConfigEgress](#page-146-1) of the same Ethernet controller have at least two [EthCtrlConfigEgressQueue](#page-151-1)s with different [EthCtrlConfigEgressQueue-](#page-153-1)[SortingType](#page-153-1)s configured, then it will be prioritized as per [EthCtrlConfigE-](#page-154-1)

<span id="page-41-2"></span>**[SWS\_Eth\_00417] Indentifiaction of an [EthCtrlConfigEgressQueue](#page-151-1) match**

dIf an [EthCtrlConfig](#page-128-0) have multiple [EthCtrlConfigEgressQueue](#page-151-1)s configured, then the [EthCtrlConfigEgressQueueSortingType](#page-153-1) with the highest priority i.e. lowest index of [EthCtrlConfigEgressQueueSortingEntry](#page-154-1) shall be applied to identify a match for this Ethernet frame. If no match could be identified, proceed in descending order with the next sorting [EthCtrlConfigEgressQueueSortingType](#page-153-1).c

<span id="page-41-4"></span>**[SWS\_Eth\_CONSTR\_00019] [EthCtrlConfigEgressQueue](#page-151-1) with no [EthCtrl-](#page-153-1)**

dAn [EthCtrlConfigEgressQueue](#page-151-1) with no [EthCtrlConfigEgressQueueSort](#page-153-1)[ingType](#page-153-1) configured, shall always have the lowest priority i.e. highest index of [EthC-](#page-154-1)

42 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

*Upstream requirements:* [SRS\\_Eth\\_00171,](#page-19-3) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

*Upstream requirements:* [SRS\\_Eth\\_00171,](#page-19-3) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

*Upstream requirements:* [SRS\\_Eth\\_00171,](#page-19-3) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

[gressQueueSortingEntry](#page-154-1), a lower index being the higher priority.c

*Upstream requirements:* [SRS\\_Eth\\_00171,](#page-19-3) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

*Upstream requirements:* [SRS\\_Eth\\_00171,](#page-19-3) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

**[EthCtrlConfigEgressQueue](#page-151-1) on an Ethernet frame**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

fected [EthCtrlConfigEgressQueue](#page-151-1).c

**match for an [EthCtrlConfigEgressQueue](#page-151-1)**

EGRESS\_QUEUE\_IDENTIFIED shall be reported.c

**identify a match for enqueueing an Ethernet frame**

**[ConfigEgressQueueSortingType](#page-153-1) configured**

[trlConfigEgressQueueSortingEntry](#page-154-1).c

<span id="page-42-0"></span>**[SWS\_Eth\_CONSTR\_00020] [EthCtrlConfigEgressQueue](#page-151-1) with no [EthCtrl-](#page-153-1)**

dAn [EthCtrlConfig](#page-128-0) shall have at most one [EthCtrlConfigEgressQueue](#page-151-1) with no

Note: A [EthCtrlConfigEgressQueue](#page-151-1) with no [EthCtrlConfigEgressQueue-](#page-153-1)[SortingType](#page-153-1) configured, could be used as default egress queue where all Ethernet

Ethernet frames are enqueued in egress queues according to their priority assignment. A Ethernet frame stay in the egress queue as long as the so-called [EthCtrlCon](#page-164-2)[figScheduler](#page-164-2) select an Ethernet frame for transmission. Each egress queue (see [EthCtrlConfigEgressQueue](#page-151-1)) has to configure the algorithm to select the Ethernet frames for transmission. Therefore each egress queue has an mandatory sub container [EthCtrlConfigEgressQueueTransmissionSelection](#page-157-1). [EthCtrlCon](#page-157-1)[figEgressQueueTransmissionSelection](#page-157-1) defines the selection algorithm via [EthCtrlConfigEgressQueueTransmissionSelectionAlgorithm](#page-158-0) (e.g. credit based shaper, asynchronous traffic shaper ... a.s.o.). Each [EthCtrlConfigE](#page-151-1)[gressQueue](#page-151-1) is connected to an egress scheduler. The egress scheduler has to schedule all connected egress queues. Each egress scheduler has an mandatory sub container [EthCtrlConfigScheduler](#page-164-2) which defines the scheduler algorithm via [EthCtrlConfigSchedulerAlgorithm](#page-164-3) (e.g. strict priority). Multiple egress schedulers at the same EthCtrl could be configured and connected in an cascaded manner. Thus, the output of an egress scheduler is used as an input for the sub sequential

egress scheduler. [Figure](#page-43-0) [7.5](#page-43-0) shows examples for an egress port structure.

43 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**[ConfigEgressQueueSortingType](#page-153-1) per [EthCtrlConfig](#page-128-0)**

[EthCtrlConfigEgressQueueSortingType](#page-153-1)s configured.c

**7.1.7.2.1 Egress - shapers and transmission selection**

*Upstream requirements:* [SRS\\_Eth\\_00171,](#page-19-3) [SRS\\_BSW\\_00350,](#page-17-3) [SRS\\_BSW\\_00386](#page-17-4)

frames are added which could not be sorted in other egress queues.

*Status:* DRAFT

<span id="page-43-0"></span>**Figure 7.5: Examples for an egress structure at an EthCtrl**

The egress scheduler algorithm schedule its input (either an egress queue or an egress scheduler) by considering the according properties (e.g. traffic class assignment). Once the egress scheduler algorithm has decided which of its input should be handled, the egress scheduler select an Ethernet frame from the according egress queue

• If the transmission selection algorithm is configured as credit based shaper, then the according egress queue is handled as FIFO. The egress queue has an budget of credits, which is increased in the idle phase and decreased for each transmis-

• If the transmission selection algorithm is configured as asynchronous traffic shaper, then the according egress queue is handled as queue. Each Ethernet frame of the queue has an assigned eligibility time. According the eligibility time

44 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

based on the configured transmission selection algorithm:

sion of Ethernet frame from this egress queue.

a Ethernet frame is selected from this egress queue. The Ethernet frames are not handled according the arrival in this egress queue, but according the assigned

• If the transmission selection algorithm is configured as unshaped, then the ac-

• If the transmission selection algorithm is configured as enhanced traffic shaping,

Note: The parameterization of the egress scheduler in combination with the egress queue at an EthCtrl influences the egress latency for transmission of Ethernet frames

The configuration of the egress schedulers is done with the container [EthCtrl-](#page-164-2)[ConfigScheduler](#page-164-2) and its sub-container [EthCtrlConfigSchedulerPredeces](#page-165-0)[sor](#page-165-0) with multiplicity 1 to \*. Egress scheduler connect its predecessors with the predecessor references [EthCtrlConfigSchedulerPredecessorRef](#page-165-1). An egress scheduler could either have an further egress scheduler or a egress queue as predecessor.

Egress queues are considered as neighboring egress queues if the are referenced by the same [EthCtrlConfigScheduler](#page-164-2) via [EthCtrlConfigSchedulerPredeces](#page-165-1)[sorRef](#page-165-1). The composition of an egress queue(s) and its direct connected [EthCtrl-](#page-164-2)[ConfigScheduler](#page-164-2) form an Ethernet frame processing unit, where its output is used as input to the connected successor. The very last successor at an [EthCtrlCon](#page-146-1)[figEgress](#page-146-1) is always an [EthCtrlConfigScheduler](#page-164-2) referenced via [EthCtrlCon-](#page-147-0)

Please note, the configured egress structure is an configuration model and does not

dEgress queues shall be considered as neighboring egress queues if they are referenced by the same [EthCtrlConfigScheduler](#page-164-2) via [EthCtrlConfigScheduler-](#page-165-1)

<span id="page-44-0"></span>**[SWS\_Eth\_00401] Ethernet frame handling according the configured transmis-**

dIf an Ethernet frame is added to an [EthCtrlConfigEgressQueue](#page-151-1), then the Ethernet controller shall handle this Ethernet frame according the configured transmission selection algorithm ([EthCtrlConfigEgressQueueTransmissionSelection](#page-157-1)) of

45 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

reflect the hardware implementation at an egress of an Ethernet controller.

<span id="page-44-1"></span>**[SWS\_Eth\_CONSTR\_00013] Definition of neighboring egress queues**

*Upstream requirements:* [SRS\\_Eth\\_00177,](#page-19-4) [SRS\\_Eth\\_00184](#page-19-5)

*Upstream requirements:* [SRS\\_Eth\\_00177,](#page-19-4) [SRS\\_Eth\\_00184](#page-19-5)

eligibility time which has been added

via this EthCtrl.

[figEgressLastSchedulerRef](#page-147-0).

*Status:* DRAFT

[PredecessorRef](#page-165-1).c

**son selection algorithm**

*Status:* DRAFT

cording egress queue is handled as FIFO

then the according egress queue is handled as queue

this [EthCtrlConfigEgressQueue](#page-151-1) and with respect to the configured egress structure ([EthCtrlConfigScheduler](#page-164-2), [EthCtrlConfigSchedulerPredecessor](#page-165-0)) of

As mentioned before [EthCtrlConfigScheduler](#page-164-2) select Ethernet frames which are offered to be transmitted by the [EthCtrlConfigEgressQueue](#page-151-1) based on the configured [EthCtrlConfigEgressQueueTransmissionSelectionAlgorithm](#page-158-0). The [EthCtrlConfigScheduler](#page-164-2) examine each of its incoming predecessor [EthCtrl-](#page-151-1)[ConfigEgressQueue](#page-151-1), starting with the [EthCtrlConfigEgressQueue](#page-151-1) where the highest priority is assigned and proceed in descending order. This scheduling process highly depends on the configuration of the [EthCtrlConfigSchedulerAlgorithm](#page-164-3), the [EthCtrlConfigEgressQueueTransmissionSelectionAlgorithm](#page-158-0) of each

The configuration supports the following [EthCtrlConfigSchedulerAlgorithm](#page-164-3)s:

egress queue or by scheduling the next egress queue in descending order.

dIf an [EthCtrlConfigSchedulerAlgorithm](#page-164-3) is configured with [ETH\\_SCHED-](#page-164-4)[ULER\\_STRICT\\_PRIORITY](#page-164-4), then the egress scheduler shall always select a relevant egress queue with the highest assigned priority, that offers an emission opportunity to

46 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

• [ETH\\_SCHEDULER\\_ENHANCED\\_TRAFFIC\\_SHAPER](#page-164-5): The egress scheduler starts with the [EthCtrlConfigEgressQueue](#page-151-1) where the highest priority is assigned and proceed in descending order. If reaching the last relevant egress queue, the scheduling algorithm continues with the egress queue where the highest priority is assigned. This round robin scheduling strictly keeps the order of the scheduled

• [ETH\\_SCHEDULER\\_STRICT\\_PRIORITY](#page-164-4): The egress scheduler always selects a relevant egress queue with the highest assigned priority, that offers an emission opportunity to dequeue an Ethernet frame. After each dequeued Ethernet frame the scheduling algorithm checks for current available offers of an egress queue with a higher assigned priority before proceeding. If no other egress queue with a higher assigned priority offers an emission opportunity the scheduling algorithm proceeds by either dequeueing further Ethernet frames of the current processed

the corresponding Ethernet controller egress ([EthCtrlConfigEgress](#page-146-1))c

**7.1.7.2.2 Details on egress scheduler**

relevant egress queue and the egress structure.

relevant egress queues.

*Status:* DRAFT

dequeue an Ethernet frame.c

<span id="page-45-0"></span>**[SWS\_Eth\_00402] Scheduling with strict priority**

*Upstream requirements:* [SRS\\_Eth\\_00177,](#page-19-4) [SRS\\_Eth\\_00184](#page-19-5)

<span id="page-46-0"></span>**[SWS\_Eth\_00403] Scheduling with enhandced traffic shaping**

dIf an [EthCtrlConfigSchedulerAlgorithm](#page-164-3) is configured with [ETH\\_SCHED-](#page-164-5)[ULER\\_ENHANCED\\_TRAFFIC\\_SHAPER](#page-164-5), then the egress scheduler shall start with the egress queue where the highest priority is assigned and proceed in descending order. If reaching the last relevant egress queue, the scheduling algorithm shall continue with

The [EthCtrlConfigEgressQueueTransmissionSelectionAlgorithm](#page-158-0) and the according configuration defines the amount of Ethernet frames which are dequeued, if

<span id="page-46-1"></span>**[SWS\_Eth\_00404] Dequeueing Ethernet frames with strict priority scheduling**

dIf an [EthCtrlConfigSchedulerAlgorithm](#page-164-3) is configured with [ETH\\_SCHED-](#page-164-4)[ULER\\_STRICT\\_PRIORITY](#page-164-4) and a relevant egress queue is selected that offers an emission opportunity, then the egress scheduler shall dequeue Ethernet frames from

<span id="page-46-2"></span>**[SWS\_Eth\_00405] Emission opportunity suspension with strict priority schedul-**

dIf an [EthCtrlConfigSchedulerAlgorithm](#page-164-3) is configured with [ETH\\_SCHED-](#page-164-4)[ULER\\_STRICT\\_PRIORITY](#page-164-4) and the connected egress queue is dequeued by the [EthCtrlConfigScheduler](#page-164-2), then a connected egress queue shall suspend its emission opportunity in dependency to the configured [EthCtrlConfigEgressQueue-](#page-158-0)

• If set to [ETH\\_TRANSMISSION\\_SELECTION\\_UNSHAPED](#page-158-1), then the emission op-

• If set to [ETH\\_TRANSMISSION\\_SELECTION\\_CBS](#page-158-2), then the emission opportunity

47 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

portunity is suspended if no Ethernet frame resides in the egress queue

is suspended if the credit of this egress queue is equal or lower than 0

[TransmissionSelectionAlgorithm](#page-158-0) according the following conditions:

• an egress queue with a higher priority offers an emission opportunity

• the emission offer opportunity of this egress queue is suspended

• no further Ethernet frames are available in this egress queue

*Upstream requirements:* [SRS\\_Eth\\_00177,](#page-19-4) [SRS\\_Eth\\_00184](#page-19-5)

the egress queue where the highest priority is assigned.c

the egress scheduler select an relevant egress queue.

*Upstream requirements:* [SRS\\_Eth\\_00177,](#page-19-4) [SRS\\_Eth\\_00184](#page-19-5)

*Upstream requirements:* [SRS\\_Eth\\_00177,](#page-19-4) [SRS\\_Eth\\_00184](#page-19-5)

this egress queue until either of the following conditions is valid:

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

c

**ing**

• If set to [ETH\\_TRANSMISSION\\_SELECTION\\_ATS](#page-158-3), then the emission opportunity is suspended if all Ethernet frames are dequeued which are eligible for transmis-

• If set to [ETH\\_TRANSMISSION\\_SELECTION\\_ETS](#page-158-4), then the emission opportunity

[TRANSMISSION\\_SELECTION\\_ETS](#page-158-4) resume its emission opportunity

Please note: It is recommended to use [ETH\\_TRANSMISSION\\_SELECTION\\_UN-](#page-158-1)[SHAPED](#page-158-1) for egress queues, where the application design of the ECU ensure limited amount of Ethernet frames. Otherwise Ethernet frames in egress queues assigned to

<span id="page-47-0"></span>**[SWS\_Eth\_00406] Emission opportunity suspension with enhanced traffic shap-**

dIf an [EthCtrlConfigSchedulerAlgorithm](#page-164-3) is configured with [ETH\\_SCHED-](#page-164-5)[ULER\\_ENHANCED\\_TRAFFIC\\_SHAPER](#page-164-5) and the connected egress queue is dequeued by the [EthCtrlConfigScheduler](#page-164-2), then a connected egress queue shall suspend its emission opportunity in dependency to the configured [EthCtrlConfigE](#page-158-0)[gressQueueTransmissionSelectionAlgorithm](#page-158-0) according the following condi-

• If set to [ETH\\_TRANSMISSION\\_SELECTION\\_ETS](#page-158-4), then the emission opportunity

[TRANSMISSION\\_SELECTION\\_ETS](#page-158-4) resume its emission opportunity

An [EthCtrlConfigScheduler](#page-164-2) where the [EthCtrlConfigSchedulerAlgo](#page-164-3)[rithm](#page-164-3) is configured to [ETH\\_SCHEDULER\\_ENHANCED\\_TRAFFIC\\_SHAPER](#page-164-5) could only handle egress queues where the [EthCtrlConfigEgressQueueTransmissionS](#page-158-0)[electionAlgorithm](#page-158-0) are configured to [ETH\\_TRANSMISSION\\_SELECTION\\_ETS](#page-158-4). An

48 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**–** no further Ethernet frames resides in this egress queue

**–** if the configured limit (either in weight or in percent of the available bandwidth see ([EthCtrlConfigEgressQueueTransmissionSelectionETS](#page-159-0))) exceeds and at least one neighboring egress queue configured to [ETH\\_-](#page-158-4)

**–** no further Ethernet frames resides in this egress queue

**–** if the configured limit (either in weight or in percent of the available bandwidth see ([EthCtrlConfigEgressQueueTransmissionSelectionETS](#page-159-0))) exceeds and at least one neighboring egress queue configured to [ETH\\_-](#page-158-4)

is suspended under either the following conditions:

lower priorities may be confronted with high transmission delay.

is suspended under either the following conditions:

*Upstream requirements:* [SRS\\_Eth\\_00177,](#page-19-4) [SRS\\_Eth\\_00184](#page-19-5)

sion

c

**ing**

tions:

c

*Status:* DRAFT

egress queue configured with [ETH\\_SCHEDULER\\_ENHANCED\\_TRAFFIC\\_SHAPER](#page-164-5) as its [EthCtrlConfigSchedulerAlgorithm](#page-164-3) need to have at least one neighboring egress queue with the same [EthCtrlConfigSchedulerAlgorithm](#page-164-3). An [EthC](#page-164-2)[trlConfigScheduler](#page-164-2) where the [EthCtrlConfigSchedulerAlgorithm](#page-164-3) is configured to [ETH\\_SCHEDULER\\_ENHANCED\\_TRAFFIC\\_SHAPER](#page-164-5) shape the traffic of all direct connected egress queues to get an fair bandwidth distribution in traffic congestion

<span id="page-48-0"></span>**[SWS\_Eth\_CONSTR\_00014] Egress configuration constraint for scheduling with**

dA configuration where an [EthCtrlConfigScheduler](#page-164-2) has set the [EthCtrl-](#page-164-3)[ConfigSchedulerAlgorithm](#page-164-3) to [ETH\\_SCHEDULER\\_ENHANCED\\_TRAFFIC\\_SHAPER](#page-164-5) shall support to have egress queues with [EthCtrlConfigEgressQueueTrans](#page-158-0)[missionSelectionAlgorithm](#page-158-0) set to [ETH\\_TRANSMISSION\\_SELECTION\\_ETS](#page-158-4). All other [EthCtrlConfigEgressQueueTransmissionSelectionAlgorithm](#page-158-0)s are not supported in combination with [EthCtrlConfigScheduler](#page-164-2) set to [ETH\\_SCHED-](#page-164-5)

<span id="page-48-1"></span>**[SWS\_Eth\_CONSTR\_00015] Enhanded traffic shaping require at least to egress**

dA configuration where an [EthCtrlConfigScheduler](#page-164-2) has set the [EthCtrl-](#page-164-3)[ConfigSchedulerAlgorithm](#page-164-3) to [ETH\\_SCHEDULER\\_ENHANCED\\_TRAFFIC\\_SHAPER](#page-164-5) shall have at least two egress queues with [EthCtrlConfigEgressQueueTrans](#page-158-0)[missionSelectionAlgorithm](#page-158-0) set to [ETH\\_TRANSMISSION\\_SELECTION\\_ETS](#page-158-4) as

The combination of [EthCtrlConfigScheduler](#page-164-2) set the [EthCtrlConfigSched](#page-164-3)[ulerAlgorithm](#page-164-3) to [ETH\\_SCHEDULER\\_ENHANCED\\_TRAFFIC\\_SHAPER](#page-164-5) and egress queues with [EthCtrlConfigEgressQueueTransmissionSelectionAlgorithm](#page-158-0) set to [ETH\\_TRANSMISSION\\_SELECTION\\_ETS](#page-158-4) realize round-robin network traffic handling. The available bandwidth for transmission of enqueued Ethernet frames of the configured egress queues, are configured per egress queue via [EthCtrlConfigE](#page-159-0)[gressQueueTransmissionSelectionETS](#page-159-0). The configuration supports the follow-

• configuration of available bandwidth as weights of Ethernet frames via [EthCtr-](#page-160-1)

• configuration of available bandwidth in percent via [EthCtrlETSConfigAvail-](#page-159-1)

49 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

[lETSConfigAvailableBandwidthInWeightValue](#page-160-1)

scenarios where at least two egress queues resume the emission opportunity.

**enhanced traffic shaping** *Status:* DRAFT

**queues**

ing options:

*Upstream requirements:* [SRS\\_Eth\\_00177,](#page-19-4) [SRS\\_Eth\\_00184](#page-19-5)

*Upstream requirements:* [SRS\\_Eth\\_00177,](#page-19-4) [SRS\\_Eth\\_00184](#page-19-5)

[ULER\\_ENHANCED\\_TRAFFIC\\_SHAPER](#page-164-5).c

*Status:* DRAFT

direct connected predecessors.c

[ableBandwidthInPercent](#page-159-1)

Independent which configuration variant for [EthCtrlConfigEgressQueueTrans](#page-159-0)[missionSelectionETS](#page-159-0) is used, all egress queues that are scheduled by the same [EthCtrlConfigScheduler](#page-164-2) with [EthCtrlConfigEgressQueueTransmission-](#page-158-0)[SelectionAlgorithm](#page-158-0) set to [ETH\\_TRANSMISSION\\_SELECTION\\_ETS](#page-158-4) should use the same variant of [EthCtrlConfigEgressQueueTransmissionSelectionETS](#page-159-0)

<span id="page-49-0"></span>**[SWS\_Eth\_CONSTR\_00016] Neighboring egress queues need the same variant**

dIf an [EthCtrlConfigScheduler](#page-164-2) is configured with [EthCtrlConfigScheduler-](#page-164-3)[Algorithm](#page-164-3) set to [ETH\\_SCHEDULER\\_ENHANCED\\_TRAFFIC\\_SHAPER](#page-164-5), then all egress queues which are configured for this [EthCtrlConfigScheduler](#page-164-2) shall exclusively use the same configuration of [EthCtrlConfigEgressQueueTransmissionSe-](#page-159-0)

• [EthCtrlETSConfigAvailableBandwidthInWeightValue](#page-160-1): the available bandwidth is configured in weights, where the weights represents the amount

• [EthCtrlETSConfigAvailableBandwidthInPercent](#page-159-1): the available band-

Both configuration variants are based on congestion scenario where all neighboring

The configuration of the available bandwidth in weights as Ethernet frames need to be considered in relation to the emission of all neighboring egress queues. The sum of all configured weights as Ethernet frames across all neighboring egress queues reflect one emission portion of Ethernet frames. If an emission portion of Ethernet frames were processed by an [EthCtrlConfigScheduler](#page-164-2), then the amount of configured weights as Ethernet frames per neighboring egress queue should be enclosed in the emission portion of processed Ethernet frames. Or in other words, the configured available bandwidth in weights as Ethernet frames of each neighboring egress queue should be processed, if an emission portion of Ethernet frames were processed by the

The configuration of the available bandwidth in percent need to be considered in relation to a measurement interval. This interval defines the time slot which is used to calculated the expected emission of each egress at the same [EthCtrlConfigSched-](#page-164-2)

50 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

• [EthCtrlETSConfigAvailableBandwidthInWeightValue](#page-160-1) XOR

• [EthCtrlETSConfigAvailableBandwidthInPercent](#page-159-1)

width per egress queue is configured in percent

The configuration for the ETS traffic shaping allows the following variants:

**of availability bandwidth configuration**

*Upstream requirements:* [SRS\\_Eth\\_00177,](#page-19-4) [SRS\\_Eth\\_00184](#page-19-5)

*Status:* DRAFT

of Ethernet frames

[EthCtrlConfigScheduler](#page-164-2).

[uler](#page-164-2).

egress queues consume their bandwidth.

[lectionETS](#page-159-0):

c

emqueue(n) (7.2)

Note: For both configuration variants count, the order of Ethernet frames, either within one emission portion or within the measurement interval, depends on the implemented scheduler algorithm (e.g. weighted round robin, deficit round robin) and is not defined

<span id="page-50-1"></span>**[SWS\_Eth\_00407] Determination of egress queue emission with available band-**

dIf the available bandwidth of neighboring egress queues configured with [EthCtr](#page-160-1)[lETSConfigAvailableBandwidthInWeightValue](#page-160-1) and all egress queues consume their available bandwidth, then the emission of all neighboring egress queues

*weightqueue n:* [EthCtrlETSConfigAvailableBandwidthInWeightValue](#page-160-1) *config-*

One emission portion is equal to the configured emission of all neighboring egress

*emneighboring queues: emission in unit of Ethernet frames of all neighboring egress queues*

<span id="page-50-0"></span>**[SWS\_Eth\_00408] Amount of Ethernet frames within one emission portion if**

dIf an [EthCtrlConfigSchedulerAlgorithm](#page-164-3) is configured with [ETH\\_SCHED-](#page-164-5)[ULER\\_ENHANCED\\_TRAFFIC\\_SHAPER](#page-164-5) and the [EthCtrlConfigEgressQueue-](#page-159-0)[TransmissionSelectionETS](#page-159-0) is set to [EthCtrlETSConfigAvailableBand](#page-160-1)[widthInWeightValue](#page-160-1) and all neighboring egress queues offers an emission oppertunity during the procession of one emission portion, then the emission portion shall enclose the amount of Ethernet frames of each neighboring egress queue

**available bandwidth in weights is configured as amount of Ethernet frames**

configured via [EthCtrlETSConfigAvailableBandwidthInWeightValue](#page-160-1).c

51 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

X N

n=1

emqueue n[Ethernetframes] = weightqueue n[Ethernetframes] (7.1)

**width configured in weights as amount of Ethernet frames**

*Upstream requirements:* [SRS\\_Eth\\_00177,](#page-19-4) [SRS\\_Eth\\_00184](#page-19-5)

shall be determined by the following considerations:

*ured for queue n in unit of Ethernet frames*

*N: count of neighboring egress queues*

*Status:* DRAFT

queues in Ethernet frames:

c

The emission of one egress queue in Ethernet frames:

*emqueue n: emission of egress queue n in unit of Ethernet frames*

emEthernet frames =

*emqueue n: emission of egress queue n in unit of Ethernet frames*

*Upstream requirements:* [SRS\\_Eth\\_00121,](#page-18-1) [SRS\\_Eth\\_00179,](#page-19-6) [SRS\\_Eth\\_00180](#page-19-7)

/ configurable by the Eth driver module.

*Status:* DRAFT

<span id="page-51-0"></span>**[SWS\_Eth\_00409] Tolerance of egress queue emission within the defined mea-**

dIf an [EthCtrlConfigSchedulerAlgorithm](#page-164-3) is configured with [ETH\\_SCHED-](#page-164-5)[ULER\\_ENHANCED\\_TRAFFIC\\_SHAPER](#page-164-5) and the [EthCtrlConfigEgressQueue-](#page-159-0)[TransmissionSelectionETS](#page-159-0) of all neighboring egress queues is set to [EthCtr](#page-159-1)[lETSConfigAvailableBandwidthInPercent](#page-159-1) and all neighboring egress queues offers an emission opportunity during a defined measurement interval, then the emission of all egress queues during this defined measurement interval shall reflect the configured bandwidth limitation of neighboring egress queues (either in weights or in percent of the available bandwidth see ([EthCtrlConfigEgressQueueTrans](#page-159-0)[missionSelectionETS](#page-159-0))) with a tolerance of 10 % (see [\[13,](#page-12-14) IEEE Std 802.1Q]

The definition of a measurement interval need to consider the line rate ([EthCtrl-](#page-134-0)[MacLayerSpeed](#page-134-0)) of the according [EthCtrlConfig](#page-128-0). The [EthCtrlMacLayerSpeed](#page-134-0) defines the bit time. The defined measurement interval divided by bit time defines the amount of bits which is expected for the emission of all neighboring egress queues.

dThe time consumed to transmit a bit (bit time) shall be calculated according the fol-

bit] = <sup>1</sup>

<span id="page-51-2"></span>**[SWS\_Eth\_00411] Determination of egress queue emission with available band-**

dIf the available bandwidth of neighboring egress queues are configured with [EthC](#page-159-1)[trlETSConfigAvailableBandwidthInPercent](#page-159-1) and all egress queues consume their available bandwidth, then the emission per egress queue within the defined measurement interval of the according [EthCtrlConfigScheduler](#page-164-2) shall be determined

emneighboring queues(T) = <sup>T</sup>[s]

52 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

linerate[

Bit s ]

bittime[

s bit]

**surement interval if available bandwidth is configured in percent is used**

*Status:* DRAFT

chapter "ETS algorithm").c

<span id="page-51-1"></span>**[SWS\_Eth\_00410] Definition of bit time**

*linerate[Bit/s]:* [EthCtrlMacLayerSpeed](#page-134-0)c

*Upstream requirements:* [SRS\\_Eth\\_00177,](#page-19-4) [SRS\\_Eth\\_00184](#page-19-5)

*Upstream requirements:* [SRS\\_Eth\\_00177,](#page-19-4) [SRS\\_Eth\\_00184](#page-19-5)

The emission of all neighboring egress queues in bits:

bittime[

s

*Status:* DRAFT

**widht configured in percent** *Status:* DRAFT

by the following calculations:

*T: measurement interval in seconds*

lowing equation:

*Upstream requirements:* [SRS\\_Eth\\_00177,](#page-19-4) [SRS\\_Eth\\_00184](#page-19-5)

AUTOSAR CP R24-11

(7.3)

(7.4)

bwqueue n 100

*emneighboring queues: emission in bits of all neighboring egress queues per defined mea-*

*emqueue n: emission of egress queue n in bits during the defined measurement interval*

*bwqueue n: bandwidth of queue n in percent configured via* [EthCtrlETSConfi-](#page-159-1)

Note: If the available bandwidth of neighboring egress port queues is configured with [EthCtrlETSConfigAvailableBandwidthInPercent](#page-159-1), then the total number of bits that are consumed on the medium by the transmission of the according Ethernet frames need to be considered for determining an emission, i.e. including all required framing bits like preamble, start frame delimiter (SFD), frame check sequence (FCS)

<span id="page-52-1"></span>**[SWS\_Eth\_CONSTR\_00017] Constraint for configuration of available bandwidth**

dIf the available bandwidth of neighboring egress queues configured with [EthC](#page-159-1)[trlETSConfigAvailableBandwidthInPercent](#page-159-1), then the sum of the configured

The available bandwidth of the neighboring egress queues need to be shared on runtime, if egress queues have bandwidth left over and their emission opportunity was resumed. A round-robin traffic shaping configured with [EthCtrlConfigScheduler](#page-164-2) set the [EthCtrlConfigSchedulerAlgorithm](#page-164-3) to [ETH\\_SCHEDULER\\_ENHANCED\\_-](#page-164-5)

<span id="page-52-0"></span>**[SWS\_Eth\_00412] Utilization of all neighboring egress queues with a resumed**

dNeighboring egress queues with [EthCtrlConfigEgressQueueTransmission-](#page-158-0)[SelectionAlgorithm](#page-158-0) set to [ETH\\_TRANSMISSION\\_SELECTION\\_ETS](#page-158-4) shall equally share remaining available bandwidth on runtime. The sum of utilized bandwidth of all

• in the amount of Ethernet frames covered by one emission portion if available

53 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

neighboring egress queues with a resumed emission oppertunity should result

bandwidth is configured in weights as amount of Ethernet frames

[TRAFFIC\\_SHAPER](#page-164-5) should always try to utilize the complete available bandwidth.

emqueue n(T)[bit] : emneighboring queues(T)[bit] ∗

*surement interval*

**in percent**

The emission of one egress queue in bits:

[gAvailableBandwidthInPercent](#page-159-1)c

and minimum inter-packet gap (IPG).

*Upstream requirements:* [SRS\\_Eth\\_00177,](#page-19-4) [SRS\\_Eth\\_00184](#page-19-5)

**emission opportunity to approximantely 100 %**

*Upstream requirements:* [SRS\\_Eth\\_00177,](#page-19-4) [SRS\\_Eth\\_00184](#page-19-5)

available bandwidth of all neighboring egress shall result in 100 %.c

*Status:* DRAFT

*Status:* DRAFT

AUTOSAR CP R24-11

(7.5)

• in approximately 100 % if available bandwidth is configured in percent

The available bandwidth per neighboring egress queues could deviate on runtime from the configured available bandwidth (either in weights or in percent of the available bandwidth see ([EthCtrlConfigEgressQueueTransmissionSelec](#page-159-0)[tionETS](#page-159-0))). The configured bandwidth represent the expected utilized bandwidth if all neighboring egress queues consume their configured bandwidth within the defined measurement interval, i.e. all neighboring egress queues resume the emission oppor-

The the Eth driver module supports the configuration of frame preemption per [EthC](#page-128-0)[trlConfig](#page-128-0) (see [\[13,](#page-12-14) IEEE Std 802.1Q-2022]), if the Ethernet switch hardware support the functionality. By default it is assumed that Ethernet controller hardware is not supposed to perform or not even capable of frame preemption, thus [EthCtrlFramePre-](#page-133-1)

<span id="page-53-1"></span>**[SWS\_Eth\_CONSTR\_00021] Ethernet controller hardware support for frame pre-**

dIf and only if an Ethernet controller hardware supports frame preemption, then it shall be allowed to set [EthCtrlFramePreemptionEnable](#page-133-1) to TRUE for the resepective

<span id="page-53-2"></span>**[SWS\_Eth\_CONSTR\_00022] Frame preemption enabling on ingress and egress**

dIf [EthCtrlFramePreemptionEnable](#page-133-1) is set to TRUE for an EthCtrl ([EthCtrlCon](#page-128-0)[fig](#page-128-0)), then frame preemption handling shall be enabled on ingress and egress for this

Frame preemption is working on a per link basis. Thus, both ends of the link need to support the frame preemption, otherwise it does not work properly. In dynamic networks the frame preemption capability between peers negotiated via dedicated layer 2 protocols (e.g. LLDP). However, such protocols are not supported by AUTOSAR. Automotive networks are in addition rather statically designed, rendering those protocols

54 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

[emptionEnable](#page-133-1) is set to FALSE for the respective [EthCtrlConfig](#page-128-0).

c

tunity.

**emption**

<span id="page-53-0"></span>**7.1.8 Support of frame preemption**

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00185](#page-19-8)

EthCtrl. Otherwise frame preemption shall be disabled.c

[EthCtrlConfig](#page-128-0).c

**per [EthCtrlConfig](#page-128-0)**

*Upstream requirements:* [SRS\\_Eth\\_00185](#page-19-8)

unnecessary, as a proper communication network design is ensured by the system description (see [\[14\]](#page-12-15)), such that a system-wide consistent support of frame preemption

It is possible to use an optional software buffer handling mechanism. Buffer handling by software is needed in case no hardware feature is available that ensures a fair traffic scheduling. Fair traffic scheduling is needed to avoid uncontrolled postponement of

The optional SW buffer handling is based on the so-called Credit Based Shaper algorithm (CBS). A CBS algorithm distributes Ethernet frames into dedicated SW queues

The CBS algorithm uses credits given in Bytes in order to ensure a fair distribution of

The SW buffer (SW Buffer Pools) and physical memory on PHY level (HW queue) used normally are expanded with the CBS on basis of so-called SW queue. A transmission

• Call of *Eth\_ProvideTxBuffer()* will reserve a SW buffer pool of the SW buffer, store the given priority, return a pointer to the particular SW buffer pool and the unique

• After data to transmit has been copied to the given SW buffer pool, the upper layer will call *Eth\_Transmit()* with the according buffer index. The Ethernet driver will add the given buffer index to the SW queue according to the provided priority,

• SW queue are handled according to the CBS algorithm. If an element of the SW queue is rated to be transmitted by the CBS, the SW buffer pool which corresponds to the buffer index (given by the element of the SW queue) is copied to the HW queue. The SW buffer pool is released and available for further transmission

The CBS, its elements and the different API calls involved are depicted in the following

55 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

• The upper layer will copy the transmission data to the given SW buffer pool

which was previously given within the call of *Eth\_ProvideTxBuffer()*

can be ensured by the configuration and the data model.

messages due to (too) strict priority handling.

transmission chances among the different SW queues.

procedure consider at least the following points:

buffer index of this SW buffer pool.

<span id="page-54-0"></span>**7.1.9 Buffer handling**

based on their priority.

requests.

graphic:

**Figure 7.6: CBS algorithm**

dIf the configuration parameter EthCtrlConfigSwBufferHandling is set to TRUE, then

**Note:** If buffer handling is supported by hardware, it is recommended to deactivate the

dIf the configuration parameter EthCtrlConfigSwBufferHandling is set to TRUE, then

dIf the configuration parameter EthCtrlConfigSwBufferHandling is set to TRUE, then

56 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

one SW queue per configured EthCtrlConfigEgressQueue shall be available.c

software buffer handling by setting EthCtrlConfigSwBufferHandling to FALSE.

one SW FIFO shall be available per configured EthCtrlConfigEgressFifo.c

<span id="page-55-0"></span>**[SWS\_Eth\_00263]**

<span id="page-55-1"></span>**[SWS\_Eth\_00299]**

*Upstream requirements:* [SRS\\_Eth\\_00146](#page-18-2)

*Status:* OBSOLETE *Upstream requirements:* [SRS\\_Eth\\_00146](#page-18-2)

<span id="page-55-2"></span>**[SWS\_Eth\_CONSTR\_00002]** *Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00146](#page-18-2)

the optional SW buffer handling shall be enabled.c

<span id="page-56-3"></span>**[SWS\_Eth\_CONSTR\_00003]** *Status:* DRAFT

gressFifo.

<span id="page-56-1"></span>**[SWS\_Eth\_00298]**

<span id="page-56-2"></span>**[SWS\_Eth\_00302]**

<span id="page-56-0"></span>**[SWS\_Eth\_00264]**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00146](#page-18-2)

*Status:* OBSOLETE *Upstream requirements:* [SRS\\_Eth\\_00146](#page-18-2)

priority shall be handled by this SW FIFO.c

*Upstream requirements:* [SRS\\_Eth\\_00146](#page-18-2)

shall be handled by this SW queue.c

*Status:* OBSOLETE *Upstream requirements:* [SRS\\_Eth\\_00146](#page-18-2)

dIf the configuration parameter EthCtrlConfigSwBufferHandling is set to TRUE, then at

**Note:** Each SW queue configuration is derived from exactly one given EthCtrlConfigE-

dIf the configuration parameter EthCtrlConfigSwBufferHandling is set to TRUE, then each SW FIFO shall handle frames according to the configured priorities given by EthCtrlConfigEgressFifoPriorityAssignment aggregated by the according EthCtrlConfigEgressFifo. If no EthCtrlConfigEgressFifoPriorityAssignment is configured, then any

dIf the configuration parameter EthCtrlConfigSwBufferHandling is set to TRUE, then each SW queue shall handle frames according to the configured filters given by Eth CtrlConfigEgressQueueSortingType aggregated by the according EthCtrlConfigEgress Queue. If no EthCtrlConfigEgressQueueSortingType is configured, then any frames

**Note:** It is recommended to assign exactly one priority per EthCtrlConfigEgressQueue

dIf the config parameter EthCtrlConfigSwBufferHandling is set to TRUE, then each SW FIFO shall have the total amount of elements given by EthCtrlConfigEgressFifoBufTotal

57 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

( [\[ECUC\\_Eth\\_00050\]](#page-149-0)). Each element shall be of type Eth\_BufIdxType.c

to support the performance of a software shaping algorithm.

least two egress queues (via EthCtrlConfigEgressQueue) shall be configured.c

<span id="page-57-2"></span>**[SWS\_Eth\_00303]**

*Status:* DRAFT

of *Eth\_ProvideTxBuffer()*.

*Status:* OBSOLETE *Upstream requirements:* [SRS\\_Eth\\_00146](#page-18-2)

gressFifoBufTotal \* EthCtrlConfigEgressFifoBufLenByte.c

<span id="page-57-1"></span>**[SWS\_Eth\_00297]**

<span id="page-57-3"></span>**[SWS\_Eth\_00304]**

*Status:* DRAFT

the reserved SW puffer pool.

*Status:* OBSOLETE *Upstream requirements:* [SRS\\_Eth\\_00146](#page-18-2)

on the rest of SW FIFOs.

dAll SW FIFOs shall follow the criteria listed here:

<span id="page-57-0"></span>**[SWS\_Eth\_00265]**

c

*Upstream requirements:* [SRS\\_Eth\\_00146](#page-18-2)

*Upstream requirements:* [SRS\\_Eth\\_00146](#page-18-2)

dIf the configuration parameter EthCtrlConfigSwBufferHandling is set to TRUE, then each SW queue shall have the total amount of elements given by EthCtrlConfigEgress

**Note:** SW queues have to store the buffer index which was reserved in a previous call

dIf the config parameter EthCtrlConfigSwBufferHandling is set to TRUE, then a SW buffer shall be provided with a size according to all configured EthCtrlConfigEgress-Fifo's. The size of each EthCtrlConfigEgressFifo shall be calculated in bytes by considering the following formula: size of one EthCtrlConfigEgressFifo = EthCtrlConfigE-

dIf the config parameter EthCtrlConfigSwBufferHandling is set to TRUE, then a SW buffer shall be provided with a size according to all configured EthCtrlConfigEgressQueue's. The size of each EthCtrlConfigEgressQueue shall be calculated in bytes by considering the following formula: size of one EthCtrlConfigEgressQueue

**Note:** Along with the SW buffer, the Ethernet driver has to handle the mapping between the given priority (provided by *Eth\_ProvideTxBuffer*) and the according buffer index of

= EthCtrlConfigEgressQueueBufTotal \* EthCtrlConfigEgressQueueBufLenByte.c

• Each SW FIFO shall be filled and read out according to FIFO principles.

• The SW FIFOs shall support independent configuration regardless of any settings

58 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

QueueBufTotal (see t.b.d.). Each element shall be of type Eth\_BufIdxType.c

<span id="page-58-1"></span>**[SWS\_Eth\_00305]**

<span id="page-58-0"></span>**[SWS\_Eth\_00266]**

and order:

c

c

<span id="page-58-2"></span>**[SWS\_Eth\_00306]**

and order:

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00146](#page-18-2)

on the rest of SW queue.

*Status:* OBSOLETE *Upstream requirements:* [SRS\\_Eth\\_00146](#page-18-2)

counter shall be set to 0.

ConfigShaperIdleSlope.

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00146](#page-18-2)

credits counter shall be set to 0.

ConfigEgressQueueCreditBasedShaperIdleSlope.

dAll SW queues shall follow the criteria listed here:

• Each SW queue shall be filled and read out according to FIFO principles.

• The SW queue shall support independent configuration regardless of any settings

dSW FIFOs shall be iterated and their credits account be updated in the following way

• Credits are only accumulated for SW FIFOs which have at least one message queued inside them. Empty SW FIFOs do not accumulate credits and their credits

• Iterate through all SW FIFOs, starting at the highest priority SW FIFO and descending, and add the amount of credits accumulated since the last *Eth\_MainFunction()* call. The amount of credits accumulated is given by EthCtrl-

• If a SW FIFO reaches EthCtrlConfigShaperMaxCredit then the credit accumula-

tion shall stop at that point and the next SW FIFO in the row is handled.

dSW queue shall be iterated and their credits account be updated in the following way

• Credits are only accumulated for SW queues which have at least one message queued inside them. Empty SW queues do not accumulate credits and their

• Iterate through all SW queues, starting at the highest priority SW queue and descending, and add the amount of credits accumulated since the last *Eth\_MainFunction()* call. The amount of credits accumulated is given by EthCtrl-

59 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

• If a SW queue reaches EthCtrlConfigQueueCreditBasedShaperMaxCredit then the credit accumulation shall stop at that point and the next SW queue in the row

dIf Eth\_ProvideTxBuffer() is called and EthCtrlConfigSwBufferHandling is set to TRUE, a tuple of BuffIdx pointer to the SW buffer pool (which is returned) and priority (provided

dWhen *Eth\_Transmit()* is called and EthCrtlConfigSwBufferHandling is set to TRUE, the given BuffIdx pointer shall be assigned to the SW FIFO with the EthCtrlConfig EgressFifoPriorityAssignment which matches the priority given previously by the previ-

dWhen *Eth\_Transmit()* is called and EthCtrlConfigSwBufferHandling is set to TRUE, the given BuffIdx pointer shall be assigned to the SW queue with matching EthCtrlConfig EgressQueueSortingType and index matching with the given priority previously by the

dUpon calling *Eth\_Transmit()*, messages from the SW FIFOs shall be moved to the HW

dUpon calling *Eth\_Transmit()*, messages from the SW queue shall be moved to the HW

60 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

is handled.

<span id="page-59-0"></span>**[SWS\_Eth\_00267]**

<span id="page-59-1"></span>**[SWS\_Eth\_00268]**

<span id="page-59-3"></span>**[SWS\_Eth\_00307]**

<span id="page-59-2"></span>**[SWS\_Eth\_00269]**

<span id="page-59-4"></span>**[SWS\_Eth\_00308]**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00146](#page-18-2)

*Status:* OBSOLETE *Upstream requirements:* [SRS\\_Eth\\_00146](#page-18-2)

*Status:* DRAFT

FIFO as described in [\[SWS\\_Eth\\_00271\]](#page-60-1).c

*Upstream requirements:* [SRS\\_Eth\\_00146](#page-18-2)

queue as described in [\[SWS\\_Eth\\_00310\]](#page-61-1).c

*Upstream requirements:* [SRS\\_Eth\\_00146](#page-18-2)

*Status:* OBSOLETE *Upstream requirements:* [SRS\\_Eth\\_00146](#page-18-2)

by argument of the current function call) shall be stored.c

ous Eth\_ProvideTxBuffer() call (see [\[SWS\\_Eth\\_00267\]](#page-59-0)).c

previous Eth\_ProvideTxBuffer() call (see [\[SWS\\_Eth\\_00267\]](#page-59-0)).c

c

<span id="page-60-0"></span>**[SWS\_Eth\_00270]**

given order:

c

c

*Status:* OBSOLETE *Upstream requirements:* [SRS\\_Eth\\_00146](#page-18-2)

[\[SWS\\_Eth\\_00266\]](#page-58-0).

[\[SWS\\_Eth\\_00271\]](#page-60-1).

*Status:* DRAFT

[\[SWS\\_Eth\\_00306\]](#page-58-2).

[\[SWS\\_Eth\\_00310\]](#page-61-1).

*Status:* OBSOLETE *Upstream requirements:* [SRS\\_Eth\\_00146](#page-18-2)

CtrlConfigShaperMinCredit to the HW FIFO.

transmission.

<span id="page-60-1"></span>**[SWS\_Eth\_00271]**

way and order:

figuration.

*Upstream requirements:* [SRS\\_Eth\\_00146](#page-18-2)

transmission.

<span id="page-60-2"></span>**[SWS\_Eth\_00309]**

given order:

dIn the context of *Eth\_MainFunction()*, the following actions shall be executed in the

• All SW FIFOs shall be iterated and their credits account updated as specified in

• All SW FIFOs shall be iterated and checked for messages which are ready for

• For each SW FIFO iterated, transmission shall be attempeted as specified in

dIn the context of *Eth\_MainFunction()*, the following actions shall be executed in the

• All SW queue shall be iterated and their credits account updated as specified in

• All SW queue shall be iterated and checked for messages which are ready for

• For each SW queue iterated, transmission shall be attempeted as specified in

dMessages queued inside SW FIFOs shall be moved to the HW FIFO in the following

• Loop through each SW FIFO, starting at the highest priority in descending order.

• Move the first message inside a SW FIFO whose credit account is at least Eth

• If EthTrcvPhysLayerPLCAMaxBurstCount is set to 0 then only one message is moved to the HW FIFO and the iteration to the next SW FIFOs is stopped.

• Reduce the SW FIFOs credits based on its EthCtrlConfigShaperSendSlope con-

61 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

• If EthTrcvPhysLayerPLCAMaxBurstCount is higher than 0 then proceed on top

dMessages queued inside SW queue shall be moved to the HW queue in the following

• Loop through each SW queue, starting at the highest priority in descending order.

• Move the first message inside a SW queue whose credit account is at least Eth

• If EthTrcvPhysLayerPLCAMaxBurstCount is set to 0 then only one message is moved to the HW queue and the iteration to the next SW queue is stopped.

• Reduce the SW FIFOs credits based on its EthCtrlConfigEgressQueueCredit-

• If EthTrcvPhysLayerPLCAMaxBurstCount is higher than 0 then proceed on top

dIf EthTrcvPhysLayerPLCAMaxBurstCount is higher than 0, as many messages as EthTrcvPhysLayerPLCAMaxBurstCount indicates shall be moved additionally to the HW FIFO. The selection of each message shall be based on the requirements in

dIf EthTrcvPhysLayerPLCAMaxBurstCount is higher than 0, as many messages as EthTrcvPhysLayerPLCAMaxBurstCount indicates shall be moved additionally to the HW queue. The selection of each message shall be based on the requirements in

62 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

CtrlConfigEgressQueueCreditBasedShaperMinCredit to the HW queue.

as specified in [\[SWS\\_Eth\\_00272\]](#page-61-0).

c

c

<span id="page-61-0"></span>**[SWS\_Eth\_00272]**

[\[SWS\\_Eth\\_00271\]](#page-60-1).c

<span id="page-61-2"></span>**[SWS\_Eth\_00311]**

[\[SWS\\_Eth\\_00310\]](#page-61-1).c

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00146](#page-18-2)

<span id="page-61-1"></span>**[SWS\_Eth\_00310]**

way and order:

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00146](#page-18-2)

BasedShaperSendSlope configuration.

as specified in [\[SWS\\_Eth\\_00311\]](#page-61-2).

*Status:* OBSOLETE *Upstream requirements:* [SRS\\_Eth\\_00146](#page-18-2)

<span id="page-62-0"></span>**7.1.10 HW Clock Handling**

to chapter [Section](#page-62-2) [7.1.10.2\)](#page-62-2).

alities (see document [\[15\]](#page-12-16)).c

<span id="page-62-1"></span>**7.1.10.1 HW Timestamping**

enable HW timestamping:

<span id="page-62-2"></span>**7.1.10.2 Adjustable PTP HW Clock (PHC)**

frame.

following APIs:

<span id="page-62-3"></span>**[SWS\_Eth\_00176]** *Status:* OBSOLETE

controller port (refer to [Section](#page-62-1) [7.1.10.1\)](#page-62-1).

If HW Timestamping support is enabled ([EthGlobalTimeSupport](#page-201-0) is set to TRUE), it is expected, that the Ethernet Controller supports a HW clock to perform HW timestamping for Timesync frames (Ethertype = 0x88F7) ingressed and egressed on the

In addition, if supported by the Ethernet Controller, the Ethernet Driver may support an adjustable PTP HW clock (PHC), i.e., a clock that is adjustable in rate and offset. (refer

Finally, if a PHC is supported, the Ethernet Driver may also support the generation of

dThe Global Time interfaces shall be used to access the time synchronization function-

If the Ethernet Controller supports HW timestamping (refer to [EthGlobalTimeSup](#page-201-0)[port](#page-201-0)), the Ethernet Driver module will provide the following APIs to the upper layer to

• [Eth\\_GetIngressTimeStamp](#page-111-2) to read the ingress timestamp of a received frame

• [Eth\\_GetEgressTimeStamp](#page-111-3) to read the egress timestamp of a transmitted

• [Eth\\_GetCurrentTimeTuple](#page-104-2) to read the current value of the timestamping HW

If the Ethernet Controller supports an adjustable PTP HW Clock (refer to [EthPhcSup](#page-202-0)[port](#page-202-0)), the Ethernet Driver allows the upper layer to read and set the PHC using the

63 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

• [Eth\\_EnableEgressTimeStamp](#page-110-2) to enable timestamping for a frame

clock and, if supported, the current value of the PTP HW clock (PHC)

• [Eth\\_GetPhcTime](#page-108-4) to read the current value of the PHC

• [Eth\\_SetPhcTime](#page-105-4) to set the current value of the PHC

a Pulse-Per-Second (PPS) signal (refer to chapter [Section](#page-65-0) [7.1.10.3\)](#page-65-0)

• [Eth\\_SetPhcCorrection](#page-107-3) to apply a given rate and offset value as correction

[Eth\\_SetPhcTime](#page-105-4) is used to set an absolute value of a PHC. [Eth\\_SetPhcCorrec](#page-107-3)[tion](#page-107-3) is used to apply rate and offset correction to an PHC. [Eth\\_SetPhcTime](#page-105-4) is typically called if the upper layer detect a jump of the synchronized time (e.g. after first reception of a time sync message from a global time provider). Afterwards the PHC is adjusted with rate deviation and offset correction values which are calculated by the upper layer as deviation from a global time provider. The upper layer is responsible to

dIf [EthGlobalTimeSupport](#page-201-0) is set to FALSE, then [EthPhcSupport](#page-202-0) shall be set to

dIf [Eth\\_SetPhcTime](#page-105-4) or [Eth\\_SetPhcCorrection](#page-107-3) is called and the given [EthClkU](#page-141-0)[nitIdx](#page-141-0) address an [EthClkUnit](#page-140-0) where all referenced [EthCtrlClk](#page-139-0)s have [EthC](#page-139-1)[trlClkAdjustmentEnable](#page-139-1) set to FALSE, then the Ethernet driver shall return with E\_NOT\_OK, or, if development error detection is enabled ([EthDevErrorDetect](#page-199-0) set to TRUE), the Ethernet driver shall report development error [ETH\\_E\\_CLOCK\\_ADJUST-](#page-68-4)

dIf [Eth\\_SetPhcTime](#page-105-4) is called and the given [EthClkUnitIdx](#page-141-0) address an [EthClkU](#page-140-0)[nit](#page-140-0) where a referenced [EthCtrlClk](#page-139-0) has [EthCtrlClkAdjustmentEnable](#page-139-1) set to TRUE, then the Ethernet driver shall apply the timestamp value given with [timeS-](#page-106-2)

dIf [Eth\\_SetPhcCorrection](#page-107-3) is called and the given [EthClkUnitIdx](#page-141-0) address an [EthClkUnit](#page-140-0) where a referenced [EthCtrlClk](#page-139-0) has [EthCtrlClkAdjustmentEn](#page-139-1)[able](#page-139-1) set to TRUE, then the Ethernet driver shall apply the value for rate deviation given with [rateDeviation](#page-107-4) and the value for offset correction given with [offset](#page-107-5) to

64 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

call [Eth\\_SetPhcTime](#page-105-4) and [Eth\\_SetPhcCorrection](#page-107-3) in a sensible way.

for the PHC

<span id="page-63-3"></span>**[SWS\_Eth\_CONSTR\_00010]** *Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

[tampPtr](#page-106-2) to this [EthCtrlClk](#page-139-0).c

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00167](#page-18-3)

*Upstream requirements:* [SRS\\_Eth\\_00167](#page-18-3)

FALSEc

<span id="page-63-0"></span>**[SWS\_Eth\_00373]**

[MENT\\_FAILED](#page-68-4).c

<span id="page-63-1"></span>**[SWS\_Eth\_00374]**

<span id="page-63-2"></span>**[SWS\_Eth\_00375]**

this [EthCtrlClk](#page-139-0).c

*Upstream requirements:* [SRS\\_Eth\\_00167](#page-18-3)

*Upstream requirements:* [SRS\\_Eth\\_00167](#page-18-3)

<span id="page-64-1"></span>**[SWS\_Eth\_CONSTR\_00011]** *Status:* DRAFT

to FALSE.

<span id="page-64-0"></span>**[SWS\_Eth\_00339]**

c

c

*Upstream requirements:* [SRS\\_Eth\\_00167](#page-18-3)

a crosstimestamping of the two clocks.

*Upstream requirements:* [SRS\\_Eth\\_00167](#page-18-3)

*Status:* DRAFT

[ClkUnitTimePhcRef](#page-142-0)

dTwo different [EthCtrlClk](#page-139-0)s which are referenced by the same [EthClkUnit](#page-140-0) via [EthClkUnitTimePhcRef](#page-142-0) and [EthClkUnitTimeStampingRef](#page-142-1) shall allow one of

• both [EthCtrlClk](#page-139-0)s have [EthCtrlClkAdjustmentEnable](#page-139-1) set to FALSE

**7.1.10.2.1 Cross-Timestamping of PTP HW Clock and Timestamping Clock**

If a PHC is supported, the upper layer time synchronization protocol that makes use of it needs to correlate the PHC value to the timestamping clock value, i.e., it needs to do

dIf [EthClkUnitCrossTimestampingSupport](#page-141-1) is set to [HW\\_XTIMESTAMPING](#page-141-2), then the Ethernet Driver shall trigger the cross-timestamping in HW in the context of [Eth\\_-](#page-104-2)

• the cross-timestamped value of the PTP HW clock which is referenced via [Eth-](#page-142-0)

• and the cross-timestamped value of the timestamping HW clock which is refer-

• setting the disciplinedClockValue of TimeTupleType to the cross-

• and setting the timestampClockValue of TimeTupleType to the cross-

65 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

and return the values as TimeTupleType addressed via out paramter [current-](#page-104-3)

[GetCurrentTimeTuple](#page-104-2) of the given [EthClkUnit](#page-140-0) and read

enced via [EthClkUnitTimeStampingRef](#page-142-1).

[TimeTuplePtr](#page-104-3) of [Eth\\_GetCurrentTimeTuple](#page-104-2) by

timestamped value of the PTP HW clock

timestamped value of the timestamping HW clock

• [EthCtrlClk](#page-139-0) referenced via [EthClkUnitTimePhcRef](#page-142-0) shall have [EthCtrl-](#page-139-1)[ClkAdjustmentEnable](#page-139-1) set to TRUE and [EthCtrlClk](#page-139-0) referenced via [Eth-](#page-142-1)[ClkUnitTimeStampingRef](#page-142-1) shall have [EthCtrlClkAdjustmentEnable](#page-139-1) set

the following configurations, all other constellations shall be rejected as invalid:

**Note:** HW supported cross-timestamping is a very HW dependend feature, which is

dIf [EthClkUnitCrossTimestampingSupport](#page-141-1) is set to [SW\\_XTIMESTAMPING](#page-141-3), then the Ethernet Driver shall perform two consecutive read operations of the given [Eth-](#page-140-0)

• the value of the PTP HW clock which is referenced via [EthClkUnit-](#page-142-0)

• the value of the timestamping HW clock which is referenced via [EthClkUnit-](#page-142-1)

• setting the disciplinedClockValue of TimeTupleType to the cross-

• and setting the timestampClockValue of TimeTupleType to the cross-

dIf [EthClkUnitCrossTimestampingSupport](#page-141-1) is set to [NO\\_XTIMESTAMPING](#page-141-4), then the Ethernet Driver shall read the value of the timestamping HW clock, which is referenced via [EthClkUnitTimeStampingRef](#page-142-1) by the given [EthClkUnit](#page-140-0), in context of [Eth\\_GetCurrentTimeTuple](#page-104-2) and return the value as TimeTupleType addressed via out parameter [currentTimeTuplePtr](#page-104-3) of [Eth\\_GetCurrentTimeTuple](#page-104-2), where disciplinedClockValue and timestampClockValue of TimeTupleType are

A Pulse-Per-Second signal allows to compare the phase of a HW clock to a reference clock. Refer to [\[16,](#page-12-17) FO\_EXP\_TimeSensitiveNetworkFeatures] for more details. It is assumed that the PPS signal gerneration as configured by the [EthCtrlPulsePer-](#page-143-1)

66 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

[SecondConfig](#page-143-1) is derived automatically from the PHC and driven in hardware.

and return the values as TimeTupleType addressed via out parameter [current-](#page-104-3)

[ClkUnit](#page-140-0) in the context of [Eth\\_GetCurrentTimeTuple](#page-104-2) for reading

[TimeTuplePtr](#page-104-3) of [Eth\\_GetCurrentTimeTuple](#page-104-2) by

timestamped value of the PTP HW clock

timestamped value of the timestamping HW clock

set to same value read from the timestamping HW clockc

<span id="page-65-0"></span>**7.1.10.3 Generation of a Pulse-Per-Second (PPS) Signal**

not further detailed in this document.

*Upstream requirements:* [SRS\\_Eth\\_00167](#page-18-3)

*Status:* DRAFT

[TimePhcRef](#page-142-0)

c

<span id="page-65-2"></span>**[SWS\_Eth\_00341]**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00167](#page-18-3)

[TimeStampingRef](#page-142-1)

<span id="page-65-1"></span>**[SWS\_Eth\_00340]**

<span id="page-66-2"></span>**[SWS\_Eth\_CONSTR\_00012]** *Status:* DRAFT

*Status:* DRAFT

<span id="page-66-0"></span>**[SWS\_Eth\_00342]**

<span id="page-66-1"></span>**[SWS\_Eth\_00377]**

signal generation.

c

*Upstream requirements:* [SRS\\_Eth\\_00168](#page-18-4)

*Upstream requirements:* [SRS\\_Eth\\_00168](#page-18-4)

• a square wave PPS signal

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00168](#page-18-4)

dA [EthCtrlPulsePerSecondConfig](#page-143-1) configuration shall be rejected as invalid, if the

dIf [EthCtrlPulsePerSecondConfig](#page-143-1) is configured and the affected Ethernet controller support PPS signal generation and PPS signal output property configuration ([EthCtrlPulsePerSecondDutyCycle](#page-144-0), [EthCtrlPulsePerSecondFre](#page-144-1)[quency](#page-144-1) and [EthCtrlPulsePerSecondStartEnum](#page-145-0)), then the Ethernet Driver shall use the configuration [EthCtrlPulsePerSecondConfig](#page-143-1) to configure the PHC (ref-

dIf [EthCtrlPulsePerSecondConfig](#page-143-1) is configured and the affected Ethernet controller is limited to PPS signal generation and has no capability to configure the PPS signal output properties ([EthCtrlPulsePerSecondDuty-](#page-144-0)[Cycle](#page-144-0), [EthCtrlPulsePerSecondFrequency](#page-144-1) and [EthCtrlPulsePerSecond-](#page-145-0)[StartEnum](#page-145-0)), then the Ethernet Driver shall consider only those PPS signal output

**Note**: If an Ethernet controller hardware is limited to generate a PPS signal without having capability to configure the PPS signal output properties (e.g. frequency, duty cycle), then it should still be possible to use this PPS signal generation. It is recommended to use configured PPS signal output properties for hardware configuration only. It is not recommended to cover missing hardware capabilities for PPS signal output property configuration in software, since this could impact accuracy of the PPS

67 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

affected Ethernet controller hardware do not support PPS signal generation.c

erenced by [EthCtrlPulsePerSecondClockRef](#page-145-1) such that it generates

• with a duty cycle of [EthCtrlPulsePerSecondDutyCycle](#page-144-0)

• and a frequency of [EthCtrlPulsePerSecondFrequency](#page-144-1)

configuration properties which are supported by hardware.c

<span id="page-67-2"></span>**[SWS\_Eth\_00376]**

<span id="page-67-0"></span>**[SWS\_Eth\_00343]**

<span id="page-67-3"></span>**[SWS\_Eth\_00378]**

<span id="page-67-4"></span>**[SWS\_Eth\_00379]**

and return with E\_OK.c

<span id="page-67-1"></span>**[SWS\_Eth\_00344]**

E\_NOT\_OK.c

*Status:* DRAFT

by [Eth\\_SetPpsSignalMode](#page-109-4)

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00168](#page-18-4)

*Upstream requirements:* [SRS\\_Eth\\_00168](#page-18-4)

*Upstream requirements:* [SRS\\_Eth\\_00168](#page-18-4)

*Upstream requirements:* [SRS\\_Eth\\_00168](#page-18-4)

Driver shall start the PPS signal generation in hardware.c

Driver shall stop the PPS signal generation in hardware.c

*Upstream requirements:* [SRS\\_Eth\\_00168](#page-18-4)

dIf [EthCtrlPulsePerSecondConfig](#page-143-1) has [EthCtrlPulsePerSecondStartEnum](#page-145-0) set to RISING\_EDGE and the Ethernet contoller hardware support configure PPS signal output properties, then the periode of the square wave PPS signal shall start with a rising edge. Otherwise the square wave PPS signal shall start with a falling edge.c

**Note:** The HW will only start/stop generation of the PPS signal, if explicitly requested

dIf [Eth\\_SetPpsSignalMode](#page-109-4) is called with [signalMode](#page-109-5) set to TRUE and [EthC](#page-143-1)[trlPulsePerSecondConfig](#page-143-1) is configured for the given [CtrlIdx](#page-109-6), then the Ethernet

dIf [Eth\\_SetPpsSignalMode](#page-109-4) is called with [signalMode](#page-109-5) set to FALSE and [EthC](#page-143-1)[trlPulsePerSecondConfig](#page-143-1) is configured for the given [CtrlIdx](#page-109-6), then the Ethernet

dIf [Eth\\_SetPpsSignalMode](#page-109-4) is called and [EthCtrlPulsePerSecondConfig](#page-143-1) is configured for the given [CtrlIdx](#page-109-6) and the affected hardware has already reached the requested [signalMode](#page-109-5) mode, then the Ethernet Driver shall ignore the mode request

dIf [Eth\\_SetPpsSignalMode](#page-109-4) is called and [EthCtrlPulsePerSecondConfig](#page-143-1) is NOT configured for the given [CtrlIdx](#page-109-6), then the Ethernet Driver shall return with

68 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-68-0"></span>**7.1.11 Configuration description**

found in chapter [10](#page-126-0) of this document.

<span id="page-68-1"></span>**7.2 Error Classification**

the respective subsections below.

Clock adjustment in absolut value or rate/offset

The size of the Ethernet frame exceed the available egress queue element size

<span id="page-68-2"></span>**7.2.1 Development Errors**

ration data.c

in chapter [10.](#page-126-0)

BSW modules.

correction failed

Ethernet Driver module configuration description.c

**[SWS\_Eth\_00125]** dThe MCG shall read the ECU configuration description of the Ethernet Driver module(s). Ethernet Driver related configuration data is contained in the

**[SWS\_Eth\_00126]** dThe MCG shall ensure the consistency of the generated configu-

An assignment of those configuration classes to configuration parameters can be found

A detailed description of all Ethernet Driver related configuration parameters can be

Section 7.2 "Error Handling" of the document *"General Specification of Basic Software Modules"* [\[3\]](#page-12-4), describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error value* Invalid controller index ETH\_E\_INV\_CTRL\_IDX 0x01 Eth module or controller was not initialized ETH\_E\_UNINIT 0x02 Invalid pointer in parameter list ETH\_E\_PARAM\_POINTER 0x03 Invalid parameter ETH\_E\_INV\_PARAM 0x04 Invalid mode ETH\_E\_INV\_MODE 0x05 Invalid clock unit index ETH\_E\_INV\_CLKUNIT\_IDX 0x06

<span id="page-68-4"></span><span id="page-68-3"></span>5

69 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

ETH\_E\_CLOCK\_ADJUSTMENT\_FAILED 0x07

ETH\_E\_EXCEED\_EGRESS\_QUEUE\_ELEMENT 0x09

<span id="page-68-5"></span>**[SWS\_Eth\_00016] Definiton of development errors in module Eth** d

*Note:* For more details regarding the intialization please refer to section [8.4.1.](#page-90-2)

4 *Type of error Related error code Error value*

<span id="page-69-6"></span>REJECTED

*Type of error Related error code Error value* All egress queue elements are occupied ETH\_E\_EGRESS\_QUEUE\_OCCUPIED 0x01 All ingress queues elements are occupied ETH\_E\_INRESS\_QUEUE\_OCCUPIED 0x02

No egress queue for requested priority available ETH\_E\_UNKNOWN\_EGRESS\_PRIORITY 0x08

IDENTIFIED

Extended production errors are handled as events of the Diagnostic Event Manager. The event IDs are defined in the following tables, while the actual values are assigned externally by the configuration of the Diagnostic Event Manager, and are included in

5

70 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-69-8"></span>**[SWS\_Eth\_91014] Definiton of runtime errors in module Eth** d

ETH\_E\_HW\_SUPPORTED\_DATA\_TRANSFER\_

ETH\_E\_RX\_HANDLE\_ID\_NOT\_ASSOCIATED 0x0B

ETH\_E\_COMMUNICATION 0x06

<span id="page-69-7"></span>ETH\_E\_NO\_MATCHING\_INGRESS\_QUEUE\_

A requested hardware supported data transfer

A rx handle id is not associated with an ingress

was rejected by hardware

<span id="page-69-0"></span>**7.2.2 Runtime Errors**

Failure or incorrect communication with the

<span id="page-69-1"></span>**7.2.3 Production Errors**

the module via Dem.h.

**[SWS\_Eth\_00173]** d

There are no production errors.

<span id="page-69-2"></span>**7.2.4 Extended Production Errors**

Error Name: ETH\_E\_ACCESS

Short Description: Ethernet Controller Access Failure.

Long Description: Monitors the access to the Ethernet Controller.

A received Ethernet frame could not be enqueued

Ethernet Controller

in any ingress queue

c

queue element.

c

AUTOSAR CP R24-11

<span id="page-69-5"></span>0x0A

<span id="page-69-4"></span><span id="page-69-3"></span>0x0C

Controller fails the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_

Controller succeds the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREPASSED to DEM.

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED

successfully initialized the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREPASSED to DEM.

successfully initialized the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREPASSED to DEM.

PREFAILED to DEM.

4

Detection Criteria:

**[SWS\_Eth\_00174]** d

**[SWS\_Eth\_00219]** d

Detection Criteria:

Detection Criteria:

c

c

Secondary Parameters: None. Time Required: None. Monitor Frequency None.

Secondary Parameters: None. Time Required: None. Monitor Frequency None.

Error Name: ETH\_E\_CRC Short Description: CRC Failure

Error Name: ETH\_E\_RX\_FRAMES\_LOST Short Description: Ethernet Frames Lost.

Long Description: Monitors the loss of Ethernet frames during reception.

Long Description: Monitors invalid Ethernet frames during reception.

Fail When access to the Ethernet

Pass When access to the Ethernet

Fail When lost frames are detected the

Fail When invalid frames are detected the

Pass When Ethernet Controller is

5

71 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

to DEM.

Pass When Ethernet Controller is

to DEM.

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED

successfully initialized the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREPASSED to DEM.

successfully initialized the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREPASSED to DEM.

4

Fail When invalid frames are detected the

Fail When invalid frames are detected the

Pass When Ethernet Controller is

72 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

to DEM.

Pass When Ethernet Controller is

to DEM.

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

**[SWS\_Eth\_00220]** d

Detection Criteria:

c

c

c

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED

to DEM.

successfully initialized the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREPASSED to DEM.

successfully initialized the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREPASSED to DEM.

Fail When invalid frames are detected the

Fail When frame collisions are detected the

Pass When Ethernet Controller is

to DEM.

Pass When Ethernet Controller is

to DEM.

**[SWS\_Eth\_00222]** d

**[SWS\_Eth\_00223]** d

**[SWS\_Eth\_00224]** d

Detection Criteria:

Detection Criteria:

c

c

Error Name: ETH\_E\_ALIGNMENT Short Description: Frame Alignment Error Long Description: Monitors alignment errors.

Secondary Parameters: None. Time Required: None. Monitor Frequency None.

Secondary Parameters: None. Time Required: None. Monitor Frequency None.

Error Name: ETH\_E\_SINGLECOLLISION Short Description: Single Frame Collision

Error Name: ETH\_E\_MULTIPLECOLLISION Short Description: Multiple Frame Collision

Long Description: Monitors Ethernet multiple frame collision.

Detection Criteria: Fail When fram collisions are detected the

5

73 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

Long Description: Monitors Ethernet single frame collision.

successfully initialized the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREPASSED to DEM.

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED

successfully initialized the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREPASSED to DEM.

4

74 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

Secondary Parameters: None. Time Required: None. Monitor Frequency None.

Secondary Parameters: None. Time Required: None. Monitor Frequency None.

Error Name: ETH\_E\_LATECOLLISION Short Description: Late Frame Collision

Long Description: Monitors Ethernet late frame collision.

**[SWS\_Eth\_00225]** d

Detection Criteria:

c

c

Pass When Ethernet Controller is

Fail When frame collisions are detected the

Pass When Ethernet Controller is

to DEM.

<span id="page-74-0"></span>**8 API specification**

ment error detection is enabled.c

error detection is enabled.c

<span id="page-74-2"></span>**8.2 Imported types**

d

Comtype

Spi

*Upstream requirements:* [SRS\\_Eth\\_00127](#page-18-5)

*Module Header File Imported Type*

Dem Rte\_Dem\_Type.h Dem\_EventIdType

Icu Icu.h Icu\_ChannelType

<span id="page-74-1"></span>**8.1 API Parameters Checking**

the development error detection is enabled.c

This chapter lists all types included from the following modules:

<span id="page-74-3"></span>**[SWS\_Eth\_00026] Definition of imported datatypes of module Eth**

ComStack\_Types.h BufReq\_ReturnType ComStack\_Types.h ListElemStructType (draft) ComStackTypes.h TimeStampQualType (draft) ComStackTypes.h TimeStampType (draft)

ComStackTypes.h TimeTupleType (draft)

Rte\_Dem\_Type.h Dem\_EventStatusType

Spi.h Spi\_NumberOfDataType

5

75 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

Spi.h Spi\_ChannelType Spi.h Spi\_DataBufferType

<span id="page-74-4"></span>**[SWS\_Eth\_00394] CtrlIdx Parameter** dThe Eth driver APIs which has the parameter CtrlIdx shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error ETH\_E\_INV\_CTRL\_IDX when the develop-

<span id="page-74-5"></span>**[SWS\_Eth\_00395] ClkUnitIdx Parameter** dThe Eth driver APIs which has the parameter ClkUnitIdx shall check the parameter ClkUnitIdx for being valid. If the check fails, the function shall raise the development error ETH\_E\_INV\_CLKUNIT\_IDX when

<span id="page-74-6"></span>**[SWS\_Eth\_00396] Pointer Parameter** dThe Eth driver APIs which has any pointer parameter shall check the pointer parameter for being valid. If the check fails, the function shall raise the development error ETH\_E\_PARAM\_POINTER when the development

4

Spi.h Spi\_SequenceType Spi.h Spi\_StatusType

Std\_Types.h Std\_VersionInfoType

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

**[SWS\_Eth\_00156] Definition of datatype Eth\_ConfigType** d

*Description* Implementation specific structure of the post build configuration

**[SWS\_Eth\_91011] Definition of datatype Eth\_ModeType** d

<span id="page-75-4"></span>ETH\_MODE\_DOWN 0x00 disable the Ethernet Rx/Tx communication

ETH\_MODE\_ACTIVE 0x01 enable the Ethernet Rx/Tx communication

5

76 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

hardware

power-on mode

and set its corresponding hardware to a low-power sleep mode and initiate a sleep process, if the Ethernet hardware provides such a feature. E.g. request a sleep on data line for OA TC10 compatible Ethernet

and set its corresponding hardware to a

c

c

*Range*

<span id="page-75-0"></span>**8.3 Type definitions**

<span id="page-75-3"></span>*Name* Eth\_ConfigType *Kind* Structure

<span id="page-75-1"></span>**8.3.1 Eth\_ConfigType**

*Available via* Eth.h

<span id="page-75-2"></span>**8.3.2 Eth\_ModeType**

*Name* Eth\_ModeType *Kind* Enumeration

set its corresponding Ethernet hardware to a power-on mode and request an wake-up on the network, if the Ethernet hardware provides a wake-up feature. E.g. wake-up on data line for OA TC10 compatible Ethernet

note, this is only used in EthIf to support silent communicaton (see COMM\_SILENT\_ COMMUNICATION). In silent communication all transmission requests are rejected

0x02 enable the Ethernet Rx/Tx communication,

0x03 disable the Tx communication path. Please

hardware

EthSwt, EthTrcv) to enable and disable, respectively, the Ethernet communcation channel and set the corresponding hardware (e.g. Ethernet controller, Ethernet Switch port, Ethernet transceiver) to a low-power sleep and power on mode, respectively. The type also supports to transfer a wake-up request from the services layer (ComM) to the communication drivers (EthTrcv). This could be used e.g. for Ethernet hardware that has the capability to wake-up and sleep on data line

4

*Description* This is an generic type and used in the layers of the Ethernet communication stack (e.g. EthIf, Eth,

ETH\_MODE\_ACTIVE\_ WITH\_WAKEUP\_ REQUEST

ETH\_MODE\_ACTIVE\_TX\_

OFFLINE

(see OA TC10)

debugging.

**[SWS\_Eth\_00159] Definition of datatype Eth\_StateType** d

**[SWS\_Eth\_00160] Definition of datatype Eth\_FrameType** d

*Description* This type defines the Ethernet frame type used in the Ethernet frame header

<span id="page-76-2"></span>5

77 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

*Range* ETH\_STATE\_UNINIT 0x00 Driver is not yet configured

ETH\_STATE\_INIT 0x01 Driver is configured

*Description* Status supervision used for Development Error Detection. The state shall be available for

*Available via* Eth\_GeneralTypes.h

<span id="page-76-0"></span>**8.3.3 Eth\_StateType**

*Name* Eth\_StateType *Kind* Enumeration

*Available via* Eth\_GeneralTypes.h

<span id="page-76-1"></span>**8.3.4 Eth\_FrameType**

*Kind* Type *Derived from* uint16

*Name* Eth\_FrameType

c

c

4

*Available via* Eth\_GeneralTypes.h

**[SWS\_Eth\_00161] Definition of datatype Eth\_DataType** d

<span id="page-77-3"></span>*Basetype Variation* uint16 8 or 16 bit CPU uint32 32 bit CPU

**[SWS\_Eth\_00175] Definition of datatype Eth\_BufIdxType** d

uint8 8, 16 or 32 bit CPU

*Description* This type defines the Ethernet data type used for data transmission. Its definition depends on the

78 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-77-0"></span>**8.3.5 Eth\_DataType**

*Kind* Type

<span id="page-77-1"></span>**8.3.6 Eth\_BufIdxType**

*Kind* Type *Derived from* uint32

<span id="page-77-2"></span>*Name* Eth\_BufIdxType

*Available via* Eth\_GeneralTypes.h

*Description* Ethernet buffer identifier type.

*Derived from*

c

c

*Name* Eth\_DataType

*Available via* Eth\_GeneralTypes.h

used CPU.

c

<span id="page-78-0"></span>**8.3.7 Eth\_RxStatusType**

*Range*

c

*Range*

c

*Name* Eth\_RxStatusType *Kind* Enumeration

*Available via* Eth\_GeneralTypes.h

<span id="page-78-1"></span>**8.3.8 Eth\_FilterActionType**

*Name* Eth\_FilterActionType *Kind* Enumeration

*Available via* Eth\_GeneralTypes.h

**[SWS\_Eth\_00162] Definition of datatype Eth\_RxStatusType** d

ETH\_RECEIVED\_MORE\_ DATA\_AVAILABLE

<span id="page-78-3"></span>ETH\_RECEIVED 0x00 Ethernet frame has been received, no further

ETH\_NOT\_RECEIVED 0x01 Ethernet frame has not been received, no

ETH\_ADD\_TO\_FILTER 0x00 add the MAC address to the filter, meaning

*Description* The Enumeration Type Eth\_FilterActionType describes the action to be taklen for the MAC address

79 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

allow reception

layer

<span id="page-78-2"></span>0x01 remove the MAC address from the filter,

meaning reception is blocked in the lower

*Description* Used as out parameter in Eth\_Receive() indicates whether a frame has been received and if so,

whether more frames are available or frames got lost.

**[SWS\_Eth\_00163] Definition of datatype Eth\_FilterActionType** d

ETH\_REMOVE\_FROM\_

given in \*PhysAddrPtr.

FILTER

frames available

further frames available

0x02 Ethernet frame has been received, more frames are available

<span id="page-79-0"></span>**8.3.9 Eth\_TimeStampQualType**

*Name* Eth\_TimeStampQualType (obsolete)

shall discard the time stamp. **Tags:** atp.Status=obsolete

<span id="page-79-4"></span>**[SWS\_Eth\_00178] Definition of datatype Eth\_TimeStampType**

*Type* uint32

*Type* uint32

*Type* uint16

FFFF] Bit 30 and 31 reserved, default: 0

**Tags:** atp.Status=obsolete

*Comment* Nanoseconds part of the time

*Comment* 32 bit LSB of the 48 bits Seconds part of the time

*Comment* 16 bit MSB of the 48 bits Seconds part of the time

0 to 999999999ns [0x3B9A C9FF] invalid value in nanoseconds: [0x3B9A CA00] to [0x3FFF

*Description* Variables of this type are used for expressing time stamps including relative time and absolute

0 to 281474976710655s == 3257812230d [0xFFFF FFFF FFFF]

80 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

calendar time. The absolute time starts at 1970-01-01.

*Status:* OBSOLETE

*Kind* Enumeration

*Available via* Eth\_GeneralTypes.h

<span id="page-79-1"></span>**8.3.10 Eth\_TimeStampType**

*Name* Eth\_TimeStampType (obsolete)

<span id="page-79-2"></span>nanoseconds

seconds

secondsHi

*Available via* Eth\_GeneralTypes.h

*Status:* OBSOLETE

*Kind* Structure

d

c

d

c

*Elements*

*Range*

<span id="page-79-3"></span>**[SWS\_Eth\_00177] Definition of datatype Eth\_TimeStampQualType**

ETH\_VALID 0 – ETH\_INVALID 1 –

ETH\_UNCERTAIN 2 –

*Description* Depending on the HW, quality information regarding the evaluated time stamp might be supported.

If not supported, the value shall be always Valid. For Uncertain and Invalid values, the upper layer

<span id="page-80-0"></span>**8.3.11 Eth\_TimeIntDiffType**

*Name* Eth\_TimeIntDiffType (obsolete)

<span id="page-80-2"></span>diff

sign

*Available via* Eth\_GeneralTypes.h

<span id="page-80-1"></span>**8.3.12 Eth\_RateRatioType**

*Name* Eth\_RateRatioType (obsolete)

*Status:* OBSOLETE

*Kind* Structure

*Available via* Eth\_GeneralTypes.h

*Status:* OBSOLETE

*Kind* Structure

d

c

d

c

*Elements*

*Elements*

<span id="page-80-3"></span>**[SWS\_Eth\_00179] Definition of datatype Eth\_TimeIntDiffType**

*Type* [Eth\\_TimeStampType](#page-79-2) *Comment* time difference

*Comment* Positive (True) / negative (False) time

*Type* boolean

<span id="page-80-4"></span>**[SWS\_Eth\_00180] Definition of datatype Eth\_RateRatioType**

*Type* [Eth\\_TimeIntDiffType](#page-80-2)

*Type* [Eth\\_TimeIntDiffType](#page-80-2)

*Comment* IngressTimeStampSync2 - IngressTimeStampSync1

81 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

*Comment* OriginTimeStampSync2[FUP2] - OriginTimeStampSync1[FUP1]

IngressTimeStampDelta

OriginTimeStampDelta

*Description* Variables of this type are used to express frequency ratios. **Tags:** atp.Status=obsolete

*Description* Variables of this type are used to express time differences. **Tags:** atp.Status=obsolete

<span id="page-81-0"></span>**8.3.13 Eth\_MacVlanType**

*Name* Eth\_MacVlanType

*Available via* Eth\_GeneralTypes.h

<span id="page-81-1"></span>**8.3.14 Eth\_CounterType**

*Name* Eth\_CounterType

*Kind* Structure

*Elements*

MacAddr

VlanId

SwitchPort

*Kind* Structure

d

c

*Elements*

<span id="page-81-2"></span>**[SWS\_Eth\_91001] Definition of datatype Eth\_MacVlanType**

*Type* Array of uint8

*Comment* Specifies the VLAN address 0..65535

*Description* This type is used to read out addresses from the address resolution logic (ARL) table of the switch.

*Comment* Specifies the MAC address [0..255,0..255,0..255,0..255,0..255,0..255]

*Comment* Specifies the ports of the switch as bit mask (0x00000001->Port0,

typedef struct { uint8 MacAddr[6U]; uint16 VlanId; uint32 SwitchPort; } Eth\_MacVlanType; In case of Macaddr contains a Multicast Address MacVlanType.SwitchPort shall be handled as Bitmask, each bit represents a Switch Port, Bit 0 represents EthSwichtPortIdx = 0 , Bit 1 represents EthSwichtPortIdx = 1 and so on. In case of Macaddr contains not a Multicast Address MacVlanType.SwitchPort shall be handled as a value representing the EthSwitchPortIdx.

0x80000001->Port31+Port0)

*Size* 6

*Type* uint16

*Type* uint32

**[SWS\_Eth\_91007] Definition of datatype Eth\_CounterType** d

*Type* uint32

*Type* uint32

*Type* uint32

*Comment* dropped packets due to buffer overrun

*Comment* dropped packets due to CRC errors

5

82 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-81-3"></span>DropPktBufOverrun

DropPktCrc

UndersizePkt

*Upstream requirements:* [SRS\\_Eth\\_00121,](#page-18-1) [SRS\\_Eth\\_00072](#page-18-6)

4

OversizePkt

AlgnmtErr

SqeTestErr

DiscInbdPkt

ErrInbdPkt

DiscOtbdPkt

ErrOtbdPkt

SnglCollPkt

MultCollPkt

DfrdPkt

LatCollPkt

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

*Comment* number of undersize packets which were less than 64 octets long

well formed. (see IETF RFC 1757)

*Comment* number of oversize packets which are longer than 1518 octets

well formed. (see IETF RFC 1757)

*Comment* number of alignment errors, i.e. packets which are received and are

*Comment* SQE test error according to IETF RFC1643 dot3StatsSQETestErrors

*Comment* The number of inbound packets which were chosen to be discarded

*Comment* The number of outbound packets which were chosen to be discarded

*Comment* Single collision frames: A count of successfully transmitted frames on

*Comment* Multiple collision frames: A count of successfully transmitted frames on

*Comment* Number of deferred transmission: A count of frames for which the first

RFC 2233 ifInDiscards)

*Comment* total number of erroneous inbound packets

*Comment* total number of erroneous outbound packets

Transmissions)

5

83 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

(excluding framing bits, but including FCS octets) and were otherwise

(excluding framing bits, but including FCS octets) and were otherwise

not an integral number of octets in length and do not pass the CRC.

even though no errors had been detected to prevent their being deliverable to a higher-layer protocol. One possible reason for discarding such a packet could be to free up buffer space. (see IETF

even though no errors had been detected to prevent their being transmitted. One possible reason for discarding such a packet could be to free up buffer space. (see IETF RFC 2233 ifOutDiscards)

a particular interface for which transmission is inhibited by exactly one collision. (see IETF RFC1643 dot3StatsSingleCollisionFrames)

a particular interface for which transmission is inhibited by more than one collision. (see IETF RFC1643 dot3StatsMultipleCollisionFrames)

transmission attempt on a particular interface is delayed because the

medium is busy. (see IETF RFC1643 dot3StatsDeferred

4

*Comment* hardware dependent counter value

*Comment* hardware dependent counter value

*Comment* hardware dependent counter value

*Comment* hardware dependent counter value

HwDepCtr0

HwDepCtr1

HwDepCtr2

HwDepCtr3

*Description* Statistic counter for diagnostics.

*Upstream requirements:* [SRS\\_Eth\\_00127](#page-18-5)

*Name* Eth\_RxStatsType

*Kind* Structure

*Available via* Eth\_GeneralTypes.h

<span id="page-83-0"></span>**8.3.15 Eth\_RxStatsType**

c

d

*Elements*

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

<span id="page-83-1"></span>**[SWS\_Eth\_91002] Definition of datatype Eth\_RxStatsType**

*Type* uint32

*Type* uint32

*Type* uint32

RxStatsBroadcastPkts

<span id="page-83-2"></span>RxStatsDropEvents

RxStatsOctets

RxStatsPkts

*Comment* Number of late collisions: The number of times that a collision is

*Comment* The total number of events in which packets were dropped by the

*Comment* The total number of octets of data (including those in bad packets)

*Comment* The total number of packets (including bad packets, broadcast

2819 MIB etherStatsPkts

5

84 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

etherStatsDropEvents.

probe due to lack of resources. Also described in IETF RFC 2819 MIB

received on the network (excluding framing bits but including FCS octets). Also described in IETF RFC 2819 MIB etherStatsOctets.

packets, and multicast packets) received. Also described in IETF RFC

detected on a particular interface later than 512 bit-times into the transmission of a packet. (see IETF RFC1643 dot3StatsLateCollisions)

4

BroadcastPkts

MulticastPkts.

*Comment* The total number of good packets received that were directed to the

*Comment* The total number of good packets received that were directed to a

*Comment* The total number of packets received that had a length of bertween 64

*Comment* The total number of packets received that were less than 64 octets

*Comment* The total number of packets received that were longer than 1518

*Comment* The total number of packets received that were less than 64 octets in

*Comment* The total number of packets received that were longer than 1518

*Comment* The best estimate of the total number of collisions on this Ethernet

*Comment* The total number of packets (including bad packets) received that were

MIB etherStatsJabbers.

Pkts64Octets

5

85 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

StatsUndersizePkts.

StatsOversizePkts

Fragments.

IETF RFC 2819 MIB etherStatsCRCAlignErrors

broadcast address. Also described in IETF RFC 2819 MIB etherStats

multicast address. Also described in IETF RFC 2819 MIB etherStats

and 1518 octets that had either a bad Frame Check Sequence (FCS) with an integral number of octets (FCS Error) or a bad FCS with a non-integral number of octets (Alignment Error). Also described in

long (excluding framing bits, but including FCS octets) and were otherwise well formed. Also described in IETF RFC 2819 MIB ether

octets (excluding framing bits, but including FCS octets) and were otherwise well formed. Also described in IETF RFC 2819 MIB ether

length (excluding framing bits but including FCS octets) and had either a bad Frame Check Sequence (FCS) with an integral number of octets (FCS Error) or a bad FCS with a non-integral number of octets (Alignment Error). Also described in IETF RFC 2819 MIB etherStats

octets, and had either a bad Frame Check Sequence (FCS) with an integral number of octets (FCS Error) or a bad FCS with a non-integral number of octets (Alignment Error). Also described in IETF RFC 2819

segment. Also described in IETF RFC 2819 MIB etherStatsCollisions

64 octets in length. Also described in IETF RFC 2819 MIB etherStats

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

RxStatsPkts65to127Octets *Type* uint32

RxStatsMulticastPkts

RxStatsCrcAlignErrors

RxStatsUndersizePkts

RxStatsOversizePkts

RxStatsFragments

RxStatsJabbers

RxStatsCollisions

RxStatsPkts64Octets

4

RxStatsPkts128to255Octets *Type* uint32

RxStatsPkts256to511Octets *Type* uint32

RxStatsPkts512to1023Octets *Type* uint32

RxStatsPkts1024to1518Octets *Type* uint32

*Type* uint32

<span id="page-85-1"></span>**[SWS\_Eth\_91003] Definition of datatype Eth\_TxStatsType**

*Type* uint32

*Type* uint32

<span id="page-85-2"></span>TxNumberOfOctets

TxNUcastPkts

RxUnicastFrames

*Description* Statistic counter for diagnostics.

*Upstream requirements:* [SRS\\_Eth\\_00127](#page-18-5)

*Name* Eth\_TxStatsType *Kind* Structure

*Available via* Eth\_GeneralTypes.h

<span id="page-85-0"></span>**8.3.16 Eth\_TxStatsType**

c

d

*Elements*

*Comment* The total number of packets (including bad packets) received that were

*Comment* The total number of packets (including bad packets) received that were

*Comment* The total number of packets (including bad packets) received that were

*Comment* The total number of packets (including bad packets) received that were

2819 MIB etherStatsPkts512to1023Octets

*Comment* The total number of packets (including bad packets) received that were

2819 MIB etherStatsPkts1024to1518Octets

*Comment* The number of subnetwork-unicast packets delivered to a higher-layer

*Comment* The total number of octets transmitted out of the interface, including

5

86 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

framing characters. Also described in IETF RFC1213 MIB ifOutOctets.

2819 MIB etherStatsPkts256to511Octets

2819 MIB etherStatsPkts128to255Octets

2819 MIB etherStatsPkts65to127Octets

between 65 and 127 octets in length. Also described in IETF RFC

between 128 and 255 octets in length. Also described in IETF RFC

between 256 and 511 octets in length. Also described in IETF RFC

between 512 and 1023 octets in length. Also described in IETF RFC

between 1024 and 1518 octets in length. Also described in IETF RFC

protocol. Also described in IETF RFC1213 MIB ifInUcastPkts

4

UcastPkts.

<span id="page-86-1"></span>**[SWS\_Eth\_91004] Definition of datatype Eth\_TxErrorCounterValuesType**

Discards

OutErrors

TxUniCastPkts

*Description* Statistic counter for diagnostics.

<span id="page-86-0"></span>**8.3.17 Eth\_TxErrorCounterValuesType**

*Upstream requirements:* [SRS\\_Eth\\_00127](#page-18-5)

*Name* Eth\_TxErrorCounterValuesType

TxDroppedNoErrorPkts

TxDroppedErrorPkts

TxDeferredTrans

TxSingleCollision

*Type* uint32

*Type* uint32

*Type* uint32

*Type* uint32

*Kind* Structure

*Available via* Eth\_GeneralTypes.h

c

d

*Elements*

*Type* uint32

*Comment* The total number of packets that higher-level protocols requested be

*Comment* The total number of packets that higher-level protocols requested be

*Comment* The number of outbound packets which were chosen to be discarded

*Comment* transmitted because of errors. Also described in IETF RFC1213 MIB if

*Comment* A count of frames for which the first transmission attempt on a

DeferredTransmissions

5

87 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-86-2"></span>even though no errors had been detected to prevent their being transmitted. One possible reason for discarding such a packet could be to free up buffer space. Also described in IETF RFC1213 MIB ifOut

particular interface is delayed because the medium is busy. The count represented by an instance of this object does not include frames involved in collisions. Also described in IETF RFC1643 MIB dot3Stats

transmitted to a non-unicast (i.e., a subnetwork-broadcast or subnetwork-multicast) address, including those that were discarded or not sent. Also described in IETF RFC1213 MIB ifOutNUcastPkts

transmitted to a subnetwork-unicast address, including those that were discarded or not sent. Also described in IETF RFC1213 MIB ifOut

4

TxMultipleCollision

TxLateCollision

TxExcessiveCollison

*Description* Statistic counters for diagnostics.

*Available via* Eth\_GeneralTypes.h

<span id="page-87-0"></span>**8.3.18 Eth\_SpiStatusType**

*Status:* DRAFT

*Kind* Structure

*Elements* SpiStatusRegister

*Name* Eth\_SpiStatusType (draft)

c

d

*Type* uint32

*Type* uint32

*Type* uint32

<span id="page-87-1"></span>**[SWS\_Eth\_91013] Definition of datatype Eth\_SpiStatusType**

*Type* uint32

<span id="page-87-2"></span>5

88 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

*Upstream requirements:* [SRS\\_Eth\\_00147,](#page-18-7) [SRS\\_Eth\\_00120](#page-18-8)

*Comment* A count of successfully transmitted frames on a particular interface for

*Comment* A count of successfully transmitted frames on a particular interface for

dot3StatsSingleCollisionFrames

MultipleCollisionFrames.

*Comment* The number of times that a collision is detected on a particular

RFC1643 MIB dot3StatsLateCollisions

*Comment* A count of frames for which transmission on a particular interface fails

dot3StatsExcessiveCollisions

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

89 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

Sync

*Available via* Eth.h

c

*Type* boolean

*Type* uint8

*Type* uint8

*Description* Returns the Spi status, errors and configuration state. **Tags:** atp.Status=draft

BufferStatusTxCredit

BufferStatusRxCredit

<span id="page-89-0"></span>**8.3.19 Eth\_RateDeviationType**

*Status:* DRAFT

*Kind* Structure

*Available via* Eth.h

d

c

d

c

*Range*

*Elements*

*Upstream requirements:* [RS\\_TS\\_20075](#page-17-5)

*Name* Eth\_RateDeviationType (draft)

*Description* Rate deviation value and status

<span id="page-89-1"></span>**8.3.20 Eth\_RateDeviationStatusType**

*Status:* DRAFT

*Kind* Type *Derived from* uint8

*Available via* Eth.h

*Upstream requirements:* [RS\\_TS\\_20075](#page-17-5)

*Name* Eth\_RateDeviationStatusType (draft)

ETH\_RATE\_NOT\_ AVAILABLE

**Tags:** atp.Status=draft

*Description* Type that indicates the current status of the rate calculation

rateDeviationValue

rateDeviationStatus

**Tags:** atp.Status=draft

*Type* sint32

*Comment* Rate deviation value (resolution: 2 -41)

*Comment* Current state of the rate deviation calculation

*Type* [Eth\\_RateDeviationStatusType](#page-89-4)

<span id="page-89-3"></span>**[SWS\_Eth\_91016] Definition of datatype Eth\_RateDeviationStatusType**

ETH\_RATE\_OK 0x00 A valid rate deviaton value is

ETH\_RATE\_EXCEEDED 0xFF The calculated rate deviation

90 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

available/calculated

available/calculated

value exceeds limits

<span id="page-89-4"></span>0xFE No valid rate deviation value

<span id="page-89-2"></span>**[SWS\_Eth\_91015] Definition of datatype Eth\_RateDeviationType**

<span id="page-90-0"></span>**8.3.21 Eth\_StreamStatisticCounterType**

*Name* Eth\_StreamStatisticCounterType

BucketIdx

CounterValue

*Type* uint8

*Type* uint32

*Description* Type for holding the bucket counter values for a stream.

This is a list of functions provided for upper layer modules.

**[SWS\_Eth\_00027] Definition of API function Eth\_Init** d

[const Eth\\_ConfigType\\*](#page-75-3) CfgPtr

*Parameters (in)* CfgPtr Points to the implementation specific structure

**[SWS\_Eth\_00028]** dThe function shall store the access to the configuration structure

91 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

*Comment* Bucket Index

*Comment* Bucket counter value

*Kind* Structure

*Available via* Eth\_GeneralTypes.h

<span id="page-90-1"></span>**8.4 Function definitions**

*Service Name* Eth\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Eth.h

for subsequent API calls.c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Eth\_Init (

)

*Description* Initializes the Ethernet Driver

<span id="page-90-2"></span>**8.4.1 Eth\_Init**

*Elements*

c

<span id="page-90-3"></span>**[SWS\_Eth\_91027] Definition of datatype Eth\_StreamStatisticCounterType** d

**[SWS\_Eth\_00275]** dThe function shall for all configured Ethernet controllers in the

• Configure all controller configuration parameters (e.g. interrupts, frame length,

**Note:** The implementation has to ensure that the control capabilities (e.g. MDIO) provided by an Ethernet controller which are used by other driver modules (e.g. Ethernet switch driver) are always available independent of the requested mode (ETH\_MODE\_ DOWN or ETH\_MODE\_ACTIVE). Therefore the Ethernet driver may initialize the con-

dIf the config parameter EthCtrlConfigSwBufferHandling is set to TRUE, then all SW

dIf the config parameter EthCtrlConfigSwBufferHandling is set to TRUE, then all SW

dIf the config parameter [EthPhcSupport](#page-202-0) is set to TRUE, then the Ethernet driver shall check for all configured Ethernet controllers if [EthCtrlClk](#page-139-0)s are configured. If [EthC](#page-139-0)[trlClk](#page-139-0)s are configured, then the Ethernet driver shall initialize the Ethernet controller

**[SWS\_Eth\_00029]** dThe function shall change the state of the component from ETH\_

92 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

hardware clocks, set the intialization value to zero and start the hardware clock.c

• Disable Rx/Tx communication of all Ethernet controllers

• delete all pending transmit and receive requests.

FIFOs and SW buffer pools shall be initialized with '0'c

queues and SW buffer pools shall be initialized with '0'.c

*Note:* For more details see [7.1.9](#page-54-0) Buffer handling.

• Configure all transmit / receive resources (e.g. buffer initialization)

• Clear pending Ethernet interrupts

current EthConfigSet:

frame filter, ...)

trol capabilities within Eth\_Init.

**[SWS\_Eth\_00300]** *Status:* OBSOLETE

**[SWS\_Eth\_00312]** *Status:* DRAFT

<span id="page-91-0"></span>**[SWS\_Eth\_00350]**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-18-9)

STATE\_UNINIT to ETH\_STATE\_INIT.c

c

**[SWS\_Eth\_00039]** dThe function shall check the access to the Ethernet controller. If

the check fails, the function shall raise the production error ETH\_E\_ACCESS.c

<span id="page-92-1"></span>**[SWS\_Eth\_91009] Definition of API function Eth\_SetControllerMode** d

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

controller

controller

**[SWS\_Eth\_00276]** dThe function shall put the controller in the specified mode given in

**–** Reset all transmit and receive buffers (i.e. ignore all pending transmission

**–** Disable Tx/Rx communication of the Ethernet controller

**–** Activate Rx/Tx communication of the Ethernet controller

93 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

CtrlMode ETH\_MODE\_DOWN: Disable Rx/Tx communication of the

E\_NOT\_OK: Service denied

ETH\_MODE\_ACTIVE: Enable Rx/Tx communication of the

**[SWS\_Eth\_00031]** d*Eth\_Init()* shall be called during initialization.c

<span id="page-92-0"></span>**8.4.2 Eth\_SetControllerMode**

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* Eth.h

the parameter 'CtrlMode':

c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Eth\_SetControllerMode

)

*Syntax* Std\_ReturnType Eth\_SetControllerMode ( uint8 CtrlIdx, [Eth\\_ModeType](#page-75-4) CtrlMode

*Return value* Std\_ReturnType E\_OK: Service accepted

• Upon mode ETH\_MODE\_DOWN the driver shall:

**–** Enable all transmit and receive buffers

and reception requests)

• Upon mode ETH\_MODE\_ACTIVE:

*Description* Enables / Disables Rx/Tx communication of the indexed controller

**[SWS\_Eth\_00301]** dIf development error detection is enabled: the function shall check the parameter CtrlMode. If the given mode is other than ETH\_MODE\_ACTIVE or ETH\_MODE\_DOWN, the function shall raise the develop-

**[SWS\_Eth\_00168]** dThe function shall check the access to the Ethernet controller. If the check fails, the function shall raise the production error ETH\_E\_ACCESS and

**[SWS\_Eth\_00045]** d*Eth\_Init()* shall be called before *Eth\_SetControllerMode()*.c

**[SWS\_Eth\_91010] Definition of API function Eth\_GetControllerMode** d

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Parameters (out)* CtrlModePtr ETH\_MODE\_DOWN: the Rx/Tx communication of the controller is disabled

is enabled

**[SWS\_Eth\_00277]** dThe function shall read the current Rx/Tx communication state of

94 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**[SWS\_Eth\_00051]** d*Eth\_Init()* shall be called before *Eth\_GetControllerMode()*.c

ETH\_MODE\_ACTIVE: the Rx/Tx communication of the controller

E\_NOT\_OK: controller mode could not be obtained

[Eth\\_ModeType\\*](#page-75-4) CtrlModePtr

ment error ETH\_E\_INV\_MODE.c

<span id="page-93-0"></span>**8.4.3 Eth\_GetControllerMode**

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* Eth.h

the indexed controller.c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Eth\_GetControllerMode

)

*Syntax* Std\_ReturnType Eth\_GetControllerMode ( uint8 CtrlIdx,

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the communication state of the indexed controller

return E\_NOT\_OK.c

<span id="page-94-0"></span>**8.4.4 Eth\_GetPhysAddr**

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Available via* Eth.h

<span id="page-94-1"></span>**8.4.5 Eth\_SetPhysAddr**

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous

*Service Name* Eth\_SetPhysAddr

*Syntax* void Eth\_SetPhysAddr (

)

c

controller.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Eth\_GetPhysAddr

*Syntax* void Eth\_GetPhysAddr (

)

*Return value* void None

**[SWS\_Eth\_00052] Definition of API function Eth\_GetPhysAddr** d

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Description* Obtains the physical source address used by the indexed controller

*Parameters (out)* PhysAddrPtr Physical source address (MAC address) in network byte order.

**[SWS\_Eth\_00053]** dThe function shall read the source address used by the indexed

**[SWS\_Eth\_00057]** d*Eth\_Init()* shall be called before *Eth\_GetPhysAddr()*.c

**[SWS\_Eth\_00151] Definition of API function Eth\_SetPhysAddr** d

const uint8\* PhysAddrPtr

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver.

5

95 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

PhysAddrPtr Pointer to memory containing the physical source address (MAC address) in network byte order.

uint8 CtrlIdx,

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

uint8 CtrlIdx, uint8\* PhysAddrPtr

4

**[SWS\_Eth\_00139]** dThe function shall update the source address used by the indexed

**[SWS\_Eth\_00143]** d*Eth\_Init()* shall be called before *Eth\_SetPhysAddr()*.c

**[SWS\_Eth\_00152] Definition of API function Eth\_UpdatePhysAddrFilter** d

CtrlIdx Index of the controller within the context of the Driver

Action Add or remove the address from the controllers filter.

*Description* Update the physical source address to/from the indexed controller filter. If the controller is not capable to do the filtering, the software has to do this.

**[SWS\_Eth\_00150]** dThe function shall update the physical address receive filter of the

**[SWS\_Eth\_00245]** dThe Ethernet driver module will receive a frame when the destination Address match the PhyAddrPtr passed here. (e.g matching can be done via hash

96 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

PhysAddrPtr Pointer to memory containing the physical destination address

destination address of the layer 2 packet.

E\_NOT\_OK: filter could not be changed

(MAC address) in network byte order. This is the multicast

*Description* Sets the physical source address used by the indexed controller

*Available via* Eth.h

<span id="page-95-0"></span>**8.4.6 Eth\_UpdatePhysAddrFilter**

*Service Name* Eth\_UpdatePhysAddrFilter

)

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Available via* Eth.h

table or simple pattern matching)c

indexed controller.c

*Parameters (in)*

c

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType Eth\_UpdatePhysAddrFilter ( uint8 CtrlIdx,

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

const uint8\* PhysAddrPtr, [Eth\\_FilterActionType](#page-78-2) Action

*Return value* Std\_ReturnType E\_OK: filter was successfully changed

c

controller.c

**Note:** Underlying HW mechanism can be used if available. Otherwise the Ethernet

**[SWS\_Eth\_00246]** dIf the matching is positive, the upper layer shall be notified by

**[SWS\_Eth\_00167]** d*Eth\_Init()* shall be called before *Eth\_UpdatePhysAddrFilter()*.c

**[SWS\_Eth\_00144]** dIf the physical source address (MAC address) is set to FF:FF:FF:

**[SWS\_Eth\_00146]** dIf this API is used and the hardware does not support filtering,

**[SWS\_Eth\_00147]** dIf the physical source address (MAC address) is set to 00:00:00: 00:00:00, this shall reduce the filter to the controllers unique unicast MAC address and

> CtrlIdx Index of the controller within the context of the Ethernet Driver TrcvIdx Index of the transceiver on the MII (see [21] for details)

RegIdx Index of the transceiver register on the MII (see [21] for details)

RegVal Value to be written into the indexed register (see [21] for details)

E\_NOT\_OK: Service denied

driver needs to do this by software.

If the matching is negative, the frame shall be discarded.c

promiscuous mode shall be enabled during initialization.c

<span id="page-96-1"></span>**[SWS\_Eth\_00058] Definition of API function Eth\_WriteMii** d

uint8 CtrlIdx, uint8 TrcvIdx, uint8 RegIdx, uint16 RegVal

*Return value* Std\_ReturnType E\_OK: Service accepted

*Description* Configures a transceiver register or triggers a function offered by the receiver

5

97 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

FF:FF:FF, this shall completely open the filter.c

end promiscuous mode if it was turned on.c

*Syntax* Std\_ReturnType Eth\_WriteMii (

)

<span id="page-96-0"></span>**8.4.7 Eth\_WriteMii**

*Service Name* Eth\_WriteMii

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

calling RxIndication() callback.

4

dThe function shall check the communication with the Ethernet Controller. If the check fails, the function shall report the runtime error code ETH\_E\_COMMUNICATION and

dThe function shall write the specified transceiver register through the MII according to

dIf Clause 45 registers need to be writen via this access mechanism, the API shall use the register 13 and 14 to access them as explicitly specified by the annex 22D [\[17\]](#page-13-2).c

dIf EthCtrlEnableSpiInterface is TRUE, the function shall process the write request as

dThe function shall write the MDIO synchronously and return E\_OK when the access

**[SWS\_Eth\_00062]** dThe function shall be pre compile time configurable On/Off by the

98 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

*Available via* Eth.h

**[SWS\_Eth\_00286]** *Status:* DRAFT

return E\_NOT\_OK.c

<span id="page-97-3"></span>**[SWS\_Eth\_00278]**

<span id="page-97-2"></span>**[SWS\_Eth\_00273]**

<span id="page-97-0"></span>**[SWS\_Eth\_00287]**

finished.c

*Status:* DRAFT

<span id="page-97-1"></span>**[SWS\_Eth\_00390] Sync write** *Status:* DRAFT

described in the TC6 [\[11\]](#page-12-12).c

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00148](#page-18-10)

*Upstream requirements:* [SRS\\_Eth\\_00148](#page-18-10)

*Upstream requirements:* [SRS\\_Eth\\_00147,](#page-18-7) [SRS\\_Eth\\_00146](#page-18-2)

*Upstream requirements:* [SRS\\_Eth\\_00148,](#page-18-10) [SRS\\_Eth\\_00147,](#page-18-7) [SRS\\_Eth\\_00146](#page-18-2)

configuration parameter: EthCtrlEnableMii [\[ECUC\\_Eth\\_00012\]](#page-130-1).c

**[SWS\_Eth\_00063]** d*Eth\_Init()* shall be called before *Eth\_WriteMii()*.c

Clause 22 [\[17\]](#page-13-2) for the indexed controller.c

c

<span id="page-98-0"></span>**8.4.8 Eth\_ReadMii**

*Service Name* Eth\_ReadMii

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Available via* Eth.h

*Status:* DRAFT

*Status:* DRAFT

Clause 22 [\[17\]](#page-13-2) for the indexed controller.c

*Upstream requirements:* [SRS\\_Eth\\_00148](#page-18-10)

<span id="page-98-2"></span>**[SWS\_Eth\_00289]**

return E\_NOT\_OK.c

<span id="page-98-1"></span>**[SWS\_Eth\_00279]**

<span id="page-98-3"></span>**[SWS\_Eth\_00274]**

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType Eth\_ReadMii (

)

*Description* Reads a transceiver register

<span id="page-98-4"></span>**[SWS\_Eth\_00064] Definition of API function Eth\_ReadMii** d

CtrlIdx Index of the controller within the context of the Ethernet Driver TrcvIdx Index of the transceiver on the MII (see [21] for details)

RegIdx Index of the transceiver register on the MII (see [21] for details)

E\_NOT\_OK: Service denied

*Parameters (out)* RegValPtr Filled with the register content of the indexed register (see [21] for details)

dThe function shall check the communication with the Ethernet Controller. If the check fails, the function shall report the runtime error code ETH\_E\_COMMUNICATION and

dThe function shall read the specified transceiver register through the MII according to

dIf Clause 45 registers need to be read via this access mechanism, the API shall use the register 13 and 14 to access them as explicitly specified by the annex 22D [\[17\]](#page-13-2).c

99 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

uint8 CtrlIdx, uint8 TrcvIdx, uint8 RegIdx, uint16\* RegValPtr

*Return value* Std\_ReturnType E\_OK: Service accepted

*Upstream requirements:* [SRS\\_Eth\\_00148,](#page-18-10) [SRS\\_Eth\\_00146](#page-18-2)

*Upstream requirements:* [SRS\\_Eth\\_00148,](#page-18-10) [SRS\\_Eth\\_00146](#page-18-2)

<span id="page-99-2"></span>**[SWS\_Eth\_00290]**

finished.c

d

c

*Status:* DRAFT

described in the TC6 [\[11\]](#page-12-12).c

<span id="page-99-3"></span>**[SWS\_Eth\_00391] Sync read** *Status:* DRAFT

<span id="page-99-0"></span>**8.4.9 Eth\_GetCounterValues**

*Upstream requirements:* [SRS\\_Eth\\_00127](#page-18-5)

*Service Name* Eth\_GetCounterValues

*Service ID [hex]* 0x14

*Parameters (inout)* None

*Available via* Eth.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType Eth\_GetCounterValues ( uint8 CtrlIdx,

*Return value* Std\_ReturnType E\_OK: success

*Upstream requirements:* [SRS\\_Eth\\_00148,](#page-18-10) [SRS\\_Eth\\_00146,](#page-18-2) [SRS\\_Eth\\_00147](#page-18-7)

*Upstream requirements:* [SRS\\_Eth\\_00148,](#page-18-10) [SRS\\_Eth\\_00147,](#page-18-7) [SRS\\_Eth\\_00146](#page-18-2)

configuration parameter: EthCtrlEnableMii [\[ECUC\\_Eth\\_00012\]](#page-130-1).c

**[SWS\_Eth\_00070]** d*Eth\_Init()* shall be called before *Eth\_ReadMii()*.c

<span id="page-99-1"></span>**[SWS\_Eth\_00226] Definition of API function Eth\_GetCounterValues**

[Eth\\_CounterType\\*](#page-81-3) CounterPtr

values is described at Eth\_CounterType.

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Parameters (out)* CounterPtr counter values according to IETF RFC 1757, RFC 1643 and RFC 2233.

*Description* Reads a list with drop counter values of the corresponding controller. The meaning of these

100 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

E\_NOT\_OK: counter values read failure

dIf EthCtrEnableSpiInterface is TRUE, the function shall process the read request as

dThe function shall read the MDIO synchronously and return E\_OK when the access

**[SWS\_Eth\_00069]** dThe function shall be pre compile time configurable On/Off by the

**[SWS\_Eth\_00227]** dThe function shall read a list of values from the indexed con-

**[SWS\_Eth\_00231]** dThe function Eth\_GetCounterValues shall be pre compile time configurable On/Off by the configuration parameter: EthGetCounterValuesApi

**[SWS\_Eth\_00232]** d*Eth\_Init()* shall be called before *Eth\_GetCounterValues()*.c

<span id="page-100-1"></span>**[SWS\_Eth\_00233] Definition of API function Eth\_GetRxStats**

troller.c

d

c

[\[ECUC\\_Eth\\_00035\]](#page-200-0).c

<span id="page-100-0"></span>**8.4.10 Eth\_GetRxStats**

*Upstream requirements:* [SRS\\_Eth\\_00127](#page-18-5)

*Syntax* Std\_ReturnType Eth\_GetRxStats (

*Return value* Std\_ReturnType E\_OK: success

)

uint8 CtrlIdx,

[Eth\\_RxStatsType\\*](#page-83-2) RxStats

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Parameters (out)* RxStats List of values according to IETF RFC 2819 (Remote Network

*Description* Returns the following list according to IETF RFC2819, where the maximal possible value shall

<span id="page-100-2"></span>**[SWS\_Eth\_00234]** dThe function shall read a list of values from the indexed controller

**[SWS\_Eth\_00238]** dThe function Eth\_GetRxStats shall be pre compile time config-

101 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

urable On/Off by the configuration parameter: EthGetRxStatsApi.c

Monitoring Management Information Base)

denote an invalid value, e.g. if this counter is not available: 1. etherStatsDropEvents 2. ether StatsOctets 3. etherStatsPkts 4. etherStatsBroadcastPkts 5. etherStatsMulticastPkts 6. ether StatsCrcAlignErrors 7. etherStatsUndersizePkts 8. etherStatsOversizePkts 9. etherStats Fragments 10. etherStatsJabbers 11. etherStatsCollisions 12. etherStatsPkts64Octets 13.

Pkts256to511Octets 16. etherStatsPkts512to1023Octets 17. etherStatsPkts1024to1518Octets

etherStatsPkts65to127Octets 14. etherStatsPkts128to255Octets 15. etherStats

E\_NOT\_OK: drop counter could not be obtained

*Service Name* Eth\_GetRxStats

*Service ID [hex]* 0x15

*Parameters (inout)* None

*Available via* Eth.h

according to [\[18\]](#page-13-3).c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-101-0"></span>**8.4.11 Eth\_GetTxStats**

d

c

d

*Upstream requirements:* [SRS\\_Eth\\_00127](#page-18-5)

*Syntax* Std\_ReturnType Eth\_GetTxStats (

*Return value* Std\_ReturnType E\_OK: success,

)

uint8 CtrlIdx,

[Eth\\_TxStatsType\\*](#page-85-2) TxStats

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Parameters (out)* TxStats List of values to read statistic values for transmission.

*Description* Returns the list of Transmission Statistics out of IETF RFC1213 defined with Eth\_TxStatsType,

dThe function Eth\_GetTxStats shall be pre compile time configurable On/Off by the

<span id="page-101-4"></span>**[SWS\_Eth\_91006] Definition of API function Eth\_GetTxErrorCounterValues**

[Eth\\_TxErrorCounterValuesType\\*](#page-86-2) TxErrorCounterValues

5

102 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

configuration parameter: EthGetTxStatsApi [\[ECUC\\_Eth\\_00060\]](#page-201-1).c

*Syntax* Std\_ReturnType Eth\_GetTxErrorCounterValues ( uint8 CtrlIdx,

E\_NOTOK: Tx-statistics could not be obtained

where the maximal possible value shall denote an invalid value, e.g. this counter is not available.

*Service Name* Eth\_GetTxStats

*Service ID [hex]* 0x1c

*Parameters (inout)* None

*Available via* Eth.h

*Upstream requirements:* [SRS\\_Eth\\_00053](#page-18-11)

<span id="page-101-1"></span>**8.4.12 Eth\_GetTxErrorCounterValues**

*Upstream requirements:* [SRS\\_Eth\\_00127](#page-18-5)

*Service Name* Eth\_GetTxErrorCounterValues

)

*Service ID [hex]* 0x1d

*Sync/Async* Synchronous

<span id="page-101-2"></span>**[SWS\_Eth\_00251]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-101-3"></span>**[SWS\_Eth\_91005] Definition of API function Eth\_GetTxStats**

4

transmission.

E\_NOTOK: Tx-statistics could not be obtained

with Eth\_TxErrorCounterValuesType, where the maximal possible value shall denote an invalid

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Parameters (out)* TxErrorCounterValues List of values to read statistic error counter values for

value, e.g. this counter is not available.

<span id="page-102-2"></span>**[SWS\_Eth\_91012] Definition of API function Eth\_GetSpiStatus**

[Eth\\_SpiStatusType\\*](#page-87-2) SpiStatusType

*Parameters (in)* CtrlIdx Index of the controller within the context of the Ethernet Driver

*Description* Returns the status defined by OA TC6 [26] to identify if an error can occured at the SPI

103 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

E\_NOT\_OK: Status could not be obtained

*Upstream requirements:* [SRS\\_Eth\\_00147,](#page-18-7) [SRS\\_Eth\\_00120](#page-18-8)

*Syntax* Std\_ReturnType Eth\_GetSpiStatus ( uint8 CtrlIdx,

*Parameters (out)* SpiStatusType MACPHY status *Return value* Std\_ReturnType E\_OK: success,

**Tags:** atp.Status=draft

interface.

*Description* Returns the list of Transmission Error Counters out of IETF RFC1213 and RFC1643 defined

dThe function Eth\_GetTxErrorCounterValues shall be pre compile time configurable On/Off by the configuration parameter: EthGetTxErrorCounterValuesApi [\[ECUC\\_Eth\\_-](#page-200-1)

*Reentrancy* Non Reentrant

*Return value* Std\_ReturnType E\_OK: success,

*Parameters (inout)* None

*Available via* Eth.h

<span id="page-102-0"></span>**8.4.13 Eth\_GetSpiStatus**

*Status:* DRAFT

*Service ID [hex]* 0x1E *Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None

*Available via* Eth.h

*Service Name* Eth\_GetSpiStatus (draft)

)

*Upstream requirements:* [SRS\\_Eth\\_00053](#page-18-11)

<span id="page-102-1"></span>**[SWS\_Eth\_00255]**

c

[00061\]](#page-200-1).c

d

c

<span id="page-103-1"></span>**[SWS\_Eth\_00295]**

*Status:* DRAFT

<span id="page-103-0"></span>**8.4.14 Eth\_GetCurrentTime**

*Service Name* Eth\_GetCurrentTime (obsolete)

)

*Syntax* Std\_ReturnType Eth\_GetCurrentTime ( uint8 CtrlIdx,

*Return value* Std\_ReturnType E\_OK: successful

bits will be filled with 0.

**Tags:** atp.Status=obsolete

*Status:* OBSOLETE

*Service ID [hex]* 0x16

*Parameters (inout)* None

*Available via* Eth.h

rameter: [EthGlobalTimeSupport](#page-201-0).c

<span id="page-103-3"></span>**[SWS\_Eth\_00210]** *Status:* OBSOLETE

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

d

c

*Upstream requirements:* [SRS\\_Eth\\_00146,](#page-18-2) [SRS\\_Eth\\_00147](#page-18-7)

dThe function Eth\_GetSpiStatus shall be pre compile time configurable On/Off by the

configuration parameter: EthCtrlEnableSpiInterface[\[ECUC\\_Eth\\_00073\]](#page-132-0).c

(OBSOLETE, replaced by Eth\_GetCurrentTimeTuple (SWS\_Eth\_91017))

TimeStampQualType\* timeQualPtr, TimeStampType\* timeStampPtr

*Parameters (out)* timeQualPtr quality of HW time stamp, e.g. based on current drift timeStampPtr current time stamp

E\_NOT\_OK: failed

Important Note: Eth\_GetCurrentTime may be called within an exclusive area.

resolution is lower than the Eth\_TimeStampType resolution resp. range, than an the remaining

*Description* Returns a time value out of the HW registers according to the capability of the HW. Is the HW

dThe function shall be pre compile time configurable On/Off by the configuration pa-

104 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

*Parameters (in)* CtrlIdx Index of the addresses controller.

<span id="page-103-2"></span>**[SWS\_Eth\_00181] Definition of API function Eth\_GetCurrentTime**

<span id="page-104-4"></span>**[SWS\_Eth\_00185]** *Status:* OBSOLETE

another partition.

<span id="page-104-5"></span>**[SWS\_Eth\_00262]** *Status:* OBSOLETE

<span id="page-104-0"></span>**8.4.15 Eth\_GetCurrentTimeTuple**

*Upstream requirements:* [SRS\\_Eth\\_00175](#page-19-9)

*Service Name* Eth\_GetCurrentTimeTuple (draft)

)

*Syntax* Std\_ReturnType Eth\_GetCurrentTimeTuple ( uint8 CtrlIdx, uint8 ClkUnitIdx,

*Parameters (out)* currentTimeTuplePtr Current time tuple with the

*Return value* Std\_ReturnType E\_OK: PHC successfully set

*Status:* DRAFT

*Service ID [hex]* 0x21

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

d

d*Eth\_Init()* shall be called before *Eth\_GetCurrentTime()*.c

In case the Com-Stack is distributed across several partitions, the Ethernet stack could reside in a different partition than the StbM module calling Eth\_GetCurrentTime (via EthIf\_GetCurrentTime) API, means the call of Eth\_GetCurrentTime could happen in

dThe Eth module shall apply appropriate mechanisms to allow calls of Eth\_GetCurrent Time API from other partitions than its main function, e.g. by providing an Eth satellite.c

<span id="page-104-1"></span>**[SWS\_Eth\_91017] Definition of API function Eth\_GetCurrentTimeTuple**

<span id="page-104-2"></span>TimeTupleType\* currentTimeTuplePtr

CtrlIdx Index of Ethernet Controller within the context of the Ethernet driver which owns the clock unit

provide the time tuple

• value of adjustable PHC

5

105 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

E\_NOT\_OK: PHC could not be set

ClkUnitIdx Index oft the Clock Unit within the context of the Ethernet driver to

<span id="page-104-3"></span>• value of the clock used for timestamping

4 *Description* Reads the time tuple of the current time of the timestamp clock and the current time of the PHC

dThe function shall be pre compile time configurable On/Off by the configuration pa-

In case the Com-Stack is distributed across several partitions, the Ethernet stack could reside in a different partition than the StbM module calling Eth\_GetCurrentTimeTuple (via EthIf\_GetCurrentTimeTuple) API, means the call of Eth\_GetCurrentTimeTuple

dThe Eth module shall apply appropriate mechanisms to allow calls of Eth\_GetCurrent TimeTuple API from other partitions than its main function, e.g. by providing an Eth

<span id="page-105-3"></span>**[SWS\_Eth\_91018] Definition of API function Eth\_SetPhcTime**

clock value.

*Available via* Eth.h

*Status:* DRAFT

rameter: [EthPhcSupport](#page-202-0).c

could happen in another partition.

*Status:* DRAFT

<span id="page-105-0"></span>**8.4.16 Eth\_SetPhcTime**

*Service ID [hex]* 0x22

*Sync/Async* Synchronous

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00167](#page-18-3)

*Service Name* Eth\_SetPhcTime (draft)

)

*Syntax* Std\_ReturnType Eth\_SetPhcTime (

<span id="page-105-4"></span>uint8 CtrlIdx, uint8 ClkUnitIdx,

const TimeStampType\* timeStampPtr

5

106 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

*Upstream requirements:* [SRS\\_BSW\\_00459](#page-18-12)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-17-6)

<span id="page-105-1"></span>**[SWS\_Eth\_00349]**

<span id="page-105-2"></span>**[SWS\_Eth\_00351]**

satellite.c

d

c

**Tags:** atp.Status=draft

in an atomic operation. If no PHC is supported, the PHC value will be a copy of the timestamp

4

*Parameters (out)* timeStampPtr Time value, by which the PHC is requested to be updated.

dThe function shall be pre compile time configurable On/Off by the configuration pa-

In case the Com-Stack is distributed across several partitions, the Ethernet stack could reside in a different partition than the StbM module calling Eth\_SetPhcTime (via EthIf\_ SetPhcTime) API, means the call of Eth\_SetPhcTime could happen in another parti-

dThe Eth module shall apply appropriate mechanisms to allow calls of Eth\_SetPhcTime API from other partitions than its main function, e.g. by providing an Eth satellite.c

107 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

*Return value* Std\_ReturnType E\_OK: PHC successfully set

**Tags:** atp.Status=draft

*Description* Sets the absolute time of the PHC.

CtrlIdx Index of Ethernet Controller within the context of the Ethernet driver which owns the clock unit

<span id="page-106-2"></span>ClkUnitIdx Index oft the Clock Unit within the context of the Ethernet driver which is addressed to be adjusted

E\_NOT\_OK: PHC could not be set

*Reentrancy* Non Reentrant

*Parameters (inout)* None

*Available via* Eth.h

*Status:* DRAFT

rameter: [EthPhcSupport](#page-202-0).c

*Status:* DRAFT

*Upstream requirements:* [SRS\\_BSW\\_00459](#page-18-12)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-17-6)

<span id="page-106-0"></span>**[SWS\_Eth\_00355]**

<span id="page-106-1"></span>**[SWS\_Eth\_00357]**

*Parameters (in)*

c

tion.

<span id="page-107-0"></span>**8.4.17 Eth\_SetPhcCorrection**

*Status:* DRAFT

*Service ID [hex]* 0x23

*Parameters (inout)* None *Parameters (out)* None

*Available via* Eth.h

*Status:* DRAFT

rameter: [EthPhcSupport](#page-202-0).c

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-17-6)

<span id="page-107-1"></span>**[SWS\_Eth\_00372]**

in another partition.

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

d

c

*Upstream requirements:* [SRS\\_Eth\\_00167](#page-18-3)

*Service Name* Eth\_SetPhcCorrection (draft)

)

*Syntax* Std\_ReturnType Eth\_SetPhcCorrection ( uint8 CtrlIdx, uint8 ClkUnitIdx, sint32 rateDeviation,

<span id="page-107-3"></span>sint32 offset

*Return value* Std\_ReturnType E\_OK: PHC successfully set

*Description* Sets PHC parameters to adapt rate and offset of the PHC. **Tags:** atp.Status=draft

<span id="page-107-2"></span>**[SWS\_Eth\_91019] Definition of API function Eth\_SetPhcCorrection**

CtrlIdx Index of Ethernet Controller within the context of the Ethernet Interface which owns the clock unit ClkUnitIdx Index of the Clock Unit within the context of the Ethernet Interface

<span id="page-107-4"></span>rateDeviation Rate deviation (resolution: 2-41), by which the PHC is requested

E\_NOT\_OK:PHC could not be set

<span id="page-107-5"></span>offset Time offset, by which the PHC is requested to be updated.

to provide the time tuple

to be corrected

dThe function shall be pre compile time configurable On/Off by the configuration pa-

In case the Com-Stack is distributed across several partitions, the Ethernet stack could reside in a different partition than the StbM module calling Eth\_SetPhcCorrection (via EthIf\_SetPhcCorrection) API, means the call of Eth\_SetPhcCorrection could happen

108 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-108-2"></span>**[SWS\_Eth\_00387]**

satellite.c

d

c

*Status:* DRAFT

<span id="page-108-0"></span>**8.4.18 Eth\_GetPhcTime**

*Service ID [hex]* 0x24

*Parameters (inout)* None *Parameters (out)* None

*Available via* Eth.h

*Status:* DRAFT

rameter: [EthPhcSupport](#page-202-0).c

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-17-6)

<span id="page-108-1"></span>**[SWS\_Eth\_00363]**

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00175](#page-19-9)

*Service Name* Eth\_GetPhcTime (draft)

)

*Syntax* Std\_ReturnType Eth\_GetPhcTime (

<span id="page-108-4"></span>uint8 CtrlIdx, uint8 ClkUnitIdx,

TimeStampQualType\* timeQualPtr, TimeStampType\* timeStampPtr

timeStampPtr current time stamp

dThe function shall be pre compile time configurable On/Off by the configuration pa-

109 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

*Return value* Std\_ReturnType E\_OK: PHC value successfully retrieved

*Description* Returns the current time value out of the HW registers of the PHC.

**Tags:** atp.Status=draft

CtrlIdx Index of Ethernet Controller within the context of the Ethernet driver which owns the clock unit ClkUnitIdx Index oft the Clock Unit within the context of the Ethernet driver to

E\_NOT\_OK: PHC value could not be retrieved

provide the time tuple timeQualPtr quality of HW time stamp, e.g. based on current drift

*Upstream requirements:* [SRS\\_BSW\\_00459](#page-18-12)

dThe Eth module shall apply appropriate mechanisms to allow calls of Eth\_SetPhc Correction API from other partitions than its main function, e.g. by providing an Eth

<span id="page-108-3"></span>**[SWS\_Eth\_91020] Definition of API function Eth\_GetPhcTime**

<span id="page-109-1"></span>**[SWS\_Eth\_00364]**

<span id="page-109-2"></span>**[SWS\_Eth\_00365]**

tition.

d

*Status:* DRAFT

*Status:* DRAFT

<span id="page-109-0"></span>**8.4.19 Eth\_SetPpsSignalMode**

*Status:* DRAFT

*Service ID [hex]* 0x25

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Upstream requirements:* [SRS\\_Eth\\_00176](#page-19-10)

*Service Name* Eth\_SetPpsSignalMode (draft)

<span id="page-109-4"></span>)

*Syntax* Std\_ReturnType Eth\_SetPpsSignalMode ( uint8 CtrlIdx, uint8 ClkUnitIdx, boolean signalMode

*Return value* Std\_ReturnType E\_OK: PHC successfully set

*Upstream requirements:* [SRS\\_BSW\\_00459](#page-18-12)

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-17-7)

d*Eth\_Init()* shall be called before *Eth\_GetPhcTime()*.c

In case the Com-Stack is distributed across several partitions, the Ethernet stack could reside in a different partition than the StbM module calling Eth\_GetPhcTime (via Eth If\_GetPhcTime) API, means the call of Eth\_GetPhcTime could happen in another par-

dThe Eth module shall apply appropriate mechanisms to allow calls of Eth\_GetPhc Time API from other partitions than its main function, e.g. by providing an Eth satellite.c

> <span id="page-109-6"></span>CtrlIdx Index of Ethernet Controller within the context of the Ethernet driver which owns the clock unit ClkUnitIdx Index oft the Clock Unit within the context of the Ethernet driver to drive the PPS signal generation

> > E\_NOT\_OK: PHC could not be set

FALSE: PPS signal generation is disabled

<span id="page-109-5"></span>signalMode TRUE: PPS signal generation is enabled

5

110 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-109-3"></span>**[SWS\_Eth\_91021] Definition of API function Eth\_SetPpsSignalMode**

4

dThe function shall be pre compile time configurable On/Off by the configuration pa-

**[SWS\_Eth\_00186] Definition of API function Eth\_EnableEgressTimeStamp** d

BufIdx Index of the message buffer, where Application expects egress

egress time stamp marker and some HW needs it always before transmission. There will be no "disable" functionality, due to the fact, that the message type is always "time stamped" by

time stamping

*Description* Activates egress time stamping on a dedicated message object. Some HW does store once the

**[SWS\_Eth\_00211]** dThe function shall be pre compile time configurable On/Off by the

**[SWS\_Eth\_00189]** d*Eth\_Init()* shall be called before *Eth\_EnableEgressTimeStamp()*.c

111 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

configuration parameter: EthGlobalTimeSupport [\[ECUC\\_Eth\\_00037\]](#page-201-2).c

*Description* Enables/disables the generation of a PPS signal **Tags:** atp.Status=draft

*Available via* Eth.h

*Status:* DRAFT

rameter: [EthPhcSupport](#page-202-0).c

*Service ID [hex]* 0x17

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Eth.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-17-6)

<span id="page-110-0"></span>**8.4.20 Eth\_EnableEgressTimeStamp**

*Service Name* Eth\_EnableEgressTimeStamp

)

*Syntax* void Eth\_EnableEgressTimeStamp (

network design.

<span id="page-110-2"></span>uint8 CtrlIdx, [Eth\\_BufIdxType](#page-77-2) BufIdx

*Parameters (in)* CtrlIdx Index of the addresses controller.

<span id="page-110-1"></span>**[SWS\_Eth\_00368]**

c

<span id="page-111-0"></span>**8.4.21 Eth\_GetEgressTimeStamp**

*Service Name* Eth\_GetEgressTimeStamp

)

*Service ID [hex]* 0x18

*Parameters (inout)* None

*Available via* Eth.h

<span id="page-111-1"></span>**8.4.22 Eth\_GetIngressTimeStamp**

*Service Name* Eth\_GetIngressTimeStamp

)

*Service ID [hex]* 0x19

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType Eth\_GetIngressTimeStamp ( uint8 CtrlIdx,

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType Eth\_GetEgressTimeStamp ( uint8 CtrlIdx,

<span id="page-111-3"></span>[Eth\\_BufIdxType](#page-77-2) BufIdx,

*Parameters (in)* CtrlIdx Index of the addresses controller.

*Return value* Std\_ReturnType E\_OK: success

TxConfirmation() function.

TimeStampQualType\* timeQualPtr, TimeStampType\* timeStampPtr

*Parameters (out)* timeQualPtr quality of HW time stamp, e.g. based on current drift timeStampPtr current time stamp

BufIdx Index of the message buffer, where Application expects egress

E\_NOT\_OK: failed to read time stamp.

time stamping

*Description* Reads back the egress time stamp on a dedicated message object. It must be called within the

**[SWS\_Eth\_00212]** dThe function shall be pre compile time configurable On/Off by the

**[SWS\_Eth\_00194]** d*Eth\_Init()* shall be called before *Eth\_GetEgressTimeStamp()*.c

<span id="page-111-5"></span>**[SWS\_Eth\_00195] Definition of API function Eth\_GetIngressTimeStamp** d

5

112 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-111-2"></span>[const Eth\\_DataType\\*](#page-77-3) DataPtr, TimeStampQualType\* timeQualPtr, TimeStampType\* timeStampPtr

configuration parameter: EthGlobalTimeSupport [\[ECUC\\_Eth\\_00037\]](#page-201-2).c

<span id="page-111-4"></span>**[SWS\_Eth\_00190] Definition of API function Eth\_GetEgressTimeStamp** d

4

*Description* Reads back the ingress time stamp on a dedicated message object. It must be called within the

**[SWS\_Eth\_00213]** dThe function shall be pre compile time configurable On/Off by the

**[SWS\_Eth\_00199]** d*Eth\_Init()* shall be called before *Eth\_GetIngressTimeStamp()*.c

configuration parameter: EthGlobalTimeSupport [\[ECUC\\_Eth\\_00037\]](#page-201-2).c

**[SWS\_Eth\_00077] Definition of API function Eth\_ProvideTxBuffer** d

<span id="page-112-1"></span>[Eth\\_BufIdxType\\*](#page-77-2) BufIdxPtr,

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Parameters (inout)* LenBytePtr In: desired length in bytes, out: granted length in bytes

BufPtr Pointer to the granted buffer

<span id="page-112-2"></span>Priority Frame priority for transmit buffer queue selection

requests

5

113 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-112-3"></span>BufIdxPtr Index to the granted buffer resource. To be used for subsequent

BUFREQ\_E\_NOT\_OK: request not accepted. BUFREQ\_E\_BUSY: all buffers in use BUFREQ\_E\_OVFL: requested buffer too large

*Syntax* BufReq\_ReturnType Eth\_ProvideTxBuffer ( uint8 CtrlIdx, uint8 Priority,

> uint8\*\* BufPtr, uint16\* LenBytePtr

*Return value* BufReq\_ReturnType BUFREQ\_OK: success

*Parameters (out)* timeQualPtr quality of HW time stamp, e.g. based on current drift timeStampPtr current time stamp

time stamping

DataPtr Pointer to the message buffer, where Application expects ingress

E\_NOT\_OK: failed to read time stamp.

*Parameters (in)* CtrlIdx Index of the addresses controller.

*Return value* Std\_ReturnType E\_OK: success

RxIndication() function.

*Reentrancy* Non Reentrant

*Parameters (inout)* None

*Available via* Eth.h

<span id="page-112-0"></span>**8.4.23 Eth\_ProvideTxBuffer**

*Service ID [hex]* 0x09

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Eth\_ProvideTxBuffer

)

c

4

**[SWS\_Eth\_00078]** dThe function shall provide a transmit buffer resource. The Ethernet Driver shall lock the buffer until it receives a subsequent call of Eth\_Transmit

dThe returned buffer index value of type [Eth\\_BufIdxType](#page-77-2) shall be greater then 2<sup>16</sup>-1.

• 0x00 00 00 00 ... 0x00 00 FF FF: reserved for [TxHandleId](#page-116-3) of [Eth\\_Immedi-](#page-116-2)

Note: Constraining the buffer index is needed, since [TxHandleId](#page-116-3) of [Eth\\_Immedi](#page-116-2)[ateTransmit](#page-116-2) used for direct data provision (used as PDU-ID) and [BufIdxPtr](#page-112-3) of [Eth\\_ProvideTxBuffer](#page-112-1) used for indirect data provision could overlap. EthIf need an unambiguous id (non-overlapping value range) that corresponds to a transmission request, to idenfy the affected tranmssion request for transmission confirmation via

**[SWS\_Eth\_00280]** dAll locked transmit buffers shall be released if the Rx/Tx commu-

**[SWS\_Eth\_00079]** dIf a buffer requested with Eth\_ProvideTxBuffer that is larger than the available buffer length, the buffer shall not be locked but return the available length

**[SWS\_Eth\_00080]** dIf all available buffers are in use the component shall return

114 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**[SWS\_Eth\_00086]** d*Eth\_Init()* shall be called before *Eth\_ProvideTxBuffer()*.c

nication of the indexed controller is disabled via Eth\_SetControllerMode.c

*Description* Provides access to a transmit buffer of the queue related to the specified priority

service with the buffer index returned in the BufIdxPtr parameter.c

<span id="page-113-0"></span>**[SWS\_Eth\_00414] Value range of the returned buffer index**

*Available via* Eth.h

*Status:* DRAFT

[ateTransmit](#page-116-2)

EthIf\_TxConfirmation.

and BUFREQ\_E\_OVFL.c

BUFREQ\_E\_BUSY.c

*Upstream requirements:* [SRS\\_Eth\\_00188](#page-19-0)

The value range for the buffer index shall be:

• 0x00 01 00 00 ... 0xFF FF FF FF: valid

c

c

<span id="page-114-0"></span>**8.4.24 Eth\_Transmit**

*Service Name* Eth\_Transmit

*Service ID [hex]* 0xA

*Parameters (inout)* None *Parameters (out)* None

*Available via* Eth.h

transmit buffer.c

*Parameters (in)*

c

*Sync/Async* Synchronous

**[SWS\_Eth\_00087] Definition of API function Eth\_Transmit** d

[Eth\\_BufIdxType](#page-77-2) BufIdx, [Eth\\_FrameType](#page-76-2) FrameType , boolean TxConfirmation,

const uint8\* PhysAddrPtr

CtrlIdx Index of the controller within the context of the Driver

PhysAddrPtr Physical target address (MAC address) in network byte order

E\_NOT\_OK: transmission failed

BufIdx Index of the buffer resource FrameType Ethernet frame type

LenByte Data length in byte

TxConfirmation Activates transmission confirmation

**[SWS\_Eth\_00088]** dThe function shall build the Ethernet header with the given physical target address (MAC address) and trigger the transmission of a previously filled

After transmission, the driver needs to release the allocated buffer. It is up to the implementation when the actual buffer release shall occur, e.g. within the context of the Eth\_TxConfirmation, the Eth\_MainFunction, or during the next Eth\_ProvideTxBuffer.

**[SWS\_Eth\_00281]** dAll pending transmit buffers shall be released if the Rx/Tx com-

**[SWS\_Eth\_00092]** dIf development error detection is enabled: the function shall check the parameter BufIdx for being valid. If the check fails, the function shall raise the

115 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

munication of the indexed controller is disabled via Eth\_SetControllerMode.c

<span id="page-114-1"></span>uint8 CtrlIdx,

uint16 LenByte,

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

*Return value* Std\_ReturnType E\_OK: success

development error ETH\_E\_INV\_PARAM.c

*Description* Triggers transmission of a previously filled transmit buffer

*Syntax* Std\_ReturnType Eth\_Transmit (

)

**[SWS\_Eth\_00129]** dIf development error detection is enabled: the function shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails, the func-

**[SWS\_Eth\_00094]** d*Eth\_ProvideTxBuffer()* shall be called before *Eth\_Transmit*.c

tion shall raise the development error ETH\_E\_INV\_MODE.c

**[SWS\_Eth\_00095] Definition of API function Eth\_Receive** d

[Eth\\_RxStatusType\\*](#page-78-3) RxStatusPtr

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver QueueIdx Specifies the related queue

*Parameters (out)* RxStatusPtr Indicates whether a frame has been received and if so, whether

**[SWS\_Eth\_00132]** dIf development error detection is enabled: the function shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails, the func-

116 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

more frames are available for the related queue.

*Reentrancy* Reentrant for different queues. Non Reentrant for the same queue.

<span id="page-115-1"></span>uint8 CtrlIdx, uint8 QueueIdx,

<span id="page-115-0"></span>**8.4.25 Eth\_Receive**

*Service Name* Eth\_Receive

*Sync/Async* Synchronous

*Service ID [hex]* 0xB

*Parameters (inout)* None

*Return value* None

*Available via* Eth.h

c

*Syntax* void Eth\_Receive (

)

*Description* Receive a frame from the related queue.

tion shall raise the development error ETH\_E\_INV\_MODE.c

**[SWS\_Eth\_00099]** d*Eth\_Init()* shall be called before *Eth\_Receive()*.c

<span id="page-116-0"></span>**8.4.26 Eth\_ImmediateTransmit**

*Status:* DRAFT

*Service ID [hex]* 0x26

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

c

*Parameters (in)*

*Sync/Async* Synchronous

d

*Upstream requirements:* [SRS\\_Eth\\_00173](#page-19-1)

*Service Name* Eth\_ImmediateTransmit (draft)

)

*Syntax* Std\_ReturnType Eth\_ImmediateTransmit ( uint8 CtrlIdx,

uint8 Priority,

*Reentrancy* Reentrant for different Tx handle ids and Ctrl indexes

**Tags:** atp.Status=draft

uint8\* PayloadPtr, uint16 PayloadLength

<span id="page-116-1"></span>**[SWS\_Eth\_91022] Definition of API function Eth\_ImmediateTransmit**

<span id="page-116-2"></span>[Eth\\_BufIdxType](#page-77-2) TxHandleId,

ListElemStructType\* HeaderListPtr,

Priority Ethernet frame VLAN-priority

*Description* Request transmission of an Ethernet frame, where each upper layer a header part as element

117 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

PayloadLength Length of the payload

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

CtrlIdx Index of the controller within the context of the Driver

PayloadPtr Pointer to the payload of the Ethernet frame

<span id="page-116-3"></span>TxHandleId Unique transmit handle id provided by the Ethernet Interface, to

E\_NOT\_OK:Transmit request has been rejected.

HeaderListPtr Pointer to first Ethernet frame header of a single linked list.

of a single linked list. All headers together with the payload form an entire Ethernet frame

identify the transmission request per physical Ethernet controller

<span id="page-117-0"></span>**8.4.27 Eth\_ReleaseRxBuffer**

*Status:* DRAFT

*Service ID [hex]* 0x27

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

<span id="page-117-1"></span>**8.4.28 Eth\_TxConfirmation**

*Service ID [hex]* 0xC

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Eth\_TxConfirmation

*Syntax* void Eth\_TxConfirmation (

*Return value* void None *Description* Triggers frame transmission confirmation

)

<span id="page-117-3"></span>uint8 CtrlIdx

*Sync/Async* Synchronous

d

c

*Upstream requirements:* [SRS\\_Eth\\_00172](#page-19-2)

*Service Name* Eth\_ReleaseRxBuffer (draft) *Syntax* void Eth\_ReleaseRxBuffer (

)

<span id="page-117-4"></span>uint8 CtrlIdx,

*Reentrancy* Reentrant for different Rx handle ids and Ctrl indexes

given physical Ethernet controller.

**[SWS\_Eth\_00100] Definition of API function Eth\_TxConfirmation** d

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

5

118 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Tags:** atp.Status=draft

<span id="page-117-2"></span>**[SWS\_Eth\_91023] Definition of API function Eth\_ReleaseRxBuffer**

[Eth\\_BufIdxType](#page-77-2) RxHandleId

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Description* Indication from the upper layer to release the reception buffer (ingress queue element) of the

<span id="page-117-6"></span><span id="page-117-5"></span>RxHandleId Unique receive handle id provided by the Ethernet Driver in a

element per physical Ethernet controller

previous call of EthIf\_RxIndication, to identify the ingress queue

4

**[SWS\_Eth\_00101]** dThe function shall check all filled transmit buffers for successful transmission. The function issues transmit confirmation for each transmitted frame using the callback function EthIf\_TxConfirmation if requested by the previous call of

**[SWS\_Eth\_00102]** dIf transmission confirmation was enabled by a previous call to

**[SWS\_Eth\_00134]** dIf development error detection is enabled: the function shall check the controller mode for being active (ETH\_MODE\_ACTIVE). If the check fails, the func-

Eth\_Transmit function the function shall release the buffer resource.c

**[SWS\_Eth\_00105]** d*Eth\_Init()* shall be called before *Eth\_TxConfirmation*.c

**[SWS\_Eth\_00106] Definition of API function Eth\_GetVersionInfo** d

*Parameters (out)* VersionInfoPtr Version information of this module

Std\_VersionInfoType\* VersionInfoPtr

119 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

tion shall raise the development error ETH\_E\_INV\_MODE.c

*Available via* Eth.h

Eth\_Transmit service.c

<span id="page-118-0"></span>**8.4.29 Eth\_GetVersionInfo**

*Service ID [hex]* 0xD

*Available via* Eth.h

c

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* Eth\_GetVersionInfo

*Syntax* void Eth\_GetVersionInfo (

*Return value* void None

*Description* Returns the version information of this module

)

c

<span id="page-119-0"></span>**8.4.30 Eth\_ReadMmd**

*Service ID [hex]* 0x28

*Parameters (inout)* None

*Available via* Eth.h

*Status:* DRAFT

*Status:* DRAFT

controller.c

<span id="page-119-1"></span>**[SWS\_Eth\_00397] Read Mmd**

<span id="page-119-2"></span>**[SWS\_Eth\_00398] Read Mmd**

rameter: EthCtrlEnableMmd.c

*Parameters (in)*

c

*Sync/Async* Synchronous

*Service Name* Eth\_ReadMmd

*Syntax* Std\_ReturnType Eth\_ReadMmd (

)

<span id="page-119-3"></span>**[SWS\_Eth\_91025] Definition of API function Eth\_ReadMmd** d

uint8 CtrlIdx, uint8 TrcvIdx, uint8 Mmd, uint16 RegIdx, uint16\* RegValPtr

*Reentrancy* Reentrant for different CtrlIdx, non reentrant for same CtrlIdx

*Return value* Std\_ReturnType E\_OK: Service accepted

CtrlIdx Index of the controller within the context of the Ethernet Driver

E\_NOT\_OK: Service denied

TrcvIdx Index of the transceiver on the MII Mmd MDIO Manageable Device

*Description* Reads a transceiver register using Clause45 access if supported by hardware or implements a

dThe function shall read the specified transceiver register through the MII of the indexed

dThe function shall be pre compile time configurable On/Off by the configuration pa-

120 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

*Parameters (out)* RegValPtr Filled with the register content of the indexed register

Clause45 access using Clause 22 operations

RegIdx Index of the transceiver register on the MII

<span id="page-120-0"></span>**8.4.31 Eth\_WriteMmd**

*Service ID [hex]* 0x29

*Parameters (inout)* None *Parameters (out)* None

*Available via* Eth.h

*Status:* DRAFT

dexed controller.c

*Status:* DRAFT

<span id="page-120-2"></span>**[SWS\_Eth\_00399] Write Mmd**

<span id="page-120-3"></span>**[SWS\_Eth\_00400] Write Mmd**

rameter: EthCtrlEnableMmd.c

<span id="page-120-1"></span>**8.5 Callback notifications**

and an external Ethernet controller (i.e. MACPHY [\[11\]](#page-12-12)).

*Parameters (in)*

c

*Sync/Async* Synchronous

*Service Name* Eth\_WriteMmd

*Syntax* Std\_ReturnType Eth\_WriteMmd (

)

<span id="page-120-4"></span>**[SWS\_Eth\_91026] Definition of API function Eth\_WriteMmd** d

uint8 CtrlIdx, uint8 TrcvIdx, uint8 Mmd, uint16 RegIdx, uint16 RegVal

*Reentrancy* Reentrant for different CtrlIdx, non reentrant for same CtrlIdx

*Return value* Std\_ReturnType E\_OK: Service accepted

Clause 22 operations

CtrlIdx Index of the controller within the context of the Ethernet Driver

E\_NOT\_OK: Service denied

TrcvIdx Index of the transceiver on the MII Mmd MDIO Manageable Device

*Description* Writes a transceiver register using Clause 45 access or implements a Clause45 access using

dThe function shall write the specified transceiver register through the MII of the in-

dThe function shall be pre compile time configurable On/Off by the configuration pa-

This chapter lists all functions provided by the Ethernet controller module to lower layer modules. The lower layer module of Eth module is the SPI module. The SPI module, which is part of the MCAL, may used to exchange data between the microcontroller

121 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

RegIdx Index of the transceiver register on the MII

RegVal Value to be written to the given address

<span id="page-121-0"></span>**8.6 Scheduled functions**

*Service Name* Eth\_MainFunction

*Syntax* void Eth\_MainFunction ( void )

**[SWS\_Eth\_00171] Definition of scheduled function Eth\_MainFunction** d

*Description* The function checks for controller errors and lost frames. Used for polling state changes. Calls EthIf\_CtrlModeIndication when the controller mode changed.

**[SWS\_Eth\_00169]** dThe function shall check for lost frames. If the check fails, the function shall raise the extended production error event ETH\_E\_RX\_FRAMES\_LOST.c

**[SWS\_Eth\_00172]** dThe function shall check for controller errors (e.g. CRC errors). If the check fails, the function shall raise the extended production error event as defined

**[SWS\_Eth\_00240]** dUsed for polling state changes. Calls EthIf\_CtrlModeIndication

This chapter defines all interfaces required to fulfill the core functionality of the module.

122 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

in section Extended Production Errors (e.g. ETH\_E\_CRC).c

This chapter lists all interfaces required from other modules.

<span id="page-121-1"></span>**8.6.1 Eth\_MainFunction**

*Service ID [hex]* 0x20

c

*Available via* SchM\_Eth.h

when the controller mode changed.c

<span id="page-121-2"></span>**8.7 Expected interfaces**

<span id="page-121-3"></span>**8.7.1 Mandatory Interfaces**

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

out. Triggered by previous <EthDrv>\_SetController Mode call. Can directly be called within the trigger

issues reception indications in polling mode.

received by the indexed controller

polling mode. It checks also for transceiver state

specific Ethernet frame, which results in providing the management information retrieved during Eth

data pointer for management information and stores it for later use in EthSwt\_EthRxFinishedIndication().

Swt\_EthRxProcessFrame().

management information.

specific Ethernet frame.

<span id="page-122-1"></span>**[SWS\_Eth\_00119] Definition of mandatory interfaces required by module Eth** d

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

EthIf\_CtrlModeIndication EthIf.h Called asynchronously when mode has been read

EthIf\_GetVersionInfo EthIf.h Returns the version information of this module EthIf\_MainFunctionRx SchM\_EthIf.h The function checks for new received frames and

EthIf\_MainFunctionTx SchM\_EthIf.h The function issues transmission confirmations in

EthIf\_RxIndication EthIf.h Receive indication of an Ethernet frame which was

SchM\_Enter\_Eth SchM\_<Mip>.h Invokes the SchM\_Enter function to enter a module

SchM\_Exit\_Eth SchM\_<Mip>.h Invokes the SchM\_Exit function to exit an exclusive

This chapter defines all interfaces required to fulfill an optional functionality of the mod-

**[SWS\_Eth\_00120] Definition of optional interfaces requested by module Eth** d

EthSwt\_EthRxProcessFrame EthSwt\_Eth.h Function inspects the Ethernet frame passed by the

EthSwt\_EthTxAdaptBufferLength EthSwt\_Eth.h Modifies the buffer length to be able to insert

EthSwt\_EthTxFinishedIndication EthSwt\_Eth.h Indication for a finished transmit process for a

5

123 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

Det\_ReportError Det.h Service to report development errors. EthSwt\_EthRxFinishedIndication EthSwt\_Eth.h Indication for a finished receive process for a

*API Function Header File Description*

EthIf\_TxConfirmation EthIf.h Confirms frame transmission by the indexed

functions.

changes.

controller

area.

local exclusive area.

*API Function Header File Description*

c

ule.

<span id="page-122-0"></span>**8.7.2 Optional Interfaces**

communication (frame shall be handled by switch according to the common address resolution behavior) and stores the information for processing

from an IB SPI Handler/Driver Channel specified by

for the EB SPI Handler/Driver Channel specified.

Handler/Driver Channel specified by parameter.

of EthSwt\_EthTxFinishedIndication().

Ethernet frame.

module status.

parameter.

channel.

4

EthSwt\_EthTxPrepareFrame EthSwt\_Eth.h Prepares the Ethernet frame for common Ethernet

EthSwt\_EthTxProcessFrame EthSwt\_Eth.h Function inserts management information into the

Icu\_DisableNotification Icu.h This function disables the notification of a channel. Icu\_EnableNotification Icu.h This function enables the notification on the given

Spi\_GetStatus Spi.h Service returns the SPI Handler/Driver software

Spi\_ReadIB Spi.h Service for reading synchronously one or more data

Spi\_SetupEB Spi.h Service to setup the buffers and the length of data

Spi\_WriteIB Spi.h Service for writing one or more data to an IB SPI

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

• **Don't care:** reentrancy of interface not relevant for this module (in general it is in

124 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

Spi\_SyncTransmit Spi.h Service to transmit data on the SPI bus

*API Function Header File Description*

c

<span id="page-123-0"></span>**8.7.3 Configurable interfaces**

this case not reentrant).

Terms and definitions:

are not fixed because they are configurable.

• **Reentrant:** interface is expected to be reentrant

<span id="page-123-1"></span>**8.7.3.1 Eth\_<IngressQueueHandlerFunction>**

<span id="page-124-0"></span>**[SWS\_Eth\_91024] Definition of configurable interface Eth\_<IngressQueueHan-**

125 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**dlerFunction>(void)**

*Sync/Async* –

*Available via*

c

*Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

d

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00174](#page-19-11)

*Service Name* Eth\_<IngressQueueHandlerFunction>(void) (draft)

void )

*Description* Function to handle a specific ingress queue

**Tags:** atp.Status=draft

*Syntax* void Eth\_<IngressQueueHandlerFunction>(void) (

<span id="page-125-0"></span>**9 Sequence diagrams**

Interface.

The usage of the Ethernet Driver is depicted in the sequence diagrams of the Ethernet

126 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-126-0"></span>**10 Configuration specification**

<span id="page-126-1"></span>**10.1 How to read this chapter**

*SWS\_BSWGeneral* [\[3\]](#page-12-4).

<span id="page-126-3"></span>**[SWS\_Eth\_00296]**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_BSW\\_00159](#page-17-8)

generation tool must not be microcontroller specific.c

Eth.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10](#page-126-0) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-126-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

**[SWS\_Eth\_00257]** dThe Ethernet Driver module shall reject configurations with parti-

**[SWS\_Eth\_00258]** dIf the driver manages several Ethernet controllers and if a subset of these controllers share peripheral resources or are somehow coupled (E.g. Communication control can only be done globally for all controllers), Ethernet driver shall emulate independent controllers to the upper layers. The coordination (E.g. Commu-

dThe code configuration of the Eth module is Ethernet controller specific. If the Ethernet controller is sited on-chip, the code generation tool for the Eth module is microcontroller specific. If the Ethernet controller is an external device (i.e. MACPHY), the

127 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

intend to leave Chapter [10](#page-126-0) in the specification to guarantee comprehension.

Chapter [10.3](#page-207-0) specifies published information of the module Eth.

<span id="page-126-2"></span>**10.2 Containers and configuration parameters**

tion mappings which are not supported by the implementation.c

nication control) has to be done by the upper layer modules.c

of the parameters describe Chapter [1](#page-9-0) and Chapter [8.](#page-74-0)

<span id="page-127-0"></span>**10.2.1 Eth**

**Included Containers**

<span id="page-127-1"></span>**10.2.2 EthConfigSet**

**Configuration Parameters**

**No Included Parameters**

<span id="page-127-2"></span>**10.2.3 EthCtrlConfig**

**Included Containers**

c

**Container Name** EthConfigSet

**Parent Container** [Eth](#page-127-4)

c

**[ECUC\_Eth\_00038] Definition of EcucModuleDef Eth** d

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of the Eth (Ethernet Driver) module.

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[EthConfigSet](#page-127-3) 1 This container contains the configuration parameters and sub

**[ECUC\_Eth\_00015] Definition of EcucParamConfContainerDef EthConfigSet** d

**Description** This container contains the configuration parameters and sub containers of the

<span id="page-127-5"></span>**[ECUC\_Eth\_00006] Definition of EcucParamConfContainerDef EthCtrlConfig** d

128 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-127-3"></span>AUTOSAR Eth module.

[EthCtrlConfig](#page-128-0) 1..\* Configuration of the individual controller

**Container Name Multiplicity Scope / Dependency**

[EthGeneral](#page-199-1) 1 General configuration of Ethernet Driver module

<span id="page-127-4"></span>containers of the AUTOSAR Eth module.

**Module Name** Eth

**Post-Build Variant Support** true

<span id="page-128-0"></span>**Container Name** EthCtrlConfig **Parent Container** [EthConfigSet](#page-127-3)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**Description** Configuration of the individual controller

**Container Name Multiplicity Scope / Dependency**

[EthClkUnit](#page-140-0) 0..\* This container contains the configuration of HW clock unit in the

[EthCtrlClk](#page-139-0) 0..\* This container contains the configuration of a HW clock in the

[EthCtrlConfigEgress](#page-146-1) 1 Configuration of one Ethernet controler egress behavior. [EthCtrlConfigIngress](#page-168-1) 1 Configuration of one Ethernet controler ingress behavior. [EthCtrlConfigSpiConfiguration](#page-184-1) 0..\* SPI Interface configuration of one Ethernet controller (MACPHY

TRUE.

5

129 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

[EthCtrlPulsePerSecondConfig](#page-143-1) 0..1 This container contains the configuration of a HW Pulse per

follow the PTP time. **Tags:** atp.Status=draft

Ethernet Controller.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

cross-timestamping is needed.

Ethernet Controller, which encapsulates a HW clock for ingress/ egress timestamping and optionally an adjustable HW clock to

Please note: It is recommended to always use the same hardware clock tree of the used platform for Ethernet hardware

use). Configured only if EthCtrlEnableSpiInterface is set to

Second (PPS) feature. If not defined the PPS feature is not used.

clocks which refer to the same EthClkUnit, otherwise

**Parameter Name Multiplicity ECUC ID**

[EthCtrEgressHardwareSupportedDataTransferThreshold](#page-129-0) 1 [\[ECUC\\_Eth\\_00135\]](#page-129-1) [EthCtrlConfigSwBufferHandling](#page-129-2) 1 [\[ECUC\\_Eth\\_00071\]](#page-129-3) [EthCtrlEnableEgressHardwareSupportedDataTransfer](#page-130-0) 1 [\[ECUC\\_Eth\\_00130\]](#page-130-2) [EthCtrlEnableMii](#page-130-3) 1 [\[ECUC\\_Eth\\_00012\]](#page-130-1) [EthCtrlEnableMmd](#page-131-0) 1 [\[ECUC\\_Eth\\_00137\]](#page-131-1) [EthCtrlEnableRxInterrupt](#page-131-2) 1 [\[ECUC\\_Eth\\_00010\]](#page-131-3) [EthCtrlEnableSpiInterface](#page-132-1) 0..1 [\[ECUC\\_Eth\\_00073\]](#page-132-0) [EthCtrlEnableTxInterrupt](#page-132-2) 1 [\[ECUC\\_Eth\\_00011\]](#page-132-3) [EthCtrlFramePreemptionEnable](#page-133-1) 1 [\[ECUC\\_Eth\\_00142\]](#page-133-2) [EthCtrlIdx](#page-133-3) 1 [\[ECUC\\_Eth\\_00007\]](#page-133-0) [EthCtrlInterPacketGap](#page-134-1) 0..1 [\[ECUC\\_Eth\\_00136\]](#page-134-2) [EthCtrlMacLayerSpeed](#page-134-0) 0..1 [\[ECUC\\_Eth\\_00063\]](#page-134-3) [EthCtrlMacLayerSubType](#page-135-0) 0..1 [\[ECUC\\_Eth\\_00062\]](#page-135-1) [EthCtrlMacLayerType](#page-135-2) 1 [\[ECUC\\_Eth\\_00039\]](#page-135-3) [EthCtrlPhyAddress](#page-136-0) 0..1 [\[ECUC\\_Eth\\_00020\]](#page-136-1) [EthCtrlEcucPartitionRef](#page-136-2) 0..1 [\[ECUC\\_Eth\\_00065\]](#page-136-3)

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

<span id="page-129-0"></span>can be extended by vendor-specific error references.

4

[EthDemEventParameterRefs](#page-194-1) 0..1 Container for the references to DemEventParameter elements

<span id="page-129-1"></span>**[ECUC\_Eth\_00135] Definition of EcucIntegerParamDef EthCtrEgressHardware**

**Description** EthCtrEgressHardwareSupportedDataTransferThreshold define a threshold in bytes, if

supported instruction (e.g. DMA) or via CPU copying process.

the corresponding egress queue (e.g. via DMA instruction).

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-129-3"></span>**[ECUC\_Eth\_00071] Definition of EcucBooleanParamDef EthCtrlConfigSwBuffer**

<span id="page-129-2"></span>5

130 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

data, which is requested to be transmitted, shall be transferred with an hardware

If given data length for transmission exceeds the configured threshold, then the Eth driver shall initiate a hardware supported data transfer from the given source address(es) to the used egress queue entry (e.g. via DMA instruction). Otherwise the Eth driver shall perform a CPU driven copy of data to the used egress queue entry to

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** EthCtrEgressHardwareSupportedDataTransferThreshold

**Tags:** atp.Status=draft

**Included Containers**

*Status:* DRAFT

**SupportedDataTransferThreshold**

**Parent Container** [EthCtrlConfig](#page-128-0)

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [EthCtrlConfig](#page-128-0)

**Multiplicity** 1

**Parameter Name** EthCtrlConfigSwBufferHandling

**Type** EcucBooleanParamDef

**Description** Enables / Disables SW buffer management

**Type** EcucIntegerParamDef

c

d

c

**Handling** d

4

<span id="page-130-2"></span>**[ECUC\_Eth\_00130] Definition of EcucBooleanParamDef EthCtrlEnableEgress**

**Description** Eth driver shall use hardware supported data transfer form the upper layers to the

**Link time** –

**Post-build time** –

<span id="page-130-1"></span>**[ECUC\_Eth\_00012] Definition of EcucBooleanParamDef EthCtrlEnableMii** d

**Description** Enables / Disables Media Independent Interface (MII) for transceiver access.

5

131 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

command.

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-130-0"></span>corresponding egress queue (e.g. via DMA instruction) true: hardware supported data transfer is enabled false: hardware supported data transfer is disabled

**Pre-compile time** X All Variants

<span id="page-130-3"></span>Note: In case a MACPHY (external Ethernet controller) is use this parameter has to be enabled to ensure the existence of Eth\_WriteMii and Eth\_ReadMii. Within the function call of Eth\_WriteMii and Eth\_ReadMii, the register access is transformed to an SPI

**Link time** –

**Post-build time** –

**Parameter Name** EthCtrlEnableEgressHardwareSupportedDataTransfer

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**HardwareSupportedDataTransfer**

**Parent Container** [EthCtrlConfig](#page-128-0)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Multiplicity** false

**Scope / Dependency** scope: local

**Parameter Name** EthCtrlEnableMii **Parent Container** [EthCtrlConfig](#page-128-0)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

*Status:* DRAFT

c

d

c

4

dependency: This parameter shall be set to TRUE, if EthCtrlEnableSpiInterface is set

<span id="page-131-2"></span>Note: If this parameter is set to TRUE, then all ingress queues are handled in interrupt mode. If specific ingress queue need to be handled in interrupt mode, then this global parameter need to be set to FALSE and the specific ingress queue parameter EthCtrl

**Link time** – **Post-build time** –

<span id="page-131-1"></span>**[ECUC\_Eth\_00137] Definition of EcucBooleanParamDef EthCtrlEnableMmd** d

**Description** Enables/Disables Clause 45 Media Independent Interface (MII) for transceiver access

**Link time** –

**Post-build time** –

<span id="page-131-3"></span>**[ECUC\_Eth\_00010] Definition of EcucBooleanParamDef EthCtrlEnableRxInter-**

EnableIngressQueueInterrupt need to be set to TRUE.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

132 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Pre-compile time** X All Variants

<span id="page-131-0"></span>to TRUE

**Scope / Dependency** scope: local

**Parameter Name** EthCtrlEnableMmd **Parent Container** [EthCtrlConfig](#page-128-0)

**Type** EcucBooleanParamDef

**Parameter Name** EthCtrlEnableRxInterrupt

**Type** EcucBooleanParamDef

**Description** Enables / Disables receive interrupt.

**Parent Container** [EthCtrlConfig](#page-128-0)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

c

**rupt** d

<span id="page-132-0"></span>**[ECUC\_Eth\_00073] Definition of EcucBooleanParamDef EthCtrlEnableSpiInter-**

**Description** This optional parameter enables the processing of control data and Ethernet frames

**Link time** –

**Post-build time** –

<span id="page-132-3"></span>**[ECUC\_Eth\_00011] Definition of EcucBooleanParamDef EthCtrlEnableTxInter-**

<span id="page-132-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

133 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

the respect of the SPI protocol described in TC6 [26].

**Pre-compile time** X All Variants

<span id="page-132-1"></span>over the SPI interface specific for MACPHY device. The use of this parameter implies

**face** d

c

c

**rupt** d

**Parameter Name** EthCtrlEnableSpiInterface

**Type** EcucBooleanParamDef

**Parameter Name** EthCtrlEnableTxInterrupt

**Type** EcucBooleanParamDef

**Description** Enables / Disables transmit interrupt

**Parent Container** [EthCtrlConfig](#page-128-0)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parent Container** [EthCtrlConfig](#page-128-0)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-133-2"></span>**[ECUC\_Eth\_00142] Definition of EcucBooleanParamDef EthCtrlFramePreemp-**

**Description** Configures whether frame preemption for this Ethernet controller is enabled.

**Link time** –

**Post-build time** –

<span id="page-133-3"></span>then this parameter shall be set to false.

<span id="page-133-0"></span>**[ECUC\_Eth\_00007] Definition of EcucIntegerParamDef EthCtrlIdx** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

134 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Description** Specifies the instance ID of the configured controller.

withAuto = true

**Tags:** atp.Status=draft

<span id="page-133-1"></span>If this parameter is set to TRUE and the Ethernet controller hardware supports frame

dependency: If an Ethernet controller hardware does not support frame preemption,

preemption, then frame preemption for this Ethernet controller is enabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**tionEnable**

d

c

c

*Status:* DRAFT

**Parameter Name** EthCtrlFramePreemptionEnable

**Parent Container** [EthCtrlConfig](#page-128-0)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Multiplicity** false

**Scope / Dependency** scope: local

**Parameter Name** EthCtrlIdx **Parent Container** [EthCtrlConfig](#page-128-0)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-134-2"></span>**[ECUC\_Eth\_00136] Definition of EcucIntegerParamDef EthCtrlInterPacketGap** d

**Description** This parameter defines the transmit Inter-Packet Gap (IPG) (also called interframe gap

exist if the hardware and driver support setting the IPG.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-134-3"></span>**[ECUC\_Eth\_00063] Definition of EcucEnumerationParamDef EthCtrlMacLayer**

<span id="page-134-0"></span>–

–

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

135 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-134-1"></span>(IFG)) between transmitted Ethernet packets in "byte times". This parameter can only

**Parameter Name** EthCtrlInterPacketGap

**Type** EcucIntegerParamDef

**Parent Container** [EthCtrlConfig](#page-128-0)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Speed** d

**Range**

c

**Range** 0 .. 10000 **Default value** 12 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthCtrlMacLayerSpeed

**Type** EcucEnumerationParamDef

**Description** Defines the baud rate of the MAC layer.

ETH\_MAC\_LAYER\_ SPEED\_100M

ETH\_MAC\_LAYER\_ SPEED\_2500M

ETH\_MAC\_LAYER\_SPEED\_10G – ETH\_MAC\_LAYER\_SPEED\_10M – ETH\_MAC\_LAYER\_SPEED\_1G –

ETH\_MAC\_LAYER\_SPEED\_5G –

**Parent Container** [EthCtrlConfig](#page-128-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-135-1"></span>**[ECUC\_Eth\_00062] Definition of EcucEnumerationParamDef EthCtrlMacLayer**

<span id="page-135-0"></span>REDUCED – REVERSED – SERIAL – STANDARD –

UNIVERSAL\_SERIAL –

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

ETH\_MAC\_LAYER\_TYPE\_XGMII MAC layer interface (data) bandwith class 1Gbit/

ETH\_MAC\_LAYER\_TYPE\_XMII MAC layer interface (data) bandwith class

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

136 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

10Gbit/s

<span id="page-135-2"></span>s (e.g. GMII, RGMII, SGMII, RvGMII, USGMII)

10-100Mbit/s (e.g. MII, RMII, RvMII, SMII)

MAC layer interface (data) bandwith class

<span id="page-135-3"></span>**[ECUC\_Eth\_00039] Definition of EcucEnumerationParamDef EthCtrlMacLayer**

**Description** Defines the physical MAC/PHY Ethernet Interface type of the ethernet controller.

ETH\_MAC\_LAYER\_TYPE\_

XXGMII

**SubType** d

**Range**

c

**Type** d

**Range**

c

**Parameter Name** EthCtrlMacLayerSubType

**Type** EcucEnumerationParamDef

**Description** Defines the MAC layer subtype of a switch port

**Parent Container** [EthCtrlConfig](#page-128-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** EthCtrlMacLayerType **Parent Container** [EthCtrlConfig](#page-128-0)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-136-1"></span>**[ECUC\_Eth\_00020] Definition of EcucStringParamDef EthCtrlPhyAddress** d

**Description** Specifies the unique 48-bit physical address (MAC address) of the controller in network

<span id="page-136-3"></span>**[ECUC\_Eth\_00065] Definition of EcucReferenceDef EthCtrlEcucPartitionRef** d

**Description** Maps the Ethernet controller to zero or one ECUC partitions. The ECUC partition

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

be a subset of the ECUC partitions referenced by EthEcucPartitionRef.c

**[SWS\_Eth\_00260]** dThe ECUC partitions referenced by EthCtrlEcucPartitionRef shall

**[SWS\_Eth\_00261]** dEthCtrlConfig, EthTrcvConfig and EthSwtConfig (if existent in configuration) of one communication channel shall all reference the same ECUC partition.c

137 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-136-2"></span>referenced is a subset of the ECUC partitions where the Ethernet driver is mapped to.

**Parameter Name** EthCtrlPhyAddress **Parent Container** [EthCtrlConfig](#page-128-0)

**Type** EcucStringParamDef

**Regular Expression** ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

**Multiplicity** 0..1

**Default value** – **Length** 17-17

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthCtrlEcucPartitionRef

**Type** Reference to EcucPartition

**Parent Container** [EthCtrlConfig](#page-128-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

<span id="page-136-0"></span>byte order.

EthCtrlEnableRxInterrupt: EcucBooleanParamDef

EthCtrlConfigEgress: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1 maxLength = 17 minLength = 17

+parameter

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+destination

+literal

+literal

+literal

+literal

+literal

+literal

+subContainer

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

ETH\_MAC\_LAYER\_SPEED\_5G: EcucEnumerationLiteralDef

EthCtrlEnableSpiInterface: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

ETH\_MAC\_LAYER\_TYPE\_XGMII: EcucEnumerationLiteralDef

ETH\_MAC\_LAYER\_TYPE\_XMII: EcucEnumerationLiteralDef

<span id="page-137-0"></span>**[SWS\_Eth\_CONSTR\_00001]** dIf EthEcucPartitionRef references one or more ECUC partitions, EthCtrlEcucPartitionRef shall have a multiplicity of one and reference one of

> EthCtrlIdx: EcucIntegerParamDef

EthCtrlEnableTxInterrupt: EcucBooleanParamDef

EthCtrlEnableMii: EcucBooleanParamDef

EthCtrlConfigIngress: EcucParamConfContainerDef

> EthCtrlMacLayerType: EcucEnumerationParamDef

> EthCtrlMacLayerSubType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthCtrlMacLayerSpeed: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthCtrlEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

EthCtrlConfigSwBufferHandling: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

**Figure 10.1: Overview EthCtrlConfig configuration**

138 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

+parameter

+reference

+parameter

+parameter

min = 0 max = 255 withAuto = true symbolicNameValue = true

+parameter

+parameter

+subContainer

+parameter

+parameter

these ECUC partitions as well.c

EthCtrlConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthClkUnitIdx: EcucIntegerParamDef

EthClkUnitTimeStampingRef: EcucReferenceDef

> EthClkUnitTimePhcRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> > +literal

+literal

+literal

EthCtrlClkIdx: EcucIntegerParamDef

EthCtrlClkAdjustmentEnable: EcucBooleanParamDef defaultValue = false

EthCtrlFramePreemptionEnable: EcucBooleanParamDef

defaultValue = false

+parameter

min = 0 max = 255

HW\_XTIMESTAMPING: EcucEnumerationLiteralDef

EthCtrlEnableMmd: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

SW\_XTIMESTAMPING: EcucEnumerationLiteralDef

NO\_XTIMESTAMPING: EcucEnumerationLiteralDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

+parameter

+reference

+reference

<span id="page-138-0"></span>**10.2.4 EthCtrlClk and EthClkUnit**

+subContainer

EthClkUnit: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthCtrlClk: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

EthCtrlPulsePerSecondConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false

EthCtrlInterPacketGap: EcucIntegerParamDef

min = 0 max = 65535 defaultValue = 0

+parameter

+subContainer

+subContainer

+parameter

+parameter

min = 0 max = 10000 defaultValue = 12 lowerMultiplicity = 0 upperMultiplicity = 1

EthCtrEgressHardwareSupportedDataTransferThreshold: EcucIntegerParamDef

**Figure 10.2: Overview EthCtrlClk and EthClkUnit**

139 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

EthCtrlEnableEgressHardwareSupportedDataTransfer: EcucBooleanParamDef

+parameter

+parameter

+parameter

EthClkUnitCrossTimestampingSupport: EcucEnumerationParamDef defaultValue = NO\_XTIMESTAMPING

+destination

+destination

EthCtrlConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

EthConfigSet: EcucParamConfContainerDef

**[ECUC\_Eth\_00115] Definition of EcucParamConfContainerDef EthCtrlClk**

**Description** This container contains the configuration of a HW clock in the Ethernet Controller.

otherwise cross-timestamping is needed.

**Link time** –

**Post-build time** –

<span id="page-139-2"></span>**[ECUC\_Eth\_00114] Definition of EcucBooleanParamDef EthCtrlClkAdjustment**

<span id="page-139-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

140 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[EthCtrlClkAdjustmentEnable](#page-139-1) 1 [\[ECUC\\_Eth\\_00114\]](#page-139-2) [EthCtrlClkIdx](#page-140-1) 1 [\[ECUC\\_Eth\\_00113\]](#page-140-2)

**Description** Defines whether clock adjustment is enabled for this EthCtrlClk. **Tags:** atp.Status=draft

<span id="page-139-0"></span>Please note: It is recommended to always use the same hardware clock tree of the used platform for Ethernet hardware clocks which refer to the same EthClkUnit,

*Status:* DRAFT

**Container Name** EthCtrlClk **Parent Container** [EthCtrlConfig](#page-128-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Parameter Name** EthCtrlClkAdjustmentEnable

**Type** EcucBooleanParamDef

**Parent Container** [EthCtrlClk](#page-139-0)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Multiplicity** false

**Scope / Dependency** scope: ECU

c

d

c

**Enable**

d

<span id="page-140-2"></span>**[ECUC\_Eth\_00113] Definition of EcucIntegerParamDef EthCtrlClkIdx**

Controller.

**Tags:** atp.Status=draft

**Description** Zero-based consecutive index of the HW clocks in the Ethernet Controller. Upper layer

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**[ECUC\_Eth\_00120] Definition of EcucParamConfContainerDef EthClkUnit**

**Description** This container contains the configuration of HW clock unit in the Ethernet Controller,

**Pre-compile time** X All Variants

adjustable HW clock to follow the PTP time.

**Link time** –

**Post-build time** –

141 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[EthClkUnitCrossTimestampingSupport](#page-141-1) 1 [\[ECUC\\_Eth\\_00119\]](#page-141-5) [EthClkUnitIdx](#page-141-0) 1 [\[ECUC\\_Eth\\_00118\]](#page-141-6) [EthClkUnitTimePhcRef](#page-142-0) 0..1 [\[ECUC\\_Eth\\_00117\]](#page-142-2) [EthClkUnitTimeStampingRef](#page-142-1) 1 [\[ECUC\\_Eth\\_00116\]](#page-142-3)

<span id="page-140-1"></span>BSW modules and the Eth itself use this index to identify a clock in the Ethernet

<span id="page-140-0"></span>which encapsulates a HW clock for ingress/egress timestamping and optionally an

*Status:* DRAFT

**Parameter Name** EthCtrlClkIdx **Parent Container** [EthCtrlClk](#page-139-0)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Container Name** EthClkUnit **Parent Container** [EthCtrlConfig](#page-128-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

c

d

<span id="page-141-5"></span>**[ECUC\_Eth\_00119] Definition of EcucEnumerationParamDef EthClkUnitCross**

**Description** Defines the type of cross-timestamping between 2 HW clocks in the Ethernet

HW\_XTIMESTAMPING Cross-timestamping is supported by HW of the

NO\_XTIMESTAMPING No cross-timestamping is done (e.g. if only 1 HW clock is supported). **Tags:** atp.Status=draft

> <span id="page-141-3"></span>Ethernet Driver. **Tags:** atp.Status=draft

<span id="page-141-0"></span>layer BSW modules and the Eth itself use this index to identify a clock in the Ethernet

SW\_XTIMESTAMPING Cross-timestamping is done by SW of the

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-141-6"></span>**[ECUC\_Eth\_00118] Definition of EcucIntegerParamDef EthClkUnitIdx**

Controller.

**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

5

142 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Description** Zero-based consecutive index of the HW clock units in the Ethernet Controller. Upper

<span id="page-141-4"></span><span id="page-141-2"></span><span id="page-141-1"></span>Ethernet Controller. **Tags:** atp.Status=draft

**TimestampingSupport**

**Parent Container** [EthClkUnit](#page-140-0)

**Multiplicity** 1

**Parameter Name** EthClkUnitCrossTimestampingSupport

**Type** EcucEnumerationParamDef

**Default value** [NO\\_XTIMESTAMPING](#page-141-4)

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** EthClkUnitIdx **Parent Container** [EthClkUnit](#page-140-0)

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

*Status:* DRAFT

Controller.

**Tags:** atp.Status=draft

*Status:* DRAFT

d

**Range**

c

d

4

**Post-build time** –

<span id="page-142-2"></span>**[ECUC\_Eth\_00117] Definition of EcucReferenceDef EthClkUnitTimePhcRef**

**Description** Reference to a HW clock in the Ethernet controller, which can be configured as PTP

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-142-3"></span>**[ECUC\_Eth\_00116] Definition of EcucReferenceDef EthClkUnitTimeStampingRef**

**Description** Reference to a HW clock in the Ethernet controller, which is used by the Ethernet

**Link time** –

**Post-build time** –

5

143 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Tags:** atp.Status=draft

<span id="page-142-1"></span>Controller for ingress/egrees timestamping of frames.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-142-0"></span>hardware clock (PHC). **Tags:** atp.Status=draft

withAuto = true

**Scope / Dependency** scope: ECU

**Parameter Name** EthClkUnitTimePhcRef

**Type** Reference to [EthCtrlClk](#page-139-0)

**Parent Container** [EthClkUnit](#page-140-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [EthClkUnit](#page-140-0)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Parameter Name** EthClkUnitTimeStampingRef

**Type** Reference to [EthCtrlClk](#page-139-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

c

d

c

d

*Status:* DRAFT

RISING\_EDGE: EcucEnumerationLiteralDef

+literal

+literal

FALLING\_EDGE: EcucEnumerationLiteralDef

+subContainer

4

EthCtrlPulsePerSecondFrequency: EcucIntegerParamDef

EthCtrlPulsePerSecondDutyCycle: EcucIntegerParamDef

EthCtrlPulsePerSecondStartEnum: EcucEnumerationParamDef

EthCtrlPulsePerSecondClockRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.3: EthCtrlPulsePerSecondConfig**

**[ECUC\_Eth\_00111] Definition of EcucParamConfContainerDef EthCtrlPulsePer**

**Description** This container contains the configuration of a HW Pulse per Second (PPS) feature. If not defined the PPS feature is not used.

**Link time** –

**Post-build time** –

144 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Pre-compile time** X All Variants

<span id="page-143-1"></span>**Tags:** atp.Status=draft

min = 0 max = 100

min = 0 max = 100

+parameter

+parameter

+parameter

+reference

**Container Name** EthCtrlPulsePerSecondConfig

**Parent Container** [EthCtrlConfig](#page-128-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Scope / Dependency** scope: ECU

<span id="page-143-0"></span>**10.2.5 EthCtrlPulsePerSecondConfig**

EthCtrlConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthCtrlPulsePerSecondConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

**SecondConfig** *Status:* DRAFT

d

c

AUTOSAR CP R24-11

EthCtrlClk: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

**Included Parameters**

**No Included Containers**

c

d

c

d

**Frequency**

*Status:* DRAFT

**Multiplicity** 1

**Range** 0 .. 100

**DutyCycle**

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 100 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** EthCtrlPulsePerSecondDutyCycle **Parent Container** [EthCtrlPulsePerSecondConfig](#page-143-1)

**Parameter Name** EthCtrlPulsePerSecondFrequency **Parent Container** [EthCtrlPulsePerSecondConfig](#page-143-1)

**Type** EcucIntegerParamDef

**Type** EcucIntegerParamDef

**Description** Configuration how long each Pulse shall be defined in percent. **Tags:** atp.Status=draft

[EthCtrlPulsePerSecondDutyCycle](#page-144-0) 1 [\[ECUC\\_Eth\\_00110\]](#page-144-2) [EthCtrlPulsePerSecondFrequency](#page-144-1) 1 [\[ECUC\\_Eth\\_00109\]](#page-144-3) [EthCtrlPulsePerSecondStartEnum](#page-145-0) 1 [\[ECUC\\_Eth\\_00108\]](#page-145-2) [EthCtrlPulsePerSecondClockRef](#page-145-1) 0..1 [\[ECUC\\_Eth\\_00112\]](#page-145-3)

<span id="page-144-2"></span>**[ECUC\_Eth\_00110] Definition of EcucIntegerParamDef EthCtrlPulsePerSecond**

<span id="page-144-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-144-3"></span>**[ECUC\_Eth\_00109] Definition of EcucIntegerParamDef EthCtrlPulsePerSecond**

**Description** Configuration how many Pulse per Second pulses shall be created per second.

<span id="page-144-1"></span>5

145 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Tags:** atp.Status=draft

4

<span id="page-145-2"></span>**[ECUC\_Eth\_00108] Definition of EcucEnumerationParamDef EthCtrlPulsePer**

FALLING\_EDGE PPS starts with a falling edge.

RISING\_EDGE PPS starts with a rising edge.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-145-3"></span>**[ECUC\_Eth\_00112] Definition of EcucReferenceDef EthCtrlPulsePerSecond**

**Description** Reference to a HW clock in the Ethernet controller, which is taken as the source for the

<span id="page-145-1"></span>5

146 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

PPS (Pulse Per Second). **Tags:** atp.Status=draft

<span id="page-145-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthCtrlPulsePerSecondStartEnum **Parent Container** [EthCtrlPulsePerSecondConfig](#page-143-1)

**Type** EcucEnumerationParamDef

**Parameter Name** EthCtrlPulsePerSecondClockRef **Parent Container** [EthCtrlPulsePerSecondConfig](#page-143-1)

**Type** Reference to [EthCtrlClk](#page-139-0)

**Description** Defines whether the pulse starts with a rising or a falling edge. **Tags:** atp.Status=draft

**Value Configuration Class**

**SecondStartEnum**

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Value Configuration Class**

*Status:* DRAFT

c

d

**Range**

c

d

**ClockRef**

*Status:* DRAFT

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-146-2"></span>**[ECUC\_Eth\_00046] Definition of EcucParamConfContainerDef EthCtrlConfig**

<span id="page-146-1"></span>**Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

147 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Tags:** atp.Status=draft

**Description** Configuration of one Ethernet controler egress behavior.

**Parameter Name Multiplicity ECUC ID**

[EthCtrlConfigEgressFifo](#page-148-1) 0..\* Represents a Fifo at the egress side.

[EthCtrlConfigEgressQueue](#page-151-1) 1..\* Represents a queue at the egress side.

[EthCtrlConfigScheduler](#page-164-2) 1..\* Represents a Scheduler on the egress side. [EthCtrlConfigShaper](#page-166-1) 0..\* Represents a Shaper an the egress side.

**Container Name Multiplicity Scope / Dependency**

[EthCtrlConfigEgressLastSchedulerRef](#page-147-0) 1 [\[ECUC\\_Eth\\_00052\]](#page-147-1)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-146-0"></span>**10.2.6 EthCtrlConfigEgress**

**Container Name** EthCtrlConfigEgress **Parent Container** [EthCtrlConfig](#page-128-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Egress** d

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

<span id="page-147-1"></span>**[ECUC\_Eth\_00052] Definition of EcucReferenceDef EthCtrlConfigEgressLast**

<span id="page-147-0"></span>**Pre-compile time** X All Variants

**Description** Reference to the scheduler which is the last in the egress structure.

**Link time** –

**Post-build time** –

EthCtrlConfigShaper: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthCtrlConfigEgressFifo: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

EthCtrlConfigEgressFifoPriorityAssignment: EcucIntegerParamDef

EthCtrlConfigEgressFifoBufLenByte: EcucIntegerParamDef

EthCtrlConfigEgressFifoBufTotal: EcucIntegerParamDef

EthCtrlConfigEgressFifoIdx: EcucIntegerParamDef

EthCtrlConfigShaperPredecessorFifoRef: EcucReferenceDef

EthCtrlConfigShaperIdleSlope: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthCtrlConfigShaperMaxCredit: EcucIntegerParamDef lowerMultiplicity = 1 upperMultiplicity = 1

EthCtrlConfigShaperMinCredit: EcucIntegerParamDef lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65535

min = 0 max = 65535

min = 0 max = 255

+destination

+parameter

+parameter

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

**Figure 10.4: Overview EthCtrlConfigEgress configuration - OBSOLETE**

148 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Parameter Name** EthCtrlConfigEgressLastSchedulerRef

**Type** Reference to [EthCtrlConfigScheduler](#page-164-2)

**Parent Container** [EthCtrlConfigEgress](#page-146-1)

**Multiplicity** 1

**Scope / Dependency** scope: local

EthCtrlConfigEgress: EcucParamConfContainerDef

**Value Configuration Class**

c

**SchedulerRef** d

EthCtrlConfigSchedulerPredecessorOrder: EcucIntegerParamDef

ETH\_SCHEDULER\_STRICT\_PRIORITY: EcucEnumerationLiteralDef ETH\_SCHEDULER\_ENHANCED\_TRAFFIC\_SHAPER: EcucEnumerationLiteralDef

> EthCtrlConfigSchedulerPredecessorRef: EcucChoiceReferenceDef

EthCtrlConfigEgress: EcucParamConfContainerDef

+reference

+destination

EthCtrlConfigEgressLastSchedulerRef: EcucReferenceDef

+parameter

+subContainer

+destination

+destination

<span id="page-148-0"></span>**10.2.6.1 EthCtrlConfigEgressFifo - OBSOLETE**

**Container Name** EthCtrlConfigEgressFifo **Parent Container** [EthCtrlConfigEgress](#page-146-1)

**Description** Represents a Fifo at the egress side.

<span id="page-148-1"></span>**Tags:** atp.Status=obsolete

+subContainer +parameter

EthCtrlConfigSchedulerPredecessor: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Figure 10.5: Overview EthCtrlConfigEgress configuration - DRAFT**

**[ECUC\_Eth\_00047] Definition of EcucParamConfContainerDef EthCtrlConfig**

149 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

+literal

+reference

+literal

EthCtrlConfigSchedulerAlgorithm: EcucEnumerationParamDef

EthCtrlConfigScheduler: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthCtrlConfigEgressQueue: EcucParamConfContainerDef requiresIndex = true lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

**EgressFifo**

d

*Status:* OBSOLETE

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* OBSOLETE

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

*Status:* OBSOLETE

**Multiplicity** 1

**Range** 0 .. 65535

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**BufLenByte**

c

d

c

d

**BufTotal**

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** EthCtrlConfigEgressFifoBufLenByte

**Description** Length of Fifo elements in bytes.

**Parameter Name** EthCtrlConfigEgressFifoBufTotal

**Parent Container** [EthCtrlConfigEgressFifo](#page-148-1) **Description** Fifo buffer count.

**Type** EcucIntegerParamDef

**Parent Container** [EthCtrlConfigEgressFifo](#page-148-1)

**Type** EcucIntegerParamDef

[EthCtrlConfigEgressFifoBufLenByte](#page-149-1) 1 [\[ECUC\\_Eth\\_00051\]](#page-149-2) [EthCtrlConfigEgressFifoBufTotal](#page-149-3) 1 [\[ECUC\\_Eth\\_00050\]](#page-149-0) [EthCtrlConfigEgressFifoIdx](#page-150-0) 1 [\[ECUC\\_Eth\\_00048\]](#page-150-1) [EthCtrlConfigEgressFifoPriorityAssignment](#page-150-2) 0..\* [\[ECUC\\_Eth\\_00049\]](#page-150-3)

<span id="page-149-1"></span>**Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

<span id="page-149-2"></span>**[ECUC\_Eth\_00051] Definition of EcucIntegerParamDef EthCtrlConfigEgressFifo**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-149-0"></span>**[ECUC\_Eth\_00050] Definition of EcucIntegerParamDef EthCtrlConfigEgressFifo**

<span id="page-149-3"></span>5

150 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

4

<span id="page-150-1"></span>**[ECUC\_Eth\_00048] Definition of EcucIntegerParamDef EthCtrlConfigEgressFifo**

<span id="page-150-0"></span>**Tags:** atp.Status=obsolete

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-150-3"></span>**[ECUC\_Eth\_00049] Definition of EcucIntegerParamDef EthCtrlConfigEgressFifo**

<span id="page-150-2"></span>5

151 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthCtrlConfigEgressFifoIdx **Parent Container** [EthCtrlConfigEgressFifo](#page-148-1) **Description** Egress Fifo index.

**Type** EcucIntegerParamDef

**Value Configuration Class**

*Status:* OBSOLETE

**Multiplicity** 1

**Value Configuration Class**

**PriorityAssignment** *Status:* OBSOLETE

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthCtrlConfigEgressFifoPriorityAssignment

**Tags:** atp.Status=obsolete

**Description** Message egress prority assignment.

**Parent Container** [EthCtrlConfigEgressFifo](#page-148-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..\*

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** true

c

**Idx**

d

c

d

4

<span id="page-151-2"></span>**[ECUC\_Eth\_00090] Definition of EcucParamConfContainerDef EthCtrlConfig**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

0..1 Defines the sorting filter for the queue. Optional if only one

1 Represents the transmission selection of a queue at the egress

queue is available. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

side.

152 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-151-0"></span>**10.2.6.2 EthCtrlConfigEgressQueue - DRAFT**

**Container Name** EthCtrlConfigEgressQueue **Parent Container** [EthCtrlConfigEgress](#page-146-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[Type](#page-153-1)

[EthCtrlConfigEgressQueueSorting](#page-153-1)

[EthCtrlConfigEgressQueue](#page-157-1) [TransmissionSelection](#page-157-1)

**Description** Represents a queue at the egress side.

<span id="page-151-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[EthCtrlConfigEgressQueueBufLenByte](#page-152-0) 1 [\[ECUC\\_Eth\\_00092\]](#page-152-2) [EthCtrlConfigEgressQueueBufTotal](#page-152-1) 1 [\[ECUC\\_Eth\\_00093\]](#page-152-3) [EthCtrlConfigEgressQueueIdx](#page-153-2) 1 [\[ECUC\\_Eth\\_00091\]](#page-153-3)

**Attributes:** requiresIndex=true

**Multiplicity Configuration Class**

**Value Configuration Class**

**EgressQueue** *Status:* DRAFT

c

d

<span id="page-152-2"></span>**[ECUC\_Eth\_00092] Definition of EcucIntegerParamDef EthCtrlConfigEgress**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

153 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-152-3"></span>**[ECUC\_Eth\_00093] Definition of EcucIntegerParamDef EthCtrlConfigEgress**

**Parameter Name** EthCtrlConfigEgressQueueBufLenByte

**Parameter Name** EthCtrlConfigEgressQueueBufTotal

**Description** Defines the count of queue elements for one queue.

<span id="page-152-1"></span>**Tags:** atp.Status=draft

**Parent Container** [EthCtrlConfigEgressQueue](#page-151-1)

**Type** EcucIntegerParamDef

**Description** Defines the length of one queue element in bytes.

<span id="page-152-0"></span>**Tags:** atp.Status=draft

**Parent Container** [EthCtrlConfigEgressQueue](#page-151-1)

**Type** EcucIntegerParamDef

c

d

c

d

c

**QueueBufLenByte**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Value Configuration Class**

**QueueBufTotal** *Status:* DRAFT

**Range** 0 .. 65535

**Scope / Dependency** scope: local

*Status:* DRAFT

<span id="page-153-3"></span>**[ECUC\_Eth\_00091] Definition of EcucIntegerParamDef EthCtrlConfigEgress**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-153-4"></span>**[ECUC\_Eth\_00143] Definition of EcucParamConfContainerDef EthCtrlConfig**

**Description** Defines the sorting filter for the queue. Optional if only one queue is available.

**Link time** –

**Post-build time** –

154 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Pre-compile time** X All Variants

<span id="page-153-1"></span>**Tags:** atp.Status=draft

**QueueIdx**

d

c

d

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**EgressQueueSortingType**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

*Status:* DRAFT

**Parameter Name** EthCtrlConfigEgressQueueIdx **Parent Container** [EthCtrlConfigEgressQueue](#page-151-1) **Description** Defines the queue index.

<span id="page-153-2"></span>**Tags:** atp.Status=draft

withAuto = true

<span id="page-153-0"></span>**10.2.6.3 EthCtrlConfigEgressQueueSortingType - DRAFT**

**Container Name** EthCtrlConfigEgressQueueSortingType

**Parent Container** [EthCtrlConfigEgressQueue](#page-151-1)

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Included Containers**

[Entry](#page-154-1)

c

d

[EthCtrlConfigEgressQueueSorting](#page-154-1)

**EgressQueueSortingEntry**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

*Status:* DRAFT

**Container Name Multiplicity Scope / Dependency**

<span id="page-154-0"></span>**10.2.6.4 EthCtrlConfigEgressQueueSortingEntry - DRAFT**

<span id="page-154-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[EthCtrlConfigEgressQueueSortingKey](#page-155-0) 1 [\[ECUC\\_Eth\\_00147\]](#page-155-2) [EthCtrlConfigEgressQueueSortingMask](#page-155-1) 1 [\[ECUC\\_Eth\\_00148\]](#page-155-3) [EthCtrlConfigEgressQueueSortingOffset](#page-156-1) 1 [\[ECUC\\_Eth\\_00146\]](#page-156-2) [EthCtrlConfigEgressQueueSortingSize](#page-156-0) 1 [\[ECUC\\_Eth\\_00145\]](#page-156-3)

155 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Container Name** EthCtrlConfigEgressQueueSortingEntry **Parent Container** [EthCtrlConfigEgressQueueSortingType](#page-153-1) **Description** Defines a field of the sorting filter.

1..\* Defines a field of the sorting filter.

<span id="page-154-2"></span>**[ECUC\_Eth\_00144] Definition of EcucParamConfContainerDef EthCtrlConfig**

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-155-2"></span>**[ECUC\_Eth\_00147] Definition of EcucIntegerParamDef EthCtrlConfigEgress**

<span id="page-155-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

156 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-155-3"></span>**[ECUC\_Eth\_00148] Definition of EcucIntegerParamDef EthCtrlConfigEgress**

**Parameter Name** EthCtrlConfigEgressQueueSortingKey **Parent Container** [EthCtrlConfigEgressQueueSortingEntry](#page-154-1)

**Parameter Name** EthCtrlConfigEgressQueueSortingMask **Parent Container** [EthCtrlConfigEgressQueueSortingEntry](#page-154-1) **Description** Defines the mask for matching the filtered field.

<span id="page-155-1"></span>**Tags:** atp.Status=draft

**Description** Defines the value the masked filtered field has to match. **Tags:** atp.Status=draft

**QueueSortingKey** *Status:* DRAFT

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**QueueSortingMask**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

*Status:* DRAFT

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

d

c

d

c

<span id="page-156-2"></span>**[ECUC\_Eth\_00146] Definition of EcucIntegerParamDef EthCtrlConfigEgress**

**Description** Defines the offset of the filtered field in bytes, where 0 denotes the position of the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-156-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-156-3"></span>**[ECUC\_Eth\_00145] Definition of EcucEnumerationParamDef EthCtrlConfig**

<span id="page-156-1"></span>destination MAC address. **Tags:** atp.Status=draft

**Parameter Name** EthCtrlConfigEgressQueueSortingOffset **Parent Container** [EthCtrlConfigEgressQueueSortingEntry](#page-154-1)

**Parameter Name** EthCtrlConfigEgressQueueSortingSize **Parent Container** [EthCtrlConfigEgressQueueSortingEntry](#page-154-1) **Description** Defines the size of the filtered field.

**Type** EcucEnumerationParamDef

**Tags:** atp.Status=draft

UINT16 –

UINT32 –

UINT64 –

UINT8 –

5

157 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**QueueSortingOffset**

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 47 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**EgressQueueSortingSize**

**Multiplicity** 1

**Post-Build Variant Value** false

**Value Configuration Class**

*Status:* DRAFT

**Type** EcucIntegerParamDef

*Status:* DRAFT

d

c

d

**Range**

4

<span id="page-157-2"></span>**[ECUC\_Eth\_00100] Definition of EcucParamConfContainerDef EthCtrlConfig**

<span id="page-157-1"></span>1 [\[ECUC\\_Eth\\_00106\]](#page-158-5)

TransmissionSelectionAlgorithm is set to ETH\_ TRANSMISSION\_SELECTION\_CBS.

transmission selection algorithm for an queue at the egress side. This configuration is used if the EthCtrlConfigEgressQueue

selection algorithm of an egress queue. This configuration is used if the EthCtrlConfigEgressQueueTransmissionSelection is set to ETH\_SCHEDULER\_ENHANCED\_TRAFFIC\_SHAPER. The subordinated configuration parameters allow to configure the ETS in different variants to support commonly used scheduler algorithms (e.g. weighted round robin).

0..1 Represents the configuration of a credit based shaper

0..1 Represents the configuration of an enhanced transmission

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

158 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-157-0"></span>**10.2.6.5 EthCtrlConfigEgressQueueTransmissionSelection - DRAFT**

**Description** Represents the transmission selection of a queue at the egress side.

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Container Name** EthCtrlConfigEgressQueueTransmissionSelection

**Scope / Dependency** scope: local

**EgressQueueTransmissionSelection**

[EthCtrlConfigEgressQueueTransmissionSelection](#page-158-0)

**Parent Container** [EthCtrlConfigEgressQueue](#page-151-1)

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[EthCtrlConfigEgressQueue](#page-161-0) [TransmissionSelectionCBSConfig](#page-161-0)

[EthCtrlConfigEgressQueue](#page-159-0) [TransmissionSelectionETS](#page-159-0)

[Algorithm](#page-158-0)

c

c

d

<span id="page-158-0"></span>Ethernet frames are selected from the egress queue for transmission according the asynchronous traffic shaping algorithm.

Ethernet frames are selected from the egress queue for transmission according the credit

Ethernet frames are selected from the egress queue for transmission according the enhanced

<span id="page-158-1"></span>Ethernet frames are selected from the egress queue for transmission in an unshaped manner. Please note: IEEE802.1Q uses the term "strict priority". Term "UNSHAPED" is used to avoid confusion with strict priority in context of EthCtrl

**Tags:** atp.Status=draft

based shaping algorithm. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

ConfigScheduler. **Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-158-6"></span>**[ECUC\_Eth\_00138] Definition of EcucParamConfContainerDef EthCtrlConfig**

159 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

dependency: If EthCtrlConfigSwBufferHandling is set to TRUE, then EthCtrlConfig EgressQueueTransmissionSelectionAlgorithm shall be set to ETH\_TRANSMISSION\_

transmission selection algorithm.

<span id="page-158-5"></span>**[ECUC\_Eth\_00106] Definition of EcucEnumerationParamDef EthCtrlConfig**

**EgressQueueTransmissionSelectionAlgorithm**

**Type** EcucEnumerationParamDef

**Parameter Name** EthCtrlConfigEgressQueueTransmissionSelectionAlgorithm

**Tags:** atp.Status=draft

<span id="page-158-3"></span>ETH\_TRANSMISSION\_ SELECTION\_ATS

<span id="page-158-2"></span>ETH\_TRANSMISSION\_ SELECTION\_CBS

<span id="page-158-4"></span>ETH\_TRANSMISSION\_ SELECTION\_ETS

ETH\_TRANSMISSION\_ SELECTION\_UNSHAPED

**Default value** [ETH\\_TRANSMISSION\\_SELECTION\\_UNSHAPED](#page-158-1)

SELECTION\_CBS.

**Description** Represents the transmission selection of a queue at the egress side.

**Parent Container** [EthCtrlConfigEgressQueueTransmissionSelection](#page-157-1)

*Status:* DRAFT

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**EgressQueueTransmissionSelectionETS**

**Value Configuration Class**

*Status:* DRAFT

c

d

d

**Range**

**Container Name** EthCtrlConfigEgressQueueTransmissionSelectionETS **Parent Container** [EthCtrlConfigEgressQueueTransmissionSelection](#page-157-1)

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** EthCtrlETSConfigAvailableBandwidthInPercent **Parent Container** [EthCtrlConfigEgressQueueTransmissionSelectionETS](#page-159-0)

[EthCtrlETSConfigAvailableBandwidthInPercent](#page-159-1) 0..1 [\[ECUC\\_Eth\\_00139\]](#page-159-2) [EthCtrlETSConfigAvailableBandwidthInWeightValue](#page-160-1) 0..1 [\[ECUC\\_Eth\\_00140\]](#page-160-2)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**ableBandwidthInPercent**

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Range** 0 .. 100 **Default value** 30 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Type** EcucIntegerParamDef

c

d

**Description** Represents the configuration of an enhanced transmission selection algorithm of an

**Link time** –

**Post-build time** –

<span id="page-159-2"></span>**[ECUC\_Eth\_00139] Definition of EcucIntegerParamDef EthCtrlETSConfigAvail-**

**Description** Represents the configuration of an enhanced transmission selection algorithm for one

**Pre-compile time** X All Variants

Ethernet frames calculated in bits.

**Link time** –

**Post-build time** –

**Link time** –

5

160 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

The resolution is 1%. **Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-159-1"></span>egress queue, where the available bandwidth is configured in percent. The percent value represents the available bandwidth for emission opportunities to transmit

**Pre-compile time** X All Variants

<span id="page-159-0"></span>egress queue. This configuration is used if the EthCtrlConfigEgressQueueTransmission Selection is set to ETH\_SCHEDULER\_ENHANCED\_TRAFFIC\_SHAPER. The subordinated configuration parameters allow to configure the ETS in different variants to support commonly used scheduler algorithms (e.g. weighted round robin).

4

<span id="page-160-2"></span>**[ECUC\_Eth\_00140] Definition of EcucIntegerParamDef EthCtrlETSConfigAvail-**

**Description** Represents the configuration of an enhanced transmission selection algorithm of an

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-160-0"></span>**10.2.6.6 EthCtrlConfigEgressQueueTransmissionSelectionCBSConfig - DRAFT**

<span id="page-160-3"></span>**[ECUC\_Eth\_00101] Definition of EcucParamConfContainerDef EthCtrlConfig**

161 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-160-1"></span>egress queue, where the available bandwidth is configured as weight value. The weight value represents the number of emission opportunities to transmit Ethernet frames.

**Post-build time** –

**Parameter Name** EthCtrlETSConfigAvailableBandwidthInWeightValue **Parent Container** [EthCtrlConfigEgressQueueTransmissionSelectionETS](#page-159-0)

**Tags:** atp.Status=draft

**Scope / Dependency** scope: local

**ableBandwidthInWeightValue**

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Range** 1 .. 255 **Default value** 1 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**EgressQueueTransmissionSelectionCBSConfig**

**Type** EcucIntegerParamDef

*Status:* DRAFT

c

d

c

d

**Container Name** EthCtrlConfigEgressQueueTransmissionSelectionCBSConfig

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** EthCtrlConfigEgressQueueCreditBasedShaperMaxCredit **Parent Container** [EthCtrlConfigEgressQueueTransmissionSelectionCBSConfig](#page-161-0)

<span id="page-161-1"></span>**Tags:** atp.Status=draft

[EthCtrlConfigEgressQueueCreditBasedShaperMaxCredit](#page-161-1) 0..1 [\[ECUC\\_Eth\\_00102\]](#page-161-2) [EthCtrlConfigEgressQueueCreditBasedShaperMinCredit](#page-162-0) 0..1 [\[ECUC\\_Eth\\_00104\]](#page-162-1) [EthCtrlConfigEgressQueueCreditBasedShaperSendSlope](#page-162-2) 0..1 [\[ECUC\\_Eth\\_00105\]](#page-162-3)

<span id="page-161-2"></span>**[ECUC\_Eth\_00102] Definition of EcucIntegerParamDef EthCtrlConfigEgress**

**Description** Defines the maximum amount of credits that can be accumulated for a queue.

**Link time** –

**Post-build time** –

162 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-161-0"></span>for an queue at the egress side.

**Description** Represents the configuration of a credit based shaper transmission selection algorithm

Algorithm is set to ETH\_TRANSMISSION\_SELECTION\_CBS.

This configuration is used if the EthCtrlConfigEgressQueueTransmissionSelection

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** [EthCtrlConfigEgressQueueTransmissionSelection](#page-157-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**QueueCreditBasedShaperMaxCredit**

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

c

d

c

<span id="page-162-1"></span>**[ECUC\_Eth\_00104] Definition of EcucIntegerParamDef EthCtrlConfigEgress**

**Description** Defines the minimum amount of credits that can be accumulated for a queue.

**Link time** –

**Post-build time** –

<span id="page-162-3"></span>**[ECUC\_Eth\_00105] Definition of EcucIntegerParamDef EthCtrlConfigEgress**

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

5

163 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** EthCtrlConfigEgressQueueCreditBasedShaperMinCredit **Parent Container** [EthCtrlConfigEgressQueueTransmissionSelectionCBSConfig](#page-161-0)

<span id="page-162-0"></span>**Tags:** atp.Status=draft

**Parameter Name** EthCtrlConfigEgressQueueCreditBasedShaperSendSlope **Parent Container** [EthCtrlConfigEgressQueueTransmissionSelectionCBSConfig](#page-161-0)

<span id="page-162-2"></span>**Tags:** atp.Status=draft

**Description** Defines the send slope of queue at egress side.

**QueueCreditBasedShaperMinCredit**

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**QueueCreditBasedShaperSendSlope**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

*Status:* DRAFT

d

c

d

EthCtrlConfigEgressQueueBufLenByte: EcucIntegerParamDef

EthCtrlConfigEgressQueueSortingType: EcucParamConfContainerDef

EthCtrlConfigEgressQueueCreditBasedShaperSendSlope: EcucIntegerParamDef

EthCtrlConfigEgressQueueCreditBasedShaperMaxCredit: EcucIntegerParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

EthCtrlConfigEgressQueueCreditBasedShaperMinCredit: EcucIntegerParamDef

max = 18446744073709551615 lowerMultiplicity = 0 upperMultiplicity = 1

ETH\_TRANSMISSION\_SELECTION\_UNSHAPED: EcucEnumerationLiteralDef ETH\_TRANSMISSION\_SELECTION\_CBS: EcucEnumerationLiteralDef ETH\_TRANSMISSION\_SELECTION\_ETS: EcucEnumerationLiteralDef ETH\_TRANSMISSION\_SELECTION\_ATS: EcucEnumerationLiteralDef

max = 18446744073709551615 lowerMultiplicity = 0 upperMultiplicity = 1

max = 18446744073709551615 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0

EthCtrlETSConfigAvailableBandwidthInPercent: EcucIntegerParamDef

EthCtrlETSConfigAvailableBandwidthInWeightValue: EcucIntegerParamDef

min = 0 max = 100 defaultValue = 30 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 255 defaultValue = 1 lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.6: Overview EthCtrlConfigEgressQueue configuration - DRAFT**

164 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

+parameter

+parameter

min = 0

+parameter

+parameter

+literal

+literal

+literal

+literal

+parameter

min = 0

+parameter

+subContainer

min = 0 max = 65535

4

EthCtrlConfigEgressQueueIdx: EcucIntegerParamDef

EthCtrlConfigEgressQueueBufTotal: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

min = 0 max = 65535

EthCtrlConfigEgressQueueTransmissionSelectionCBSConfig: EcucParamConfContainerDef

+parameter

+parameter

EthCtrlConfigEgressQueueTransmissionSelectionAlgorithm: EcucEnumerationParamDef defaultValue = ETH\_TRANSMISSION\_SELECTION\_UNSHAPED

**Scope / Dependency** scope: local

EthCtrlConfigEgress: EcucParamConfContainerDef

EthCtrlConfigEgressQueue: EcucParamConfContainerDef requiresIndex = true lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

EthCtrlConfigEgressQueueTransmissionSelection: EcucParamConfContainerDef

+subContainer

EthCtrlConfigEgressQueueTransmissionSelectionETS: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

c

<span id="page-164-5"></span><span id="page-164-3"></span>Represents a scheduler used for enhanced traffic

shaping (e.g. weighted round robin).

Represents a strict priority scheduler.

<span id="page-164-0"></span>**10.2.6.7 EthCtrlConfigScheduler**

**Container Name** EthCtrlConfigScheduler **Parent Container** [EthCtrlConfigEgress](#page-146-1)

**Description** Represents a Scheduler on the egress side.

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** EthCtrlConfigSchedulerAlgorithm

**Description** Defines the scheduler algorithm.

<span id="page-164-1"></span>**10.2.6.8 EthCtrlConfigSchedulerPredecessor**

**Type** EcucEnumerationParamDef

**Parent Container** [EthCtrlConfigScheduler](#page-164-2)

**Parameter Name Multiplicity ECUC ID**

ETH\_SCHEDULER\_

PRIORITY

ENHANCED\_TRAFFIC\_SHAPER

<span id="page-164-4"></span>ETH\_SCHEDULER\_STRICT\_

[EthCtrlConfigSchedulerAlgorithm](#page-164-3) 1 [\[ECUC\\_Eth\\_00141\]](#page-164-6)

**Scheduler** d

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[EthCtrlConfigScheduler](#page-165-0)

**SchedulerAlgorithm** d

**Multiplicity** 1

**Post-Build Variant Value** true

**SchedulerPredecessor** d

**Scope / Dependency** scope: local

**Value Configuration Class**

[Predecessor](#page-165-0)

c

**Range**

c

<span id="page-164-7"></span>**[ECUC\_Eth\_00053] Definition of EcucParamConfContainerDef EthCtrlConfig**

<span id="page-164-6"></span>**[ECUC\_Eth\_00141] Definition of EcucEnumerationParamDef EthCtrlConfig**

<span id="page-164-2"></span>1..\* Defines an ordered list of predecessors for this scheduler.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_Eth\_00054] Definition of EcucParamConfContainerDef EthCtrlConfig**

165 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-165-0"></span>**Container Name** EthCtrlConfigSchedulerPredecessor

**Parameter Name** EthCtrlConfigSchedulerPredecessorOrder **Parent Container** [EthCtrlConfigSchedulerPredecessor](#page-165-0)

**Parameter Name** EthCtrlConfigSchedulerPredecessorRef **Parent Container** [EthCtrlConfigSchedulerPredecessor](#page-165-0)

**Description** Choice reference to the scheduler predecessor.

**Description** Defines the order of the scheduler predecessors.

**Description** Defines an ordered list of predecessors for this scheduler.

**Parameter Name Multiplicity ECUC ID**

[EthCtrlConfigSchedulerPredecessorOrder](#page-165-2) 1 [\[ECUC\\_Eth\\_00055\]](#page-165-3) [EthCtrlConfigSchedulerPredecessorRef](#page-165-1) 1 [\[ECUC\\_Eth\\_00056\]](#page-165-4)

<span id="page-165-3"></span>**[ECUC\_Eth\_00055] Definition of EcucIntegerParamDef EthCtrlConfigScheduler**

<span id="page-165-4"></span>**[ECUC\_Eth\_00056] Definition of EcucChoiceReferenceDef EthCtrlConfigSched-**

**Type** Choice reference to [ [EthCtrlConfigEgressFifo,](#page-148-1) [EthCtrlConfigEgressQueue,](#page-151-1) [EthCtrl](#page-164-2) [ConfigScheduler,](#page-164-2) [EthCtrlConfigShaper](#page-166-1) ]

**Link time** –

**Post-build time** –

166 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-165-1"></span>**Pre-compile time** X All Variants

<span id="page-165-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** [EthCtrlConfigScheduler](#page-164-2)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**PredecessorOrder** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**ulerPredecessorRef** d

**Value Configuration Class**

**Multiplicity** 1

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

c

c

c

<span id="page-166-0"></span>**10.2.6.9 EthCtrlConfigShaper**

**Container Name** EthCtrlConfigShaper **Parent Container** [EthCtrlConfigEgress](#page-146-1)

**Description** Represents a Shaper an the egress side.

**Parameter Name** EthCtrlConfigShaperIdleSlope

**Parent Container** [EthCtrlConfigShaper](#page-166-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-166-1"></span>**Tags:** atp.Status=obsolete

[EthCtrlConfigShaperIdleSlope](#page-166-2) 0..1 [\[ECUC\\_Eth\\_00058\]](#page-166-3) [EthCtrlConfigShaperMaxCredit](#page-167-0) 1 [\[ECUC\\_Eth\\_00069\]](#page-167-1) [EthCtrlConfigShaperMinCredit](#page-167-2) 1 [\[ECUC\\_Eth\\_00070\]](#page-167-3) [EthCtrlConfigShaperPredecessorFifoRef](#page-168-2) 1 [\[ECUC\\_Eth\\_00059\]](#page-168-3)

**Description** Defines the increase of credit in bits per second for the AVB shaper. **Tags:** atp.Status=obsolete

<span id="page-166-3"></span>**[ECUC\_Eth\_00058] Definition of EcucIntegerParamDef EthCtrlConfigShaperIdle**

<span id="page-166-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

167 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Parameter Name Multiplicity ECUC ID**

**Shaper**

d

c

d

c

**Slope**

*Status:* OBSOLETE

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* OBSOLETE

**[ECUC\_Eth\_00057] Definition of EcucParamConfContainerDef EthCtrlConfig**

<span id="page-167-1"></span>**[ECUC\_Eth\_00069] Definition of EcucIntegerParamDef EthCtrlConfigShaperMax**

<span id="page-167-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

168 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-167-3"></span>**[ECUC\_Eth\_00070] Definition of EcucIntegerParamDef EthCtrlConfigShaperMin**

**Description** Minimum amount of credits in bytes that can be accumulated for a queue.

<span id="page-167-2"></span>**Tags:** atp.Status=obsolete

**Description** Maximum amount of credits that can be accumulated for a queue. **Tags:** atp.Status=obsolete

**Credit**

d

c

d

c

**Credit**

*Status:* OBSOLETE

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthCtrlConfigShaperMinCredit

**Parent Container** [EthCtrlConfigShaper](#page-166-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Value Configuration Class**

*Status:* OBSOLETE

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** EthCtrlConfigShaperMaxCredit

**Parent Container** [EthCtrlConfigShaper](#page-166-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

<span id="page-168-3"></span>**[ECUC\_Eth\_00059] Definition of EcucReferenceDef EthCtrlConfigShaperPrede-**

<span id="page-168-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**[ECUC\_Eth\_00040] Definition of EcucParamConfContainerDef EthCtrlConfig**

<span id="page-168-1"></span>**Tags:** atp.Status=obsolete

**Tags:** atp.Status=draft

5

169 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Parameter Name** EthCtrlConfigShaperPredecessorFifoRef

**Type** Reference to [EthCtrlConfigEgressFifo](#page-148-1)

**Description** Reference to the fifo which is the predecessor for this shaper. **Tags:** atp.Status=obsolete

**Description** Configuration of one Ethernet controler ingress behavior.

[EthCtrlConfigIngressFifo](#page-172-1) 0..\* Represents a Fifo at the ingress side.

[EthCtrlConfigIngressQueue](#page-175-1) 0..\* Represents a queue at the ingress side.

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [EthCtrlConfigShaper](#page-166-1)

**cessorFifoRef**

d

c

**Ingress** d

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

*Status:* OBSOLETE

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-168-0"></span>**10.2.7 EthCtrlConfigIngress**

**Container Name** EthCtrlConfigIngress **Parent Container** [EthCtrlConfig](#page-128-0)

**Value Configuration Class**

4

**[ECUC\_Eth\_00132] Definition of EcucParamConfContainerDef EthCtrlConfig**

**Description** Defines the sorting priority of Ethernet frame attributes (priority, MacDstAddr, VlanId).

**Pre-compile time** X All Variants

CtrlConfigIngressQueueSortingType.

**Link time** –

**Post-build time** –

170 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

0..1 Defines the sorting priority of Ethernet frame attributes (priority,

<span id="page-169-0"></span>If an Ethernet frame is received and several ingress queues of the same EthCtrl have different EthCtrlConfigIngressQueueSortingTypes configured, then the Ethernet frames shall be sorted regarding the EthCtrlConfigIngressQueueSortingType set to the highest

If no matching queue was found, proceed in decending order with the next sorting Eth

If Ethernet frame could not be sorted in any ingress queue, then drop this Ethernet

If an Ethernet frame is received and several ingress queues of the same EthCtrl have different EthCtrlConfigIngressQueue SortingTypes configured, then the Ethernet frames shall be sorted regarding the EthCtrlConfigIngressQueueSortingType set

If no matching queue was found, proceed in decending order with the next sorting EthCtrlConfigIngressQueueSortingType. If Ethernet frame could not be sorted in any ingress queue, then

MacDstAddr, VlanId).

to the highest priority.

drop this Ethernet frame. **Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

**Container Name** EthCtrlConfigIngressQueueSortingPriority

priority.

frame.

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[SortingPriorityEtherTypeAssignment](#page-170-0) 1 [\[ECUC\\_Eth\\_00124\]](#page-170-1) [SortingPriorityMacDestinationAssignment](#page-170-2) 1 [\[ECUC\\_Eth\\_00123\]](#page-170-3) [SortingPriorityVlanIdAssignment](#page-171-0) 1 [\[ECUC\\_Eth\\_00122\]](#page-171-1) [SortingPriorityVlanPriorityAssignment](#page-171-2) 1 [\[ECUC\\_Eth\\_00121\]](#page-171-3)

**Parent Container** [EthCtrlConfigIngress](#page-168-1)

**Included Containers**

[Priority](#page-169-0)

c

d

[EthCtrlConfigIngressQueueSorting](#page-169-0)

**IngressQueueSortingPriority**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

<span id="page-170-1"></span>**[ECUC\_Eth\_00124] Definition of EcucIntegerParamDef SortingPriorityEtherType**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-170-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

171 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-170-3"></span>**[ECUC\_Eth\_00123] Definition of EcucIntegerParamDef SortingPriorityMacDesti-**

c

d

c

d

c

**Assignment**

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**nationAssignment**

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 3 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

*Status:* DRAFT

**Range** 0 .. 3 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

**Parameter Name** SortingPriorityEtherTypeAssignment **Parent Container** [EthCtrlConfigIngressQueueSortingPriority](#page-169-0)

**Parameter Name** SortingPriorityMacDestinationAssignment **Parent Container** [EthCtrlConfigIngressQueueSortingPriority](#page-169-0)

**Description** Defines the sorting priority for MAC destination assignment. 0 has the highest priority. **Tags:** atp.Status=draft

**Description** Defines the sorting priority for EtherType assignment.

<span id="page-170-0"></span>0 has the highest priority. **Tags:** atp.Status=draft

<span id="page-171-1"></span>**[ECUC\_Eth\_00122] Definition of EcucIntegerParamDef SortingPriorityVlanIdAs-**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-171-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

172 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-171-3"></span>**[ECUC\_Eth\_00121] Definition of EcucIntegerParamDef SortingPriorityVlanPrior-**

**signment**

d

c

d

c

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**ityAssignment** *Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 3 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

**Range** 0 .. 3 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** SortingPriorityVlanIdAssignment

**Type** EcucIntegerParamDef

**Parent Container** [EthCtrlConfigIngressQueueSortingPriority](#page-169-0)

**Parameter Name** SortingPriorityVlanPriorityAssignment **Parent Container** [EthCtrlConfigIngressQueueSortingPriority](#page-169-0)

**Description** Defines the sorting priority for VLAN priority assignment. 0 has the highest priority. **Tags:** atp.Status=draft

**Description** Defines the sorting priority for VLAN ID assignment.

<span id="page-171-0"></span>0 has the highest priority. **Tags:** atp.Status=draft

<span id="page-172-0"></span>**10.2.7.1 EthCtrlConfigIngressFifo - OBSOLETE**

**Container Name** EthCtrlConfigIngressFifo **Parent Container** [EthCtrlConfigIngress](#page-168-1)

**Description** Represents a Fifo at the ingress side.

**Parameter Name** EthCtrlConfigIngressFifoBufLenByte

**Parent Container** [EthCtrlConfigIngressFifo](#page-172-1) **Description** Length of Fifo elements in bytes.

**Type** EcucIntegerParamDef

<span id="page-172-1"></span>**Tags:** atp.Status=obsolete

**Parameter Name Multiplicity ECUC ID**

[EthCtrlConfigIngressFifoBufLenByte](#page-172-2) 1 [\[ECUC\\_Eth\\_00045\]](#page-172-3) [EthCtrlConfigIngressFifoBufTotal](#page-173-0) 1 [\[ECUC\\_Eth\\_00044\]](#page-173-1) [EthCtrlConfigIngressFifoIdx](#page-173-2) 1 [\[ECUC\\_Eth\\_00043\]](#page-173-3) [EthCtrlConfigIngressFifoPriorityAssignment](#page-174-0) 0..\* [\[ECUC\\_Eth\\_00042\]](#page-174-1)

<span id="page-172-2"></span>**Tags:** atp.Status=obsolete

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

173 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Link time** X VARIANT-LINK-TIME

<span id="page-172-3"></span>**[ECUC\_Eth\_00045] Definition of EcucIntegerParamDef EthCtrlConfigIngressFifo**

**IngressFifo**

d

*Status:* OBSOLETE

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* OBSOLETE

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Range** 0 .. 65535

**BufLenByte**

c

d

**[ECUC\_Eth\_00041] Definition of EcucParamConfContainerDef EthCtrlConfig**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

<span id="page-173-1"></span>**[ECUC\_Eth\_00044] Definition of EcucIntegerParamDef EthCtrlConfigIngressFifo**

<span id="page-173-0"></span>**Tags:** atp.Status=obsolete

<span id="page-173-2"></span>**Tags:** atp.Status=obsolete

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Scope / Dependency** scope: local

**Parameter Name** EthCtrlConfigIngressFifoBufTotal

**Parent Container** [EthCtrlConfigIngressFifo](#page-172-1) **Description** Fifo buffer count.

**Type** EcucIntegerParamDef

c

d

c

**Idx**

d

**BufTotal**

*Status:* OBSOLETE

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

*Status:* OBSOLETE

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** EthCtrlConfigIngressFifoIdx **Parent Container** [EthCtrlConfigIngressFifo](#page-172-1) **Description** Ingress Fifo index.

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

174 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-173-3"></span>**[ECUC\_Eth\_00043] Definition of EcucIntegerParamDef EthCtrlConfigIngressFifo**

EthCtrlConfigIngressFifoPriorityAssignment: EcucIntegerParamDef

EthCtrlConfigIngressFifoBufLenByte: EcucIntegerParamDef

EthCtrlConfigIngressFifoBufTotal: EcucIntegerParamDef

EthCtrlConfigIngressFifoIdx: EcucIntegerParamDef

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65535

min = 0 max = 65535

min = 0 max = 255 withAuto = true symbolicNameValue = true

+parameter

+parameter

+parameter

**Figure 10.7: Overview EthCtrlConfigIngress configuration - OBSOLETE**

175 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

+parameter

4

<span id="page-174-1"></span>**[ECUC\_Eth\_00042] Definition of EcucIntegerParamDef EthCtrlConfigIngressFifo**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

withAuto = true

**Parameter Name** EthCtrlConfigIngressFifoPriorityAssignment

<span id="page-174-0"></span>**Tags:** atp.Status=obsolete

EthCtrlConfigIngressFifo: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

**Description** Message ingress prority assignment.

**Parent Container** [EthCtrlConfigIngressFifo](#page-172-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..\*

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

+subContainer

**Multiplicity Configuration Class**

**Value Configuration Class**

EthCtrlConfigIngress: EcucParamConfContainerDef

**Scope / Dependency** scope: local

**PriorityAssignment** *Status:* OBSOLETE

c

d

c

<span id="page-175-0"></span>**10.2.7.2 EthCtrlConfigIngressQueue - DRAFT**

**Container Name** EthCtrlConfigIngressQueue **Parent Container** [EthCtrlConfigIngress](#page-168-1)

**Description** Represents a queue at the ingress side.

<span id="page-175-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[EthCtrlConfigIngressQueueBufLenByte](#page-176-0) 1 [\[ECUC\\_Eth\\_00099\]](#page-176-1) [EthCtrlConfigIngressQueueBufTotal](#page-176-2) 1 [\[ECUC\\_Eth\\_00098\]](#page-176-3) [EthCtrlConfigIngressQueueHandlerFunction](#page-177-0) 0..1 [\[ECUC\\_Eth\\_00134\]](#page-177-1) [EthCtrlConfigIngressQueueIdx](#page-177-2) 1 [\[ECUC\\_Eth\\_00096\]](#page-177-3) [EthCtrlConfigIngressQueueOverwriteEnabled](#page-178-0) 1 [\[ECUC\\_Eth\\_00133\]](#page-178-2) [EthCtrlEnableIngressQueueInterrupt](#page-178-1) 1 [\[ECUC\\_Eth\\_00129\]](#page-178-3)

[gressQueueInterrupt](#page-178-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[Type](#page-179-0)

c

[EthCtrlConfigIngressQueueSorting](#page-179-0)

**IngressQueue** *Status:* DRAFT

d

The following parameter are introduced in [EthCtrlConfigIngressQueue](#page-175-1) [EthCtrlConfigIngressQueueOverwriteEnabled](#page-178-0) [EthCtrlEnableIn-](#page-178-1)

**[ECUC\_Eth\_00095] Definition of EcucParamConfContainerDef EthCtrlConfig**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

0..1 Defines one out of 4 possible sorting criteria for this ingress

queue.

176 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Tags:** atp.Status=draft

<span id="page-176-1"></span>**[ECUC\_Eth\_00099] Definition of EcucIntegerParamDef EthCtrlConfigIngress**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

177 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-176-3"></span>**[ECUC\_Eth\_00098] Definition of EcucIntegerParamDef EthCtrlConfigIngress**

**Parameter Name** EthCtrlConfigIngressQueueBufLenByte

**Parameter Name** EthCtrlConfigIngressQueueBufTotal

**Description** Defines the count of queue elements for one queue.

<span id="page-176-2"></span>**Tags:** atp.Status=draft

**Parent Container** [EthCtrlConfigIngressQueue](#page-175-1)

**Type** EcucIntegerParamDef

**Description** Defines the length of one queue element in bytes.

<span id="page-176-0"></span>**Tags:** atp.Status=draft

**Parent Container** [EthCtrlConfigIngressQueue](#page-175-1)

**Type** EcucIntegerParamDef

**QueueBufLenByte**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Value Configuration Class**

**QueueBufTotal** *Status:* DRAFT

**Range** 0 .. 65535

**Scope / Dependency** scope: local

*Status:* DRAFT

d

c

d

c

<span id="page-177-1"></span>**[ECUC\_Eth\_00134] Definition of EcucFunctionNameDef EthCtrlConfigIngress**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-177-3"></span>**[ECUC\_Eth\_00096] Definition of EcucIntegerParamDef EthCtrlConfigIngress**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

178 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Parameter Name** EthCtrlConfigIngressQueueHandlerFunction

**Description** Specifies ingress queue handler function.

<span id="page-177-0"></span>**Tags:** atp.Status=draft

**Parent Container** [EthCtrlConfigIngressQueue](#page-175-1)

**Type** EcucFunctionNameDef

**QueueHandlerFunction**

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** EthCtrlConfigIngressQueueIdx **Parent Container** [EthCtrlConfigIngressQueue](#page-175-1) **Description** Defines the queue index.

<span id="page-177-2"></span>**Tags:** atp.Status=draft

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Value Configuration Class**

*Status:* DRAFT

d

c

d

c

**QueueIdx**

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-178-2"></span>**[ECUC\_Eth\_00133] Definition of EcucBooleanParamDef EthCtrlConfigIngress**

**Description** Defines the handling if all ingress queue elements are occupied and the Ethernet

queue element enabled. **Tags:** atp.Status=draft

<span id="page-178-0"></span>controller needs to enqueue a further Ethernet frame.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-178-3"></span>**[ECUC\_Eth\_00129] Definition of EcucBooleanParamDef EthCtrlEnableIngress**

FALSE: Overwrite of the eldest available (i.e. not locked by a reception process) ingress queue element disabled. Enqueueing of further Ethernet frames is rejected. TRUE: Overwrite of the eldest available (i.e. not locked by an repetion process) ingress

<span id="page-178-1"></span>Please note: This would enable an interrupt for this specific ingress queue upon reception of an Ethernet frame. Some ingress queue may be handled interrupt mode and some in polling mode. Therefore the global parameter EthCtrlEnableRxInterrupt, where all ingress queues are handled in interrupt mode, need to be set to FALSE.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

179 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Parameter Name** EthCtrlConfigIngressQueueOverwriteEnabled

**Parent Container** [EthCtrlConfigIngressQueue](#page-175-1)

**Type** EcucBooleanParamDef

**Parameter Name** EthCtrlEnableIngressQueueInterrupt

**Description** Enables / Disables receive interrupt of this specific queue.

**Tags:** atp.Status=draft

**Parent Container** [EthCtrlConfigIngressQueue](#page-175-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**QueueOverwriteEnabled**

**Multiplicity** 1

**Value Configuration Class**

**QueueInterrupt** *Status:* DRAFT

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

*Status:* DRAFT

d

c

d

4

**[ECUC\_Eth\_00131] Definition of EcucParamConfContainerDef EthCtrlConfig**

<span id="page-179-0"></span>**Pre-compile time** X All Variants

EnableRxInterrupt has to be set to FALSE.

dependency: If EthCtrlEnableIngressQueueInterrupt is set to TRUE, then EthCtrl

**Scope / Dependency** scope: local

**Container Name** EthCtrlConfigIngressQueueSortingType

**Description** Defines one out of 4 possible sorting criteria for this ingress queue. **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** EthCtrlIngressQueueSortingEtherTypeAssignment

**Tags:** atp.Status=draft

**Parent Container** [EthCtrlConfigIngressQueueSortingType](#page-179-0)

[EthCtrlIngressQueueSortingEtherTypeAssignment](#page-179-1) 0..1 [\[ECUC\\_Eth\\_00128\]](#page-179-2) [EthCtrlIngressQueueSortingMacDestinationAssignment](#page-180-0) 0..1 [\[ECUC\\_Eth\\_00127\]](#page-180-1) [EthCtrlIngressQueueSortingVlanIdAssignment](#page-181-0) 0..1 [\[ECUC\\_Eth\\_00126\]](#page-181-2) [EthCtrlIngressQueueSortingVlanPriorityAssignment](#page-181-1) 0..8 [\[ECUC\\_Eth\\_00125\]](#page-181-3)

**Link time** –

**Post-build time** –

<span id="page-179-2"></span>**[ECUC\_Eth\_00128] Definition of EcucIntegerParamDef EthCtrlIngressQueue**

**Description** Defines that the EtherType shall be used to assign frames to this ingress queue.

<span id="page-179-1"></span>5

180 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Parent Container** [EthCtrlConfigIngressQueue](#page-175-1)

**IngressQueueSortingType**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**SortingEtherTypeAssignment**

**Multiplicity** 0..1

**Type** EcucIntegerParamDef

c

d

*Status:* DRAFT

c

d

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Parameter Name** EthCtrlIngressQueueSortingMacDestinationAssignment

<span id="page-180-0"></span>ingress queue. **Tags:** atp.Status=draft

**Parent Container** [EthCtrlConfigIngressQueueSortingType](#page-179-0)

<span id="page-180-1"></span>**[ECUC\_Eth\_00127] Definition of EcucStringParamDef EthCtrlIngressQueueSort-**

**Description** Defines that the Destination MAC Address shall be used to assign frames to this

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

181 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**ingMacDestinationAssignment**

**Multiplicity** 0..1

**Default value** – **Length** 17-17

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucStringParamDef

**Regular Expression** ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

c

d

c

<span id="page-181-2"></span>**[ECUC\_Eth\_00126] Definition of EcucIntegerParamDef EthCtrlIngressQueue**

**Description** Defines that the VLAN ID shall be used to assign frames to this ingress queue.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Parameter Name** EthCtrlIngressQueueSortingVlanPriorityAssignment

<span id="page-181-1"></span>**Tags:** atp.Status=draft

**Parent Container** [EthCtrlConfigIngressQueueSortingType](#page-179-0)

<span id="page-181-3"></span>**[ECUC\_Eth\_00125] Definition of EcucIntegerParamDef EthCtrlIngressQueue**

**Description** Defines that the VLAN priority shall be used to assign frames to this ingress queue.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

182 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** EthCtrlIngressQueueSortingVlanIdAssignment **Parent Container** [EthCtrlConfigIngressQueueSortingType](#page-179-0)

<span id="page-181-0"></span>**Tags:** atp.Status=draft

**SortingVlanIdAssignment**

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SortingVlanPriorityAssignment**

**Multiplicity** 0..8

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucIntegerParamDef

**Type** EcucIntegerParamDef

*Status:* DRAFT

d

c

d

4

183 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Scope / Dependency** scope: local

c

EthCtrlIngressQueueSortingVlanPriorityAssignment: EcucIntegerParamDef

EthCtrlIngressQueueSortingEtherTypeAssignment: EcucIntegerParamDef

EthCtrlIngressQueueSortingVlanIdAssignment: EcucIntegerParamDef

regularExpression = ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

EthCtrlIngressQueueSortingMacDestinationAssignment: EcucStringParamDef

> min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 8

> min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

> min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

minLength = 17 maxLength = 17 lowerMultiplicity = 0 upperMultiplicity = 1

EthCtrlConfigIngressQueueIdx: EcucIntegerParamDef

EthCtrlConfigIngressQueueBufLenByte: EcucIntegerParamDef

EthCtrlEnableIngressQueueInterrupt: EcucBooleanParamDef EthCtrlConfigIngressQueueOverwriteEnabled: EcucBooleanParamDef

EthCtrlConfigIngressQueueHandlerFunction: EcucFunctionNameDef

EthCtrlConfigIngressQueueBufTotal: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

min = 0 max = 65535

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

defaultValue = false

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535

EthCtrlConfigIngress: EcucParamConfContainerDef

EthCtrlConfigIngressQueueSortingPriority: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

EthCtrlConfigIngressQueue: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthCtrlConfigIngressQueueSortingType: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

SortingPriorityMacDestinationAssignment: EcucIntegerParamDef

> SortingPriorityVlanIdAssignment: EcucIntegerParamDef

SortingPriorityVlanPriorityAssignment: EcucIntegerParamDef

SortingPriorityEtherTypeAssignment: EcucIntegerParamDef

**Figure 10.8: Overview EthCtrlConfigIngress configuration - DRAFT**

184 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

min = 0 max = 3

min = 0 max = 3

+parameter

+parameter

+parameter

+parameter

min = 0 max = 3

min = 0 max = 3

<span id="page-184-0"></span>**10.2.8 EthCtrlConfigSpiConfiguration**

**Container Name** EthCtrlConfigSpiConfiguration

**Parent Container** [EthCtrlConfig](#page-128-0)

**Post-Build Variant Multiplicity** false

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Configuration** *Status:* DRAFT

d

**[ECUC\_Eth\_00074] Definition of EcucParamConfContainerDef EthCtrlConfigSpi**

**Description** SPI Interface configuration of one Ethernet controller (MACPHY use). Configured only if EthCtrlEnableSpiInterface is set to TRUE.

[EthCtrlConfigSpiSequence](#page-192-2) 0..\* Container gives Ethernet controller driver information about one

container.

185 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Tags:** atp.Status=draft

SPI sequence. One SPI sequence used by Ethernet controller driver is in exclusive use for it. No other driver is allowed to access this sequence. Ethernet controller driver may use one sequence to access n Ethernet controller hardwares chips of the same type or n sequences are used to access one single Ethernet controller hardware chip. If a Ethernet controller hardware has no SPI interface, there is no instance of this

<span id="page-184-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[EthCtrlConfigSpiChunkPayloadSize](#page-185-0) 1 [\[ECUC\\_Eth\\_00079\]](#page-185-1) [EthCtrlConfigSpiCommRetries](#page-185-2) 1 [\[ECUC\\_Eth\\_00075\]](#page-185-3) [EthCtrlConfigSpiCommTimeout](#page-186-0) 1 [\[ECUC\\_Eth\\_00076\]](#page-186-1) [EthCtrlConfigSpiEnableControlDataProtection](#page-187-0) 1 [\[ECUC\\_Eth\\_00081\]](#page-187-1) [EthCtrlConfigSpiEnableRxCSAlign](#page-187-2) 1 [\[ECUC\\_Eth\\_00085\]](#page-187-3) [EthCtrlConfigSpiEnableRxCutThrough](#page-188-0) 0..1 [\[ECUC\\_Eth\\_00082\]](#page-188-1) [EthCtrlConfigSpiEnableRxZeroAlign](#page-188-2) 1 [\[ECUC\\_Eth\\_00084\]](#page-188-3) [EthCtrlConfigSpiEnableTransmitDataHdrSequence](#page-189-0) 0..1 [\[ECUC\\_Eth\\_00080\]](#page-189-1) [EthCtrlConfigSpiEnableTxChecksum](#page-190-0) 0..1 [\[ECUC\\_Eth\\_00086\]](#page-190-1) [EthCtrlConfigSpiEnableTxCutThrough](#page-190-2) 0..1 [\[ECUC\\_Eth\\_00089\]](#page-190-3) [EthCtrlConfigSpiSelectTimeStamp](#page-191-0) 0..1 [\[ECUC\\_Eth\\_00087\]](#page-191-1) [EthCtrlConfigSpiTransmitCreditThreshold](#page-192-0) 1 [\[ECUC\\_Eth\\_00083\]](#page-192-1)

<span id="page-185-1"></span>**[ECUC\_Eth\_00079] Definition of EcucIntegerParamDef EthCtrlConfigSpiChunk**

**Description** Configures the size of the payload chunks which will be transferred over the SPI

has to be a multiple of 8. **Tags:** atp.Status=draft

to TRUE.

**Parameter Name** EthCtrlConfigSpiCommRetries **Parent Container** [EthCtrlConfigSpiConfiguration](#page-184-1)

**Type** EcucIntegerParamDef

<span id="page-185-0"></span>interface. Note: The chunk is the basic element for data transaction over the SPI which can be a section of an Ethernet frame or management command. The configured value

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

<span id="page-185-2"></span>communication (applies both to timed out communication and to errors/NACK in the response data). If configured value is '0', no retry is allowed (communication is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

186 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-185-3"></span>**[ECUC\_Eth\_00075] Definition of EcucIntegerParamDef EthCtrlConfigSpiComm**

**Description** Indicates the maximum number of communication retries in case of a failed SPI

expected to succeed at first try).

**Tags:** atp.Status=draft

**PayloadSize**

d

c

d

**Retries**

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Range** 8 .. 64 **Default value** 64 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

**Parameter Name** EthCtrlConfigSpiChunkPayloadSize **Parent Container** [EthCtrlConfigSpiConfiguration](#page-184-1)

4

<span id="page-186-1"></span>**[ECUC\_Eth\_00076] Definition of EcucFloatParamDef EthCtrlConfigSpiComm**

**Description** Indicates the maximum time allowed to the Ethernet controller for replying (either

**Pre-compile time** –

187 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Tags:** atp.Status=draft

communication is executed at the best of the SPI HW capacity.

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set to TRUE. This parameter exists only if at least one SPI Sequence is referenced.

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set to TRUE. This parameter exists only if at least one SPI Sequence is referenced.

<span id="page-186-0"></span>positively or negatively) to a SPI command. Timeout is configured in seconds. Timeout value of '0' means that no specific timeout is to be used by Ethernet controller and the

**Scope / Dependency** scope: local

**Parameter Name** EthCtrlConfigSpiCommTimeout **Parent Container** [EthCtrlConfigSpiConfiguration](#page-184-1)

c

d

c

**Timeout**

*Status:* DRAFT

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. 0.1] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Type** EcucFloatParamDef

<span id="page-187-1"></span>**[ECUC\_Eth\_00081] Definition of EcucBooleanParamDef EthCtrlConfigSpiEnable**

**Description** Enables the control data protection. When set, all control data written to and read from

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-187-3"></span>**[ECUC\_Eth\_00085] Definition of EcucBooleanParamDef EthCtrlConfigSpiEnable**

**Description** Configures the CSn Align Receive frame. TRUE: all received Ethernet frames data

188 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

transaction when this bit is clear.

**Tags:** atp.Status=draft

to TRUE

<span id="page-187-0"></span>the MACPHY will be transferred with its complement for detection of bit errors as defined in OA TC6 [26]. FALSE: Control data read/write protection is disabled (unprotected). TRUE: Control data read/write rotection is enabled (protected).

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

<span id="page-187-2"></span>shall start at the beginning of the first receive data chunk payload following CSn assertion FALSE: received frames may begin within any receive data chunk of the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

**Parameter Name** EthCtrlConfigSpiEnableControlDataProtection

to TRUE

**Parameter Name** EthCtrlConfigSpiEnableRxCSAlign **Parent Container** [EthCtrlConfigSpiConfiguration](#page-184-1)

**Type** EcucBooleanParamDef

**Tags:** atp.Status=draft

**Parent Container** [EthCtrlConfigSpiConfiguration](#page-184-1)

**Type** EcucBooleanParamDef

**ControlDataProtection**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

*Status:* DRAFT

d

c

d

c

**RxCSAlign**

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-188-1"></span>**[ECUC\_Eth\_00082] Definition of EcucBooleanParamDef EthCtrlConfigSpiEnable**

**Description** When supported by the HW, enables the cut through mode of frame from the network

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-188-3"></span>**[ECUC\_Eth\_00084] Definition of EcucBooleanParamDef EthCtrlConfigSpiEnable**

**Description** Configures the zero-align receive frame. TRUE: all received Ethernet frames data shall

5

189 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Tags:** atp.Status=draft

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

<span id="page-188-2"></span>be aligned to start at the beginning of any receive data chunk payload. FALSE: Received frames may begin anywhere within the receive data chunk payload.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** EthCtrlConfigSpiEnableRxCutThrough

<span id="page-188-0"></span>to the SPI host. **Tags:** atp.Status=draft

to TRUE

**Parameter Name** EthCtrlConfigSpiEnableRxZeroAlign **Parent Container** [EthCtrlConfigSpiConfiguration](#page-184-1)

**Type** EcucBooleanParamDef

**Parent Container** [EthCtrlConfigSpiConfiguration](#page-184-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**RxCutThrough** *Status:* DRAFT

d

c

d

**RxZeroAlign**

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

4

<span id="page-189-1"></span>**[ECUC\_Eth\_00080] Definition of EcucBooleanParamDef EthCtrlConfigSpiEnable**

**Description** When supported by the HW, enables the transmit data sequence monitoring. FALSE:

sequence bit monitoring enabled.

**Tags:** atp.Status=draft

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

<span id="page-189-0"></span>transmit data header sequence bit monitoring disabled. TRUE: transmit data header

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

190 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

**Scope / Dependency** scope: local

**TransmitDataHdrSequence**

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

c

d

c

to TRUE

**Parameter Name** EthCtrlConfigSpiEnableTransmitDataHdrSequence

to TRUE

**Parent Container** [EthCtrlConfigSpiConfiguration](#page-184-1)

**Type** EcucBooleanParamDef

<span id="page-190-1"></span>**[ECUC\_Eth\_00086] Definition of EcucBooleanParamDef EthCtrlConfigSpiEnable**

**Description** When supported by the HW, enables the transmit frame check sequence validation.

• FALSE : validation deactivated.

• TRUE: the final 4 octets of all Ethernet frames received will be validated as an

Note: additionnally the MAC must be configured to expect the SPI host to pad frames to the minimum frame size and append the FCS to the frame. The MAC should also be configured to pass the FCS to the SPI host with the received FCS for validation.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-190-3"></span>**[ECUC\_Eth\_00089] Definition of EcucBooleanParamDef EthCtrlConfigSpiEnable**

**Description** When supported by the HW, enables the cut through mode of frame from SPI host to

5

191 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

**TxChecksum**

d

c

d

*Status:* DRAFT

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**TxCutThrough** *Status:* DRAFT

**Type** EcucBooleanParamDef

**Parameter Name** EthCtrlConfigSpiEnableTxChecksum **Parent Container** [EthCtrlConfigSpiConfiguration](#page-184-1)

<span id="page-190-0"></span>Ethernet FCS.

**Tags:** atp.Status=draft

to TRUE

**Parameter Name** EthCtrlConfigSpiEnableTxCutThrough

<span id="page-190-2"></span>the network.

**Tags:** atp.Status=draft

**Parent Container** [EthCtrlConfigSpiConfiguration](#page-184-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

4

<span id="page-191-1"></span>**[ECUC\_Eth\_00087] Definition of EcucBooleanParamDef EthCtrlConfigSpiSelect**

**Description** When timestamp supported by the HW, selects size and format of the timestamps. FALSE: 32-bits timestamps TRUE: 64-bit timestamps

> **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

> **Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

to TRUE AND EthGlobalTimeSupport is set to TRUE.

192 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

<span id="page-191-0"></span>**Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

to TRUE

**Parameter Name** EthCtrlConfigSpiSelectTimeStamp **Parent Container** [EthCtrlConfigSpiConfiguration](#page-184-1)

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

c

d

c

**TimeStamp**

*Status:* DRAFT

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

<span id="page-192-1"></span>**[ECUC\_Eth\_00083] Definition of EcucIntegerParamDef EthCtrlConfigSpiTransmit**

**Description** Configures the minimum of available transmit credit before the writing IRQn is

credits 2 = 8 credits 3 = 16 credits

**Tags:** atp.Status=draft

<span id="page-192-0"></span>asserted. As per OA TC6, this information is notified by the TXC field. 0 = 1 credit 1 = 4

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

<span id="page-192-2"></span>SPI sequence used by Ethernet controller driver is in exclusive use for it. No other driver is allowed to access this sequence. Ethernet controller driver may use one sequence to access n Ethernet controller hardwares chips of the same type or n sequences are used to access one single Ethernet controller hardware chip. If a Ethernet controller hardware has no SPI interface, there is no instance of this container.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_Eth\_00077] Definition of EcucParamConfContainerDef EthCtrlConfigSpi**

**Description** Container gives Ethernet controller driver information about one SPI sequence. One

193 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[EthCtrlConfigSpiAccessSynchronous](#page-193-0) 0..1 [\[ECUC\\_Eth\\_00078\]](#page-193-1) [EthCtrlConfigSpiSequenceName](#page-193-2) 0..\* [\[ECUC\\_Eth\\_00088\]](#page-193-3)

**Parameter Name** EthCtrlConfigSpiTransmitCreditThreshold

to TRUE.

**Parent Container** [EthCtrlConfigSpiConfiguration](#page-184-1)

**Type** EcucIntegerParamDef

**CreditThreshold** *Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 3 **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name** EthCtrlConfigSpiSequence **Parent Container** [EthCtrlConfigSpiConfiguration](#page-184-1)

d

c

d

c

**Sequence**

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

<span id="page-193-1"></span>**[ECUC\_Eth\_00078] Definition of EcucBooleanParamDef EthCtrlConfigSpiAccess**

<span id="page-193-0"></span>synchronous or asynchronous. true: SPI access is synchronous. false: SPI access is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-193-3"></span>**[ECUC\_Eth\_00088] Definition of EcucReferenceDef EthCtrlConfigSpiSequence**

<span id="page-193-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

194 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

**Description** This parameter is used to define whether the access to the Spi sequence is

**Parameter Name** EthCtrlConfigSpiAccessSynchronous

asynchronous. **Tags:** atp.Status=draft

to TRUE

**Parameter Name** EthCtrlConfigSpiSequenceName **Parent Container** [EthCtrlConfigSpiSequence](#page-192-2)

**Description** Reference to a Spi sequence configuration container. **Tags:** atp.Status=draft

**Type** Symbolic name reference to SpiSequence

**Parent Container** [EthCtrlConfigSpiSequence](#page-192-2)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Synchronous** *Status:* DRAFT

d

c

d

**Name**

*Status:* DRAFT

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**[ECUC\_Eth\_00016] Definition of EcucParamConfContainerDef EthDemEventPa-**

**Description** Container for the references to DemEventParameter elements which shall be invoked

vendor-specific error references.

[ETH\\_E\\_ACCESS](#page-194-2) 0..1 [\[ECUC\\_Eth\\_00017\]](#page-194-3) [ETH\\_E\\_ALIGNMENT](#page-195-0) 0..1 [\[ECUC\\_Eth\\_00026\]](#page-195-1) [ETH\\_E\\_CRC](#page-195-2) 0..1 [\[ECUC\\_Eth\\_00023\]](#page-195-3) [ETH\\_E\\_LATECOLLISION](#page-196-0) 0..1 [\[ECUC\\_Eth\\_00029\]](#page-196-1) [ETH\\_E\\_MULTIPLECOLLISION](#page-196-2) 0..1 [\[ECUC\\_Eth\\_00028\]](#page-196-3) [ETH\\_E\\_OVERSIZEFRAME](#page-197-0) 0..1 [\[ECUC\\_Eth\\_00025\]](#page-197-1) [ETH\\_E\\_RX\\_FRAMES\\_LOST](#page-197-2) 0..1 [\[ECUC\\_Eth\\_00021\]](#page-197-3) [ETH\\_E\\_SINGLECOLLISION](#page-198-1) 0..1 [\[ECUC\\_Eth\\_00027\]](#page-198-2) [ETH\\_E\\_UNDERSIZEFRAME](#page-198-3) 0..1 [\[ECUC\\_Eth\\_00024\]](#page-198-4)

<span id="page-194-3"></span>**[ECUC\_Eth\_00017] Definition of EcucReferenceDef ETH\_E\_ACCESS** d

<span id="page-194-2"></span>access failed" has occured.

**Type** Symbolic name reference to DemEventParameter

**Description** Reference to the DemEventParameter which shall be issued when the error "Controller

5

195 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Parameter Name Multiplicity ECUC ID**

dependency: This parameter is valid, if EthCtrlEnableSpiInterface is configured and set

<span id="page-194-1"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

**Scope / Dependency** scope: local

<span id="page-194-0"></span>**10.2.9 EthDemEventParameterRefs**

**Parent Container** [EthCtrlConfig](#page-128-0)

**Container Name** EthDemEventParameterRefs

c

**rameterRefs** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** ETH\_E\_ACCESS

**Multiplicity** 0..1

**Parent Container** [EthDemEventParameterRefs](#page-194-1)

c

to TRUE

4

<span id="page-195-1"></span>**[ECUC\_Eth\_00026] Definition of EcucReferenceDef ETH\_E\_ALIGNMENT** d

<span id="page-195-0"></span>Error" has occured.

<span id="page-195-3"></span>**[ECUC\_Eth\_00023] Definition of EcucReferenceDef ETH\_E\_CRC** d

<span id="page-195-2"></span>Failure" has occured.

**Type** Symbolic name reference to DemEventParameter

**Description** Reference to the DemEventParameter which shall be issued when the error "CRC

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

196 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Type** Symbolic name reference to DemEventParameter

**Description** Reference to the DemEventParameter which shall be issued when the error "Alignment

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** ETH\_E\_ALIGNMENT **Parent Container** [EthDemEventParameterRefs](#page-194-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** ETH\_E\_CRC

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Parent Container** [EthDemEventParameterRefs](#page-194-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

4

<span id="page-196-1"></span>**[ECUC\_Eth\_00029] Definition of EcucReferenceDef ETH\_E\_LATECOLLISION** d

**Description** Reference to the DemEventParameter which shall be issued when the error "Late

<span id="page-196-0"></span>Collisions" has occured.

**Type** Symbolic name reference to DemEventParameter

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** ETH\_E\_MULTIPLECOLLISION **Parent Container** [EthDemEventParameterRefs](#page-194-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** ETH\_E\_LATECOLLISION **Parent Container** [EthDemEventParameterRefs](#page-194-1)

c

c

c

**SION** d

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-196-3"></span>**[ECUC\_Eth\_00028] Definition of EcucReferenceDef ETH\_E\_MULTIPLECOLLI-**

**Description** Reference to the DemEventParameter which shall be issued when the error "Multiple

197 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-196-2"></span>Collisions" has occured.

**Type** Symbolic name reference to DemEventParameter

<span id="page-197-1"></span>**[ECUC\_Eth\_00025] Definition of EcucReferenceDef ETH\_E\_OVERSIZEFRAME** d

**Description** Reference to the DemEventParameter which shall be issued when the error "Oversized

<span id="page-197-3"></span>**[ECUC\_Eth\_00021] Definition of EcucReferenceDef ETH\_E\_RX\_FRAMES\_LOST**

**Description** Reference to the DemEventParameter which shall be issued when the error "receive

198 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-197-2"></span>frames lost" has occured.

**Type** Symbolic name reference to DemEventParameter

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-197-0"></span>Frame" has occured.

**Type** Symbolic name reference to DemEventParameter

**Parameter Name** ETH\_E\_OVERSIZEFRAME **Parent Container** [EthDemEventParameterRefs](#page-194-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** ETH\_E\_RX\_FRAMES\_LOST **Parent Container** [EthDemEventParameterRefs](#page-194-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

<span id="page-198-2"></span>**[ECUC\_Eth\_00027] Definition of EcucReferenceDef ETH\_E\_SINGLECOLLISION**

**Description** Reference to the DemEventParameter which shall be issued when the error "Single

<span id="page-198-4"></span>**[ECUC\_Eth\_00024] Definition of EcucReferenceDef ETH\_E\_UNDERSIZEFRAME**

**Description** Reference to the DemEventParameter which shall be issued when the error "Undersized Frame" has occured.

<span id="page-198-5"></span>**[ECUC\_Eth\_00001] Definition of EcucParamConfContainerDef EthGeneral** d

199 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-198-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-198-1"></span>Collisions" has occured.

**Type** Symbolic name reference to DemEventParameter

**Parameter Name** ETH\_E\_SINGLECOLLISION **Parent Container** [EthDemEventParameterRefs](#page-194-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-198-0"></span>**10.2.10 EthGeneral**

**Parameter Name** ETH\_E\_UNDERSIZEFRAME **Parent Container** [EthDemEventParameterRefs](#page-194-1)

**Type** Symbolic name reference to DemEventParameter

**Multiplicity Configuration Class**

**Value Configuration Class**

d

c

d

c

<span id="page-199-1"></span>**Container Name** EthGeneral **Parent Container** [Eth](#page-127-4)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

**Description** General configuration of Ethernet Driver module

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** EthDevErrorDetect **Parent Container** [EthGeneral](#page-199-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name Multiplicity ECUC ID**

[EthDevErrorDetect](#page-199-0) 1 [\[ECUC\\_Eth\\_00003\]](#page-199-2) [EthGetCounterValuesApi](#page-200-2) 1 [\[ECUC\\_Eth\\_00035\]](#page-200-0) [EthGetRxStatsApi](#page-200-3) 1 [\[ECUC\\_Eth\\_00072\]](#page-200-4) [EthGetTxErrorCounterValuesApi](#page-200-5) 1 [\[ECUC\\_Eth\\_00061\]](#page-200-1) [EthGetTxStatsApi](#page-201-3) 1 [\[ECUC\\_Eth\\_00060\]](#page-201-1) [EthGlobalTimeSupport](#page-201-0) 1 [\[ECUC\\_Eth\\_00037\]](#page-201-2) [EthIndex](#page-201-4) 1 [\[ECUC\\_Eth\\_00018\]](#page-201-5) [EthMainFunctionPeriod](#page-202-1) 1 [\[ECUC\\_Eth\\_00022\]](#page-202-2) [EthPhcSupport](#page-202-0) 1 [\[ECUC\\_Eth\\_00107\]](#page-202-3) [EthVersionInfoApi](#page-203-0) 1 [\[ECUC\\_Eth\\_00004\]](#page-203-1) [EthEcucPartitionRef](#page-203-2) 0..\* [\[ECUC\\_Eth\\_00064\]](#page-203-3)

[EthCtrlOffloading](#page-205-1) 1 Configuration of hardware offloading features.

**Description** Switches the development error detection and notification on or off.

<span id="page-199-2"></span>**[ECUC\_Eth\_00003] Definition of EcucBooleanParamDef EthDevErrorDetect** d

<span id="page-199-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

200 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Pre-compile time** X All Variants

<span id="page-200-0"></span>**[ECUC\_Eth\_00035] Definition of EcucBooleanParamDef EthGetCounterValues**

<span id="page-200-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

<span id="page-200-3"></span>**Post-build time** –

<span id="page-200-4"></span>**[ECUC\_Eth\_00072] Definition of EcucBooleanParamDef EthGetRxStatsApi** d

**Link time** –

**Post-build time** –

<span id="page-200-1"></span>**[ECUC\_Eth\_00061] Definition of EcucBooleanParamDef EthGetTxErrorCounter**

<span id="page-200-5"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

201 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Api** d

c

c

c

**ValuesApi** d

**Parameter Name** EthGetCounterValuesApi

**Type** EcucBooleanParamDef

**Description** Enables / Disables Eth\_GetCounterValues API.

**Parent Container** [EthGeneral](#page-199-1)

**Scope / Dependency** scope: local

**Parameter Name** EthGetRxStatsApi **Parent Container** [EthGeneral](#page-199-1)

**Type** EcucBooleanParamDef

**Parameter Name** EthGetTxErrorCounterValuesApi

**Type** EcucBooleanParamDef

**Description** Enables/Disables Eth\_GetTxErrorCounterValues API.

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthGeneral](#page-199-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Description** Enables/Disables Eth\_GetRxStats API.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

<span id="page-201-1"></span>**[ECUC\_Eth\_00060] Definition of EcucBooleanParamDef EthGetTxStatsApi** d

**Link time** –

**Post-build time** –

**Description** Enables/Disables the GlobalTime APIs used amongst others by Global Time Synchronization over Ethernet.

**Link time** –

**Post-build time** –

**Description** Specifies the InstanceId of this module instance. If only one instance is present it shall

**Link time** –

**Post-build time** –

5

202 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Pre-compile time** X All Variants

<span id="page-201-5"></span>**[ECUC\_Eth\_00018] Definition of EcucIntegerParamDef EthIndex** d

<span id="page-201-4"></span>have the Id 0.

<span id="page-201-2"></span>**[ECUC\_Eth\_00037] Definition of EcucBooleanParamDef EthGlobalTimeSupport**

<span id="page-201-0"></span>**Pre-compile time** X All Variants

<span id="page-201-3"></span>**Pre-compile time** X All Variants

**Parameter Name** EthGetTxStatsApi **Parent Container** [EthGeneral](#page-199-1)

**Type** EcucBooleanParamDef

**Parameter Name** EthGlobalTimeSupport

**Type** EcucBooleanParamDef

**Parent Container** [EthGeneral](#page-199-1)

**Scope / Dependency** scope: local

**Parameter Name** EthIndex **Parent Container** [EthGeneral](#page-199-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

c

d

c

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Description** Enables/Disables Eth\_GetTxStats API.

4

<span id="page-202-2"></span>**[ECUC\_Eth\_00022] Definition of EcucFloatParamDef EthMainFunctionPeriod** d

**Description** Specifies the period of main function Eth\_MainFunction in seconds. Ethernet driver

**Link time** –

**Post-build time** –

<span id="page-202-3"></span>**[ECUC\_Eth\_00107] Definition of EcucBooleanParamDef EthPhcSupport**

<span id="page-202-1"></span>does not require this information but the BSW scheduler.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

203 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Scope / Dependency** scope: local

**Parent Container** [EthGeneral](#page-199-1)

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthPhcSupport **Parent Container** [EthGeneral](#page-199-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Description** Enables/Disables the PTP HW Clock (PHC).

<span id="page-202-0"></span>**Tags:** atp.Status=draft

**Multiplicity** 1

**Value Configuration Class**

*Status:* DRAFT

**Parameter Name** EthMainFunctionPeriod

**Type** EcucFloatParamDef

c

c

d

c

<span id="page-203-1"></span>**[ECUC\_Eth\_00004] Definition of EcucBooleanParamDef EthVersionInfoApi** d

**Link time** –

**Post-build time** –

<span id="page-203-3"></span>**[ECUC\_Eth\_00064] Definition of EcucReferenceDef EthEcucPartitionRef** d

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

204 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-203-2"></span>available in this partition.

**Description** Maps the Ethernet driver to zero or multiple ECUC partitions to make the modules API

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-203-0"></span>**Pre-compile time** X All Variants

**Parameter Name** EthVersionInfoApi **Parent Container** [EthGeneral](#page-199-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthEcucPartitionRef **Parent Container** [EthGeneral](#page-199-1)

**Type** Reference to EcucPartition

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Enables / Disables version info API

EcucBooleanParamDef

EthPhcSupport: EcucBooleanParamDef

EthGetCounterValuesApi: EcucBooleanParamDef

EthGlobalTimeSupport: EcucBooleanParamDef

EthCtrlEnableOffloadChecksumIPv4: EcucBooleanParamDef

EthGetTxErrorCounterValuesApi: EcucBooleanParamDef defaultValue = false

EthCtrlEnableOffloadChecksumICMP: EcucBooleanParamDef

EthCtrlEnableOffloadChecksumTCP: EcucBooleanParamDef

EthCtrlEnableOffloadChecksumUDP: EcucBooleanParamDef

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

Eth: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

EthGeneral: EcucParamConfContainerDef

+container

EthDevErrorDetect: EcucBooleanParamDef

EcucIntegerParamDef

EthMainFunctionPeriod: EcucFloatParamDef

min = 0 max = 255

min = 0 max = INF

+parameter

+parameter

+reference

+subContainer

+parameter

+parameter

+parameter

+module

EthCtrlOffloading: EcucParamConfContainerDef

> EthEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.9: Overview Eth general configuration**

205 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

EthGetTxStatsApi: EcucBooleanParamDef defaultValue = false

EthGetRxStatsApi: EcucBooleanParamDef defaultValue = false

defaultValue = false EthVersionInfoApi:

AUTOSARParameterDefinition: EcucDefinitionCollection

defaultValue = false EthIndex:

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+destination

+parameter

+parameter

+parameter

<span id="page-205-0"></span>**10.2.10.1 EthCtrlOffloading**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**ChecksumICMP** d

<span id="page-205-1"></span>**Container Name** EthCtrlOffloading **Parent Container** [EthGeneral](#page-199-1)

**Description** Configuration of hardware offloading features.

**Parameter Name** EthCtrlEnableOffloadChecksumICMP

**Parameter Name** EthCtrlEnableOffloadChecksumIPv4

**Description** Enables / Disables hardware offloading for IPv4 checksums.

**Description** Enables / Disables hardware offloading for ICMP checksums.

**Parent Container** [EthCtrlOffloading](#page-205-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthCtrlOffloading](#page-205-1)

**Multiplicity** 1

**Value Configuration Class**

**ChecksumIPv4** d

**Parameter Name Multiplicity ECUC ID**

[EthCtrlEnableOffloadChecksumICMP](#page-205-2) 1 [\[ECUC\\_Eth\\_00032\]](#page-205-3) [EthCtrlEnableOffloadChecksumIPv4](#page-205-4) 1 [\[ECUC\\_Eth\\_00031\]](#page-205-5) [EthCtrlEnableOffloadChecksumTCP](#page-206-0) 1 [\[ECUC\\_Eth\\_00033\]](#page-206-1) [EthCtrlEnableOffloadChecksumUDP](#page-206-2) 1 [\[ECUC\\_Eth\\_00034\]](#page-206-3)

d

c

c

**[ECUC\_Eth\_00030] Definition of EcucParamConfContainerDef EthCtrlOffloading**

<span id="page-205-3"></span>**[ECUC\_Eth\_00032] Definition of EcucBooleanParamDef EthCtrlEnableOffload**

<span id="page-205-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-205-5"></span>**[ECUC\_Eth\_00031] Definition of EcucBooleanParamDef EthCtrlEnableOffload**

<span id="page-205-4"></span>5

206 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

4

<span id="page-206-1"></span>**[ECUC\_Eth\_00033] Definition of EcucBooleanParamDef EthCtrlEnableOffload**

<span id="page-206-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-206-3"></span>**[ECUC\_Eth\_00034] Definition of EcucBooleanParamDef EthCtrlEnableOffload**

<span id="page-206-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

207 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**Parameter Name** EthCtrlEnableOffloadChecksumTCP

**Parameter Name** EthCtrlEnableOffloadChecksumUDP

**Description** Enables / Disables hardware offloading for UDP checksums.

**Description** Enables / Disables hardware offloading for TCP checksums.

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthCtrlOffloading](#page-205-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthCtrlOffloading](#page-205-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**ChecksumUDP** d

**Value Configuration Class**

**ChecksumTCP** d

c

c

c

<span id="page-207-0"></span>**10.3 Published Information**

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral [\[3\]](#page-12-4).

208 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-208-0"></span>**A Not applicable requirements**

209 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

No items.

<span id="page-209-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

[Eth\\_91027\]](#page-90-3)

**AUTOSAR Release R24-11**

<span id="page-209-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-209-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-209-4"></span>**B.1.3 Deleted Specification Items in R24-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-209-1"></span>**B.1 Traceable item history of this document according to**

[\[ECUC\\_Eth\\_00136\]](#page-134-2) [\[ECUC\\_Eth\\_00137\]](#page-131-1) [\[ECUC\\_Eth\\_00138\]](#page-158-6) [\[ECUC\\_Eth\\_00139\]](#page-159-2) [\[ECUC\\_Eth\\_00140\]](#page-160-2) [\[ECUC\\_Eth\\_00141\]](#page-164-6) [\[ECUC\\_Eth\\_00142\]](#page-133-2) [\[ECUC\\_Eth\\_00143\]](#page-153-4) [\[ECUC\\_Eth\\_00144\]](#page-154-2) [\[ECUC\\_Eth\\_00145\]](#page-156-3) [\[ECUC\\_Eth\\_00146\]](#page-156-2) [\[ECUC\\_Eth\\_00147\]](#page-155-2) [\[ECUC\\_Eth\\_00148\]](#page-155-3) [\[SWS\\_Eth\\_00390\]](#page-97-1) [\[SWS\\_Eth\\_00391\]](#page-99-3) [\[SWS\\_Eth\\_00393\]](#page-25-3) [\[SWS\\_-](#page-74-4) [Eth\\_00394\]](#page-74-4) [\[SWS\\_Eth\\_00395\]](#page-74-5) [\[SWS\\_Eth\\_00396\]](#page-74-6) [\[SWS\\_Eth\\_00397\]](#page-119-1) [\[SWS\\_Eth\\_-](#page-119-2) [00398\]](#page-119-2) [\[SWS\\_Eth\\_00399\]](#page-120-2) [\[SWS\\_Eth\\_00400\]](#page-120-3) [\[SWS\\_Eth\\_00401\]](#page-44-0) [\[SWS\\_Eth\\_00402\]](#page-45-0) [\[SWS\\_Eth\\_00403\]](#page-46-0) [\[SWS\\_Eth\\_00404\]](#page-46-1) [\[SWS\\_Eth\\_00405\]](#page-46-2) [\[SWS\\_Eth\\_00406\]](#page-47-0) [\[SWS\\_-](#page-50-1) [Eth\\_00407\]](#page-50-1) [\[SWS\\_Eth\\_00408\]](#page-50-0) [\[SWS\\_Eth\\_00409\]](#page-51-0) [\[SWS\\_Eth\\_00410\]](#page-51-1) [\[SWS\\_Eth\\_-](#page-51-2) [00411\]](#page-51-2) [\[SWS\\_Eth\\_00412\]](#page-52-0) [\[SWS\\_Eth\\_00413\]](#page-26-0) [\[SWS\\_Eth\\_00414\]](#page-113-0) [\[SWS\\_Eth\\_00415\]](#page-41-0) [\[SWS\\_Eth\\_00416\]](#page-41-1) [\[SWS\\_Eth\\_00417\]](#page-41-2) [\[SWS\\_Eth\\_91025\]](#page-119-3) [\[SWS\\_Eth\\_91026\]](#page-120-4) [\[SWS\\_-](#page-90-3)

[\[ECUC\\_Eth\\_00001\]](#page-198-5) [\[ECUC\\_Eth\\_00006\]](#page-127-5) [\[ECUC\\_Eth\\_00046\]](#page-146-2) [\[ECUC\\_Eth\\_00053\]](#page-164-7) [\[ECUC\\_Eth\\_00062\]](#page-135-1) [\[ECUC\\_Eth\\_00063\]](#page-134-3) [\[ECUC\\_Eth\\_00064\]](#page-203-3) [\[ECUC\\_Eth\\_00086\]](#page-190-1) [\[ECUC\\_Eth\\_00087\]](#page-191-1) [\[ECUC\\_Eth\\_00088\]](#page-193-3) [\[ECUC\\_Eth\\_00090\]](#page-151-2) [\[ECUC\\_Eth\\_00100\]](#page-157-2) [\[ECUC\\_Eth\\_00101\]](#page-160-3) [\[ECUC\\_Eth\\_00135\]](#page-129-1) [\[SWS\\_Eth\\_00016\]](#page-68-5) [\[SWS\\_Eth\\_00026\]](#page-74-3) [\[SWS\\_Eth\\_00058\]](#page-96-1) [\[SWS\\_Eth\\_00064\]](#page-98-4) [\[SWS\\_Eth\\_00176\]](#page-62-3) [\[SWS\\_Eth\\_00302\]](#page-56-2) [\[SWS\\_-](#page-59-3)

[ECUC\_Eth\_00002] [ECUC\_Eth\_00094] [ECUC\_Eth\_00103] [SWS\_Eth\_00006] [SWS\_Eth\_00007] [SWS\_Eth\_00012] [SWS\_Eth\_00013] [SWS\_Eth\_00014] [SWS\_- Eth\_00043] [SWS\_Eth\_00044] [SWS\_Eth\_00048] [SWS\_Eth\_00049] [SWS\_Eth\_- 00050] [SWS\_Eth\_00054] [SWS\_Eth\_00055] [SWS\_Eth\_00056] [SWS\_Eth\_00060] [SWS\_Eth\_00061] [SWS\_Eth\_00066] [SWS\_Eth\_00067] [SWS\_Eth\_00068] [SWS\_- Eth\_00081] [SWS\_Eth\_00082] [SWS\_Eth\_00083] [SWS\_Eth\_00084] [SWS\_Eth\_- 00085] [SWS\_Eth\_00090] [SWS\_Eth\_00091] [SWS\_Eth\_00093] [SWS\_Eth\_00097]

210 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

[Eth\\_00307\]](#page-59-3) [\[SWS\\_Eth\\_00313\]](#page-27-0) [\[SWS\\_Eth\\_91009\]](#page-92-1) [\[SWS\\_Eth\\_91014\]](#page-69-8)

[SWS\_Eth\_00098] [SWS\_Eth\_00103] [SWS\_Eth\_00104] [SWS\_Eth\_00136] [SWS\_- Eth\_00140] [SWS\_Eth\_00141] [SWS\_Eth\_00142] [SWS\_Eth\_00164] [SWS\_Eth\_- 00165] [SWS\_Eth\_00166] [SWS\_Eth\_00182] [SWS\_Eth\_00183] [SWS\_Eth\_00184] [SWS\_Eth\_00187] [SWS\_Eth\_00188] [SWS\_Eth\_00191] [SWS\_Eth\_00192] [SWS\_- Eth\_00193] [SWS\_Eth\_00196] [SWS\_Eth\_00197] [SWS\_Eth\_00198] [SWS\_Eth\_- 00228] [SWS\_Eth\_00229] [SWS\_Eth\_00230] [SWS\_Eth\_00235] [SWS\_Eth\_00236] [SWS\_Eth\_00237] [SWS\_Eth\_00248] [SWS\_Eth\_00249] [SWS\_Eth\_00250] [SWS\_- Eth\_00252] [SWS\_Eth\_00253] [SWS\_Eth\_00254] [SWS\_Eth\_00259] [SWS\_Eth\_- 00288] [SWS\_Eth\_00291] [SWS\_Eth\_00292] [SWS\_Eth\_00293] [SWS\_Eth\_00294] [SWS\_Eth\_00345] [SWS\_Eth\_00346] [SWS\_Eth\_00347] [SWS\_Eth\_00348] [SWS\_- Eth\_00352] [SWS\_Eth\_00353] [SWS\_Eth\_00354] [SWS\_Eth\_00358] [SWS\_Eth\_- 00359] [SWS\_Eth\_00360] [SWS\_Eth\_00361] [SWS\_Eth\_00362] [SWS\_Eth\_00366]

[SWS\_Eth\_00367] [SWS\_Eth\_00369] [SWS\_Eth\_00370] [SWS\_Eth\_00371]

[\[SWS\\_Eth\\_CONSTR\\_00013\]](#page-44-1) [\[SWS\\_Eth\\_CONSTR\\_00014\]](#page-48-0) [\[SWS\\_Eth\\_CONSTR\\_-](#page-48-1) [00015\]](#page-48-1) [\[SWS\\_Eth\\_CONSTR\\_00016\]](#page-49-0) [\[SWS\\_Eth\\_CONSTR\\_00017\]](#page-52-1) [\[SWS\\_Eth\\_CON-](#page-41-3)[STR\\_00018\]](#page-41-3) [\[SWS\\_Eth\\_CONSTR\\_00019\]](#page-41-4) [\[SWS\\_Eth\\_CONSTR\\_00020\]](#page-42-0) [\[SWS\\_Eth\\_-](#page-53-1)

<span id="page-210-3"></span>**B.2 Traceable item history of this document according to**

[\[SWS\\_Eth\\_00313\]](#page-27-0) [\[SWS\\_Eth\\_00314\]](#page-27-1) [\[SWS\\_Eth\\_00315\]](#page-28-0) [\[SWS\\_Eth\\_00316\]](#page-28-1) [\[SWS\\_-](#page-30-1) [Eth\\_00317\]](#page-30-1) [\[SWS\\_Eth\\_00318\]](#page-31-0) [\[SWS\\_Eth\\_00319\]](#page-34-1) [\[SWS\\_Eth\\_00320\]](#page-34-2) [\[SWS\\_Eth\\_-](#page-31-1) [00321\]](#page-31-1) [\[SWS\\_Eth\\_00322\]](#page-31-2) [\[SWS\\_Eth\\_00323\]](#page-32-1) [\[SWS\\_Eth\\_00324\]](#page-32-2) [\[SWS\\_Eth\\_00325\]](#page-37-0) [\[SWS\\_Eth\\_00327\]](#page-33-1) [\[SWS\\_Eth\\_00328\]](#page-33-2) [\[SWS\\_Eth\\_00329\]](#page-33-3) [\[SWS\\_Eth\\_00331\]](#page-35-1) [\[SWS\\_-](#page-35-2) [Eth\\_00332\]](#page-35-2) [\[SWS\\_Eth\\_00333\]](#page-39-0) [\[SWS\\_Eth\\_00334\]](#page-38-0) [\[SWS\\_Eth\\_00335\]](#page-38-1) [\[SWS\\_Eth\\_-](#page-39-1) [00336\]](#page-39-1) [\[SWS\\_Eth\\_00337\]](#page-40-2) [\[SWS\\_Eth\\_00339\]](#page-64-0) [\[SWS\\_Eth\\_00340\]](#page-65-1) [\[SWS\\_Eth\\_00341\]](#page-65-2)

211 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-210-0"></span>**B.1.4 Added Constraints in R24-11**

[CONSTR\\_00021\]](#page-53-1) [\[SWS\\_Eth\\_CONSTR\\_00022\]](#page-53-2)

<span id="page-210-1"></span>**B.1.5 Changed Constraints in R24-11**

<span id="page-210-2"></span>**B.1.6 Deleted Constraints in R24-11**

**AUTOSAR Release R23-11**

<span id="page-210-4"></span>**B.2.1 Added Specification Items in R23-11**

[SWS\_Eth\_CONSTR\_00004] [SWS\_Eth\_CONSTR\_00009]

[\[SWS\\_Eth\\_CONSTR\\_00001\]](#page-137-0)

[\[SWS\\_Eth\\_00342\]](#page-66-0) [\[SWS\\_Eth\\_00343\]](#page-67-0) [\[SWS\\_Eth\\_00344\]](#page-67-1) [SWS\_Eth\_00345] [SWS\_- Eth\_00346] [SWS\_Eth\_00347] [SWS\_Eth\_00348] [\[SWS\\_Eth\\_00349\]](#page-105-1) [\[SWS\\_Eth\\_-](#page-91-0) [00350\]](#page-91-0) [\[SWS\\_Eth\\_00351\]](#page-105-2) [SWS\_Eth\_00352] [SWS\_Eth\_00353] [SWS\_Eth\_00354] [\[SWS\\_Eth\\_00355\]](#page-106-0) [\[SWS\\_Eth\\_00357\]](#page-106-1) [SWS\_Eth\_00358] [SWS\_Eth\_00359] [SWS\_- Eth\_00360] [SWS\_Eth\_00361] [SWS\_Eth\_00362] [\[SWS\\_Eth\\_00363\]](#page-108-1) [\[SWS\\_Eth\\_-](#page-109-1) [00364\]](#page-109-1) [\[SWS\\_Eth\\_00365\]](#page-109-2) [SWS\_Eth\_00366] [SWS\_Eth\_00367] [\[SWS\\_Eth\\_00368\]](#page-110-1) [SWS\_Eth\_00369] [SWS\_Eth\_00370] [SWS\_Eth\_00371] [\[SWS\\_Eth\\_00372\]](#page-107-1) [\[SWS\\_-](#page-63-0) [Eth\\_00373\]](#page-63-0) [\[SWS\\_Eth\\_00374\]](#page-63-1) [\[SWS\\_Eth\\_00375\]](#page-63-2) [\[SWS\\_Eth\\_00376\]](#page-67-2) [\[SWS\\_Eth\\_-](#page-66-1) [00377\]](#page-66-1) [\[SWS\\_Eth\\_00378\]](#page-67-3) [\[SWS\\_Eth\\_00379\]](#page-67-4) [\[SWS\\_Eth\\_00387\]](#page-108-2) [\[SWS\\_Eth\\_91015\]](#page-89-2) [\[SWS\\_Eth\\_91016\]](#page-89-3) [\[SWS\\_Eth\\_91017\]](#page-104-1) [\[SWS\\_Eth\\_91018\]](#page-105-3) [\[SWS\\_Eth\\_91019\]](#page-107-2) [\[SWS\\_-](#page-108-3) [Eth\\_91020\]](#page-108-3) [\[SWS\\_Eth\\_91021\]](#page-109-3) [\[SWS\\_Eth\\_91022\]](#page-116-1) [\[SWS\\_Eth\\_91023\]](#page-117-2) [\[SWS\\_Eth\\_-](#page-124-0)

[\[SWS\\_Eth\\_00016\]](#page-68-5) [\[SWS\\_Eth\\_00026\]](#page-74-3) [\[SWS\\_Eth\\_00096\]](#page-40-1) [\[SWS\\_Eth\\_00119\]](#page-122-1) [\[SWS\\_-](#page-62-3) [Eth\\_00176\]](#page-62-3) [\[SWS\\_Eth\\_00177\]](#page-79-3) [\[SWS\\_Eth\\_00178\]](#page-79-4) [\[SWS\\_Eth\\_00179\]](#page-80-3) [\[SWS\\_Eth\\_-](#page-80-4) [00180\]](#page-80-4) [\[SWS\\_Eth\\_00181\]](#page-103-2) [SWS\_Eth\_00182] [SWS\_Eth\_00183] [SWS\_Eth\_00184] [\[SWS\\_Eth\\_00185\]](#page-104-4) [\[SWS\\_Eth\\_00190\]](#page-111-4) [\[SWS\\_Eth\\_00195\]](#page-111-5) [\[SWS\\_Eth\\_00210\]](#page-103-3) [\[SWS\\_-](#page-100-2) [Eth\\_00234\]](#page-100-2) [\[SWS\\_Eth\\_00262\]](#page-104-5) [\[SWS\\_Eth\\_00273\]](#page-97-2) [\[SWS\\_Eth\\_00274\]](#page-98-3) [\[SWS\\_Eth\\_-](#page-97-3) [00278\]](#page-97-3) [\[SWS\\_Eth\\_00279\]](#page-98-1) [\[SWS\\_Eth\\_00287\]](#page-97-0) [\[SWS\\_Eth\\_00290\]](#page-99-2) [SWS\_Eth\_00294]

[SWS\_Eth\_CONSTR\_00004] [\[SWS\\_Eth\\_CONSTR\\_00005\]](#page-36-0) [\[SWS\\_Eth\\_CONSTR\\_-](#page-37-1) [00006\]](#page-37-1) [\[SWS\\_Eth\\_CONSTR\\_00007\]](#page-37-2) [\[SWS\\_Eth\\_CONSTR\\_00008\]](#page-37-3) [SWS\_Eth\_CON-STR\_00009] [\[SWS\\_Eth\\_CONSTR\\_00010\]](#page-63-3) [\[SWS\\_Eth\\_CONSTR\\_00011\]](#page-64-1) [\[SWS\\_Eth\\_-](#page-66-2)

212 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

[91024\]](#page-124-0)

[\[SWS\\_Eth\\_91014\]](#page-69-8)

[CONSTR\\_00012\]](#page-66-2)

none

none

<span id="page-211-0"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-211-1"></span>**B.2.3 Deleted Specification Items in R23-11**

<span id="page-211-2"></span>**B.2.4 Added Constraints in R23-11**

<span id="page-211-3"></span>**B.2.5 Changed Constraints in R23-11**

<span id="page-212-0"></span>**B.2.6 Deleted Constraints in R23-11**

213 of 213 Document ID 430: AUTOSAR\_CP\_SWS\_EthernetDriver

none