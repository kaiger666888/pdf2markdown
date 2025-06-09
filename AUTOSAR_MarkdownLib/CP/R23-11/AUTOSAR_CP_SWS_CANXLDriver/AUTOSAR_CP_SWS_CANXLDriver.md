**Document Title** Specification for CAN XL Driver

**Document Change History**

1 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

• Introduce

draft and deprecate

• Editorial changes

• Initial release

[CanXL\\_GetCurrentTime\(\)](#page-22-0)

• Update optional interfaces

• Update imported datatypes

[CanXL\\_GetCurrentTimeTuple\(\)](#page-23-0) as

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1014

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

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

[8 API specification](#page-17-0) 18

3 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

[8.1 Imported types](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.2 Type definitions](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.2.1 CanXL\\_Params](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.2.2 CanXL\\_PduType](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.2.3 CanXL\\_HwType](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.3 Function definitions](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.3.1 CanXL\\_EnableEgressTimeStamp](#page-19-2) . . . . . . . . . . . . . . . . 20 [8.3.2 CanXL\\_GetControllerMode](#page-20-0) . . . . . . . . . . . . . . . . . . . . 21 [8.3.3 CanXL\\_GetCounterValues](#page-21-0) . . . . . . . . . . . . . . . . . . . . 22 [8.3.4 CanXL\\_GetCurrentTime](#page-22-1) . . . . . . . . . . . . . . . . . . . . . 23 [8.3.5 CanXL\\_GetCurrentTimeTuple](#page-23-1) . . . . . . . . . . . . . . . . . . 24

[7.1 Initialization](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.2 State Handling](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.2.1 Communication Request](#page-11-3) . . . . . . . . . . . . . . . . . . . . . 12 [7.2.2 BusOff Handling](#page-11-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.2.3 BusOff Handling without error signaling](#page-12-0) . . . . . . . . . . . . . 13 [7.2.4 Wake Up](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.3 Reception Handling](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.4 Transmission Handling](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.5 Error Classification](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.5.1 Development Errors](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.5.2 Runtime Errors](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.5.3 Transient Faults](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.5.4 Production Errors](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.5.5 Extended Production Errors](#page-16-2) . . . . . . . . . . . . . . . . . . . . 17

[3.1 Input documents & related standards and norms](#page-7-1) . . . . . . . . . . . . . 8 [3.2 Related specification](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[4.1 Limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 File Structure](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [5.1.1 Code File Structure](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

[8.3.6 CanXL\\_GetEgressTimeStamp](#page-24-0) . . . . . . . . . . . . . . . . . . 25 [8.3.7 CanXL\\_GetIngressTimeStamp](#page-25-0) . . . . . . . . . . . . . . . . . . 26 [8.3.8 CanXL\\_GetPhysAddr](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.9 CanXL\\_GetRxStats](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3.10 CanXL\\_GetTxErrorCounterValues](#page-27-1) . . . . . . . . . . . . . . . . 28 [8.3.11 CanXL\\_GetTxStats](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.12 CanXL\\_ProvideTxBuffer](#page-29-0) . . . . . . . . . . . . . . . . . . . . . 30 [8.3.13 CanXL\\_Receive](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.14 CanXL\\_SetControllerMode](#page-31-0) . . . . . . . . . . . . . . . . . . . . 32 [8.3.15 CanXL\\_SetPhysAddr](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.16 CanXL\\_Transmit](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.3.17 CanXL\\_TxConfirmation](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . 35 [8.3.18 CanXL\\_UpdatePhysAddrFilter](#page-35-0) . . . . . . . . . . . . . . . . . . 36 [8.3.19 CanXL\\_Write](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.4 Callback notifications](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.5 Scheduled functions](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.6 Expected interfaces](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.6.1 Mandatory interfaces](#page-38-3) . . . . . . . . . . . . . . . . . . . . . . . 39 [8.6.2 Optional interfaces](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.6.3 Configurable interfaces](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . 40

[9 Sequence diagrams](#page-40-0) 41

[10 Configuration specification](#page-41-0) 42

[A Not applicable requirements](#page-54-0) 55

[B Change History](#page-55-0) 56

4 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

[R22-11](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [B.1.1 Added Specification Items in R22-11](#page-55-2) . . . . . . . . . . . . . . . 56 [B.1.2 Changed Specification Items in R22-11](#page-58-0) . . . . . . . . . . . . . 59 [B.1.3 Deleted Specification Items in R22-11](#page-58-1) . . . . . . . . . . . . . . 59 [B.1.4 Added Constraints in R22-11](#page-58-2) . . . . . . . . . . . . . . . . . . . 59 [B.1.5 Changed Constraints in R22-11](#page-58-3) . . . . . . . . . . . . . . . . . 59 [B.1.6 Deleted Constraints in R22-11](#page-59-0) . . . . . . . . . . . . . . . . . . 60

[B.1 Change History of this document according to AUTOSAR Release](#page-55-1)

[10.1 How to read this chapter](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [10.2 Containers and configuration parameters](#page-41-2) . . . . . . . . . . . . . . . . . . 42 [10.2.1 CanXLGeneral](#page-41-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [10.2.2 CanXLController](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [10.2.3 CanXLEthEgressFifo](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . 45 [10.2.4 CanXLEthIngressFifo](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . 46 [10.2.5 CanXLBaudrateConfig](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . 48 [10.2.6 CanXLHardwareObject](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . 52 [10.2.7 CanXLHwFilter](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [10.3 Configuration Hints](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [10.4 Published Information](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54

[B.2 Change History of this document according to AUTOSAR Release](#page-60-0)

5 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

[R23-11](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [B.2.1 Added Specification Items in R23-11](#page-60-1) . . . . . . . . . . . . . . . 61 [B.2.2 Changed Specification Items in R23-11](#page-60-2) . . . . . . . . . . . . . 61 [B.2.3 Deleted Specification Items in R23-11](#page-60-3) . . . . . . . . . . . . . . 61 [B.2.4 Added Constraints in R23-11](#page-61-0) . . . . . . . . . . . . . . . . . . . 62 [B.2.5 Changed Constraints in R23-11](#page-61-1) . . . . . . . . . . . . . . . . . 62 [B.2.6 Deleted Constraints in R23-11](#page-61-2) . . . . . . . . . . . . . . . . . . 62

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

**Figure 1.1: Autosar CanXL Layered Architecture**

6 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

<span id="page-6-2"></span>**Abbreviation / Acronym: Description:** XLFF XL Frame Format SDU type service data unit type

The glossary below includes acronyms and abbreviations relevant to the CAN XL

<span id="page-6-1"></span>retransmit counter Feature of some CAN XL controllers that allows to send a CAN

7 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

frame multiple times in a row in case the ACK slot is not set on the bus. The counter gives the maximum number of transmissions.

Driver module that are not included in the [\[3,](#page-7-5) AUTOSAR glossary].

<span id="page-7-0"></span>**3 Related documentation**

<http://www.can-cia.org>

<span id="page-7-5"></span>[3] Glossary

of service data unit types <http://www.can-cia.org>

<span id="page-7-7"></span>[5] Specification of CAN Driver

<span id="page-7-9"></span>[7] Specification of CAN Interface

<span id="page-7-12"></span>[10] Requirements on CAN

<span id="page-7-10"></span>[8] Specification of Ethernet Interface

AUTOSAR\_CP\_SRS\_CAN

[12] Specification of Ethernet Driver

<span id="page-7-2"></span>**3.2 Related specification**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_CANDriver

<span id="page-7-8"></span>[6] Specification of CAN XL Transceiver Driver

AUTOSAR\_CP\_SWS\_CANInterface

AUTOSAR\_CP\_SRS\_BSWGeneral

AUTOSAR\_CP\_SWS\_EthernetDriver

General], which is also valid for CAN XL Driver.

quired specification for CAN XL Driver.

AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-7-6"></span>[4] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_CANXLTransceiverDriver

<span id="page-7-11"></span>[9] General Requirements on Basic Software Modules

<span id="page-7-14"></span><span id="page-7-13"></span>[11] ISO 11898-1:2015 – Road vehicles – Controller area network (CAN)

AUTOSAR provides a General Specification on Basic Software modules [\[4,](#page-7-6) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

8 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

<span id="page-7-1"></span>**3.1 Input documents & related standards and norms**

Data link layer and physical coding sub-layer requirements

<span id="page-7-3"></span>[1] CiA 610-1 version 1.0.0 (DSP) - CAN XL specifications and test plans - Part 1:

<span id="page-7-4"></span>[2] CiA 611-1 version 1.0.0 (DSP) - CAN XL higher layer functions - Part 1:Definition

<span id="page-8-0"></span>**4 Constraints and assumptions**

tion stack supported SDU Types are as following:

3. 05h (mapped tunneled 802.3 Ethernet frames)

refer to [CanXL\\_Write\(\)](#page-36-1) and CanIf\_XLRxIndication() API.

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

9 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

<span id="page-9-0"></span>**5 Dependencies to other modules**

the [\[8,](#page-7-10) Ethernet Interface].

<span id="page-9-1"></span>**5.1 File Structure**

<span id="page-9-2"></span>**5.1.1 Code File Structure**

The CAN XL Driver module extends the CAN Driver [\[5\]](#page-7-7) and has interfaces towards the [\[6,](#page-7-8) CAN XL Transceiver Driver], [\[5,](#page-7-7) CAN Driver], the [\[7,](#page-7-9) CAN Interface] and

For details, refer to the section 5.1.6 "Code file structure" in [\[4,](#page-7-6) SWS BSW General].

10 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

This section explains the file structure of the CAN XL Driver module.

[\[CP\\_SWS\\_CanXL\\_00107\]](#page-37-1) [\[CP\\_SWS\\_CanXL\\_00108\]](#page-38-4) [\[CP\\_SWS\\_CanXL\\_00109\]](#page-38-5) [\[CP\\_SWS\\_CanXL\\_00110\]](#page-38-6) [\[CP\\_SWS\\_CanXL\\_00112\]](#page-38-7) [\[CP\\_SWS\\_CanXL\\_00116\]](#page-38-8)

[\[CP\\_SWS\\_CanXL\\_00106\]](#page-37-2) [\[CP\\_SWS\\_CanXL\\_00107\]](#page-37-1) [\[CP\\_SWS\\_CanXL\\_00108\]](#page-38-4) [\[CP\\_SWS\\_CanXL\\_00109\]](#page-38-5) [\[CP\\_SWS\\_CanXL\\_00110\]](#page-38-6) [\[CP\\_SWS\\_CanXL\\_00112\]](#page-38-7) [\[CP\\_SWS\\_CanXL\\_00116\]](#page-38-8) [\[CP\\_SWS\\_CanXL\\_00119\]](#page-38-9)

[\[CP\\_SWS\\_CanXL\\_00001\]](#page-11-5) [\[CP\\_SWS\\_CanXL\\_00002\]](#page-11-6) [\[CP\\_SWS\\_CanXL\\_00003\]](#page-11-7) [\[CP\\_SWS\\_CanXL\\_00004\]](#page-12-1) [\[CP\\_SWS\\_CanXL\\_00005\]](#page-12-2) [\[CP\\_SWS\\_CanXL\\_00006\]](#page-13-3) [\[CP\\_SWS\\_CanXL\\_00007\]](#page-13-4) [\[CP\\_SWS\\_CanXL\\_00008\]](#page-13-5) [\[CP\\_SWS\\_CanXL\\_00009\]](#page-13-2) [\[CP\\_SWS\\_CanXL\\_00010\]](#page-14-2) [\[CP\\_SWS\\_CanXL\\_00011\]](#page-14-1) [\[CP\\_SWS\\_CanXL\\_00012\]](#page-15-3) [\[CP\\_SWS\\_CanXL\\_00013\]](#page-15-4) [\[CP\\_SWS\\_CanXL\\_00113\]](#page-11-8) [\[CP\\_SWS\\_CanXL\\_00114\]](#page-11-9) [\[CP\\_SWS\\_CanXL\\_00117\]](#page-14-3) [\[CP\\_SWS\\_CanXL\\_00118\]](#page-14-4) [\[CP\\_SWS\\_CanXL\\_00121\]](#page-37-3) [\[CP\\_SWS\\_CanXL\\_00122\]](#page-14-5) [\[CP\\_SWS\\_CanXL\\_00128\]](#page-11-10)

[\[CP\\_SWS\\_CanXL\\_00119\]](#page-38-9)

[\[CP\\_SWS\\_CanXL\\_00129\]](#page-21-1)

[\[CP\\_SWS\\_CanXL\\_00009\]](#page-13-2)

[\[CP\\_SWS\\_CanXL\\_00011\]](#page-14-1)

<span id="page-10-0"></span>**6 Requirements Tracing**

<span id="page-10-6"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-10-4"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-10-2"></span>**[SRS\_Can\_01045]** The CAN Driver shall offer a

<span id="page-10-3"></span>**[SRS\_Can\_01051]** The CAN Driver shall provide a

<span id="page-10-1"></span>**[SRS\_Can\_02001]** The CAN Driver shall support CAN XL

**Requirement Description Satisfied by**

parameters for validity

<span id="page-10-5"></span>**[SRS\_BSW\_00312]** Shared code shall be reentrant [\[CP\\_SWS\\_CanXL\\_00104\]](#page-37-0)

Modules shall check passed API

Modules shall not return specific development error codes via the API

reception indication service.

transmission confirmation service

The following tables reference the requirements specified in [\[9\]](#page-7-11) as well as [\[10\]](#page-7-12) and link to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document.

**Table 6.1: RequirementsTracing**

11 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

<span id="page-11-0"></span>**7 Functional specification**

<span id="page-11-5"></span>**[CP\_SWS\_CanXL\_00001]** dThe Can\_Init() shall be extended by all functionality

State handling is performed individually per bus, for native CAN by CanSM and for tunneled Ethernet via CAN XL by EthSM. The EthIf does directly communicate with

The actual physical bus state is only controlled by the CAN stack. The CAN XL Transceiver indicates the physical bus state through LinkState polling to the Eth-

The Ethernet controller mode is stored by the CAN XL Driver, and returned on re-

<span id="page-11-8"></span>**[CP\_SWS\_CanXL\_00113]** dThe Ethernet controller mode shall initially be set to

<span id="page-11-6"></span>**[CP\_SWS\_CanXL\_00002]** dThe controller mode requested by the Ethernet stack via [CanXL\\_SetControllerMode\(\)](#page-31-1) shall have no effect on the CAN XL controller hard-

<span id="page-11-9"></span>**[CP\_SWS\_CanXL\_00114]** d[CanXL\\_GetControllerMode\(\)](#page-20-1) shall return the stored

<span id="page-11-10"></span>**[CP\_SWS\_CanXL\_00128]** dWhen the Ethernet controller mode changes, the CAN XL Driver shall report this change via EthIf\_CtrlModeIndication().c*[\(SRS\\_Can\\_-](#page-10-1)*

There always needs to be a CAN Stack configured even in case no native CAN communication is used and BusOff Handling is performed as defined in CAN Driver.

<span id="page-11-7"></span>**[CP\_SWS\_CanXL\_00003]** dChanges of the bus error state shall be notified to CAN XL Transceiver by a call to CanXLTrcv\_ReportErrorState().c*[\(SRS\\_Can\\_02001\)](#page-10-1)*

All buffers of the affected CAN XL controller are flushed within CAN XL Driver

12 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

necessary to properly initialize the CAN XL Driver.c*[\(SRS\\_Can\\_02001\)](#page-10-1)*

CAN XL Driver and CAN XL Transceivers as lower layer.

ware. The new mode shall be solely stored.c*[\(SRS\\_Can\\_02001\)](#page-10-1)*

ernet stack, independently of the Ethernet controller mode.

<span id="page-11-1"></span>**7.1 Initialization**

<span id="page-11-2"></span>**7.2 State Handling**

quest.

*[02001\)](#page-10-1)*

<span id="page-11-3"></span>**7.2.1 Communication Request**

ETH\_MODE\_DOWN.c*[\(SRS\\_Can\\_02001\)](#page-10-1)*

mode.c*[\(SRS\\_Can\\_02001\)](#page-10-1)*

<span id="page-11-4"></span>**7.2.2 BusOff Handling**

if a BusOff occurs.

<span id="page-12-1"></span>**[CP\_SWS\_CanXL\_00004]** dIn case an Ethernet stack is configured, also the buffers containing frames for Ethernet shall be flushed and EthIf\_TxConfirmation() shall

EthIf is polling its hardware if the current mode and link state match the requested mode and link state. A BusOff event is returned by CAN XL Transceiver to EthIf by reporting link down in context of CanTrcv\_GetLinkState(). Furthermore, the link status which is present in the EthIf does not differentiate between error active and error passive state, they both are reported as link up. See [\[6,](#page-7-8) CAN XL Transceiver

In case transceiver mode switching is used, error signaling must be turned off for currently existing transceivers. Without error signaling, there also won't be any busoff handling by the controller hardware itself. Therefore, in this case, there shall be a simple implementation in CAN XL Driver to still perform babbling

<span id="page-12-2"></span>**[CP\_SWS\_CanXL\_00005]** dIf error signaling is disabled, a basic CAN busoff handling with TEC (Transmission Error Counter) and REC (Reception

TEC is normally a counter initialized with 0 saturating in range of 0 to 256, and REC is a counter initialized with 0 saturating in range of 0 to 128. The [retransmit counter](#page-6-1)

• When a frame is transmitted but no ACK slot was set on the bus, TEC shall be increased by 8. TEC shall not be increased beyond 128 before at least one frame has been received on the bus since the last startup or bus-off recovery. It does

• When a frame is transmitted and the ACK slot was set on the bus, TEC shall be

• When a frame is received but is not consistent, REC shall be increased by 1.

The detection of these events would be performed alongside the transmission and reception handling in their respective context (MainFunction or ISR) and additionally,

The state transitions are expected to correspond to those defined in [\[11,](#page-7-13) ISO 11898- 1:2015] chapter 12.1.4.4 "Bus-off management". In bus-off state, TEC and REC are

13 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

Error Counter) shall be emulated in software.c*[\(SRS\\_Can\\_02001\)](#page-10-1)*

is turned off completely or at least configured to a very low value.

There would be a state machine following this basic rule set:

The following example shows how this handling would typically look like:

not matter whether this frame was received successfully or not.

• When a frame is received consistent, REC shall be decreased by 1.

depending on the hardware capabilities, in bus-off context for the error events.

be called with result E\_NOT\_OK at the event of a BusOff.c*[\(SRS\\_Can\\_02001\)](#page-10-1)*

Driver] for further information.

decreased by 1.

protection.

<span id="page-12-0"></span>**7.2.3 BusOff Handling without error signaling**

reset immediately. Basically, the CAN XL Driver state transitions should not differ when error signaling is disabled from the handling when error signaling is available.

<span id="page-13-3"></span>**[CP\_SWS\_CanXL\_00006]** dThere shall be no differentiation with regards to SDU- -Type of the received frame triggering wakeup; any frame received by CAN XL

EcuM\_SetWakeupEvent() is solely called for CAN. It is never notified for Ethernet, the CAN XL Transceiver indicates the physical bus state through LinkState polling

<span id="page-13-4"></span>**[CP\_SWS\_CanXL\_00007]** dAll used reception queues for CAN XL frames shall be

Reception queues will also be used for CAN 2.0 and CAN FD frames mapped to CAN

The reception mechanism of SDU Type shall be extended for [XLFF](#page-6-2), e.g. in polling mode Can\_MainFunction\_Read() shall be extended. See chapter "L-PDU recep-

<span id="page-13-5"></span>**[CP\_SWS\_CanXL\_00008]** dOn L-PDU reception of [XLFF](#page-6-2), first any configured filtering

<span id="page-13-2"></span>**[CP\_SWS\_CanXL\_00009]** dOn L-PDU reception of [XLFF](#page-6-2), if SDU Type equals 05h (mapped tunneled 802.3 Ethernet frames) the CAN XL Driver shall extract payload and addressing information from the received frame and pass them to EthIf\_- RxIndication(); otherwise it shall pass the received frame directly to CanIf\_XL-

Depending on available filtering on hardware support, there might be multiple reception

As this is highly hardware vendor specific, there shall be no details given here beyond

Any field available in the CAN XL Frame Header might be used for filtering, it is not restricted to the Acceptance Field only. Purpose might be separation of traffic

14 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

shall be performed before other functionality is performed.c*[\(SRS\\_Can\\_02001\)](#page-10-1)*

<span id="page-13-0"></span>**7.2.4 Wake Up**

HRHs.

following:

Basic wakeup handling does not change.

to the Ethernet stack instead.

<span id="page-13-1"></span>**7.3 Reception Handling**

tion" of CAN Driver for details.

Driver shall notify a CAN wakeup.c*[\(SRS\\_Can\\_02001\)](#page-10-1)*

mapped individually to CAN XL HRHs.c*[\(SRS\\_Can\\_02001\)](#page-10-1)*

RxIndication().c*[\(SRS\\_Can\\_01045,](#page-10-2) [SRS\\_Can\\_02001\)](#page-10-1)*

classes e.g. based on Priority ID, VCID and/or SDU Type.

queues available to filter received frames into.

When it comes to tunneling of ethernet frames, a common use case would be to filter any received SDU Type 05h (mapped tunneled 802.3 Ethernet frames) L-PDU for

It can help to handle first high priority traffic before lower priority traffic. Also it would be possible to put unwanted traffic in a separate queue to keep for further inspection

<span id="page-14-3"></span>**[CP\_SWS\_CanXL\_00117]** dOn L-PDU reception of [XLFF](#page-6-2), the frame shall be checked for consistency with CiA 611-1 chapter 5 SDU types specification.c*[\(SRS\\_Can\\_02001\)](#page-10-1)*

<span id="page-14-4"></span>**[CP\_SWS\_CanXL\_00118]** dIf the consistency check fails the received frame shall be discarded and a runtime error [CANXL\\_E\\_INV\\_DATA](#page-15-5) shall be reported.c*[\(SRS\\_Can\\_-](#page-10-1)*

As CAN XL is designed to scale from small to big systems and the payload range goes

The use of CAN XL HTH is similar to CAN HTH. See chapter "L-PDU transmission" of

The CAN HTH is used for mapping to logical transmission objects. Depending on available hardware features these might map to separate message objects or hardware

<span id="page-14-2"></span>**[CP\_SWS\_CanXL\_00010]** dAll used transmission queues for CAN XL frames shall be

CAN XL transmission queues could also have a size of one and therefore correspond to traditional CAN hardware objects. Transmission queues for CAN 2.0 and CAN FD

As the availability and behavior of hardware supported queues is is highly hardware vendor specific, there shall be no details given here. It is the responsibility of the CAN XL Driver vendor to document how the different CAN XL HTH behave. For same hardware there might be several mappings implemented depending of the spe-

<span id="page-14-5"></span>**[CP\_SWS\_CanXL\_00122]** dThe functions [CanXL\\_Transmit\(\)](#page-33-1) (for SDU Type 05h) and [CanXL\\_Write\(\)](#page-36-1) (for other SDU Types) shall transfer the [XLFF](#page-6-2) control information and data to hardware and shall request the start of transmission.c*[\(SRS\\_Can\\_-](#page-10-1)*

<span id="page-14-1"></span>**[CP\_SWS\_CanXL\_00011]** dAfter successful transmission of [XLFF](#page-6-2) on the bus, if SDU Type of the original transmission equals 05h (mapped tunneled 802.3 Ethernet frames) the CAN XL Driver shall call EthIf\_TxConfirmation() with the result E\_OK,

15 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

up to 2048 bytes, the specific hardware implementations may differ.

mapped individually to CAN XL HTHs.c*[\(SRS\\_Can\\_02001\)](#page-10-1)*

frames will be mapped similarly to CAN HTHs.

matching ethernet MAC address configured (see EthCtrlPhyAddress).

instead of filtering it out.

CAN Driver for details.

cific needs of the system.

*[02001\)](#page-10-1)*

supported queues.

<span id="page-14-0"></span>**7.4 Transmission Handling**

*[02001\)](#page-10-1)*

else CanIf\_TxConfirmation() shall be called.c*[\(SRS\\_Can\\_01051,](#page-10-3) [SRS\\_Can\\_-](#page-10-1)*

<span id="page-15-3"></span>**[CP\_SWS\_CanXL\_00012]** dIn case a transmission can't be performed successfully, if SDU Type of the original transmission equals 05h (mapped tunneled 802.3 Ethernet frames) the CAN XL Driver shall call EthIf\_TxConfirmation() with the result

<span id="page-15-4"></span>**[CP\_SWS\_CanXL\_00013]** dIn case a CAN XL controller is in another state than CAN\_CS\_STARTED, all buffers of the affected CAN XL controller shall be flushed.c

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [19] describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in BSW modules. Based on this foundation, the following section specifies particular

<span id="page-15-14"></span>**[CP\_SWS\_CanXL\_10024] Definiton of development errors in module CanXL** d

<span id="page-15-13"></span><span id="page-15-12"></span><span id="page-15-10"></span><span id="page-15-8"></span><span id="page-15-7"></span><span id="page-15-6"></span>*Type of error Related error code Error value* API Service called with wrong parameter CANXL\_E\_PARAM\_POINTER 0x01 API Service called with wrong parameter CANXL\_E\_PARAM\_HANDLE 0x02 API Service called with wrong parameter CANXL\_E\_PARAM\_DATA\_LENGTH 0x03 API Service called with wrong parameter CANXL\_E\_PARAM\_CONTROLLER 0x04 API Service used without initialization CANXL\_E\_UNINIT 0x05 Invalid parameter CANXL\_E\_INV\_PARAM 0x10 Invalid mode CANXL\_E\_INV\_MODE 0x11 Invalid clock unit index CANXL\_E\_INV\_CLKUNIT\_IDX 0x12

<span id="page-15-15"></span>**[CP\_SWS\_CanXL\_10025] Definiton of runtime errors in module CanXL** d

<span id="page-15-5"></span>*Type of error Related error code Error value* Invalid data CANXL\_E\_INV\_DATA 0x12

16 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

*[02001\)](#page-10-1)*

E\_NOT\_OK.c*[\(SRS\\_Can\\_02001\)](#page-10-1)*

<span id="page-15-0"></span>**7.5 Error Classification**

<span id="page-15-1"></span>**7.5.1 Development Errors**

<span id="page-15-2"></span>**7.5.2 Runtime Errors**

<span id="page-15-11"></span><span id="page-15-9"></span>c*()*

c*()*

errors arranged in the respective subsections below.

*[\(SRS\\_Can\\_02001\)](#page-10-1)*

<span id="page-16-0"></span>**7.5.3 Transient Faults**

<span id="page-16-1"></span>**7.5.4 Production Errors**

There are no additional transient faults.

There are no addtional production errors.

There are no addtional extended production errors.

17 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

<span id="page-16-2"></span>**7.5.5 Extended Production Errors**

<span id="page-17-0"></span>**8 API specification**

<span id="page-17-1"></span>**8.1 Imported types**

ComStack\_Types

Eth

c*()*

Please note, that the CAN XL Driver uses the MSN Can for parts that are shared with the [\[5,](#page-7-7) CAN Driver] and the MSN CanXL for extensions defined in this document. Deviating from SRS\_BSW\_00101 and SRS\_BSW\_00407, the CAN XL Driver does not provide separate Init and GetVersionInfo APIs with the MSN CanXL. Following SWS\_MemMap\_00022, memory sections associated with APIs defined in this document will use the MSN CanXL, and also symbolic name values referring to containers

defined in this document will use the MSN CanXL to follow TPS\_ECUC\_02108.

<span id="page-17-2"></span>**[CP\_SWS\_CanXL\_10023] Definition of imported datatypes of module CanXL** d

Can\_GeneralTypes.h Can\_HwHandleType ComStack\_Types.h BufReq\_ReturnType

ComStackTypes.h TimeStampQualType (draft) ComStackTypes.h TimeStampType (draft)

Eth\_GeneralTypes.h Eth\_TxErrorCounterValuesType

18 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

Eth\_GeneralTypes.h Eth\_TxStatsType

Std Std\_Types.h Std\_ReturnType

ComStackTypes.h TimeTupleType (draft) Eth\_GeneralTypes.h Eth\_BufIdxType Eth\_GeneralTypes.h Eth\_CounterType Eth\_GeneralTypes.h Eth\_DataType Eth\_GeneralTypes.h Eth\_FilterActionType Eth\_GeneralTypes.h Eth\_FrameType Eth\_GeneralTypes.h Eth\_ModeType Eth\_GeneralTypes.h Eth\_RxStatsType Eth\_GeneralTypes.h Eth\_RxStatusType

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType

In this chapter all types included from the following files are listed.

*Module Header File Imported Type* Can Can\_GeneralTypes.h Can\_ErrorStateType

<span id="page-18-0"></span>**8.2 Type definitions**

*Name* CanXL\_Params *Kind* Structure

<span id="page-18-3"></span>PriorityId

Vcid

SduType

Sec

*Available via* Can\_GeneralTypes.h

<span id="page-18-2"></span>**8.2.2 CanXL\_PduType**

*Name* CanXL\_PduType *Kind* Structure

*Description* Contains CAN XL specific information.

<span id="page-18-4"></span>swPduHandle

length

sdu

XLParams

AcceptanceField

<span id="page-18-5"></span>**[CP\_SWS\_CanXL\_10001] Definition of datatype CanXL\_Params** d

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

<span id="page-18-6"></span>**[CP\_SWS\_CanXL\_10026] Definition of datatype CanXL\_PduType** d

*Comment* Contains the PDU ID.

*Comment* Length of the data.

*Comment* SDU data pointer.

*Type* [CanXL\\_Params\\*](#page-18-3)

5

19 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

*Type* PduIdType

*Type* uint16

*Type* uint8\*

<span id="page-18-1"></span>**8.2.1 CanXL\_Params**

*Elements*

c*()*

*Elements*

4

*Description* This type extends the classical Can\_PduType with a larger PDU length, the CanXL\_Params and a

*Comment* Pointer to CAN XL params.

sec to indicate simple or extended content.

<span id="page-19-5"></span>**[CP\_SWS\_CanXL\_10027] Definition of datatype CanXL\_HwType** d

*Type* [CanXL\\_Params\\*](#page-18-3)

*Type* Can\_HwHandleType

*Type* uint8

*Comment* Pointer to CAN XL params.

controller.

*Description* This type defines a data structure which provides a CAN XL Hardware Object Handle including its

<span id="page-19-4"></span>**[CP\_SWS\_CanXL\_10004] Definition of API function CanXL\_EnableEgressTime**

<span id="page-19-3"></span>5

20 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

*Comment* ControllerId provided by CanIf, identifies the corresponding CAN XL

corresponding CAN Controller and therefore CanDrv as well as the specific CAN XL parameters.

*Comment* ID of the corresponding CAN XL Hardware Object Range.

*Available via* Can\_GeneralTypes.h

<span id="page-19-0"></span>**8.2.3 CanXL\_HwType**

*Name* CanXL\_HwType *Kind* Structure

XLParams

ControllerId

Hoh

*Available via* Can\_GeneralTypes.h

<span id="page-19-1"></span>**8.3 Function definitions**

<span id="page-19-2"></span>**8.3.1 CanXL\_EnableEgressTimeStamp**

*Service Name* CanXL\_EnableEgressTimeStamp

)

*Service ID [hex]* 0x17

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void CanXL\_EnableEgressTimeStamp ( uint8 CtrlIdx, Eth\_BufIdxType BufIdx

c*()*

*Elements*

c*()*

**Stamp** d

4

*Description* Activates egress time stamping on a dedicated message object. Some HW does store once the

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_00186]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14) Ethernet Driver]. It is called by the AUTOSAR Ethernet Interface to achieve compatible

<span id="page-20-3"></span>**[CP\_SWS\_CanXL\_00123]** dThe service [CanXL\\_EnableEgressTimeStamp\(\)](#page-19-3) has

<span id="page-20-4"></span>**[CP\_SWS\_CanXL\_10017] Definition of API function CanXL\_GetControllerMode** d

time stamping

BufIdx Index of the message buffer, where Application expects egress

egress time stamp marker and some HW needs it always before transmission. There will be no "disable" functionality, due to the fact, that the message type is always "time stamped" by

*Parameters (in)* CtrlIdx Index of the addresses controller.

no functionality and shall return without performing any action.c*()*

*Syntax* Std\_ReturnType CanXL\_GetControllerMode ( uint8 CtrlIdx,

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the communication state of the indexed controller

<span id="page-20-1"></span>Eth\_ModeType\* CtrlModePtr

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Parameters (out)* CtrlModePtr ETH\_MODE\_DOWN: the Rx/Tx communication of the controller is disabled

is enabled

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_91010]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14)

21 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

ETH\_MODE\_ACTIVE: the Rx/Tx communication of the controller

E\_NOT\_OK: controller mode could not be obtained

network design.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanXL.h

CAN XL agnostic behavior.

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* CanXL.h

Ethernet Driver].

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-20-0"></span>**8.3.2 CanXL\_GetControllerMode**

*Service Name* CanXL\_GetControllerMode

<span id="page-20-2"></span>)

c*()*

<span id="page-21-3"></span>**[CP\_SWS\_CanXL\_00046]** dThe function shall read the current communication state

The current communication state is set as described in [\[CP\\_SWS\\_CanXL\\_00113\]](#page-11-8) and

<span id="page-21-4"></span>**[CP\_SWS\_CanXL\_00047]** dIf development error detection is enabled: [CanXL\\_Get-](#page-20-1)[ControllerMode\(\)](#page-20-1) shall check the parameter [CtrlIdx](#page-20-2) for being valid. If the check fails, the function shall raise the development error [CANXL\\_E\\_PARAM\\_CONTROLLER](#page-15-6).c

<span id="page-21-1"></span>**[CP\_SWS\_CanXL\_00129]** dIf development error detection is enabled: [CanXL\\_Get-](#page-20-1)[ControllerMode\(\)](#page-20-1) shall raise the error [CANXL\\_E\\_UNINIT](#page-15-7) if the driver is not yet

<span id="page-21-6"></span>**[CP\_SWS\_CanXL\_10005] Definition of API function CanXL\_GetCounterValues** d

of the indexed controller.c*()*

[\[CP\\_SWS\\_CanXL\\_00002\]](#page-11-6).

initialized.c*[\(SRS\\_BSW\\_00369\)](#page-10-4)*

*Service ID [hex]* 0x14

*Parameters (inout)* None

*Available via* CanXL.h

CAN XL agnostic behavior.

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-21-0"></span>**8.3.3 CanXL\_GetCounterValues**

*Service Name* CanXL\_GetCounterValues

)

*Syntax* Std\_ReturnType CanXL\_GetCounterValues ( uint8 CtrlIdx,

*Return value* Std\_ReturnType E\_OK: success

<span id="page-21-2"></span>Eth\_CounterType\* CounterPtr

values is described at Eth\_CounterType.

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Parameters (out)* CounterPtr counter values according to IETF RFC 1757, RFC 1643 and RFC 2233.

*Description* Reads a list with drop counter values of the corresponding controller. The meaning of these

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_00226]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14) Ethernet Driver]. It is called by the AUTOSAR Ethernet Interface to achieve compatible

<span id="page-21-5"></span>**[CP\_SWS\_CanXL\_00048]** dThe service [CanXL\\_GetCounterValues\(\)](#page-21-2) has no func-

22 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

tionality and shall always return E\_NOT\_OK without performing any action.c*()*

E\_NOT\_OK: counter values read failure

*()*

<span id="page-22-1"></span>**8.3.4 CanXL\_GetCurrentTime**

*Service ID [hex]* 0x16

*Parameters (inout)* None

*Available via* CanXL.h

Ethernet Driver].

[POINTER](#page-15-8).c*()*

not yet initialized.c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* CanXL\_GetCurrentTime (obsolete)

)

*Syntax* Std\_ReturnType CanXL\_GetCurrentTime ( uint8 CtrlIdx,

*Return value* Std\_ReturnType E\_OK: successful

bits will be filled with 0.

[GetCurrentTime\(\)](#page-22-0) could happen in another partition.

**Tags:** atp.Status=obsolete

**rentTime** d

<span id="page-22-6"></span>**[CP\_SWS\_CanXL\_10006]**{OBSOLETE} **Definition of API function CanXL\_GetCur-**

<span id="page-22-0"></span>TimeStampQualType\* timeQualPtr, TimeStampType\* timeStampPtr

*Parameters (out)* timeQualPtr quality of HW time stamp, e.g. based on current drift timeStampPtr current time stamp

E\_NOT\_OK: failed

Important Note: Eth\_GetCurrentTime may be called within an exclusive area.

resolution is lower than the Eth\_TimeStampType resolution resp. range, than an the remaining

*Description* Returns a time value out of the HW registers according to the capability of the HW. Is the HW

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_00181]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14)

<span id="page-22-2"></span>**[CP\_SWS\_CanXL\_00025]**{OBSOLETE} dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the

<span id="page-22-3"></span>**[CP\_SWS\_CanXL\_00026]**{OBSOLETE} dIf development error detection is enabled: the function shall check the parameter timeQualPtr and timeStampPtr for being valid. If the check fails, the function shall raise the development error [CANXL\\_E\\_PARAM\\_-](#page-15-8)

<span id="page-22-4"></span>**[CP\_SWS\_CanXL\_00027]**{OBSOLETE} dThe function shall be pre compile time configurable On/Off by the configuration parameter [CanXLEthGlobalTimeSupport](#page-41-4).c*()*

<span id="page-22-5"></span>**[CP\_SWS\_CanXL\_00028]**{OBSOLETE} dIf development error detection is enabled: [CanXL\\_GetCurrentTime\(\)](#page-22-0) shall raise the error [CANXL\\_E\\_UNINIT](#page-15-7) if the driver is

In case the Com-Stack is distributed across several partitions, the Can/Ethernet stack could reside in a different partition than the StbM module calling [CanXL\\_GetCur](#page-22-0)[rentTime\(\)](#page-22-0) (via EthIf\_GetCurrentTime()) API, means the call of [CanXL\\_-](#page-22-0)

23 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

function shall raise the development error [CANXL\\_E\\_PARAM\\_CONTROLLER](#page-15-6).c*()*

*Parameters (in)* CtrlIdx Index of the addresses controller.

<span id="page-23-2"></span>**[CP\_SWS\_CanXL\_00029]**{OBSOLETE} dThe CAN XL module shall apply appropriate mechanisms to allow calls of [CanXL\\_GetCurrentTime\(\)](#page-22-0) from other partitions than

<span id="page-23-7"></span>**[CP\_SWS\_CanXL\_90000]**{DRAFT} **Definition of API function CanXL\_GetCurrent**

*Description* Reads the time tuple of the current time of the timestamp clock and the current time of the PHC

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_91017]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14)

<span id="page-23-3"></span>**[CP\_SWS\_CanXL\_00133]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function

<span id="page-23-4"></span>**[CP\_SWS\_CanXL\_00134]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter ClkUnitIdx for being valid. If the check fails, the

<span id="page-23-5"></span>**[CP\_SWS\_CanXL\_00135]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter currentTimeTuplePtr and currentTimeTuplePtr for being valid. If the check fails, the function shall raise the development error [CANXL\\_-](#page-15-8)

<span id="page-23-6"></span>**[CP\_SWS\_CanXL\_00136]**{DRAFT} dThe function shall be pre compile time configurable On/Off by the configuration parameter [CanXLEthGlobalTimeSupport](#page-41-4).c*()*

24 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

shall raise the development error [CANXL\\_E\\_PARAM\\_CONTROLLER](#page-15-6).c*()*

function shall raise the development error [CANXL\\_E\\_INV\\_CLKUNIT\\_IDX](#page-15-9).c*()*

ClkUnitIdx Index of the addressed clock unit to provide the time tuple

E\_NOT\_OK:Current time not available

in an atomic operation. If no PHC is supported, the PHC value will be a copy of the timestamp

<span id="page-23-0"></span>TimeTupleType currentTimeTuplePtr

its main function, e.g. by providing an CAN XL satellite.c*()*

*Syntax* Std\_ReturnType CanXL\_GetCurrentTimeTuple ( uint8 CtrlIdx, uint8 ClkUnitIdx,

*Parameters (in)* CtrlIdx Index of the addressed controller

*Parameters (out)* currentTimeTuplePtr Current time provided as time tuple *Return value* Std\_ReturnType E\_OK: Current time successfully provided

<span id="page-23-1"></span>**8.3.5 CanXL\_GetCurrentTimeTuple**

*Service Name* CanXL\_GetCurrentTimeTuple (draft)

)

clock value.

**Tags:** atp.Status=draft

*Service ID [hex]* 0x11

*Parameters (inout)* None

*Available via* CanXL.h

Ethernet Driver].

[E\\_PARAM\\_POINTER](#page-15-8).c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**TimeTuple** d

<span id="page-24-4"></span>**[CP\_SWS\_CanXL\_00137]**{DRAFT} dIf development error detection is enabled: [CanXL\\_GetCurrentTimeTuple\(\)](#page-23-0) shall raise the error [CANXL\\_E\\_UNINIT](#page-15-7) if the

In case the Com-Stack is distributed across several partitions, the Can/Ethernet stack could reside in a different partition than the StbM module calling [CanXL\\_GetCur](#page-23-0)[rentTimeTuple\(\)](#page-23-0) (via EthIf\_GetCurrentTimeTuple()) API, means the call of

<span id="page-24-5"></span>**[CP\_SWS\_CanXL\_00138]**{DRAFT} dThe CAN XL module shall apply appropriate mechanisms to allow calls of [CanXL\\_GetCurrentTimeTuple\(\)](#page-23-0) from other partitions

<span id="page-24-3"></span>**[CP\_SWS\_CanXL\_10007] Definition of API function CanXL\_GetEgressTime**

BufIdx Index of the message buffer, where Application expects egress

E\_NOT\_OK: failed to read time stamp.

time stamping

*Description* Reads back the egress time stamp on a dedicated message object. It must be called within the

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_00190]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14)

<span id="page-24-2"></span>**[CP\_SWS\_CanXL\_00031]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

25 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

[CanXL\\_GetCurrentTimeTuple\(\)](#page-23-0) could happen in another partition.

than its main function, e.g. by providing an CAN XL satellite.c*()*

*Syntax* Std\_ReturnType CanXL\_GetEgressTimeStamp ( uint8 CtrlIdx,

<span id="page-24-1"></span>Eth\_BufIdxType BufIdx,

*Parameters (in)* CtrlIdx Index of the addresses controller.

*Return value* Std\_ReturnType E\_OK: success

TxConfirmation() function.

raise the development error [CANXL\\_E\\_PARAM\\_CONTROLLER](#page-15-6).c*()*

TimeStampQualType\* timeQualPtr, TimeStampType\* timeStampPtr

*Parameters (out)* timeQualPtr quality of HW time stamp, e.g. based on current drift timeStampPtr current time stamp

driver is not yet initialized.c*()*

<span id="page-24-0"></span>**8.3.6 CanXL\_GetEgressTimeStamp**

*Service Name* CanXL\_GetEgressTimeStamp

)

*Service ID [hex]* 0x18

*Parameters (inout)* None

*Available via* CanXL.h

Ethernet Driver].

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**Stamp** d

<span id="page-25-2"></span>**[CP\_SWS\_CanXL\_00032]** dIf development error detection is enabled: the function shall check the parameter timeQualPtr and timeStampPtr for being valid. If the check fails, the function shall raise the development error [CANXL\\_E\\_PARAM\\_POINTER](#page-15-8).c*()*

<span id="page-25-6"></span>**[CP\_SWS\_CanXL\_00124]** dThe function shall be pre compile time configurable On/Off

<span id="page-25-3"></span>**[CP\_SWS\_CanXL\_00034]** dIf development error detection is enabled: [CanXL\\_GetE](#page-24-1)[gressTimeStamp\(\)](#page-24-1) shall raise the error [CANXL\\_E\\_UNINIT](#page-15-7) if the driver is not yet

<span id="page-25-7"></span>**[CP\_SWS\_CanXL\_10008] Definition of API function CanXL\_GetIngressTime**

DataPtr Pointer to the message buffer, where Application expects ingress

E\_NOT\_OK: failed to read time stamp.

time stamping

*Description* Reads back the ingress time stamp on a dedicated message object. It must be called within the

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_00195]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14)

<span id="page-25-4"></span>**[CP\_SWS\_CanXL\_00036]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-25-5"></span>**[CP\_SWS\_CanXL\_00037]** dIf development error detection is enabled: the function shall check the parameter DataPtr, timeQualPtr and timeStampPtr for being valid. If

26 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

by the configuration parameter [CanXLEthGlobalTimeSupport](#page-41-4).c*()*

initialized.c*()*

**Stamp** d

<span id="page-25-0"></span>**8.3.7 CanXL\_GetIngressTimeStamp**

*Service Name* CanXL\_GetIngressTimeStamp

)

*Service ID [hex]* 0x19

*Parameters (inout)* None

*Available via* CanXL.h

Ethernet Driver].

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanXL\_GetIngressTimeStamp ( uint8 CtrlIdx,

*Parameters (in)* CtrlIdx Index of the addresses controller.

*Return value* Std\_ReturnType E\_OK: success

RxIndication() function.

raise the development error [CANXL\\_E\\_PARAM\\_CONTROLLER](#page-15-6).c*()*

<span id="page-25-1"></span>const Eth\_DataType\* DataPtr, TimeStampQualType\* timeQualPtr, TimeStampType\* timeStampPtr

*Parameters (out)* timeQualPtr quality of HW time stamp, e.g. based on current drift timeStampPtr current time stamp

the check fails, the function shall raise the development error [CANXL\\_E\\_PARAM\\_-](#page-15-8)

<span id="page-26-7"></span>**[CP\_SWS\_CanXL\_00125]** dThe function shall be pre compile time configurable On/Off

<span id="page-26-2"></span>**[CP\_SWS\_CanXL\_00039]** dIf development error detection is enabled: [CanXL\\_Get-](#page-25-1)[IngressTimeStamp\(\)](#page-25-1) shall raise the error [CANXL\\_E\\_UNINIT](#page-15-7) if the driver is not yet

<span id="page-26-8"></span>**[CP\_SWS\_CanXL\_10018] Definition of API function CanXL\_GetPhysAddr** d

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Description* Obtains the physical source address used by the indexed controller

*Parameters (out)* PhysAddrPtr Physical source address (MAC address) in network byte order.

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_00052]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14)

<span id="page-26-3"></span>**[CP\_SWS\_CanXL\_00040]** dThe function shall read the source address used by the

<span id="page-26-4"></span>**[CP\_SWS\_CanXL\_00042]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-26-5"></span>**[CP\_SWS\_CanXL\_00043]** dIf development error detection is enabled: the function shall check the parameter PhysAddrPtr for being valid. If the check fails, the function

<span id="page-26-6"></span>**[CP\_SWS\_CanXL\_00044]** dIf development error detection is enabled: [CanXL\\_Get-](#page-26-1)[PhysAddr\(\)](#page-26-1) shall raise the error [CANXL\\_E\\_UNINIT](#page-15-7) if the driver is not yet initialized.c

27 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

by the configuration parameter [CanXLEthGlobalTimeSupport](#page-41-4).c*()*

[POINTER](#page-15-8).c*()*

initialized.c*()*

<span id="page-26-0"></span>**8.3.8 CanXL\_GetPhysAddr**

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Available via* CanXL.h

Ethernet Driver].

c*()*

*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* CanXL\_GetPhysAddr

*Syntax* void CanXL\_GetPhysAddr (

)

*Return value* void None

indexed controller (see [CanXLEthPhysAddress](#page-43-0)).c*()*

raise the development error [CANXL\\_E\\_PARAM\\_CONTROLLER](#page-15-6).c*()*

shall raise the development error [CANXL\\_E\\_PARAM\\_POINTER](#page-15-8).c*()*

<span id="page-26-1"></span>uint8 CtrlIdx, uint8\* PhysAddrPtr

<span id="page-27-0"></span>**8.3.9 CanXL\_GetRxStats**

*Service ID [hex]* 0x15

*Parameters (inout)* None

*Available via* CanXL.h

CAN XL agnostic behavior.

*Service ID [hex]* 0x1d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-27-1"></span>**8.3.10 CanXL\_GetTxErrorCounterValues**

*Service Name* CanXL\_GetTxErrorCounterValues

)

c*()*

**Values** d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* CanXL\_GetRxStats

)

*Syntax* Std\_ReturnType CanXL\_GetRxStats ( uint8 CtrlIdx,

*Return value* Std\_ReturnType E\_OK: success

<span id="page-27-5"></span>**[CP\_SWS\_CanXL\_10009] Definition of API function CanXL\_GetRxStats** d

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Parameters (out)* RxStats List of values according to IETF RFC 2819 (Remote Network

*Description* Returns the following list according to IETF RFC2819, where the maximal possible value shall

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_00233]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14) Ethernet Driver]. It is called by the AUTOSAR Ethernet Interface to achieve compatible

<span id="page-27-4"></span>**[CP\_SWS\_CanXL\_00020]** dThe service [CanXL\\_GetRxStats\(\)](#page-27-2) has no functionality

<span id="page-27-6"></span>**[CP\_SWS\_CanXL\_10010] Definition of API function CanXL\_GetTxErrorCounter**

Eth\_TxErrorCounterValuesType\* TxErrorCounterValues

<span id="page-27-3"></span>5

28 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

and shall always return E\_NOT\_OK without performing any action.c*()*

*Syntax* Std\_ReturnType CanXL\_GetTxErrorCounterValues ( uint8 CtrlIdx,

Monitoring Management Information Base)

denote an invalid value, e.g. if this counter is not available: 1. etherStatsDropEvents 2. ether StatsOctets 3. etherStatsPkts 4. etherStatsBroadcastPkts 5. etherStatsMulticastPkts 6. ether StatsCrcAlignErrors 7. etherStatsUndersizePkts 8. etherStatsOversizePkts 9. etherStats Fragments 10. etherStatsJabbers 11. etherStatsCollisions 12. etherStatsPkts64Octets 13.

Pkts256to511Octets 16. etherStatsPkts512to1023Octets 17. etherStatsPkts1024to1518Octets

etherStatsPkts65to127Octets 14. etherStatsPkts128to255Octets 15. etherStats

E\_NOT\_OK: drop counter could not be obtained

<span id="page-27-2"></span>Eth\_RxStatsType\* RxStats

4

*Description* Returns the list of Transmission Error Counters out of IETF RFC1213 and RFC1643 defined

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_91006]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14) Ethernet Driver]. It is called by the AUTOSAR Ethernet Interface to achieve compatible

<span id="page-28-2"></span>**[CP\_SWS\_CanXL\_00021]** dThe service [CanXL\\_GetTxErrorCounterValues\(\)](#page-27-3) has no functionality and shall always return E\_NOT\_OK without performing any ac-

<span id="page-28-3"></span>**[CP\_SWS\_CanXL\_10011] Definition of API function CanXL\_GetTxStats** d

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Parameters (out)* TxStats List of values to read statistic values for transmission.

*Description* Returns the list of Transmission Statistics out of IETF RFC1213 defined with Eth\_TxStatsType,

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_91005]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14) Ethernet Driver]. It is called by the AUTOSAR Ethernet Interface to achieve compatible

29 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

<span id="page-28-1"></span>Eth\_TxStatsType\* TxStats

transmission.

E\_NOTOK: Tx-statistics could not be obtained

E\_NOTOK: Tx-statistics could not be obtained

where the maximal possible value shall denote an invalid value, e.g. this counter is not

with Eth\_TxErrorCounterValuesType, where the maximal possible value shall denote an invalid

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Parameters (out)* TxErrorCounterValues List of values to read statistic error counter values for

value, e.g. this counter is not available.

*Return value* Std\_ReturnType E\_OK: success,

*Parameters (inout)* None

*Available via* CanXL.h

CAN XL agnostic behavior.

<span id="page-28-0"></span>**8.3.11 CanXL\_GetTxStats**

*Service ID [hex]* 0x1c

*Parameters (inout)* None

*Available via* CanXL.h

CAN XL agnostic behavior.

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* CanXL\_GetTxStats

)

*Syntax* Std\_ReturnType CanXL\_GetTxStats ( uint8 CtrlIdx,

*Return value* Std\_ReturnType E\_OK: success,

available.

c*()*

tion.c*()*

<span id="page-29-2"></span>**[CP\_SWS\_CanXL\_00022]** dThe service [CanXL\\_GetTxStats\(\)](#page-28-1) has no functionality

<span id="page-29-6"></span>**[CP\_SWS\_CanXL\_10012] Definition of API function CanXL\_ProvideTxBuffer** d

and shall always return E\_NOT\_OK without performing any action.c*()*

<span id="page-29-1"></span>Eth\_BufIdxType\* BufIdxPtr,

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

*Parameters (inout)* LenBytePtr In: desired length in bytes, out: granted length in bytes

BufPtr Pointer to the granted buffer

*Description* Provides access to a transmit buffer of the queue related to the specified priority

Priority Frame priority for transmit buffer queue selection

requests

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_00077]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14)

<span id="page-29-3"></span>**[CP\_SWS\_CanXL\_00058]** dThe function shall provide a transmit buffer resource. The CAN XL Driver shall lock the buffer until it receives a subsequent call of [CanXL\\_-](#page-33-1) [Transmit\(\)](#page-33-1) service with the buffer index returned in the BufIdxPtr parameter.c*()*

<span id="page-29-4"></span>**[CP\_SWS\_CanXL\_00059]** dIn case a matching configuration for parameter Priority exists in [CanXLEthEgressFifoIdx](#page-45-1) of the controller, the contained parameter [CanXLEthEgressFifoCanXLPriority](#page-44-1) and [CanXLEthEgressFifoCanXLQueue](#page-45-2) shall be used. Otherwise the defaults [CanXLCtrlEthDefaultPriority](#page-42-1) and

<span id="page-29-5"></span>**[CP\_SWS\_CanXL\_00060]** dIf a buffer requested with [CanXL\\_ProvideTxBuffer\(\)](#page-29-1) that is larger than the available buffer length, the buffer shall not be locked but return

30 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

BufIdxPtr Index to the granted buffer resource. To be used for subsequent

BUFREQ\_E\_NOT\_OK: request not accepted. BUFREQ\_E\_BUSY: all buffers in use BUFREQ\_E\_OVFL: requested buffer too large

*Syntax* BufReq\_ReturnType CanXL\_ProvideTxBuffer ( uint8 CtrlIdx, uint8 Priority,

> uint8\*\* BufPtr, uint16\* LenBytePtr

*Return value* BufReq\_ReturnType BUFREQ\_OK: success

<span id="page-29-0"></span>**8.3.12 CanXL\_ProvideTxBuffer**

*Service Name* CanXL\_ProvideTxBuffer

)

*Service ID [hex]* 0x09

*Parameters (out)*

Ethernet Driver].

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* CanXL.h

[CanXLEthDefaultQueue](#page-42-2) do apply.c*()*

the available length and BUFREQ\_E\_OVFL.c*()*

<span id="page-30-2"></span>**[CP\_SWS\_CanXL\_00061]** dIf all available buffers are in use the component shall re-

<span id="page-30-3"></span>**[CP\_SWS\_CanXL\_00063]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-30-4"></span>**[CP\_SWS\_CanXL\_00064]** dIf development error detection is enabled: the function shall check the parameter BufIdxPtr for being valid. If the check fails, the function shall

<span id="page-30-5"></span>**[CP\_SWS\_CanXL\_00065]** dIf development error detection is enabled: the function shall check the parameter BufPtr for being valid. If the check fails, the function shall

<span id="page-30-6"></span>**[CP\_SWS\_CanXL\_00066]** dIf development error detection is enabled: the function shall check the parameter LenBytePtr for being valid. If the check fails, the function

<span id="page-30-7"></span>**[CP\_SWS\_CanXL\_00067]** dIf development error detection is enabled: [CanXL\\_-](#page-29-1) [ProvideTxBuffer\(\)](#page-29-1) shall raise the error [CANXL\\_E\\_UNINIT](#page-15-7) if the driver is not yet

raise the development error [CANXL\\_E\\_PARAM\\_CONTROLLER](#page-15-6).c*()*

raise the development error [CANXL\\_E\\_PARAM\\_POINTER](#page-15-8).c*()*

raise the development error [CANXL\\_E\\_PARAM\\_POINTER](#page-15-8).c*()*

<span id="page-30-1"></span>uint8 CtrlIdx, uint8 QueueIdx,

shall raise the development error [CANXL\\_E\\_PARAM\\_POINTER](#page-15-8).c*()*

<span id="page-30-8"></span>**[CP\_SWS\_CanXL\_10020] Definition of API function CanXL\_Receive** d

Eth\_RxStatusType\* RxStatusPtr

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver QueueIdx Specifies the related queue

*Parameters (out)* RxStatusPtr Indicates whether a frame has been received and if so, whether

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_00095]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14)

31 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

more frames are available for the related queue.

*Reentrancy* Reentrant for different queues. Non Reentrant for the same queue.

turn BUFREQ\_E\_BUSY.c*()*

initialized.c*()*

<span id="page-30-0"></span>**8.3.13 CanXL\_Receive**

*Service ID [hex]* 0xB

*Parameters (inout)* None

*Return value* None

Ethernet Driver].

c*()*

*Available via* CanXL.h

*Sync/Async* Synchronous

*Service Name* CanXL\_Receive

*Syntax* void CanXL\_Receive (

)

*Description* Receive a frame from the related queue.

<span id="page-31-3"></span>**[CP\_SWS\_CanXL\_00068]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-31-4"></span>**[CP\_SWS\_CanXL\_00069]** dThe function shall read the next frame from the receive buffers of the corresponding queue referenced by parameter FifoIdx. The function passes the received frame to the Ethernet interface using the callback function EthIf\_RxIndication() and indicates if there are more frames in the receive

<span id="page-31-5"></span>**[CP\_SWS\_CanXL\_00132]** dIf development error detection is enabled: [CanXL\\_Re](#page-30-1)[ceive\(\)](#page-30-1) shall raise the error [CANXL\\_E\\_UNINIT](#page-15-7) if the driver is not yet initialized.c

<span id="page-31-6"></span>**[CP\_SWS\_CanXL\_10016] Definition of API function CanXL\_SetControllerMode** d

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

controller

controller

*Description* Enables / Disables Rx/Tx communication of the indexed controller. The result is reported

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_91009]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14)

<span id="page-31-2"></span>**[CP\_SWS\_CanXL\_00023]** dThe function shall store the current communication state

32 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

of the indexed controller without influencing the CAN XL controller hardware.c*()*

asynchronously via EthIf\_CtrlModeIndication.

CtrlMode ETH\_MODE\_DOWN: Disable Rx/Tx communication of the

ETH\_MODE\_ACTIVE: Enable Rx/Tx communication of the

E\_NOT\_OK: controller mode could not be changed

raise the development error [CANXL\\_E\\_PARAM\\_CONTROLLER](#page-15-6).c*()*

buffers.c*()*

<span id="page-31-0"></span>**8.3.14 CanXL\_SetControllerMode**

*Service Name* CanXL\_SetControllerMode

<span id="page-31-1"></span>)

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanXL.h

See also [subsection](#page-11-3) [7.2.1.](#page-11-3)

Ethernet Driver].

c*()*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType CanXL\_SetControllerMode ( uint8 CtrlIdx, Eth\_ModeType CtrlMode

*Return value* Std\_ReturnType E\_OK: success

*()*

<span id="page-32-2"></span>**[CP\_SWS\_CanXL\_00024]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-32-7"></span>**[CP\_SWS\_CanXL\_00130]** dIf development error detection is enabled: [CanXL\\_Set-](#page-31-1)[ControllerMode\(\)](#page-31-1) shall raise the error [CANXL\\_E\\_UNINIT](#page-15-7) if the driver is not yet

<span id="page-32-8"></span>**[CP\_SWS\_CanXL\_10015] Definition of API function CanXL\_SetPhysAddr** d

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver.

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_00151]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14)

<span id="page-32-3"></span>**[CP\_SWS\_CanXL\_00073]** dThe function shall update the source address used by the

<span id="page-32-4"></span>**[CP\_SWS\_CanXL\_00075]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-32-5"></span>**[CP\_SWS\_CanXL\_00076]** dIf development error detection is enabled: the function shall check the parameter PhysAddrPtr for being valid. If the check fails, the function

<span id="page-32-6"></span>**[CP\_SWS\_CanXL\_00077]** dIf development error detection is enabled: [CanXL\\_Set-](#page-32-1)[PhysAddr\(\)](#page-32-1) shall raise the error [CANXL\\_E\\_UNINIT](#page-15-7) if the driver is not yet initialized.c

33 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

PhysAddrPtr Pointer to memory containing the physical source address (MAC address) in network byte order.

raise the development error [CANXL\\_E\\_PARAM\\_CONTROLLER](#page-15-6).c*()*

initialized.c*()*

<span id="page-32-0"></span>**8.3.15 CanXL\_SetPhysAddr**

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanXL.h

Ethernet Driver].

c*()*

*()*

*Sync/Async* Synchronous

*Service Name* CanXL\_SetPhysAddr

*Syntax* void CanXL\_SetPhysAddr (

)

<span id="page-32-1"></span>uint8 CtrlIdx,

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

*Description* Sets the physical source address used by the indexed controller

raise the development error [CANXL\\_E\\_PARAM\\_CONTROLLER](#page-15-6).c*()*

shall raise the development error [CANXL\\_E\\_PARAM\\_POINTER](#page-15-8).c*()*

indexed controller (see [CanXLEthPhysAddress](#page-43-0)).c*()*

const uint8\* PhysAddrPtr

<span id="page-33-0"></span>**8.3.16 CanXL\_Transmit**

*Service ID [hex]* 0xA

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanXL.h

Ethernet Driver].

filled transmit buffer.c*()*

CanXL\_ProvideTxBuffer.

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

*Service Name* CanXL\_Transmit

*Syntax* Std\_ReturnType CanXL\_Transmit (

)

<span id="page-33-1"></span>uint8 CtrlIdx,

uint16 LenByte,

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

*Return value* Std\_ReturnType E\_OK: success

*Description* Triggers transmission of a previously filled transmit buffer

802.3 Ethernet frames) [XLFF](#page-6-2) on the CAN XL pyhsical bus.

raise the development error [CANXL\\_E\\_PARAM\\_CONTROLLER](#page-15-6).c*()*

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType , boolean TxConfirmation,

const uint8\* PhysAddrPtr

<span id="page-33-4"></span>**[CP\_SWS\_CanXL\_10003] Definition of API function CanXL\_Transmit** d

CtrlIdx Index of the controller within the context of the Driver

PhysAddrPtr Physical target address (MAC address) in network byte order

E\_NOT\_OK: transmission failed

BufIdx Index of the buffer resource FrameType Ethernet frame type

LenByte Data length in byte

TxConfirmation Activates transmission confirmation

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_00087]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14)

<span id="page-33-2"></span>**[CP\_SWS\_CanXL\_00078]** dThe function shall build the Ethernet header with the given physical target address (MAC address) and trigger the transmission of a previously

After transmission, the driver needs to release the allocated buffer. It is up to the implementation when the actual buffer release shall occur, e.g. within the context of the CanXL\_TxConfirmation, the Can\_MainFunction, or during the next

Note: Each successful transmission results in a SDU Type 05h (mapped tunneled

<span id="page-33-3"></span>**[CP\_SWS\_CanXL\_00081]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

34 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

<span id="page-34-2"></span>**[CP\_SWS\_CanXL\_00082]** dIf development error detection is enabled: the function shall check the parameter BufIdx for being valid. If the check fails, the function shall

<span id="page-34-3"></span>**[CP\_SWS\_CanXL\_00083]** dIf development error detection is enabled: the function shall check the parameter PhysAddrPtr for being valid. If the check fails, the function

<span id="page-34-4"></span>**[CP\_SWS\_CanXL\_00084]** dIf development error detection is enabled: the function shall check the controller mode for being active. If the check fails, the function shall

<span id="page-34-5"></span>**[CP\_SWS\_CanXL\_00085]** d[CanXL\\_Transmit\(\)](#page-33-1) shall return E\_NOT\_OK if it is called

<span id="page-34-8"></span>**[CP\_SWS\_CanXL\_00131]** dIf development error detection is enabled: [CanXL\\_-](#page-33-1) [Transmit\(\)](#page-33-1) shall raise the error [CANXL\\_E\\_UNINIT](#page-15-7) if the driver is not yet initialized.c

<span id="page-34-9"></span>**[CP\_SWS\_CanXL\_10014] Definition of API function CanXL\_TxConfirmation** d

*Parameters (in)* CtrlIdx Index of the controller within the context of the Driver

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_00100]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14)

<span id="page-34-6"></span>**[CP\_SWS\_CanXL\_00086]** dThe function shall check all filled transmit buffers for successful transmission. The function issues transmit confirmation for each transmitted frame using the callback function EthIf\_TxConfirmation() if requested by the

<span id="page-34-7"></span>**[CP\_SWS\_CanXL\_00087]** dIf transmission confirmation was enabled by a previous

35 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

call to [CanXL\\_Transmit\(\)](#page-33-1) the function shall release the buffer resource.c*()*

raise the development error [CANXL\\_E\\_INV\\_PARAM](#page-15-10).c*()*

raise the development error [CANXL\\_E\\_INV\\_MODE](#page-15-11).c*()*

<span id="page-34-0"></span>**8.3.17 CanXL\_TxConfirmation**

*Service ID [hex]* 0xC

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanXL.h

Ethernet Driver].

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* CanXL\_TxConfirmation

*Syntax* void CanXL\_TxConfirmation (

*Return value* void None *Description* Triggers frame transmission confirmation

previous call of [CanXL\\_Transmit\(\)](#page-33-1) service.c*()*

)

<span id="page-34-1"></span>uint8 CtrlIdx

*()*

c*()*

withour a prior call to [CanXL\\_ProvideTxBuffer\(\)](#page-29-1).c*()*

shall raise the development error [CANXL\\_E\\_PARAM\\_POINTER](#page-15-8).c*()*

<span id="page-35-3"></span>**[CP\_SWS\_CanXL\_00089]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-35-4"></span>**[CP\_SWS\_CanXL\_00090]** dIf development error detection is enabled: the function shall check the controller mode for being active. If the check fails, the function shall

<span id="page-35-5"></span>**[CP\_SWS\_CanXL\_00091]** dIf development error detection is enabled: [CanXL\\_Tx-](#page-34-1)[Confirmation\(\)](#page-34-1) shall raise the error [CANXL\\_E\\_UNINIT](#page-15-7) if the driver is not yet initial-

<span id="page-35-6"></span>**[CP\_SWS\_CanXL\_10013] Definition of API function CanXL\_UpdatePhysAddrFil-**

CtrlIdx Index of the controller within the context of the Driver

Action Add or remove the address from the controllers filter.

*Description* Update the physical source address to/from the indexed controller filter. If the controller is not capable to do the filtering, the software has to do this.

Note: This API is derived from Ethernet Driver ([SWS\_Eth\_00152]). For better understanding of the API's original intention you may check [\[8,](#page-7-10) Ethernet Interface] and [\[12,](#page-7-14)

<span id="page-35-1"></span>**[CP\_SWS\_CanXL\_00092]** dThe function shall update the physical address receive

36 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

Note for [\[CP\\_SWS\\_CanXL\\_00092\]](#page-35-1): See [section](#page-13-1) [7.3](#page-13-1) ["Reception Handling"](#page-13-1).

PhysAddrPtr Pointer to memory containing the physical destination address

destination address of the layer 2 packet.

E\_NOT\_OK: filter could not be changed

(MAC address) in network byte order. This is the multicast

raise the development error [CANXL\\_E\\_PARAM\\_CONTROLLER](#page-15-6).c*()*

raise the development error [CANXL\\_E\\_INV\\_MODE](#page-15-11).c*()*

<span id="page-35-0"></span>**8.3.18 CanXL\_UpdatePhysAddrFilter**

*Service Name* CanXL\_UpdatePhysAddrFilter

)

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanXL.h

Ethernet Driver].

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType CanXL\_UpdatePhysAddrFilter ( uint8 CtrlIdx,

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

<span id="page-35-2"></span>const uint8\* PhysAddrPtr, Eth\_FilterActionType Action

*Return value* Std\_ReturnType E\_OK: filter was successfully changed

filter of the indexed controller in case it is available.c*()*

ized.c*()*

**ter** d

<span id="page-36-2"></span>**[CP\_SWS\_CanXL\_00096]** dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-36-3"></span>**[CP\_SWS\_CanXL\_00097]** dIf development error detection is enabled the function shall check the parameter PhysAddrPtr for being valid. If the check fails, the function shall

<span id="page-36-4"></span>**[CP\_SWS\_CanXL\_00098]** dIf development error detection is enabled: [CanXL\\_Up](#page-35-2)[datePhysAddrFilter\(\)](#page-35-2) shall raise the error [CANXL\\_E\\_UNINIT](#page-15-7) if the driver is not

Hth Information which HW-transmit handle shall be used for transmit.

PduInfo Pointer to SDU user memory, Data Length and Identifier.

transmission. It provides the CAN XL specific parameters besides the hardware handle and

Implicitly this is also the information about the controller to use because the Hth numbers are unique inside one hardware unit.

development error occurred CAN\_BUSY: No TX hardware buffer available or pre-emptive call of CanXL\_Write that can't be

implemented re-entrant (see Can\_ReturnType)

raise the development error [CANXL\\_E\\_PARAM\\_CONTROLLER](#page-15-6).c*()*

<span id="page-36-5"></span>**[CP\_SWS\_CanXL\_10002] Definition of API function CanXL\_Write** d

*Return value* Std\_ReturnType E\_OK: Write command has been accepted E\_NOT\_OK:

*Description* This function is called by CanIf to pass a CAN XL message to the CAN XL driver for

The function is the counterpart to Can\_Write() and expects additional [XLFF](#page-6-2) specific

While Can\_Write() is used to request the transmission of CAN 2.0/FD frames, this function is used to request the transmission of CAN XL frames with following SDU

37 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

actual PDU information.

parameters given by XLParams in the PduInfo.

• 01h (content based CAN XL frames)

• 03h (tunneled CAN 2.0/FD frames)

• further SDU Types defined in [\[2,](#page-7-4) CiA611-1]

<span id="page-36-1"></span>Can\_HwHandleType Hth, [const CanXL\\_PduType\\*](#page-18-4) PduInfo

raise the development error [CANXL\\_E\\_PARAM\\_POINTER](#page-15-8).c*()*

yet initialized.c*()*

<span id="page-36-0"></span>**8.3.19 CanXL\_Write**

*Service Name* CanXL\_Write

*Sync/Async* Synchronous

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanXL.h

*Parameters (in)*

c*()*

Types:

*Syntax* Std\_ReturnType CanXL\_Write (

)

*Reentrancy* Reentrant for different Hth

SDU Type 05h (mapped tunneled 802.3 Ethernet frames) is not supported by this func-

For CAN 2.0 and CAN FD frames, a CanHardwareObject is configured as CAN HTH, while for CAN XL frames a CanXLHardwareObject is configured as CAN XL HTHs. A CanHardwareObject and a CanXLHardwareObject may share the same hardware

<span id="page-37-3"></span>**[CP\_SWS\_CanXL\_00121]** dWhen [CanXL\\_Write\(\)](#page-36-1) is called for transmitting a tunneled CAN 2.0/FD frame (SDU Type 03h), it is responsible to prepare the LLC data. Refer to [\[2,](#page-7-4) CiA611-1] for the structure. The LLC data byte 1 shall be assembled

<span id="page-37-5"></span>**[CP\_SWS\_CanXL\_00126]** d[CanXL\\_Write\(\)](#page-36-1) shall accept a null pointer as SDU ( Can\_PduType.Can\_SduPtrType = NULL) if the trigger transmit API is enabled for

<span id="page-37-6"></span>**[CP\_SWS\_CanXL\_00127]** dIf the trigger transmit API is enabled for the hardware object, [CanXL\\_Write\(\)](#page-36-1) shall interpret a null pointer as SDU (Can\_PduType.- Can\_SduPtrType = NULL) as request for using the trigger transmit interface. If so and the hardware object is free, [CanXL\\_Write\(\)](#page-36-1) shall call CanIf\_TriggerTransmit() with the total size of the allocated message buffer to acquire the PDU's data.c

The function first checks if the hardware transmit object that is identified by the HTH is

<span id="page-37-4"></span>**[CP\_SWS\_CanXL\_00103]** dThe function shall perform no actions if the hardware transmit object is busy with another transmit request for an L-PDU and shall return

<span id="page-37-0"></span>**[CP\_SWS\_CanXL\_00104]** dThe function shall return CAN\_BUSY if a preemptive call of [CanXL\\_Write\(\)](#page-36-1) has been issued, that could not be handled reentrant (i.e. a call

<span id="page-37-2"></span>**[CP\_SWS\_CanXL\_00106]** dIf development error detection is enabled: [CanXL\\_Write](#page-36-1) [\(\)](#page-36-1) shall raise the error [CANXL\\_E\\_UNINIT](#page-15-7) if the driver is not yet initialized.c*[\(SRS\\_-](#page-10-4)*

<span id="page-37-1"></span>**[CP\_SWS\_CanXL\_00107]** dIf development error detection is enabled: The function shall raise the error [CANXL\\_E\\_PARAM\\_HANDLE](#page-15-12) if the parameter Hth is not a configured

38 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

CAN XL Hardware Transmit Handle.c*[\(SRS\\_BSW\\_00323,](#page-10-6) [SRS\\_BSW\\_00369\)](#page-10-4)*

For other SDU Types the SDU data is transferred directly to hardware.

this hardware object (CanTriggerTransmitEnable = TRUE).c*()*

free and if another transmission request is ongoing for the same HTH.

tion and is exclusively used by [CanXL\\_Transmit\(\)](#page-33-1).

queue.

from:

*()*

CAN\_BUSY.c*()*

*[BSW\\_00369\)](#page-10-4)*

• ESI is always error active

• DLC of tunneled CAN 2.0/FD frame

with the same HTH).c*[\(SRS\\_BSW\\_00312\)](#page-10-5)*

• BRS is always disabled

c*[\(SRS\\_Can\\_02001\)](#page-10-1)*

<span id="page-38-5"></span>**[CP\_SWS\_CanXL\_00109]** dIf development error detection is enabled: The function shall raise the error [CANXL\\_E\\_INV\\_PARAM](#page-15-10) if the given SduType has the value 05h.c

<span id="page-38-4"></span>**[CP\_SWS\_CanXL\_00108]** dIf development error detection is enabled: If SDU Type has another value than 03h, the function shall raise the error [CANXL\\_E\\_PARAM\\_-](#page-15-13) [DATA\\_LENGTH](#page-15-13) if the length is 0 or exceeding 2048.c*[\(SRS\\_BSW\\_00323,](#page-10-6) [SRS\\_BSW\\_-](#page-10-4)*

<span id="page-38-8"></span>**[CP\_SWS\_CanXL\_00116]** dIf development error detection is enabled: The function shall raise the error [CANXL\\_E\\_INV\\_PARAM](#page-15-10) if the PduInfo is inconsistent according to

<span id="page-38-9"></span>**[CP\_SWS\_CanXL\_00119]** dIf development error detection is enabled: The function shall raise the error [CANXL\\_E\\_INV\\_PARAM](#page-15-10) if PduInfo->XLParams->Vcid is larger

<span id="page-38-6"></span>**[CP\_SWS\_CanXL\_00110]** dIf development error detection is enabled: The function shall raise [CANXL\\_E\\_PARAM\\_POINTER](#page-15-8) if the parameter PduInfo is a null pointer.c

<span id="page-38-7"></span>**[CP\_SWS\_CanXL\_00112]** dIf development error detection is enabled: The function shall raise [CANXL\\_E\\_PARAM\\_POINTER](#page-15-8) if the XLParams pointer is a null pointer.c

CiA 611-1 SDU types chapter 5.c*[\(SRS\\_BSW\\_00323,](#page-10-6) [SRS\\_BSW\\_00369\)](#page-10-4)*

Note: CAN XL Driver does not have additional callback notifications.

Note: CAN XL Driver does not have additional scheduled functions.

In this chapter all interfaces required from other modules are listed.

Note: This section defines all interfaces, which are required to fulfill the core function-

39 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

*[\(SRS\\_BSW\\_00323,](#page-10-6) [SRS\\_BSW\\_00369\)](#page-10-4)*

than 255.c*[\(SRS\\_BSW\\_00323,](#page-10-6) [SRS\\_BSW\\_00369\)](#page-10-4)*

*[\(SRS\\_BSW\\_00323,](#page-10-6) [SRS\\_BSW\\_00369\)](#page-10-4)*

*[\(SRS\\_BSW\\_00323,](#page-10-6) [SRS\\_BSW\\_00369\)](#page-10-4)*

<span id="page-38-0"></span>**8.4 Callback notifications**

<span id="page-38-1"></span>**8.5 Scheduled functions**

<span id="page-38-2"></span>**8.6 Expected interfaces**

<span id="page-38-3"></span>**8.6.1 Mandatory interfaces**

ality of the module.

*[00369\)](#page-10-4)*

received CAN XL Rx L-PDU to the CanIf after passing all filters and validation checks. It provides the CAN XL specific parameters besides the hardware and actual L-PDU information.

out. Triggered by previous <EthDrv>\_SetController Mode call. Can directly be called within the trigger

received by the indexed controller

<span id="page-39-3"></span>**[CP\_SWS\_CanXL\_10022] Definition of mandatory interfaces in module CanXL** d

CanIf\_XLRxIndication CanIf\_Can.h This service indicates a successful reception of a

CanXLTrcv\_ReportErrorState CanXLTrcv.h Reports each change of the CAN error state.

Note: This section defines all interfaces, which are required to fulfill an optional func-

<span id="page-39-2"></span>**[CP\_SWS\_CanXL\_10021] Definition of optional interfaces in module CanXL** d

EthIf\_CtrlModeIndication EthIf.h Called asynchronously when mode has been read

EthIf\_RxIndication EthIf.h Receive indication of an Ethernet frame which was

40 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

EthIf\_TxConfirmation EthIf.h Confirms frame transmission by the indexed

functions.

controller

*API Function Header File Description*

*API Function Header File Description*

Note: CAN XL Driver does not use configurable interfaces.

c*()*

c*()*

<span id="page-39-0"></span>**8.6.2 Optional interfaces**

<span id="page-39-1"></span>**8.6.3 Configurable interfaces**

tionality of the module.

<span id="page-40-0"></span>**9 Sequence diagrams**

net.

There are no sequence diagrams needed. The sequences do not differ to CAN/Ether-

41 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

<span id="page-41-0"></span>**10 Configuration specification**

<span id="page-41-1"></span>**10.1 How to read this chapter**

**SWS Item [ECUC\_Can\_00524] Container Name** CanXLGeneral **Parent Container** CanGeneral

**SWS Item [ECUC\_Can\_00525]**

**Type** EcucBooleanParamDef

**Parent Container** [CanXLGeneral](#page-41-5)

**Multiplicity** 1

**Parameter Name** CanXLEthGlobalTimeSupport

CAN XL Driver.

SWS\_BSWGeneral.

<span id="page-41-3"></span>**10.2.1 CanXLGeneral**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-41-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-41-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

**Description** This container is specified in the SWS CAN XL Driver and contains global parameters

**Description** Enables/Disables the Global Time APIs for the Ethernet Interface used when hardware timestamping is supported by CAN controller.

<span id="page-41-4"></span>5

42 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

intend to leave Chapter [10.1](#page-41-1) in the specification to guarantee comprehension.

Chapter [10.4](#page-53-1) specifies published information of the module CAN XL Driver.

<span id="page-41-2"></span>**10.2 Containers and configuration parameters**

of the parameters are described in Chapter [7](#page-11-0) and Chapter [8.](#page-17-0)

<span id="page-41-5"></span>of the CAN XL Driver.

4

**Link time** –

**Post-build time** –

**Description** This container is specified in the SWS CAN XL Driver and represents a CAN XL

**Link time** –

**Post-build time** –

**Description** Defines the default CAN XL Priority ID to be used for outgoing tunneled Ethernet

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-42-2"></span>5

43 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-42-3"></span>channel. If this container is present, the CAN driver will provide the extended CanXL

**Pre-compile time** X All Variants

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Can\_00499] Container Name** CanXLController **Parent Container** CanController

**SWS Item [ECUC\_Can\_00500] Parameter Name** CanXLCtrlEthDefaultPriority

**Type** EcucIntegerParamDef

**Parent Container** [CanXLController](#page-42-3)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Can\_00501] Parameter Name** CanXLEthDefaultQueue **Parent Container** [CanXLController](#page-42-3)

API.

<span id="page-42-1"></span>frames.

**Value Configuration Class**

**No Included Containers**

<span id="page-42-0"></span>**10.2.2 CanXLController**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

4 **Description** Defines the default CAN XL Queue to be used for outgoing tunneled Ethernet frames.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

**Link time** –

**Description** Specifies the unique 48-bit physical address (MAC address) of the controller in network

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

**Link time** –

**Description** Maps the Ethernet Interface access to the CAN XL controller to zero or one ECUC

**Link time** –

**Post-build time** –

5

44 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Pre-compile time** X All Variants

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Length** 17-17

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Can\_00511] Parameter Name** CanXLEthEcucPartitionRef

**Type** Reference to EcucPartition

**Parent Container** [CanXLController](#page-42-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Can\_00506] Parameter Name** CanXLEthPhysAddress **Parent Container** [CanXLController](#page-42-3)

**Type** EcucStringParamDef

**Regular Expression** ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

<span id="page-43-0"></span>byte order.

partitions.

**Type** EcucIntegerParamDef

4

<span id="page-44-3"></span>**[CP\_SWS\_CanXL\_00120]** dThe module shall operate as an independent instance in each of the partitions, means the called API will only target the partition it is called in.c

<span id="page-44-4"></span>**[CP\_SWS\_CanXL\_CONSTR\_00001]** dIf CanEcucPartitionRef references one or more ECUC partitions, CanXLEthControllerEcucPartitionRef shall have a

Note: CanXLEthControllerEcucPartitionRef may reference a different parti-

**Link time** –

**Description** Defines the CAN XL Priority ID to be used for outgoing tunneled Ethernet frames using

5

45 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE **Link time** –

<span id="page-44-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

**Value Configuration Class**

**Included Containers**

*()*

**Scope / Dependency** scope: local

<span id="page-44-0"></span>**10.2.3 CanXLEthEgressFifo**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Range** 0 .. 65535

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Can\_00502] Container Name** CanXLEthEgressFifo **Parent Container** [CanXLController](#page-42-3)

**SWS Item [ECUC\_Can\_00503]**

**Parent Container** [CanXLEthEgressFifo](#page-44-2)

**Type** EcucIntegerParamDef

**Container Name Multiplicity Scope / Dependency**

multiplicity of one and reference an ECUC partition as well.c*()*

tion than any reference in CanEcucPartitionRef.

**Description** Represents a Fifo at the egress side.

**Parameter Name** CanXLEthEgressFifoCanXLPriority

<span id="page-44-1"></span>this FIFO.

[CanXLEthEgressFifo](#page-44-2) 0..\* Represents a Fifo at the egress side. [CanXLEthIngressFifo](#page-45-3) 0..\* Represents a Fifo at the ingress side.

**Pre-compile time** X All Variants

<span id="page-45-2"></span>4

**Description** Defines the CAN XL Queue to be used for outgoing tunneled Ethernet frames using

**Link time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

withAuto = true

**Link time** –

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE **Link time** –

<span id="page-45-3"></span>5

46 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-45-0"></span>**10.2.4 CanXLEthIngressFifo**

**Post-Build Variant Multiplicity** true

**SWS Item [ECUC\_Can\_00507] Container Name** CanXLEthIngressFifo **Parent Container** [CanXLController](#page-42-3)

**Description** Represents a Fifo at the ingress side.

**SWS Item [ECUC\_Can\_00505] Parameter Name** CanXLEthEgressFifoIdx **Parent Container** [CanXLEthEgressFifo](#page-44-2) **Description** Egress Fifo index.

**SWS Item [ECUC\_Can\_00504]**

**Parent Container** [CanXLEthEgressFifo](#page-44-2)

**Type** EcucIntegerParamDef

**Parameter Name** CanXLEthEgressFifoCanXLQueue

this FIFO.

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-45-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

4

**Description** Defines the CAN XL Queue to be used for incoming tunneled Ethernet frames using

**Link time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

withAuto = true

accepted.

**Link time** –

**Description** Configures a VCID to be accepted by this FIFO. If not present, all VCIDs shall be

**Link time** –

5

47 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Configuration Parameters**

**Value Configuration Class**

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Multiplicity Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**SWS Item [ECUC\_Can\_00510] Parameter Name** CanXLEthIngressFifoVcid **Parent Container** [CanXLEthIngressFifo](#page-45-3)

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_Can\_00508] Parameter Name** CanXLEthIngressFifoIdx **Parent Container** [CanXLEthIngressFifo](#page-45-3) **Description** Ingress Fifo index.

**SWS Item [ECUC\_Can\_00509]**

**Parent Container** [CanXLEthIngressFifo](#page-45-3)

**Type** EcucIntegerParamDef

**Parameter Name** CanXLEthIngressFifoCanXLQueue

this FIFO.

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

4

**Description** This container is specified in the SWS CAN XL Driver and contains bit timing related

**Link time** –

error flag can safely destroy a CAN XL frame.

**Link time** –

5

48 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Description** Specifies the data segment baud rate of the controller in kbps.

**Link time** –

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

<span id="page-47-0"></span>**10.2.5 CanXLBaudrateConfig**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Can\_00512] Container Name** CanXLBaudrateConfig **Parent Container** CanControllerBaudrateConfig

**SWS Item [ECUC\_Can\_00513] Parameter Name** CanXLBaudRate **Parent Container** [CanXLBaudrateConfig](#page-47-1)

**Type** EcucFloatParamDef

**Range** [0 .. 20000]

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Can\_00523] Parameter Name** CanXLErrorSignaling **Parent Container** [CanXLBaudrateConfig](#page-47-1)

**Type** EcucBooleanParamDef

**Description** Specifies if error signaling shall be enabled.

frame.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-47-1"></span>configuration parameters of the CAN controller(s) for payload and CRC of a CAN XL

Note: The CAN XL baudrate should be at least twice the nominal bitrate so that an

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: Has to be at least twice as high as CanControllerBaudRate.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

4

**Link time** –

**Link time** –

**Link time** –

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE **Link time** –

5

49 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: Only relevant if CanXLTrcvPwmMode is disabled.

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**SWS Item [ECUC\_Can\_00516] Parameter Name** CanXLPwmO

**Parent Container** [CanXLBaudrateConfig](#page-47-1)

**Type** EcucIntegerParamDef

**Description** Specifies the PWM time offset.

**SWS Item [ECUC\_Can\_00514] Parameter Name** CanXLPwmL

**Parent Container** [CanXLBaudrateConfig](#page-47-1)

**Type** EcucIntegerParamDef

**Description** Specifies the PWM long phase length.

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Can\_00517] Parameter Name** CanXLPropSeg **Parent Container** [CanXLBaudrateConfig](#page-47-1)

**Type** EcucIntegerParamDef

**Description** Specifies propagation delay in time quantas.

**Value Configuration Class**

4

**Link time** –

**Link time** –

**Link time** –

50 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanXLSeg1

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanXLSeg2

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Can\_00519]**

**Parent Container** [CanXLBaudrateConfig](#page-47-1)

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_Can\_00518]**

**Parent Container** [CanXLBaudrateConfig](#page-47-1)

**Type** EcucIntegerParamDef

**Description** Specifies phase segment 1 in time quantas.

**Description** Specifies phase segment 2 in time quantas.

**SWS Item [ECUC\_Can\_00515] Parameter Name** CanXLPwmS

**Parent Container** [CanXLBaudrateConfig](#page-47-1)

**Type** EcucIntegerParamDef

**Description** Specifies the PWM short phase length.

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**SWS Item [ECUC\_Can\_00521] Parameter Name** CanXLSspOffset **Parent Container** [CanXLBaudrateConfig](#page-47-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Can\_00522] Parameter Name** CanXLTrcvPwmMode **Parent Container** [CanXLBaudrateConfig](#page-47-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_Can\_00520] Parameter Name** CanXLSyncJumpWidth **Parent Container** [CanXLBaudrateConfig](#page-47-1)

**Type** EcucIntegerParamDef

**Description** Specifies the Transmitter Delay Compensation Offset in minimum time quanta. If this

See ECUC\_Can\_00494 for details.

**Link time** –

**Link time** –

**Description** Specifies the synchronization jump width for the controller in time quantas.

**Link time** –

**Link time** –

51 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Description** Specifies if the transceiver shall be set to the PWM mode.

parameter is configured, the Transmitter Delay Compensation is done by measurement of the CAN controller. If not specified, Transmitter Delay Compensation is disabled.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-51-0"></span>**10.2.6 CanXLHardwareObject**

**SWS Item [ECUC\_Can\_00526] Container Name** CanXLHardwareObject

**SWS Item [ECUC\_Can\_00327] Parameter Name** CanObjectType **Parent Container** [CanXLHardwareObject](#page-51-1)

**Type** EcucEnumerationParamDef

**Range** RECEIVE Receive HOH

**Description** Holds the handle ID of CAN XL HRH or HTH.

**Description** This container is specified in the SWS CAN XL Driver and contains the configuration (parameters) of CAN XL Hardware Objects.

**Link time** –

**Description** Specifies if the HardwareObject is used as Transmit or as Receive object

**Link time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

52 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Description** Reference to CAN Controller to which the HOH is associated to.

TRANSMIT Transmit HOH

<span id="page-51-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Parent Container** CanConfigSet

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Can\_00322] Parameter Name** CanControllerRef **Parent Container** [CanXLHardwareObject](#page-51-1)

**Type** Reference to CanController

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Can\_00527] Parameter Name** CanXLObjectId **Parent Container** [CanXLHardwareObject](#page-51-1)

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

4

**Description** Reference to CanMainFunctionPeriod. If configured, this hardware object will be polled.

**Link time** –

**Link time** –

[CanXLHwFilter](#page-52-1) 0..\* This container is only valid for CAN XL HRHs and contains the

**Description** This container is only valid for CAN XL HRHs and contains the configuration (parameters) of one hardware filter.

specific and shall be filled in by the VSMD.

**Link time** –

53 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

configuration (parameters) of one hardware filter.

<span id="page-52-1"></span>This container is intentionally left empty, because the parameters are very hardware

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

This container is intentionally left empty, because the parameters are very hardware specific and shall be filled in by the VSMD.

dependency: The referenced CanController has to contain a CanXLController.

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Can\_00528] Container Name** CanXLHwFilter **Parent Container** [CanXLHardwareObject](#page-51-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

<span id="page-52-0"></span>**10.2.7 CanXLHwFilter**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Can\_00438]**

**Parameter Name** CanMainFunctionRWPeriodRef **Parent Container** [CanXLHardwareObject](#page-51-1)

**Type** Reference to CanMainFunctionRWPeriods

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

<span id="page-53-0"></span>**10.3 Configuration Hints**

as Link State on the Ethernet side.

<span id="page-53-1"></span>**10.4 Published Information**

managing channel via the ComMManageReference.

The CAN XL bus is expected to be controlled only via the CAN stack, while the Ethernet stack switches the CAN XL bus like a virtual bus, and the real bus state is only visible

The ComM has support for this kind of connection between different ComM Channels, the pattern being mainly used for VLANs that shall not have separate network management. This support comes in the form of a managing channel (here the ComM Channel linked to the CanController) and one or more managed channels (here all Ethernet channels, including all VLANs). The managed channels refer to the

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

54 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

<span id="page-54-0"></span>**A Not applicable requirements**

tion.c*()*

<span id="page-54-1"></span>**[CP\_SWS\_CanXL\_00999]** dThese requirements are not applicable to this specifica-

55 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

<span id="page-55-0"></span>**B Change History**

**lease R22-11**

[\[CP\\_SWS\\_CanXL\\_00001\]](#page-11-5) [\[CP\\_SWS\\_CanXL\\_00002\]](#page-11-6) [\[CP\\_SWS\\_CanXL\\_00003\]](#page-11-7) [\[CP\\_SWS\\_CanXL\\_00004\]](#page-12-1) [\[CP\\_SWS\\_CanXL\\_00005\]](#page-12-2) [\[CP\\_SWS\\_CanXL\\_00006\]](#page-13-3) [\[CP\\_SWS\\_CanXL\\_00007\]](#page-13-4) [\[CP\\_SWS\\_CanXL\\_00008\]](#page-13-5) [\[CP\\_SWS\\_CanXL\\_00009\]](#page-13-2) [\[CP\\_SWS\\_CanXL\\_00010\]](#page-14-2) [\[CP\\_SWS\\_CanXL\\_00011\]](#page-14-1) [\[CP\\_SWS\\_CanXL\\_00012\]](#page-15-3) [\[CP\\_SWS\\_CanXL\\_00013\]](#page-15-4) [\[CP\\_SWS\\_CanXL\\_00020\]](#page-27-4) [\[CP\\_SWS\\_CanXL\\_00021\]](#page-28-2) [\[CP\\_SWS\\_CanXL\\_00022\]](#page-29-2) [\[CP\\_SWS\\_CanXL\\_00023\]](#page-31-2) [\[CP\\_SWS\\_CanXL\\_00024\]](#page-32-2) [\[CP\\_SWS\\_CanXL\\_00025\]](#page-22-2) [\[CP\\_SWS\\_CanXL\\_00026\]](#page-22-3) [\[CP\\_SWS\\_CanXL\\_00027\]](#page-22-4) [\[CP\\_SWS\\_CanXL\\_00028\]](#page-22-5) [\[CP\\_SWS\\_CanXL\\_00029\]](#page-23-2) [\[CP\\_SWS\\_CanXL\\_00031\]](#page-24-2) [\[CP\\_SWS\\_CanXL\\_00032\]](#page-25-2) [\[CP\\_SWS\\_CanXL\\_00034\]](#page-25-3) [\[CP\\_SWS\\_CanXL\\_00036\]](#page-25-4)

<span id="page-55-2"></span>**B.1.1 Added Specification Items in R22-11**

**Number Heading**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-55-1"></span>**B.1 Change History of this document according to AUTOSAR Re-**

5

56 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

specification items do not appear as hyperlinks in the document.

4

5

57 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Number Heading**

[\[CP\\_SWS\\_CanXL\\_00037\]](#page-25-5) [\[CP\\_SWS\\_CanXL\\_00039\]](#page-26-2) [\[CP\\_SWS\\_CanXL\\_00040\]](#page-26-3) [\[CP\\_SWS\\_CanXL\\_00042\]](#page-26-4) [\[CP\\_SWS\\_CanXL\\_00043\]](#page-26-5) [\[CP\\_SWS\\_CanXL\\_00044\]](#page-26-6) [\[CP\\_SWS\\_CanXL\\_00046\]](#page-21-3) [\[CP\\_SWS\\_CanXL\\_00047\]](#page-21-4) [\[CP\\_SWS\\_CanXL\\_00048\]](#page-21-5) [\[CP\\_SWS\\_CanXL\\_00058\]](#page-29-3) [\[CP\\_SWS\\_CanXL\\_00059\]](#page-29-4) [\[CP\\_SWS\\_CanXL\\_00060\]](#page-29-5) [\[CP\\_SWS\\_CanXL\\_00061\]](#page-30-2) [\[CP\\_SWS\\_CanXL\\_00063\]](#page-30-3) [\[CP\\_SWS\\_CanXL\\_00064\]](#page-30-4) [\[CP\\_SWS\\_CanXL\\_00065\]](#page-30-5) [\[CP\\_SWS\\_CanXL\\_00066\]](#page-30-6) [\[CP\\_SWS\\_CanXL\\_00067\]](#page-30-7) [\[CP\\_SWS\\_CanXL\\_00068\]](#page-31-3) [\[CP\\_SWS\\_CanXL\\_00069\]](#page-31-4) [\[CP\\_SWS\\_CanXL\\_00073\]](#page-32-3) [\[CP\\_SWS\\_CanXL\\_00075\]](#page-32-4) [\[CP\\_SWS\\_CanXL\\_00076\]](#page-32-5) [\[CP\\_SWS\\_CanXL\\_00077\]](#page-32-6) [\[CP\\_SWS\\_CanXL\\_00078\]](#page-33-2) [\[CP\\_SWS\\_CanXL\\_00081\]](#page-33-3) [\[CP\\_SWS\\_CanXL\\_00082\]](#page-34-2) [\[CP\\_SWS\\_CanXL\\_00083\]](#page-34-3) [\[CP\\_SWS\\_CanXL\\_00084\]](#page-34-4) [\[CP\\_SWS\\_CanXL\\_00085\]](#page-34-5) [\[CP\\_SWS\\_CanXL\\_00086\]](#page-34-6) [\[CP\\_SWS\\_CanXL\\_00087\]](#page-34-7) [\[CP\\_SWS\\_CanXL\\_00089\]](#page-35-3) [\[CP\\_SWS\\_CanXL\\_00090\]](#page-35-4) [\[CP\\_SWS\\_CanXL\\_00091\]](#page-35-5) [\[CP\\_SWS\\_CanXL\\_00092\]](#page-35-1) [\[CP\\_SWS\\_CanXL\\_00096\]](#page-36-2) [\[CP\\_SWS\\_CanXL\\_00097\]](#page-36-3) [\[CP\\_SWS\\_CanXL\\_00098\]](#page-36-4)

4

5

58 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Number Heading**

[\[CP\\_SWS\\_CanXL\\_00103\]](#page-37-4) [\[CP\\_SWS\\_CanXL\\_00104\]](#page-37-0) [\[CP\\_SWS\\_CanXL\\_00106\]](#page-37-2) [\[CP\\_SWS\\_CanXL\\_00107\]](#page-37-1) [\[CP\\_SWS\\_CanXL\\_00108\]](#page-38-4) [\[CP\\_SWS\\_CanXL\\_00109\]](#page-38-5) [\[CP\\_SWS\\_CanXL\\_00110\]](#page-38-6) [\[CP\\_SWS\\_CanXL\\_00112\]](#page-38-7) [\[CP\\_SWS\\_CanXL\\_00113\]](#page-11-8) [\[CP\\_SWS\\_CanXL\\_00114\]](#page-11-9) [\[CP\\_SWS\\_CanXL\\_00116\]](#page-38-8) [\[CP\\_SWS\\_CanXL\\_00117\]](#page-14-3) [\[CP\\_SWS\\_CanXL\\_00118\]](#page-14-4) [\[CP\\_SWS\\_CanXL\\_00119\]](#page-38-9) [\[CP\\_SWS\\_CanXL\\_00120\]](#page-44-3) [\[CP\\_SWS\\_CanXL\\_00121\]](#page-37-3) [\[CP\\_SWS\\_CanXL\\_00122\]](#page-14-5) [\[CP\\_SWS\\_CanXL\\_00123\]](#page-20-3) [\[CP\\_SWS\\_CanXL\\_00124\]](#page-25-6) [\[CP\\_SWS\\_CanXL\\_00125\]](#page-26-7) [\[CP\\_SWS\\_CanXL\\_00126\]](#page-37-5) [\[CP\\_SWS\\_CanXL\\_00127\]](#page-37-6) [\[CP\\_SWS\\_CanXL\\_00128\]](#page-11-10) [\[CP\\_SWS\\_CanXL\\_00129\]](#page-21-1) [\[CP\\_SWS\\_CanXL\\_00130\]](#page-32-7) [\[CP\\_SWS\\_CanXL\\_00131\]](#page-34-8) [\[CP\\_SWS\\_CanXL\\_00132\]](#page-31-5) [\[CP\\_SWS\\_CanXL\\_00999\]](#page-54-1) [\[CP\\_SWS\\_CanXL\\_10001\]](#page-18-5) [\[CP\\_SWS\\_CanXL\\_10002\]](#page-36-5) [\[CP\\_SWS\\_CanXL\\_10003\]](#page-33-4) [\[CP\\_SWS\\_CanXL\\_10004\]](#page-19-4) [\[CP\\_SWS\\_CanXL\\_10005\]](#page-21-6) [\[CP\\_SWS\\_CanXL\\_10006\]](#page-22-6) [\[CP\\_SWS\\_CanXL\\_10007\]](#page-24-3) [\[CP\\_SWS\\_CanXL\\_10008\]](#page-25-7) [\[CP\\_SWS\\_CanXL\\_10009\]](#page-27-5) [\[CP\\_SWS\\_CanXL\\_10010\]](#page-27-6) [\[CP\\_SWS\\_CanXL\\_10011\]](#page-28-3)

4

**Table B.1: Added Specification Items in R22-11**

59 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Number Heading**

<span id="page-58-0"></span>**B.1.2 Changed Specification Items in R22-11**

<span id="page-58-1"></span>**B.1.3 Deleted Specification Items in R22-11**

<span id="page-58-2"></span>**B.1.4 Added Constraints in R22-11**

<span id="page-58-3"></span>**B.1.5 Changed Constraints in R22-11**

[\[CP\\_SWS\\_CanXL\\_10012\]](#page-29-6) [\[CP\\_SWS\\_CanXL\\_10013\]](#page-35-6) [\[CP\\_SWS\\_CanXL\\_10014\]](#page-34-9) [\[CP\\_SWS\\_CanXL\\_10015\]](#page-32-8) [\[CP\\_SWS\\_CanXL\\_10016\]](#page-31-6) [\[CP\\_SWS\\_CanXL\\_10017\]](#page-20-4) [\[CP\\_SWS\\_CanXL\\_10018\]](#page-26-8) [\[CP\\_SWS\\_CanXL\\_10020\]](#page-30-8) [\[CP\\_SWS\\_CanXL\\_10021\]](#page-39-2) [\[CP\\_SWS\\_CanXL\\_10022\]](#page-39-3) [\[CP\\_SWS\\_CanXL\\_10023\]](#page-17-2) [\[CP\\_SWS\\_CanXL\\_10024\]](#page-15-14) [\[CP\\_SWS\\_CanXL\\_10025\]](#page-15-15) [\[CP\\_SWS\\_CanXL\\_10026\]](#page-18-6) [\[CP\\_SWS\\_CanXL\\_10027\]](#page-19-5) [\[CP\\_SWS\\_CanXL\\_CONSTR\\_-](#page-44-4)

[00001\]](#page-44-4)

none

none

none

none

<span id="page-59-0"></span>**B.1.6 Deleted Constraints in R22-11**

60 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

none

<span id="page-60-0"></span>**B.2 Change History of this document according to AUTOSAR Re-**

[\[CP\\_SWS\\_CanXL\\_90000\]](#page-23-7) Definition of API function CanXL\_GetCurrentTimeTuple

[\[CP\\_SWS\\_CanXL\\_10006\]](#page-22-6) Definition of API function CanXL\_GetCurrentTime

[\[CP\\_SWS\\_CanXL\\_10021\]](#page-39-2) Definition of optional interfaces in module CanXL [\[CP\\_SWS\\_CanXL\\_10023\]](#page-17-2) Definition of imported datatypes of module CanXL [\[CP\\_SWS\\_CanXL\\_10024\]](#page-15-14) Definiton of development errors in module CanXL

[\[CP\\_SWS\\_CanXL\\_10007\]](#page-24-3) Definition of API function CanXL\_GetEgressTimeStamp [\[CP\\_SWS\\_CanXL\\_10008\]](#page-25-7) Definition of API function CanXL\_GetIngressTimeStamp

**Table B.3: Changed Specification Items in R23-11**

61 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

**Table B.2: Added Specification Items in R23-11**

**lease R23-11**

[\[CP\\_SWS\\_CanXL\\_00133\]](#page-23-3) [\[CP\\_SWS\\_CanXL\\_00134\]](#page-23-4) [\[CP\\_SWS\\_CanXL\\_00135\]](#page-23-5) [\[CP\\_SWS\\_CanXL\\_00136\]](#page-23-6) [\[CP\\_SWS\\_CanXL\\_00137\]](#page-24-4) [\[CP\\_SWS\\_CanXL\\_00138\]](#page-24-5)

[\[CP\\_SWS\\_CanXL\\_00025\]](#page-22-2) [\[CP\\_SWS\\_CanXL\\_00026\]](#page-22-3) [\[CP\\_SWS\\_CanXL\\_00027\]](#page-22-4) [\[CP\\_SWS\\_CanXL\\_00028\]](#page-22-5) [\[CP\\_SWS\\_CanXL\\_00029\]](#page-23-2)

none

<span id="page-60-1"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-60-2"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-60-3"></span>**B.2.3 Deleted Specification Items in R23-11**

**Number Heading**

**Number Heading**

<span id="page-61-0"></span>**B.2.4 Added Constraints in R23-11**

<span id="page-61-1"></span>**B.2.5 Changed Constraints in R23-11**

<span id="page-61-2"></span>**B.2.6 Deleted Constraints in R23-11**

62 of 62 Document ID 1014: AUTOSAR\_CP\_SWS\_CANXLDriver

none

none

none