• Introduce [CanXL\\_ReleaseRxBuffer](#page-34-0) [\(\)](#page-34-0) and [CanXL\\_ImmediateTransmit](#page-40-0)

• [CanXL\\_SetControllerMode\(\)](#page-36-0)

• Update mandatory interfaces and

[CanXL\\_GetCurrentTime\(\)](#page-23-0)

• Update optional interfaces

• Update imported datatypes

[CanXL\\_GetCurrentTimeTuple\(\)](#page-25-0) as

change to Synchronous

**Document Title** Specification for CAN XL Driver

**Document Change History**

[\(\)](#page-40-0) as draft

• Fix Service IDs

imported types

draft and deprecate

• Editorial changes

• Initial release

1 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

• Introduce

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1014

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-6-0) 7

[3 Related documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-8-0) 9

[5 Dependencies to other modules](#page-9-0) 10

[6 Requirements Tracing](#page-10-0) 11

[7 Functional specification](#page-11-0) 12

[8 API specification](#page-18-0) 19

3 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

[8.1 Imported types](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.2 Type definitions](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.2.1 CanXL\\_Params](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.2.2 CanXL\\_PduType](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.2.3 CanXL\\_HwType](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.3 Function definitions](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.3.1 CanXL\\_EnableEgressTimeStamp](#page-21-1) . . . . . . . . . . . . . . . . 22 [8.3.2 CanXL\\_GetControllerMode](#page-22-0) . . . . . . . . . . . . . . . . . . . . 23 [8.3.3 CanXL\\_GetCounterValues](#page-23-1) . . . . . . . . . . . . . . . . . . . . 24 [8.3.4 CanXL\\_GetCurrentTime](#page-23-2) . . . . . . . . . . . . . . . . . . . . . 24 [8.3.5 CanXL\\_GetCurrentTimeTuple](#page-25-1) . . . . . . . . . . . . . . . . . . 26 [8.3.6 CanXL\\_GetEgressTimeStamp](#page-27-0) . . . . . . . . . . . . . . . . . . 28

[7.1 Initialization](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.2 State Handling](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.2.1 Communication Request](#page-11-3) . . . . . . . . . . . . . . . . . . . . . 12 [7.2.2 BusOff Handling](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.2.3 BusOff Handling without error signaling](#page-12-1) . . . . . . . . . . . . . 13 [7.2.4 Wake Up](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.3 Reception Handling](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.4 Transmission Handling](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.5 Error Classification](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.5.1 Development Errors](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.5.2 Runtime Errors](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.5.3 Production Errors](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.5.4 Extended Production Errors](#page-17-3) . . . . . . . . . . . . . . . . . . . . 18

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . . 8 [3.2 Related specification](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 File Structure](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.1.1 Code File Structure](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

[8.3.7 CanXL\\_GetIngressTimeStamp](#page-28-0) . . . . . . . . . . . . . . . . . . 29 [8.3.8 CanXL\\_GetPhysAddr](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . 30 [8.3.9 CanXL\\_GetRxStats](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.10 CanXL\\_GetTxErrorCounterValues](#page-31-0) . . . . . . . . . . . . . . . . 32 [8.3.11 CanXL\\_GetTxStats](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.12 CanXL\\_ProvideTxBuffer](#page-32-0) . . . . . . . . . . . . . . . . . . . . . 33 [8.3.13 CanXL\\_ReleaseRxBuffer](#page-34-1) . . . . . . . . . . . . . . . . . . . . . 35 [8.3.14 CanXL\\_Receive](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.3.15 CanXL\\_SetControllerMode](#page-36-1) . . . . . . . . . . . . . . . . . . . . 37 [8.3.16 CanXL\\_SetPhysAddr](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . 38 [8.3.17 CanXL\\_Transmit](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.3.18 CanXL\\_ImmediateTransmit](#page-40-1) . . . . . . . . . . . . . . . . . . . . 41 [8.3.19 CanXL\\_TxConfirmation](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . 41 [8.3.20 CanXL\\_UpdatePhysAddrFilter](#page-42-0) . . . . . . . . . . . . . . . . . . 43 [8.3.21 CanXL\\_Write](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.4 Callback notifications](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.5 Scheduled functions](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.6 Expected interfaces](#page-46-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.6.1 Mandatory interfaces](#page-46-3) . . . . . . . . . . . . . . . . . . . . . . . 47 [8.6.2 Optional interfaces](#page-46-4) . . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.6.3 Configurable interfaces](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . 48

[9 Sequence diagrams](#page-48-0) 49

[10 Configuration specification](#page-49-0) 50

[A Not applicable requirements](#page-64-0) 65

[B Change History](#page-65-0) 66

4 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

[R22-11](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [B.1.1 Added Specification Items in R22-11](#page-65-2) . . . . . . . . . . . . . . . 66 [B.1.2 Changed Specification Items in R22-11](#page-68-0) . . . . . . . . . . . . . 69 [B.1.3 Deleted Specification Items in R22-11](#page-68-1) . . . . . . . . . . . . . . 69 [B.1.4 Added Constraints in R22-11](#page-68-2) . . . . . . . . . . . . . . . . . . . 69 [B.1.5 Changed Constraints in R22-11](#page-68-3) . . . . . . . . . . . . . . . . . 69

[B.1 Change History of this document according to AUTOSAR Release](#page-65-1)

[10.1 How to read this chapter](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [10.2 Containers and configuration parameters](#page-49-2) . . . . . . . . . . . . . . . . . . 50 [10.2.1 CanXLGeneral](#page-49-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [10.2.2 CanXLController](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [10.2.3 CanXLEthEgressFifo](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . 54 [10.2.4 CanXLEthIngressFifo](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . 56 [10.2.5 CanXLBaudrateConfig](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . 57 [10.2.6 CanXLHardwareObject](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . 62 [10.2.7 CanXLHwFilter](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [10.3 Configuration Hints](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [10.4 Published Information](#page-63-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64

[B.1.6 Deleted Constraints in R22-11](#page-69-0) . . . . . . . . . . . . . . . . . . 70

[R23-11](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [B.2.1 Added Specification Items in R23-11](#page-70-1) . . . . . . . . . . . . . . . 71 [B.2.2 Changed Specification Items in R23-11](#page-70-2) . . . . . . . . . . . . . 71 [B.2.3 Deleted Specification Items in R23-11](#page-70-3) . . . . . . . . . . . . . . 71 [B.2.4 Added Constraints in R23-11](#page-71-0) . . . . . . . . . . . . . . . . . . . 72 [B.2.5 Changed Constraints in R23-11](#page-71-1) . . . . . . . . . . . . . . . . . 72 [B.2.6 Deleted Constraints in R23-11](#page-71-2) . . . . . . . . . . . . . . . . . . 72

[R24-11](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [B.3.1 Added Specification Items in R24-11](#page-72-1) . . . . . . . . . . . . . . . 73 [B.3.2 Changed Specification Items in R24-11](#page-72-2) . . . . . . . . . . . . . 73 [B.3.3 Deleted Specification Items in R24-11](#page-72-3) . . . . . . . . . . . . . . 73 [B.3.4 Added Constraints in R24-11](#page-72-4) . . . . . . . . . . . . . . . . . . . 73 [B.3.5 Changed Constraints in R24-11](#page-73-0) . . . . . . . . . . . . . . . . . 74 [B.3.6 Deleted Constraints in R24-11](#page-73-1) . . . . . . . . . . . . . . . . . . 74

[B.2 Change History of this document according to AUTOSAR Release](#page-70-0)

[B.3 Change History of this document according to AUTOSAR Release](#page-72-0)

5 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

<span id="page-5-0"></span>**1 Introduction and functional overview**

access to the CAN XL Driver are the CanIf and EthIf modules.

cluding e.g. the transmission and reception of generic CAN XL frames.

Some general information is given for a better understanding.

AUTOSAR Basic Software module CAN XL Driver.

functionality again.

from the hardware.

This specification describes the functionality, API and the configuration for the

The base for this document are [\[1,](#page-7-3) CiA610-1] and [\[2,](#page-7-4) CiA611-1]. It is assumed that the reader is familiar with these specifications. This document will not describe CAN XL

The CAN XL Driver is part of the lowest layer, performs the hardware access and offers a hardware independent API to the upper layer. The two upper layers that have

The CAN XL Driver is an extension of the CAN Driver module so this document shall only provide information and specifications which extends the existing CAN stack.

The CAN XL Driver provides services for initiating transmissions and calls the callback functions of the CanIf and EthIf modules for notifying events, independently

Furthermore, it provides services to control CAN XL Controller specific hardware in-

**Figure 1.1: AUTOSAR CAN XL Layered Architecture**

6 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

<span id="page-6-2"></span>**Abbreviation / Acronym: Description:** XLFF XL Frame Format SDU type service data unit type

The glossary below includes acronyms and abbreviations relevant to the CAN XL

<span id="page-6-1"></span>retransmit counter Feature of some CAN XL controllers that allows to send a CAN

7 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

frame multiple times in a row in case the ACK slot is not set on the bus. The counter gives the maximum number of transmissions.

Driver module that are not included in the [\[3,](#page-7-5) AUTOSAR glossary].

<span id="page-7-0"></span>**3 Related documentation**

<http://www.can-cia.org>

<span id="page-7-5"></span>[3] Glossary

of service data unit types <http://www.can-cia.org>

<span id="page-7-7"></span>[5] Specification of CAN Driver

<span id="page-7-9"></span>[7] Specification of CAN Interface

<span id="page-7-12"></span>[10] Requirements on CAN

AUTOSAR\_CP\_RS\_CAN

[12] Specification of Ethernet Driver

<span id="page-7-2"></span>**3.2 Related specification**

<span id="page-7-10"></span>[8] Specification of Ethernet Interface

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_CP\_SWS\_EthernetDriver

General], which is also valid for CAN XL Driver.

quired specification for CAN XL Driver.

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_CANDriver

<span id="page-7-8"></span>[6] Specification of CAN XL Transceiver Driver

AUTOSAR\_CP\_SWS\_CANInterface

AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-7-6"></span>[4] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_CANXLTransceiverDriver

<span id="page-7-11"></span>[9] General Requirements on Basic Software Modules

<span id="page-7-14"></span><span id="page-7-13"></span>[11] ISO 11898-1:2015 – Road vehicles – Controller area network (CAN)

AUTOSAR provides a General Specification on Basic Software modules [\[4,](#page-7-6) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

8 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

Data link layer and physical coding sub-layer requirements

<span id="page-7-3"></span>[1] CiA 610-1 version 1.0.0 (DSP) - CAN XL specifications and test plans - Part 1:

<span id="page-7-4"></span>[2] CiA 611-1 version 1.0.0 (DSP) - CAN XL higher layer functions - Part 1: Definition

<span id="page-8-0"></span>**4 Constraints and assumptions**

tion stack supported SDU Types are as following:

3. 05h (mapped tunneled 802.3 Ethernet frames)

refer to [CanXL\\_Write\(\)](#page-43-1) and CanIf\_XLRxIndication() API.

1. 01h (content based CAN XL frames)

2. 03h (tunneled CAN 2.0/FD frames)

Driver module.

<span id="page-8-1"></span>**4.1 Limitations**

software.

The constraints and assumptions of the CAN XL Driver are the same as for the CAN

It is assumed, that all CAN XL Hardware supports out of the box both ingress and egress timestamping. Should this not be available, then it needs to be emulated in

In [\[2,](#page-7-4) CiA611-1] there are several SDU Types specified which shall not directly supported by the AUTOSAR CAN XL stack. The solely directly in AUTOSAR communica-

Any other types like 02h (node addressing) and 04h (unmapped tunneled 802.3 Ethernet frames) shall not be directly supported. They still can be used with CDD, for details

Furthermore, future extensions making use of SEC bit of CAN XL Frame header like Security and Multi-PDU are currently in development and therefore not supported yet.

9 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

<span id="page-9-0"></span>**5 Dependencies to other modules**

the [\[8,](#page-7-10) Ethernet Interface].

<span id="page-9-1"></span>**5.1 File Structure**

<span id="page-9-2"></span>**5.1.1 Code File Structure**

The CAN XL Driver module extends the CAN Driver [\[5\]](#page-7-7) and has interfaces towards the [\[6,](#page-7-8) CAN XL Transceiver Driver], [\[5,](#page-7-7) CAN Driver], the [\[7,](#page-7-9) CAN Interface] and

For details, refer to the section 5.1.6 "Code file structure" in [\[4,](#page-7-6) SWS BSW General].

10 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

This section explains the file structure of the CAN XL Driver module.

[\[CP\\_SWS\\_CanXL\\_00107\]](#page-45-0) [\[CP\\_SWS\\_CanXL\\_00108\]](#page-45-1) [\[CP\\_SWS\\_CanXL\\_00109\]](#page-45-2) [\[CP\\_SWS\\_CanXL\\_00110\]](#page-45-3) [\[CP\\_SWS\\_CanXL\\_00112\]](#page-46-5) [\[CP\\_SWS\\_CanXL\\_00116\]](#page-45-4)

[\[CP\\_SWS\\_CanXL\\_00106\]](#page-45-6) [\[CP\\_SWS\\_CanXL\\_00107\]](#page-45-0) [\[CP\\_SWS\\_CanXL\\_00108\]](#page-45-1) [\[CP\\_SWS\\_CanXL\\_00109\]](#page-45-2) [\[CP\\_SWS\\_CanXL\\_00110\]](#page-45-3) [\[CP\\_SWS\\_CanXL\\_00112\]](#page-46-5) [\[CP\\_SWS\\_CanXL\\_00116\]](#page-45-4) [\[CP\\_SWS\\_CanXL\\_00119\]](#page-45-5)

[\[CP\\_SWS\\_CanXL\\_00001\]](#page-11-4) [\[CP\\_SWS\\_CanXL\\_00002\]](#page-11-5) [\[CP\\_SWS\\_CanXL\\_00003\]](#page-12-2) [\[CP\\_SWS\\_CanXL\\_00004\]](#page-12-3) [\[CP\\_SWS\\_CanXL\\_00005\]](#page-13-1) [\[CP\\_SWS\\_CanXL\\_00006\]](#page-13-2) [\[CP\\_SWS\\_CanXL\\_00007\]](#page-14-2) [\[CP\\_SWS\\_CanXL\\_00008\]](#page-14-3) [\[CP\\_SWS\\_CanXL\\_00009\]](#page-14-1) [\[CP\\_SWS\\_CanXL\\_00010\]](#page-15-1) [\[CP\\_SWS\\_CanXL\\_00011\]](#page-16-1) [\[CP\\_SWS\\_CanXL\\_00012\]](#page-16-2) [\[CP\\_SWS\\_CanXL\\_00013\]](#page-16-3) [\[CP\\_SWS\\_CanXL\\_00113\]](#page-11-6) [\[CP\\_SWS\\_CanXL\\_00114\]](#page-11-7) [\[CP\\_SWS\\_CanXL\\_00117\]](#page-15-2) [\[CP\\_SWS\\_CanXL\\_00118\]](#page-15-3) [\[CP\\_SWS\\_CanXL\\_00121\]](#page-44-1) [\[CP\\_SWS\\_CanXL\\_00122\]](#page-16-4) [\[CP\\_SWS\\_CanXL\\_00128\]](#page-12-4)

[\[CP\\_SWS\\_CanXL\\_00119\]](#page-45-5)

[\[CP\\_SWS\\_CanXL\\_00129\]](#page-22-1)

[\[CP\\_SWS\\_CanXL\\_00009\]](#page-14-1)

[\[CP\\_SWS\\_CanXL\\_00011\]](#page-16-1)

[\[SWS\\_CanXL\\_91000\]](#page-34-2)

[\[SWS\\_CanXL\\_91002\]](#page-40-3)

[\[CP\\_SWS\\_CanXL\\_00139\]](#page-33-0)

<span id="page-10-0"></span>**6 Requirements Tracing**

<span id="page-10-9"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-10-4"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-10-2"></span>**[SRS\_Can\_01045]** The CAN Driver shall offer a

<span id="page-10-3"></span>**[SRS\_Can\_01051]** The CAN Driver shall provide a

<span id="page-10-1"></span>**[SRS\_Can\_02001]** The CAN Driver shall support CAN XL

<span id="page-10-6"></span>**[SRS\_Eth\_00172]** Ethernet Driver hardware supported data transfer

<span id="page-10-7"></span>**[SRS\_Eth\_00173]** Ethernet Driver transmission

<span id="page-10-5"></span>**[SRS\_Eth\_00188]** Ethernet Driver transmission

**Requirement Description Satisfied by**

parameters for validity

<span id="page-10-8"></span>**[SRS\_BSW\_00312]** Shared code shall be reentrant [\[CP\\_SWS\\_CanXL\\_00104\]](#page-44-0)

Modules shall check passed API

Modules shall not return specific development error codes via the API

reception indication service.

transmission confirmation service

requests with direct data provision

requests with indirect data provision

**Table 6.1: Requirements Tracing**

11 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

The following tables reference the requirements specified in [\[9\]](#page-7-11) as well as [\[10\]](#page-7-12) and link to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document.

<span id="page-11-0"></span>**7 Functional specification**

*Upstream requirements:* [SRS\\_Can\\_02001](#page-10-1)

dThe Can\_Init() shall be extended by all functionality necessary to properly initialize

State handling is performed individually per bus, for native CAN by CanSM and for tunneled Ethernet via CAN XL by EthSM. The EthIf does directly communicate with

The actual physical bus state is only controlled by the CAN stack. The CAN XL Transceiver indicates the physical bus state through LinkState polling to the Eth-

The Ethernet controller mode is stored by the CAN XL Driver, and returned on re-

dThe controller mode requested by the Ethernet stack via [CanXL\\_SetController-](#page-36-0)[Mode\(\)](#page-36-0) shall have no effect on the CAN XL controller hardware. The new mode shall

12 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

dThe Ethernet controller mode shall initially be set to ETH\_MODE\_DOWN.c

d[CanXL\\_GetControllerMode\(\)](#page-22-2) shall return the stored mode.c

CAN XL Driver and CAN XL Transceivers as lower layer.

ernet stack, independently of the Ethernet controller mode.

<span id="page-11-1"></span>**7.1 Initialization**

<span id="page-11-4"></span>**[CP\_SWS\_CanXL\_00001]**

the CAN XL Driver.c

<span id="page-11-2"></span>**7.2 State Handling**

<span id="page-11-6"></span>**[CP\_SWS\_CanXL\_00113]**

<span id="page-11-5"></span>**[CP\_SWS\_CanXL\_00002]**

<span id="page-11-7"></span>**[CP\_SWS\_CanXL\_00114]**

be solely stored.c

*Upstream requirements:* [SRS\\_Can\\_02001](#page-10-1)

*Upstream requirements:* [SRS\\_Can\\_02001](#page-10-1)

*Upstream requirements:* [SRS\\_Can\\_02001](#page-10-1)

quest.

<span id="page-11-3"></span>**7.2.1 Communication Request**

<span id="page-12-4"></span>**[CP\_SWS\_CanXL\_00128]**

<span id="page-12-0"></span>**7.2.2 BusOff Handling**

<span id="page-12-2"></span>**[CP\_SWS\_CanXL\_00003]**

if a BusOff occurs.

<span id="page-12-3"></span>**[CP\_SWS\_CanXL\_00004]**

Driver] for further information.

protection.

*Upstream requirements:* [SRS\\_Can\\_02001](#page-10-1)

*Upstream requirements:* [SRS\\_Can\\_02001](#page-10-1)

E\_NOT\_OK at the event of a BusOff.c

<span id="page-12-1"></span>**7.2.3 BusOff Handling without error signaling**

to CanXLTrcv\_ReportErrorState().c

*Upstream requirements:* [SRS\\_Can\\_02001](#page-10-1)

change via EthIf\_CtrlModeIndication().c

dWhen the Ethernet controller mode changes, the CAN XL Driver shall report this

There always needs to be a CAN Stack configured even in case no native CAN communication is used and BusOff Handling is performed as defined in CAN Driver.

dChanges of the bus error state shall be notified to CAN XL Transceiver by a call

All buffers of the affected CAN XL controller are flushed within CAN XL Driver

dIn case an Ethernet stack is configured, also the buffers containing frames for Ethernet shall be flushed and EthIf\_TxConfirmation() shall be called with result

EthIf is polling its hardware if the current mode and link state match the requested mode and link state. A BusOff event is returned by CAN XL Transceiver to EthIf by reporting link down in context of CanXLTrcv\_GetLinkState(). Furthermore, the link status which is present in the EthIf does not differentiate between error active and error passive state, they both are reported as link up. See [\[6,](#page-7-8) CAN XL Transceiver

In case transceiver mode switching is used, error signaling must be turned off for currently existing transceivers. Without error signaling, there also won't be any busoff handling by the controller hardware itself. Therefore, in this case, there shall be a simple implementation in CAN XL Driver to still perform babbling

13 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

<span id="page-13-1"></span>**[CP\_SWS\_CanXL\_00005]**

emulated in software.c

decreased by 1.

<span id="page-13-0"></span>**7.2.4 Wake Up**

<span id="page-13-2"></span>**[CP\_SWS\_CanXL\_00006]**

Basic wakeup handling does not change.

*Upstream requirements:* [SRS\\_Can\\_02001](#page-10-1)

*Upstream requirements:* [SRS\\_Can\\_02001](#page-10-1)

dIf error signaling is disabled, a basic CAN busoff handling with TEC (Transmission Error Counter) and REC (Reception Error Counter) shall be

TEC is normally a counter initialized with 0 saturating in range of 0 to 256, and REC is a counter initialized with 0 saturating in range of 0 to 128. The [retransmit counter](#page-6-1)

• When a frame is transmitted but no ACK slot was set on the bus, TEC shall be increased by 8. TEC shall not be increased beyond 128 before at least one frame has been received on the bus since the last startup or bus-off recovery. It does

• When a frame is transmitted and the ACK slot was set on the bus, TEC shall be

• When a frame is received but is not consistent, REC shall be increased by 1.

The detection of these events would be performed alongside the transmission and reception handling in their respective context (MainFunction or ISR) and additionally,

The state transitions are expected to correspond to those defined in [\[11,](#page-7-13) ISO 11898- 1:2015] chapter 12.1.4.4 "Bus-off management". In bus-off state, TEC and REC are reset immediately. Basically, the CAN XL Driver state transitions should not differ when error signaling is disabled from the handling when error signaling is available.

dThere shall be no differentiation with regards to SDU-Type of the received frame triggering wakeup; any frame received by CAN XL Driver shall notify a CAN wakeup.c

14 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

The following example shows how this handling would typically look like:

not matter whether this frame was received successfully or not.

• When a frame is received consistent, REC shall be decreased by 1.

depending on the hardware capabilities, in bus-off context for the error events.

is turned off completely or at least configured to a very low value.

There would be a state machine following this basic rule set:

EcuM\_SetWakeupEvent() is solely called for Can. It is never notified for Ethernet, the CAN XL Transceiver indicates the physical bus state through LinkState polling

dAll used reception queues for CAN XL frames shall be mapped individually to CAN XL

Reception queues will also be used for CAN 2.0 and CAN FD frames mapped to CAN

The reception mechanism of SDU Type shall be extended for [XLFF](#page-6-2), e.g. in polling mode Can\_MainFunction\_Read() shall be extended. See chapter "L-PDU recep-

dOn L-PDU reception of [XLFF](#page-6-2), first any configured filtering shall be performed before

dOn L-PDU reception of [XLFF](#page-6-2), if SDU Type equals 05h (mapped tunneled 802.3 Ethernet frames) the CAN XL Driver shall extract payload and addressing information from the received frame and pass them to EthIf\_RxIndication(); otherwise it

Depending on available filtering on hardware support, there might be multiple reception

As this is highly hardware vendor specific, there shall be no details given here beyond

Any field available in the CAN XL Frame Header might be used for filtering, it is not restricted to the Acceptance Field only. Purpose might be separation of traffic

When it comes to tunneling of ethernet frames, a common use case would be to filter any received SDU Type 05h (mapped tunneled 802.3 Ethernet frames) L-PDU for

15 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

matching ethernet MAC address configured (see [CanXLEthPhysAddress](#page-52-0)).

shall pass the received frame directly to CanIf\_XLRxIndication().c

classes e.g. based on Priority ID, VCID and/or SDU Type.

to the Ethernet stack instead.

<span id="page-14-0"></span>**7.3 Reception Handling**

tion" of CAN Driver for details.

other functionality is performed.c

*Upstream requirements:* [SRS\\_Can\\_02001](#page-10-1)

*Upstream requirements:* [SRS\\_Can\\_01045,](#page-10-2) [SRS\\_Can\\_02001](#page-10-1)

queues available to filter received frames into.

<span id="page-14-3"></span>**[CP\_SWS\_CanXL\_00008]**

<span id="page-14-1"></span>**[CP\_SWS\_CanXL\_00009]**

*Upstream requirements:* [SRS\\_Can\\_02001](#page-10-1)

<span id="page-14-2"></span>**[CP\_SWS\_CanXL\_00007]**

HRHs.c

HRHs.

following:

It can help to handle first high priority traffic before lower priority traffic. Also it would be possible to put unwanted traffic in a separate queue to keep for further inspection

dOn L-PDU reception of [XLFF](#page-6-2), the frame shall be checked for consistency with CiA

dIf the consistency check fails the received frame shall be discarded and a runtime

As CAN XL is designed to scale from small to big systems and the payload range goes

The use of CAN XL HTH is similar to CAN HTHs. See chapter "L-PDU transmission"

The CAN HTH is used for mapping to logical transmission objects. Depending on available hardware features these might map to separate message objects or hardware

dAll used transmission queues for CAN XL frames shall be mapped individually to CAN

CAN XL transmission queues could also have a size of one and therefore correspond to traditional CAN hardware objects. Transmission queues for CAN 2.0 and CAN FD

As the availability and behavior of hardware supported queues is is highly hardware vendor specific, there shall be no details given here. It is the responsibility of the CAN XL Driver vendor to document how the different CAN XL HTH behave. For same hardware there might be several mappings implemented depending of the spe-

16 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

up to 2048 bytes, the specific hardware implementations may differ.

instead of filtering it out.

<span id="page-15-2"></span>**[CP\_SWS\_CanXL\_00117]**

<span id="page-15-3"></span>**[CP\_SWS\_CanXL\_00118]**

of CAN Driver for details.

<span id="page-15-1"></span>**[CP\_SWS\_CanXL\_00010]**

cific needs of the system.

*Upstream requirements:* [SRS\\_Can\\_02001](#page-10-1)

frames will be mapped similarly to CAN HTHs.

supported queues.

XL HTHs.c

*Upstream requirements:* [SRS\\_Can\\_02001](#page-10-1)

611-1 chapter 5 SDU types specification.c

*Upstream requirements:* [SRS\\_Can\\_02001](#page-10-1)

<span id="page-15-0"></span>**7.4 Transmission Handling**

error [CANXL\\_E\\_INV\\_DATA](#page-17-4) shall be reported.c

<span id="page-16-4"></span>**[CP\_SWS\_CanXL\_00122]**

<span id="page-16-1"></span>**[CP\_SWS\_CanXL\_00011]**

mation() shall be called.c

<span id="page-16-2"></span>**[CP\_SWS\_CanXL\_00012]**

<span id="page-16-3"></span>**[CP\_SWS\_CanXL\_00013]**

<span id="page-16-0"></span>**7.5 Error Classification**

*Upstream requirements:* [SRS\\_Can\\_02001](#page-10-1)

*Upstream requirements:* [SRS\\_Can\\_02001](#page-10-1)

*Upstream requirements:* [SRS\\_Can\\_02001](#page-10-1)

and shall request the start of transmission.c

*Upstream requirements:* [SRS\\_Can\\_01051,](#page-10-3) [SRS\\_Can\\_02001](#page-10-1)

dThe functions [CanXL\\_Transmit\(\)](#page-38-1) (for SDU Type 05h) and [CanXL\\_Write\(\)](#page-43-1) (for other SDU Types) shall transfer the [XLFF](#page-6-2) control information and data to hardware

dAfter successful transmission of [XLFF](#page-6-2) on the bus, if SDU Type of the original transmission equals 05h (mapped tunneled 802.3 Ethernet frames) the CAN XL Driver shall call EthIf\_TxConfirmation() with the result E\_OK, else CanIf\_TxConfir-

dIn case a transmission can't be performed successfully, if SDU Type of the original transmission equals 05h (mapped tunneled 802.3 Ethernet frames) the CAN XL

dIn case a CAN XL controller is in another state than CAN\_CS\_STARTED, all

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [19] describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in BSW modules. Based on this foundation, the following section specifies particular

17 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

Driver shall call EthIf\_TxConfirmation() with the result E\_NOT\_OK.c

buffers of the affected CAN XL controller shall be flushed.c

errors arranged in the respective subsections below.

<span id="page-17-0"></span>**7.5.1 Development Errors**

<span id="page-17-1"></span>**7.5.2 Runtime Errors**

<span id="page-17-2"></span>**7.5.3 Production Errors**

There are no addtional production errors.

There are no addtional extended production errors.

<span id="page-17-3"></span>**7.5.4 Extended Production Errors**

<span id="page-17-10"></span><span id="page-17-8"></span>c

c

<span id="page-17-13"></span>**[CP\_SWS\_CanXL\_10024] Definiton of development errors in module CanXL** d

<span id="page-17-12"></span><span id="page-17-11"></span><span id="page-17-9"></span><span id="page-17-7"></span><span id="page-17-6"></span><span id="page-17-5"></span>*Type of error Related error code Error value* API Service called with wrong parameter CANXL\_E\_PARAM\_POINTER 0x01 API Service called with wrong parameter CANXL\_E\_PARAM\_HANDLE 0x02 API Service called with wrong parameter CANXL\_E\_PARAM\_DATA\_LENGTH 0x03 API Service called with wrong parameter CANXL\_E\_PARAM\_CONTROLLER 0x04 API Service used without initialization CANXL\_E\_UNINIT 0x05 Invalid parameter CANXL\_E\_INV\_PARAM 0x10 Invalid mode CANXL\_E\_INV\_MODE 0x11 Invalid clock unit index CANXL\_E\_INV\_CLKUNIT\_IDX 0x12

<span id="page-17-14"></span>**[CP\_SWS\_CanXL\_10025] Definiton of runtime errors in module CanXL** d

<span id="page-17-4"></span>*Type of error Related error code Error value* Invalid data CANXL\_E\_INV\_DATA 0x12

18 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

<span id="page-18-0"></span>**8 API specification**

<span id="page-18-1"></span>**8.1 Imported types**

Comtype

Eth

c

Please note, that the CAN XL Driver uses the MSN Can for parts that are shared with the [\[5,](#page-7-7) CAN Driver] and the MSN CanXL for extensions defined in this document. Deviating from SRS\_BSW\_00101 and SRS\_BSW\_00407, the CAN XL Driver does not provide separate Init and GetVersionInfo APIs with the MSN CanXL. Following SWS\_MemMap\_00022, memory sections associated with APIs defined in this document will use the MSN CanXL, and also symbolic name values referring to containers

defined in this document will use the MSN CanXL to follow TPS\_ECUC\_02108.

<span id="page-18-2"></span>**[CP\_SWS\_CanXL\_10023] Definition of imported datatypes of module CanXL** d

Can\_GeneralTypes.h Can\_HwHandleType ComStack\_Types.h BufReq\_ReturnType ComStack\_Types.h ListElemStructType (draft)

ComStackTypes.h TimeStampQualType (draft) ComStackTypes.h TimeStampType (draft)

Eth\_GeneralTypes.h Eth\_TxErrorCounterValuesType

19 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

Eth\_GeneralTypes.h Eth\_TxStatsType

Std Std\_Types.h Std\_ReturnType

ComStackTypes.h TimeTupleType (draft) Eth\_GeneralTypes.h Eth\_BufIdxType Eth\_GeneralTypes.h Eth\_CounterType Eth\_GeneralTypes.h Eth\_DataType Eth\_GeneralTypes.h Eth\_FilterActionType Eth\_GeneralTypes.h Eth\_FrameType Eth\_GeneralTypes.h Eth\_ModeType Eth\_GeneralTypes.h Eth\_RxStatsType Eth\_GeneralTypes.h Eth\_RxStatusType

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType

In this chapter all types included from the following files are listed.

*Module Header File Imported Type* Can Can\_GeneralTypes.h Can\_ErrorStateType

<span id="page-19-0"></span>**8.2 Type definitions**

*Name* CanXL\_Params *Kind* Structure

<span id="page-19-3"></span>PriorityId

Vcid

SduType

Sec

*Available via* Can\_GeneralTypes.h

<span id="page-19-2"></span>**8.2.2 CanXL\_PduType**

*Name* CanXL\_PduType *Kind* Structure

*Description* Contains CAN XL specific information.

<span id="page-19-4"></span>swPduHandle

length

sdu

AcceptanceField

<span id="page-19-5"></span>**[CP\_SWS\_CanXL\_10001] Definition of datatype CanXL\_Params** d

*Comment* Priority ID of a CAN XL message.

*Comment* VCID of a CAN XL message.

*Comment* SDU type of a CAN XL message.

*Comment* Acceptance field of a CAN XL message.

*Comment* Simple extended content field of a CAN XL message.

*Type* uint16

*Type* uint16

*Type* uint8

*Type* uint32

*Type* uint8

<span id="page-19-6"></span>**[CP\_SWS\_CanXL\_10026] Definition of datatype CanXL\_PduType** d

*Comment* Contains the PDU ID.

*Comment* Length of the data.

5

20 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

*Type* PduIdType

*Type* uint16

*Type* uint8\*

<span id="page-19-1"></span>**8.2.1 CanXL\_Params**

*Elements*

c

*Elements*

4

*Description* This type extends the classical Can\_PduType with a larger PDU length, the CanXL\_Params and a

*Comment* SDU data pointer.

*Type* [CanXL\\_Params\\*](#page-19-3)

sec to indicate simple or extended content.

<span id="page-20-1"></span>**[CP\_SWS\_CanXL\_10027] Definition of datatype CanXL\_HwType** d

*Type* [CanXL\\_Params\\*](#page-19-3)

*Type* Can\_HwHandleType

*Type* uint8

*Comment* Pointer to CAN XL params.

controller.

*Description* This type defines a data structure which provides a CAN XL Hardware Object Handle including its

21 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

*Comment* ControllerId provided by CanIf, identifies the corresponding CAN XL

corresponding CAN Controller and therefore CanDrv as well as the specific CAN XL parameters.

*Comment* ID of the corresponding CAN XL Hardware Object Range.

*Comment* Pointer to CAN XL params.

XLParams

*Available via* Can\_GeneralTypes.h

<span id="page-20-0"></span>**8.2.3 CanXL\_HwType**

*Name* CanXL\_HwType *Kind* Structure

XLParams

ControllerId

Hoh

*Available via* Can\_GeneralTypes.h

c

*Elements*

c

<span id="page-21-0"></span>**8.3 Function definitions**

**Stamp** d

c

<span id="page-21-1"></span>**8.3.1 CanXL\_EnableEgressTimeStamp**

*Service Name* CanXL\_EnableEgressTimeStamp

)

*Service ID [hex]* 0x17

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanXL.h

CAN XL agnostic behavior.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void CanXL\_EnableEgressTimeStamp ( uint8 CtrlIdx, Eth\_BufIdxType BufIdx

network design.

*Parameters (in)* CtrlIdx Index of the addresses controller.

no functionality and shall return without performing any action.c

<span id="page-21-4"></span>**[CP\_SWS\_CanXL\_10004] Definition of API function CanXL\_EnableEgressTime**

BufIdx Index of the message buffer, where Application expects egress

egress time stamp marker and some HW needs it always before transmission. There will be no "disable" functionality, due to the fact, that the message type is always "time stamped" by

<span id="page-21-2"></span>time stamping

*Description* Activates egress time stamping on a dedicated message object. Some HW does store once the

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_00186]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14) Ethernet Driver]. It is called by the AUTOSAR Ethernet Interface to achieve compatible

<span id="page-21-3"></span>**[CP\_SWS\_CanXL\_00123]** dThe service [CanXL\\_EnableEgressTimeStamp\(\)](#page-21-2) has

22 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

ETH\_MODE\_ACTIVE: the Rx/Tx communication of the controller

E\_NOT\_OK: controller mode could not be obtained

<span id="page-22-0"></span>**8.3.2 CanXL\_GetControllerMode**

*Service Name* CanXL\_GetControllerMode

<span id="page-22-3"></span>)

*Service ID [hex]* 0x1b

*Parameters (inout)* None

*Available via* CanXL.h

of the indexed controller.c

[\[CP\\_SWS\\_CanXL\\_00002\]](#page-11-5).

<span id="page-22-1"></span>**[CP\_SWS\_CanXL\_00129]**

*Upstream requirements:* [SRS\\_BSW\\_00369](#page-10-4)

Ethernet Driver].

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanXL\_GetControllerMode ( uint8 CtrlIdx,

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the communication state of the indexed controller

<span id="page-22-2"></span>Eth\_ModeType\* CtrlModePtr

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Parameters (out)* CtrlModePtr ETH\_MODE\_DOWN: the Rx/Tx communication of the controller is disabled

is enabled

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_91010]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14)

<span id="page-22-4"></span>**[CP\_SWS\_CanXL\_00046]** dThe function shall read the current communication state

The current communication state is set as described in [\[CP\\_SWS\\_CanXL\\_00113\]](#page-11-6) and

<span id="page-22-5"></span>**[CP\_SWS\_CanXL\_00047]** dIf development error detection is enabled: [CanXL\\_Get-](#page-22-2)[ControllerMode\(\)](#page-22-2) shall check the parameter [CtrlIdx](#page-22-3) for being valid. If the check fails, the function shall raise the development error [CANXL\\_E\\_PARAM\\_CONTROLLER](#page-17-5).c

dIf development error detection is enabled: [CanXL\\_GetControllerMode\(\)](#page-22-2) shall

23 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

raise the error [CANXL\\_E\\_UNINIT](#page-17-6) if the driver is not yet initialized.c

<span id="page-22-6"></span>**[CP\_SWS\_CanXL\_10017] Definition of API function CanXL\_GetControllerMode** d

<span id="page-23-1"></span>**8.3.3 CanXL\_GetCounterValues**

*Service Name* CanXL\_GetCounterValues

)

*Service ID [hex]* 0x14

*Parameters (inout)* None

*Available via* CanXL.h

CAN XL agnostic behavior.

<span id="page-23-2"></span>**8.3.4 CanXL\_GetCurrentTime**

*Service Name* CanXL\_GetCurrentTime (obsolete)

)

*Syntax* Std\_ReturnType CanXL\_GetCurrentTime ( uint8 CtrlIdx,

*Status:* OBSOLETE

c

d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanXL\_GetCounterValues ( uint8 CtrlIdx,

*Return value* Std\_ReturnType E\_OK: success

<span id="page-23-3"></span>Eth\_CounterType\* CounterPtr

values is described at Eth\_CounterType.

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Parameters (out)* CounterPtr counter values according to IETF RFC 1757, RFC 1643 and RFC 2233.

*Description* Reads a list with drop counter values of the corresponding controller. The meaning of these

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_00226]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14) Ethernet Driver]. It is called by the AUTOSAR Ethernet Interface to achieve compatible

<span id="page-23-4"></span>**[CP\_SWS\_CanXL\_00048]** dThe service [CanXL\\_GetCounterValues\(\)](#page-23-3) has no

functionality and shall always return E\_NOT\_OK without performing any action.c

<span id="page-23-6"></span>**[CP\_SWS\_CanXL\_10006] Definition of API function CanXL\_GetCurrentTime**

<span id="page-23-0"></span>5

24 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

TimeStampQualType\* timeQualPtr, TimeStampType\* timeStampPtr

E\_NOT\_OK: counter values read failure

<span id="page-23-5"></span>**[CP\_SWS\_CanXL\_10005] Definition of API function CanXL\_GetCounterValues** d

4

E\_NOT\_OK: failed

Important Note: Eth\_GetCurrentTime may be called within an exclusive area.

resolution is lower than the Eth\_TimeStampType resolution resp. range, than an the remaining

*Description* Returns a time value out of the HW registers according to the capability of the HW. Is the HW

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_00181]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14)

dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

dIf development error detection is enabled: the function shall check the parameter timeQualPtr and timeStampPtr for being valid. If the check fails, the function shall raise

dThe function shall be pre compile time configurable On/Off by the configuration pa-

dIf development error detection is enabled: [CanXL\\_GetCurrentTime\(\)](#page-23-0) shall raise

25 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

*Parameters (in)* CtrlIdx Index of the addresses controller.

*Return value* Std\_ReturnType E\_OK: successful

bits will be filled with 0.

**Tags:** atp.Status=obsolete

*Parameters (out)* timeQualPtr quality of HW time stamp, e.g. based on current drift timeStampPtr current time stamp

*Service ID [hex]* 0x16

*Parameters (inout)* None

*Available via* CanXL.h

<span id="page-24-0"></span>**[CP\_SWS\_CanXL\_00025]**

<span id="page-24-1"></span>**[CP\_SWS\_CanXL\_00026]**

<span id="page-24-2"></span>**[CP\_SWS\_CanXL\_00027]**

<span id="page-24-3"></span>**[CP\_SWS\_CanXL\_00028]**

[CANXL\\_E\\_PARAM\\_CONTROLLER](#page-17-5).c

the development error [CANXL\\_E\\_PARAM\\_POINTER](#page-17-7).c

the error [CANXL\\_E\\_UNINIT](#page-17-6) if the driver is not yet initialized.c

rameter [CanXLEthGlobalTimeSupport](#page-50-1).c

*Status:* OBSOLETE

*Status:* OBSOLETE

*Status:* OBSOLETE

*Status:* OBSOLETE

Ethernet Driver].

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

In case the Com-Stack is distributed across several partitions, the Can/Ethernet stack could reside in a different partition than the StbM module calling [CanXL\\_GetCur](#page-23-0)[rentTime\(\)](#page-23-0) (via EthIf\_GetCurrentTime()) API, means the call of [CanXL\\_-](#page-23-0)

dThe CAN XL module shall apply appropriate mechanisms to allow calls of [CanXL\\_-](#page-23-0) [GetCurrentTime\(\)](#page-23-0) from other partitions than its main function, e.g. by providing an

<span id="page-25-3"></span>**[CP\_SWS\_CanXL\_90000] Definition of API function CanXL\_GetCurrentTimeTu-**

ClkUnitIdx Index of the addressed clock unit to provide the time tuple

*Description* Reads the time tuple of the current time of the timestamp clock and the current time of the PHC

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_91017]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14)

26 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

E\_NOT\_OK:Current time not available

in an atomic operation. If no PHC is supported, the PHC value will be a copy of the timestamp

[GetCurrentTime\(\)](#page-23-0) could happen in another partition.

<span id="page-25-2"></span>**[CP\_SWS\_CanXL\_00029]**

<span id="page-25-1"></span>**8.3.5 CanXL\_GetCurrentTimeTuple**

*Service Name* CanXL\_GetCurrentTimeTuple (draft)

)

clock value.

**Tags:** atp.Status=draft

*Syntax* Std\_ReturnType CanXL\_GetCurrentTimeTuple ( uint8 CtrlIdx, uint8 ClkUnitIdx,

*Parameters (in)* CtrlIdx Index of the addressed controller

*Parameters (out)* currentTimeTuplePtr Current time provided as time tuple *Return value* Std\_ReturnType E\_OK: Current time successfully provided

<span id="page-25-0"></span>TimeTupleType currentTimeTuplePtr

*Status:* OBSOLETE

CAN XL satellite.c

*Status:* DRAFT

*Service ID [hex]* 0x22

*Parameters (inout)* None

*Available via* CanXL.h

Ethernet Driver].

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**ple**

d

c

dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

dIf development error detection is enabled: the function shall check the parameter ClkUnitIdx for being valid. If the check fails, the function shall raise the development

dIf development error detection is enabled: the function shall check the parameter currentTimeTuplePtr and currentTimeTuplePtr for being valid. If the check fails, the

dThe function shall be pre compile time configurable On/Off by the configuration pa-

dIf development error detection is enabled: [CanXL\\_GetCurrentTimeTuple\(\)](#page-25-0) shall

In case the Com-Stack is distributed across several partitions, the Can/Ethernet stack could reside in a different partition than the StbM module calling [CanXL\\_GetCur](#page-25-0)[rentTimeTuple\(\)](#page-25-0) (via EthIf\_GetCurrentTimeTuple()) API, means the call of

dThe CAN XL module shall apply appropriate mechanisms to allow calls of [CanXL\\_-](#page-25-0) [GetCurrentTimeTuple\(\)](#page-25-0) from other partitions than its main function, e.g. by pro-

27 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

function shall raise the development error [CANXL\\_E\\_PARAM\\_POINTER](#page-17-7).c

raise the error [CANXL\\_E\\_UNINIT](#page-17-6) if the driver is not yet initialized.c

[CanXL\\_GetCurrentTimeTuple\(\)](#page-25-0) could happen in another partition.

<span id="page-26-0"></span>**[CP\_SWS\_CanXL\_00133]**

<span id="page-26-1"></span>**[CP\_SWS\_CanXL\_00134]**

<span id="page-26-2"></span>**[CP\_SWS\_CanXL\_00135]**

<span id="page-26-3"></span>**[CP\_SWS\_CanXL\_00136]**

<span id="page-26-4"></span>**[CP\_SWS\_CanXL\_00137]**

<span id="page-26-5"></span>**[CP\_SWS\_CanXL\_00138]**

viding an CAN XL satellite.c

*Status:* DRAFT

[CANXL\\_E\\_PARAM\\_CONTROLLER](#page-17-5).c

error [CANXL\\_E\\_INV\\_CLKUNIT\\_IDX](#page-17-8).c

rameter [CanXLEthGlobalTimeSupport](#page-50-1).c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

<span id="page-27-0"></span>**8.3.6 CanXL\_GetEgressTimeStamp**

*Service Name* CanXL\_GetEgressTimeStamp

)

*Service ID [hex]* 0x18

*Parameters (inout)* None

*Available via* CanXL.h

Ethernet Driver].

initialized.c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanXL\_GetEgressTimeStamp ( uint8 CtrlIdx,

<span id="page-27-1"></span>Eth\_BufIdxType BufIdx,

*Parameters (in)* CtrlIdx Index of the addresses controller.

*Return value* Std\_ReturnType E\_OK: success

TxConfirmation() function.

raise the development error [CANXL\\_E\\_PARAM\\_CONTROLLER](#page-17-5).c

by the configuration parameter [CanXLEthGlobalTimeSupport](#page-50-1).c

TimeStampQualType\* timeQualPtr, TimeStampType\* timeStampPtr

*Parameters (out)* timeQualPtr quality of HW time stamp, e.g. based on current drift timeStampPtr current time stamp

**Stamp** d

<span id="page-27-6"></span>**[CP\_SWS\_CanXL\_10007] Definition of API function CanXL\_GetEgressTime**

BufIdx Index of the message buffer, where Application expects egress

E\_NOT\_OK: failed to read time stamp.

time stamping

*Description* Reads back the egress time stamp on a dedicated message object. It must be called within the

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_00190]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14)

<span id="page-27-2"></span>**[CP\_SWS\_CanXL\_00031]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-27-3"></span>**[CP\_SWS\_CanXL\_00032]** dIf development error detection is enabled: the function shall check the parameter timeQualPtr and timeStampPtr for being valid. If the check fails, the function shall raise the development error [CANXL\\_E\\_PARAM\\_POINTER](#page-17-7).c

<span id="page-27-5"></span>**[CP\_SWS\_CanXL\_00124]** dThe function shall be pre compile time configurable On/Off

<span id="page-27-4"></span>**[CP\_SWS\_CanXL\_00034]** dIf development error detection is enabled: [CanXL\\_GetE](#page-27-1)[gressTimeStamp\(\)](#page-27-1) shall raise the error [CANXL\\_E\\_UNINIT](#page-17-6) if the driver is not yet

28 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

<span id="page-28-0"></span>**8.3.7 CanXL\_GetIngressTimeStamp**

*Service Name* CanXL\_GetIngressTimeStamp

)

*Service ID [hex]* 0x19

*Parameters (inout)* None

*Available via* CanXL.h

Ethernet Driver].

[POINTER](#page-17-7).c

initialized.c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanXL\_GetIngressTimeStamp ( uint8 CtrlIdx,

*Parameters (in)* CtrlIdx Index of the addresses controller.

*Return value* Std\_ReturnType E\_OK: success

RxIndication() function.

raise the development error [CANXL\\_E\\_PARAM\\_CONTROLLER](#page-17-5).c

by the configuration parameter [CanXLEthGlobalTimeSupport](#page-50-1).c

<span id="page-28-1"></span>const Eth\_DataType\* DataPtr, TimeStampQualType\* timeQualPtr, TimeStampType\* timeStampPtr

*Parameters (out)* timeQualPtr quality of HW time stamp, e.g. based on current drift timeStampPtr current time stamp

**Stamp** d

<span id="page-28-6"></span>**[CP\_SWS\_CanXL\_10008] Definition of API function CanXL\_GetIngressTime**

DataPtr Pointer to the message buffer, where Application expects ingress

E\_NOT\_OK: failed to read time stamp.

time stamping

*Description* Reads back the ingress time stamp on a dedicated message object. It must be called within the

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_00195]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14)

<span id="page-28-2"></span>**[CP\_SWS\_CanXL\_00036]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-28-3"></span>**[CP\_SWS\_CanXL\_00037]** dIf development error detection is enabled: the function shall check the parameter DataPtr, timeQualPtr and timeStampPtr for being valid. If the check fails, the function shall raise the development error [CANXL\\_E\\_PARAM\\_-](#page-17-7)

<span id="page-28-5"></span>**[CP\_SWS\_CanXL\_00125]** dThe function shall be pre compile time configurable On/Off

<span id="page-28-4"></span>**[CP\_SWS\_CanXL\_00039]** dIf development error detection is enabled: [CanXL\\_Get-](#page-28-1)[IngressTimeStamp\(\)](#page-28-1) shall raise the error [CANXL\\_E\\_UNINIT](#page-17-6) if the driver is not yet

29 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

<span id="page-29-0"></span>**8.3.8 CanXL\_GetPhysAddr**

*Service ID [hex]* 0x25

*Parameters (inout)* None

*Available via* CanXL.h

Ethernet Driver].

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* CanXL\_GetPhysAddr

*Syntax* void CanXL\_GetPhysAddr (

)

*Return value* void None

indexed controller (see [CanXLEthPhysAddress](#page-52-0)).c

raise the development error [CANXL\\_E\\_PARAM\\_CONTROLLER](#page-17-5).c

shall raise the development error [CANXL\\_E\\_PARAM\\_POINTER](#page-17-7).c

<span id="page-29-1"></span>uint8 CtrlIdx, uint8\* PhysAddrPtr

<span id="page-29-6"></span>**[CP\_SWS\_CanXL\_10018] Definition of API function CanXL\_GetPhysAddr** d

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Description* Obtains the physical source address used by the indexed controller

*Parameters (out)* PhysAddrPtr Physical source address (MAC address) in network byte order.

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_00052]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14)

<span id="page-29-2"></span>**[CP\_SWS\_CanXL\_00040]** dThe function shall read the source address used by the

<span id="page-29-3"></span>**[CP\_SWS\_CanXL\_00042]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-29-4"></span>**[CP\_SWS\_CanXL\_00043]** dIf development error detection is enabled: the function shall check the parameter PhysAddrPtr for being valid. If the check fails, the function

<span id="page-29-5"></span>**[CP\_SWS\_CanXL\_00044]** dIf development error detection is enabled: [CanXL\\_Get-](#page-29-1)[PhysAddr\(\)](#page-29-1) shall raise the error [CANXL\\_E\\_UNINIT](#page-17-6) if the driver is not yet initialized.c

30 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

<span id="page-30-0"></span>**8.3.9 CanXL\_GetRxStats**

*Service ID [hex]* 0x15

*Parameters (inout)* None

*Available via* CanXL.h

CAN XL agnostic behavior.

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* CanXL\_GetRxStats

)

*Syntax* Std\_ReturnType CanXL\_GetRxStats ( uint8 CtrlIdx,

*Return value* Std\_ReturnType E\_OK: success

<span id="page-30-3"></span>**[CP\_SWS\_CanXL\_10009] Definition of API function CanXL\_GetRxStats** d

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Parameters (out)* RxStats List of values according to IETF RFC 2819 (Remote Network

*Description* Returns the following list according to IETF RFC2819, where the maximal possible value shall

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_00233]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14) Ethernet Driver]. It is called by the AUTOSAR Ethernet Interface to achieve compatible

<span id="page-30-2"></span>**[CP\_SWS\_CanXL\_00020]** dThe service [CanXL\\_GetRxStats\(\)](#page-30-1) has no functionality

31 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

and shall always return E\_NOT\_OK without performing any action.c

Monitoring Management Information Base)

denote an invalid value, e.g. if this counter is not available: 1. etherStatsDropEvents 2. ether StatsOctets 3. etherStatsPkts 4. etherStatsBroadcastPkts 5. etherStatsMulticastPkts 6. ether StatsCrcAlignErrors 7. etherStatsUndersizePkts 8. etherStatsOversizePkts 9. etherStats Fragments 10. etherStatsJabbers 11. etherStatsCollisions 12. etherStatsPkts64Octets 13.

Pkts256to511Octets 16. etherStatsPkts512to1023Octets 17. etherStatsPkts1024to1518Octets

etherStatsPkts65to127Octets 14. etherStatsPkts128to255Octets 15. etherStats

E\_NOT\_OK: drop counter could not be obtained

<span id="page-30-1"></span>Eth\_RxStatsType\* RxStats

<span id="page-31-0"></span>**8.3.10 CanXL\_GetTxErrorCounterValues**

*Service Name* CanXL\_GetTxErrorCounterValues

)

*Return value* Std\_ReturnType E\_OK: success,

*Service ID [hex]* 0x1d

*Parameters (inout)* None

*Available via* CanXL.h

CAN XL agnostic behavior.

<span id="page-31-1"></span>**8.3.11 CanXL\_GetTxStats**

*Service ID [hex]* 0x1c

*Service Name* CanXL\_GetTxStats

)

*Syntax* Std\_ReturnType CanXL\_GetTxStats ( uint8 CtrlIdx,

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanXL\_GetTxErrorCounterValues ( uint8 CtrlIdx,

**Values** d

c

tion.c

<span id="page-31-5"></span>**[CP\_SWS\_CanXL\_10010] Definition of API function CanXL\_GetTxErrorCounter**

<span id="page-31-2"></span>Eth\_TxErrorCounterValuesType\* TxErrorCounterValues

transmission.

E\_NOTOK: Tx-statistics could not be obtained

with Eth\_TxErrorCounterValuesType, where the maximal possible value shall denote an invalid

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Parameters (out)* TxErrorCounterValues List of values to read statistic error counter values for

value, e.g. this counter is not available.

*Description* Returns the list of Transmission Error Counters out of IETF RFC1213 and RFC1643 defined

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_91006]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14) Ethernet Driver]. It is called by the AUTOSAR Ethernet Interface to achieve compatible

<span id="page-31-4"></span>**[CP\_SWS\_CanXL\_00021]** dThe service [CanXL\\_GetTxErrorCounterValues\(\)](#page-31-2) has no functionality and shall always return E\_NOT\_OK without performing any ac-

<span id="page-31-6"></span>**[CP\_SWS\_CanXL\_10011] Definition of API function CanXL\_GetTxStats** d

5

32 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

<span id="page-31-3"></span>Eth\_TxStatsType\* TxStats

4

*Description* Returns the list of Transmission Statistics out of IETF RFC1213 defined with Eth\_TxStatsType,

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_91005]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14) Ethernet Driver]. It is called by the AUTOSAR Ethernet Interface to achieve compatible

<span id="page-32-3"></span>**[CP\_SWS\_CanXL\_00022]** dThe service [CanXL\\_GetTxStats\(\)](#page-31-3) has no functionality

<span id="page-32-4"></span>**[CP\_SWS\_CanXL\_10012] Definition of API function CanXL\_ProvideTxBuffer** d

and shall always return E\_NOT\_OK without performing any action.c

*Syntax* BufReq\_ReturnType CanXL\_ProvideTxBuffer ( uint8 CtrlIdx, uint8 Priority,

> uint8\*\* BufPtr, uint16\* LenBytePtr

<span id="page-32-2"></span>Eth\_BufIdxType\* BufIdxPtr,

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Parameters (inout)* LenBytePtr In: desired length in bytes, out: granted length in bytes

BufPtr Pointer to the granted buffer 5

Priority Frame priority for transmit buffer queue selection

requests

33 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

<span id="page-32-1"></span>BufIdxPtr Index to the granted buffer resource. To be used for subsequent

E\_NOTOK: Tx-statistics could not be obtained

where the maximal possible value shall denote an invalid value, e.g. this counter is not available.

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Parameters (out)* TxStats List of values to read statistic values for transmission.

*Return value* Std\_ReturnType E\_OK: success,

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None

*Available via* CanXL.h

CAN XL agnostic behavior.

<span id="page-32-0"></span>**8.3.12 CanXL\_ProvideTxBuffer**

*Service Name* CanXL\_ProvideTxBuffer

)

*Service ID [hex]* 0x24

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

c

4

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_00077]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14)

<span id="page-33-1"></span>**[CP\_SWS\_CanXL\_00058]** dThe function shall provide a transmit buffer resource. The CAN XL Driver shall lock the buffer until it receives a subsequent call of [CanXL\\_-](#page-38-1)

<span id="page-33-2"></span>**[CP\_SWS\_CanXL\_00059]** dIn case a matching configuration for parameter Priority exists in [CanXLEthEgressFifoIdx](#page-54-0) of the controller, the contained parameter [CanXLEthEgressFifoCanXLPriority](#page-53-1) and [CanXLEthEgressFifoCanXLQueue](#page-54-1) shall be used. Otherwise the defaults [CanXLCtrlEthDefaultPriority](#page-51-0) and

dThe returned buffer index value of type Eth\_BufIdxType shall be greater than 2<sup>16</sup>-1.

• 0x00 00 00 00 ... 0x00 00 FF FF: reserved for [TxHandleId](#page-40-4) of [CanXL\\_Immedi-](#page-40-0)

Note: Constraining the buffer index is needed, since [TxHandleId](#page-40-4) of [CanXL\\_Imme](#page-40-0)[diateTransmit](#page-40-0) used for direct data provision (used as PDU-ID) and [BufIdxPtr](#page-32-1) of [CanXL\\_ProvideTxBuffer](#page-32-2) used for indirect data provision could overlap. EthIf need an unambiguous id (non-overlapping value range) that corresponds to a transmission request, to idenfy the affected tranmssion request for transmission confirmation via

34 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

[Transmit\(\)](#page-38-1) service with the buffer index returned in the BufIdxPtr parameter.c

<span id="page-33-0"></span>**[CP\_SWS\_CanXL\_00139] Value range of the returned buffer index**

*Description* Provides access to a transmit buffer of the queue related to the specified priority

BUFREQ\_E\_NOT\_OK: request not accepted. BUFREQ\_E\_BUSY: all buffers in use BUFREQ\_E\_OVFL: requested buffer too large

*Return value* BufReq\_ReturnType BUFREQ\_OK: success

*Available via* CanXL.h

[CanXLEthDefaultQueue](#page-51-1) do apply.c

*Upstream requirements:* [SRS\\_Eth\\_00188](#page-10-5)

The value range for the buffer index shall be:

• 0x00 01 00 00 ... 0xFF FF FF FF: valid

*Status:* DRAFT

[ateTransmit](#page-40-0)

EthIf\_TxConfirmation.

c

Ethernet Driver].

c

<span id="page-34-3"></span>**[CP\_SWS\_CanXL\_00060]** dIf a buffer requested with [CanXL\\_ProvideTxBuffer\(\)](#page-32-2) that is larger than the available buffer length, the buffer shall not be locked but return

<span id="page-34-4"></span>**[CP\_SWS\_CanXL\_00061]** dIf all available buffers are in use the component shall re-

<span id="page-34-5"></span>**[CP\_SWS\_CanXL\_00063]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-34-6"></span>**[CP\_SWS\_CanXL\_00064]** dIf development error detection is enabled: the function shall check the parameter BufIdxPtr for being valid. If the check fails, the function shall

<span id="page-34-7"></span>**[CP\_SWS\_CanXL\_00065]** dIf development error detection is enabled: the function shall check the parameter BufPtr for being valid. If the check fails, the function shall

<span id="page-34-8"></span>**[CP\_SWS\_CanXL\_00066]** dIf development error detection is enabled: the function shall check the parameter LenBytePtr for being valid. If the check fails, the function

<span id="page-34-9"></span>**[CP\_SWS\_CanXL\_00067]** dIf development error detection is enabled: [CanXL\\_-](#page-32-2) [ProvideTxBuffer\(\)](#page-32-2) shall raise the error [CANXL\\_E\\_UNINIT](#page-17-6) if the driver is not yet

<span id="page-34-2"></span>**[SWS\_CanXL\_91000] Definition of API function CanXL\_ReleaseRxBuffer**

<span id="page-34-0"></span>5

35 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

raise the development error [CANXL\\_E\\_PARAM\\_CONTROLLER](#page-17-5).c

raise the development error [CANXL\\_E\\_PARAM\\_POINTER](#page-17-7).c

raise the development error [CANXL\\_E\\_PARAM\\_POINTER](#page-17-7).c

shall raise the development error [CANXL\\_E\\_PARAM\\_POINTER](#page-17-7).c

the available length and BUFREQ\_E\_OVFL.c

turn BUFREQ\_E\_BUSY.c

initialized.c

d

<span id="page-34-1"></span>**8.3.13 CanXL\_ReleaseRxBuffer**

*Status:* DRAFT

*Service ID [hex]* 0x27

*Upstream requirements:* [SRS\\_Eth\\_00172](#page-10-6)

*Service Name* CanXL\_ReleaseRxBuffer (draft) *Syntax* void CanXL\_ReleaseRxBuffer (

)

uint8 CtrlIdx,

Eth\_BufIdxType RxHandleId

4

*Description* Indication from the upper layer to release the reception buffer (ingress queue element) of the

Note: [CanXL\\_ReleaseRxBuffer\(\)](#page-34-0) could be called in context of an EthIf\_-

<span id="page-35-2"></span>**[CP\_SWS\_CanXL\_10020] Definition of API function CanXL\_Receive** d

Eth\_RxStatusType\* RxStatusPtr

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver QueueIdx Specifies the related queue

*Parameters (out)* RxStatusPtr Indicates whether a frame has been received and if so, whether

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_00095]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14)

36 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

more frames are available for the related queue.

*Reentrancy* Reentrant for different queues. Non Reentrant for the same queue.

RxHandleId Unique receive handle id provided by the Ethernet Driver in a

element per physical Ethernet controller

previous call of EthIf\_RxIndication, to identify the ingress queue

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

RxIndication() call

<span id="page-35-0"></span>**8.3.14 CanXL\_Receive**

*Service ID [hex]* 0x1f

*Parameters (inout)* None

*Return value* None

Ethernet Driver].

c

*Available via* CanXL.h

*Sync/Async* Synchronous

*Service Name* CanXL\_Receive

*Syntax* void CanXL\_Receive (

)

*Description* Receive a frame from the related queue.

c

*Reentrancy* Reentrant for different Rx handle ids and Ctrl indexes

given physical Ethernet controller.

**Tags:** atp.Status=draft

<span id="page-35-1"></span>uint8 CtrlIdx, uint8 QueueIdx,

<span id="page-36-3"></span>**[CP\_SWS\_CanXL\_00068]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-36-4"></span>**[CP\_SWS\_CanXL\_00069]** dThe function shall read the next frame from the receive buffers of the corresponding queue referenced by parameter FifoIdx. The function passes the received frame to the Ethernet interface using the callback function EthIf\_RxIndication() and indicates if there are more frames in the receive

<span id="page-36-5"></span>**[CP\_SWS\_CanXL\_00132]** dIf development error detection is enabled: [CanXL\\_Re](#page-35-1)[ceive\(\)](#page-35-1) shall raise the error [CANXL\\_E\\_UNINIT](#page-17-6) if the driver is not yet initialized.c

<span id="page-36-6"></span>**[CP\_SWS\_CanXL\_10016] Definition of API function CanXL\_SetControllerMode** d

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

controller

controller

*Description* Enables / Disables Rx/Tx communication of the indexed controller. The result is reported

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_91009]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14)

<span id="page-36-2"></span>**[CP\_SWS\_CanXL\_00023]** dThe function shall store the current communication state

37 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

of the indexed controller without influencing the CAN XL controller hardware.c

asynchronously via EthIf\_CtrlModeIndication.

CtrlMode ETH\_MODE\_DOWN: Disable Rx/Tx communication of the

E\_NOT\_OK: Service denied

ETH\_MODE\_ACTIVE: Enable Rx/Tx communication of the

raise the development error [CANXL\\_E\\_PARAM\\_CONTROLLER](#page-17-5).c

buffers.c

<span id="page-36-1"></span>**8.3.15 CanXL\_SetControllerMode**

*Service Name* CanXL\_SetControllerMode

<span id="page-36-0"></span>)

*Service ID [hex]* 0x1a

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanXL.h

Ethernet Driver].

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanXL\_SetControllerMode ( uint8 CtrlIdx, Eth\_ModeType CtrlMode

*Return value* Std\_ReturnType E\_OK: Service accepted

<span id="page-37-2"></span>**[CP\_SWS\_CanXL\_00024]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-37-5"></span>**[CP\_SWS\_CanXL\_00130]** dIf development error detection is enabled: [CanXL\\_Set-](#page-36-0)[ControllerMode\(\)](#page-36-0) shall raise the error [CANXL\\_E\\_UNINIT](#page-17-6) if the driver is not yet

<span id="page-37-6"></span>**[CP\_SWS\_CanXL\_10015] Definition of API function CanXL\_SetPhysAddr** d

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver.

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_00151]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14)

<span id="page-37-3"></span>**[CP\_SWS\_CanXL\_00073]** dThe function shall update the source address used by the

<span id="page-37-4"></span>**[CP\_SWS\_CanXL\_00075]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

38 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

PhysAddrPtr Pointer to memory containing the physical source address (MAC address) in network byte order.

raise the development error [CANXL\\_E\\_PARAM\\_CONTROLLER](#page-17-5).c

See also [Section](#page-11-3) [7.2.1.](#page-11-3)

<span id="page-37-0"></span>**8.3.16 CanXL\_SetPhysAddr**

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanXL.h

Ethernet Driver].

c

*Sync/Async* Synchronous

*Service Name* CanXL\_SetPhysAddr

*Syntax* void CanXL\_SetPhysAddr (

)

<span id="page-37-1"></span>uint8 CtrlIdx,

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

*Description* Sets the physical source address used by the indexed controller

indexed controller (see [CanXLEthPhysAddress](#page-52-0)).c

raise the development error [CANXL\\_E\\_PARAM\\_CONTROLLER](#page-17-5).c

const uint8\* PhysAddrPtr

initialized.c

<span id="page-38-2"></span>**[CP\_SWS\_CanXL\_00076]** dIf development error detection is enabled: the function shall check the parameter PhysAddrPtr for being valid. If the check fails, the function

<span id="page-38-3"></span>**[CP\_SWS\_CanXL\_00077]** dIf development error detection is enabled: [CanXL\\_Set-](#page-37-1)[PhysAddr\(\)](#page-37-1) shall raise the error [CANXL\\_E\\_UNINIT](#page-17-6) if the driver is not yet initialized.c

CtrlIdx Index of the controller within the context of the Driver

PhysAddrPtr Physical target address (MAC address) in network byte order

E\_NOT\_OK: transmission failed

BufIdx Index of the buffer resource FrameType Ethernet frame type

LenByte Data length in byte

TxConfirmation Activates transmission confirmation

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_00087]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14)

<span id="page-38-4"></span>**[CP\_SWS\_CanXL\_00078]** dThe function shall build the Ethernet header with the given physical target address (MAC address) and trigger the transmission of a previously

39 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

<span id="page-38-5"></span>**[CP\_SWS\_CanXL\_10003] Definition of API function CanXL\_Transmit** d

shall raise the development error [CANXL\\_E\\_PARAM\\_POINTER](#page-17-7).c

<span id="page-38-0"></span>**8.3.17 CanXL\_Transmit**

*Service ID [hex]* 0x1e

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanXL.h

Ethernet Driver].

filled transmit buffer.c

*Parameters (in)*

c

*Sync/Async* Synchronous

*Service Name* CanXL\_Transmit

*Syntax* Std\_ReturnType CanXL\_Transmit (

)

<span id="page-38-1"></span>uint8 CtrlIdx,

uint16 LenByte,

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

*Return value* Std\_ReturnType E\_OK: success

*Description* Triggers transmission of a previously filled transmit buffer

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType , boolean TxConfirmation,

const uint8\* PhysAddrPtr

After transmission, the driver needs to release the allocated buffer. It is up to the implementation when the actual buffer release shall occur, e.g. within the context of the CanXL\_TxConfirmation, the Can\_MainFunction, or during the next

Note: Each successful transmission results in a SDU Type 05h (mapped tunneled

<span id="page-39-0"></span>**[CP\_SWS\_CanXL\_00081]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-39-1"></span>**[CP\_SWS\_CanXL\_00082]** dIf development error detection is enabled: the function shall check the parameter BufIdx for being valid. If the check fails, the function shall

<span id="page-39-2"></span>**[CP\_SWS\_CanXL\_00083]** dIf development error detection is enabled: the function shall check the parameter PhysAddrPtr for being valid. If the check fails, the function

<span id="page-39-3"></span>**[CP\_SWS\_CanXL\_00084]** dIf development error detection is enabled: the function shall check the controller mode for being active. If the check fails, the function shall

<span id="page-39-4"></span>**[CP\_SWS\_CanXL\_00085]** d[CanXL\\_Transmit\(\)](#page-38-1) shall return E\_NOT\_OK if it is called

<span id="page-39-5"></span>**[CP\_SWS\_CanXL\_00131]** dIf development error detection is enabled: [CanXL\\_-](#page-38-1) [Transmit\(\)](#page-38-1) shall raise the error [CANXL\\_E\\_UNINIT](#page-17-6) if the driver is not yet initialized.c

40 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

802.3 Ethernet frames) [XLFF](#page-6-2) on the CAN XL pyhsical bus.

raise the development error [CANXL\\_E\\_PARAM\\_CONTROLLER](#page-17-5).c

shall raise the development error [CANXL\\_E\\_PARAM\\_POINTER](#page-17-7).c

raise the development error [CANXL\\_E\\_INV\\_PARAM](#page-17-9).c

raise the development error [CANXL\\_E\\_INV\\_MODE](#page-17-10).c

withour a prior call to [CanXL\\_ProvideTxBuffer\(\)](#page-32-2).c

CanXL\_ProvideTxBuffer.

<span id="page-40-1"></span>**8.3.18 CanXL\_ImmediateTransmit**

*Upstream requirements:* [SRS\\_Eth\\_00173](#page-10-7)

*Service Name* CanXL\_ImmediateTransmit (draft)

)

*Syntax* Std\_ReturnType CanXL\_ImmediateTransmit ( uint8 CtrlIdx,

uint8 Priority,

*Reentrancy* Reentrant for different Tx handle ids and Ctrl indexes

**Tags:** atp.Status=draft

uint8\* PayloadPtr, uint16 PayloadLength

<span id="page-40-0"></span>Eth\_BufIdxType TxHandleId,

ListElemStructType\* HeaderListPtr,

Priority Ethernet frame VLAN-priority

*Description* Request transmission of an Ethernet frame, where each upper layer a header part as element

<span id="page-40-6"></span>**[CP\_SWS\_CanXL\_10014] Definition of API function CanXL\_TxConfirmation** d

<span id="page-40-5"></span>5

41 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

PayloadLength Length of the payload

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

CtrlIdx Index of the controller within the context of the Driver

PayloadPtr Pointer to the payload of the Ethernet frame

<span id="page-40-4"></span>TxHandleId Unique transmit handle id provided by the Ethernet Interface, to

E\_NOT\_OK:Transmit request has been rejected.

HeaderListPtr Pointer to first Ethernet frame header of a single linked list.

of a single linked list. All headers together with the payload form an entire Ethernet frame

identify the transmission request per physical Ethernet controller

*Status:* DRAFT

*Service ID [hex]* 0x26

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Service ID [hex]* 0x28

<span id="page-40-2"></span>**8.3.19 CanXL\_TxConfirmation**

*Service Name* CanXL\_TxConfirmation

*Syntax* void CanXL\_TxConfirmation (

)

uint8 CtrlIdx

c

*Parameters (in)*

*Sync/Async* Synchronous

d

<span id="page-40-3"></span>**[SWS\_CanXL\_91002] Definition of API function CanXL\_ImmediateTransmit**

4

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_00100]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14)

<span id="page-41-0"></span>**[CP\_SWS\_CanXL\_00086]** dThe function shall check all filled transmit buffers for successful transmission. The function issues transmit confirmation for each transmitted frame using the callback function EthIf\_TxConfirmation() if requested by the

<span id="page-41-1"></span>**[CP\_SWS\_CanXL\_00087]** dIf transmission confirmation was enabled by a previous

<span id="page-41-2"></span>**[CP\_SWS\_CanXL\_00089]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-41-3"></span>**[CP\_SWS\_CanXL\_00090]** dIf development error detection is enabled: the function shall check the controller mode for being active. If the check fails, the function shall

<span id="page-41-4"></span>**[CP\_SWS\_CanXL\_00091]** dIf development error detection is enabled: [CanXL\\_Tx-](#page-40-5)[Confirmation\(\)](#page-40-5) shall raise the error [CANXL\\_E\\_UNINIT](#page-17-6) if the driver is not yet initial-

42 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

call to [CanXL\\_Transmit\(\)](#page-38-1) the function shall release the buffer resource.c

raise the development error [CANXL\\_E\\_PARAM\\_CONTROLLER](#page-17-5).c

raise the development error [CANXL\\_E\\_INV\\_MODE](#page-17-10).c

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Return value* void None *Description* Triggers frame transmission confirmation

previous call of [CanXL\\_Transmit\(\)](#page-38-1) service.c

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanXL.h

Ethernet Driver].

c

ized.c

<span id="page-42-0"></span>**8.3.20 CanXL\_UpdatePhysAddrFilter**

*Service Name* CanXL\_UpdatePhysAddrFilter

)

*Service ID [hex]* 0x23

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanXL.h

Ethernet Driver].

*Parameters (in)*

c

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType CanXL\_UpdatePhysAddrFilter ( uint8 CtrlIdx,

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

<span id="page-42-2"></span>const uint8\* PhysAddrPtr, Eth\_FilterActionType Action

*Return value* Std\_ReturnType E\_OK: filter was successfully changed

filter of the indexed controller in case it is available.c

**ter** d

<span id="page-42-5"></span>**[CP\_SWS\_CanXL\_10013] Definition of API function CanXL\_UpdatePhysAddrFil-**

CtrlIdx Index of the controller within the context of the Driver

Action Add or remove the address from the controllers filter.

*Description* Update the physical source address to/from the indexed controller filter. If the controller is not capable to do the filtering, the software has to do this.

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_00152]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14)

<span id="page-42-1"></span>**[CP\_SWS\_CanXL\_00092]** dThe function shall update the physical address receive

<span id="page-42-3"></span>**[CP\_SWS\_CanXL\_00096]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-42-4"></span>**[CP\_SWS\_CanXL\_00097]** dIf development error detection is enabled the function shall check the parameter PhysAddrPtr for being valid. If the check fails, the function

43 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

Note for [\[CP\\_SWS\\_CanXL\\_00092\]](#page-42-1): See [Section](#page-14-0) [7.3](#page-14-0) ["Reception Handling"](#page-14-0).

raise the development error [CANXL\\_E\\_PARAM\\_CONTROLLER](#page-17-5).c

shall raise the development error [CANXL\\_E\\_PARAM\\_POINTER](#page-17-7).c

PhysAddrPtr Pointer to memory containing the physical destination address

destination address of the layer 2 packet.

E\_NOT\_OK: filter could not be changed

(MAC address) in network byte order. This is the multicast

<span id="page-43-2"></span>**[CP\_SWS\_CanXL\_00098]** dIf development error detection is enabled: [CanXL\\_Up](#page-42-2)[datePhysAddrFilter\(\)](#page-42-2) shall raise the error [CANXL\\_E\\_UNINIT](#page-17-6) if the driver is not

Hth Information which HW-transmit handle shall be used for transmit.

PduInfo Pointer to SDU user memory, Data Length and Identifier.

transmission. It provides the CAN XL specific parameters besides the hardware handle and

Implicitly this is also the information about the controller to use because the Hth numbers are unique inside one hardware unit.

development error occurred CAN\_BUSY: No TX hardware buffer available or pre-emptive call of CanXL\_Write that can't be

implemented re-entrant (see Can\_ReturnType)

<span id="page-43-3"></span>**[CP\_SWS\_CanXL\_10002] Definition of API function CanXL\_Write** d

*Return value* Std\_ReturnType E\_OK: Write command has been accepted E\_NOT\_OK:

*Description* This function is called by CanIf to pass a CAN XL message to the CAN XL driver for

The function is the counterpart to Can\_Write() and expects additional [XLFF](#page-6-2) specific

While Can\_Write() is used to request the transmission of CAN 2.0/FD frames, this function is used to request the transmission of CAN XL frames with following SDU

SDU Type 05h (mapped tunneled 802.3 Ethernet frames) is not supported by this func-

44 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

actual PDU information.

parameters given by XLParams in the PduInfo.

• 01h (content based CAN XL frames)

• 03h (tunneled CAN 2.0/FD frames)

• further SDU Types defined in [\[2,](#page-7-4) CiA611-1]

tion and is exclusively used by [CanXL\\_Transmit\(\)](#page-38-1).

<span id="page-43-1"></span>Can\_HwHandleType Hth, [const CanXL\\_PduType\\*](#page-19-4) PduInfo

yet initialized.c

<span id="page-43-0"></span>**8.3.21 CanXL\_Write**

*Service Name* CanXL\_Write

*Sync/Async* Synchronous

*Service ID [hex]* 0x29

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanXL.h

*Parameters (in)*

c

Types:

*Syntax* Std\_ReturnType CanXL\_Write (

)

*Reentrancy* Reentrant for different Hth

For CAN 2.0 and CAN FD frames, a CanHardwareObject is configured as CAN HTH, while for CAN XL frames a CanXLHardwareObject is configured as CAN XL HTHs. A CanHardwareObject and a CanXLHardwareObject may share the same hardware

dWhen [CanXL\\_Write\(\)](#page-43-1) is called for transmitting a tunneled CAN 2.0/FD frame (SDU Type 03h), it is responsible to prepare the LLC data. Refer to [\[2,](#page-7-4) CiA611-1] for the

<span id="page-44-3"></span>**[CP\_SWS\_CanXL\_00126]** d[CanXL\\_Write\(\)](#page-43-1) shall accept a null pointer as SDU ( Can\_PduType.Can\_SduPtrType = NULL) if the trigger transmit API is enabled for

<span id="page-44-4"></span>**[CP\_SWS\_CanXL\_00127]** dIf the trigger transmit API is enabled for the hardware object, [CanXL\\_Write\(\)](#page-43-1) shall interpret a null pointer as SDU ( Can\_PduType.Can\_SduPtrType = NULL) as request for using the trigger transmit interface. If so and the hardware object is free, [CanXL\\_Write\(\)](#page-43-1) shall call CanIf\_- TriggerTransmit() with the total size of the allocated message buffer to acquire

The function first checks if the hardware transmit object that is identified by the HTH is

<span id="page-44-2"></span>**[CP\_SWS\_CanXL\_00103]** dThe function shall perform no actions if the hardware transmit object is busy with another transmit request for an L-PDU and shall return

dThe function shall return CAN\_BUSY if a preemptive call of [CanXL\\_Write\(\)](#page-43-1) has been issued, that could not be handled reentrant (i.e. a call with the same HTH).c

45 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

queue.

c

the PDU's data.c

CAN\_BUSY.c

<span id="page-44-0"></span>**[CP\_SWS\_CanXL\_00104]**

*Upstream requirements:* [SRS\\_BSW\\_00312](#page-10-8)

<span id="page-44-1"></span>**[CP\_SWS\_CanXL\_00121]**

*Upstream requirements:* [SRS\\_Can\\_02001](#page-10-1)

• DLC of tunneled CAN 2.0/FD frame

• ESI is always error active

• BRS is always disabled

structure. The LLC data byte 1 shall be assembled from:

For other SDU Types the SDU data is transferred directly to hardware.

this hardware object (CanTriggerTransmitEnable = TRUE).c

free and if another transmission request is ongoing for the same HTH.

<span id="page-45-6"></span>**[CP\_SWS\_CanXL\_00106]**

<span id="page-45-0"></span>**[CP\_SWS\_CanXL\_00107]**

<span id="page-45-2"></span>**[CP\_SWS\_CanXL\_00109]**

<span id="page-45-1"></span>**[CP\_SWS\_CanXL\_00108]**

<span id="page-45-4"></span>**[CP\_SWS\_CanXL\_00116]**

<span id="page-45-5"></span>**[CP\_SWS\_CanXL\_00119]**

<span id="page-45-3"></span>**[CP\_SWS\_CanXL\_00110]**

exceeding 2048.c

ter 5.c

Handle.c

*Upstream requirements:* [SRS\\_BSW\\_00369](#page-10-4)

[CANXL\\_E\\_UNINIT](#page-17-6) if the driver is not yet initialized.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-10-9) [SRS\\_BSW\\_00369](#page-10-4)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-10-9) [SRS\\_BSW\\_00369](#page-10-4)

[E\\_INV\\_PARAM](#page-17-9) if the given SduType has the value 05h.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-10-9) [SRS\\_BSW\\_00369](#page-10-4)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-10-9) [SRS\\_BSW\\_00369](#page-10-4)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-10-9) [SRS\\_BSW\\_00369](#page-10-4)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-10-9) [SRS\\_BSW\\_00369](#page-10-4)

[PARAM\\_POINTER](#page-17-7) if the parameter PduInfo is a null pointer.c

[E\\_INV\\_PARAM](#page-17-9) if PduInfo->XLParams->Vcid is larger than 255.c

dIf development error detection is enabled: [CanXL\\_Write\(\)](#page-43-1) shall raise the error

dIf development error detection is enabled: The function shall raise the error [CANXL\\_-](#page-17-11) [E\\_PARAM\\_HANDLE](#page-17-11) if the parameter Hth is not a configured CAN XL Hardware Transmit

dIf development error detection is enabled: The function shall raise the error [CANXL\\_-](#page-17-9)

dIf development error detection is enabled: If SDU Type has another value than 03h, the function shall raise the error [CANXL\\_E\\_PARAM\\_DATA\\_LENGTH](#page-17-12) if the length is 0 or

dIf development error detection is enabled: The function shall raise the error [CANXL\\_-](#page-17-9) [E\\_INV\\_PARAM](#page-17-9) if the PduInfo is inconsistent according to CiA 611-1 SDU types chap-

dIf development error detection is enabled: The function shall raise the error [CANXL\\_-](#page-17-9)

dIf development error detection is enabled: The function shall raise [CANXL\\_E\\_-](#page-17-7)

46 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

<span id="page-46-5"></span>**[CP\_SWS\_CanXL\_00112]**

<span id="page-46-0"></span>**8.4 Callback notifications**

<span id="page-46-1"></span>**8.5 Scheduled functions**

<span id="page-46-2"></span>**8.6 Expected interfaces**

<span id="page-46-3"></span>**8.6.1 Mandatory interfaces**

<span id="page-46-4"></span>**8.6.2 Optional interfaces**

tionality of the module.

ality of the module.

**CanXL** d

c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-10-9) [SRS\\_BSW\\_00369](#page-10-4)

[PARAM\\_POINTER](#page-17-7) if the XLParams pointer is a null pointer.c

Note: CAN XL Driver does not have additional callback notifications.

Note: CAN XL Driver does not have additional scheduled functions.

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

Note: This section defines all interfaces, which are required to fulfill the core function-

<span id="page-46-6"></span>**[CP\_SWS\_CanXL\_10022] Definition of mandatory interfaces required by module**

CanIf\_XLRxIndication CanIf.h This service indicates a successful reception of a

CanXLTrcv\_ReportErrorState CanXLTrcv.h Reports each change of the CAN error state.

Note: This section defines all interfaces, which are required to fulfill an optional func-

47 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

received CAN XL Rx L-PDU to the CanIf after passing all filters and validation checks. It provides the CAN XL specific parameters besides the hardware and actual L-PDU information.

dIf development error detection is enabled: The function shall raise [CANXL\\_E\\_-](#page-17-7)

out. Triggered by previous <EthDrv>\_SetController Mode call. Can directly be called within the trigger

received by the indexed controller

<span id="page-47-1"></span>**[CP\_SWS\_CanXL\_10021] Definition of optional interfaces requested by module**

EthIf\_CtrlModeIndication EthIf.h Called asynchronously when mode has been read

EthIf\_RxIndication EthIf.h Receive indication of an Ethernet frame which was

48 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

EthIf\_TxConfirmation EthIf.h Confirms frame transmission by the indexed

functions.

controller

*API Function Header File Description*

Note: CAN XL Driver does not use configurable interfaces.

**CanXL** d

c

<span id="page-47-0"></span>**8.6.3 Configurable interfaces**

<span id="page-48-0"></span>**9 Sequence diagrams**

net.

There are no sequence diagrams needed. The sequences do not differ to CAN/Ether-

49 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

<span id="page-49-0"></span>**10 Configuration specification**

<span id="page-49-1"></span>**10.1 How to read this chapter**

CAN XL Driver.

SWS\_BSWGeneral.

<span id="page-49-3"></span>**10.2.1 CanXLGeneral**

**Container Name** CanXLGeneral **Parent Container** CanGeneral

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-49-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-49-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

**[ECUC\_Can\_00524] Definition of EcucParamConfContainerDef CanXLGeneral** d

**Description** This container is specified in the SWS CAN XL Driver and contains global parameters

50 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

intend to leave Chapter [10.1](#page-49-1) in the specification to guarantee comprehension.

Chapter [10.4](#page-63-2) specifies published information of the module CAN XL Driver.

<span id="page-49-2"></span>**10.2 Containers and configuration parameters**

of the parameters are described in Chapter [7](#page-11-0) and Chapter [8.](#page-18-0)

<span id="page-49-4"></span>of the CAN XL Driver.

**Parameter Name Multiplicity ECUC ID**

[CanXLEthGlobalTimeSupport](#page-50-1) 1 [\[ECUC\\_Can\\_00525\]](#page-50-2)

<span id="page-50-2"></span>**[ECUC\_Can\_00525] Definition of EcucBooleanParamDef CanXLEthGlobalTime**

**Description** Enables/Disables the Global Time APIs for the Ethernet Interface used when hardware timestamping is supported by CAN controller.

**Link time** –

**Post-build time** –

**[ECUC\_Can\_00499] Definition of EcucParamConfContainerDef CanXLController**

**Pre-compile time** X All Variants

<span id="page-50-3"></span>channel. If this container is present, the CAN driver will provide the extended CanXL

**Description** This container is specified in the SWS CAN XL Driver and represents a CAN XL

**Link time** –

**Post-build time** –

**Parameter Name Multiplicity ECUC ID**

[CanXLEthEgressFifo](#page-53-2) 0..\* Represents a Fifo at the egress side. [CanXLEthIngressFifo](#page-55-1) 0..\* Represents a Fifo at the ingress side.

51 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Container Name Multiplicity Scope / Dependency**

[CanXLCtrlEthDefaultPriority](#page-51-0) 0..1 [\[ECUC\\_Can\\_00500\]](#page-51-2) [CanXLEthDefaultQueue](#page-51-1) 0..1 [\[ECUC\\_Can\\_00501\]](#page-51-3) [CanXLEthPhysAddress](#page-52-0) 0..1 [\[ECUC\\_Can\\_00506\]](#page-52-1) [CanXLEthEcucPartitionRef](#page-52-2) 0..1 [\[ECUC\\_Can\\_00511\]](#page-52-3)

<span id="page-50-1"></span>**Pre-compile time** X All Variants

**Support** d

c

d

**Parameter Name** CanXLEthGlobalTimeSupport

**Type** EcucBooleanParamDef

**Parent Container** [CanXLGeneral](#page-49-4)

**Scope / Dependency** scope: local

**Container Name** CanXLController **Parent Container** CanController

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

API.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

<span id="page-50-0"></span>**10.2.2 CanXLController**

**Value Configuration Class**

<span id="page-51-2"></span>**[ECUC\_Can\_00500] Definition of EcucIntegerParamDef CanXLCtrlEthDefaultPri-**

**Description** Defines the default CAN XL Priority ID to be used for outgoing tunneled Ethernet

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-51-3"></span>**[ECUC\_Can\_00501] Definition of EcucIntegerParamDef CanXLEthDefaultQueue**

**Description** Defines the default CAN XL Queue to be used for outgoing tunneled Ethernet frames.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

**Link time** –

52 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-51-1"></span>**Post-build time** X VARIANT-POST-BUILD

**ority** d

**Parameter Name** CanXLCtrlEthDefaultPriority

<span id="page-51-0"></span>frames.

**Parent Container** [CanXLController](#page-50-3)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanXLEthDefaultQueue **Parent Container** [CanXLController](#page-50-3)

**Type** EcucIntegerParamDef

<span id="page-52-1"></span>**[ECUC\_Can\_00506] Definition of EcucStringParamDef CanXLEthPhysAddress** d

**Description** Specifies the unique 48-bit physical address (MAC address) of the controller in network

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-52-3"></span>**[ECUC\_Can\_00511] Definition of EcucReferenceDef CanXLEthEcucPartitionRef**

**Description** Maps the Ethernet Interface access to the CAN XL controller to zero or one ECUC

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-52-4"></span>**[CP\_SWS\_CanXL\_00120]** dThe module shall operate as an independent instance in each of the partitions, means the called API will only target the partition it is called in.c

53 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** CanXLEthPhysAddress **Parent Container** [CanXLController](#page-50-3)

**Type** EcucStringParamDef

**Regular Expression** ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

**Multiplicity** 0..1

**Default value** – **Length** 17-17

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanXLEthEcucPartitionRef

**Type** Reference to EcucPartition

<span id="page-52-2"></span>partitions.

**Parent Container** [CanXLController](#page-50-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

<span id="page-52-0"></span>byte order.

<span id="page-53-4"></span>**[CP\_SWS\_CanXL\_CONSTR\_00001]** dIf CanEcucPartitionRef references one or more ECUC partitions, CanXLEthControllerEcucPartitionRef shall have a

Note: CanXLEthControllerEcucPartitionRef may reference a different parti-

**[ECUC\_Can\_00502] Definition of EcucParamConfContainerDef CanXLEthEgress**

**Link time** –

**Parameter Name Multiplicity ECUC ID**

[CanXLEthEgressFifoCanXLPriority](#page-53-1) 1 [\[ECUC\\_Can\\_00503\]](#page-53-3) [CanXLEthEgressFifoCanXLQueue](#page-54-1) 1 [\[ECUC\\_Can\\_00504\]](#page-54-2) [CanXLEthEgressFifoIdx](#page-54-0) 1 [\[ECUC\\_Can\\_00505\]](#page-54-3)

<span id="page-53-3"></span>**[ECUC\_Can\_00503] Definition of EcucIntegerParamDef CanXLEthEgressFifoCan**

**Description** Defines the CAN XL Priority ID to be used for outgoing tunneled Ethernet frames using

5

54 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-53-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

multiplicity of one and reference an ECUC partition as well.c

tion than any reference in CanEcucPartitionRef.

**Description** Represents a Fifo at the egress side.

**Parameter Name** CanXLEthEgressFifoCanXLPriority

<span id="page-53-1"></span>this FIFO.

**Parent Container** [CanXLEthEgressFifo](#page-53-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Range** 0 .. 65535

<span id="page-53-0"></span>**10.2.3 CanXLEthEgressFifo**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**XLPriority** d

c

**Container Name** CanXLEthEgressFifo **Parent Container** [CanXLController](#page-50-3)

**Fifo** d

4

<span id="page-54-2"></span>**[ECUC\_Can\_00504] Definition of EcucIntegerParamDef CanXLEthEgressFifoCan**

**Description** Defines the CAN XL Queue to be used for outgoing tunneled Ethernet frames using

**Link time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

withAuto = true

**Link time** –

55 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

<span id="page-54-3"></span>**[ECUC\_Can\_00505] Definition of EcucIntegerParamDef CanXLEthEgressFifoIdx**

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-54-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Scope / Dependency** scope: local

**Parameter Name** CanXLEthEgressFifoCanXLQueue

<span id="page-54-1"></span>this FIFO.

**Parent Container** [CanXLEthEgressFifo](#page-53-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanXLEthEgressFifoIdx **Parent Container** [CanXLEthEgressFifo](#page-53-2) **Description** Egress Fifo index.

c

c

d

c

**XLQueue** d

<span id="page-55-0"></span>**10.2.4 CanXLEthIngressFifo**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**CanXLQueue** d

c

c

**Container Name** CanXLEthIngressFifo **Parent Container** [CanXLController](#page-50-3)

**Description** Represents a Fifo at the ingress side.

**Parameter Name** CanXLEthIngressFifoCanXLQueue

<span id="page-55-2"></span>this FIFO.

**Parent Container** [CanXLEthIngressFifo](#page-55-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Fifo** d

**[ECUC\_Can\_00507] Definition of EcucParamConfContainerDef CanXLEthIngress**

**Link time** –

**Parameter Name Multiplicity ECUC ID**

[CanXLEthIngressFifoCanXLQueue](#page-55-2) 1 [\[ECUC\\_Can\\_00509\]](#page-55-3) [CanXLEthIngressFifoIdx](#page-56-1) 1 [\[ECUC\\_Can\\_00508\]](#page-56-2) [CanXLEthIngressFifoVcid](#page-56-3) 0..\* [\[ECUC\\_Can\\_00510\]](#page-56-4)

<span id="page-55-3"></span>**[ECUC\_Can\_00509] Definition of EcucIntegerParamDef CanXLEthIngressFifo**

**Description** Defines the CAN XL Queue to be used for incoming tunneled Ethernet frames using

**Link time** –

56 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-55-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-56-2"></span>**[ECUC\_Can\_00508] Definition of EcucIntegerParamDef CanXLEthIngressFifoIdx**

<span id="page-56-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

withAuto = true

<span id="page-56-3"></span>accepted.

**Link time** –

<span id="page-56-4"></span>**[ECUC\_Can\_00510] Definition of EcucIntegerParamDef CanXLEthIngressFifo**

**Description** Configures a VCID to be accepted by this FIFO. If not present, all VCIDs shall be

**Link time** –

**Link time** –

**[ECUC\_Can\_00512] Definition of EcucParamConfContainerDef CanXLBaudrate**

57 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

d

c

c

**Config** d

**Vcid** d

**Parameter Name** CanXLEthIngressFifoIdx **Parent Container** [CanXLEthIngressFifo](#page-55-1) **Description** Ingress Fifo index.

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-56-0"></span>**10.2.5 CanXLBaudrateConfig**

**Parameter Name** CanXLEthIngressFifoVcid **Parent Container** [CanXLEthIngressFifo](#page-55-1)

**Type** EcucIntegerParamDef

**Container Name** CanXLBaudrateConfig **Parent Container** CanControllerBaudrateConfig

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** CanXLBaudRate **Parent Container** [CanXLBaudrateConfig](#page-57-2)

**Type** EcucFloatParamDef

**Range** [0 .. 20000]

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

c

c

frame.

**Parameter Name Multiplicity ECUC ID**

[CanXLBaudRate](#page-57-0) 1 [\[ECUC\\_Can\\_00513\]](#page-57-1) [CanXLErrorSignaling](#page-58-0) 1 [\[ECUC\\_Can\\_00523\]](#page-58-1) [CanXLPropSeg](#page-58-2) 1 [\[ECUC\\_Can\\_00517\]](#page-58-3) [CanXLPwmL](#page-58-4) 1 [\[ECUC\\_Can\\_00514\]](#page-58-5) [CanXLPwmO](#page-59-0) 1 [\[ECUC\\_Can\\_00516\]](#page-59-1) [CanXLPwmS](#page-59-2) 1 [\[ECUC\\_Can\\_00515\]](#page-59-3) [CanXLSeg1](#page-59-4) 1 [\[ECUC\\_Can\\_00518\]](#page-59-5) [CanXLSeg2](#page-60-0) 1 [\[ECUC\\_Can\\_00519\]](#page-60-1) [CanXLSspOffset](#page-60-2) 0..1 [\[ECUC\\_Can\\_00521\]](#page-60-3) [CanXLSyncJumpWidth](#page-61-1) 1 [\[ECUC\\_Can\\_00520\]](#page-61-2) [CanXLTrcvPwmMode](#page-61-3) 1 [\[ECUC\\_Can\\_00522\]](#page-61-4)

<span id="page-57-1"></span>**[ECUC\_Can\_00513] Definition of EcucFloatParamDef CanXLBaudRate** d

error flag can safely destroy a CAN XL frame.

**Link time** –

58 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Description** Specifies the data segment baud rate of the controller in kbps.

**Description** This container is specified in the SWS CAN XL Driver and contains bit timing related

**Link time** –

<span id="page-57-2"></span>configuration parameters of the CAN controller(s) for payload and CRC of a CAN XL

<span id="page-57-0"></span>Note: The CAN XL baudrate should be at least twice the nominal bitrate so that an

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: Has to be at least twice as high as CanControllerBaudRate.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-58-1"></span>**[ECUC\_Can\_00523] Definition of EcucBooleanParamDef CanXLErrorSignaling** d

**Link time** –

<span id="page-58-3"></span>**[ECUC\_Can\_00517] Definition of EcucIntegerParamDef CanXLPropSeg** d

**Link time** –

<span id="page-58-5"></span>**[ECUC\_Can\_00514] Definition of EcucIntegerParamDef CanXLPwmL** d

**Link time** –

5

59 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

<span id="page-58-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-58-4"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-58-2"></span>dependency: Only relevant if CanXLTrcvPwmMode is disabled.

**Parameter Name** CanXLErrorSignaling **Parent Container** [CanXLBaudrateConfig](#page-57-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanXLPropSeg **Parent Container** [CanXLBaudrateConfig](#page-57-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanXLPwmL

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Parent Container** [CanXLBaudrateConfig](#page-57-2)

**Type** EcucIntegerParamDef

**Description** Specifies the PWM long phase length.

**Value Configuration Class**

c

c

**Description** Specifies if error signaling shall be enabled.

**Description** Specifies propagation delay in time quantas.

<span id="page-59-0"></span>4

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-59-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-59-1"></span>**[ECUC\_Can\_00516] Definition of EcucIntegerParamDef CanXLPwmO** d

**Link time** –

<span id="page-59-3"></span>**[ECUC\_Can\_00515] Definition of EcucIntegerParamDef CanXLPwmS** d

**Link time** –

<span id="page-59-5"></span>**[ECUC\_Can\_00518] Definition of EcucIntegerParamDef CanXLSeg1** d

<span id="page-59-4"></span>5

60 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Scope / Dependency** scope: local

**Parameter Name** CanXLPwmO

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanXLPwmS

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanXLSeg1

**Multiplicity** 1

**Parent Container** [CanXLBaudrateConfig](#page-57-2)

**Type** EcucIntegerParamDef

**Description** Specifies phase segment 1 in time quantas.

**Parent Container** [CanXLBaudrateConfig](#page-57-2)

**Type** EcucIntegerParamDef

**Description** Specifies the PWM short phase length.

**Parent Container** [CanXLBaudrateConfig](#page-57-2)

**Type** EcucIntegerParamDef

**Description** Specifies the PWM time offset.

c

c

c

4

**Link time** –

<span id="page-60-1"></span>**[ECUC\_Can\_00519] Definition of EcucIntegerParamDef CanXLSeg2** d

**Link time** –

<span id="page-60-3"></span>**[ECUC\_Can\_00521] Definition of EcucIntegerParamDef CanXLSspOffset** d

See ECUC\_Can\_00494 for details.

**Link time** –

5

61 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE **Link time** –

**Description** Specifies the Transmitter Delay Compensation Offset in minimum time quanta. If this

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-60-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-60-2"></span>parameter is configured, the Transmitter Delay Compensation is done by measurement of the CAN controller. If not specified, Transmitter Delay Compensation is disabled.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanXLSeg2

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanXLSspOffset **Parent Container** [CanXLBaudrateConfig](#page-57-2)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Parent Container** [CanXLBaudrateConfig](#page-57-2)

**Type** EcucIntegerParamDef

**Description** Specifies phase segment 2 in time quantas.

**Value Configuration Class**

c

c

<span id="page-61-1"></span>4

<span id="page-61-2"></span>**[ECUC\_Can\_00520] Definition of EcucIntegerParamDef CanXLSyncJumpWidth** d

**Description** Specifies the synchronization jump width for the controller in time quantas.

**Link time** –

<span id="page-61-4"></span>**[ECUC\_Can\_00522] Definition of EcucBooleanParamDef CanXLTrcvPwmMode** d

**Link time** –

**[ECUC\_Can\_00526] Definition of EcucParamConfContainerDef CanXLHardware**

62 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Description** Specifies if the transceiver shall be set to the PWM mode.

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanXLTrcvPwmMode **Parent Container** [CanXLBaudrateConfig](#page-57-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-61-0"></span>**10.2.6 CanXLHardwareObject**

**Value Configuration Class**

**Parameter Name** CanXLSyncJumpWidth **Parent Container** [CanXLBaudrateConfig](#page-57-2)

**Type** EcucIntegerParamDef

c

c

c

**Object** d

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-61-3"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Container Name** CanXLHardwareObject

**Description** This container is specified in the SWS CAN XL Driver and contains the configuration (parameters) of CAN XL Hardware Objects.

[CanXLHwFilter](#page-63-4) 0..\* This container is only valid for CAN XL HRHs and contains the

<span id="page-62-0"></span>For parameter table [ECUC\_Can\_00327] CanObjectType, see definition below con-

<span id="page-62-1"></span>**Pre-compile time** X All Variants

<span id="page-62-2"></span>**[ECUC\_Can\_00527] Definition of EcucIntegerParamDef CanXLObjectId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-62-3"></span>For parameter table [ECUC\_Can\_00322] CanControllerRef, see definition below con-

63 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Link time** –

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Description** Holds the handle ID of CAN XL HRH or HTH.

[CanObjectType](#page-62-0) 1 [ECUC\_Can\_00327] [CanXLObjectId](#page-62-1) 1 [\[ECUC\\_Can\\_00527\]](#page-62-2) [CanControllerRef](#page-62-3) 1 [ECUC\_Can\_00322] [CanMainFunctionRWPeriodRef](#page-63-3) 0..1 [ECUC\_Can\_00438]

<span id="page-62-4"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

configuration (parameters) of one hardware filter.

This container is intentionally left empty, because the parameters are very hardware specific and shall be filled in by the VSMD.

**Parent Container** CanConfigSet

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

tainer CanHardwareObject.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

tainer CanHardwareObject.

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** CanXLObjectId **Parent Container** [CanXLHardwareObject](#page-62-4)

c

c

<span id="page-63-3"></span>For parameter table [ECUC\_Can\_00438] CanMainFunctionRWPeriodRef, see defini-

**[ECUC\_Can\_00528] Definition of EcucParamConfContainerDef CanXLHwFilter** d

<span id="page-63-4"></span>This container is intentionally left empty, because the parameters are very hardware

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** This container is only valid for CAN XL HRHs and contains the configuration (parameters) of one hardware filter.

specific and shall be filled in by the VSMD.

**Link time** –

The CAN XL bus is expected to be controlled only via the CAN stack, while the Ethernet stack switches the CAN XL bus like a virtual bus, and the real bus state is only visible

The ComM has support for this kind of connection between different ComM Channels, the pattern being mainly used for VLANs that shall not have separate network management. This support comes in the form of a managing channel (here the ComM Channel linked to the CanController) and one or more managed channels (here all Ethernet channels, including all VLANs). The managed channels refer to the

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

64 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

tion below container CanHardwareObject.

**Container Name** CanXLHwFilter **Parent Container** [CanXLHardwareObject](#page-62-4)

**Post-Build Variant Multiplicity** true

<span id="page-63-1"></span>**10.3 Configuration Hints**

as Link State on the Ethernet side.

<span id="page-63-2"></span>**10.4 Published Information**

managing channel via the ComMManageReference.

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**No Included Containers**

c

<span id="page-63-0"></span>**10.2.7 CanXLHwFilter**

<span id="page-64-0"></span>**A Not applicable requirements**

tion.c

<span id="page-64-1"></span>**[CP\_SWS\_CanXL\_00999]** dThese requirements are not applicable to this specifica-

65 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

<span id="page-65-0"></span>**B Change History**

**lease R22-11**

[\[CP\\_SWS\\_CanXL\\_00001\]](#page-11-4) [\[CP\\_SWS\\_CanXL\\_00002\]](#page-11-5) [\[CP\\_SWS\\_CanXL\\_00003\]](#page-12-2) [\[CP\\_SWS\\_CanXL\\_00004\]](#page-12-3) [\[CP\\_SWS\\_CanXL\\_00005\]](#page-13-1) [\[CP\\_SWS\\_CanXL\\_00006\]](#page-13-2) [\[CP\\_SWS\\_CanXL\\_00007\]](#page-14-2) [\[CP\\_SWS\\_CanXL\\_00008\]](#page-14-3) [\[CP\\_SWS\\_CanXL\\_00009\]](#page-14-1) [\[CP\\_SWS\\_CanXL\\_00010\]](#page-15-1) [\[CP\\_SWS\\_CanXL\\_00011\]](#page-16-1) [\[CP\\_SWS\\_CanXL\\_00012\]](#page-16-2) [\[CP\\_SWS\\_CanXL\\_00013\]](#page-16-3) [\[CP\\_SWS\\_CanXL\\_00020\]](#page-30-2) [\[CP\\_SWS\\_CanXL\\_00021\]](#page-31-4) [\[CP\\_SWS\\_CanXL\\_00022\]](#page-32-3) [\[CP\\_SWS\\_CanXL\\_00023\]](#page-36-2) [\[CP\\_SWS\\_CanXL\\_00024\]](#page-37-2) [\[CP\\_SWS\\_CanXL\\_00025\]](#page-24-0) [\[CP\\_SWS\\_CanXL\\_00026\]](#page-24-1) [\[CP\\_SWS\\_CanXL\\_00027\]](#page-24-2) [\[CP\\_SWS\\_CanXL\\_00028\]](#page-24-3) [\[CP\\_SWS\\_CanXL\\_00029\]](#page-25-2) [\[CP\\_SWS\\_CanXL\\_00031\]](#page-27-2) [\[CP\\_SWS\\_CanXL\\_00032\]](#page-27-3) [\[CP\\_SWS\\_CanXL\\_00034\]](#page-27-4) [\[CP\\_SWS\\_CanXL\\_00036\]](#page-28-2)

<span id="page-65-2"></span>**B.1.1 Added Specification Items in R22-11**

**Number Heading**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-65-1"></span>**B.1 Change History of this document according to AUTOSAR Re-**

5

66 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

specification items do not appear as hyperlinks in the document.

4

5

67 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Number Heading**

[\[CP\\_SWS\\_CanXL\\_00037\]](#page-28-3) [\[CP\\_SWS\\_CanXL\\_00039\]](#page-28-4) [\[CP\\_SWS\\_CanXL\\_00040\]](#page-29-2) [\[CP\\_SWS\\_CanXL\\_00042\]](#page-29-3) [\[CP\\_SWS\\_CanXL\\_00043\]](#page-29-4) [\[CP\\_SWS\\_CanXL\\_00044\]](#page-29-5) [\[CP\\_SWS\\_CanXL\\_00046\]](#page-22-4) [\[CP\\_SWS\\_CanXL\\_00047\]](#page-22-5) [\[CP\\_SWS\\_CanXL\\_00048\]](#page-23-4) [\[CP\\_SWS\\_CanXL\\_00058\]](#page-33-1) [\[CP\\_SWS\\_CanXL\\_00059\]](#page-33-2) [\[CP\\_SWS\\_CanXL\\_00060\]](#page-34-3) [\[CP\\_SWS\\_CanXL\\_00061\]](#page-34-4) [\[CP\\_SWS\\_CanXL\\_00063\]](#page-34-5) [\[CP\\_SWS\\_CanXL\\_00064\]](#page-34-6) [\[CP\\_SWS\\_CanXL\\_00065\]](#page-34-7) [\[CP\\_SWS\\_CanXL\\_00066\]](#page-34-8) [\[CP\\_SWS\\_CanXL\\_00067\]](#page-34-9) [\[CP\\_SWS\\_CanXL\\_00068\]](#page-36-3) [\[CP\\_SWS\\_CanXL\\_00069\]](#page-36-4) [\[CP\\_SWS\\_CanXL\\_00073\]](#page-37-3) [\[CP\\_SWS\\_CanXL\\_00075\]](#page-37-4) [\[CP\\_SWS\\_CanXL\\_00076\]](#page-38-2) [\[CP\\_SWS\\_CanXL\\_00077\]](#page-38-3) [\[CP\\_SWS\\_CanXL\\_00078\]](#page-38-4) [\[CP\\_SWS\\_CanXL\\_00081\]](#page-39-0) [\[CP\\_SWS\\_CanXL\\_00082\]](#page-39-1) [\[CP\\_SWS\\_CanXL\\_00083\]](#page-39-2) [\[CP\\_SWS\\_CanXL\\_00084\]](#page-39-3) [\[CP\\_SWS\\_CanXL\\_00085\]](#page-39-4) [\[CP\\_SWS\\_CanXL\\_00086\]](#page-41-0) [\[CP\\_SWS\\_CanXL\\_00087\]](#page-41-1) [\[CP\\_SWS\\_CanXL\\_00089\]](#page-41-2) [\[CP\\_SWS\\_CanXL\\_00090\]](#page-41-3) [\[CP\\_SWS\\_CanXL\\_00091\]](#page-41-4) [\[CP\\_SWS\\_CanXL\\_00092\]](#page-42-1) [\[CP\\_SWS\\_CanXL\\_00096\]](#page-42-3) [\[CP\\_SWS\\_CanXL\\_00097\]](#page-42-4) [\[CP\\_SWS\\_CanXL\\_00098\]](#page-43-2)

4

5

68 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Number Heading**

[\[CP\\_SWS\\_CanXL\\_00103\]](#page-44-2) [\[CP\\_SWS\\_CanXL\\_00104\]](#page-44-0) [\[CP\\_SWS\\_CanXL\\_00106\]](#page-45-6) [\[CP\\_SWS\\_CanXL\\_00107\]](#page-45-0) [\[CP\\_SWS\\_CanXL\\_00108\]](#page-45-1) [\[CP\\_SWS\\_CanXL\\_00109\]](#page-45-2) [\[CP\\_SWS\\_CanXL\\_00110\]](#page-45-3) [\[CP\\_SWS\\_CanXL\\_00112\]](#page-46-5) [\[CP\\_SWS\\_CanXL\\_00113\]](#page-11-6) [\[CP\\_SWS\\_CanXL\\_00114\]](#page-11-7) [\[CP\\_SWS\\_CanXL\\_00116\]](#page-45-4) [\[CP\\_SWS\\_CanXL\\_00117\]](#page-15-2) [\[CP\\_SWS\\_CanXL\\_00118\]](#page-15-3) [\[CP\\_SWS\\_CanXL\\_00119\]](#page-45-5) [\[CP\\_SWS\\_CanXL\\_00120\]](#page-52-4) [\[CP\\_SWS\\_CanXL\\_00121\]](#page-44-1) [\[CP\\_SWS\\_CanXL\\_00122\]](#page-16-4) [\[CP\\_SWS\\_CanXL\\_00123\]](#page-21-3) [\[CP\\_SWS\\_CanXL\\_00124\]](#page-27-5) [\[CP\\_SWS\\_CanXL\\_00125\]](#page-28-5) [\[CP\\_SWS\\_CanXL\\_00126\]](#page-44-3) [\[CP\\_SWS\\_CanXL\\_00127\]](#page-44-4) [\[CP\\_SWS\\_CanXL\\_00128\]](#page-12-4) [\[CP\\_SWS\\_CanXL\\_00129\]](#page-22-1) [\[CP\\_SWS\\_CanXL\\_00130\]](#page-37-5) [\[CP\\_SWS\\_CanXL\\_00131\]](#page-39-5) [\[CP\\_SWS\\_CanXL\\_00132\]](#page-36-5) [\[CP\\_SWS\\_CanXL\\_00999\]](#page-64-1) [\[CP\\_SWS\\_CanXL\\_10001\]](#page-19-5) [\[CP\\_SWS\\_CanXL\\_10002\]](#page-43-3) [\[CP\\_SWS\\_CanXL\\_10003\]](#page-38-5) [\[CP\\_SWS\\_CanXL\\_10004\]](#page-21-4) [\[CP\\_SWS\\_CanXL\\_10005\]](#page-23-5) [\[CP\\_SWS\\_CanXL\\_10006\]](#page-23-6) [\[CP\\_SWS\\_CanXL\\_10007\]](#page-27-6) [\[CP\\_SWS\\_CanXL\\_10008\]](#page-28-6) [\[CP\\_SWS\\_CanXL\\_10009\]](#page-30-3) [\[CP\\_SWS\\_CanXL\\_10010\]](#page-31-5) [\[CP\\_SWS\\_CanXL\\_10011\]](#page-31-6)

4

**Table B.1: Added Specification Items in R22-11**

69 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Number Heading**

<span id="page-68-0"></span>**B.1.2 Changed Specification Items in R22-11**

<span id="page-68-1"></span>**B.1.3 Deleted Specification Items in R22-11**

<span id="page-68-2"></span>**B.1.4 Added Constraints in R22-11**

<span id="page-68-3"></span>**B.1.5 Changed Constraints in R22-11**

[\[CP\\_SWS\\_CanXL\\_10012\]](#page-32-4) [\[CP\\_SWS\\_CanXL\\_10013\]](#page-42-5) [\[CP\\_SWS\\_CanXL\\_10014\]](#page-40-6) [\[CP\\_SWS\\_CanXL\\_10015\]](#page-37-6) [\[CP\\_SWS\\_CanXL\\_10016\]](#page-36-6) [\[CP\\_SWS\\_CanXL\\_10017\]](#page-22-6) [\[CP\\_SWS\\_CanXL\\_10018\]](#page-29-6) [\[CP\\_SWS\\_CanXL\\_10020\]](#page-35-2) [\[CP\\_SWS\\_CanXL\\_10021\]](#page-47-1) [\[CP\\_SWS\\_CanXL\\_10022\]](#page-46-6) [\[CP\\_SWS\\_CanXL\\_10023\]](#page-18-2) [\[CP\\_SWS\\_CanXL\\_10024\]](#page-17-13) [\[CP\\_SWS\\_CanXL\\_10025\]](#page-17-14) [\[CP\\_SWS\\_CanXL\\_10026\]](#page-19-6) [\[CP\\_SWS\\_CanXL\\_10027\]](#page-20-1) [\[CP\\_SWS\\_CanXL\\_CONSTR\\_-](#page-53-4)

[00001\]](#page-53-4)

none

none

none

none

<span id="page-69-0"></span>**B.1.6 Deleted Constraints in R22-11**

70 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

none

<span id="page-70-0"></span>**B.2 Change History of this document according to AUTOSAR Re-**

[\[CP\\_SWS\\_CanXL\\_90000\]](#page-25-3) Definition of API function CanXL\_GetCurrentTimeTuple

[\[CP\\_SWS\\_CanXL\\_10006\]](#page-23-6) Definition of API function CanXL\_GetCurrentTime

[\[CP\\_SWS\\_CanXL\\_10021\]](#page-47-1) Definition of optional interfaces in module CanXL [\[CP\\_SWS\\_CanXL\\_10023\]](#page-18-2) Definition of imported datatypes of module CanXL [\[CP\\_SWS\\_CanXL\\_10024\]](#page-17-13) Definiton of development errors in module CanXL

[\[CP\\_SWS\\_CanXL\\_10007\]](#page-27-6) Definition of API function CanXL\_GetEgressTimeStamp [\[CP\\_SWS\\_CanXL\\_10008\]](#page-28-6) Definition of API function CanXL\_GetIngressTimeStamp

**Table B.3: Changed Specification Items in R23-11**

71 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Table B.2: Added Specification Items in R23-11**

**lease R23-11**

[\[CP\\_SWS\\_CanXL\\_00133\]](#page-26-0) [\[CP\\_SWS\\_CanXL\\_00134\]](#page-26-1) [\[CP\\_SWS\\_CanXL\\_00135\]](#page-26-2) [\[CP\\_SWS\\_CanXL\\_00136\]](#page-26-3) [\[CP\\_SWS\\_CanXL\\_00137\]](#page-26-4) [\[CP\\_SWS\\_CanXL\\_00138\]](#page-26-5)

[\[CP\\_SWS\\_CanXL\\_00025\]](#page-24-0) [\[CP\\_SWS\\_CanXL\\_00026\]](#page-24-1) [\[CP\\_SWS\\_CanXL\\_00027\]](#page-24-2) [\[CP\\_SWS\\_CanXL\\_00028\]](#page-24-3) [\[CP\\_SWS\\_CanXL\\_00029\]](#page-25-2)

none

<span id="page-70-1"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-70-2"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-70-3"></span>**B.2.3 Deleted Specification Items in R23-11**

**Number Heading**

**Number Heading**

<span id="page-71-0"></span>**B.2.4 Added Constraints in R23-11**

<span id="page-71-1"></span>**B.2.5 Changed Constraints in R23-11**

<span id="page-71-2"></span>**B.2.6 Deleted Constraints in R23-11**

72 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

none

none

none

<span id="page-72-0"></span>**B.3 Change History of this document according to AUTOSAR Re-**

**Table B.4: Added Specification Items in R24-11**

**lease R24-11**

<span id="page-72-1"></span>**B.3.1 Added Specification Items in R24-11**

<span id="page-72-2"></span>**B.3.2 Changed Specification Items in R24-11**

<span id="page-72-3"></span>**B.3.3 Deleted Specification Items in R24-11**

<span id="page-72-4"></span>**B.3.4 Added Constraints in R24-11**

none

none

**Number Heading**

[\[CP\\_SWS\\_CanXL\\_00139\]](#page-33-0) Value range of the returned buffer index

[\[CP\\_SWS\\_CanXL\\_10002\]](#page-43-3) Definition of API function CanXL\_Write [\[CP\\_SWS\\_CanXL\\_10003\]](#page-38-5) Definition of API function CanXL\_Transmit

[\[CP\\_SWS\\_CanXL\\_10012\]](#page-32-4) Definition of API function CanXL\_ProvideTxBuffer

[\[CP\\_SWS\\_CanXL\\_10014\]](#page-40-6) Definition of API function CanXL\_TxConfirmation [\[CP\\_SWS\\_CanXL\\_10016\]](#page-36-6) Definition of API function CanXL\_SetControllerMode [\[CP\\_SWS\\_CanXL\\_10017\]](#page-22-6) Definition of API function CanXL\_GetControllerMode

[\[CP\\_SWS\\_CanXL\\_10018\]](#page-29-6) Definition of API function CanXL\_GetPhysAddr [\[CP\\_SWS\\_CanXL\\_10020\]](#page-35-2) Definition of API function CanXL\_Receive

[\[CP\\_SWS\\_CanXL\\_10023\]](#page-18-2) Definition of imported datatypes of module CanXL [\[CP\\_SWS\\_CanXL\\_90000\]](#page-25-3) Definition of API function CanXL\_GetCurrentTimeTuple

[\[CP\\_SWS\\_CanXL\\_10013\]](#page-42-5) Definition of API function CanXL\_UpdatePhysAddrFilter

[\[CP\\_SWS\\_CanXL\\_10022\]](#page-46-6) Definition of mandatory interfaces required by module CanXL

**Table B.5: Changed Specification Items in R24-11**

73 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

[\[SWS\\_CanXL\\_91000\]](#page-34-2) Definition of API function CanXL\_ReleaseRxBuffer [\[SWS\\_CanXL\\_91002\]](#page-40-3) Definition of API function CanXL\_ImmediateTransmit

**Number Heading**

<span id="page-73-0"></span>**B.3.5 Changed Constraints in R24-11**

<span id="page-73-1"></span>**B.3.6 Deleted Constraints in R24-11**

74 of 74 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

none

none