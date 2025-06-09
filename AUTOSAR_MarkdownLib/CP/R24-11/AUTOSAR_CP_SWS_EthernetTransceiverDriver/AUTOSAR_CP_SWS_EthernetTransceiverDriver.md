• Support of multi-gigabite( 2.5Gbit/s,

• Support for clause 45 MII register

EthTrcvGeneral to EthTrcvConfig

• Missing run time error added

• withAuto=TRUE for EthTrcvIdx

• New runtime error and return code

• Detailing added in buffer handling

5Gbit/s, 10Gbit/s)

• Multicore Support

• Editorial changes

• Editorial changes

• MACSec support

• Editorial changes

handling modified

• Editorial changes

5

1 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

• Change the container of EthTrcvEnablePLCA from

access

**Document Title** Specification of Ethernet

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 431

Transceiver Driver

**Document Change History**

• EthTrcvGetTransceiverModeApi and

• Eth\_GeneralTypes removed from

• Introduction WakeOnDataLine

• Introduction 10BASE-T1S

• 2500Mbit Ethernet Support

• Uniformatisation Eth\_Mode Type

• Explicite transceiver link control

• Minor corrections and adaptions

• Improved Switch integration

Default Error Tracer

Asynchronous API

• Editorial changes

documentation

Administration • 1000 kbit Ethernet Support

5

2 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Administration • EthTrcv\_GetVersionInfo revised

• Change from Synchronous to

• Ethernet Wakeup Support

• Support of API deviation for asynchronous implementation

• Removed chapter(s) on change

• Configuration via Switch or Mii

• 100BASE-T1 test mode support

• EthTrcv\_TransceiverInit functionality merged into EthTrcv\_Init API

• Development Error Tracer renamed to

• Introduction of Eth\_GeneralTypes.h

• Changed Document Status from final to

• Support of host controllers with multiple

imported module list

• Cable Diagnostic

published

cores

EthTrcvSetTransceiverModeApi obsolete

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2020-11-30 R20-11

2019-11-29 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

• Further post-build configurable

parameter EthTrcvWaitCount

• Additional development error in EthTrcv\_GetVersionInfo API

• Improved description of 'XxxCtrlIdx'

• Specification of behaviour for state switch into already active state

• Configuration enhanced by additional

• 'Instance ID' removed from Version Info (concerns EthTrcv\_GetVersionInfo API)

parameters

semantics

4

Administration • Initial Release

3 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-9-0) 10

[2 Acronyms and Abbreviations](#page-11-0) 12

[3 Related documentation](#page-12-0) 13

[4 Constraints and assumptions](#page-13-0) 14

[5 Dependencies to other modules](#page-14-0) 15

[6 Requirements Tracing](#page-15-0) 16

[7 Functional specification](#page-16-0) 17

[8 API specification](#page-24-0) 25

5 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

[8.1 Imported types](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2 Type definitions](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2.1 EthTrcv\\_ConfigType](#page-24-3) . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2.2 EthTrcv\\_LinkStateType](#page-25-0) . . . . . . . . . . . . . . . . . . . . . 26 [8.2.3 EthTrcv\\_StateType](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.2.4 EthTrcv\\_BaudRateType](#page-25-2) . . . . . . . . . . . . . . . . . . . . . 26 [8.2.5 EthTrcv\\_DuplexModeType](#page-26-0) . . . . . . . . . . . . . . . . . . . 27 [8.2.6 EthTrcv\\_ WakeupModeType](#page-26-1) . . . . . . . . . . . . . . . . . . 27 [8.2.7 EthTrcv\\_ PhyTestModeType](#page-27-0) . . . . . . . . . . . . . . . . . . . 28 [8.2.8 EthTrcv\\_ PhyLoopbackModeType](#page-28-0) . . . . . . . . . . . . . . . 29 [8.2.9 EthTrcv\\_ PhyTxModeType](#page-28-1) . . . . . . . . . . . . . . . . . . . 29 [8.2.10 EthTrcv\\_ CableDiagResultType](#page-29-0) . . . . . . . . . . . . . . . . . 30

[7.1 Ethernet BSW stack](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.1.1 Indexing scheme](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.1.2 Requirements](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.3 Configuration description](#page-18-0) . . . . . . . . . . . . . . . . . . . . 19 [7.1.4 Wake-up support](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.1.4.1 Wake-up and Sleep on dataline](#page-20-0) . . . . . . . . . . . . 21 [7.1.5 PLCA support](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.1.6 Handling of cable diagnostic](#page-21-0) . . . . . . . . . . . . . . . . . . 22 [7.2 Error Classification](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.1 Development Errors](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.2 Runtime Errors](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.3 Production Errors](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.2.4 Extended Production Errors](#page-23-1) . . . . . . . . . . . . . . . . . . . 24

[4.1 Limitations](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 Applicability to car domains](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14

[3.1 Input documents](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [3.2 Related standards and norms](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . 13 [3.3 Related specification](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

**Contents**

[8.2.11 EthTrcv\\_MacMethodType](#page-29-1) . . . . . . . . . . . . . . . . . . . . 30 [8.3 Function definitions](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.1 EthTrcv\\_Init](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.1.1 Initialization of OA TC10 PHYs](#page-32-0) . . . . . . . . . . . . 33 [8.3.2 EthTrcv\\_SetTransceiverMode](#page-33-0) . . . . . . . . . . . . . . . . . . 34 [8.3.2.1 ETH\\_MODE\\_DOWN request](#page-34-0) . . . . . . . . . . . . . 35

[8.3.2.2 ETH\\_MODE\\_ACTIVE\\_WITH\\_WAKEUP\\_REQUEST](#page-36-0)

6 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

[8.3.2.3 Error handling](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . 38 [8.3.3 EthTrcv\\_GetTransceiverMode](#page-38-0) . . . . . . . . . . . . . . . . . . 39 [8.3.4 EthTrcv\\_GetBusWuReason](#page-39-0) . . . . . . . . . . . . . . . . . . . 40 [8.3.5 EthTrcv\\_CheckWakeup](#page-40-0) . . . . . . . . . . . . . . . . . . . . . 41 [8.3.6 EthTrcv\\_StartAutoNegotiation](#page-42-0) . . . . . . . . . . . . . . . . . 43 [8.3.7 EthTrcv\\_TransceiverLinkStateRequest](#page-44-0) . . . . . . . . . . . . . 45 [8.3.7.1 Point to point network topology](#page-44-1) . . . . . . . . . . . . 45 [8.3.7.2 Bus topology](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . 46 [8.3.8 EthTrcv\\_GetLinkState](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . 46 [8.3.8.1 Point to point network topology](#page-46-0) . . . . . . . . . . . . 47 [8.3.8.2 Bus topology](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . 48 [8.3.9 EthTrcv\\_GetBaudRate](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . 49 [8.3.10 EthTrcv\\_GetDuplexMode](#page-49-0) . . . . . . . . . . . . . . . . . . . . 50 [8.3.11 EthTrcv\\_SetPhyTestMode](#page-50-0) . . . . . . . . . . . . . . . . . . . . 51 [8.3.12 EthTrcv\\_SetPhyLoopbackMode](#page-51-0) . . . . . . . . . . . . . . . . 52 [8.3.13 EthTrcv\\_GetPhySignalQuality](#page-52-0) . . . . . . . . . . . . . . . . . . 53 [8.3.14 EthTrcv\\_SetPhyTxMode](#page-52-1) . . . . . . . . . . . . . . . . . . . . . 53 [8.3.15 EthTrcv\\_ RunCableDiagnostic](#page-53-0) . . . . . . . . . . . . . . . . . 54 [8.3.16 EthTrcv\\_GetCableDiagnosticsResult](#page-54-0) . . . . . . . . . . . . . . 55 [8.3.17 EthTrcv\\_GetPhyIdentifier](#page-54-1) . . . . . . . . . . . . . . . . . . . . 55 [8.3.18 EthTrcv\\_GetMacMethod](#page-55-0) . . . . . . . . . . . . . . . . . . . . . 56 [8.3.19 EthTrcv\\_GetVersionInfo](#page-56-0) . . . . . . . . . . . . . . . . . . . . . 57 [8.3.20 EthTrcv\\_MacSecUpdateSecY](#page-57-0) . . . . . . . . . . . . . . . . . 58 [8.3.21 EthTrcv\\_MacSecInitRxSc](#page-58-0) . . . . . . . . . . . . . . . . . . . . 59 [8.3.22 EthTrcv\\_MacSecResetRxSc](#page-58-1) . . . . . . . . . . . . . . . . . . 59 [8.3.23 EthTrcv\\_MacSecAddTxSa](#page-59-0) . . . . . . . . . . . . . . . . . . . 60 [8.3.24 EthTrcv\\_MacSecUpdateTxSa](#page-60-0) . . . . . . . . . . . . . . . . . . 61 [8.3.25 EthTrcv\\_MacSecDeleteTxSa](#page-61-0) . . . . . . . . . . . . . . . . . . 62 [8.3.26 EthTrcv\\_MacSecAddRxSa](#page-61-1) . . . . . . . . . . . . . . . . . . . 62 [8.3.27 EthTrcv\\_MacSecUpdateRxSa](#page-62-0) . . . . . . . . . . . . . . . . . 63 [8.3.28 EthTrcv\\_MacSecDeleteRxSa](#page-63-0) . . . . . . . . . . . . . . . . . . 64 [8.3.29 EthTrcv\\_MacSecGetTxSaNextPn](#page-64-0) . . . . . . . . . . . . . . . 65 [8.3.30 EthTrcv\\_MacSecGetMacSecStatistics](#page-64-1) . . . . . . . . . . . . . 65 [8.3.31 EthTrcv\\_MacSecSetControlledPortEnabled](#page-65-0) . . . . . . . . . . 66 [8.3.32 EthTrcv\\_EthSwitchMacSecUpdateSecY](#page-66-0) . . . . . . . . . . . . 67 [8.3.33 EthTrcv\\_EthSwitchMacSecAddTxSa](#page-67-0) . . . . . . . . . . . . . . 68 [8.3.34 EthTrcv\\_SwitchMacSecAddRxSa](#page-68-0) . . . . . . . . . . . . . . . 69 [8.3.35 EthTrcv\\_SwitchMacSecGetMacSecStatistics](#page-69-0) . . . . . . . . . 70

[or ETH\\_MODE\\_ACTIVE request](#page-36-0) . . . . . . . . . . . 37

[8.4 Scheduled functions](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [8.4.1 EthTrcv\\_MainFunction](#page-69-2) . . . . . . . . . . . . . . . . . . . . . . 70 [8.5 Expected interfaces](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.5.1 Mandatory Interfaces](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . 72 [8.5.2 Optional Interfaces](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . 73 [8.5.3 Configurable interfaces](#page-73-0) . . . . . . . . . . . . . . . . . . . . . 74 [8.6 InterruptServiceRoutines](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 75

[9 Sequence diagrams](#page-75-0) 76

[10 Configuration specification](#page-76-0) 77

[A Not applicable requirements](#page-115-0) 116

[B Change history of AUTOSAR traceable items](#page-116-0) 117

[lease R24-11](#page-116-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 117 [B.1.1 Added Specification Items in R24-11](#page-116-2) . . . . . . . . . . . . . . 117 [B.1.2 Changed Specification Items in R24-11](#page-116-3) . . . . . . . . . . . . 117 [B.1.3 Deleted Specification Items in R24-11](#page-117-0) . . . . . . . . . . . . . 118 [B.1.4 Added Constraints in R24-11](#page-117-1) . . . . . . . . . . . . . . . . . . 118 [B.1.5 Changed Constraints in R24-11](#page-118-0) . . . . . . . . . . . . . . . . 119 [B.1.6 Deleted Constraints in R24-11](#page-118-1) . . . . . . . . . . . . . . . . . 119

[lease R23-11](#page-118-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 119 [B.2.1 Added Specification Items in R23-11](#page-118-3) . . . . . . . . . . . . . . 119 [B.2.2 Changed Specification Items in R23-11](#page-118-4) . . . . . . . . . . . . 119 [B.2.3 Deleted Specification Items in R23-11](#page-118-5) . . . . . . . . . . . . . 119 [B.2.4 Added Constraints in R23-11](#page-118-6) . . . . . . . . . . . . . . . . . . 119 [B.2.5 Changed Constraints in R23-11](#page-118-7) . . . . . . . . . . . . . . . . 119 [B.2.6 Deleted Constraints in R23-11](#page-119-0) . . . . . . . . . . . . . . . . . 120

[lease R22-11](#page-119-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 120 [B.3.1 Added Specification Items in R22-11](#page-119-2) . . . . . . . . . . . . . . 120 [B.3.2 Changed Specification Items in R22-11](#page-120-0) . . . . . . . . . . . . 121

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-116-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-118-2)

[B.3 Traceable item history of this document according to AUTOSAR Re-](#page-119-1)

7 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

[10.1 How to read this chapter](#page-76-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [10.2 Containers and configuration parameters](#page-76-2) . . . . . . . . . . . . . . . . . 77 [10.2.1 EthTrcv](#page-76-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [10.2.2 EthTrcvConfigSet](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . 78 [10.2.3 EthTrcvConfig](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [10.2.4 EthTrcvDemEventParameterRefs](#page-98-0) . . . . . . . . . . . . . . . 99 [10.2.5 EthTrcvMgmtInterface](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . 100 [10.2.5.1 EthTrcvMiiInterface](#page-100-0) . . . . . . . . . . . . . . . . . . . 101 [10.2.5.2 EthTrcvSwitchInterface](#page-101-0) . . . . . . . . . . . . . . . . . 102 [10.2.6 EthTrcvWakeupMap](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . 103 [10.2.7 EthTrcvGeneral](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . . . . 105 [10.3 Published Information](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 115

[B.3.3 Deleted Specification Items in R22-11](#page-122-0) . . . . . . . . . . . . . 123 [B.3.4 Added Constraints in R22-11](#page-122-1) . . . . . . . . . . . . . . . . . . 123 [B.3.5 Changed Constraints in R22-11](#page-122-2) . . . . . . . . . . . . . . . . 123 [B.3.6 Deleted Constraints in R22-11](#page-122-3) . . . . . . . . . . . . . . . . . 123

[lease R21-11](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [B.4.1 Added Specification Items "in R21-11"](#page-123-1) . . . . . . . . . . . . . 124 [B.4.2 Changed Specification Items "in R21-11"](#page-130-0) . . . . . . . . . . . 131 [B.4.3 Deleted Specification Items "in R21-11"](#page-131-0) . . . . . . . . . . . . 132 [B.4.4 Added Constraints "in R21-11"](#page-131-1) . . . . . . . . . . . . . . . . . 132 [B.4.5 Changed Constraints "in R21-11"](#page-131-2) . . . . . . . . . . . . . . . 132 [B.4.6 Deleted Constraints "in R21-11"](#page-131-3) . . . . . . . . . . . . . . . . 132

[B.4 Traceable item history of this document according to AUTOSAR Re-](#page-123-0)

8 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Currently, chapter [5](#page-14-0) does not describe the versions of dependent modules. Thus, a

9 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Known Limitations**

version check will extend the chapter.

<span id="page-9-0"></span>**1 Introduction and functional overview**

This indicates the main task of the Ethernet Transceiver Driver:

Basic Software module Ethernet Transceiver Driver.

tures of the communication transceiver.

of the Ethernet Interface.

Drivers.

This specification specifies the functionality, API and the configuration of the AUTOSAR

In the AUTOSAR Layered Software Architecture, the Ethernet Transceiver Driver belongs to the Microcontroller Abstraction Layer, or more precisely, to the Communication

Provide to the upper layer (Ethernet Interface, see *SWS Ethernet Interface* [\[1\]](#page-12-4)) a hardware independent interface comprising multiple equal transceivers. This interface shall be uniform for all transceivers. Thus, the upper layer (Ethernet Interface) may access the underlying bus system in a uniform manner. The configuration of the Ethernet Transceiver Driver however is bus specific, since it takes into account the specific fea-

A single Ethernet Transceiver Driver module supports only one type of transceiver hardware, but several transceivers of the same type. The Ethernet Transceiver Driver's prefix requires a unique namespace. The Ethernet Interface can access different Ethernet controller types using different Ethernet Transceiver Drivers using this prefix. The decision which driver to use to access a particular transceiver is a configuration parameter

Figure [1.1](#page-9-1) depicts the lower part of the Ethernet stack. One Ethernet Interface ac-

<span id="page-9-1"></span>**Figure 1.1: Ethernet stack module overview**

10 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

cesses several transceivers using one or several Ethernet Transceiver Drivers.

**Note**: The Ethernet Transceiver Driver is specified in a way that allows for object code delivery of the code module, following the "one-fits-all" principle, i.e. the entire configuration of the Ethernet Interface can be carried out without modifying any source code. Thus, the configuration of the Ethernet Transceiver Driver can be carried out largely

11 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

without detailed knowledge of the Ethernet Transceiver Driver software.

provided by Ethernet controllers to access Ethernet

transceivers, see IEEE 802.3 -2006)

<span id="page-11-0"></span>**2 Acronyms and Abbreviations**

Abbreviation / Acronym: Description: EC Ethernet controller ET Ethernet transceiver

P2P Point-to-Point TO Transmit Opportunity

The glossary below includes acronyms and abbreviations relevant to the Ethernet

Transceiver Driver module that are not included in the *AUTOSAR glossary* [\[2\]](#page-12-5).

Eth Ethernet Controller Driver (AUTOSAR BSW module) EthIf Ethernet Interface (AUTOSAR BSW module)

EthTrcv Ethernet Transceiver Driver (AUTOSAR BSW module)

MII Media Independent Interface (standardized Interface

12 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

MCG Module Configuration Generator

PLCA Physical Layer Collision Avoidance

OA TC10 Open Alliance TC10 (see [\[3\]](#page-12-6))

<span id="page-12-0"></span>**3 Related documentation**

<span id="page-12-4"></span>[1] Specification of Ethernet Interface

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_RS\_Ethernet

<https://www.ieee802.org/3/>

<span id="page-12-3"></span>**3.3 Related specification**

also valid for Ethernet Transceiver Driver.

quired specification for Ethernet Transceiver Driver.

<span id="page-12-10"></span>[7] IEEE 802.3cg-2019

[9] IEEE 802.3-2006

<span id="page-12-9"></span>[6] Specification of Default Error Tracer

<span id="page-12-2"></span>**3.2 Related standards and norms**

[8] IEC 7498-1 The Basic Model, IEC Norm, 1994

AUTOSAR provides a *General Specification on Basic Software modules* [\[4\]](#page-12-7), which is

Thus, the specification SWS BSW General shall be considered as additional and re-

13 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-12-7"></span>[4] General Specification of Basic Software Modules

<span id="page-12-8"></span>[5] Requirements on Ethernet Support in AUTOSAR

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-12-6"></span>[3] OPEN Sleep/Wake-up Specification for Automotive Ethernet <http://www.opensig.org/Automotive-Ethernet-Specifications/>

<span id="page-12-1"></span>**3.1 Input documents**

<span id="page-12-5"></span>[2] Glossary

<span id="page-13-0"></span>**4 Constraints and assumptions**

cution. The execution must not be pre-empted by itself.

<span id="page-13-2"></span>**4.2 Applicability to car domains**

use cases, i.e. for low data rates.

The Ethernet Transceiver Driver module is only able to handle a single thread of exe-

The Ethernet BSW stack is intended to be used wherever high data rates are required but no hard real-time is required. Of course, it can also be used for less-demanding

14 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-13-1"></span>**4.1 Limitations**

<span id="page-14-0"></span>**5 Dependencies to other modules**

Modules that use Ethernet Transceiver Driver module:

Modules used by the Ethernet Transceiver Driver module:

• Ethernet Interface (EthIf)

Interface (MII).

Dependencies to other Modules:

access the PHY registers.

This chapter lists the modules interacting with the Ethernet Transceiver Driver module.

• Ethernet Switch Driver (EthSwt) for configuring the PHY related to a port and

• Ethernet Controller Driver (Eth) for transceiver access via Media Independent

• On certain systems the transceiver might share resources with other components (e.g. the MCU, Port), and may depend on their configuration. If those resources are within scope of the other modules (e.g. PLL configuration, memory mapping, etc.) the Ethernet Transceiver Driver module does not take care of configuring

15 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

those components but requires their preceding initialization.

[\[SWS\\_EthTrcv\\_00029\]](#page-30-2) [\[SWS\\_EthTrcv\\_00030\]](#page-31-0) [\[SWS\\_EthTrcv\\_00035\]](#page-31-1) [\[SWS\\_EthTrcv\\_00201\]](#page-32-1) [\[SWS\\_EthTrcv\\_00203\]](#page-30-3) [\[SWS\\_EthTrcv\\_00204\]](#page-31-2)

[\[SWS\\_EthTrcv\\_00135\]](#page-41-0) [\[SWS\\_EthTrcv\\_00146\]](#page-19-1) [\[SWS\\_EthTrcv\\_00185\]](#page-41-1) [\[SWS\\_EthTrcv\\_00186\]](#page-40-1) [\[SWS\\_EthTrcv\\_00202\]](#page-41-2) [\[SWS\\_EthTrcv\\_91012\]](#page-39-1)

[\[SWS\\_EthTrcv\\_00110\]](#page-19-2) [\[SWS\\_EthTrcv\\_00114\]](#page-26-2) [\[SWS\\_EthTrcv\\_00115\]](#page-31-3) [\[SWS\\_EthTrcv\\_00118\]](#page-36-1) [\[SWS\\_EthTrcv\\_00183\]](#page-36-2) [\[SWS\\_EthTrcv\\_00184\]](#page-37-1) [\[SWS\\_EthTrcv\\_00185\]](#page-41-1) [\[SWS\\_EthTrcv\\_00191\]](#page-70-0)

[\[SWS\\_EthTrcv\\_00147\]](#page-50-1) [\[SWS\\_EthTrcv\\_00149\]](#page-51-1) [\[SWS\\_EthTrcv\\_91001\]](#page-52-2) [\[SWS\\_EthTrcv\\_91002\]](#page-27-1) [\[SWS\\_EthTrcv\\_91003\]](#page-50-2) [\[SWS\\_EthTrcv\\_91004\]](#page-28-2) [\[SWS\\_EthTrcv\\_91005\]](#page-51-2) [\[SWS\\_EthTrcv\\_91006\]](#page-28-3) [\[SWS\\_EthTrcv\\_91007\]](#page-52-3) [\[SWS\\_EthTrcv\\_91008\]](#page-29-2) [\[SWS\\_EthTrcv\\_91009\]](#page-54-2) [\[SWS\\_EthTrcv\\_91010\]](#page-54-3)

[\[SWS\\_EthTrcv\\_00059\]](#page-43-0) [\[SWS\\_EthTrcv\\_00174\]](#page-56-1)

[\[SWS\\_EthTrcv\\_00180\]](#page-34-1) [\[SWS\\_EthTrcv\\_00181\]](#page-35-0) [\[SWS\\_EthTrcv\\_00182\]](#page-35-1) [\[SWS\\_EthTrcv\\_00193\]](#page-70-1)

[\[SWS\\_EthTrcv\\_00042\]](#page-33-1) [\[SWS\\_EthTrcv\\_00184\]](#page-37-1)

[\[SWS\\_EthTrcv\\_00194\]](#page-71-3) [\[SWS\\_EthTrcv\\_00195\]](#page-71-4)

[\[SWS\\_EthTrcv\\_00205\]](#page-32-2)

[\[SWS\\_EthTrcv\\_00062\]](#page-46-1)

[\[SWS\\_EthTrcv\\_00207\]](#page-36-3)

[\[SWS\\_EthTrcv\\_00192\]](#page-70-2)

[\[SWS\\_EthTrcv\\_00196\]](#page-71-2)

[\[SWS\\_EthTrcv\\_00192\]](#page-70-2)

The following tables reference the requirements specified in *SRS\_Ethernet* [\[5\]](#page-12-8) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document.

<span id="page-15-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

provide hardware configuration and

provide access to the link state.

support access to the wake up

be able to wake-up an Ethernet

provide access to standardized

provide 10BASE-T1S support

support a controlled link shutdown

be able to react on sleep request received from the network.

provide a possibility to re-trigger a

provide a possibility to re-trigger a

ComM shall support communication channels which act as communication slaves without wake-up capability

**Table 6.1: Requirements Tracing**

16 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-15-4"></span>**[SRS\_Eth\_00039]** The Ethernet Transceiver Driver shall

<span id="page-15-8"></span>**[SRS\_Eth\_00040]** The Ethernet Transceiver Driver shall

<span id="page-15-2"></span>**[SRS\_Eth\_00107]** The Ethernet Transceiver Driver shall

reason.

<span id="page-15-1"></span>**[SRS\_Eth\_00108]** The Ethernet Transceiver Driver shall

network.

<span id="page-15-3"></span>**[SRS\_Eth\_00117]** The Ethernet Transceiver Driver shall

<span id="page-15-7"></span>**[SRS\_Eth\_00149]** The Ethernet Transceiver Driver shall

<span id="page-15-6"></span>**[SRS\_Eth\_00151]** The Ethernet Transceiver Driver shall

<span id="page-15-10"></span>**[SRS\_Eth\_00152]** The Ethernet Transceiver Driver shall

<span id="page-15-5"></span>**[SRS\_Eth\_00154]** The Ethernet Transceiver Driver shall

<span id="page-15-11"></span>**[SRS\_Eth\_00155]** The Ethernet Transceiver Driver shall

<span id="page-15-9"></span>**[SRS\_ModeMgm\_-**

**09267]**

(sleep request)

wake-up request.

sleep request.

hardware features

initialization.

<span id="page-16-0"></span>**7 Functional specification**

As part of the AUTOSAR Layered Software Architecture according to Figure [7.1,](#page-16-3) the Ethernet BSW modules also form a layered software stack. Figure [7.1](#page-16-3) depicts the basic structure of this Ethernet BSW stack. The EthIf module accesses several transceivers using the Ethernet Transceiver Driver layer, which can be made up of several Ethernet

<span id="page-16-3"></span>**Figure 7.1: Basic Structure of the Ethernet BSW stack**

Users of the Ethernet Transceiver Driver identify transceiver resources using an index-

17 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-16-1"></span>**7.1 Ethernet BSW stack**

Transceiver Drivers modules.

<span id="page-16-2"></span>**7.1.1 Indexing scheme**

ing scheme as depicted in Figure [7.2.](#page-17-1)

<span id="page-17-1"></span>**Figure 7.2: Ethernet Transceiver Driver indexing scheme**

<span id="page-17-2"></span>**[SWS\_EthTrcv\_00003]** dThe Ethernet Transceiver Driver is using a zero-based index to abstract the access for upper software layers. The parameter EthTrcvCtrlIdx [\[ECUC\\_EthTrcv\\_00014\]](#page-100-1) within configuration corresponds to parameter TrcvIdx used in

This chapter lists requirements that shall be fulfilled by Ethernet Transceiver Driver

The Ethernet Interface module environment comprises all modules which are calling

<span id="page-17-3"></span>**[SWS\_EthTrcv\_00004]** dThe Ethernet Transceiver Driver module shall support pre-

<span id="page-17-4"></span>**[SWS\_EthTrcv\_00005]** dThe header file EthTrcv.h shall include a software and speci-

<span id="page-17-5"></span>**[SWS\_EthTrcv\_00006]** dThe Ethernet Transceiver Driver module shall perform a consistency check between code files and header files based on pre-process-checking the

18 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

the APIs.c

<span id="page-17-0"></span>**7.1.2 Requirements**

module implementations.

fication version number.c

interfaces of the Ethernet Interface module.

compile time, link time and post-build time configuration.c

version numbers of related code files and header files.c

<span id="page-18-1"></span>**[SWS\_EthTrcv\_00007]** dIn case development error detection is enabled for the Ethernet Transceiver Driver module: The Ethernet Transceiver Driver module shall check

<span id="page-18-2"></span>**[SWS\_EthTrcv\_00009]** dThe Ethernet Transceiver Driver module shall implement the API functions specified by the Ethernet Transceiver Driver SWS as real C-code func-

<span id="page-18-3"></span>**[SWS\_EthTrcv\_00010]** dNone of the Ethernet Transceiver Driver module header files

<span id="page-18-4"></span>**[SWS\_EthTrcv\_00011]** dThe Ethernet Transceiver Driver module shall provide an XML file that contains the data, which is required for the SW identification (it shall contain the vendor identification, module ID and software version information), configuration and integration process. This file should describe vendor specific configuration parameters

<span id="page-18-5"></span>**[SWS\_EthTrcv\_00012]** dThe MCG shall read the ECU configuration description of the Ethernet Driver module(s). Ethernet Driver related configuration data is contained in

<span id="page-18-6"></span>**[SWS\_EthTrcv\_00013]** dThe MCG shall ensure the consistency of the generated con-

<span id="page-18-7"></span>**[SWS\_EthTrcv\_00014]** dThe configuration of the Ethernet Transceiver Driver module shall be calculated at ECU configuration time. None of the communication parameters

<span id="page-18-8"></span>**[SWS\_EthTrcv\_00015]** dThe start address of post-build time configuration data shall

An assignment of those configuration classes to configuration parameters can be found

19 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

*Note:* For more details regarding the initialization please refer to section [8.3.1](#page-30-1)

as well as it should contain recommended configuration parameter values.c

the Ethernet Driver module configuration description.c

tions and shall not implement the API as macros for object code deliveries.c

API parameters for validity and report detected errors to the DET.c

DET API functions are specified in *SWS Default Error Tracer* [\[6\]](#page-12-9).

shall define global variables.c

figuration data.c

in chapter [10.](#page-76-0)

shall be calculated at runtime.c

be passed during module initialization.c

<span id="page-18-0"></span>**7.1.3 Configuration description**

A detailed description of all Ethernet Transceiver Driver related configuration parame-

dThe Ethernet Transceiver driver shall support wake up detection depending on the configuration parameter EthTrcvWakeUpSupport either not at all (ETHTRCV\_WAKEUP\_NOT\_SUPPORTED) or by interrupt (ETHTRCV\_WAKEUP\_BY\_INTERRUPT) or by asynchronous check (ETHTRCV\_WAKEUP\_BY\_ASYNCHRONOUS\_CHECK) or by polling

**Note:** If the Ethernet Transceiver driver detects a wakeup it will map the wake-up reason provided by the Ethernet hardware (PHY) to wake-up events defined by EcuM.

• Sleeping ECU and sleeping network -> wake up detection via EthTrcv\_Init (called

• Awake ECU and sleeping network -> wake up detection via EthTrcv\_MainFunction or wake up interrupt handler (checked by EcuM within

<span id="page-19-3"></span>**[SWS\_EthTrcv\_00111]** dIf the EthTrcv is requested with ETH\_MODE\_DOWN (e.g. low power mode), the Ethernet Transceiver driver shall enable the corresponding ICU channel (see EthTrcvIcuChannelRef) by calling Icu\_EnableNotification if configured.c

<span id="page-19-4"></span>**[SWS\_EthTrcv\_00112]** dIf the EthTrcv is requested with ETH\_MODE\_ACTIVE (e.g. normal mode), the Ethernet Transceiver driver shall disable the corresponding ICU channel (see EthTrcvIcuChannelRef) by calling Icu\_DisableNotification if configured.c

dThe wake up interrupt handler (if present) shall clear the interrupt and identify the

20 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

The Ethernet Transceiver driver will support the following scenarios:

ters can be found in chapter [10](#page-76-0) of this document.

<span id="page-19-0"></span>**7.1.4 Wake-up support**

<span id="page-19-2"></span>**[SWS\_EthTrcv\_00110]**

*Upstream requirements:* [SRS\\_Eth\\_00108](#page-15-1)

(ETHTRCV\_WAKEUP\_BY\_POLLING).c

during Power On)

CheckWakeup)

<span id="page-19-1"></span>**[SWS\_EthTrcv\_00146]**

wake up reason and store it.c

*Upstream requirements:* [SRS\\_Eth\\_00107](#page-15-2)

<span id="page-20-0"></span>**7.1.4.1 Wake-up and Sleep on dataline**

upper layer requests ETH\_MODE\_DOWN.

regarding the forwarding of a received wake-up:

cvWakeupForwardRemoteEnabled).

cvWakeupLocalDurationTime).

specification (see [\[3\]](#page-12-6), *Figure 1: PHY power mode sequence*)

(EthTrcvWakeupForwardLocalEnabled);

configuration.

ernet hardware (PHY):

<span id="page-20-1"></span>**7.1.5 PLCA support**

PHY;

AUTOSAR supports OA TC10 compliant Ethernet hardware (PHY) (see [\[3\]](#page-12-6)). Such PHYs have the capability to transmit wake-up and sleep signals on the dataline. Wakeup on dataline will bring the connected communication partners from a low-power sleep mode to a normal mode. Sleep on dataline will bring the connected communication

The Ethernet Transceiver driver is requested to trigger a wake-up on the network if the

The Ethernet transceiver driver is requested to trigger a sleep on the network if the

A wake-up on the network could be propagated to neighboring PHYs according to the

Therefore, the configuration contains particular parameter to configure the behaviour

• Forward a locally received wake-up from a neighboring PHY to the network

• Forward a received wake-up from the network to the neighboring PHY. (EthTr-

• Define the time when a local wake-up on the used wake-up detection connection (e.g. I/O pins) is evaluated and detected as valid (EthTrcvWakeupLocalDetectionTime). Please note, local wake-up is triggered by a connected neighboring

• Define the time duration how long a wake-up is present on the used wake-up detection connection (e.g. I/O pins) for the connected neighboring PHYs (EthTr-

**Note:** If using OA TC10 compliant PHYs, then the ECU needs its own control of the power supply and should not rely on the PHY, since the INH will be switched off per

Physical Layer Collision Avoidance (PLCA) media access control specified by IEEE

This media access control mode is meant to be used in half-duplex and requires to be supported by the HW. This feature supported by specific HW (i.e. 10BASE-T1S)

21 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

(IEEE 802.3cg - 2019 [\[7\]](#page-12-10)) allows several nodes to share the same medium.

Addtionally timing parameters are available to define the timing behaviour of used Eth-

partners from a normal mode to a low-power mode in a synchronized manner.

upper layer requests ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST.

can be deactivated and in that case CSMA/CD is used for multidrop topologies. In this case, autonegociation is configured the same way as the others Ethernet PHY types.

Cable diagnostic measurement is triggered by calling EthTrcv\_RunCableDiagnostic. The current state of the cable diagnostic measurement is polled by calling EthTrcv\_GetCableDiagnosticsResult. If EthTrcv\_GetCableDiagnosticsResult return with other value then ETHTRCV\_CABLEDIAG\_PENDING, then the cable diagnostic

It is up to the caller to re-trigger cable diagnostic again, if the measurement failed by

<span id="page-21-2"></span>**[SWS\_EthTrcv\_00159]** dIf EthTrcv\_RunPortCableDiagnostic is called, EthTrcv has to ensure that the Ethernet hardware (PHY) is in a state to run the cable diagnostic by

• the corresponding Ethernet transceiver is in state

If all pre conditions are fullfilled to run the cable diagnostic measurement, EthTrcv shall trigger the cable diagnostic measurement and set the state internally to

<span id="page-21-3"></span>**[SWS\_EthTrcv\_00160]** dIf EthTrcv\_GetCableDiagnosticsResult is called, the current state of the cable diagnostic measurement of the affected Ethernet transceiver shall be

<span id="page-21-4"></span>**[SWS\_EthTrcv\_00161]** dAs long as the cable diagnostic measurement is running (internal cable diagnostic state is ETHTRCV\_CABLEDIAG\_PENDING), a mode request (indicated by EthTrcv\_SetTransceiverMode) and link request (indicated by EthTrcv\_TransceiverLinkStateRequest), respectively, shall be stored and not exe-

<span id="page-21-1"></span>**[SWS\_EthTrcv\_00162]** dAs soon as the cable diagnostic meassurement has finished (internal cable diagnostic state is different from ETHTRCV\_CABLEDIAG\_PENDING), EthTrcv shall execute the last mode request and link request, respectively, of the af-

Note: Cable diagnostic measurement is triggered by a CDD that maintain the cable

22 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

returned and stored per Ethernet transceiver as internal cable diagnostic state.c

• the corresponding Ethernet transceiver is in state ETH\_MODE\_ACTIVE

ETHTRCV\_CABLEDIAG\_PENDING of the affected Ethernet transceiver.c

<span id="page-21-0"></span>**7.1.6 Handling of cable diagnostic**

returning ETHTRCV\_CABLEDIAG\_ERROR.

considering at least the following points:

ETHTRCV\_LINK\_STATE\_DOWN

has finished.

cuted.c

fected Ethernet transceiver.c

diagnostic result. The CDD should use the dedicated APIs of EthIf to execute the cable

• EthIf\_RunCableDiagnostic: For a single Ethernet transceiver which is not refer-

• EthIf\_RunPortCableDiagnostic: For an Ethernet transceiver which is referenced

Section 7.2 "Error Handling" of the document *General Specification of Basic Software Modules* [\[4\]](#page-12-7) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-22-4"></span>**[SWS\_EthTrcv\_00017] Definiton of development errors in module EthTrcv** d

<span id="page-22-3"></span>**[SWS\_EthTrcv\_91015] Definiton of runtime errors in module EthTrcv** d

*Type of error Related error code Error value* Failure or incorrect communication mode ETHTRCV\_E\_MDI\_COMMUNICATION 0x04

23 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

*Type of error Related error code Error value* Invalid transceiver index ETHTRCV\_E\_INV\_TRCV\_IDX 0x01 EthTrcv module was not initialized ETHTRCV\_E\_UNINIT 0x02 Invalid pointer in parameter list ETHTRCV\_E\_PARAM\_POINTER 0x03

Thus, the upper layer of the EthTrcv is either EthIf or an Ethernet switch.

diagnostic measurement:

enced by an Ethernet switch port;

by an Ethernet switch port.

<span id="page-22-0"></span>**7.2 Error Classification**

the respective subsections below.

<span id="page-22-1"></span>**7.2.1 Development Errors**

<span id="page-22-2"></span>**7.2.2 Runtime Errors**

BSW modules.

c

c

<span id="page-23-0"></span>**7.2.3 Production Errors**

the module via Dem.h.

Detection Criteria:

c

<span id="page-23-2"></span>**[SWS\_EthTrcv\_00105]** d

Secondary Parameters: None. Time Required: None. Monitor Frequency None.

There are no production errors.

<span id="page-23-1"></span>**7.2.4 Extended Production Errors**

Error Name: ETHTRCV\_E\_ACCESS

Short Description: Ethernet Transceiver Access Failure.

Long Description: Monitors the access to the Ethernet Transceiver.

Extended production errors are handled as events of the Diagnostic Event Manager. The event IDs are defined in the following tables, while the actual values are assigned externally by the configuration of the Diagnostic Event Manager, and are included in

24 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Fail When access to the Ethernet

Pass When access to the Ethernet

Transceiver fails the module shall report the extended production error

DEM\_EVENT\_STATUS\_PREFAILED

Transceiver succeds the module shall report the extended production error

DEM\_EVENT\_STATUS\_PREPASSED

with event status

with event status

to DEM.

to DEM.

<span id="page-24-0"></span>**8 API specification**

This chapter lists all types included from the following modules:

EcuM EcuM.h EcuM\_WakeupSourceType

*Module Header File Imported Type* Dem Rte\_Dem\_Type.h Dem\_EventIdType

Eth Eth\_GeneralTypes.h Eth\_ModeType Icu Icu.h Icu\_ChannelType

Std Std\_Types.h Std\_ReturnType

<span id="page-24-5"></span>**[SWS\_EthTrcv\_00027] Definition of imported datatypes of module EthTrcv** d

Rte\_Dem\_Type.h Dem\_EventStatusType

Mka.h Mka\_ConfidentialityOffsetType (draft) Mka.h Mka\_MacSecConfigType (draft) Mka.h Mka\_SakKeyPtrType (draft) Mka.h Mka\_Stats\_Rx\_ScType (draft) Mka.h Mka\_Stats\_Rx\_SecYType (draft) Mka.h Mka\_Stats\_SecYType (draft) Mka.h Mka\_Stats\_Tx\_ScType (draft) Mka.h Mka\_Stats\_Tx\_SecYType (draft)

Mka.h Mka\_ValidateFramesType (draft)

Std\_Types.h Std\_VersionInfoType

<span id="page-24-6"></span>**[SWS\_EthTrcv\_00098] Definition of datatype EthTrcv\_ConfigType** d

25 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

*Description* Implementation specific structure of the post build configuration

<span id="page-24-1"></span>**8.1 Imported types**

Mka

c

c

<span id="page-24-2"></span>**8.2 Type definitions**

<span id="page-24-3"></span>**8.2.1 EthTrcv\_ConfigType**

<span id="page-24-4"></span>*Name* EthTrcv\_ConfigType

*Kind* Structure

*Available via* EthTrcv.h

<span id="page-25-3"></span>0x01 Physical Ethernet connection established

<span id="page-25-0"></span>**8.2.2 EthTrcv\_LinkStateType**

*Name* EthTrcv\_LinkStateType

*Available via* Eth\_GeneralTypes.h

<span id="page-25-1"></span>**8.2.3 EthTrcv\_StateType**

*Name* EthTrcv\_StateType *Kind* Enumeration

*Available via* Eth\_GeneralTypes.h

<span id="page-25-2"></span>**8.2.4 EthTrcv\_BaudRateType**

*Name* EthTrcv\_BaudRateType

ETHTRCV\_BAUD\_ RATE\_10MBIT

ETHTRCV\_BAUD\_ RATE\_100MBIT

*Kind* Enumeration

debugging.

c

c

DOWN

ACTIVE

ETHTRCV\_LINK\_STATE\_

ETHTRCV\_LINK\_STATE\_

rate and duplex mode)

*Kind* Enumeration

<span id="page-25-5"></span>**[SWS\_EthTrcv\_00100] Definition of datatype EthTrcv\_LinkStateType** d

*Range* 0x00 No physical Ethernet connection established

plugged in and the transceivers on both ends negotiated the transmission parameters (i.e. baud

*Description* This type defines the Ethernet link state. The link state changes after an Ethernet cable gets

<span id="page-25-6"></span>**[SWS\_EthTrcv\_00101] Definition of datatype EthTrcv\_StateType** d

*Range* ETHTRCV\_STATE\_UNINIT 0x00 Driver is not yet configured

<span id="page-25-7"></span>**[SWS\_EthTrcv\_00102] Definition of datatype EthTrcv\_BaudRateType** d

*Range* 0x00 10MBIT Ethernet connection

5

26 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-25-4"></span>0x01 100MBIT Ethernet connection

ETHTRCV\_STATE\_INIT 0x01 Driver is configured

*Description* Status supervision used for Development Error Detection. The state shall be available for

0x02 1000MBIT Ethernet connection

0x03 2500MBIT Ethernet Connection

<span id="page-26-4"></span>0x01 Full duplex Ethernet connection

<span id="page-26-3"></span>0x01 General wake up detected, no distinct reason supported by hardware.

supported by hardware.

0x03 Internal wake up detected. Available if supported by hardware.

4

*Description* This type defines the Ethernet baud rate. The baud rate gets either negotiated between the

<span id="page-26-5"></span>**[SWS\_EthTrcv\_00103] Definition of datatype EthTrcv\_DuplexModeType** d

*Range* 0x00 Half duplex Ethernet connection

connected transceivers or has to be configured.

*Description* This type defines the Ethernet duplex mode. The duplex mode gets either negotiated between the

<span id="page-26-2"></span>**[SWS\_EthTrcv\_00114] Definition of datatype EthTrcv\_WakeupReasonType**

ETHTRCV\_WUR\_NONE 0x00 No wake up reason detected.

ETHTRCV\_WUR\_RESET 0x04 Reset wake up detected. Available if

5

27 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

connected transceivers or has to be configured.

ETHTRCV\_BAUD\_ RATE\_1000MBIT

ETHTRCV\_BAUD\_ RATE\_2500MBIT

*Available via* Eth\_GeneralTypes.h

<span id="page-26-0"></span>**8.2.5 EthTrcv\_DuplexModeType**

*Name* EthTrcv\_DuplexModeType

*Available via* Eth\_GeneralTypes.h

<span id="page-26-1"></span>**8.2.6 EthTrcv\_ WakeupModeType**

*Upstream requirements:* [SRS\\_Eth\\_00108](#page-15-1)

*Name* EthTrcv\_WakeupReasonType

ETHTRCV\_WUR\_ GENERAL

ETHTRCV\_WUR\_ INTERNAL

*Kind* Enumeration

ETHTRCV\_DUPLEX\_ MODE\_HALF

ETHTRCV\_DUPLEX\_ MODE\_FULL

*Kind* Enumeration

c

c

d

*Range*

0x05 Power on wake up detected. Available if supported by hardware.

supported by hardware.

0x08 Wake-up on data line (WUP = wake up pulse) detected while link is down of the

0x09 Wake-up on data line (WUR = wake up

Enabled is set to TRUE.

0xA Device internal transfer of wake-up on data

corresponding Ethernet hardware (e.g. PHY). Only available if EthTrcvWakeupSleepOn DatalineEnabled is set to TRUE.

request) detected while link is active of the used Ethernet hardware (e.g. PHY). Only available if EthTrcvWakeupSleepOnDataline

line from a neighboring PHY. Only possible if Ethernet hardware is compliant to OA TC10. Only available if EthTrcvWakeupSleepOn DatalineEnabled is set to TRUE.

by hardware.

4

ETHTRCV\_WUR\_PIN 0x06 Pin wake up detected. Available if supported

ETHTRCV\_WUR\_SYSERR 0x07 System error wake up detected. Available if

<span id="page-27-2"></span>0x00 normal operation

0x01 test transmitter droop

0x02 test master timing jitter

0x03 test slave timing jitter

0x04 test transmitter distortion

0x05 test power spectral density (PSD) mask

ETHTRCV\_WUR\_POWER\_

ETHTRCV\_WUR\_WODL\_

ETHTRCV\_WUR\_WODL\_

ETHTRCV\_WUR\_ TRANSFER

*Description* This type defines the transceiver wake up reasons.

<span id="page-27-1"></span>**[SWS\_EthTrcv\_91002] Definition of datatype EthTrcv\_PhyTestModeType**

28 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

ON

WUP

WUR

*Available via* Eth\_GeneralTypes.h

<span id="page-27-0"></span>**8.2.7 EthTrcv\_ PhyTestModeType**

*Upstream requirements:* [SRS\\_Eth\\_00117](#page-15-3)

*Name* EthTrcv\_PhyTestModeType

ETHTRCV\_

ETHTRCV\_ PHYTESTMODE\_1

ETHTRCV\_ PHYTESTMODE\_2

ETHTRCV\_ PHYTESTMODE\_3

ETHTRCV\_ PHYTESTMODE\_4

ETHTRCV\_ PHYTESTMODE\_5

*Description* Describes the possible PHY test modes

*Available via* Eth\_GeneralTypes.h

PHYTESTMODE\_NONE

*Kind* Enumeration

c

d

c

*Range*

<span id="page-28-0"></span>**8.2.8 EthTrcv\_ PhyLoopbackModeType**

*Upstream requirements:* [SRS\\_Eth\\_00117](#page-15-3)

*Name* EthTrcv\_PhyLoopbackModeType

ETHTRCV\_

ETHTRCV\_ PHYLOOPBACK\_ INTERNAL

ETHTRCV\_ PHYLOOPBACK\_ EXTERNAL

ETHTRCV\_

*Available via* Eth\_GeneralTypes.h

<span id="page-28-1"></span>**8.2.9 EthTrcv\_ PhyTxModeType**

*Upstream requirements:* [SRS\\_Eth\\_00117](#page-15-3)

*Name* EthTrcv\_PhyTxModeType

*Available via* Eth\_GeneralTypes.h

NORMAL

TX\_OFF

*Kind* Enumeration

*Description* Describes the possible PHY loopback modes

PHYLOOPBACK\_NONE

PHYLOOPBACK\_REMOTE

ETHTRCV\_PHYTXMODE\_

ETHTRCV\_PHYTXMODE\_

ETHTRCV\_PHYTXMODE\_ SCRAMBLER\_OFF

*Description* Describes the possible PHY transmit modes

<span id="page-28-3"></span>**[SWS\_EthTrcv\_91006] Definition of datatype EthTrcv\_PhyTxModeType**

29 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

*Kind* Enumeration

d

c

d

c

*Range*

*Range*

<span id="page-28-2"></span>**[SWS\_EthTrcv\_91004] Definition of datatype EthTrcv\_PhyLoopbackModeType**

<span id="page-28-4"></span>0x00 normal operation

0x01 internal loopback

0x02 external loopback

0x03 remote loopback

<span id="page-28-5"></span>0x00 normal operation

0x01 transmitter disabled

0x02 scrambler disabled

<span id="page-29-0"></span>**8.2.10 EthTrcv\_ CableDiagResultType**

*Upstream requirements:* [SRS\\_Eth\\_00117](#page-15-3)

*Name* EthTrcv\_CableDiagResultType

OK

ERROR

SHORT

OPEN

*Available via* Eth\_GeneralTypes.h

<span id="page-29-1"></span>**8.2.11 EthTrcv\_MacMethodType**

*Name* EthTrcv\_MacMethodType (draft)

PLCA

*Available via* Eth\_GeneralTypes.h

CSMA\_CD

configured.

ETHTRCV\_MAC\_TYPE\_

ETHTRCV\_MAC\_TYPE\_

**Tags:** atp.Status=draft

*Kind* Enumeration

*Status:* DRAFT

PENDING

ETHTRCV\_CABLEDIAG\_

ETHTRCV\_CABLEDIAG\_

ETHTRCV\_CABLEDIAG\_

ETHTRCV\_CABLEDIAG\_

ETHTRCV\_CABLEDIAG\_

ETHTRCV\_CABLEDIAG\_ WRONG\_POLARITY

<span id="page-29-5"></span>**[SWS\_EthTrcv\_91013] Definition of datatype EthTrcv\_MacMethodType**

*Description* This type defines the media access control type in half duplex. If ETHTRCV\_MAC\_TYPE\_PLCA is

30 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

configured, PLCA is supported and the parameters listed in ECUC\_EthTrcv\_00055 have to be

*Description* Describes the results of the cable diagnostics.

*Kind* Enumeration

d

c

d

c

*Range*

*Range*

<span id="page-29-2"></span>**[SWS\_EthTrcv\_91008] Definition of datatype EthTrcv\_CableDiagResultType**

<span id="page-29-3"></span>0x00 Cable diagnostic ok

0x01 Cable diagnostic failed

0x02 Short circuit detected

0x03 Open circuit detected

0x04 cable diagnostic is still running

physical-" lines

0x05 cable diagnostics has detected wrong polarity

<span id="page-29-4"></span>0x00 Carrier sence multiple access with collision

detection

0x01 Physical layer collision avoidance

of the "Ethernet physical+" or "Ethernet

<span id="page-30-0"></span>**8.3 Function definitions**

*Service Name* EthTrcv\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthTrcv.h

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00039](#page-15-4)

*Upstream requirements:* [SRS\\_Eth\\_00039](#page-15-4)

<span id="page-30-2"></span>**[SWS\_EthTrcv\_00029]**

<span id="page-30-3"></span>**[SWS\_EthTrcv\_00203]**

net hardware (PHY):

c

calls.c

c

*Syntax* void EthTrcv\_Init (

)

*Description* Initializes the Ethernet Transceiver Driver

<span id="page-30-1"></span>**8.3.1 EthTrcv\_Init**

This is a list of functions provided for upper layer modules.

<span id="page-30-4"></span>**[SWS\_EthTrcv\_00028] Definition of API function EthTrcv\_Init** d

[const EthTrcv\\_ConfigType\\*](#page-24-4) CfgPtr

*Parameters (in)* CfgPtr Points to the implementation specific structure

dThe function shall store the access to the configuration structure for subsequent API

dThe function shall consider at least the following initialization sequence for the Ether-

• ensure that the PHY resides in a defined hardware state according to

31 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

• check for wake-up reasons according to [\[SWS\\_EthTrcv\\_00115\]](#page-31-3)

• initialize the PHY according to [\[SWS\\_EthTrcv\\_00035\]](#page-31-1)

[\[SWS\\_EthTrcv\\_00204\]](#page-31-2) and [\[SWS\\_EthTrcv\\_00205\]](#page-32-2).

<span id="page-31-3"></span>**[SWS\_EthTrcv\_00115]**

<span id="page-31-2"></span>**[SWS\_EthTrcv\_00204]**

<span id="page-31-1"></span>**[SWS\_EthTrcv\_00035]**

<span id="page-31-0"></span>**[SWS\_EthTrcv\_00030]**

*Upstream requirements:* [SRS\\_Eth\\_00039](#page-15-4)

tion parameters:

c

*Upstream requirements:* [SRS\\_Eth\\_00108](#page-15-1)

EcuM by calling EcuM\_SetWakeupEvent.c

*Upstream requirements:* [SRS\\_Eth\\_00039](#page-15-4)

*Upstream requirements:* [SRS\\_Eth\\_00039](#page-15-4)

net hardware (PHY) resides in a sleep mode.c

• EthTrcvConnNeg (see [\[ECUC\\_EthTrcv\\_00025\]](#page-79-0))

• EthTrcvDuplexMode (see [\[ECUC\\_EthTrcv\\_00023\]](#page-80-0))

• EthTrcvMacLayerSpeed (see [\[ECUC\\_EthTrcv\\_00044\]](#page-82-0))

• EthTrcvMacLayerType (see [\[ECUC\\_EthTrcv\\_00035\]](#page-83-0))

• EthTrcvPhysLayerType (see [\[ECUC\\_EthTrcv\\_00024\]](#page-86-0))

parameter may be hardware-configured (e.g. pin strapping).

ETHTRCV\_STATE\_UNINIT to ETHTRCV\_STATE\_INIT.c

• EthTrcvSpeed (see [\[ECUC\\_EthTrcv\\_00022\]](#page-88-0)).

• EthTrcvMacLayerSubType (see [\[ECUC\\_EthTrcv\\_00043\]](#page-82-1))

dThe function shall check for wake-up reasons and propagate the corresponding wake-up source (see EthTrcvWakeupMap configuration [\[ECUC\\_EthTrcv\\_00027\]](#page-102-1)) to the

dIf EthTrcvWakeupSleepOnDatalineEnabled is not configured, then the Ethernet Transceiver driver shall ensure within the function call of EthTrcv\_Init that the Ether-

dThe function shall initialize the Ethernet hardware (PHY) with all available configura-

**Note:** Only available configuration parameter of Ethernet hardware (PHY) are considered by the Ethernet Transceiver driver initialization. The remaining configuration

dThe function shall change the state of the component from

<span id="page-31-4"></span>**[SWS\_EthTrcv\_00040]** dThe function shall check the access to the Ethernet transceiver. If the check fails, the function shall raise the production error ETHTRCV\_E\_ACCESS otherwise pass the production error ETHTRCV\_E\_ACCESS.c

32 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-32-3"></span>**[SWS\_EthTrcv\_00032]** d*EthTrcv\_Init()* shall be called during initialization.c

dIf EthTrcvWakeupSleepOnDatalineEnabled is configured and no wake-up reason was detected, then the Ethernet Transceiver driver shall ensure within the call of EthTrcv\_Init that the Ethernet hardware (PHY) resides in the OA TC10 [\[3\]](#page-12-6) specified

dIf EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE and a wake-up reason was detected which relates to OA TC10 [\[3\]](#page-12-6) compatible Ethernet hardware (PHY), then the Ethernet hardware state (e.g. normal mode) shall be kept, since a wake-up arrived and the corresponding delay timer with EthTrcvSleepModeExecutionDelay shall

• OA TC10 related wake-up reasons are ETHTRCV\_WUR\_WODL\_WUP,

• If a wake-up was detected, the propagation of the wake-up to the upperlayers may need some processing time. A timer to delay a sleep execution is used to prevent the Ethernet hardware (PHY) to immediately execute a sleep request while the forwarding of the wake-up to all affected upperlayers (EcuM, EthSM, EthIf) has

33 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

ETHTRCV\_WUR\_WODL\_WUR and ETHTRCV\_WUR\_TRANSFER.

<span id="page-32-0"></span>**8.3.1.1 Initialization of OA TC10 PHYs**

*Upstream requirements:* [SRS\\_Eth\\_00039](#page-15-4)

*Upstream requirements:* [SRS\\_Eth\\_00039](#page-15-4)

<span id="page-32-2"></span>**[SWS\_EthTrcv\_00205]**

<span id="page-32-1"></span>**[SWS\_EthTrcv\_00201]**

not finished yet.

sleep modec

be started.c

**Note:**

<span id="page-33-0"></span>**8.3.2 EthTrcv\_SetTransceiverMode**

*Upstream requirements:* [SRS\\_Eth\\_00154](#page-15-5)

*Service Name* EthTrcv\_SetTransceiverMode

)

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

see SWS\_EthTrcv\_00162.

ETH\_MODE\_ACTIVE.c

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthTrcv\_SetTransceiverMode ( uint8 TrcvIdx, Eth\_ModeType TrcvMode

*Return value* Std\_ReturnType E\_OK: Service accepted

*Description* Enables / disables the indexed transceiver

d

c

<span id="page-33-1"></span>**[SWS\_EthTrcv\_00042] Definition of API function EthTrcv\_SetTransceiverMode**

Driver

TrcvMode ETH\_MODE\_DOWN: disable the transceiver

to OA TC10

<span id="page-33-3"></span>**[SWS\_EthTrcv\_00163]** dIf EthTrcv\_SetTransceiverMode() is called and the internal cable diagnostic state is equal to ETHTRCV\_CABLEDIAG\_PENDING, the Ethernet

**Note:** Furhter processing of the mode will be done when cable diagnostic has finished,

<span id="page-33-2"></span>**[SWS\_EthTrcv\_00043]** dThe function shall put the indexed transceiver in the specified mode according to the following specified requirements. Each time a new mode is entered which was previously requested by EthTrcv\_SetTransceiverMode, EthTrcv shall

<span id="page-33-4"></span>**[SWS\_EthTrcv\_00179]** dA new requested EthTrcv mode shall overwrite the last requested EthTrcv mode, except in case the last mode is ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST and the new mode is

34 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

call EthIf\_TrcvModeIndication latest during the next EthTrcv\_MainFunction.c

Transceiver driver shall store the mode request per EthTrcv (TrcvIdx).c

TrcvIdx Index of the transceiver within the context of the Transceiver

E\_NOT\_OK: Service denied

ETH\_MODE\_ACTIVE: enable the transceiver

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST: enable the transceiver and request to trigger a wake-up on the network, if the used PHY support such a feature. E.g. used for PHYs compliant

**Note:** The Ethernet Transceiver driver store the requested mode per EthTrcv. The stored mode is used to re-trigger the requested mode in the context of the main func-

• A stored wake-up is repeated according to the available configuration (see EthTrcvWakeupRequestNumberOfRepetitions and EthTrcvWakeUpRequestRep-

• A stored sleep request is repeated according the available configuration (EthTrcvSleepRequestNumberOfRepetitions and EthTrcvSleepRequestRepetitionPe-

<span id="page-34-3"></span>**[SWS\_EthTrcv\_00117]** dIf the function is called with ETH\_MODE\_DOWN and EthTrcvWakeupSleepOnDatalineEnabled is not configured, it shall set the corresponding Ethernet Hardware (PHY) into a mode (e.g. sleep mode) where wakeups can be de-

<span id="page-34-2"></span>**[SWS\_EthTrcv\_00206]** dIf the function is called with ETH\_MODE\_DOWN and EthTrcvWakeupSleepOnDatalineEnabled is set to FALSE, the Ethernet Transceiver shall set the corresponding Ethernet Hardware (PHY) into a sleep mode without performing the

dIf the function is called with ETH\_MODE\_DOWN, EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE, the Ethernet Transceiver driver has detected a pending wake-up and a corresponding delay timer with EthTrcvSleepModeExecutionDelay is not running, the Ethernet Transceiver driver shall start a delay timer with EthTrcvSleep-

**Note:** The further processing of the ETH\_MODE\_DOWN is done in the main function,

Rational for SWS\_EthTrcv\_00180: The delay of the execution for a sleep (ETH\_MODE\_DOWN) should avoid the race condition, if a ETH\_MODE\_DOWN was requested while a wake-up of a neighboring PHY was received via a local wake-up connection (e.g. I/O pin). The EthSM shall be able to finish the shutdown process (transition from ETHSM\_STATE\_WAIT\_OFFLINE to ETHSM\_STATE\_OFFLINE), but the EthTrcv should delay the sleep processing, because it could be that EthSM request the network with COMM\_FULL\_COMMUNICATION again, due the pending wake-up, received via a local wake-up connection. An immediate execution of a sleep could bring the Ethernet hardware (PHY) to sleep, while the local wake-up request needs

35 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

tion:

etitionPeriod).

<span id="page-34-0"></span>**8.3.2.1 ETH\_MODE\_DOWN request**

sleep process according to OA TC10 [\[3\]](#page-12-6).c

*Upstream requirements:* [SRS\\_Eth\\_00151](#page-15-6)

ModeExecutionDelay and return with E\_OK.c

<span id="page-34-1"></span>**[SWS\_EthTrcv\_00180]**

see [\[SWS\\_EthTrcv\\_00193\]](#page-70-1)

riod).

tected.c

the Ethernet hardware (PHY) in normal state. A local received wake-up is handled as a passive communication request and will not bring the Ethernet hardware back to

dIf the function is called with ETH\_MODE\_DOWN, EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE and the corresponding delay timer with EthTrcvSleepModeExecutionDelay is running, then the Ethernet Transceiver driver shall return with

**Note:** A running delay timer with EthTrcvSleepModeExecutionDelay inidicate that a sleep (ETH\_MODE\_DOWN) was already requested. Therefor no further handling for

dIf the function is called with ETH\_MODE\_DOWN, EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE and the EthTrcv has not detected a pending wake-up (see SWS\_EthTrcv\_00180), the Ethernet hardware (PHY) is in another mode than sleep mode and has not already triggered a sleep request, the Ethernet Transceiver driver shall trigger a sleep request according to the specification of OA TC10 (see [\[3\]](#page-12-6)).c

**Note:** The Ethernet Transceiver driver is checking if the Ethernet hardware (PHY) has already entered the sleep mode to avoid to trigger the affected Ethernet hardware (PHY) again with a sleep request. This is needed, because the connected Ethernet ECUs trigger a sleep request may be in a different point in time (e.g. if using Ethernet switch port switching the executing of sleep request is delayed by EthIfSwitchOffPort-TimeDelay). The Ethernet ECU which shutdown a bit earlier trigger the sleep request and bring the own Ethernet hardware (PHY) and the Ethernet hardware of the connected Ethernet ECUs to sleep mode. The Ethernet Transceiver driver of the ECU which shutdown a bit later detect that the affected Ethernet hardware (PHY) has already reached sleep mode. In this case, the Ethernet hardware (PHY) shall be left as

36 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

normal mode.

E\_OK.c

<span id="page-35-0"></span>**[SWS\_EthTrcv\_00181]**

the sleep request is needed.

<span id="page-35-1"></span>**[SWS\_EthTrcv\_00182]**

*Upstream requirements:* [SRS\\_Eth\\_00151](#page-15-6)

*Upstream requirements:* [SRS\\_Eth\\_00151](#page-15-6)

it is and return from the function call.

<span id="page-36-0"></span>**8.3.2.2 ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST or**

dIf EthTrcv\_SetTransceiverMode() is called with parameter ETH\_MODE\_ACTIVE or ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST, EthTrcvWakeupSleepOnDatalineEnabled is not configured and the internal cable diagnostic state is different from

ETHTRCV\_CABLEDIAG\_PENDING, the Ethernet Transceiver driver shall:

• Invoke the call-out *<EthTrcvWakeUpCallout>* function if configured.

ETHTRCV\_CABLEDIAG\_PENDING, the Ethernet Transceiver driver shall:

• Invoke the call-out *<EthTrcvWakeUpCallout>* function if configured.

matically by the statemachine of the Ethernet hardware (PHY),

• Invoke the call-out *<EthTrcvWakeUpCallout>* function if configured.

• Put the Ethernet hardware (PHY) to normal mode,

• Check for wake-up reasons when entering the transceiver's active mode;

• If no wake-up reason has been detected, the Ethernet transceiver shall send a

dIf EthTrcv\_SetTransceiverMode() is called with parameter ETH\_MODE\_ACTIVE or ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST, EthTrcvWakeupSleepOnDatalineEnabled set to FALSE and the internal cable diagnostic state is different from

EthTrcvWakeupSleepOnDatalineEnabled is TRUE and the internal cable diagnostic state is different from ETHTRCV\_CABLEDIAG\_PENDING, the Ethernet Transceiver

• Put the Ethernet hardware (PHY) to normal mode, if not already switched auto-

37 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**ETH\_MODE\_ACTIVE request**

wake-up symbol on the bus if configured;

*Upstream requirements:* [SRS\\_Eth\\_00108](#page-15-1)

*Upstream requirements:* [SRS\\_Eth\\_00108](#page-15-1)

*Upstream requirements:* [SRS\\_Eth\\_00108](#page-15-1)

dIf the function is called with ETH\_MODE\_ACTIVE,

<span id="page-36-1"></span>**[SWS\_EthTrcv\_00118]**

<span id="page-36-3"></span>**[SWS\_EthTrcv\_00207]**

<span id="page-36-2"></span>**[SWS\_EthTrcv\_00183]**

driver shall:

c

c

c

**Note:** A requested mode with ETH\_MODE\_ACTIVE indicate a passive wake-up. Thus, the Ethernet hardware was remotely woken up by the connected communication partner. In this case no wake-up shall be transmitted on the network. The Ethernet hardware (PHY) should be put to normal mode, due to a received wake-up according to the OA TC10 (see [\[3\]](#page-12-6)). But to increase the robustness for the communication, the Ethernet Transciever Driver shall check the current mode and bring the Ethernet hardware (PHY) to normal mode, if not done by the statemachine Ethernet hardware (PHY).

dIf the function is called with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST,

• invoke the call-out *<EthTrcvWakeUpCallout>* function if configured.

and putting the Ethernet hardware (PHY) implicitely to normal mode.

EthTrcvWakeupSleepOnDatalineEnabled is TRUE, the internal cable diagnostic state is different from ETHTRCV\_CABLEDIAG\_PENDING and EthTrcv does not currently perform wakeup repetition algorithm (see [\[SWS\\_EthTrcv\\_00194\]](#page-71-3)), the Ethernet

• trigger the Ethernet hardware (PHY) to transmit a wake-up on the network ac-

**Note:** A requested mode with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST indicate an active wake-up. This would result in a trigger of a wake-up on the network

Comment on [\[SWS\\_EthTrcv\\_00183\]](#page-36-2) and [\[SWS\\_EthTrcv\\_00184\]](#page-37-1): In case of former requested mode was ETH\_MODE\_DOWN and new mode is ETH\_MODE\_ACTIVE or ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST all actions regarding sleep handling will no longer be processed (refer to [\[SWS\\_EthTrcv\\_00193\]](#page-70-1),

Independent of the former mode when ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST is requested also the number of wakeup repetions will start from beginning (refer to

<span id="page-37-2"></span>**[SWS\_EthTrcv\_00044]** dIf development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function

38 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-37-1"></span>**[SWS\_EthTrcv\_00184]**

Transceiver driver shall:

[\[SWS\\_EthTrcv\\_00196\]](#page-71-2)).

<span id="page-37-0"></span>**8.3.2.3 Error handling**

c

*Upstream requirements:* [SRS\\_Eth\\_00108,](#page-15-1) [SRS\\_Eth\\_00154](#page-15-5)

cording to the specification of OA TC10 (see [\[3\]](#page-12-6)),

[\[SWS\\_EthTrcv\\_00194\]](#page-71-3), [\[SWS\\_EthTrcv\\_00195\]](#page-71-4)).

shall raise the development error ETHTRCV\_E\_UNINIT.c

<span id="page-38-2"></span>**[SWS\_EthTrcv\_00045]** dIf development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise

<span id="page-38-5"></span>**[SWS\_EthTrcv\_00094]** dIf the transceiver is already in the requested mode E\_OK

<span id="page-38-6"></span>**[SWS\_EthTrcv\_00104]** dEthTrcv\_SetTransceiverMode() shall check the access to the Ethernet transceiver. If the check fails, the function shall raise the production error ETHTRCV\_E\_ACCESS and return E\_NOT\_OK, otherwise pass the production error

<span id="page-38-3"></span>**[SWS\_EthTrcv\_00047]** d*EthTrcv\_Init()* shall be called before

<span id="page-38-1"></span>**[SWS\_EthTrcv\_00048] Definition of API function EthTrcv\_GetTransceiverMode** d

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Transceiver Driver

<span id="page-38-4"></span>**[SWS\_EthTrcv\_00049]** dThe function shall read the current transceiver mode of the Ethernet hardware (PHY), whereby ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST shall always be returned as

39 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

ETH\_MODE\_ACTIVE: the transceiver is enable

E\_NOT\_OK: transceiver could not be initialized

*Parameters (out)* TrcvModePtr ETH\_MODE\_DOWN: the transceiver is disabled

the development error ETHTRCV\_E\_INV\_TRCV\_IDX.c

ETHTRCV\_E\_ACCESS and return E\_OK.c

*EthTrcv\_SetTransceiverMode()*.c

<span id="page-38-0"></span>**8.3.3 EthTrcv\_GetTransceiverMode**

*Service Name* EthTrcv\_GetTransceiverMode

)

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the state of the indexed transceiver

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* EthTrcv.h

ETH\_MODE\_ACTIVE.c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthTrcv\_GetTransceiverMode ( uint8 TrcvIdx,

Eth\_ModeType\* TrcvModePtr

shall be returned and no development error shall be raised.c

<span id="page-39-2"></span>**[SWS\_EthTrcv\_00050]** dIf development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function

<span id="page-39-3"></span>**[SWS\_EthTrcv\_00051]** dIf development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise

<span id="page-39-4"></span>**[SWS\_EthTrcv\_00052]** dIf development error detection is enabled: the function shall check the parameter TrcvModePtr for being valid. If the check fails, the function shall

<span id="page-39-5"></span>**[SWS\_EthTrcv\_00054]** d*EthTrcv\_Init()* shall be called before

<span id="page-39-1"></span>**[SWS\_EthTrcv\_91012] Definition of API function EthTrcv\_GetBusWuReason**

[EthTrcv\\_WakeupReasonType\\*](#page-26-3) WakeupReasonPtr

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Parameters (out)* WakeupReasonPtr Pointer to structure of least recent wakeup event, which was

*Return value* Std\_ReturnType E\_OK: PHY wake up reason request has

*Description* This function returns the least recent wakeup reasons.

Transceiver Driver

been accepted.

been accepted.

40 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

detected by the Ethernet PHY

E\_NOT\_OK: PHY wake up reason request has not

shall raise the development error ETHTRCV\_E\_UNINIT.c

the development error ETHTRCV\_E\_INV\_TRCV\_IDX.c

*EthTrcv\_GetTransceiverMode()*.c

<span id="page-39-0"></span>**8.3.4 EthTrcv\_GetBusWuReason**

*Upstream requirements:* [SRS\\_Eth\\_00107](#page-15-2)

*Service Name* EthTrcv\_GetBusWuReason

)

*Service ID [hex]* 0x17

*Parameters (inout)* None

*Available via* EthTrcv.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType EthTrcv\_GetBusWuReason ( uint8 TrcvIdx,

d

c

raise the development error ETHTRCV\_E\_PARAM\_POINTER.c

<span id="page-40-1"></span>**[SWS\_EthTrcv\_00186]**

*Upstream requirements:* [SRS\\_Eth\\_00107](#page-15-2)

<span id="page-40-0"></span>**8.3.5 EthTrcv\_CheckWakeup**

*Service ID [hex]* 0x0f

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* EthTrcv\_CheckWakeup

)

*Syntax* Std\_ReturnType EthTrcv\_CheckWakeup ( uint8 TrcvIdx

provide the information in WakeupReasonPtr.c

shall raise the development error ETHTRCV\_E\_UNINIT.c

the development error ETHTRCV\_E\_INV\_TRCV\_IDX.c

raise the development error ETHTRCV\_E\_PARAM\_POINTER.c

dThe function EthTrcv\_GetBusWuReason shall read the stored wake-up reason and

<span id="page-40-3"></span>**[SWS\_EthTrcv\_00187]** dIf development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function

<span id="page-40-4"></span>**[SWS\_EthTrcv\_00188]** dIf development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise

<span id="page-40-5"></span>**[SWS\_EthTrcv\_00189]** dIf development error detection is enabled: the function shall check the parameter TrcvModePtr for being valid. If the check fails, the function shall

<span id="page-40-6"></span>**[SWS\_EthTrcv\_00190]** dThe function shall be pre compile time configurable On/Off by the configuration parameter: EthTrcvGetBusWuReasonApi [\[ECUC\\_EthTrcv\\_00061\]](#page-106-0).c

<span id="page-40-2"></span>**[SWS\_EthTrcv\_00134] Definition of API function EthTrcv\_CheckWakeup** d

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Transceiver Driver

41 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

E\_NOT\_OK: The function could not be successfully executed

*Return value* Std\_ReturnType E\_OK: The function has been successfully executed

*Description* Service is called by EthIf in case a wake-up interrupt is detected.

<span id="page-41-0"></span>**[SWS\_EthTrcv\_00135]**

<span id="page-41-2"></span>**[SWS\_EthTrcv\_00202]**

sleep mode.

<span id="page-41-1"></span>**[SWS\_EthTrcv\_00185]**

tionDelay.c

**Note:**

*Upstream requirements:* [SRS\\_Eth\\_00107](#page-15-2)

by calling EcuM\_SetWakeupEvent.c

*Upstream requirements:* [SRS\\_Eth\\_00107](#page-15-2)

dIf EthTrcvWakeUpSupport is set to ETHTRCV\_WAKEUP\_BY\_INTERRUPT or ETHTRCV\_WAKEUP\_BY\_POLLING, the function EthTrcv\_CheckWakeup() shall check if a wake up has been detected and if yes propagate the corresponding wake up source (see EthTrcvWakeupMap configuration [\[ECUC\\_EthTrcv\\_00027\]](#page-102-1)) to the EcuM

dIf the function EthTrcv\_CheckWakeup() is called, EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE, a wake-up reason which relates to OA TC10 [\[3\]](#page-12-6) compliant Ethernet hardware (PHY) was detected (ETHTRCV\_WUR\_WODL\_WUP, ETHTRCV\_WUR\_WODL\_WUR or ETHTRCV\_WUR\_TRANSFER) and EthTrcvWakeUpSupport is to ETHTRCV\_WAKEUP\_BY\_ASYNCHRONOUS\_CHECK, ETHTRCV\_WAKEUP\_BY\_INTERRUPT or ETHTRCV\_WAKEUP\_BY\_POLLING, then the Ethernet Transceiver driver shall start a delay timer with EthTrcvSleepModeExecu-

• A wake-up has to be propagated to the affected upper layer (EcuM, EthSM, EthIf). As long as EthIf is not aware of the detected wake-up, EthIf attempts to ensure that the requested communication mode matches to the current Ethernet hardware (PHY, Ethernet port) state. In case a wake-up for OA TC10 compliant Ethernet hardware (PHY) arrives, the PHY transits to a normal mode (ETH\_MODE\_ACTIVE). Thus, EthIf may detect a mismatch between the current requested mode (ETH\_MODE\_DOWN) and the current PHY state (ETH\_MODE\_ACTIVE) and re-triggers the PHY to transit back to sleep mode. To avoid this, a timer to delay the sleep mode execution is started. As long as the timer is running, the Ethernet transceiver driver will not execute a requested

• If ETHTRCV\_WAKEUP\_BY\_ASYNCHRONOUS\_CHECK is configured, then the timer to delay a sleep execution may be started twice. First start in the context of this function and second start in the context of the EthTrcv\_Mainfunction where

dIf the function EthTrcv\_CheckWakeup() is called and EthTrcvWakeUpSupport is set to ETHTRCV\_WAKEUP\_BY\_ASYNCHRONOUS\_CHECK, the Ethernet Transceiver Driver shall store the request to asynchronously check for a wake-up of used

42 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

the check for wake-up reasons is performed.

*Upstream requirements:* [SRS\\_Eth\\_00108,](#page-15-1) [SRS\\_Eth\\_00107](#page-15-2)

Ethernet hardware (e.g. the OA TC10 compliant PHY) in the context of the

**Note:** Asychronous check for a wake-up could be used for Ethernet switches, due to the time consumption to read out all Ethernet switch ports of an Ethernet switch. E.g. the Ethernet switch is signaled that an interrupt of one or more of its Ethernet switch ports occurred. The corresponding host ECU (ECU that maintain an Ethernet switch) has to read out all registers of the cooresponding PHYs, to check which PHYs signaled the interrupt and the reason for the interrupt. This could be done in the context of the EthTrcv\_MainFunction() asynchronously (and NOT synchronously in the context of EthTrcv\_CheckWakeup() ) to support timing constraints regarding runtime of the host

<span id="page-42-2"></span>**[SWS\_EthTrcv\_00137]** dIf development error detection is enabled: The function EthTrcv\_CheckWakeup() shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error

<span id="page-42-3"></span>**[SWS\_EthTrcv\_00138]** dIf development error detection is enabled: The function EthTrcv\_CheckWakeup() shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHTRCV\_E\_INV\_TRCV\_IDX.c

<span id="page-42-4"></span>**[SWS\_EthTrcv\_00140]** d*EthTrcv\_Init()* shall be called before

<span id="page-42-1"></span>**[SWS\_EthTrcv\_00055] Definition of API function EthTrcv\_StartAutoNegotiation** d

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

5

43 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Transceiver Driver

E\_NOT\_OK: transceiver could not be initialized

EthTrcv\_MainFunction.c

ETHTRCV\_E\_UNINIT.c

*EthTrcv\_CheckWakeup()*.c

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-42-0"></span>**8.3.6 EthTrcv\_StartAutoNegotiation**

*Service Name* EthTrcv\_StartAutoNegotiation

)

*Return value* Std\_ReturnType E\_OK: success

*Syntax* Std\_ReturnType EthTrcv\_StartAutoNegotiation ( uint8 TrcvIdx

ECU.

4

<span id="page-43-1"></span>**[SWS\_EthTrcv\_00056]** dThe function shall restart the automatic negotiation of the transmission parameters used by the indexed transceiver if the internal cable diagnostic state is different from ETHTRCV\_CABLEDIAG\_PENDING. Otherwise, the API shall

<span id="page-43-2"></span>**[SWS\_EthTrcv\_00057]** dIf development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function

<span id="page-43-3"></span>**[SWS\_EthTrcv\_00058]** dIf development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise

dThe function shall be pre compile time configurable On/Off by the configuration parameter: EthTrcvStartAutoNegotiationApi [\[ECUC\\_EthTrcv\\_00008\]](#page-110-0) and EthTrcvEnable-

<span id="page-43-4"></span>**[SWS\_EthTrcv\_00060]** d*EthTrcv\_Init()* shall be called before

<span id="page-43-5"></span>**[SWS\_EthTrcv\_00088]** d*EthTrcv\_StartAutoNegotiation()* shall not be called or re-

44 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

shall raise the development error ETHTRCV\_E\_UNINIT.c

the development error ETHTRCV\_E\_INV\_TRCV\_IDX.c

quired by an upper layer BSW software component.c

*Description* Restarts the negotiation of the transmission parameters used by the indexed transceiver

*Available via* EthTrcv.h

return with E\_NOT\_OK.c

<span id="page-43-0"></span>**[SWS\_EthTrcv\_00059]**

*Upstream requirements:* [SRS\\_Eth\\_00149](#page-15-7)

PLCA [\[ECUC\\_EthTrcv\\_00055\]](#page-80-1).c

*EthTrcv\_StartAutoNegotiation()*.c

c

<span id="page-44-0"></span>**8.3.7 EthTrcv\_TransceiverLinkStateRequest**

*Service Name* EthTrcv\_TransceiverLinkStateRequest

)

<span id="page-44-1"></span>**8.3.7.1 Point to point network topology**

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

*Sync/Async* Asynchronous

**Request** d

*Parameters (in)*

c

if:

<span id="page-44-2"></span>**[SWS\_EthTrcv\_91025] Definition of API function EthTrcv\_TransceiverLinkState**

Driver

If EthTrcvPhysLayerType is not set to TRCV\_PHYS\_LAYER\_TYPE\_10BASE\_T1S, the

<span id="page-44-3"></span>**[SWS\_EthTrcv\_00151]** dThe function shall start link training of the indexed transceiver

• the internal cable diagnostic state is different from

• EthTrcvConnNeg is set to TRCV\_CONN\_NEG\_MASTER or

If EthTrcvConnNeg is set to TRCV\_CONN\_NEG\_SLAVE, the indexed transceiver shall

<span id="page-44-4"></span>**[SWS\_EthTrcv\_00165]** dIf EthTrcv\_TransceiverLinkStateRequest() is called and the internal cable diagnostic state is ETHTRCV\_CABLEDIAG\_PENDING, the Ethernet

45 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

• the requested link state is ETHTRCV\_LINK\_STATE\_ACTIVE and

LinkState The link state of a physical connection.

TrcvIdx Index of the transceiver within the context of the Transceiver

E\_NOT\_OK: The request has not been accepted

*Syntax* Std\_ReturnType EthTrcv\_TransceiverLinkStateRequest (

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

*Description* Request the given link state for the given transceiver

following requirements of this subsection have to be applied:

be put in a state to wait for the link training of the link partner.c

ETHTRCV\_CABLEDIAG\_PENDING and

TRCV\_CONN\_NEG\_AUTO.

[EthTrcv\\_LinkStateType](#page-25-3) LinkState

uint8 TrcvIdx,

Transceiver driver shall store the link state request per Ethernet transceiver and pro-

<span id="page-45-4"></span>**[SWS\_EthTrcv\_00152]** dThe function shall stop link training of the indexed transceiver, if the requested link state is ETHTRCV\_LINK\_STATE\_DOWN and EthTrcvConnNeg is

<span id="page-45-5"></span>**[SWS\_EthTrcv\_00153]** dThe function shall put the link down of the indexed

<span id="page-45-6"></span>**[SWS\_EthTrcv\_00154]** dIf the Ethernet transceiver is already in the requested link

If EthTrcvPhysLayerType is set to TRCV\_PHYS\_LAYER\_TYPE\_10BASE\_T1S, the fol-

dIf EthTrcvPhysLayerType is set to TRCV\_PHYS\_LAYER\_TYPE\_10BASE\_T1S, the

function shall internally store the requested link state and return E\_OK.c

<span id="page-45-3"></span>**[SWS\_EthTrcv\_00061] Definition of API function EthTrcv\_GetLinkState** d

[EthTrcv\\_LinkStateType\\*](#page-25-3) LinkStatePtr

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Transceiver Driver

5

46 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Note:** this state is needed in context of *EthTrcv\_GetLinkState()*.

*Syntax* Std\_ReturnType EthTrcv\_GetLinkState ( uint8 TrcvIdx,

set to TRCV\_CONN\_NEG\_MASTER or TRCV\_CONN\_NEG\_AUTO.c

transceiver, if the requested link state is ETHTRCV\_LINK\_STATE\_DOWN.c

state, E\_OK shall be returned and no development error shall be raised.c

lowing requirement of this subsection has to be applied:

ceed as specified in [\[SWS\\_EthTrcv\\_00162\]](#page-21-1).c

<span id="page-45-0"></span>**8.3.7.2 Bus topology**

<span id="page-45-2"></span>**[SWS\_EthTrcv\_00197]**

<span id="page-45-1"></span>**8.3.8 EthTrcv\_GetLinkState**

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthTrcv\_GetLinkState

)

*Status:* DRAFT

ETHTRCV\_LINK\_STATE\_ACTIVE: transceiver is connected

E\_NOT\_OK: transceiver could not be initialized

4 *Parameters (out)* LinkStatePtr ETHTRCV\_LINK\_STATE\_DOWN: transceiver is disconnected

<span id="page-46-2"></span>**[SWS\_EthTrcv\_00063]** dIf development error detection is enabled: the function shall check that the service EthTrcv\_Init() was previously called. If the check fails, the func-

<span id="page-46-3"></span>**[SWS\_EthTrcv\_00064]** dIf development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise

<span id="page-46-4"></span>**[SWS\_EthTrcv\_00065]** dIf development error detection is enabled: the function shall check the parameter LinkStatePtr for being valid. If the check fails, the function shall

<span id="page-46-5"></span>**[SWS\_EthTrcv\_00066]** dThe function shall be pre compile time configurable On/Off by

<span id="page-46-6"></span>**[SWS\_EthTrcv\_00067]** d*EthTrcv\_Init()* shall be called before *EthTrcv\_GetLinkState()*.c

If EthTrcvPhysLayerType is not set to TRCV\_PHYS\_LAYER\_TYPE\_10BASE\_T1S, the

dThe function shall read the current transceiver link state, expect for the following con-

If EthTrcvWakeupSleepOnDatalineEnabled set to TRUE and the Ethernet Transceiver Driver detect that a sleep process is performed for the given TrcvIdx, then

47 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

the configuration parameter: EthTrcvGetLinkStateApi [\[ECUC\\_EthTrcv\\_00009\]](#page-107-0).c

*Return value* Std\_ReturnType E\_OK: success

*Available via* EthTrcv.h

c

*Description* Obtains the link state of the indexed transceiver

tion shall raise the development error ETHTRCV\_E\_UNINIT.c

raise the development error ETHTRCV\_E\_PARAM\_POINTER.c

the development error ETHTRCV\_E\_INV\_TRCV\_IDX.c

<span id="page-46-0"></span>**8.3.8.1 Point to point network topology**

*Upstream requirements:* [SRS\\_Eth\\_00040](#page-15-8)

<span id="page-46-1"></span>**[SWS\_EthTrcv\_00062]**

dition:

following requirement of this subsection has to be applied:

ETHTRCV\_LINK\_STATE\_DOWN shall be returned.c

**Note:** OA TC10 compliant Ethernet hardware is not able to transfer data on the date line, if a sleep process is performed. In that case a link down is reported to the upper

If EthTrcvPhysLayerType is set to TRCV\_PHYS\_LAYER\_TYPE\_10BASE\_T1S, the fol-

dThe function shall check the access to the Ethernet PHY to read the link register. If the check fails, the function shall raise the production error ETHTRCV\_E\_ACCESS

dThe function shall return the stored requested state given by a previous call of *EthTrcv\_TransceiverLinkStateRequest()* (see [\[SWS\\_EthTrcv\\_00197\]](#page-45-2)) and return E\_OK. If *EthTrcv\_TransceiverLinkStateRequest()* was not called before,

dIf the PHY register indicates a link up, the function shall additionally read the PLCA Status register of the PHY. If the PLCA mode is not active, the Ethernet transceiver driver shall report a runtime error ETHTRCV\_E\_MDI\_COMMUNICATION and return

**Note:** In case of head-node failure, the client node will switch the media access mode

48 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

from PLCA to CSMA/CD. Thus, the client node is still able to communicate.

layer, to indicate that communication is not possible on data line.

lowing requirements of this subsection have to be applied:

return E\_NOT\_OK and state ETHTRCV\_LINK\_STATE\_DOWN.c

ETHTRCV\_LINK\_STATE\_DOWN shall be returned with E\_OK.c

<span id="page-47-0"></span>**8.3.8.2 Bus topology**

<span id="page-47-1"></span>**[SWS\_EthTrcv\_00198]**

<span id="page-47-2"></span>**[SWS\_EthTrcv\_00199]**

<span id="page-47-3"></span>**[SWS\_EthTrcv\_00200]**

*Status:* DRAFT

E\_NOT\_OK.c

*Status:* DRAFT

*Status:* DRAFT

ETHTRCV\_BAUD\_RATE\_100MBIT: 100MBit connection ETHTRCV\_BAUD\_RATE\_1000MBIT: 1000MBit connection ETHTRCV\_BAUD\_RATE\_2500MBIT: 2500MBit connection

E\_NOT\_OK: transceiver could not be initialized

<span id="page-48-0"></span>**8.3.9 EthTrcv\_GetBaudRate**

*Service ID [hex]* 0x07

*Parameters (inout)* None

*Available via* EthTrcv.h

*EthTrcv\_GetBaudRate()*.c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthTrcv\_GetBaudRate

)

*Syntax* Std\_ReturnType EthTrcv\_GetBaudRate ( uint8 TrcvIdx,

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the baud rate of the indexed transceiver

shall raise the development error ETHTRCV\_E\_UNINIT.c

the development error ETHTRCV\_E\_INV\_TRCV\_IDX.c

raise the development error ETHTRCV\_E\_PARAM\_POINTER.c

<span id="page-48-1"></span>**[SWS\_EthTrcv\_00068] Definition of API function EthTrcv\_GetBaudRate** d

[EthTrcv\\_BaudRateType\\*](#page-25-4) BaudRatePtr

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Parameters (out)* BaudRatePtr ETHTRCV\_BAUD\_RATE\_10MBIT: 10MBit connection

<span id="page-48-2"></span>**[SWS\_EthTrcv\_00069]** dThe function shall read the current transceiver baud rate.c

<span id="page-48-3"></span>**[SWS\_EthTrcv\_00070]** dIf development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function

<span id="page-48-4"></span>**[SWS\_EthTrcv\_00071]** dIf development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise

<span id="page-48-5"></span>**[SWS\_EthTrcv\_00072]** dIf development error detection is enabled: the function shall check the parameter BaudRatePtr for being valid. If the check fails, the function shall

<span id="page-48-6"></span>**[SWS\_EthTrcv\_00073]** dThe function shall be pre compile time configurable On/Off by

<span id="page-48-7"></span>**[SWS\_EthTrcv\_00074]** d*EthTrcv\_Init()* shall be called before

49 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

the configuration parameter: EthTrcvGetBaudRateApi [\[ECUC\\_EthTrcv\\_00010\]](#page-106-1).c

Transceiver Driver

<span id="page-49-7"></span>**[SWS\_EthTrcv\_00089]** d*EthTrcv\_GetBaudRate()* shall not be called or required by an

<span id="page-49-1"></span>**[SWS\_EthTrcv\_00075] Definition of API function EthTrcv\_GetDuplexMode** d

[EthTrcv\\_DuplexModeType\\*](#page-26-4) DuplexModePtr

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Parameters (out)* DuplexModePtr ETHTRCV\_DUPLEX\_MODE\_HALF: half duplex connections

<span id="page-49-2"></span>**[SWS\_EthTrcv\_00076]** dThe function shall read the current transceiver duplex mode.c

<span id="page-49-3"></span>**[SWS\_EthTrcv\_00077]** dIf development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function

<span id="page-49-4"></span>**[SWS\_EthTrcv\_00078]** dIf development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise

<span id="page-49-5"></span>**[SWS\_EthTrcv\_00079]** dIf development error detection is enabled: the function shall check the parameter DuplexModePtr for being valid. If the check fails, the function shall

<span id="page-49-6"></span>**[SWS\_EthTrcv\_00080]** dThe function shall be pre compile time configurable On/Off by the configuration parameter: EthTrcvGetDuplexModeApi [\[ECUC\\_EthTrcv\\_00011\]](#page-106-2).c

50 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Transceiver Driver

ETHTRCV\_DUPLEX\_MODE\_FULL: full duplex connection

E\_NOT\_OK: transceiver could not be initialized

upper layer BSW software component.c

<span id="page-49-0"></span>**8.3.10 EthTrcv\_GetDuplexMode**

*Service Name* EthTrcv\_GetDuplexMode

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Available via* EthTrcv.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType EthTrcv\_GetDuplexMode ( uint8 TrcvIdx,

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the duplex mode of the indexed transceiver

shall raise the development error ETHTRCV\_E\_UNINIT.c

the development error ETHTRCV\_E\_INV\_TRCV\_IDX.c

raise the development error ETHTRCV\_E\_PARAM\_POINTER.c

<span id="page-50-3"></span>**[SWS\_EthTrcv\_00081]** d*EthTrcv\_Init()* shall be called before

<span id="page-50-4"></span>**[SWS\_EthTrcv\_00090]** d*EthTrcv\_GetDuplexMode()* shall not be called or required by

<span id="page-50-2"></span>**[SWS\_EthTrcv\_91003] Definition of API function EthTrcv\_SetPhyTestMode**

Mode Test mode to be activated

<span id="page-50-5"></span>**[SWS\_EthTrcv\_00166]** dIf the internal cable diagnostic state is ETHTRCV\_CABLEDIAG\_PENDING, EthTrcv\_SetPhyTestMode() shall return

dIf development error detection is enabled: the function EthTrcv\_SetPhyTestMode() shall check the parameter Mode for being supported by the hardware. If the check fails, the function shall raise the development error ETHTRCV\_E\_NOT\_SUPPORTED.c

<span id="page-50-6"></span>**[SWS\_EthTrcv\_00169]** dThe function shall be pre compile time configurable On/Off by the configuration parameter EthTrcvSetPhyTestModeApi [\[ECUC\\_EthTrcv\\_00047\]](#page-109-0).c

51 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

E\_NOT\_OK: The request has not been accepted.

*EthTrcv\_GetDuplexMode()*.c

an upper layer BSW software component.c

<span id="page-50-0"></span>**8.3.11 EthTrcv\_SetPhyTestMode**

*Upstream requirements:* [SRS\\_Eth\\_00117](#page-15-3)

*Service Name* EthTrcv\_SetPhyTestMode

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

*Parameters (in)*

E\_NOT\_OK.c

<span id="page-50-1"></span>**[SWS\_EthTrcv\_00147]**

*Sync/Async* Synchronous

)

*Description* Activates a given test mode.

*Upstream requirements:* [SRS\\_Eth\\_00117](#page-15-3)

*Syntax* Std\_ReturnType EthTrcv\_SetPhyTestMode ( uint8 TrcvIdx,

[EthTrcv\\_PhyTestModeType](#page-27-2) Mode

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

d

c

<span id="page-51-0"></span>**8.3.12 EthTrcv\_SetPhyLoopbackMode**

*Upstream requirements:* [SRS\\_Eth\\_00117](#page-15-3)

*Service Name* EthTrcv\_SetPhyLoopbackMode

)

*Description* Activates a given loopback mode.

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

return E\_NOT\_OK.c

<span id="page-51-1"></span>**[SWS\_EthTrcv\_00149]**

*Upstream requirements:* [SRS\\_Eth\\_00117](#page-15-3)

error ETHTRCV\_E\_NOT\_SUPPORTED.c

*Parameters (in)*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType EthTrcv\_SetPhyLoopbackMode ( uint8 TrcvIdx,

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

[EthTrcv\\_PhyLoopbackModeType](#page-28-4) Mode

Mode Loopback mode to be activated

<span id="page-51-3"></span>**[SWS\_EthTrcv\_00167]** dIf the internal cable diagnostic state is ETHTRCV\_CABLEDIAG\_PENDING, the EthTrcv\_SetPhyLoopbackMode() shall

dIf development error detection is enabled: the function EthTrcv\_SetPhyLoopbackMode shall check the parameter Mode for being supported by the hardware. If the check fails, the function shall raise the development

52 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

d

c

<span id="page-51-2"></span>**[SWS\_EthTrcv\_91005] Definition of API function EthTrcv\_SetPhyLoopbackMode**

TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

E\_NOT\_OK: The request has not been accepted.

<span id="page-52-0"></span>**8.3.13 EthTrcv\_GetPhySignalQuality**

*Upstream requirements:* [SRS\\_Eth\\_00117](#page-15-3)

*Service Name* EthTrcv\_GetPhySignalQuality

)

*Service ID [hex]* 0x10

*Parameters (inout)* None

*Available via* EthTrcv.h

<span id="page-52-1"></span>**8.3.14 EthTrcv\_SetPhyTxMode**

*Upstream requirements:* [SRS\\_Eth\\_00117](#page-15-3)

*Service Name* EthTrcv\_SetPhyTxMode

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous

)

*Syntax* Std\_ReturnType EthTrcv\_SetPhyTxMode ( uint8 TrcvIdx,

[EthTrcv\\_PhyTxModeType](#page-28-5) Mode

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType EthTrcv\_GetPhySignalQuality ( uint8 TrcvIdx,

uint32\* SignalQualityPtr

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

*Description* Obtains the current signal quality of the link of the indexed transceiver

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

<span id="page-52-3"></span>**[SWS\_EthTrcv\_91007] Definition of API function EthTrcv\_SetPhyTxMode**

*Parameters (out)* SignalQualityPtr Pointer to the memory where the signal quality shall be stored.

Transceiver Driver

TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

Mode Transmission mode to be activated

5

53 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

E\_NOT\_OK: The request has not been accepted.

d

c

d

<span id="page-52-2"></span>**[SWS\_EthTrcv\_91001] Definition of API function EthTrcv\_GetPhySignalQuality**

E\_NOT\_OK: The request has not been accepted

4

<span id="page-53-3"></span>**[SWS\_EthTrcv\_00168]** dIf the internal cable diagnostic state is ETHTRCV\_CABLEDIAG\_PENDING, the EthTrcv\_SetPhyTxMode shall return

<span id="page-53-2"></span>**[SWS\_EthTrcv\_00148]** dIf development error detection is enabled: the function EthTrcv\_SetPhyTxMode shall check the parameter Mode for being supported by the hardware. If the check fails, the function shall raise the development error

<span id="page-53-1"></span>**[SWS\_EthTrcv\_91011] Definition of API function EthTrcv\_RunCableDiagnostic** d

*Parameters (in)* TrcvIdx Index of the Ethernet transceiver within the context of the

<span id="page-53-4"></span>**[SWS\_EthTrcv\_00170]** dThe function shall be pre compile time configurable On/Off by the configuration parameter EthTrcvEnableCableDiagnosticApi [\[ECUC\\_EthTrcv\\_-](#page-105-0)

54 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Ethernet Transceiver Driver.

E\_NOT\_OK: The trigger has not been accepted.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

*Description* Activates a given transmission mode.

*Available via* EthTrcv.h

ETHTRCV\_E\_NOT\_SUPPORTED.c

<span id="page-53-0"></span>**8.3.15 EthTrcv\_ RunCableDiagnostic**

*Service Name* EthTrcv\_RunCableDiagnostic

)

*Service ID [hex]* 0x16

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

c

[00054\]](#page-105-0).c

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType EthTrcv\_RunCableDiagnostic ( uint8 TrcvIdx

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value* Std\_ReturnType E\_OK: The trigger has been accepted.

*Description* Trigger the cable diagnostics for the given Ethernet transceiver.

c

E\_NOT\_OK.c

<span id="page-54-0"></span>**8.3.16 EthTrcv\_GetCableDiagnosticsResult**

*Service Name* EthTrcv\_GetCableDiagnosticsResult

)

*Service ID [hex]* 0x14

*Parameters (inout)* None

*Available via* EthTrcv.h

<span id="page-54-1"></span>**8.3.17 EthTrcv\_GetPhyIdentifier**

*Upstream requirements:* [SRS\\_Eth\\_00117](#page-15-3)

*Service Name* EthTrcv\_GetPhyIdentifier

)

*Syntax* Std\_ReturnType EthTrcv\_GetPhyIdentifier ( uint8 TrcvIdx,

> uint32\* OrgUniqueIdPtr, uint8\* ModelNrPtr, uint8\* RevisionNrPtr

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType EthTrcv\_GetCableDiagnosticsResult (

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

*Description* Retrieves the cable diagnostics result of a given transceiver.

uint8 TrcvIdx,

*Upstream requirements:* [SRS\\_Eth\\_00117](#page-15-3)

**Result**

d

c

d

[00054\]](#page-105-0).c

<span id="page-54-2"></span>**[SWS\_EthTrcv\_91009] Definition of API function EthTrcv\_GetCableDiagnostics**

[EthTrcv\\_CableDiagResultType\\*](#page-29-3) ResultPtr

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Parameters (out)* ResultPtr Pointer to the location where the cable diagnostics result shall be stored

<span id="page-54-4"></span>**[SWS\_EthTrcv\_00171]** dThe function shall be pre compile time configurable On/Off by the configuration parameter EthTrcvEnableCableDiagnosticApi [\[ECUC\\_EthTrcv\\_-](#page-105-0)

<span id="page-54-3"></span>**[SWS\_EthTrcv\_91010] Definition of API function EthTrcv\_GetPhyIdentifier**

5

55 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Transceiver Driver

E\_NOT\_OK: The request has not been accepted

4

Transceiver Driver

shall be stored.

stored.

*Description* Obtains the PHY identifier of the Ethernet Transceiver according to IEEE 802.3-2015 chapter

<span id="page-55-2"></span>**[SWS\_EthTrcv\_00172]** dThe function shall be pre compile time configurable On/Off by the configuration parameter EthTrcvGetPhyIdentifierApi [\[ECUC\\_EthTrcv\\_00046\]](#page-107-1).c

<span id="page-55-1"></span>**[SWS\_EthTrcv\_91014] Definition of API function EthTrcv\_GetMacMethod** d

[EthTrcv\\_MacMethodType\\*](#page-29-4) MacModePtr

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Parameters (out)* MacModePtr ETHTRCV\_MAC\_TYPE\_CSMA\_CD: Carrier-sense multiple

avoidance

*Description* Obtains the media access mode of the transceiver when EthTrcvDuplexMode is configured as

56 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Transceiver Driver

access with collicion detection

ETHTRCV\_MAC\_TYPE\_PLCA: Physical layer collision

E\_NOT\_OK: MacType could not be returned

OrgUniqueIdPtr Pointer to the memory where the Organizationally Unique Identifier shall be stored.

RevisionNrPtr Pointer to the memory where the Revision Number shall be

ModelNrPtr Pointer to the memory where the Manufacturer's Model Number

E\_NOT\_OK: The request has not been accepted

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

22.2.4.3.1 PHY Identifer.

*Service ID [hex]* 0x15

*Parameters (inout)* None

*Available via* EthTrcv.h

<span id="page-55-0"></span>**8.3.18 EthTrcv\_GetMacMethod**

*Service Name* EthTrcv\_GetMacMethod

*Service ID [hex]* 0x18

*Parameters (inout)* None

*Available via* EthTrcv.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType EthTrcv\_GetMacMethod ( uint8\* TrcvIdx,

*Return value* Std\_ReturnType E\_OK: success

ETHTRCV\_DUPLEX\_MODE\_HALF

*Parameters (out)*

c

*Sync/Async* Synchronous

<span id="page-56-1"></span>**[SWS\_EthTrcv\_00174]**

return E\_NOT\_OK.c

*EthTrcv\_GetMacMethod()*.c

*Service ID [hex]* 0x0b

*Return value* None

c

*Available via* EthTrcv.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-56-0"></span>**8.3.19 EthTrcv\_GetVersionInfo**

*Service Name* EthTrcv\_GetVersionInfo

*Syntax* void EthTrcv\_GetVersionInfo (

)

*Upstream requirements:* [SRS\\_Eth\\_00149](#page-15-7)

shall raise the development error ETHTRCV\_E\_UNINIT.c

the development error ETHTRCV\_E\_INV\_TRCV\_IDX.c

raise the development error ETHTRCV\_E\_PARAM\_POINTER.c

dIf the parameter EthTrcvDuplexMode is set to ETHTRCV\_DUPLEX\_MODE\_HALF the function shall return the current transceiver media access mode. Otherwise, it shall

<span id="page-56-3"></span>**[SWS\_EthTrcv\_00175]** dIf development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function

<span id="page-56-4"></span>**[SWS\_EthTrcv\_00176]** dIf development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise

<span id="page-56-5"></span>**[SWS\_EthTrcv\_00177]** dIf development error detection is enabled: the function shall check the parameter MacModePtr for being valid. If the check fails, the function shall

<span id="page-56-6"></span>**[SWS\_EthTrcv\_00178]** d*EthTrcv\_Init()* shall be called before

<span id="page-56-2"></span>**[SWS\_EthTrcv\_00082] Definition of API function EthTrcv\_GetVersionInfo** d

Std\_VersionInfoType\* VersionInfoPtr

57 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

*Parameters (out)* VersionInfoPtr Version information of this module

*Description* Returns the version information of this module

<span id="page-57-2"></span>**[SWS\_EthTrcv\_00093]** dIf development error detection is enabled: the function shall check the parameter VersionInfoPtr for being valid. If the check fails, the function shall

<span id="page-57-3"></span>**[SWS\_EthTrcv\_00173]** dThe function shall be pre compile time configurable On/Off by

<span id="page-57-1"></span>**[SWS\_EthTrcv\_91026] Definition of API function EthTrcv\_MacSecUpdateSecY**

const Mka\_MacSecConfigType\* MACsecCfgPtr,

channel

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

58 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

*Description* Requests the Ethernet Transceiver to update the SecY/PAC of the PHY with the provided

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Transceiver Driver MACsecCfgPtr Pointer to the structure to configure a MACsec Entity (SecY)

has not been accepted

TxSci Secure Channel Identifier for the MACsec's Transmission Secure

parameters. A Transmission Secure Channel with the provided SCI shall be configured during the first call. A pointer to a MACsec Basic Parameters Configuration file shall be provided to

the configuration parameter EthTrcvVersionInfoApi [\[ECUC\\_EthTrcv\\_00004\]](#page-110-1).c

raise the development error ETHTRCV\_E\_PARAM\_POINTER.c

<span id="page-57-0"></span>**8.3.20 EthTrcv\_MacSecUpdateSecY**

*Service Name* EthTrcv\_MacSecUpdateSecY (draft)

)

*Syntax* Std\_ReturnType EthTrcv\_MacSecUpdateSecY ( uint8 TrcvIdx,

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

create the Secure Channel. **Tags:** atp.Status=draft

uint64 TxSci

*Status:* DRAFT

*Parameters (in)*

*Service ID [hex]* 0x19

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

*Sync/Async* Asynchronous

d

c

<span id="page-58-0"></span>**8.3.21 EthTrcv\_MacSecInitRxSc**

*Service Name* EthTrcv\_MacSecInitRxSc (draft)

)

*Syntax* Std\_ReturnType EthTrcv\_MacSecInitRxSc ( uint8 TrcvIdx, uint64 Sci

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

given Secure Channel Identifier.

**Tags:** atp.Status=draft

*Status:* DRAFT

*Parameters (in)*

*Service ID [hex]* 0x1a

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

*Status:* DRAFT

*Service ID [hex]* 0x1b

*Sync/Async* Synchronous

<span id="page-58-1"></span>**8.3.22 EthTrcv\_MacSecResetRxSc**

*Service Name* EthTrcv\_MacSecResetRxSc (draft)

)

*Syntax* Std\_ReturnType EthTrcv\_MacSecResetRxSc ( uint8 TrcvIdx, uint64 Sci

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

*Sync/Async* Synchronous

d

c

d

<span id="page-58-2"></span>**[SWS\_EthTrcv\_91027] Definition of API function EthTrcv\_MacSecInitRxSc**

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Transceiver Driver

has not been accepted

channel

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Requests the Ethernet Transceiver Driver to configure a Reception Secure Channel for the

<span id="page-58-3"></span>**[SWS\_EthTrcv\_91028] Definition of API function EthTrcv\_MacSecResetRxSc**

*Parameters (in)* TrcvIdx Index of the Ethernet transceiver within the context of the

5

59 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Ethernet Transceiver Driver

Sci Secure Channel Identifier for the MACsec's Reception Secure

4

channel

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

Reception Secure Channel for the given Secure Channel Identifier.

*Description* Requests the Ethernet Transceiver Driver to reset to default the MACsec values of the

<span id="page-59-1"></span>**[SWS\_EthTrcv\_91030] Definition of API function EthTrcv\_MacSecAddTxSa**

const Mka\_SakKeyPtrType\* KeysPtr,

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Transceiver Driver An Association Number to use in the MACsec's transmission secure

NextPn Next accepted Packet Number in the MACsec's transmission

Active Boolean to enable/disable the MACsec's transmission secure

has not been accepted

the MACsec's transmission secure association

association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

5

60 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

secure association Ssci Short Secure Channel Identifiert used in the MACsec's transmission secure association KeysPtr Pointer to the SAKs Key (and needed Key information) to use in

**Tags:** atp.Status=draft

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

*Status:* DRAFT

<span id="page-59-0"></span>**8.3.23 EthTrcv\_MacSecAddTxSa**

*Service Name* EthTrcv\_MacSecAddTxSa (draft)

)

*Service ID [hex]* 0x1c

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType EthTrcv\_MacSecAddTxSa ( uint8 TrcvIdx, uint8 An, uint64 NextPn, uint32 Ssci,

boolean Active

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

c

d

Sci Secure Channel Identifier for the MACsec's Reception Secure

has not been accepted

4 *Description* Requests the Ethernet Transceiver Driver to create a Transmission Secure Association in the

<span id="page-60-1"></span>**[SWS\_EthTrcv\_91029] Definition of API function EthTrcv\_MacSecUpdateTxSa**

**Tags:** atp.Status=draft

*Available via* EthTrcv.h

*Status:* DRAFT

*Service ID [hex]* 0x1d

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

*Parameters (in)*

*Sync/Async* Synchronous

<span id="page-60-0"></span>**8.3.24 EthTrcv\_MacSecUpdateTxSa**

*Service Name* EthTrcv\_MacSecUpdateTxSa (draft)

)

*Syntax* Std\_ReturnType EthTrcv\_MacSecUpdateTxSa ( uint8 TrcvIdx, uint8 An, uint64 NextPn, boolean Active

**Tags:** atp.Status=draft

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

c

d

c

Transceiver. The Short Secure Channel Identifier is included to support XPN configurations.

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Transceiver Driver An Association Number to use in the MACsec's transmission secure

NextPn Next accepted Packet Number in the MACsec's transmission

Active Boolean to enable/disable the MACsec's transmission secure

the given Packet Number. The Active parameter is included to change the specified AN status.

association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Requests the Ethernet Transceiver Driver to update the Transmission Secure Association with

61 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

secure association

has not been accepted

<span id="page-61-0"></span>**8.3.25 EthTrcv\_MacSecDeleteTxSa**

*Service Name* EthTrcv\_MacSecDeleteTxSa (draft)

)

*Syntax* Std\_ReturnType EthTrcv\_MacSecDeleteTxSa ( uint8 TrcvIdx, uint8 An

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

*Status:* DRAFT

*Parameters (in)*

*Service ID [hex]* 0x1e

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

*Status:* DRAFT

*Service ID [hex]* 0x1f

*Sync/Async* Asynchronous

<span id="page-61-1"></span>**8.3.26 EthTrcv\_MacSecAddRxSa**

*Service Name* EthTrcv\_MacSecAddRxSa (draft)

)

*Syntax* Std\_ReturnType EthTrcv\_MacSecAddRxSa ( uint8 TrcvIdx, uint8 An, uint64 LowestPn, uint32 Ssci,

boolean Active

*Sync/Async* Synchronous

d

c

d

<span id="page-61-2"></span>**[SWS\_EthTrcv\_91031] Definition of API function EthTrcv\_MacSecDeleteTxSa**

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Transceiver Driver

has not been accepted

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Transceiver Driver to remove the Transmission Secure Association

<span id="page-61-3"></span>**[SWS\_EthTrcv\_91032] Definition of API function EthTrcv\_MacSecAddRxSa**

const Mka\_SakKeyPtrType\* KeysPtr,

5

62 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

identified by the provided Association Number.

**Tags:** atp.Status=draft

An Association Number to use in the MACsec's transmission secure

4

association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Transceiver Driver to create a Reception Secure Association in the

<span id="page-62-1"></span>**[SWS\_EthTrcv\_91033] Definition of API function EthTrcv\_MacSecUpdateRxSa**

**Tags:** atp.Status=draft

secure association

secure association

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Transceiver Driver An Association Number to use in the MACsec's reception secure

LowestPn Lowest accepted Packet Number in the MACsec's reception

Ssci Short Secure Channel Identifiert used in the MACsec's reception

KeysPtr Pointer to the SAKs Key (and needed Key information) to use in the MACsec's reception secure association

Active Boolean to enable/disable the MACsec's reception secure

has not been accepted

Transceiver. The Short Secure Channel Identifier is included to support XPN configurations.

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Transceiver Driver An Association Number to use in the MACsec's reception secure

LowestPn Lowest accepted Packet Number in the MACsec's reception

Active Boolean to enable/disable the MACsec's reception secure

association

association 5

63 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

secure association

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

*Parameters (in)*

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

*Status:* DRAFT

*Service ID [hex]* 0x20

*Parameters (in)*

*Sync/Async* Synchronous

<span id="page-62-0"></span>**8.3.27 EthTrcv\_MacSecUpdateRxSa**

*Service Name* EthTrcv\_MacSecUpdateRxSa (draft)

)

*Syntax* Std\_ReturnType EthTrcv\_MacSecUpdateRxSa ( uint8 TrcvIdx, uint8 An, uint64 LowestPn, boolean Active

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

c

d

4

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Transceiver Driver to update the Reception Secure Association with the

<span id="page-63-1"></span>**[SWS\_EthTrcv\_91034] Definition of API function EthTrcv\_MacSecDeleteRxSa**

**Tags:** atp.Status=draft

has not been accepted

given Packet Number. The Active parameter is included to change the specified AN status.

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Transceiver Driver

has not been accepted

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Transceiver Driver to remove the Reception Secure Association identified

64 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

An Association Number to use in the MACsec's reception secure

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

*Status:* DRAFT

*Parameters (in)*

*Service ID [hex]* 0x21

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

*Sync/Async* Synchronous

<span id="page-63-0"></span>**8.3.28 EthTrcv\_MacSecDeleteRxSa**

*Service Name* EthTrcv\_MacSecDeleteRxSa (draft)

)

*Syntax* Std\_ReturnType EthTrcv\_MacSecDeleteRxSa ( uint8 TrcvIdx, uint8 An

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

by the provided Association Number.

**Tags:** atp.Status=draft

c

d

c

<span id="page-64-0"></span>**8.3.29 EthTrcv\_MacSecGetTxSaNextPn**

*Service Name* EthTrcv\_MacSecGetTxSaNextPn (draft)

)

*Syntax* Std\_ReturnType EthTrcv\_MacSecGetTxSaNextPn ( uint8 TrcvIdx, uint8 An,

uint64\* NextPnPtr

**Tags:** atp.Status=draft

<span id="page-64-1"></span>**8.3.30 EthTrcv\_MacSecGetMacSecStatistics**

*Service Name* EthTrcv\_MacSecGetMacSecStatistics (draft)

)

uint8 TrcvIdx,

*Syntax* Std\_ReturnType EthTrcv\_MacSecGetMacSecStatistics (

Mka\_Stats\_SecYType\* MacSecStatsPtr

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

**Pn**

d

c

d

**Statistics**

*Status:* DRAFT

*Service ID [hex]* 0x23

*Status:* DRAFT

*Parameters (in)*

*Service ID [hex]* 0x22

*Parameters (inout)* None

*Available via* EthTrcv.h

*Sync/Async* Synchronous

<span id="page-64-2"></span>**[SWS\_EthTrcv\_91035] Definition of API function EthTrcv\_MacSecGetTxSaNext**

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Transceiver Driver

association

Entity (SecY)

has not been accepted

*Parameters (out)* NextPnPtr Pointer to the Next Packet Number read out from the MACsec

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Transceiver Driver to return the Packet Number that is used for the next

<span id="page-64-3"></span>**[SWS\_EthTrcv\_91036] Definition of API function EthTrcv\_MacSecGetMacSec**

5

65 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

packet in the given Transmission Secure Association.

An Association Number to use in the MACsec's reception secure

4

*Parameters (out)* MacSecStatsPtr Pointer to a structure including the MACsec statistics of an MKA participant *Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

<span id="page-65-1"></span>**[SWS\_EthTrcv\_91037] Definition of API function EthTrcv\_MacSecSetControlled**

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Transceiver Driver

ControlledPortEnabled Boolean to activate the Controlled Port of the PAE

has not been accepted

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

66 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Ethernet Transceiver Driver

has not been accepted

*Parameters (in)* TrcvIdx Index of the Ethernet transceiver within the context of the

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

*Description* Request the Ethernet Transceiver Driver to provide MACsec statistics.

**Tags:** atp.Status=draft

<span id="page-65-0"></span>**8.3.31 EthTrcv\_MacSecSetControlledPortEnabled**

*Service Name* EthTrcv\_MacSecSetControlledPortEnabled (draft)

)

uint8 TrcvIdx,

*Syntax* Std\_ReturnType EthTrcv\_MacSecSetControlledPortEnabled (

boolean ControlledPortEnabled

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

*Description* Requests to set the Controlled Port enabled parameter of a PAE.

**Tags:** atp.Status=draft

*Sync/Async* Asynchronous

*Parameters (inout)* None

*Available via* EthTrcv.h

c

d

c

**PortEnabled**

*Parameters (in)*

*Status:* DRAFT

*Service ID [hex]* 0x24

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

*Sync/Async* Synchronous

<span id="page-66-0"></span>**8.3.32 EthTrcv\_EthSwitchMacSecUpdateSecY**

*Service Name* EthTrcv\_EthSwitchMacSecUpdateSecY (draft)

)

uint8 TrcvIdx,

uint64 TxSci

*Syntax* Std\_ReturnType EthTrcv\_EthSwitchMacSecUpdateSecY (

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

create the Secure Channel. **Tags:** atp.Status=draft

**dateSecY**

d

c

*Status:* DRAFT

*Parameters (in)*

*Service ID [hex]* 0x25

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

*Sync/Async* Asynchronous

<span id="page-66-1"></span>**[SWS\_EthTrcv\_91038] Definition of API function EthTrcv\_EthSwitchMacSecUp-**

const Mka\_MacSecConfigType\* MACsecCfgPtr,

channel

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

67 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

*Description* Requests the Ethernet Transceiver to update the SecY/PAC of the PHY with the provided

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Transceiver Driver MACsecCfgPtr Pointer to the structure to configure a MACsec Entity (SecY)

has not been accepted

TxSci Secure Channel Identifier for the MACsec's Transmission Secure

parameters. A Transmission Secure Channel with the provided SCI shall be configured during the first call. A pointer to a MACsec Basic Parameters Configuration file shall be provided to

<span id="page-67-0"></span>**8.3.33 EthTrcv\_EthSwitchMacSecAddTxSa**

*Service Name* EthTrcv\_EthSwitchMacSecAddTxSa (draft)

)

*Service ID [hex]* 0x26

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

c

*Parameters (in)*

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType EthTrcv\_EthSwitchMacSecAddTxSa ( uint8 TrcvIdx, uint8 An, uint64 NextPn, uint32 Ssci,

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

boolean Active

**Tags:** atp.Status=draft

const Mka\_SakKeyPtrType\* KeysPtr,

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Transceiver Driver An Association Number to use in the MACsec's transmission secure

NextPn Next accepted Packet Number in the MACsec's transmission

Active Boolean to enable/disable the MACsec's transmission secure

Transceiver. The Short Secure Channel Identifier is included to support XPN configurations.

has not been accepted

the MACsec's transmission secure association

association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Requests the Ethernet Transceiver Driver to create a Transmission Secure Association in the

68 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

secure association Ssci Short Secure Channel Identifiert used in the MACsec's transmission secure association KeysPtr Pointer to the SAKs Key (and needed Key information) to use in

**TxSa**

d

*Status:* DRAFT

<span id="page-67-1"></span>**[SWS\_EthTrcv\_91039] Definition of API function EthTrcv\_EthSwitchMacSecAdd**

<span id="page-68-0"></span>**8.3.34 EthTrcv\_SwitchMacSecAddRxSa**

*Service Name* EthTrcv\_SwitchMacSecAddRxSa (draft)

)

*Service ID [hex]* 0x27

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

c

*Parameters (in)*

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType EthTrcv\_SwitchMacSecAddRxSa ( uint8 TrcvIdx, uint8 An, uint64 LowestPn, uint32 Ssci,

boolean Active

**Tags:** atp.Status=draft

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

const Mka\_SakKeyPtrType\* KeysPtr,

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Transceiver Driver An Association Number to use in the MACsec's transmission secure

LowestPn Lowest accepted Packet Number in the MACsec's reception

Ssci Short Secure Channel Identifiert used in the MACsec's reception

KeysPtr Pointer to the SAKs Key (and needed Key information) to use in the MACsec's reception secure association

Active Boolean to enable/disable the MACsec's reception secure

has not been accepted

Transceiver. The Short Secure Channel Identifier is included to support XPN configurations.

association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

69 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

*Description* Request the Ethernet Transceiver Driver to create a Reception Secure Association in the

secure association

secure association

**Sa**

d

*Status:* DRAFT

<span id="page-68-1"></span>**[SWS\_EthTrcv\_91040] Definition of API function EthTrcv\_SwitchMacSecAddRx**

<span id="page-69-0"></span>**8.3.35 EthTrcv\_SwitchMacSecGetMacSecStatistics**

*Service Name* EthTrcv\_SwitchMacSecGetMacSecStatistics (draft)

)

uint8 TrcvIdx,

*Syntax* Std\_ReturnType EthTrcv\_SwitchMacSecGetMacSecStatistics (

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

*Description* Request the Ethernet Transceiver Driver to provide MACsec statistics.

**Tags:** atp.Status=draft

Mka\_Stats\_SecYType\* MacSecStatsPtr

*Parameters (in)* TrcvIdx Index of the Ethernet transceiver within the context of the

*Parameters (out)* MacSecStatsPtr Pointer to a structure including the MACsec statistics of an MKA participant *Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

This chapter lists all functions provided by the Ethernet Transceiver module to lower

<span id="page-69-4"></span>**[SWS\_EthTrcv\_00106] Definition of scheduled function EthTrcv\_MainFunction** d

*Description* Used for polling state changes and wakeup reasons. Calls EthIf\_TrcvModeIndication when the

5

70 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

ETHTRCV\_WAKEUP\_BY\_POLLING.

transceiver mode changed. Stores wakeup events if EthTrcvWakeUpSupport is set to

Ethernet Transceiver Driver

has not been accepted

**SecStatistics**

d

c

layer modules.

*Status:* DRAFT

*Service ID [hex]* 0x28

*Parameters (inout)* None

*Available via* EthTrcv.h

<span id="page-69-1"></span>**8.4 Scheduled functions**

<span id="page-69-2"></span>**8.4.1 EthTrcv\_MainFunction**

*Service ID [hex]* 0x0c

*Service Name* EthTrcv\_MainFunction

*Syntax* void EthTrcv\_MainFunction ( void )

*Sync/Async* Asynchronous

<span id="page-69-3"></span>**[SWS\_EthTrcv\_91041] Definition of API function EthTrcv\_SwitchMacSecGetMac**

4

<span id="page-70-3"></span>**[SWS\_EthTrcv\_00107]** dUsed for polling state changes. Calls

<span id="page-70-4"></span>**[SWS\_EthTrcv\_00141]** dIf EthTrcvWakeUpSupport is set to ETHTRCV\_WAKEUP\_POLLING, the function EthTrcv\_MainFunction() shall check for wake up reasons. If wake-up reasons were detected, the wake-up events shall be stored and EcuM\_CheckWakeup shall be called with the corresponding wake-up

dIf EthTrcvWakeUpSupport is set to ETHTRCV\_WAKEUP\_BY\_ASYNCHRONOUS\_CHECK,

the EthTrcv\_MainFunction shall check the maintained Ethernet hardware (PHY) for a signaled wake-up (e.g. Wakeup.Indication if using OA TC10 [\[3\]](#page-12-6) compliant PHYs) of those EthTrcvs where the check for wake-up was requested by EthTrcv\_CheckWakeup. If a wake-up is detected, the Ethernet Transceiver Driver shall inform the EcuM by

dIf EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE and EthTrcvActAsSlavePassiveEnabled is set to TRUE, the EthTrcv\_MainFunction shall evaluate the maintained Ethernet hardware (PHY) for a signaled Sleep.Indication (see [\[3\]](#page-12-6)). If a Sleep.Indication is detected, the Ethernet Transceiver Driver shall inform the EthIf by

dIf EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE, the EthTrcv\_MainFunction shall process running delay timers. If a sleep delay timer exceeds and the requested transceiver mode is still ETH\_MODE\_DOWN, the Ethernet Transceiver driver shall trig-

The EthTrcv\_MainFunction checks all EthTrcvs with EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE where the sleep request was triggered (requested mode ETH\_MODE\_DOWN): If no SleepFail.Indication was signaled within the configured time period specified by EthTrcvSleepRequestRepetitionPeriod, then the sleep request

71 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

ger a sleep request according to the specification of OA TC10 (see [\[3\]](#page-12-6)).c

EthIf\_TrcvModeIndication when the transceiver mode changed.c

source (see EthTrcvWakeupMap configuration [\[ECUC\\_EthTrcv\\_00027\]](#page-102-1)).c

calling EcuM\_SetWakeupEvent with the corresponding WakeupSource.c

*Upstream requirements:* [SRS\\_ModeMgm\\_09267,](#page-15-9) [SRS\\_Eth\\_00152](#page-15-10)

*Available via* SchM\_EthTrcv.h

<span id="page-70-0"></span>**[SWS\_EthTrcv\_00191]**

<span id="page-70-2"></span>**[SWS\_EthTrcv\_00192]**

*Status:* DRAFT

calling EthIf\_SleepIndication.c

*Upstream requirements:* [SRS\\_Eth\\_00151](#page-15-6)

<span id="page-70-1"></span>**[SWS\_EthTrcv\_00193]**

*Upstream requirements:* [SRS\\_Eth\\_00108](#page-15-1)

c

was confirmed by the connected Ethernet hardware (PHY). Thus, the Ethernet hard-

The following requirements specify the procedure in case a sleep request was rejected

dIf EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE, the requested transceiver mode is still ETH\_MODE\_DOWN and SleepFail.Indication was reported less than EthTrcvSleepRequestNumberOfRepetitions, the Ethernet Transceiver driver shall trigger a sleep request according to the specification of OA TC10 (see [\[3\]](#page-12-6)) after EthTr-

dIf EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE, the requested transceiver mode is still ETH\_MODE\_DOWN and SleepFail.Indication was reported EthTrcvSleepRequestNumberOfRepetitions times, the Ethernet Transceiver driver shall call EthIf\_TrcvModeIndication(ETH\_MODE\_DOWN). If EthTrcvForceSleepEnabled is set to true the Ethernet Transceiver driver shall additionally force the Ehternet hardware

dAfter each call of EthTrcv\_SetTransceiverMode with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST for a particular EthTrcv the EthTrcv\_MainFunction shall repeat a wake-up request EthTrcvWakeupRequestNumberOfRepetitions times with a delay of EthTrcvWakeUpRequestRepetitionPeriod in between as long as no EthTrcv\_SetTransceiverMode with ETH\_MODE\_DOWN occurs

This chapter defines all interfaces required to fulfill the core functionality of the module.

72 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

ware transit to sleep.

<span id="page-71-3"></span>**[SWS\_EthTrcv\_00194]**

<span id="page-71-4"></span>**[SWS\_EthTrcv\_00195]**

(PHY) to go to sleep.c

<span id="page-71-2"></span>**[SWS\_EthTrcv\_00196]**

for the same EthTrcv.c

<span id="page-71-0"></span>**8.5 Expected interfaces**

<span id="page-71-1"></span>**8.5.1 Mandatory Interfaces**

This chapter lists all interfaces required from other modules.

by the counter part of the Ethernet connection.

cvSleepRequestRepetitionPeriod has been elapsed.c

*Upstream requirements:* [SRS\\_Eth\\_00155](#page-15-11)

*Upstream requirements:* [SRS\\_Eth\\_00155](#page-15-11)

*Upstream requirements:* [SRS\\_Eth\\_00154](#page-15-5)

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

if supported by hardware or implements a Clause45

access or implements a Clause45 access using

sleep indication was detected on the network. This could be used e.g. for Ethernet hardware which is compliant to the OA TC10. In this case the Ethernet hardware (PHY) detect an Sleep.Indication which was triggered by a Sleep.Request of the connected

access using Clause 22 operations

function offered by the receiver

Clause 22 operations

**Tags:** atp.Status=draft

link partner.

been read out. If the function is triggered by previous call of EthTrcv\_SetTransceiverMode it can directly be called within the trigger function.

local exclusive area.

area.

<span id="page-72-2"></span>**[SWS\_EthTrcv\_00085] Definition of mandatory interfaces required by module Eth**

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

EthIf\_TrcvModeIndication EthIf.h Called asynchronously when a mode change has

SchM\_Enter\_EthTrcv SchM\_<Mip>.h Invokes the SchM\_Enter function to enter a module

SchM\_Exit\_EthTrcv SchM\_<Mip>.h Invokes the SchM\_Exit function to exit an exclusive

This chapter defines all interfaces required to fulfill an optional functionality of the mod-

<span id="page-72-1"></span>**[SWS\_EthTrcv\_00086] Definition of optional interfaces requested by module Eth**

Eth\_ReadMmd Eth.h Reads a transceiver register using Clause45 access

Eth\_WriteMii Eth.h Configures a transceiver register or triggers a

Eth\_WriteMmd Eth.h Writes a transceiver register using Clause 45

EthIf\_SleepIndication (draft) EthIf.h This API is called by the corresponding EthTrcv, if a

5

73 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

*API Function Header File Description*

EcuM\_SetWakeupEvent EcuM.h Sets the wakeup event. Eth\_ReadMii Eth.h Reads a transceiver register

**Trcv** d

c

ule.

**Trcv** d

<span id="page-72-0"></span>**8.5.2 Optional Interfaces**

4

EthSwt\_ReadTrcvRegister EthSwt.h Generic API for reading the content of a transceiver

EthSwt\_WriteTrcvRegister EthSwt.h Generic API for writing the content of a transceiver

Icu\_DisableNotification Icu.h This function disables the notification of a channel. Icu\_EnableNotification Icu.h This function enables the notification on the given

This chapter lists all interfaces with configurable target functions. The target function is

<span id="page-73-1"></span>**[SWS\_EthTrcv\_00144] Definition of configurable interface <EthTrcvWakeUpCall-**

TrcvMode ETH\_MODE\_ACTIVE: enable the transceiver

*Description* Indicates an wake-up request for the specified Ethernet Transceiver. The given TrcvMode

remote wake-up .(e.g. trigger a wake-up line for an active user request).

<span id="page-73-2"></span>**[SWS\_EthTrcv\_00145]** dThe callback function shall be configurable by the configura-

74 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

which are compliant to OA TC10.

indicates if the request is based on a remote request from the network (ETH\_MODE\_ACTIVE) or if the request is based on active user request (ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_ REQUEST). The callback function Ccan be used to trigger integrator code that initiates a

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST: enable the transceiver and request to trigger a wake-up on the network, if the used Ethernet PHY support such a feature. E.g. used for PHYs

register

register

channel.

*API Function Header File Description*

usually a callback function. The function names are configurable.

c

**out>** d

c

<span id="page-73-0"></span>**8.5.3 Configurable interfaces**

*Service Name* <EthTrcvWakeUpCallout>

*Reentrancy* Non Reentrant Dont care

*Available via* EthTrcv\_Externals.h

tion parameter: EthTrcvWakeUpCallout.c

*Service ID [hex]* 0x29

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Asynchronous

)

*Syntax* void <EthTrcvWakeUpCallout> (

uint8 TrcvIdx, Eth\_ModeType TrcvMode

*Parameters (in)* TrcvIdx Index of the Ethernet Transceiver

<span id="page-74-0"></span>**8.6 InterruptServiceRoutines**

The Ethernet Transceiver Driver does not provide any interrupt service routines.

75 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

The usage of the Ethernet Transceiver Driver is depicted in the sequence diagrams of

76 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-75-0"></span>**9 Sequence diagrams**

the Ethernet Interface.

<span id="page-76-0"></span>**10 Configuration specification**

<span id="page-76-1"></span>**10.1 How to read this chapter**

EthTrcv.

*ification"* [\[4\]](#page-12-7).

<span id="page-76-3"></span>**10.2.1 EthTrcv**

**Included Containers**

c

**Module Name** EthTrcv

**Post-Build Variant Support** true

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10](#page-76-0) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-76-2) specifies the structure (containers) and the parameters of the module

For details refer to *SWS BSWGeneral, chapter 10.1 "Introduction to configuration spec-*

The following chapters summarize all configuration parameters. The detailed meanings

<span id="page-76-5"></span>**[SWS\_EthTrcv\_00155]** dThe Ethernet Transceiver Driver module shall reject configu-

rations with partition mappings which are not supported by the implementation.c

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[EthTrcvConfigSet](#page-77-2) 1 This container contains the configuration parameters and sub

[EthTrcvGeneral](#page-104-1) 1 General configuration of Ethernet Transceiver Driver module

77 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-76-4"></span>containers of the AUTOSAR EthTrcv module.

intend to leave Chapter [10.1](#page-76-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-114-0) specifies published information of the module EthTrcv.

<span id="page-76-2"></span>**10.2 Containers and configuration parameters**

**[ECUC\_EthTrcv\_00034] Definition of EcucModuleDef EthTrcv** d

**Description** Configuration of Ethernet Transceiver Driver module

**Container Name Multiplicity Scope / Dependency**

of the parameters describe Chapters [1](#page-9-0) and Chapter [7.](#page-16-0)

**[ECUC\_EthTrcv\_00016] Definition of EcucParamConfContainerDef EthTrcvCon-**

<span id="page-77-4"></span>**[ECUC\_EthTrcv\_00012] Definition of EcucParamConfContainerDef EthTrcvCon-**

**Description** This container contains the configuration parameters and sub containers of the

<span id="page-77-2"></span>AUTOSAR EthTrcv module.

[EthTrcvConfig](#page-77-3) 1..\* Configuration of the individual transceiver

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of the individual transceiver

**Parameter Name Multiplicity ECUC ID**

[EthTrcvActAsSlavePassiveEnabled](#page-79-1) 0..1 [\[ECUC\\_EthTrcv\\_00071\]](#page-79-2) [EthTrcvConnNeg](#page-79-3) 1 [\[ECUC\\_EthTrcv\\_00025\]](#page-79-0) [EthTrcvDuplexMode](#page-80-2) 1 [\[ECUC\\_EthTrcv\\_00023\]](#page-80-0) [EthTrcvEnablePLCA](#page-80-3) 1 [\[ECUC\\_EthTrcv\\_00055\]](#page-80-1) [EthTrcvForceSleepEnabled](#page-81-0) 1 [\[ECUC\\_EthTrcv\\_00074\]](#page-81-1) [EthTrcvIdx](#page-81-2) 1 [\[ECUC\\_EthTrcv\\_00013\]](#page-81-3) [EthTrcvMacLayerSpeed](#page-82-2) 0..1 [\[ECUC\\_EthTrcv\\_00044\]](#page-82-0) [EthTrcvMacLayerSubType](#page-82-3) 0..1 [\[ECUC\\_EthTrcv\\_00043\]](#page-82-1) [EthTrcvMacLayerType](#page-83-1) 0..1 [\[ECUC\\_EthTrcv\\_00035\]](#page-83-0) [EthTrcvPhysLayerPlcaLocalNodeId](#page-84-0) 0..1 [\[ECUC\\_EthTrcv\\_00056\]](#page-84-1) [EthTrcvPhysLayerPlcaMaxBurstCount](#page-84-2) 0..1 [\[ECUC\\_EthTrcv\\_00059\]](#page-84-3) [EthTrcvPhysLayerPlcaMaxBurstTimer](#page-85-0) 0..1 [\[ECUC\\_EthTrcv\\_00060\]](#page-85-1)

5

78 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-77-0"></span>**10.2.2 EthTrcvConfigSet**

**Container Name** EthTrcvConfigSet

**Parent Container** [EthTrcv](#page-76-4)

**Configuration Parameters**

**No Included Parameters**

<span id="page-77-1"></span>**10.2.3 EthTrcvConfig**

**Configuration Parameters**

**Included Parameters**

<span id="page-77-3"></span>**Container Name** EthTrcvConfig **Parent Container** [EthTrcvConfigSet](#page-77-2)

**Included Containers**

c

**fig** d

**figSet** d

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

sources. At least one container is needed if EthTrcvWakeUp Support is not ETHTRCV\_WAKEUP\_NOT\_SUPPORTED.

can be extended by vendor-specific error references.

accessed by a MII interface or Switch interface.

4

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[EthTrcvDemEventParameterRefs](#page-98-1) 0..1 Container for the references to DemEventParameter elements

[EthTrcvMgmtInterface](#page-99-1) 0..1 The choice container allow to configure either the EthTrcv is

[EthTrcvWakeupMap](#page-103-0) 0..7 Container for the mapping of wake up reasons to wake up

79 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

[EthTrcvPhysLayerPlcaNodeCount](#page-85-2) 0..1 [\[ECUC\\_EthTrcv\\_00058\]](#page-85-3) [EthTrcvPhysLayerPlcaTransmitOpportunityTimer](#page-86-1) 0..1 [\[ECUC\\_EthTrcv\\_00057\]](#page-86-2) [EthTrcvPhysLayerType](#page-86-3) 0..1 [\[ECUC\\_EthTrcv\\_00024\]](#page-86-0) [EthTrcvSleepModeExecutionDelay](#page-87-0) 0..1 [\[ECUC\\_EthTrcv\\_00063\]](#page-87-1) [EthTrcvSleepRequestNumberOfRepetitions](#page-87-2) 1 [\[ECUC\\_EthTrcv\\_00072\]](#page-87-3) [EthTrcvSleepRequestRepetitionPeriod](#page-88-1) 1 [\[ECUC\\_EthTrcv\\_00073\]](#page-88-2) [EthTrcvSpeed](#page-88-3) 1 [\[ECUC\\_EthTrcv\\_00022\]](#page-88-0) [EthTrcvWakeUpCallout](#page-89-0) 0..1 [\[ECUC\\_EthTrcv\\_00028\]](#page-89-1) [EthTrcvWakeupForwardLocalEnabled](#page-90-0) 1 [\[ECUC\\_EthTrcv\\_00067\]](#page-90-1) [EthTrcvWakeupForwardRemoteEnabled](#page-90-2) 1 [\[ECUC\\_EthTrcv\\_00068\]](#page-90-3) [EthTrcvWakeupLocalDetectionTime](#page-91-0) 0..1 [\[ECUC\\_EthTrcv\\_00069\]](#page-91-1) [EthTrcvWakeupLocalDurationTime](#page-91-2) 0..1 [\[ECUC\\_EthTrcv\\_00070\]](#page-91-3) [EthTrcvWakeupLocalEnabled](#page-92-0) 1 [\[ECUC\\_EthTrcv\\_00065\]](#page-92-1) [EthTrcvWakeupRemoteEnabled](#page-92-2) 1 [\[ECUC\\_EthTrcv\\_00066\]](#page-92-3) [EthTrcvWakeupRequestNumberOfRepetitions](#page-93-0) 1 [\[ECUC\\_EthTrcv\\_00075\]](#page-93-1) [EthTrcvWakeUpRequestRepetitionPeriod](#page-93-2) 0..1 [\[ECUC\\_EthTrcv\\_00062\]](#page-93-3) [EthTrcvWakeupSleepOnDatalineEnabled](#page-94-0) 0..1 [\[ECUC\\_EthTrcv\\_00064\]](#page-94-1) [EthTrcvConfigEcucPartitionRef](#page-95-0) 0..1 [\[ECUC\\_EthTrcv\\_00051\]](#page-95-1) [EthTrcvIcuChannelRef](#page-95-2) 0..1 [\[ECUC\\_EthTrcv\\_00026\]](#page-95-3)

**Included Parameters**

**Included Containers**

c

<span id="page-79-2"></span>**[ECUC\_EthTrcv\_00071] Definition of EcucBooleanParamDef EthTrcvActAsSlave**

**Description** Specifies if the ECU is acting as a passive communication slave on the corresponding

in the context of the EthTrcv\_MainFunction.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-79-0"></span>**[ECUC\_EthTrcv\_00025] Definition of EcucEnumerationParamDef EthTrcvConn**

<span id="page-79-3"></span>TRCV\_CONN\_NEG\_AUTO Automatic Negotiation

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

TRCV\_CONN\_NEG\_MASTER Master TRCV\_CONN\_NEG\_NONE PLCA

TRCV\_CONN\_NEG\_SLAVE Slave

5

80 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

SLAVE\_PASSIVE.

**Description** Specifies the connection negotiation of the Ethernet transceiver link.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-79-1"></span>ComM channel (corresponding ComM channel has ComMNMVariant set to SLAVE\_

dependency: This parameter is only valid, if EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE and the corresponding ComM channel has set ComMNMVariant to

If the parameter is set to TRUE, the Ethernet transceiver driver shall poll the maintained Ethernet hardware for a signaled Sleep.Indication (according to OA TC10)

**PassiveEnabled** *Status:* DRAFT

**Parameter Name** EthTrcvActAsSlavePassiveEnabled

PASSIVE).

**Tags:** atp.Status=draft

**Parent Container** [EthTrcvConfig](#page-77-3)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthTrcvConnNeg **Parent Container** [EthTrcvConfig](#page-77-3)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucBooleanParamDef

d

c

**Neg** d

**Range**

4

<span id="page-80-0"></span>**[ECUC\_EthTrcv\_00023] Definition of EcucEnumerationParamDef EthTrcvDuplex**

**Description** Specifies the duplex mode of the Ethernet transceiver link if Auto-Negotiation is

Neg=TRCV\_CONN\_NEG\_AUTO).

ETHTRCV\_DUPLEX\_MODE\_

ETHTRCV\_DUPLEX\_MODE\_

dependency: If EthTrcvEnablePLCA is TRUE this parameter shall be set to TRCV\_ CONN\_NEG\_NONE. If EthTrcvEnablePLCA is FALSE and EthTrcvPhysLayerType is set to TRCV\_PHYS\_LAYER\_TYPE\_10BASE\_T1S this parameter shall be configured (master or slave). Note: 10BASE-T1S can be used with PLCA or CSMA/CD media

<span id="page-80-2"></span>disabled. This parameter is ignored if Auto-Negotiation is enabled (EthTrcvConn

Half duplex.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: EthTrcvConnNeg=TRCV\_CONN\_NEG\_AUTO

<span id="page-80-1"></span>**[ECUC\_EthTrcv\_00055] Definition of EcucBooleanParamDef EthTrcvEnablePLCA**

**Description** Enables the transmission with PLCA (Physical Layer Collision Avoidance) TRUE: PLCA

**Pre-compile time** X All Variants

<span id="page-80-3"></span>enabled FALSE: PLCA disabled

**Link time** –

**Post-build time** –

5

81 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Scope / Dependency** scope: local

**Parameter Name** EthTrcvDuplexMode **Parent Container** [EthTrcvConfig](#page-77-3)

**Type** EcucEnumerationParamDef

FULL **Range** Full duplex.

HALF

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthTrcvEnablePLCA **Parent Container** [EthTrcvConfig](#page-77-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Value Configuration Class**

c

c

d

**Mode** d

access.

dependency: This parameter is relevant in case that EthTrcvPhysLayerType = TRCV\_ PHYS\_LAYER\_TYPE\_10BASE\_T1S. If PLCA mode is enabled via the parameter Eth TrcvEnablePLCA the following parameter must be configured: \* EthTrcvPhysLayerPlca LocalNodeID, \* EthTrcvPhysLayerPlcaTransmitOpportunityTime, \* EthTrcvPhysLayer PlcaNodeCount, \* EthTrcvPhysLayerPlcaMaxBurstTime, \* EthTrcvPhysLayerPlcaMax

<span id="page-81-0"></span>confirmation of the Ethernet hardware (PHY) of the linked Ethernet communication

If the parameter is set to TRUE, the Ethernet hardware (PHY) support to force its hardware state to the sleep state. This is used, if the Ethernet communication partner do not accept the Sleep.Request after the specified repetitions on Sleep.Request (see EthTrcvSleepRequestNumberOfRepetitions). If EthTrcvSleepRequestNumberOf Repetitions is not available, the EthTransceiver driver shall force the Ethernet hardware

dependency: This parameter is only valid, if EthTrcvWakeupSleepOnDatalineEnabled

(PHY) to sleep state after the first unsuccessful Sleep.Request.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-81-3"></span>**[ECUC\_EthTrcv\_00013] Definition of EcucIntegerParamDef EthTrcvIdx** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

5

82 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-81-2"></span>is set to TRUE.

**Description** Specifies the instance ID of the configured transceiver.

**Value Configuration Class Pre-compile time** X All Variants

4

<span id="page-81-1"></span>**[ECUC\_EthTrcv\_00074] Definition of EcucBooleanParamDef EthTrcvForceSleep**

**Description** Specifies if the Ethernet hardware (PHY) support to go to sleep without the

partner according to the OA TC10.

**Scope / Dependency** scope: local

**Parameter Name** EthTrcvForceSleepEnabled

**Type** EcucBooleanParamDef

**Parent Container** [EthTrcvConfig](#page-77-3)

**Multiplicity** 1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthTrcvIdx **Parent Container** [EthTrcvConfig](#page-77-3)

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

**Enabled** d

BurstCount.

4

<span id="page-82-0"></span>**[ECUC\_EthTrcv\_00044] Definition of EcucEnumerationParamDef EthTrcvMac**

<span id="page-82-2"></span>–

–

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Link time** – **Post-build time** –

withAuto = true

**Scope / Dependency** scope: ECU

**Parameter Name** EthTrcvMacLayerSpeed

**Type** EcucEnumerationParamDef

**Description** Defines the baud rate of the MAC layer.

ETH\_MAC\_LAYER\_ SPEED\_100M

ETH\_MAC\_LAYER\_ SPEED\_2500M

ETH\_MAC\_LAYER\_SPEED\_10G – ETH\_MAC\_LAYER\_SPEED\_10M – ETH\_MAC\_LAYER\_SPEED\_1G –

ETH\_MAC\_LAYER\_SPEED\_5G –

**Post-build time** –

**Post-build time** –

<span id="page-82-1"></span>**[ECUC\_EthTrcv\_00043] Definition of EcucEnumerationParamDef EthTrcvMac**

<span id="page-82-3"></span>5

83 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Parent Container** [EthTrcvConfig](#page-77-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** EthTrcvMacLayerSubType

**Type** EcucEnumerationParamDef

**Description** Defines the MAC layer subtype of a switch port

**Range** LIGHT –

**Parent Container** [EthTrcvConfig](#page-77-3)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**LayerSubType** d

c

**LayerSpeed** d

**Range**

c

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-83-1"></span>MAC layer interface (data) bandwith class 1Gbit/ s (e.g. GMII, RGMII, SGMII, RvGMII, USGMII)

10-100Mbit/s (e.g. RMII, RvMII, SMII, MII)

MAC layer interface (data) bandwith class

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

TRCV\_MAC\_LAYER\_TYPE\_XMII MAC layer interface (data) bandwith class

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

84 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

10Gbit/s

REDUCED – REVERSED – SERIAL – STANDARD – UNIVERSAL\_SERIAL –

**Post-build time** –

**Post-build time** –

<span id="page-83-0"></span>**[ECUC\_EthTrcv\_00035] Definition of EcucEnumerationParamDef EthTrcvMac**

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** EthTrcvMacLayerType **Parent Container** [EthTrcvConfig](#page-77-3)

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Defines the MAC layer type of the ethernet transceiver.

XGMII

XXGMII

TRCV\_MAC\_LAYER\_TYPE\_

TRCV\_MAC\_LAYER\_TYPE\_

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**LayerType** d

**Range**

c

<span id="page-84-1"></span>**[ECUC\_EthTrcv\_00056] Definition of EcucIntegerParamDef EthTrcvPhysLayer**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter is only relevant in case that EthTrcvEnablePLCA is set to true. If the value is set to 0, the transceiver is configured as head-node. Note: Within a

PLCA cluster the head-node ID shall be unique. A head-node schedules the transmission cycles and the node ID at the client level defines the transmission order.

**Description** Configuration parameter for the transceiver node ID when the PLCA mode for

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-84-3"></span>**[ECUC\_EthTrcv\_00059] Definition of EcucIntegerParamDef EthTrcvPhysLayer**

**Description** Defines maximum packets allowed to be transmitted within a TO. The maximum burst

**Link time** –

**Post-build time** –

ethernet frame per TO shall be transmitted.

85 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-84-2"></span>count could differ per ECU within a PLCA mixed segment.

**Pre-compile time** X All Variants

dependency: This parameter is only relevant in case that EthTrcvEnablePLCA is set to true. If EthTrcvPhysLayerPlcaMaxBurstCount is set to 0 (default value), only one

<span id="page-84-0"></span>10BASE-T1S is used.

**PlcaLocalNodeId** d

**Parameter Name** EthTrcvPhysLayerPlcaLocalNodeId

**Parameter Name** EthTrcvPhysLayerPlcaMaxBurstCount

**Parent Container** [EthTrcvConfig](#page-77-3)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**PlcaMaxBurstCount** d

**Value Configuration Class**

c

c

**Range** 0 .. 255 **Default value** 255 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvConfig](#page-77-3)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-85-1"></span>**[ECUC\_EthTrcv\_00060] Definition of EcucIntegerParamDef EthTrcvPhysLayer**

**Description** Limits the burst frames in bit time. The maximum burst time could differ per ECU within

**Pre-compile time** X All Variants

dependency: This parameter is only relevant in case that EthTrcvEnablePLCA is set to true. Note: For PLCA burst mode to work properly this time should be set greater than

<span id="page-85-2"></span>relevant for the head-node transceiver (EthTrcvPhysLayerNodeID = 0) in order to know

dependency: This parameter is only relevant in case that EthTrcvEnablePLCA is set to

**Link time** –

**Post-build time** –

<span id="page-85-3"></span>**[ECUC\_EthTrcv\_00058] Definition of EcucIntegerParamDef EthTrcvPhysLayer**

**Description** Defines the number of communication participants on the mixed segment. This value is

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

when the BEACON has to be transmitted.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

86 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-85-0"></span>a PLCA mixed segment.

**PlcaMaxBurstTimer** d

**Value Configuration Class**

**PlcaNodeCount** d

c

c

**Parameter Name** EthTrcvPhysLayerPlcaMaxBurstTimer

one IPG.

**Parameter Name** EthTrcvPhysLayerPlcaNodeCount

**Parent Container** [EthTrcvConfig](#page-77-3)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 .. 255 **Default value** 128 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvConfig](#page-77-3)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 8 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

true.

<span id="page-86-2"></span>**[ECUC\_EthTrcv\_00057] Definition of EcucIntegerParamDef EthTrcvPhysLayer**

**Description** Timer for the transmission in bit time to evaluate if a Transmission Opportunity is yield

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-86-0"></span>**[ECUC\_EthTrcv\_00024] Definition of EcucEnumerationParamDef EthTrcvPhys**

**Description** Specifies the physical layer type of the Ethernet transceiver link.

TRCV\_PHYS\_LAYER\_ TYPE\_10000BASE\_T1

TRCV\_PHYS\_LAYER\_ TYPE\_1000BASE\_T

TRCV\_PHYS\_LAYER\_ TYPE\_1000BASE\_T1

TRCV\_PHYS\_LAYER\_ TYPE\_100BASE\_T1

TRCV\_PHYS\_LAYER\_ TYPE\_100BASE\_TX

TRCV\_PHYS\_LAYER\_ TYPE\_10BASE\_T1S

TRCV\_PHYS\_LAYER\_ TYPE\_2500BASE\_T1

TRCV\_PHYS\_LAYER\_ TYPE\_5000BASE\_T1

5

87 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

true. This parameter shall be set identical within a PLCA cluster.

dependency: This parameter is only relevant in case that EthTrcvEnablePLCA is set to

<span id="page-86-3"></span>physical layer interface 10GBASE-T1 (10Gbit/s,

physical layer interface 1000BASE-T (1Gbit/s, 4

physical layer interface 1000BASE-T1 (1Gbit/s, 1

physical layer interface 100BASE-T1 (100Mbit/s,

physical layer interface 100BASE-TX (100Mbit/s, 2 pairs). Used for consumer electronic.

Physical layer interface 10BASE-T1S (10Mbit/s,

physical layer interface 2.5GBASE-T1 (2.5Gbit/s,

physical layer interface 5GBASE-T1 (5Gbit/s,

pairs). Used for consumer electronic.

1pair). Used for automotive.

pair). Used for automotive.

1 pair). Used for automotive.

1 pair). Used for automotive.

1pair). Used for automotive.

1pair). Used for automotive.

**PlcaTransmitOpportunityTimer** d

**Parent Container** [EthTrcvConfig](#page-77-3)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**LayerType** d

**Range**

**Range** 1 .. 255 **Default value** 32 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthTrcvPhysLayerType

**Type** EcucEnumerationParamDef

**Parent Container** [EthTrcvConfig](#page-77-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true

**Parameter Name** EthTrcvPhysLayerPlcaTransmitOpportunityTimer

<span id="page-86-1"></span>or not.

4

<span id="page-87-1"></span>**[ECUC\_EthTrcv\_00063] Definition of EcucFloatParamDef EthTrcvSleepModeEx-**

**Description** Specifies the time delay in seconds to execute a sleep (see OA TC10) for a Ethernet

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-87-0"></span>hardware (PHY), if a pending wake-up was detected while a ETH\_MODE\_DOWN was

dependency: This parameter is only valid and mandatory, if EthTrcvWakeupSleepOn

of the communication channel was triggered by the upper layer (ETH\_MODE\_DOWN) and a SleepFail.Indication was signaled. Thus, the Ethernet hardware (PHY) of the

connected communication partner did not accept the Sleep.Request.

The value shall be an integral multiple of EthTrcvMainFunctionPeriod.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-87-3"></span>**[ECUC\_EthTrcv\_00072] Definition of EcucIntegerParamDef EthTrcvSleepRe-**

**Description** Specifies the repetitions to trigger a Sleep.Request (according to OA TC10) if a release

<span id="page-87-2"></span>5

88 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

DatalineEnabled is set to TRUE.

**Parameter Name** EthTrcvSleepRequestNumberOfRepetitions

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvConfig](#page-77-3)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**questNumberOfRepetitions** d

**Parent Container** [EthTrcvConfig](#page-77-3)

**Parameter Name** EthTrcvSleepModeExecutionDelay

requested.

**Multiplicity Configuration Class**

**Value Configuration Class**

**ecutionDelay** d

c

4

**Pre-compile time** X All Variants

dependency: This parameter is only valid, if EthTrcvWakeupSleepOnDatalineEnabled

**Link time** –

**Post-build time** –

<span id="page-88-2"></span>**[ECUC\_EthTrcv\_00073] Definition of EcucFloatParamDef EthTrcvSleepRequest**

**Description** Specifies the repetition period in seconds of repetitions for a Sleep Request (according

The value shall be a integral multiple of EthTrcvMainFunctionPeriod.

dependency: This parameter is only valid, if EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE and EthTrcvSleepRequestNumberOfRepetitions is set greater than 0.

<span id="page-88-3"></span>enabled (EthTrcvConnNeg=TRCV\_CONN\_NEG\_AUTO) this is the maximum speed

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-88-0"></span>**[ECUC\_EthTrcv\_00022] Definition of EcucEnumerationParamDef EthTrcvSpeed**

**Description** Specifies the speed of the Ethernet transceiver link in [MBit/s]. If AutoNegotiation is

5

89 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

advertised for Auto-Negotiation.

is set to TRUE.

**Parameter Name** EthTrcvSleepRequestRepetitionPeriod

<span id="page-88-1"></span>to OA TC10).

**Multiplicity** 1

**Value Configuration Class**

**RepetitionPeriod** d

c

c

d

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvConfig](#page-77-3)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthTrcvSpeed **Parent Container** [EthTrcvConfig](#page-77-3)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Type** EcucIntegerParamDef

4 TRCV\_SPEED\_10 10 MBit/s TRCV\_SPEED\_100 100 MBit/s TRCV\_SPEED\_1000 1000 MBit/s TRCV\_SPEED\_10000 10000 MBit/s TRCV\_SPEED\_2500 2500 MBit/s

TRCV\_SPEED\_5000 5000 MBit/s

<span id="page-89-1"></span>**[ECUC\_EthTrcv\_00028] Definition of EcucFunctionNameDef EthTrcvWakeUp**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-89-0"></span>dependency: EthTrcvConnNeg=TRCV\_CONN\_NEG\_AUTO

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** – **Scope / Dependency** dependency: Only valid if EthTrcvWakeUpSupport is not ETHTRCV\_WAKEUP\_NOT\_

90 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

SUPPORTED.

**Range**

c

c

**Callout** d

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthTrcvWakeUpCallout

**Type** EcucFunctionNameDef

**Description** Configuration of the call-out name.

**Parent Container** [EthTrcvConfig](#page-77-3)

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

<span id="page-90-1"></span>**[ECUC\_EthTrcv\_00067] Definition of EcucBooleanParamDef EthTrcvWakeupFor-**

**Description** Specifies if remote wake up forwarding is enabled (TRUE) or disabled (FALSE) for OA

**Pre-compile time** X All Variants

is set to TRUE and if EthTrcvWakeupLocalEnabled is set to TRUE.

If the parameter is set to TRUE, the Ethernet hardware (PHY) activate a local wake up (e.g. via I/O pin), if a remote wake-up on data line (e.g. 100Base-T1) was received

dependency: This parameter is only valid, if EthTrcvWakeupSleepOnDatalineEnabled

<span id="page-90-2"></span>If the parameter is set to TRUE, the Ethernet hardware (PHY) transmit a wake-up (WUP or WUR on the data line (e.g. 100Base-T1), when a local wake-up occurred (e.g.

dependency: This parameter is only valid, if EthTrcvWakeupSleepOnDatalineEnabled

via I/O pin), which was triggered by neighboring Ethernet hardware (PHY).

**Pre-compile time** X All Variants

is set to TRUE and if EthTrcvWakeupRemoteEnabled set to TRUE.

<span id="page-90-0"></span>TC10 compliant Ethernet Transceiver.

**Link time** –

**Post-build time** –

<span id="page-90-3"></span>**[ECUC\_EthTrcv\_00068] Definition of EcucBooleanParamDef EthTrcvWakeupFor-**

**Description** Specifies if local wake up forwarding is enabled (TRUE) or disabled (FALSE) for OA TC10 compliant Ethernet Transceiver.

**Link time** –

**Post-build time** –

91 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

(either WUP or WUR).

**wardLocalEnabled** d

**Parameter Name** EthTrcvWakeupForwardLocalEnabled

**Parameter Name** EthTrcvWakeupForwardRemoteEnabled

**Parent Container** [EthTrcvConfig](#page-77-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvConfig](#page-77-3)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**wardRemoteEnabled** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

<span id="page-91-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-91-1"></span>**[ECUC\_EthTrcv\_00069] Definition of EcucFloatParamDef EthTrcvWakeupLocal**

**Description** Defines the time in seconds when a local wake-up (e.g. via I/O pin) triggered by a neighboring PHY is evalutated as a valid wake-up.

**Post-build time** –

**Post-build time** –

<span id="page-91-3"></span>**[ECUC\_EthTrcv\_00070] Definition of EcucFloatParamDef EthTrcvWakeupLocal**

**Description** Defines the duration time in seconds how long a local wake-up should be present on

**Post-build time** –

**Post-build time** –

5

92 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

is set to TRUE.

**Parameter Name** EthTrcvWakeupLocalDurationTime

a wake-up.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: This parameter is only valid, if EthTrcvWakeupSleepOnDatalineEnabled

<span id="page-91-2"></span>the local wake-up connection (e.g. via I/O pin) to indicate the neighboring PHYs about

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**DetectionTime** d

**Parameter Name** EthTrcvWakeupLocalDetectionTime

**Parent Container** [EthTrcvConfig](#page-77-3)

**Range** [1E-5 .. 0.1]

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvConfig](#page-77-3)

**Type** EcucFloatParamDef

**Range** [4E-5 .. 0.1]

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**DurationTime** d

c

dependency: This parameter is only valid, if EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE. This parameter has to be configured, if EthTrcvWakeupForwardLocal

<span id="page-92-0"></span>If the parameter is set to TRUE, the Ethernet hardware (PHY) is able to detect and

dependency: This parameter is only valid, if EthTrcvWakeupSleepOnDatalineEnabled

<span id="page-92-2"></span>If the parameter is set to TRUE, the Ethernet hardware (PHY) wake up when receiving a remote wake-up (e.g. via 100Base-T1 data line) triggered by the connected

react on a wake-up received by a neighboring PHY (e.g. via I/O pin).

**Pre-compile time** X All Variants

4

<span id="page-92-1"></span>**[ECUC\_EthTrcv\_00065] Definition of EcucBooleanParamDef EthTrcvWakeupLo-**

**Description** Specifies if local wake-up is enabled (TRUE) or disabled (FALSE) for OA TC10 compliant Ethernet hardware (PHY).

**Link time** –

**Post-build time** –

<span id="page-92-3"></span>**[ECUC\_EthTrcv\_00066] Definition of EcucBooleanParamDef EthTrcvWakeupRe-**

**Description** Specifies if remote wake-up is enabled (TRUE) or disabled (FALSE) for OA TC10 compliant Ethernet hardware (PHY).

**Link time** –

**Post-build time** –

5

93 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Pre-compile time** X All Variants

communication partner.

is set to TRUE.

Enabled is set to TRUE

**Scope / Dependency** scope: local

**Parameter Name** EthTrcvWakeupLocalEnabled

**Type** EcucBooleanParamDef

**Parameter Name** EthTrcvWakeupRemoteEnabled

**Parent Container** [EthTrcvConfig](#page-77-3)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvConfig](#page-77-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

**moteEnabled** d

c

c

**calEnabled** d

dependency: This parameter is only valid, if EthTrcvWakeupSleepOnDatalineEnabled

active communication request (ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST)

dependency: This parameter is only valid, if EthTrcvWakeupSleepOnDatalineEnabled

<span id="page-93-2"></span>communication request (ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST) was

The value shall be an integral multiple of EthTrcvMainFunctionPeriod.

**Pre-compile time** X All Variants

<span id="page-93-0"></span>4

<span id="page-93-1"></span>**[ECUC\_EthTrcv\_00075] Definition of EcucIntegerParamDef EthTrcvWakeupRe-**

**Description** Specifies the repetitions to trigger a wake-up request (according to OA TC10), if an

**Pre-compile time** X All Variants

was triggered by the upperlayer.

**Link time** –

**Post-build time** –

<span id="page-93-3"></span>**[ECUC\_EthTrcv\_00062] Definition of EcucFloatParamDef EthTrcvWakeUpRe-**

**Description** Specifies the repetition period in seconds of a wake-up request, if an active

**Link time** –

**Post-build time** –

5

94 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Value Configuration Class Pre-compile time** X All Variants

triggered by the upperlayer.

is set to TRUE.

**Parameter Name** EthTrcvWakeUpRequestRepetitionPeriod

is set to TRUE.

**Parameter Name** EthTrcvWakeupRequestNumberOfRepetitions

**Scope / Dependency** scope: local

**questNumberOfRepetitions** d

**Multiplicity** 1

**Value Configuration Class**

**questRepetitionPeriod** d

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvConfig](#page-77-3)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Parent Container** [EthTrcvConfig](#page-77-3)

**Type** EcucIntegerParamDef

c

c

dependency: This parameter is only valid, if EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE and EthTrcvSleepRequestNumberOfRepetitions is set greater than 0.

<span id="page-94-0"></span>Ethernet hardware (PHY) and if the functionality (wake-up and sleep on dataline) is

If the parameter is configured, wake-up and sleep on data line is supported according

If the parameter is set to TRUE, the wake-up and sleep on data line functionality according to OA TC10 is enabled. If the parameter is set to FALSE, the wake-up and

Note: Disabling of the wake-up and sleep functionality is used if Ethernet hardware (PHY) parts are connected, where one PHY do not support the OA TC10 wake-up and sleep on dataline functionality. This may needed for legacy scenarios, where ECUs are taken over from previous car lines and no OA TC10 Ethernet hardware (PHY) were

sleep on data line functionality according to OA TC10 is disabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

95 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

4

<span id="page-94-1"></span>**[ECUC\_EthTrcv\_00064] Definition of EcucBooleanParamDef EthTrcvWakeup**

**Description** Specifies if wake-up on data line according to OA TC10 is supported by the used

to OA TC10 by the used Ethernet hardware (PHY).

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

**SleepOnDatalineEnabled** d

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Type** EcucBooleanParamDef

**Parent Container** [EthTrcvConfig](#page-77-3)

**Parameter Name** EthTrcvWakeupSleepOnDatalineEnabled

enabled.

used.

c

<span id="page-95-1"></span>**[ECUC\_EthTrcv\_00051] Definition of EcucReferenceDef EthTrcvConfigEcucPar-**

**Description** Maps the Ethernet transceiver configuration to zero or one ECUC partitions. The

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-95-2"></span>**Post-build time** –

**Description** Reference to the IcuChannel to enable/disable the interrupts for wakeups.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

96 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-95-3"></span>**[ECUC\_EthTrcv\_00026] Definition of EcucReferenceDef EthTrcvIcuChannelRef** d

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

transceiver driver is mapped to.

<span id="page-95-0"></span>ECUC partition referenced is a subset of the ECUC partitions where the Ethernet

**titionRef** d

**Parameter Name** EthTrcvConfigEcucPartitionRef

**Type** Reference to EcucPartition

**Parent Container** [EthTrcvConfig](#page-77-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** EthTrcvIcuChannelRef **Parent Container** [EthTrcvConfig](#page-77-3)

**Type** Symbolic name reference to IcuChannel

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

ETHTRCV\_E\_ACCESS: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+destination

ETHTRCV\_DUPLEX\_MODE\_HALF: EcucEnumerationLiteralDef

ETHTRCV\_DUPLEX\_MODE\_FULL: EcucEnumerationLiteralDef

TRCV\_PHYS\_LAYER\_TYPE\_1000BASE\_T1: EcucEnumerationLiteralDef

TRCV\_PHYS\_LAYER\_TYPE\_10BASE\_T1S: EcucEnumerationLiteralDef

TRCV\_PHYS\_LAYER\_TYPE\_2500BASE\_T1: EcucEnumerationLiteralDef

TRCV\_PHYS\_LAYER\_TYPE\_5000BASE\_T1: EcucEnumerationLiteralDef TRCV\_PHYS\_LAYER\_TYPE\_10000BASE\_T1: EcucEnumerationLiteralDef

TRCV\_PHYS\_LAYER\_TYPE\_100BASE\_T1: EcucEnumerationLiteralDef

TRCV\_PHYS\_LAYER\_TYPE\_1000BASE\_T: EcucEnumerationLiteralDef

TRCV\_PHYS\_LAYER\_TYPE\_100BASE\_TX: EcucEnumerationLiteralDef

TRCV\_CONN\_NEG\_MASTER: EcucEnumerationLiteralDef

TRCV\_CONN\_NEG\_NONE: EcucEnumerationLiteralDef

TRCV\_MAC\_LAYER\_TYPE\_XXGMII: EcucEnumerationLiteralDef

TRCV\_MAC\_LAYER\_TYPE\_XGMII: EcucEnumerationLiteralDef

TRCV\_MAC\_LAYER\_TYPE\_XMII: EcucEnumerationLiteralDef

TRCV\_CONN\_NEG\_SLAVE: EcucEnumerationLiteralDef

TRCV\_CONN\_NEG\_AUTO: EcucEnumerationLiteralDef

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

EthTrcvConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthTrcvIdx: EcucIntegerParamDef

EthTrcvDemEventParameterRefs: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

EthTrcvMgmtInterface: EcucChoiceContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

EthTrcvDuplexMode: EcucEnumerationParamDef

EthTrcvPhysLayerType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+subContainer

+subContainer

+parameter

+parameter

EthTrcvConnNeg: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

EthTrcvMacLayerType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+literal

+literal

+literal

+literal

**Figure 10.1: EthTrcvConfig (1/2)**

97 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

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

+literal

+reference

min = 0 max = 255 withAuto = true symbolicNameValue = true

IcuChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 (from ICU)

STANDARD: EcucEnumerationLiteralDef

REDUCED: EcucEnumerationLiteralDef

REVERSED: EcucEnumerationLiteralDef

SERIAL: EcucEnumerationLiteralDef

UNIVERSAL\_SERIAL: EcucEnumerationLiteralDef

LIGHT: EcucEnumerationLiteralDef

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EcucPartition)

> min = 1 max = 255 defaultValue = 32 lowerMultiplicity = 0 upperMultiplicity = 1

> > min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

ETH\_MAC\_LAYER\_SPEED\_10M: EcucEnumerationLiteralDef

ETH\_MAC\_LAYER\_SPEED\_100M: EcucEnumerationLiteralDef

ETH\_MAC\_LAYER\_SPEED\_1G: EcucEnumerationLiteralDef

ETH\_MAC\_LAYER\_SPEED\_5G: EcucEnumerationLiteralDef

ETH\_MAC\_LAYER\_SPEED\_2500M: EcucEnumerationLiteralDef

ETH\_MAC\_LAYER\_SPEED\_10G: EcucEnumerationLiteralDef

EthTrcvPhysLayerPlcaTransmitOpportunityTimer: EcucIntegerParamDef

> EthTrcvPhysLayerPlcaMaxBurstCount: EcucIntegerParamDef

EthTrcvWakeupMap: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 7

+destination

+literal

+literal

+literal

+literal

+literal

+literal

EthTrcvConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthTrcvIcuChannelRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+subContainer

EthTrcvWakeUpCallout: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+reference

EthTrcvMacLayerSubType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTrcvMacLayerSpeed: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTrcvConfigEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> min = 0 max = 255 defaultValue = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 defaultValue = 8 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+reference

+parameter

+parameter

+parameter

EthTrcvPhysLayerPlcaLocalNodeId: EcucIntegerParamDef

+destination

+literal

+literal

+literal

+literal

+literal

+literal

EthTrcvPhysLayerPlcaNodeCount: EcucIntegerParamDef

**Figure 10.2: EthTrcvConfig (2/2)**

98 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-98-4"></span>**[SWS\_EthTrcv\_00157]** dThe ECUC partitions referenced by EthTrcvConfigEcucPartitionRef shall be a subset of the ECUC partitions referenced by EthTrcvEcucPartition-

<span id="page-98-5"></span>**[SWS\_EthTrcv\_00158]** dEthTrcvConfig, EthCtrlConfig and EthSwtConfig (if existent in configuration) of one communication channel shall all reference the same ECUC

<span id="page-98-6"></span>**[SWS\_EthTrcv\_CONSTR\_00001]** dIf EthTrcvEcucPartitionRef references one or more ECUC partitions, EthTrcvConfigEcucPartitionRef shall have a multiplicity of one and

**[ECUC\_EthTrcv\_00017] Definition of EcucParamConfContainerDef EthTrcvDem**

**Description** Container for the references to DemEventParameter elements which shall be invoked

<span id="page-98-3"></span>**[ECUC\_EthTrcv\_00018] Definition of EcucReferenceDef ETHTRCV\_E\_ACCESS** d

<span id="page-98-2"></span>5

99 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Description** Reference to the DemEventParameter which shall be issued when the error "Transceiver access failed" has occurred.

vendor-specific error references.

[ETHTRCV\\_E\\_ACCESS](#page-98-2) 0..1 [\[ECUC\\_EthTrcv\\_00018\]](#page-98-3)

**Parameter Name Multiplicity ECUC ID**

<span id="page-98-1"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

reference one of these ECUC partitions as well.c

**Container Name** EthTrcvDemEventParameterRefs

<span id="page-98-0"></span>**10.2.4 EthTrcvDemEventParameterRefs**

**Parent Container** [EthTrcvConfig](#page-77-3)

**Parameter Name** ETHTRCV\_E\_ACCESS

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true

**Parent Container** [EthTrcvDemEventParameterRefs](#page-98-1)

**Type** Symbolic name reference to DemEventParameter

**EventParameterRefs** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

Ref.c

partition.c

4

**[ECUC\_EthTrcv\_00036] Definition of EcucChoiceContainerDef EthTrcvMgmtIn-**

**Pre-compile time** X All Variants

**Description** The choice container allow to configure either the EthTrcv is accessed by a MII

**Link time** –

**Post-build time** –

[EthTrcvMiiInterface](#page-100-2) 0..1 This container includes the MII interface configuration between

[EthTrcvSwitchInterface](#page-101-1) 0..1 This container includes the Switch interface configuration

100 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

ethernet transceiver.

an Ethernet Controller and the Ethernet Transceiver. If this container is configured the EthTrcv shall call Eth\_WriteMii / Eth\_ ReadMii API to access the hardware ethernet tranceiver. Note: In case of external MACPHY use this parameter may be enabled.

between an Ethernet Switch and an Ethernet Transceiver. If this container is configured the EthTrcv shall call EthSwt\_WriteTrcv Register / EthSwt\_WriteTrcvRegister API to access the hardware

<span id="page-99-1"></span>interface or Switch interface.

**Container Name Multiplicity Scope / Dependency**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-99-0"></span>**10.2.5 EthTrcvMgmtInterface**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**No Included Parameters**

**Container Choices**

c

**Choice Container Name** EthTrcvMgmtInterface **Parent Container** [EthTrcvConfig](#page-77-3)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**terface** d

**[ECUC\_EthTrcv\_00037] Definition of EcucParamConfContainerDef EthTrcvMiiIn-**

**Description** This container includes the MII interface configuration between an Ethernet Controller

**Link time** –

**Post-build time** –

[EthTrcvCtrlIdx](#page-100-3) 1 [\[ECUC\\_EthTrcv\\_00014\]](#page-100-1) [EthTrcvMiiIdx](#page-101-2) 1 [\[ECUC\\_EthTrcv\\_00038\]](#page-101-3)

<span id="page-100-1"></span>**[ECUC\_EthTrcv\_00014] Definition of EcucIntegerParamDef EthTrcvCtrlIdx** d

<span id="page-100-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

101 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Parameter Name Multiplicity ECUC ID**

**Description** Specifies the controller used for MII access to the transceiver

of external MACPHY use this parameter may be enabled.

**Pre-compile time** X All Variants

<span id="page-100-2"></span>and the Ethernet Transceiver. If this container is configured the EthTrcv shall call Eth\_ WriteMii / Eth\_ReadMii API to access the hardware ethernet tranceiver. Note: In case

<span id="page-100-0"></span>**10.2.5.1 EthTrcvMiiInterface**

**Post-Build Variant Multiplicity** false

**Parameter Name** EthTrcvCtrlIdx **Parent Container** [EthTrcvMiiInterface](#page-100-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Container Name** EthTrcvMiiInterface **Parent Container** [EthTrcvMgmtInterface](#page-99-1)

**terface** d

<span id="page-101-3"></span>**[ECUC\_EthTrcv\_00038] Definition of EcucIntegerParamDef EthTrcvMiiIdx** d

**Link time** –

**Post-build time** –

**[ECUC\_EthTrcv\_00040] Definition of EcucParamConfContainerDef EthTrcv**

**Description** This container includes the Switch interface configuration between an Ethernet Switch

**Link time** –

**Post-build time** –

[EthTrcvSwitchPortRef](#page-102-2) 1 [\[ECUC\\_EthTrcv\\_00042\]](#page-102-3) [EthTrcvSwitchRef](#page-102-4) 1 [\[ECUC\\_EthTrcv\\_00041\]](#page-102-5)

102 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Pre-compile time** X All Variants

ethernet transceiver.

**Parameter Name Multiplicity ECUC ID**

<span id="page-101-1"></span>and an Ethernet Transceiver. If this container is configured the EthTrcv shall call Eth Swt\_WriteTrcvRegister / EthSwt\_WriteTrcvRegister API to access the hardware

<span id="page-101-2"></span>**Pre-compile time** X All Variants

**Description** Specifies the transceiver index used for MII access to the transceiver.

**Parameter Name** EthTrcvMiiIdx **Parent Container** [EthTrcvMiiInterface](#page-100-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**SwitchInterface** d

c

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-101-0"></span>**10.2.5.2 EthTrcvSwitchInterface**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** EthTrcvSwitchInterface **Parent Container** [EthTrcvMgmtInterface](#page-99-1)

<span id="page-102-3"></span>**[ECUC\_EthTrcv\_00042] Definition of EcucReferenceDef EthTrcvSwitchPortRef** d

<span id="page-102-2"></span>**Pre-compile time** X All Variants

<span id="page-102-4"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-102-5"></span>**[ECUC\_EthTrcv\_00041] Definition of EcucReferenceDef EthTrcvSwitchRef** d

**Link time** –

**Post-build time** –

dThe EthTrcv shall collect the information of the EthSwt Ports referring to the each EthTrcv instance (e.g. TrcvIdx) during configuration in order to call the EthSwt callbacks of MKA (e.g. EthSwt\_MacSecUpdateSecYNotification, EthSwt\_MacSecAddTxSaNotification, EthSwt\_MacSecAddRxSaNotification and EthSwt\_MacSecGetMacSecStatisticsNotification). The EthSwtPort.EthSwtPortTrcvRef links an EthSwtPort to an EthTrcvIdx in the EthSwt con-

<span id="page-102-1"></span>**[ECUC\_EthTrcv\_00027] Definition of EcucParamConfContainerDef EthTrcv**

103 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Parameter Name** EthTrcvSwitchPortRef **Parent Container** [EthTrcvSwitchInterface](#page-101-1) **Description** Reference to a switch port.

**Type** Symbolic name reference to EthSwtPort

**Description** Reference to a switch configuration container.

**Type** Symbolic name reference to EthSwtConfig

**Multiplicity** 1

**Value Configuration Class**

c

c

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthTrcvSwitchRef **Parent Container** [EthTrcvSwitchInterface](#page-101-1)

**Multiplicity** 1

**Value Configuration Class**

<span id="page-102-6"></span>**[SWS\_EthTrcv\_00208]**

<span id="page-102-0"></span>**10.2.6 EthTrcvWakeupMap**

*Status:* DRAFT

figuration.c

**WakeupMap** d

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** EthTrcvWakeupMap **Parent Container** [EthTrcvConfig](#page-77-3)

**Parameter Name** EthTrcvWakeupReason **Parent Container** [EthTrcvWakeupMap](#page-103-0)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Reason** d

**Range**

c

**Description** Container for the mapping of wake up reasons to wake up sources. At least one

SUPPORTED.

**Parameter Name Multiplicity ECUC ID**

**Description** This parameter defines the transceiver wake up reasons.

[EthTrcvWakeupReason](#page-103-1) 1 [\[ECUC\\_EthTrcv\\_00033\]](#page-103-2) [EthTrcvWakeupSourceRef](#page-104-2) 1 [\[ECUC\\_EthTrcv\\_00029\]](#page-104-3)

<span id="page-103-2"></span>**[ECUC\_EthTrcv\_00033] Definition of EcucEnumerationParamDef EthTrcvWakeup**

<span id="page-103-0"></span>container is needed if EthTrcvWakeUpSupport is not ETHTRCV\_WAKEUP\_NOT\_

ETHTRCV\_WUR\_BUS 0x02: Bus wake up detected. Available if

ETHTRCV\_WUR\_GENERAL 0x01: General wake up detected, no distinct

ETHTRCV\_WUR\_INTERNAL 0x03: Internal wake up detected. Available if

ETHTRCV\_WUR\_POWER\_ON 0x05: Power on wake up detected. Available if

ETHTRCV\_WUR\_SYSERR 0x07: System error wake up detected. Available

ETHTRCV\_WUR\_RESET 0x04: Reset wake up detected. Available if

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

104 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

ETHTRCV\_WUR\_PIN 0x06: Pin wake up detected. Available if

<span id="page-103-1"></span>supported by hardware.

supported by hardware.

supported by hardware.

supported by hardware.

supported by hardware.

if supported by hardware.

reason supported by hardware.

<span id="page-104-3"></span>**[ECUC\_EthTrcv\_00029] Definition of EcucReferenceDef EthTrcvWakeupSource**

<span id="page-104-2"></span>**Pre-compile time** X All Variants

**Link time** –

<span id="page-104-1"></span>**Post-build time** –

<span id="page-104-4"></span>**[ECUC\_EthTrcv\_00001] Definition of EcucParamConfContainerDef EthTrcvGen-**

105 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Description** General configuration of Ethernet Transceiver Driver module

**Parameter Name Multiplicity ECUC ID**

[EthTrcvDevErrorDetect](#page-105-1) 1 [\[ECUC\\_EthTrcv\\_00003\]](#page-105-2) [EthTrcvEnableCableDiagnosticApi](#page-105-3) 1 [\[ECUC\\_EthTrcv\\_00054\]](#page-105-0) [EthTrcvGetBaudRateApi](#page-106-3) 1 [\[ECUC\\_EthTrcv\\_00010\]](#page-106-1) [EthTrcvGetBusWuReasonApi](#page-106-4) 1 [\[ECUC\\_EthTrcv\\_00061\]](#page-106-0) [EthTrcvGetDuplexModeApi](#page-106-5) 1 [\[ECUC\\_EthTrcv\\_00011\]](#page-106-2) [EthTrcvGetLinkStateApi](#page-107-2) 1 [\[ECUC\\_EthTrcv\\_00009\]](#page-107-0) [EthTrcvGetPhyIdentifierApi](#page-107-3) 1 [\[ECUC\\_EthTrcv\\_00046\]](#page-107-1) [EthTrcvGetTransceiverWakeupModeApi](#page-108-0) 0..1 [\[ECUC\\_EthTrcv\\_00031\]](#page-108-1) [EthTrcvIndex](#page-108-2) 1 [\[ECUC\\_EthTrcv\\_00020\]](#page-108-3) [EthTrcvMainFunctionPeriod](#page-108-4) 0..1 [\[ECUC\\_EthTrcv\\_00032\]](#page-108-5) [EthTrcvMaxTrcvsSupported](#page-109-1) 1 [\[ECUC\\_EthTrcv\\_00002\]](#page-109-2) [EthTrcvSetPhyTestModeApi](#page-109-3) 1 [\[ECUC\\_EthTrcv\\_00047\]](#page-109-0) [EthTrcvStartAutoNegotiationApi](#page-110-2) 1 [\[ECUC\\_EthTrcv\\_00008\]](#page-110-0) [EthTrcvVersionInfoApi](#page-110-3) 1 [\[ECUC\\_EthTrcv\\_00004\]](#page-110-1) [EthTrcvVersionInfoApiMacro](#page-111-0) 1 [\[ECUC\\_EthTrcv\\_00005\]](#page-111-1) [EthTrcvWakeUpSupport](#page-111-2) 1 [\[ECUC\\_EthTrcv\\_00030\]](#page-111-3) [EthTrcvEcucPartitionRef](#page-112-0) 0..\* [\[ECUC\\_EthTrcv\\_00050\]](#page-112-1)

**Ref** d

c

**eral** d

**Parameter Name** EthTrcvWakeupSourceRef **Parent Container** [EthTrcvWakeupMap](#page-103-0)

**Multiplicity** 1

**Value Configuration Class**

<span id="page-104-0"></span>**10.2.7 EthTrcvGeneral**

**Configuration Parameters**

**Included Parameters**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** EthTrcvGeneral **Parent Container** [EthTrcv](#page-76-4)

**Description** Configures the wake-up source defined in EcuM.

**Type** Symbolic name reference to EcuMWakeupSource

<span id="page-105-2"></span>**[ECUC\_EthTrcv\_00003] Definition of EcucBooleanParamDef EthTrcvDevErrorDe-**

<span id="page-105-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-105-0"></span>**[ECUC\_EthTrcv\_00054] Definition of EcucBooleanParamDef EthTrcvEnableCable**

**Description** Enable/disable the APIs for cable diagnostic: EthTrcv\_RunCableDiagnostic, EthTrcv\_

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

TYPE\_10BASE\_T1S this parameter shall be set to FALSE.

106 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

dependency: If EthTrcvPhysLayerType is set to TRCV\_PHYS\_LAYER\_

<span id="page-105-3"></span>GetCableDiagnosticsResult

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**No Included Containers**

**Parameter Name** EthTrcvDevErrorDetect **Parent Container** [EthTrcvGeneral](#page-104-1)

**Type** EcucBooleanParamDef

**Parameter Name** EthTrcvEnableCableDiagnosticApi

**Multiplicity** 1

**Value Configuration Class**

**DiagnosticApi** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvGeneral](#page-104-1)

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

c

**tect** d

<span id="page-106-1"></span>**[ECUC\_EthTrcv\_00010] Definition of EcucBooleanParamDef EthTrcvGetBaud**

<span id="page-106-3"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-106-0"></span>**[ECUC\_EthTrcv\_00061] Definition of EcucBooleanParamDef EthTrcvGetBusWu**

**Description** Enables / Disables API to obtain the recent wake-up reason detected by the used

**Link time** –

**Post-build time** –

<span id="page-106-2"></span>**[ECUC\_EthTrcv\_00011] Definition of EcucBooleanParamDef EthTrcvGetDuplex**

**Pre-compile time** X All Variants

<span id="page-106-4"></span>Ethernet hardware (e.g. PHY).

**RateApi** d

c

c

**ModeApi** d

**Parameter Name** EthTrcvGetBaudRateApi

**Type** EcucBooleanParamDef

**Parameter Name** EthTrcvGetBusWuReasonApi

**Type** EcucBooleanParamDef

**Parameter Name** EthTrcvGetDuplexModeApi

**Type** EcucBooleanParamDef

**Description** Enables / Disables EthTrcv\_GetDuplexMode API

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

<span id="page-106-5"></span>5

107 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Parent Container** [EthTrcvGeneral](#page-104-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Parent Container** [EthTrcvGeneral](#page-104-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Description** Enables / Disables EthTrcv\_GetBaudRate API

**Parent Container** [EthTrcvGeneral](#page-104-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**ReasonApi** d

<span id="page-107-2"></span>4

<span id="page-107-0"></span>**[ECUC\_EthTrcv\_00009] Definition of EcucBooleanParamDef EthTrcvGetLink**

**Pre-compile time** X All Variants

**Link time** –

<span id="page-107-3"></span>**Post-build time** –

<span id="page-107-1"></span>**[ECUC\_EthTrcv\_00046] Definition of EcucBooleanParamDef EthTrcvGetPhyIden-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

108 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Post-build time** –

**Scope / Dependency** scope: local

**Parameter Name** EthTrcvGetLinkStateApi

**Type** EcucBooleanParamDef

**Parameter Name** EthTrcvGetPhyIdentifierApi

**Type** EcucBooleanParamDef

**Description** Enables / Disables EthTrcv\_GetPhyIdentifier API.

**Parent Container** [EthTrcvGeneral](#page-104-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Enables / Disables EthTrcv\_GetLinkState API

**Parent Container** [EthTrcvGeneral](#page-104-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

c

**tifierApi** d

**StateApi** d

<span id="page-108-1"></span>**[ECUC\_EthTrcv\_00031] Definition of EcucBooleanParamDef EthTrcvGet**

<span id="page-108-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Only valid if EthTrcvWakeUpSupport is not ETHTRCV\_WAKEUP\_NOT\_

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-108-3"></span>**[ECUC\_EthTrcv\_00020] Definition of EcucIntegerParamDef EthTrcvIndex** d

**Link time** –

**Post-build time** –

**Description** Specifies the period of main function EthTrcv\_MainFunction in seconds.

<span id="page-108-5"></span>**[ECUC\_EthTrcv\_00032] Definition of EcucFloatParamDef EthTrcvMainFunction**

<span id="page-108-4"></span>5

109 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Description** Specifies the InstanceId of this module instance. If only one instance is present it shall

**Pre-compile time** X All Variants

SUPPORTED

<span id="page-108-2"></span>have the Id 0.

**TransceiverWakeupModeApi** d

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Period** d

**Parent Container** [EthTrcvGeneral](#page-104-1)

**Scope / Dependency** scope: local

**Parameter Name** EthTrcvIndex **Parent Container** [EthTrcvGeneral](#page-104-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthTrcvMainFunctionPeriod

**Parent Container** [EthTrcvGeneral](#page-104-1)

**Multiplicity** 0..1

**Type** EcucBooleanParamDef

**Parameter Name** EthTrcvGetTransceiverWakeupModeApi

**Description** Enables / Disables EthTrcv\_GetTransceiverWakeupMode API

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-109-1"></span>**Post-build time** –

<span id="page-109-2"></span>**[ECUC\_EthTrcv\_00002] Definition of EcucIntegerParamDef EthTrcvMaxTrcvs**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-109-0"></span>**[ECUC\_EthTrcv\_00047] Definition of EcucBooleanParamDef EthTrcvSetPhyTest**

**Type** EcucFloatParamDef

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthTrcvMaxTrcvsSupported

**Parent Container** [EthTrcvGeneral](#page-104-1)

**Type** EcucIntegerParamDef

**Description** – **Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthTrcvSetPhyTestModeApi

**Type** EcucBooleanParamDef

**Description** Enables / Disables EthTrcv\_SetPhyTestMode API.

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Link time** –

<span id="page-109-3"></span>5

110 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Parent Container** [EthTrcvGeneral](#page-104-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**ModeApi** d

**Supported** d

4

<span id="page-110-0"></span>**[ECUC\_EthTrcv\_00008] Definition of EcucBooleanParamDef EthTrcvStartAuto**

<span id="page-110-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-110-1"></span>**[ECUC\_EthTrcv\_00004] Definition of EcucBooleanParamDef EthTrcvVersionInfo**

<span id="page-110-3"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

111 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Pre-compile time** X All Variants

**Post-build time** –

**Link time** –

**Post-build time** –

**Value Configuration Class**

**NegotiationApi** d

c

c

c

**Api** d

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvGeneral](#page-104-1)

**Scope / Dependency** scope: local

**Parameter Name** EthTrcvVersionInfoApi **Parent Container** [EthTrcvGeneral](#page-104-1)

**Type** EcucBooleanParamDef

**Description** Enables / Disables version info API

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** EthTrcvStartAutoNegotiationApi

**Description** Enables / Disables EthTrcv\_StartAutoNegotiation API

<span id="page-111-1"></span>**[ECUC\_EthTrcv\_00005] Definition of EcucBooleanParamDef EthTrcvVersionInfo**

<span id="page-111-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-111-3"></span>**[ECUC\_EthTrcv\_00030] Definition of EcucEnumerationParamDef EthTrcvWake**

**Description** Configures how to detect a signaled wake-up by hardware: polling, asychronous check

WAKEUP\_NOT\_SUPPORTED.

ETHTRCV\_WAKEUP\_BY\_ ASYNCHRONOUS\_CHECK

ETHTRCV\_WAKEUP\_BY\_

ETHTRCV\_WAKEUP\_BY\_

ETHTRCV\_WAKEUP\_NOT\_

**Link time** –

**Post-build time** –

112 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Pre-compile time** X All Variants

INTERRUPT

SUPPORTED

POLLING

<span id="page-111-2"></span>via signal, interrupt or to not used/not supported. In case detection of a wake-up is not support (e.g. wake-up detection not needed or Ethernet hardware does not support wake-up detection), the BSWMD pre-configuration shall be set to ETHTRCV\_

Ethernet switch.

Wake-up detection is done within the main function. Polling of the Ethernet hardware is only done, if a wake-up was signaled. Otherwise the

Wake-up detection is signaled by interrupt

Ethernet hardware is not checked for wake-up.Used e.g. if Ethernet hardware is OA TC10 compliant and the ECU maintain an

Wake-up detection is done by polling continuouslly within the main function

Wake up is not supported

**ApiMacro** d

c

**UpSupport** d

**Range**

c

**Parameter Name** EthTrcvVersionInfoApiMacro

**Type** EcucBooleanParamDef

**Parameter Name** EthTrcvWakeUpSupport

**Type** EcucEnumerationParamDef

**Parent Container** [EthTrcvGeneral](#page-104-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Description** Enables / Disables version info API macro implementation

**Parent Container** [EthTrcvGeneral](#page-104-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-112-1"></span>**[ECUC\_EthTrcv\_00050] Definition of EcucReferenceDef EthTrcvEcucPartitionRef**

**Description** Maps the Ethernet transceiver driver to zero or multiple ECUC partitions to make the modules API available in this partition.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

113 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-112-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

d

c

**Parameter Name** EthTrcvEcucPartitionRef **Parent Container** [EthTrcvGeneral](#page-104-1)

**Type** Reference to EcucPartition

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

EthTrcvMaxTrcvsSupported: EcucIntegerParamDef defaultValue = 1 max = 255 min = 0

EthTrcvVersionInfoApiMacro: EcucBooleanParamDef defaultValue = false EthTrcvStartAutoNegotiationApi: EcucBooleanParamDef

EthTrcvDevErrorDetect: EcucBooleanParamDef defaultValue = false

EthTrcvGetDuplexModeApi: EcucBooleanParamDef

EthTrcvGetBaudRateApi: EcucBooleanParamDef

EthTrcvVersionInfoApi: EcucBooleanParamDef defaultValue = false

EthTrcvGetLinkStateApi: EcucBooleanParamDef

> min = 0 max = 255

+parameter

+parameter

+parameter

**Figure 10.3: EthTrcvGeneral (1/2)**

114 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

EthTrcvIndex: EcucIntegerParamDef

EthTrcvGetTransceiverWakeupModeApi: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 EthTrcvMainFunctionPeriod: EcucFloatParamDef min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

EthTrcv: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

EthTrcvGeneral: EcucParamConfContainerDef

+container

ETHTRCV\_WAKEUP\_BY\_POLLING: EcucEnumerationLiteralDef

ETHTRCV\_WAKEUP\_BY\_INTERRUPT: EcucEnumerationLiteralDef

ETHTRCV\_WAKEUP\_NOT\_SUPPORTED: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+destination

ETHTRCV\_WAKEUP\_BY\_ASYNCHRONOUS\_CHECK: EcucEnumerationLiteralDef

> EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EcucPartition)

EthTrcvGeneral: EcucParamConfContainerDef

EthTrcvWakeUpSupport: EcucEnumerationParamDef

> EthTrcvGetPhyIdentifierApi: EcucBooleanParamDef

EthTrcvEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

> EthTrcvSetPhyTestModeApi: EcucBooleanParamDef

+parameter

+parameter

For details refer to the *chapter 10.3, "Published Information"* in [\[4\]](#page-12-7).

<span id="page-114-0"></span>**10.3 Published Information**

+parameter

+parameter

+reference

+parameter

EthTrcvEnableCableDiagnosticApi: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.4: EthTrcvGeneral (2/2)**

115 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

EthTrcvGetBusWuReasonApi: EcucBooleanParamDef defaultValue = false

<span id="page-115-0"></span>**A Not applicable requirements**

116 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

No items.

<span id="page-116-0"></span>**B Change history of AUTOSAR traceable items**

**AUTOSAR Release R24-11**

<span id="page-116-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-116-3"></span>**B.1.2 Changed Specification Items in R24-11**

**Number Heading**

[\[ECUC\\_EthTrcv\\_-](#page-104-4)

[\[ECUC\\_EthTrcv\\_-](#page-77-4)

[\[ECUC\\_EthTrcv\\_-](#page-88-0)

[\[ECUC\\_EthTrcv\\_-](#page-86-0)

[\[ECUC\\_EthTrcv\\_-](#page-82-0)

[\[ECUC\\_EthTrcv\\_-](#page-112-1)

[\[ECUC\\_EthTrcv\\_-](#page-80-1)

[\[SWS\\_EthTrcv\\_-](#page-24-5)

[\[SWS\\_EthTrcv\\_-](#page-72-1)

[\[SWS\\_EthTrcv\\_-](#page-73-1)

[\[SWS\\_EthTrcv\\_-](#page-102-6)

[\[SWS\\_EthTrcv\\_-](#page-57-1)

[\[SWS\\_EthTrcv\\_-](#page-58-2)

[\[SWS\\_EthTrcv\\_-](#page-58-3)

[\[SWS\\_EthTrcv\\_-](#page-60-1)

[00001\]](#page-104-4)

[00012\]](#page-77-4)

[00022\]](#page-88-0)

[00024\]](#page-86-0)

[00044\]](#page-82-0)

[00050\]](#page-112-1)

[00055\]](#page-80-1)

[00027\]](#page-24-5)

[00086\]](#page-72-1)

[00144\]](#page-73-1)

[00208\]](#page-102-6)

[91026\]](#page-57-1)

[91027\]](#page-58-2)

[91028\]](#page-58-3)

[91029\]](#page-60-1)

none

<span id="page-116-1"></span>**B.1 Traceable item history of this document according to**

Definition of EcucParamConfContainerDef EthTrcvGeneral

Definition of EcucParamConfContainerDef EthTrcvConfig

Definition of EcucEnumerationParamDef EthTrcvSpeed

Definition of EcucReferenceDef EthTrcvEcucPartitionRef

Definition of EcucBooleanParamDef EthTrcvEnablePLCA

Definition of optional interfaces requested by module EthTrcv

Definition of configurable interface <EthTrcvWakeUpCallout>

Definition of API function EthTrcv\_MacSecUpdateSecY

Definition of API function EthTrcv\_MacSecInitRxSc

Definition of API function EthTrcv\_MacSecResetRxSc

Definition of API function EthTrcv\_MacSecUpdateTxSa

5

117 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Definition of imported datatypes of module EthTrcv

Definition of EcucEnumerationParamDef EthTrcvPhysLayerType

Definition of EcucEnumerationParamDef EthTrcvMacLayerSpeed

4

Definition of API function EthTrcv\_MacSecAddTxSa

Definition of API function EthTrcv\_MacSecDeleteTxSa

Definition of API function EthTrcv\_MacSecAddRxSa

Definition of API function EthTrcv\_MacSecUpdateRxSa

Definition of API function EthTrcv\_MacSecDeleteRxSa

Definition of API function EthTrcv\_MacSecGetTxSaNextPn

Definition of API function EthTrcv\_MacSecGetMacSecStatistics

Definition of API function EthTrcv\_MacSecSetControlledPortEnabled

Definition of API function EthTrcv\_SwitchMacSecGetMacSecStatistics

Definition of API function EthTrcv\_EthSwitchMacSecUpdateSecY

Definition of API function EthTrcv\_EthSwitchMacSecAddTxSa

Definition of API function EthTrcv\_SwitchMacSecAddRxSa

**Table B.1: Changed Specification Items in R24-11**

**Table B.2: Deleted Specification Items in R24-11**

118 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

00108] Definition of callback function EthTrcv\_ReadMiiIndication

00109] Definition of callback function EthTrcv\_WriteMiiIndication

**Number Heading**

[\[SWS\\_EthTrcv\\_-](#page-59-1)

[\[SWS\\_EthTrcv\\_-](#page-61-2)

[\[SWS\\_EthTrcv\\_-](#page-61-3)

[\[SWS\\_EthTrcv\\_-](#page-62-1)

[\[SWS\\_EthTrcv\\_-](#page-63-1)

[\[SWS\\_EthTrcv\\_-](#page-64-2)

[\[SWS\\_EthTrcv\\_-](#page-64-3)

[\[SWS\\_EthTrcv\\_-](#page-65-1)

[\[SWS\\_EthTrcv\\_-](#page-66-1)

[\[SWS\\_EthTrcv\\_-](#page-67-1)

[\[SWS\\_EthTrcv\\_-](#page-68-1)

[\[SWS\\_EthTrcv\\_-](#page-69-3)

[SWS\_EthTrcv\_-

[SWS\_EthTrcv\_-

[SWS\_EthTrcv\_-

00156]

none

<span id="page-117-0"></span>**B.1.3 Deleted Specification Items in R24-11**

**Number Heading**

<span id="page-117-1"></span>**B.1.4 Added Constraints in R24-11**

[91030\]](#page-59-1)

[91031\]](#page-61-2)

[91032\]](#page-61-3)

[91033\]](#page-62-1)

[91034\]](#page-63-1)

[91035\]](#page-64-2)

[91036\]](#page-64-3)

[91037\]](#page-65-1)

[91038\]](#page-66-1)

[91039\]](#page-67-1)

[91040\]](#page-68-1)

[91041\]](#page-69-3)

<span id="page-118-0"></span>**B.1.5 Changed Constraints in R24-11**

<span id="page-118-1"></span>**B.1.6 Deleted Constraints in R24-11**

**AUTOSAR Release R23-11**

<span id="page-118-3"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-118-4"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-118-5"></span>**B.2.3 Deleted Specification Items in R23-11**

<span id="page-118-6"></span>**B.2.4 Added Constraints in R23-11**

<span id="page-118-7"></span>**B.2.5 Changed Constraints in R23-11**

**Number Heading**

[\[SWS\\_EthTrcv\\_-](#page-22-3)

[91015\]](#page-22-3)

none

none

none

none

<span id="page-118-2"></span>**B.2 Traceable item history of this document according to**

Definiton of runtime errors in module EthTrcv

**Table B.3: Added Specification Items in R23-11**

119 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

none

none

<span id="page-119-0"></span>**B.2.6 Deleted Constraints in R23-11**

**AUTOSAR Release R22-11**

<span id="page-119-2"></span>**B.3.1 Added Specification Items in R22-11**

**Number Heading**

[\[SWS\\_EthTrcv\\_-](#page-102-6)

[\[SWS\\_EthTrcv\\_-](#page-57-1)

[\[SWS\\_EthTrcv\\_-](#page-58-2)

[\[SWS\\_EthTrcv\\_-](#page-58-3)

[\[SWS\\_EthTrcv\\_-](#page-60-1)

[\[SWS\\_EthTrcv\\_-](#page-59-1)

[\[SWS\\_EthTrcv\\_-](#page-61-2)

[\[SWS\\_EthTrcv\\_-](#page-61-3)

[\[SWS\\_EthTrcv\\_-](#page-62-1)

[\[SWS\\_EthTrcv\\_-](#page-63-1)

[\[SWS\\_EthTrcv\\_-](#page-64-2)

[\[SWS\\_EthTrcv\\_-](#page-64-3)

[\[SWS\\_EthTrcv\\_-](#page-65-1)

[\[SWS\\_EthTrcv\\_-](#page-66-1)

[\[SWS\\_EthTrcv\\_-](#page-67-1)

[\[SWS\\_EthTrcv\\_-](#page-68-1)

[00208\]](#page-102-6)

[91026\]](#page-57-1)

[91027\]](#page-58-2)

[91028\]](#page-58-3)

[91029\]](#page-60-1)

[91030\]](#page-59-1)

[91031\]](#page-61-2)

[91032\]](#page-61-3)

[91033\]](#page-62-1)

[91034\]](#page-63-1)

[91035\]](#page-64-2)

[91036\]](#page-64-3)

[91037\]](#page-65-1)

[91038\]](#page-66-1)

[91039\]](#page-67-1)

[91040\]](#page-68-1)

<span id="page-119-1"></span>**B.3 Traceable item history of this document according to**

5

120 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

none

4

**Table B.4: Added Specification Items in R22-11**

5

121 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Number Heading**

**Number Heading**

<span id="page-120-0"></span>**B.3.2 Changed Specification Items in R22-11**

[\[SWS\\_EthTrcv\\_-](#page-69-3)

[\[SWS\\_EthTrcv\\_-](#page-22-4)

[\[SWS\\_EthTrcv\\_-](#page-24-5)

[\[SWS\\_EthTrcv\\_-](#page-30-4)

[\[SWS\\_EthTrcv\\_-](#page-33-1)

[\[SWS\\_EthTrcv\\_-](#page-38-1)

[\[SWS\\_EthTrcv\\_-](#page-42-1)

[\[SWS\\_EthTrcv\\_-](#page-45-3)

[\[SWS\\_EthTrcv\\_-](#page-48-1)

[\[SWS\\_EthTrcv\\_-](#page-49-1)

[\[SWS\\_EthTrcv\\_-](#page-56-2)

[\[SWS\\_EthTrcv\\_-](#page-72-2)

[\[SWS\\_EthTrcv\\_-](#page-72-1)

[\[SWS\\_EthTrcv\\_-](#page-24-6)

[\[SWS\\_EthTrcv\\_-](#page-25-5)

[\[SWS\\_EthTrcv\\_-](#page-25-6)

[\[SWS\\_EthTrcv\\_-](#page-25-7)

[\[SWS\\_EthTrcv\\_-](#page-26-5)

[00017\]](#page-22-4)

[00027\]](#page-24-5)

[00028\]](#page-30-4)

[00042\]](#page-33-1)

[00048\]](#page-38-1)

[00055\]](#page-42-1)

[00061\]](#page-45-3)

[00068\]](#page-48-1)

[00075\]](#page-49-1)

[00082\]](#page-56-2)

[00085\]](#page-72-2)

[00086\]](#page-72-1)

[00098\]](#page-24-6)

[00100\]](#page-25-5)

[00101\]](#page-25-6)

[00102\]](#page-25-7)

[00103\]](#page-26-5)

[91041\]](#page-69-3)

4

5

122 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Number Heading**

[\[SWS\\_EthTrcv\\_-](#page-69-4)

[SWS\_EthTrcv\_-

[SWS\_EthTrcv\_-

[\[SWS\\_EthTrcv\\_-](#page-26-2)

[\[SWS\\_EthTrcv\\_-](#page-40-2)

[\[SWS\\_EthTrcv\\_-](#page-73-1)

[\[SWS\\_EthTrcv\\_-](#page-32-1)

[\[SWS\\_EthTrcv\\_-](#page-30-3)

[\[SWS\\_EthTrcv\\_-](#page-31-2)

[\[SWS\\_EthTrcv\\_-](#page-32-2)

[\[SWS\\_EthTrcv\\_-](#page-34-2)

[\[SWS\\_EthTrcv\\_-](#page-52-2)

[\[SWS\\_EthTrcv\\_-](#page-27-1)

[\[SWS\\_EthTrcv\\_-](#page-50-2)

[\[SWS\\_EthTrcv\\_-](#page-28-2)

[\[SWS\\_EthTrcv\\_-](#page-51-2)

[\[SWS\\_EthTrcv\\_-](#page-28-3)

[\[SWS\\_EthTrcv\\_-](#page-52-3)

[\[SWS\\_EthTrcv\\_-](#page-29-2)

[\[SWS\\_EthTrcv\\_-](#page-54-2)

[\[SWS\\_EthTrcv\\_-](#page-54-3)

[\[SWS\\_EthTrcv\\_-](#page-53-1)

[00106\]](#page-69-4)

00108]

00109]

[00114\]](#page-26-2)

[00134\]](#page-40-2)

[00144\]](#page-73-1)

[00201\]](#page-32-1)

[00203\]](#page-30-3)

[00204\]](#page-31-2)

[00205\]](#page-32-2)

[00206\]](#page-34-2)

[91001\]](#page-52-2)

[91002\]](#page-27-1)

[91003\]](#page-50-2)

[91004\]](#page-28-2)

[91005\]](#page-51-2)

[91006\]](#page-28-3)

[91007\]](#page-52-3)

[91008\]](#page-29-2)

[91009\]](#page-54-2)

[91010\]](#page-54-3)

[91011\]](#page-53-1)

4

**Table B.5: Changed Specification Items in R22-11**

**Table B.6: Deleted Specification Items in R22-11**

123 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Number Heading**

**Number Heading**

<span id="page-122-1"></span>**B.3.4 Added Constraints in R22-11**

<span id="page-122-2"></span>**B.3.5 Changed Constraints in R22-11**

<span id="page-122-3"></span>**B.3.6 Deleted Constraints in R22-11**

<span id="page-122-0"></span>**B.3.3 Deleted Specification Items in R22-11**

[\[SWS\\_EthTrcv\\_-](#page-39-1)

[\[SWS\\_EthTrcv\\_-](#page-29-5)

[\[SWS\\_EthTrcv\\_-](#page-55-1)

[\[SWS\\_EthTrcv\\_-](#page-44-2)

[SWS\_EthTrcv\_-

00139]

none

none

none

[91012\]](#page-39-1)

[91013\]](#page-29-5)

[91014\]](#page-55-1)

[91025\]](#page-44-2)

<span id="page-123-0"></span>**B.4 Traceable item history of this document according to**

5

124 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**AUTOSAR Release R21-11**

<span id="page-123-1"></span>**B.4.1 Added Specification Items "in R21-11"**

**Number Heading**

[\[SWS\\_EthTrcv\\_-](#page-17-2)

[\[SWS\\_EthTrcv\\_-](#page-17-3)

[\[SWS\\_EthTrcv\\_-](#page-17-4)

[\[SWS\\_EthTrcv\\_-](#page-17-5)

[\[SWS\\_EthTrcv\\_-](#page-18-1)

[\[SWS\\_EthTrcv\\_-](#page-18-2)

[\[SWS\\_EthTrcv\\_-](#page-18-3)

[\[SWS\\_EthTrcv\\_-](#page-18-4)

[\[SWS\\_EthTrcv\\_-](#page-18-5)

[\[SWS\\_EthTrcv\\_-](#page-18-6)

[\[SWS\\_EthTrcv\\_-](#page-18-7)

[\[SWS\\_EthTrcv\\_-](#page-18-8)

[\[SWS\\_EthTrcv\\_-](#page-22-4)

[\[SWS\\_EthTrcv\\_-](#page-24-5)

[\[SWS\\_EthTrcv\\_-](#page-30-4)

[\[SWS\\_EthTrcv\\_-](#page-30-2)

[\[SWS\\_EthTrcv\\_-](#page-31-0)

[\[SWS\\_EthTrcv\\_-](#page-32-3)

[00003\]](#page-17-2)

[00004\]](#page-17-3)

[00005\]](#page-17-4)

[00006\]](#page-17-5)

[00007\]](#page-18-1)

[00009\]](#page-18-2)

[00010\]](#page-18-3)

[00011\]](#page-18-4)

[00012\]](#page-18-5)

[00013\]](#page-18-6)

[00014\]](#page-18-7)

[00015\]](#page-18-8)

[00017\]](#page-22-4)

[00027\]](#page-24-5)

[00028\]](#page-30-4)

[00029\]](#page-30-2)

[00030\]](#page-31-0)

[00032\]](#page-32-3)

4

5

125 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Number Heading**

[\[SWS\\_EthTrcv\\_-](#page-31-1)

[\[SWS\\_EthTrcv\\_-](#page-31-4)

[\[SWS\\_EthTrcv\\_-](#page-33-1)

[\[SWS\\_EthTrcv\\_-](#page-33-2)

[\[SWS\\_EthTrcv\\_-](#page-37-2)

[\[SWS\\_EthTrcv\\_-](#page-38-2)

[\[SWS\\_EthTrcv\\_-](#page-38-3)

[\[SWS\\_EthTrcv\\_-](#page-38-1)

[\[SWS\\_EthTrcv\\_-](#page-38-4)

[\[SWS\\_EthTrcv\\_-](#page-39-2)

[\[SWS\\_EthTrcv\\_-](#page-39-3)

[\[SWS\\_EthTrcv\\_-](#page-39-4)

[\[SWS\\_EthTrcv\\_-](#page-39-5)

[\[SWS\\_EthTrcv\\_-](#page-42-1)

[\[SWS\\_EthTrcv\\_-](#page-43-1)

[\[SWS\\_EthTrcv\\_-](#page-43-2)

[\[SWS\\_EthTrcv\\_-](#page-43-3)

[\[SWS\\_EthTrcv\\_-](#page-43-0)

[\[SWS\\_EthTrcv\\_-](#page-43-4)

[\[SWS\\_EthTrcv\\_-](#page-45-3)

[\[SWS\\_EthTrcv\\_-](#page-46-1)

[\[SWS\\_EthTrcv\\_-](#page-46-2)

[00035\]](#page-31-1)

[00040\]](#page-31-4)

[00042\]](#page-33-1)

[00043\]](#page-33-2)

[00044\]](#page-37-2)

[00045\]](#page-38-2)

[00047\]](#page-38-3)

[00048\]](#page-38-1)

[00049\]](#page-38-4)

[00050\]](#page-39-2)

[00051\]](#page-39-3)

[00052\]](#page-39-4)

[00054\]](#page-39-5)

[00055\]](#page-42-1)

[00056\]](#page-43-1)

[00057\]](#page-43-2)

[00058\]](#page-43-3)

[00059\]](#page-43-0)

[00060\]](#page-43-4)

[00061\]](#page-45-3)

[00062\]](#page-46-1)

[00063\]](#page-46-2)

4

5

126 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Number Heading**

[\[SWS\\_EthTrcv\\_-](#page-46-3)

[\[SWS\\_EthTrcv\\_-](#page-46-4)

[\[SWS\\_EthTrcv\\_-](#page-46-5)

[\[SWS\\_EthTrcv\\_-](#page-46-6)

[\[SWS\\_EthTrcv\\_-](#page-48-1)

[\[SWS\\_EthTrcv\\_-](#page-48-2)

[\[SWS\\_EthTrcv\\_-](#page-48-3)

[\[SWS\\_EthTrcv\\_-](#page-48-4)

[\[SWS\\_EthTrcv\\_-](#page-48-5)

[\[SWS\\_EthTrcv\\_-](#page-48-6)

[\[SWS\\_EthTrcv\\_-](#page-48-7)

[\[SWS\\_EthTrcv\\_-](#page-49-1)

[\[SWS\\_EthTrcv\\_-](#page-49-2)

[\[SWS\\_EthTrcv\\_-](#page-49-3)

[\[SWS\\_EthTrcv\\_-](#page-49-4)

[\[SWS\\_EthTrcv\\_-](#page-49-5)

[\[SWS\\_EthTrcv\\_-](#page-49-6)

[\[SWS\\_EthTrcv\\_-](#page-50-3)

[\[SWS\\_EthTrcv\\_-](#page-56-2)

[\[SWS\\_EthTrcv\\_-](#page-72-2)

[\[SWS\\_EthTrcv\\_-](#page-72-1)

[\[SWS\\_EthTrcv\\_-](#page-43-5)

[00064\]](#page-46-3)

[00065\]](#page-46-4)

[00066\]](#page-46-5)

[00067\]](#page-46-6)

[00068\]](#page-48-1)

[00069\]](#page-48-2)

[00070\]](#page-48-3)

[00071\]](#page-48-4)

[00072\]](#page-48-5)

[00073\]](#page-48-6)

[00074\]](#page-48-7)

[00075\]](#page-49-1)

[00076\]](#page-49-2)

[00077\]](#page-49-3)

[00078\]](#page-49-4)

[00079\]](#page-49-5)

[00080\]](#page-49-6)

[00081\]](#page-50-3)

[00082\]](#page-56-2)

[00085\]](#page-72-2)

[00086\]](#page-72-1)

[00088\]](#page-43-5)

4

5

127 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Number Heading**

[\[SWS\\_EthTrcv\\_-](#page-49-7)

[\[SWS\\_EthTrcv\\_-](#page-50-4)

[\[SWS\\_EthTrcv\\_-](#page-57-2)

[\[SWS\\_EthTrcv\\_-](#page-38-5)

[\[SWS\\_EthTrcv\\_-](#page-24-6)

[\[SWS\\_EthTrcv\\_-](#page-25-5)

[\[SWS\\_EthTrcv\\_-](#page-25-6)

[\[SWS\\_EthTrcv\\_-](#page-25-7)

[\[SWS\\_EthTrcv\\_-](#page-26-5)

[\[SWS\\_EthTrcv\\_-](#page-38-6)

[\[SWS\\_EthTrcv\\_-](#page-23-2)

[\[SWS\\_EthTrcv\\_-](#page-69-4)

[\[SWS\\_EthTrcv\\_-](#page-70-3)

[SWS\_EthTrcv\_-

[SWS\_EthTrcv\_-

[\[SWS\\_EthTrcv\\_-](#page-19-2)

[\[SWS\\_EthTrcv\\_-](#page-19-3)

[\[SWS\\_EthTrcv\\_-](#page-19-4)

[\[SWS\\_EthTrcv\\_-](#page-26-2)

[\[SWS\\_EthTrcv\\_-](#page-31-3)

[\[SWS\\_EthTrcv\\_-](#page-34-3)

[\[SWS\\_EthTrcv\\_-](#page-36-1)

[00089\]](#page-49-7)

[00090\]](#page-50-4)

[00093\]](#page-57-2)

[00094\]](#page-38-5)

[00098\]](#page-24-6)

[00100\]](#page-25-5)

[00101\]](#page-25-6)

[00102\]](#page-25-7)

[00103\]](#page-26-5)

[00104\]](#page-38-6)

[00105\]](#page-23-2)

[00106\]](#page-69-4)

[00107\]](#page-70-3)

00108]

00109]

[00110\]](#page-19-2)

[00111\]](#page-19-3)

[00112\]](#page-19-4)

[00114\]](#page-26-2)

[00115\]](#page-31-3)

[00117\]](#page-34-3)

[00118\]](#page-36-1)

4

5

128 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Number Heading**

[\[SWS\\_EthTrcv\\_-](#page-40-2)

[\[SWS\\_EthTrcv\\_-](#page-41-0)

[\[SWS\\_EthTrcv\\_-](#page-42-2)

[\[SWS\\_EthTrcv\\_-](#page-42-3)

[SWS\_EthTrcv\_-

[\[SWS\\_EthTrcv\\_-](#page-42-4)

[\[SWS\\_EthTrcv\\_-](#page-70-4)

[\[SWS\\_EthTrcv\\_-](#page-73-1)

[\[SWS\\_EthTrcv\\_-](#page-73-2)

[\[SWS\\_EthTrcv\\_-](#page-19-1)

[\[SWS\\_EthTrcv\\_-](#page-50-1)

[\[SWS\\_EthTrcv\\_-](#page-53-2)

[\[SWS\\_EthTrcv\\_-](#page-51-1)

[\[SWS\\_EthTrcv\\_-](#page-44-3)

[\[SWS\\_EthTrcv\\_-](#page-45-4)

[\[SWS\\_EthTrcv\\_-](#page-45-5)

[\[SWS\\_EthTrcv\\_-](#page-45-6)

[\[SWS\\_EthTrcv\\_-](#page-76-5)

[SWS\_EthTrcv\_-

[\[SWS\\_EthTrcv\\_-](#page-98-4)

[\[SWS\\_EthTrcv\\_-](#page-98-5)

[\[SWS\\_EthTrcv\\_-](#page-21-2)

[00134\]](#page-40-2)

[00135\]](#page-41-0)

[00137\]](#page-42-2)

[00138\]](#page-42-3)

00139]

[00140\]](#page-42-4)

[00141\]](#page-70-4)

[00144\]](#page-73-1)

[00145\]](#page-73-2)

[00146\]](#page-19-1)

[00147\]](#page-50-1)

[00148\]](#page-53-2)

[00149\]](#page-51-1)

[00151\]](#page-44-3)

[00152\]](#page-45-4)

[00153\]](#page-45-5)

[00154\]](#page-45-6)

[00155\]](#page-76-5)

00156]

[00157\]](#page-98-4)

[00158\]](#page-98-5)

[00159\]](#page-21-2)

4

5

129 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Number Heading**

[\[SWS\\_EthTrcv\\_-](#page-21-3)

[\[SWS\\_EthTrcv\\_-](#page-21-4)

[\[SWS\\_EthTrcv\\_-](#page-21-1)

[\[SWS\\_EthTrcv\\_-](#page-33-3)

[\[SWS\\_EthTrcv\\_-](#page-44-4)

[\[SWS\\_EthTrcv\\_-](#page-50-5)

[\[SWS\\_EthTrcv\\_-](#page-51-3)

[\[SWS\\_EthTrcv\\_-](#page-53-3)

[\[SWS\\_EthTrcv\\_-](#page-50-6)

[\[SWS\\_EthTrcv\\_-](#page-53-4)

[\[SWS\\_EthTrcv\\_-](#page-54-4)

[\[SWS\\_EthTrcv\\_-](#page-55-2)

[\[SWS\\_EthTrcv\\_-](#page-57-3)

[\[SWS\\_EthTrcv\\_-](#page-56-1)

[\[SWS\\_EthTrcv\\_-](#page-56-3)

[\[SWS\\_EthTrcv\\_-](#page-56-4)

[\[SWS\\_EthTrcv\\_-](#page-56-5)

[\[SWS\\_EthTrcv\\_-](#page-56-6)

[\[SWS\\_EthTrcv\\_-](#page-33-4)

[\[SWS\\_EthTrcv\\_-](#page-34-1)

[\[SWS\\_EthTrcv\\_-](#page-35-0)

[\[SWS\\_EthTrcv\\_-](#page-35-1)

[00160\]](#page-21-3)

[00161\]](#page-21-4)

[00162\]](#page-21-1)

[00163\]](#page-33-3)

[00165\]](#page-44-4)

[00166\]](#page-50-5)

[00167\]](#page-51-3)

[00168\]](#page-53-3)

[00169\]](#page-50-6)

[00170\]](#page-53-4)

[00171\]](#page-54-4)

[00172\]](#page-55-2)

[00173\]](#page-57-3)

[00174\]](#page-56-1)

[00175\]](#page-56-3)

[00176\]](#page-56-4)

[00177\]](#page-56-5)

[00178\]](#page-56-6)

[00179\]](#page-33-4)

[00180\]](#page-34-1)

[00181\]](#page-35-0)

[00182\]](#page-35-1)

4

5

130 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Number Heading**

[\[SWS\\_EthTrcv\\_-](#page-36-2)

[\[SWS\\_EthTrcv\\_-](#page-37-1)

[\[SWS\\_EthTrcv\\_-](#page-41-1)

[\[SWS\\_EthTrcv\\_-](#page-40-1)

[\[SWS\\_EthTrcv\\_-](#page-40-3)

[\[SWS\\_EthTrcv\\_-](#page-40-4)

[\[SWS\\_EthTrcv\\_-](#page-40-5)

[\[SWS\\_EthTrcv\\_-](#page-40-6)

[\[SWS\\_EthTrcv\\_-](#page-70-0)

[\[SWS\\_EthTrcv\\_-](#page-70-2)

[\[SWS\\_EthTrcv\\_-](#page-70-1)

[\[SWS\\_EthTrcv\\_-](#page-71-3)

[\[SWS\\_EthTrcv\\_-](#page-71-4)

[\[SWS\\_EthTrcv\\_-](#page-71-2)

[\[SWS\\_EthTrcv\\_-](#page-45-2)

[\[SWS\\_EthTrcv\\_-](#page-47-1)

[\[SWS\\_EthTrcv\\_-](#page-47-2)

[\[SWS\\_EthTrcv\\_-](#page-47-3)

[\[SWS\\_EthTrcv\\_-](#page-32-1)

[\[SWS\\_EthTrcv\\_-](#page-41-2)

[\[SWS\\_EthTrcv\\_-](#page-30-3)

[\[SWS\\_EthTrcv\\_-](#page-31-2)

[00183\]](#page-36-2)

[00184\]](#page-37-1)

[00185\]](#page-41-1)

[00186\]](#page-40-1)

[00187\]](#page-40-3)

[00188\]](#page-40-4)

[00189\]](#page-40-5)

[00190\]](#page-40-6)

[00191\]](#page-70-0)

[00192\]](#page-70-2)

[00193\]](#page-70-1)

[00194\]](#page-71-3)

[00195\]](#page-71-4)

[00196\]](#page-71-2)

[00197\]](#page-45-2)

[00198\]](#page-47-1)

[00199\]](#page-47-2)

[00200\]](#page-47-3)

[00201\]](#page-32-1)

[00202\]](#page-41-2)

[00203\]](#page-30-3)

[00204\]](#page-31-2)

4

**Table B.7: Added Specification Items in R21-11**

131 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-130-0"></span>**B.4.2 Changed Specification Items "in R21-11"**

**Number Heading**

[\[SWS\\_EthTrcv\\_-](#page-32-2)

[\[SWS\\_EthTrcv\\_-](#page-34-2)

[\[SWS\\_EthTrcv\\_-](#page-36-3)

[\[SWS\\_EthTrcv\\_-](#page-52-2)

[\[SWS\\_EthTrcv\\_-](#page-27-1)

[\[SWS\\_EthTrcv\\_-](#page-50-2)

[\[SWS\\_EthTrcv\\_-](#page-28-2)

[\[SWS\\_EthTrcv\\_-](#page-51-2)

[\[SWS\\_EthTrcv\\_-](#page-28-3)

[\[SWS\\_EthTrcv\\_-](#page-52-3)

[\[SWS\\_EthTrcv\\_-](#page-29-2)

[\[SWS\\_EthTrcv\\_-](#page-54-2)

[\[SWS\\_EthTrcv\\_-](#page-54-3)

[\[SWS\\_EthTrcv\\_-](#page-53-1)

[\[SWS\\_EthTrcv\\_-](#page-39-1)

[\[SWS\\_EthTrcv\\_-](#page-29-5)

[\[SWS\\_EthTrcv\\_-](#page-55-1)

[\[SWS\\_EthTrcv\\_-](#page-44-2)

[\[SWS\\_EthTrcv\\_-](#page-98-6) [CONSTR\\_00001\]](#page-98-6)

[00205\]](#page-32-2)

[00206\]](#page-34-2)

[00207\]](#page-36-3)

[91001\]](#page-52-2)

[91002\]](#page-27-1)

[91003\]](#page-50-2)

[91004\]](#page-28-2)

[91005\]](#page-51-2)

[91006\]](#page-28-3)

[91007\]](#page-52-3)

[91008\]](#page-29-2)

[91009\]](#page-54-2)

[91010\]](#page-54-3)

[91011\]](#page-53-1)

[91012\]](#page-39-1)

[91013\]](#page-29-5)

[91014\]](#page-55-1)

[91025\]](#page-44-2)

none

<span id="page-131-0"></span>**B.4.3 Deleted Specification Items "in R21-11"**

<span id="page-131-1"></span>**B.4.4 Added Constraints "in R21-11"**

<span id="page-131-2"></span>**B.4.5 Changed Constraints "in R21-11"**

<span id="page-131-3"></span>**B.4.6 Deleted Constraints "in R21-11"**

132 of 132 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

none

none

none

none