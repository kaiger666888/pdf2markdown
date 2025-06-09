• Missing run time error added

• withAuto=TRUE for EthTrcvIdx

• New runtime error and return code

• Detailing added in buffer handling

• EthTrcvGetTransceiverModeApi and

• Eth\_GeneralTypes removed from

• Introduction WakeOnDataLine

• Introduction 10BASE-T1S

• 2500Mbit Ethernet Support

• Uniformatisation Eth\_Mode Type

• Changed Document Status from final to

EthTrcvSetTransceiverModeApi obsolete

• Editorial changes

• MACSec support

• Editorial changes

handling modified

• Editorial changes

imported module list

• Cable Diagnostic

published

5

1 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Document Title** Specification of Ethernet

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-29 R19-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 431

Transceiver Driver

**Document Change History**

• Support of host controllers with multiple

• Explicite transceiver link control

• Minor corrections and adaptions

• Improved Switch integration

Default Error Tracer

Asynchronous API

• Editorial changes

documentation

Administration • 1000 kbit Ethernet Support

5

2 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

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

4

cores

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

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

3 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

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

[8 API specification](#page-23-0) 24

5 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

[8.1 Imported types](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2 Type definitions](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.1 EthTrcv\\_ConfigType](#page-23-3) . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.2 EthTrcv\\_LinkStateType](#page-24-0) . . . . . . . . . . . . . . . . . . . . . 25 [8.2.3 EthTrcv\\_StateType](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2.4 EthTrcv\\_BaudRateType](#page-24-2) . . . . . . . . . . . . . . . . . . . . . 25 [8.2.5 EthTrcv\\_DuplexModeType](#page-25-0) . . . . . . . . . . . . . . . . . . . 26 [8.2.6 EthTrcv\\_ WakeupModeType](#page-25-1) . . . . . . . . . . . . . . . . . . 26 [8.2.7 EthTrcv\\_ PhyTestModeType](#page-26-0) . . . . . . . . . . . . . . . . . . . 27 [8.2.8 EthTrcv\\_ PhyLoopbackModeType](#page-26-1) . . . . . . . . . . . . . . . 27 [8.2.9 EthTrcv\\_ PhyTxModeType](#page-27-0) . . . . . . . . . . . . . . . . . . . 28

[7.1 Ethernet BSW stack](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.1.1 Indexing scheme](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.1.2 Requirements](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.3 Configuration description](#page-18-0) . . . . . . . . . . . . . . . . . . . . 19 [7.1.4 Wake-up support](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.1.4.1 Wake-up and Sleep on dataline](#page-19-0) . . . . . . . . . . . . 20 [7.1.5 PLCA support](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.1.6 Handling of cable diagnostic](#page-20-1) . . . . . . . . . . . . . . . . . . 21 [7.2 Error Classification](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2.1 Development Errors](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2.2 Runtime Errors](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.3 Transient Faults](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.4 Production Errors](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.5 Extended Production Errors](#page-22-3) . . . . . . . . . . . . . . . . . . . 23

[4.1 Limitations](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 Applicability to car domains](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14

[3.1 Input documents](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [3.2 Related standards and norms](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . 13 [3.3 Related specification](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

**Contents**

[8.2.10 EthTrcv\\_ CableDiagResultType](#page-27-1) . . . . . . . . . . . . . . . . . 28 [8.2.11 EthTrcv\\_MacMethodType](#page-28-0) . . . . . . . . . . . . . . . . . . . . 29 [8.3 Function definitions](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.1 EthTrcv\\_Init](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.1.1 Initialization of OA TC10 PHYs](#page-29-0) . . . . . . . . . . . . 30 [8.3.2 EthTrcv\\_SetTransceiverMode](#page-30-0) . . . . . . . . . . . . . . . . . . 31 [8.3.2.1 ETH\\_MODE\\_DOWN request](#page-31-0) . . . . . . . . . . . . . 32

[8.3.2.2 ETH\\_MODE\\_ACTIVE\\_WITH\\_WAKEUP\\_REQUEST](#page-32-0)

6 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

[8.3.2.3 Error handling](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . 35 [8.3.3 EthTrcv\\_GetTransceiverMode](#page-34-1) . . . . . . . . . . . . . . . . . . 35 [8.3.4 EthTrcv\\_GetBusWuReason](#page-35-0) . . . . . . . . . . . . . . . . . . . 36 [8.3.5 EthTrcv\\_CheckWakeup](#page-36-0) . . . . . . . . . . . . . . . . . . . . . 37 [8.3.6 EthTrcv\\_StartAutoNegotiation](#page-38-0) . . . . . . . . . . . . . . . . . 39 [8.3.7 EthTrcv\\_TransceiverLinkStateRequest](#page-39-0) . . . . . . . . . . . . . 40 [8.3.7.1 Point to point network topology](#page-39-1) . . . . . . . . . . . . 40 [8.3.7.2 Bus topology](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . 41 [8.3.8 EthTrcv\\_GetLinkState](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . 41 [8.3.8.1 Point to point network topology](#page-41-0) . . . . . . . . . . . . 42 [8.3.8.2 Bus topology](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . 43 [8.3.9 EthTrcv\\_GetBaudRate](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . 43 [8.3.10 EthTrcv\\_GetDuplexMode](#page-43-0) . . . . . . . . . . . . . . . . . . . . 44 [8.3.11 EthTrcv\\_SetPhyTestMode](#page-44-0) . . . . . . . . . . . . . . . . . . . . 45 [8.3.12 EthTrcv\\_SetPhyLoopbackMode](#page-45-0) . . . . . . . . . . . . . . . . 46 [8.3.13 EthTrcv\\_GetPhySignalQuality](#page-45-1) . . . . . . . . . . . . . . . . . . 46 [8.3.14 EthTrcv\\_SetPhyTxMode](#page-46-0) . . . . . . . . . . . . . . . . . . . . . 47 [8.3.15 EthTrcv\\_ RunCableDiagnostic](#page-47-0) . . . . . . . . . . . . . . . . . 48 [8.3.16 EthTrcv\\_GetCableDiagnosticsResult](#page-47-1) . . . . . . . . . . . . . . 48 [8.3.17 EthTrcv\\_GetPhyIdentifier](#page-48-0) . . . . . . . . . . . . . . . . . . . . 49 [8.3.18 EthTrcv\\_GetMacMethod](#page-48-1) . . . . . . . . . . . . . . . . . . . . . 49 [8.3.19 EthTrcv\\_GetVersionInfo](#page-49-0) . . . . . . . . . . . . . . . . . . . . . 50 [8.3.20 EthTrcv\\_MacSecUpdateSecY](#page-50-0) . . . . . . . . . . . . . . . . . 51 [8.3.21 EthTrcv\\_MacSecInitRxSc](#page-51-0) . . . . . . . . . . . . . . . . . . . . 52 [8.3.22 EthTrcv\\_MacSecResetRxSc](#page-51-1) . . . . . . . . . . . . . . . . . . 52 [8.3.23 EthTrcv\\_MacSecAddTxSa](#page-52-0) . . . . . . . . . . . . . . . . . . . 53 [8.3.24 EthTrcv\\_MacSecUpdateTxSa](#page-53-0) . . . . . . . . . . . . . . . . . . 54 [8.3.25 EthTrcv\\_MacSecDeleteTxSa](#page-53-1) . . . . . . . . . . . . . . . . . . 54 [8.3.26 EthTrcv\\_MacSecAddRxSa](#page-54-0) . . . . . . . . . . . . . . . . . . . 55 [8.3.27 EthTrcv\\_MacSecUpdateRxSa](#page-55-0) . . . . . . . . . . . . . . . . . 56 [8.3.28 EthTrcv\\_MacSecDeleteRxSa](#page-55-1) . . . . . . . . . . . . . . . . . . 56 [8.3.29 EthTrcv\\_MacSecGetTxSaNextPn](#page-56-0) . . . . . . . . . . . . . . . 57 [8.3.30 EthTrcv\\_MacSecGetMacSecStats](#page-57-0) . . . . . . . . . . . . . . . 58 [8.3.31 EthTrcv\\_MacSecSetControlledPortEnabled](#page-57-1) . . . . . . . . . . 58 [8.3.32 EthTrcv\\_EthSwitchMacSecUpdateSecY](#page-58-0) . . . . . . . . . . . . 59 [8.3.33 EthTrcv\\_EthSwitchMacSecAddTxSa](#page-58-1) . . . . . . . . . . . . . . 59 [8.3.34 EthTrcv\\_SwitchMacSecAddRxSa](#page-59-0) . . . . . . . . . . . . . . . 60

[or ETH\\_MODE\\_ACTIVE request](#page-32-0) . . . . . . . . . . . 33

[8.3.35 EthTrcv\\_SwitchMacSecGetMacSecStats](#page-60-0) . . . . . . . . . . . 61 [8.4 Callback notifications](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [8.4.1 EthTrcv\\_ReadMiiIndication](#page-61-1) . . . . . . . . . . . . . . . . . . . 62 [8.4.2 EthTrcv\\_WriteMiiIndication](#page-61-2) . . . . . . . . . . . . . . . . . . . 62 [8.5 Scheduled functions](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [8.5.1 EthTrcv\\_MainFunction](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . 63 [8.6 Expected interfaces](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [8.6.1 Mandatory Interfaces](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . 64 [8.6.2 Optional Interfaces](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . 65 [8.6.3 Configurable interfaces](#page-65-0) . . . . . . . . . . . . . . . . . . . . . 66 [8.7 InterruptServiceRoutines](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 66

[9 Sequence diagrams](#page-66-0) 67

[10 Configuration specification](#page-67-0) 68

[A Not applicable requirements](#page-97-0) 98

[B Change history of AUTOSAR traceable items](#page-98-0) 99

[lease R23-11](#page-98-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 99 [B.1.1 Added Specification Items in R23-11](#page-98-2) . . . . . . . . . . . . . . 99 [B.1.2 Changed Specification Items in R23-11](#page-98-3) . . . . . . . . . . . . 99 [B.1.3 Deleted Specification Items in R23-11](#page-98-4) . . . . . . . . . . . . . 99 [B.1.4 Added Constraints in R23-11](#page-98-5) . . . . . . . . . . . . . . . . . . 99 [B.1.5 Changed Constraints in R23-11](#page-98-6) . . . . . . . . . . . . . . . . 99 [B.1.6 Deleted Constraints in R23-11](#page-98-7) . . . . . . . . . . . . . . . . . 99

[lease R22-11](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [B.2.1 Added Specification Items in R22-11](#page-99-1) . . . . . . . . . . . . . . 100 [B.2.2 Changed Specification Items in R22-11](#page-100-0) . . . . . . . . . . . . 101 [B.2.3 Deleted Specification Items in R22-11](#page-102-0) . . . . . . . . . . . . . 103 [B.2.4 Added Constraints in R22-11](#page-102-1) . . . . . . . . . . . . . . . . . . 103 [B.2.5 Changed Constraints in R22-11](#page-102-2) . . . . . . . . . . . . . . . . 103 [B.2.6 Deleted Constraints in R22-11](#page-102-3) . . . . . . . . . . . . . . . . . 103

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-98-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-99-0)

7 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

[10.1 How to read this chapter](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [10.2 Containers and configuration parameters](#page-67-2) . . . . . . . . . . . . . . . . . 68 [10.2.1 EthTrcv](#page-67-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [10.2.2 EthTrcvConfigSet](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . 69 [10.2.3 EthTrcvConfig](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [10.2.4 EthTrcvDemEventParameterRefs](#page-84-0) . . . . . . . . . . . . . . . 85 [10.2.5 EthTrcvMgmtInterface](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . 86 [10.2.5.1 EthTrcvMiiInterface](#page-85-1) . . . . . . . . . . . . . . . . . . . 86 [10.2.5.2 EthTrcvSwitchInterface](#page-86-0) . . . . . . . . . . . . . . . . . 87 [10.2.6 EthTrcvWakeupMap](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . 88 [10.2.7 EthTrcvGeneral](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . 89 [10.3 Published Information](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 97

[B.3 Traceable item history of this document according to AUTOSAR Re-](#page-103-0)

8 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

[lease R21-11](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [B.3.1 Added Specification Items "in R21-11"](#page-103-1) . . . . . . . . . . . . . 104 [B.3.2 Changed Specification Items "in R21-11"](#page-110-0) . . . . . . . . . . . 111 [B.3.3 Deleted Specification Items "in R21-11"](#page-111-0) . . . . . . . . . . . . 112 [B.3.4 Added Constraints "in R21-11"](#page-111-1) . . . . . . . . . . . . . . . . . 112 [B.3.5 Changed Constraints "in R21-11"](#page-111-2) . . . . . . . . . . . . . . . 112 [B.3.6 Deleted Constraints "in R21-11"](#page-111-3) . . . . . . . . . . . . . . . . 112

Currently, chapter [5](#page-14-0) does not describe the versions of dependent modules. Thus, a

9 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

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

10 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

cesses several transceivers using one or several Ethernet Transceiver Drivers.

**Note**: The Ethernet Transceiver Driver is specified in a way that allows for object code delivery of the code module, following the "one-fits-all" principle, i.e. the entire configuration of the Ethernet Interface can be carried out without modifying any source code. Thus, the configuration of the Ethernet Transceiver Driver can be carried out largely

11 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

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

12 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

MCG Module Configuration Generator

PLCA Physical Layer Collision Avoidance

OA TC10 Open Alliance TC10 (see [\[3\]](#page-12-6))

<span id="page-12-0"></span>**3 Related documentation**

<span id="page-12-4"></span>[1] Specification of Ethernet Interface

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-12-7"></span>[4] General Specification of Basic Software Modules

<span id="page-12-8"></span>[5] Requirements on Ethernet Support in AUTOSAR

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SRS\_Ethernet

<span id="page-12-9"></span>[6] Specification of Default Error Tracer

<span id="page-12-2"></span>**3.2 Related standards and norms**

[7] IEC 7498-1 The Basic Model, IEC Norm, 1994

AUTOSAR provides a *General Specification on Basic Software modules* [\[4\]](#page-12-7), which is

Thus, the specification SWS BSW General shall be considered as additional and re-

13 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<https://www.ieee802.org/3/>

<span id="page-12-3"></span>**3.3 Related specification**

also valid for Ethernet Transceiver Driver.

quired specification for Ethernet Transceiver Driver.

<span id="page-12-10"></span>[7] IEEE 802.3cg-2019

[8] IEEE 802.3-2006

<span id="page-12-6"></span>[3] OPEN Sleep/Wake-up Specification for Automotive Ethernet <http://www.opensig.org/Automotive-Ethernet-Specifications/>

<span id="page-12-1"></span>**3.1 Input documents**

<span id="page-12-5"></span>[2] Glossary

<span id="page-13-0"></span>**4 Constraints and assumptions**

cution. The execution must not be pre-empted by itself.

<span id="page-13-2"></span>**4.2 Applicability to car domains**

use cases, i.e. for low data rates.

The Ethernet Transceiver Driver module is only able to handle a single thread of exe-

The Ethernet BSW stack is intended to be used wherever high data rates are required but no hard real-time is required. Of course, it can also be used for less-demanding

14 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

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

15 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

those components but requires their preceding initialization.

[\[SWS\\_EthTrcv\\_00029\]](#page-28-3) [\[SWS\\_EthTrcv\\_00030\]](#page-29-1) [\[SWS\\_EthTrcv\\_00035\]](#page-29-2) [\[SWS\\_EthTrcv\\_00201\]](#page-30-1) [\[SWS\\_EthTrcv\\_00203\]](#page-28-4) [\[SWS\\_EthTrcv\\_00204\]](#page-29-3)

[\[SWS\\_EthTrcv\\_00135\]](#page-37-0) [\[SWS\\_EthTrcv\\_00146\]](#page-19-1) [\[SWS\\_EthTrcv\\_00185\]](#page-37-1) [\[SWS\\_EthTrcv\\_00186\]](#page-36-1) [\[SWS\\_EthTrcv\\_00202\]](#page-37-2) [\[SWS\\_EthTrcv\\_91012\]](#page-35-1)

[\[SWS\\_EthTrcv\\_00110\]](#page-18-2) [\[SWS\\_EthTrcv\\_00114\]](#page-25-2) [\[SWS\\_EthTrcv\\_00115\]](#page-29-5) [\[SWS\\_EthTrcv\\_00118\]](#page-32-1) [\[SWS\\_EthTrcv\\_00183\]](#page-33-0) [\[SWS\\_EthTrcv\\_00184\]](#page-33-1) [\[SWS\\_EthTrcv\\_00185\]](#page-37-1) [\[SWS\\_EthTrcv\\_00191\]](#page-62-2)

[\[SWS\\_EthTrcv\\_00147\]](#page-44-1) [\[SWS\\_EthTrcv\\_00149\]](#page-45-2) [\[SWS\\_EthTrcv\\_91001\]](#page-45-3) [\[SWS\\_EthTrcv\\_91002\]](#page-26-2) [\[SWS\\_EthTrcv\\_91003\]](#page-44-2) [\[SWS\\_EthTrcv\\_91004\]](#page-26-3) [\[SWS\\_EthTrcv\\_91005\]](#page-45-4) [\[SWS\\_EthTrcv\\_91006\]](#page-27-2) [\[SWS\\_EthTrcv\\_91007\]](#page-46-1) [\[SWS\\_EthTrcv\\_91008\]](#page-27-3) [\[SWS\\_EthTrcv\\_91009\]](#page-47-2) [\[SWS\\_EthTrcv\\_91010\]](#page-48-2)

[\[SWS\\_EthTrcv\\_00059\]](#page-39-2) [\[SWS\\_EthTrcv\\_00174\]](#page-49-1)

[\[SWS\\_EthTrcv\\_00180\]](#page-31-1) [\[SWS\\_EthTrcv\\_00181\]](#page-32-2) [\[SWS\\_EthTrcv\\_00182\]](#page-32-3) [\[SWS\\_EthTrcv\\_00193\]](#page-63-2)

[\[SWS\\_EthTrcv\\_00042\]](#page-30-2) [\[SWS\\_EthTrcv\\_00184\]](#page-33-1)

[\[SWS\\_EthTrcv\\_00194\]](#page-63-4) [\[SWS\\_EthTrcv\\_00195\]](#page-63-5)

[\[SWS\\_EthTrcv\\_00205\]](#page-29-4)

[\[SWS\\_EthTrcv\\_00062\]](#page-41-1)

[\[SWS\\_EthTrcv\\_00207\]](#page-33-2)

[\[SWS\\_EthTrcv\\_00192\]](#page-62-3)

[\[SWS\\_EthTrcv\\_00196\]](#page-63-3)

[\[SWS\\_EthTrcv\\_00192\]](#page-62-3)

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

**Table 6.1: RequirementsTracing**

16 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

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

17 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-16-1"></span>**7.1 Ethernet BSW stack**

Transceiver Drivers modules.

<span id="page-16-2"></span>**7.1.1 Indexing scheme**

ing scheme as depicted in Figure [7.2.](#page-17-1)

<span id="page-17-1"></span>**Figure 7.2: Ethernet Transceiver Driver indexing scheme**

<span id="page-17-2"></span>**[SWS\_EthTrcv\_00003]** dThe Ethernet Transceiver Driver is using a zero-based index to abstract the access for upper software layers. The parameter EthTrcvCtrlIdx [\[ECUC\\_EthTrcv\\_00014\]](#page-85-2) within configuration corresponds to parameter TrcvIdx used in

This chapter lists requirements that shall be fulfilled by Ethernet Transceiver Driver

The Ethernet Interface module environment comprises all modules which are calling

<span id="page-17-3"></span>**[SWS\_EthTrcv\_00004]** dThe Ethernet Transceiver Driver module shall support pre-

<span id="page-17-4"></span>**[SWS\_EthTrcv\_00005]** dThe header file EthTrcv.h shall include a software and speci-

<span id="page-17-5"></span>**[SWS\_EthTrcv\_00006]** dThe Ethernet Transceiver Driver module shall perform a consistency check between code files and header files based on pre-process-checking the

<span id="page-17-6"></span>**[SWS\_EthTrcv\_00007]** dIn case development error detection is enabled for the Ethernet Transceiver Driver module: The Ethernet Transceiver Driver module shall check

18 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

the APIs.c*()*

<span id="page-17-0"></span>**7.1.2 Requirements**

module implementations.

fication version number.c*()*

interfaces of the Ethernet Interface module.

compile time, link time and post-build time configuration.c*()*

version numbers of related code files and header files.c*()*

API parameters for validity and report detected errors to the DET.c*()*

DET API functions are specified in *SWS Default Error Tracer* [\[6\]](#page-12-9).

shall define global variables.c*()*

figuration data.c*()*

in chapter [10.](#page-67-0)

<span id="page-18-1"></span>**7.1.4 Wake-up support**

*[\(SRS\\_Eth\\_00108\)](#page-15-1)*

shall be calculated at runtime.c*()*

be passed during module initialization.c*()*

ters can be found in chapter [10](#page-67-0) of this document.

<span id="page-18-0"></span>**7.1.3 Configuration description**

<span id="page-18-3"></span>**[SWS\_EthTrcv\_00009]** dThe Ethernet Transceiver Driver module shall implement the API functions specified by the Ethernet Transceiver Driver SWS as real C-code func-

<span id="page-18-4"></span>**[SWS\_EthTrcv\_00010]** dNone of the Ethernet Transceiver Driver module header files

<span id="page-18-5"></span>**[SWS\_EthTrcv\_00011]** dThe Ethernet Transceiver Driver module shall provide an XML file that contains the data, which is required for the SW identification (it shall contain the vendor identification, module ID and software version information), configuration and integration process. This file should describe vendor specific configuration parameters

<span id="page-18-6"></span>**[SWS\_EthTrcv\_00012]** dThe MCG shall read the ECU configuration description of the Ethernet Driver module(s). Ethernet Driver related configuration data is contained in

<span id="page-18-7"></span>**[SWS\_EthTrcv\_00013]** dThe MCG shall ensure the consistency of the generated con-

<span id="page-18-8"></span>**[SWS\_EthTrcv\_00014]** dThe configuration of the Ethernet Transceiver Driver module shall be calculated at ECU configuration time. None of the communication parameters

<span id="page-18-9"></span>**[SWS\_EthTrcv\_00015]** dThe start address of post-build time configuration data shall

An assignment of those configuration classes to configuration parameters can be found

A detailed description of all Ethernet Transceiver Driver related configuration parame-

<span id="page-18-2"></span>**[SWS\_EthTrcv\_00110]** dThe Ethernet Transceiver driver shall support wake up detection depending on the configuration parameter EthTrcvWakeUpSupport either not at all (ETHTRCV\_WAKEUP\_NOT\_SUPPORTED) or by interrupt (ETHTRCV\_ WAKEUP\_BY\_INTERRUPT) or by asynchronous check (ETHTRCV\_WAKEUP\_BY\_ ASYNCHRONOUS\_CHECK) or by polling (ETHTRCV\_WAKEUP\_BY\_POLLING).c

19 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

*Note:* For more details regarding the initialization please refer to section [8.3.1](#page-28-2)

tions and shall not implement the API as macros for object code deliveries.c*()*

as well as it should contain recommended configuration parameter values.c*()*

the Ethernet Driver module configuration description.c*()*

**Note:** If the Ethernet Transceiver driver detects a wakeup it will map the wake-up reason provided by the Ethernet hardware (PHY) to wake-up events defined by EcuM.

• Sleeping ECU and sleeping network -> wake up detection via EthTrcv\_Init (called

• Awake ECU and sleeping network -> wake up detection via EthTrcv\_MainFunction or wake up interrupt handler (checked by EcuM within CheckWakeup)

<span id="page-19-2"></span>**[SWS\_EthTrcv\_00111]** dIf the EthTrcv is requested with ETH\_MODE\_DOWN (e.g. low power mode), the Ethernet Transceiver driver shall enable the corresponding ICU channel (see EthTrcvIcuChannelRef) by calling Icu\_EnableNotification if configured.c*()*

<span id="page-19-3"></span>**[SWS\_EthTrcv\_00112]** dIf the EthTrcv is requested with ETH\_MODE\_ACTIVE (e.g. normal mode), the Ethernet Transceiver driver shall disable the corresponding ICU channel (see EthTrcvIcuChannelRef) by calling Icu\_DisableNotification if configured.c

<span id="page-19-1"></span>**[SWS\_EthTrcv\_00146]** dThe wake up interrupt handler (if present) shall clear the in-

AUTOSAR supports OA TC10 compliant Ethernet hardware (PHY) (see [\[3\]](#page-12-6)). Such PHYs have the capability to transmit wake-up and sleep signals on the dataline. Wakeup on dataline will bring the connected communication partners from a low-power sleep mode to a normal mode. Sleep on dataline will bring the connected communication

The Ethernet Transceiver driver is requested to trigger a wake-up on the network if the

The Ethernet transceiver driver is requested to trigger a sleep on the network if the

A wake-up on the network could be propagated to neighboring PHYs according to the

Therefore, the configuration contains particular parameter to configure the behaviour

• Forward a locally received wake-up from a neighboring PHY to the network (Eth

• Forward a received wake-up from the network to the neighboring PHY. (EthTrcv

Addtionally timing parameters are available to define the timing behaviour of used Eth-

20 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

partners from a normal mode to a low-power mode in a synchronized manner.

upper layer requests ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST.

terrupt and identify the wake up reason and store it.c*[\(SRS\\_Eth\\_00107\)](#page-15-2)*

The Ethernet Transceiver driver will support the following scenarios:

during Power On)

<span id="page-19-0"></span>**7.1.4.1 Wake-up and Sleep on dataline**

upper layer requests ETH\_MODE\_DOWN.

regarding the forwarding of a received wake-up:

TrcvWakeupForwardLocalEnabled);

WakeupForwardRemoteEnabled).

configuration.

ernet hardware (PHY):

*()*

• Define the time when a local wake-up on the used wake-up detection connection (e.g. I/O pins) is evaluated and detected as valid (EthTrcvWakeupLocalDetection Time). Please note, local wake-up is triggered by a connected neighboring PHY;

• Define the time duration how long a wake-up is present on the used wake-up detection connection (e.g. I/O pins) for the connected neighboring PHYs (Eth

**Note:** If using OA TC10 compliant PHYs, then the ECU needs its own control of the power supply and should not rely on the PHY, since the INH will be switched off per

Physical Layer Collision Avoidance (PLCA) media access control specified by IEEE

This media access control mode is meant to be used in half-duplex and requires to be supported by the HW. This feature supported by specific HW (i.e. 10BASE-T1S) can be deactivated and in that case CSMA/CD is used for multidrop topologies. In this case, autonegociation is configured the same way as the others Ethernet PHY types.

Cable diagnostic measurement is triggered by calling EthTrcv\_RunCableDiagnostic. The current state of the cable diagnostic measurement is polled by calling EthTrcv\_ GetCableDiagnosticsResult. If EthTrcv\_GetCableDiagnosticsResult return with other value then ETHTRCV\_CABLEDIAG\_PENDING, then the cable diagnostic has finished.

It is up to the caller to re-trigger cable diagnostic again, if the measurement failed by

<span id="page-20-2"></span>**[SWS\_EthTrcv\_00159]** dIf EthTrcv\_RunPortCableDiagnostic is called, EthTrcv has to ensure that the Ethernet hardware (PHY) is in a state to run the cable diagnostic by

• the corresponding Ethernet transceiver is in state ETHTRCV\_LINK\_STATE\_

If all pre conditions are fullfilled to run the cable diagnostic measurement, EthTrcv shall trigger the cable diagnostic measurement and set the state internally to ETHTRCV\_

<span id="page-20-3"></span>**[SWS\_EthTrcv\_00160]** dIf EthTrcv\_GetCableDiagnosticsResult is called, the current state of the cable diagnostic measurement of the affected Ethernet transceiver shall be returned and stored per Ethernet transceiver as internal cable diagnostic state.c*()*

21 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

• the corresponding Ethernet transceiver is in state ETH\_MODE\_ACTIVE

CABLEDIAG\_PENDING of the affected Ethernet transceiver.c*()*

(IEEE 802.3cg - 2019 [\[7\]](#page-12-10)) allows several nodes to share the same medium.

TrcvWakeupLocalDurationTime).

<span id="page-20-1"></span>**7.1.6 Handling of cable diagnostic**

returning ETHTRCV\_CABLEDIAG\_ERROR.

considering at least the following points:

DOWN

<span id="page-20-0"></span>**7.1.5 PLCA support**

specification (see [\[3\]](#page-12-6), *Figure 1: PHY power mode sequence*)

<span id="page-21-4"></span>**[SWS\_EthTrcv\_00161]** dAs long as the cable diagnostic measurement is running (internal cable diagnostic state is ETHTRCV\_CABLEDIAG\_PENDING), a mode request (indicated by EthTrcv\_SetTransceiverMode) and link request (indicated by EthTrcv\_

<span id="page-21-2"></span>**[SWS\_EthTrcv\_00162]** dAs soon as the cable diagnostic meassurement has finished (internal cable diagnostic state is different from ETHTRCV\_CABLEDIAG\_PENDING), EthTrcv shall execute the last mode request and link request, respectively, of the af-

Note: Cable diagnostic measurement is triggered by a CDD that maintain the cable

diagnostic result. The CDD should use the dedicated APIs of EthIf to execute the cable

• EthIf\_RunCableDiagnostic: For a single Ethernet transceiver which is not refer-

• EthIf\_RunPortCableDiagnostic: For an Ethernet transceiver which is referenced

Section 7.2 "Error Handling" of the document *General Specification of Basic Software Modules* [\[4\]](#page-12-7) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-21-3"></span>**[SWS\_EthTrcv\_00017] Definiton of development errors in module EthTrcv** d

*Type of error Related error code Error value* Invalid transceiver index ETHTRCV\_E\_INV\_TRCV\_IDX 0x01 EthTrcv module was not initialized ETHTRCV\_E\_UNINIT 0x02 Invalid pointer in parameter list ETHTRCV\_E\_PARAM\_POINTER 0x03

22 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Thus, the upper layer of the EthTrcv is either EthIf or an Ethernet switch.

TransceiverLinkStateRequest), respectively, shall be stored and not executed.c*()*

fected Ethernet transceiver.c*()*

enced by an Ethernet switch port;

by an Ethernet switch port.

<span id="page-21-0"></span>**7.2 Error Classification**

the respective subsections below.

<span id="page-21-1"></span>**7.2.1 Development Errors**

BSW modules.

c*()*

diagnostic measurement:

<span id="page-22-0"></span>**7.2.2 Runtime Errors**

<span id="page-22-1"></span>**7.2.3 Transient Faults**

There are no transient faults.

<span id="page-22-2"></span>**7.2.4 Production Errors**

the module via Dem.h.

Detection Criteria:

c*()*

<span id="page-22-5"></span>**[SWS\_EthTrcv\_00105]** d

There are no production errors.

<span id="page-22-3"></span>**7.2.5 Extended Production Errors**

Secondary Parameters: None. Time Required: None. Monitor Frequency None.

Error Name: ETHTRCV\_E\_ACCESS

Short Description: Ethernet Transceiver Access Failure.

Long Description: Monitors the access to the Ethernet Transceiver.

c*()*

<span id="page-22-4"></span>**[SWS\_EthTrcv\_91015] Definiton of runtime errors in module EthTrcv** d

*Type of error Related error code Error value* Failure or incorrect communication mode ETHTRCV\_E\_MDI\_COMMUNICATION 0x04

Extended production errors are handled as events of the Diagnostic Event Manager. The event IDs are defined in the following tables, while the actual values are assigned externally by the configuration of the Diagnostic Event Manager, and are included in

23 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Fail When access to the Ethernet

Pass When access to the Ethernet

Transceiver fails the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREFAILED to DEM.

Transceiver succeds the module shall report the extended production error with event status DEM\_EVENT\_ STATUS\_PREPASSED to DEM.

<span id="page-23-0"></span>**8 API specification**

This chapter lists all types included from the following modules:

EcuM EcuM.h EcuM\_WakeupSourceType

*Module Header File Imported Type* Dem Rte\_Dem\_Type.h Dem\_EventIdType

Eth Eth\_GeneralTypes.h Eth\_ModeType Icu Icu.h Icu\_ChannelType

Std Std\_Types.h Std\_ReturnType

<span id="page-23-5"></span>**[SWS\_EthTrcv\_00027] Definition of imported datatypes of module EthTrcv** d

Rte\_Dem\_Type.h Dem\_EventStatusType

Mka.h Mka\_ConfidentialityOffsetType (DRAFT) Mka.h Mka\_MacSecConfigType (DRAFT) Mka.h Mka\_SakKeyPtrType (DRAFT) Mka.h Mka\_Stats\_Rx\_ScType (DRAFT) Mka.h Mka\_Stats\_Rx\_SecYType (DRAFT) Mka.h Mka\_Stats\_SecYType (DRAFT) Mka.h Mka\_Stats\_Tx\_ScType (DRAFT) Mka.h Mka\_Stats\_Tx\_SecYType (DRAFT)

Mka.h Mka\_ValidateFramesType (DRAFT)

24 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Std\_Types.h Std\_VersionInfoType

<span id="page-23-6"></span>**[SWS\_EthTrcv\_00098] Definition of datatype EthTrcv\_ConfigType** d

*Description* Implementation specific structure of the post build configuration

<span id="page-23-1"></span>**8.1 Imported types**

Mka

c*()*

c*()*

<span id="page-23-2"></span>**8.2 Type definitions**

<span id="page-23-3"></span>**8.2.1 EthTrcv\_ConfigType**

*Kind* Structure

*Available via* EthTrcv.h

<span id="page-23-4"></span>*Name* EthTrcv\_ConfigType

<span id="page-24-3"></span>0x01 Physical Ethernet connection established

<span id="page-24-4"></span>0x00 10MBIT Ethernet connection

0x01 100MBIT Ethernet connection

0x02 1000MBIT Ethernet connection

0x03 2500MBIT Ethernet Connection

<span id="page-24-0"></span>**8.2.2 EthTrcv\_LinkStateType**

*Name* EthTrcv\_LinkStateType

*Available via* Eth\_GeneralTypes.h

<span id="page-24-1"></span>**8.2.3 EthTrcv\_StateType**

*Name* EthTrcv\_StateType *Kind* Enumeration

*Available via* Eth\_GeneralTypes.h

<span id="page-24-2"></span>**8.2.4 EthTrcv\_BaudRateType**

*Name* EthTrcv\_BaudRateType

*Available via* Eth\_GeneralTypes.h

ETHTRCV\_BAUD\_ RATE\_10MBIT

ETHTRCV\_BAUD\_ RATE\_100MBIT

ETHTRCV\_BAUD\_ RATE\_1000MBIT

ETHTRCV\_BAUD\_ RATE\_2500MBIT

*Kind* Enumeration

debugging.

c*()*

c*()*

*Range*

c*()*

DOWN

ACTIVE

ETHTRCV\_LINK\_STATE\_

ETHTRCV\_LINK\_STATE\_

rate and duplex mode)

*Kind* Enumeration

<span id="page-24-5"></span>**[SWS\_EthTrcv\_00100] Definition of datatype EthTrcv\_LinkStateType** d

*Range* 0x00 No physical Ethernet connection established

plugged in and the transceivers on both ends negotiated the transmission parameters (i.e. baud

*Description* This type defines the Ethernet link state. The link state changes after an Ethernet cable gets

<span id="page-24-6"></span>**[SWS\_EthTrcv\_00101] Definition of datatype EthTrcv\_StateType** d

*Range* ETHTRCV\_STATE\_UNINIT 0x00 Driver is not yet configured

<span id="page-24-7"></span>**[SWS\_EthTrcv\_00102] Definition of datatype EthTrcv\_BaudRateType** d

*Description* This type defines the Ethernet baud rate. The baud rate gets either negotiated between the

25 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

connected transceivers or has to be configured.

ETHTRCV\_STATE\_INIT 0x01 Driver is configured

*Description* Status supervision used for Development Error Detection. The state shall be available for

<span id="page-25-4"></span>0x01 Full duplex Ethernet connection

<span id="page-25-3"></span>0x01 General wake up detected, no distinct reason supported by hardware.

supported by hardware.

supported by hardware.

0x08 Wake-up on data line (WUP = wake up pulse) detected while link is down of the

0x09 Wake-up on data line (WUR = wake up

Enabled is set to TRUE.

0xA Device internal transfer of wake-up on data

corresponding Ethernet hardware (e.g. PHY). Only available if EthTrcvWakeupSleepOn DatalineEnabled is set to TRUE.

request) detected while link is active of the used Ethernet hardware (e.g. PHY). Only available if EthTrcvWakeupSleepOnDataline

line from a neighboring PHY. Only possible if Ethernet hardware is compliant to OA TC10. Only available if EthTrcvWakeupSleepOn DatalineEnabled is set to TRUE.

0x05 Power on wake up detected. Available if supported by hardware.

by hardware.

0x03 Internal wake up detected. Available if supported by hardware.

<span id="page-25-0"></span>**8.2.5 EthTrcv\_DuplexModeType**

*Name* EthTrcv\_DuplexModeType

*Available via* Eth\_GeneralTypes.h

<span id="page-25-1"></span>**8.2.6 EthTrcv\_ WakeupModeType**

*Name* EthTrcv\_WakeupReasonType

ON

WUP

WUR

*Available via* Eth\_GeneralTypes.h

c*[\(SRS\\_Eth\\_00108\)](#page-15-1)*

ETHTRCV\_WUR\_ GENERAL

ETHTRCV\_WUR\_ INTERNAL

ETHTRCV\_WUR\_POWER\_

ETHTRCV\_WUR\_WODL\_

ETHTRCV\_WUR\_WODL\_

ETHTRCV\_WUR\_ TRANSFER

*Description* This type defines the transceiver wake up reasons.

*Kind* Enumeration

c*()*

*Range*

ETHTRCV\_DUPLEX\_ MODE\_HALF

ETHTRCV\_DUPLEX\_ MODE\_FULL

*Kind* Enumeration

<span id="page-25-5"></span>**[SWS\_EthTrcv\_00103] Definition of datatype EthTrcv\_DuplexModeType** d

*Range* 0x00 Half duplex Ethernet connection

connected transceivers or has to be configured.

*Description* This type defines the Ethernet duplex mode. The duplex mode gets either negotiated between the

<span id="page-25-2"></span>**[SWS\_EthTrcv\_00114] Definition of datatype EthTrcv\_WakeupReasonType** d

ETHTRCV\_WUR\_NONE 0x00 No wake up reason detected.

ETHTRCV\_WUR\_RESET 0x04 Reset wake up detected. Available if

ETHTRCV\_WUR\_PIN 0x06 Pin wake up detected. Available if supported

ETHTRCV\_WUR\_SYSERR 0x07 System error wake up detected. Available if

26 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-26-0"></span>**8.2.7 EthTrcv\_ PhyTestModeType**

*Name* EthTrcv\_PhyTestModeType

ETHTRCV\_

ETHTRCV\_ PHYTESTMODE\_1

ETHTRCV\_ PHYTESTMODE\_2

ETHTRCV\_ PHYTESTMODE\_3

ETHTRCV\_ PHYTESTMODE\_4

ETHTRCV\_ PHYTESTMODE\_5

*Description* Describes the possible PHY test modes

<span id="page-26-1"></span>**8.2.8 EthTrcv\_ PhyLoopbackModeType**

*Name* EthTrcv\_PhyLoopbackModeType

ETHTRCV\_

ETHTRCV\_ PHYLOOPBACK\_ INTERNAL

ETHTRCV\_ PHYLOOPBACK\_ EXTERNAL

ETHTRCV\_

*Available via* Eth\_GeneralTypes.h

c*[\(SRS\\_Eth\\_00117\)](#page-15-3)*

*Description* Describes the possible PHY loopback modes

PHYLOOPBACK\_NONE

PHYLOOPBACK\_REMOTE

*Kind* Enumeration

*Available via* Eth\_GeneralTypes.h

c*[\(SRS\\_Eth\\_00117\)](#page-15-3)*

*Range*

PHYTESTMODE\_NONE

*Kind* Enumeration

*Range*

<span id="page-26-2"></span>**[SWS\_EthTrcv\_91002] Definition of datatype EthTrcv\_PhyTestModeType** d

<span id="page-26-3"></span>**[SWS\_EthTrcv\_91004] Definition of datatype EthTrcv\_PhyLoopbackModeType** d

27 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-26-4"></span>0x00 normal operation

0x01 test transmitter droop

0x02 test master timing jitter

0x03 test slave timing jitter

<span id="page-26-5"></span>0x00 normal operation

0x01 internal loopback

0x02 external loopback

0x03 remote loopback

0x04 test transmitter distortion

0x05 test power spectral density (PSD) mask

<span id="page-27-0"></span>**8.2.9 EthTrcv\_ PhyTxModeType**

*Name* EthTrcv\_PhyTxModeType

*Available via* Eth\_GeneralTypes.h

c*[\(SRS\\_Eth\\_00117\)](#page-15-3)*

NORMAL

TX\_OFF

<span id="page-27-1"></span>**8.2.10 EthTrcv\_ CableDiagResultType**

*Name* EthTrcv\_CableDiagResultType

OK

ERROR

SHORT

OPEN

*Available via* Eth\_GeneralTypes.h

c*[\(SRS\\_Eth\\_00117\)](#page-15-3)*

PENDING

*Kind* Enumeration

ETHTRCV\_PHYTXMODE\_

ETHTRCV\_PHYTXMODE\_

ETHTRCV\_PHYTXMODE\_ SCRAMBLER\_OFF

ETHTRCV\_CABLEDIAG\_

ETHTRCV\_CABLEDIAG\_

ETHTRCV\_CABLEDIAG\_

ETHTRCV\_CABLEDIAG\_

ETHTRCV\_CABLEDIAG\_

ETHTRCV\_CABLEDIAG\_ WRONG\_POLARITY

*Description* Describes the results of the cable diagnostics.

*Description* Describes the possible PHY transmit modes

*Kind* Enumeration

*Range*

*Range*

<span id="page-27-2"></span>**[SWS\_EthTrcv\_91006] Definition of datatype EthTrcv\_PhyTxModeType** d

<span id="page-27-3"></span>**[SWS\_EthTrcv\_91008] Definition of datatype EthTrcv\_CableDiagResultType** d

28 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-27-4"></span>0x00 normal operation

0x01 transmitter disabled

0x02 scrambler disabled

<span id="page-27-5"></span>0x00 Cable diagnostic ok

0x01 Cable diagnostic failed

0x02 Short circuit detected

0x03 Open circuit detected

0x04 cable diagnostic is still running

physical-" lines

0x05 cable diagnostics has detected wrong polarity

of the "Ethernet physical+" or "Ethernet

<span id="page-28-5"></span>0x00 Carrier sence multiple access with collision

detection

0x01 Physical layer collision avoidance

<span id="page-28-7"></span>**[SWS\_EthTrcv\_91013]**{DRAFT} **Definition of datatype EthTrcv\_MacMethodType** d

*Description* This type defines the media access control type in half duplex. If ETHTRCV\_MAC\_TYPE\_PLCA is

configured, PLCA is supported and the parameters listed in ECUC\_EthTrcv\_00055 have to be

<span id="page-28-0"></span>**8.2.11 EthTrcv\_MacMethodType**

*Kind* Enumeration

*Range*

c*()*

c*()*

*Name* EthTrcv\_MacMethodType (draft)

PLCA

*Available via* Eth\_GeneralTypes.h

<span id="page-28-1"></span>**8.3 Function definitions**

*Service Name* EthTrcv\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthTrcv.h

*Syntax* void EthTrcv\_Init (

)

*Description* Initializes the Ethernet Transceiver Driver

sequence for the Ethernet hardware (PHY):

tion structure for subsequent API calls.c*[\(SRS\\_Eth\\_00039\)](#page-15-4)*

<span id="page-28-2"></span>**8.3.1 EthTrcv\_Init**

CSMA\_CD

configured.

ETHTRCV\_MAC\_TYPE\_

ETHTRCV\_MAC\_TYPE\_

**Tags:** atp.Status=draft

This is a list of functions provided for upper layer modules.

<span id="page-28-6"></span>**[SWS\_EthTrcv\_00028] Definition of API function EthTrcv\_Init** d

[const EthTrcv\\_ConfigType\\*](#page-23-4) CfgPtr

*Parameters (in)* CfgPtr Points to the implementation specific structure

• check for wake-up reasons according to [\[SWS\\_EthTrcv\\_00115\]](#page-29-5)

<span id="page-28-3"></span>**[SWS\_EthTrcv\_00029]**{DRAFT} dThe function shall store the access to the configura-

<span id="page-28-4"></span>**[SWS\_EthTrcv\_00203]** dThe function shall consider at least the following initialization

29 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

• initialize the PHY according to [\[SWS\\_EthTrcv\\_00035\]](#page-29-2)

[\[SWS\\_EthTrcv\\_00204\]](#page-29-3) and [\[SWS\\_EthTrcv\\_00205\]](#page-29-4).

• EthTrcvConnNeg (see [\[ECUC\\_EthTrcv\\_00025\]](#page-69-0))

• EthTrcvDuplexMode (see [\[ECUC\\_EthTrcv\\_00023\]](#page-69-1))

• EthTrcvMacLayerSpeed (see [\[ECUC\\_EthTrcv\\_00044\]](#page-70-0))

• EthTrcvMacLayerType (see [\[ECUC\\_EthTrcv\\_00035\]](#page-71-1))

• EthTrcvPhysLayerType (see [\[ECUC\\_EthTrcv\\_00024\]](#page-74-0))

parameter may be hardware-configured (e.g. pin strapping).

• EthTrcvSpeed (see [\[ECUC\\_EthTrcv\\_00022\]](#page-76-0)).

<span id="page-29-0"></span>**8.3.1.1 Initialization of OA TC10 PHYs**

[\[3\]](#page-12-6) specified sleep modec*[\(SRS\\_Eth\\_00039\)](#page-15-4)*

• EthTrcvMacLayerSubType (see [\[ECUC\\_EthTrcv\\_00043\]](#page-71-0))

c*[\(SRS\\_Eth\\_00039\)](#page-15-4)*

c*[\(SRS\\_Eth\\_00039\)](#page-15-4)*

all available configuration parameters:

• ensure that the PHY resides in a defined hardware state according to

<span id="page-29-5"></span>**[SWS\_EthTrcv\_00115]** dThe function shall check for wake-up reasons and propagate the corresponding wake-up source (see EthTrcvWakeupMap configuration [\[ECUC\\_-](#page-87-1) [EthTrcv\\_00027\]](#page-87-1)) to the EcuM by calling EcuM\_SetWakeupEvent.c*[\(SRS\\_Eth\\_00108\)](#page-15-1)*

<span id="page-29-3"></span>**[SWS\_EthTrcv\_00204]** dIf EthTrcvWakeupSleepOnDatalineEnabled is not configured, then the Ethernet Transceiver driver shall ensure within the function call of EthTrcv\_Init

<span id="page-29-2"></span>**[SWS\_EthTrcv\_00035]** dThe function shall initialize the Ethernet hardware (PHY) with

**Note:** Only available configuration parameter of Ethernet hardware (PHY) are considered by the Ethernet Transceiver driver initialization. The remaining configuration

<span id="page-29-1"></span>**[SWS\_EthTrcv\_00030]** dThe function shall change the state of the component from

<span id="page-29-7"></span>**[SWS\_EthTrcv\_00040]** dThe function shall check the access to the Ethernet transceiver. If the check fails, the function shall raise the production error ETHTRCV\_

<span id="page-29-4"></span>**[SWS\_EthTrcv\_00205]** dIf EthTrcvWakeupSleepOnDatalineEnabled is configured and no wake-up reason was detected, then the Ethernet Transceiver driver shall ensure within the call of EthTrcv\_Init that the Ethernet hardware (PHY) resides in the OA TC10

30 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

ETHTRCV\_STATE\_UNINIT to ETHTRCV\_STATE\_INIT.c*[\(SRS\\_Eth\\_00039\)](#page-15-4)*

E\_ACCESS otherwise pass the production error ETHTRCV\_E\_ACCESS.c*()*

<span id="page-29-6"></span>**[SWS\_EthTrcv\_00032]** d*EthTrcv\_Init()* shall be called during initialization.c*()*

that the Ethernet hardware (PHY) resides in a sleep mode.c*[\(SRS\\_Eth\\_00039\)](#page-15-4)*

<span id="page-30-1"></span>**[SWS\_EthTrcv\_00201]** dIf EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE and a wake-up reason was detected which relates to OA TC10 [\[3\]](#page-12-6) compatible Ethernet hardware (PHY), then the Ethernet hardware state (e.g. normal mode) shall be kept, since a wake-up arrived and the corresponding delay timer with EthTrcvSleep-

• OA TC10 related wake-up reasons are ETHTRCV\_WUR\_WODL\_WUP,

• If a wake-up was detected, the propagation of the wake-up to the upperlayers may need some processing time. A timer to delay a sleep execution is used to prevent the Ethernet hardware (PHY) to immediately execute a sleep request while the forwarding of the wake-up to all affected upperlayers (EcuM, EthSM, EthIf) has

<span id="page-30-2"></span>**[SWS\_EthTrcv\_00042] Definition of API function EthTrcv\_SetTransceiverMode** d

Driver

TrcvMode ETH\_MODE\_DOWN: disable the transceiver

to OA TC10

<span id="page-30-3"></span>**[SWS\_EthTrcv\_00163]** dIf EthTrcv\_SetTransceiverMode() is called and the internal cable diagnostic state is equal to ETHTRCV\_CABLEDIAG\_PENDING, the Ethernet

31 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Transceiver driver shall store the mode request per EthTrcv (TrcvIdx).c*()*

TrcvIdx Index of the transceiver within the context of the Transceiver

E\_NOT\_OK: Service denied

ETH\_MODE\_ACTIVE: enable the transceiver

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST: enable the transceiver and request to trigger a wake-up on the network, if the used PHY support such a feature. E.g. used for PHYs compliant

ETHTRCV\_WUR\_WODL\_WUR and ETHTRCV\_WUR\_TRANSFER.

ModeExecutionDelay shall be started.c*[\(SRS\\_Eth\\_00039\)](#page-15-4)*

**Note:**

not finished yet.

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

c*[\(SRS\\_Eth\\_00154\)](#page-15-5)*

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

<span id="page-30-0"></span>**8.3.2 EthTrcv\_SetTransceiverMode**

*Service Name* EthTrcv\_SetTransceiverMode

)

*Syntax* Std\_ReturnType EthTrcv\_SetTransceiverMode ( uint8 TrcvIdx, Eth\_ModeType TrcvMode

*Return value* Std\_ReturnType E\_OK: Service accepted

*Description* Enables / disables the indexed transceiver

**Note:** Furhter processing of the mode will be done when cable diagnostic has finished,

<span id="page-31-3"></span>**[SWS\_EthTrcv\_00043]** dThe function shall put the indexed transceiver in the specified mode according to the following specified requirements. Each time a new mode is entered which was previously requested by EthTrcv\_SetTransceiverMode, EthTrcv shall

<span id="page-31-5"></span>**[SWS\_EthTrcv\_00179]** dA new requested EthTrcv mode shall overwrite the last requested EthTrcv mode, except in case the last mode is ETH\_MODE\_ACTIVE\_WITH\_

**Note:** The Ethernet Transceiver driver store the requested mode per EthTrcv. The stored mode is used to re-trigger the requested mode in the context of the main func-

• A stored wake-up is repeated according to the available configuration (see Eth TrcvWakeupRequestNumberOfRepetitions and EthTrcvWakeUpRequestRepeti-

• A stored sleep request is repeated according the available configuration (Eth TrcvSleepRequestNumberOfRepetitions and EthTrcvSleepRequestRepetitionPe-

<span id="page-31-4"></span>**[SWS\_EthTrcv\_00117]** dIf the function is called with ETH\_MODE\_DOWN and EthTrcv WakeupSleepOnDatalineEnabled is not configured, it shall set the corresponding Ethernet Hardware (PHY) into a mode (e.g. sleep mode) where wakeups can be de-

<span id="page-31-2"></span>**[SWS\_EthTrcv\_00206]** dIf the function is called with ETH\_MODE\_DOWN and EthTrcv WakeupSleepOnDatalineEnabled is set to FALSE, the Ethernet Transceiver shall set the corresponding Ethernet Hardware (PHY) into a sleep mode without performing the

<span id="page-31-1"></span>**[SWS\_EthTrcv\_00180]** dIf the function is called with ETH\_MODE\_DOWN, EthTrcv WakeupSleepOnDatalineEnabled is set to TRUE, the Ethernet Transceiver driver has detected a pending wake-up and a corresponding delay timer with EthTrcvSleepMode ExecutionDelay is not running, the Ethernet Transceiver driver shall start a delay timer with EthTrcvSleepModeExecutionDelay and return with E\_OK.c*[\(SRS\\_Eth\\_00151\)](#page-15-6)*

**Note:** The further processing of the ETH\_MODE\_DOWN is done in the main function,

Rational for SWS\_EthTrcv\_00180: The delay of the execution for a sleep (ETH\_ MODE\_DOWN) should avoid the race condition, if a ETH\_MODE\_DOWN was requested while a wake-up of a neighboring PHY was received via a local wake-up connection (e.g. I/O pin). The EthSM shall be able to finish the shutdown process

32 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

call EthIf\_TrcvModeIndication latest during the next EthTrcv\_MainFunction.c*()*

WAKEUP\_REQUEST and the new mode is ETH\_MODE\_ACTIVE.c*()*

see SWS\_EthTrcv\_00162.

tionPeriod).

<span id="page-31-0"></span>**8.3.2.1 ETH\_MODE\_DOWN request**

sleep process according to OA TC10 [\[3\]](#page-12-6).c*()*

see [\[SWS\\_EthTrcv\\_00193\]](#page-63-2)

riod).

tected.c*()*

tion:

(transition from ETHSM\_STATE\_WAIT\_OFFLINE to ETHSM\_STATE\_OFFLINE), but the EthTrcv should delay the sleep processing, because it could be that EthSM request the network with COMM\_FULL\_COMMUNICATION again, due the pending wake-up, received via a local wake-up connection. An immediate execution of a sleep could bring the Ethernet hardware (PHY) to sleep, while the local wake-up request needs the Ethernet hardware (PHY) in normal state. A local received wake-up is handled as a passive communication request and will not bring the Ethernet hardware back to

<span id="page-32-2"></span>**[SWS\_EthTrcv\_00181]** dIf the function is called with ETH\_MODE\_DOWN, EthTrcv WakeupSleepOnDatalineEnabled is set to TRUE and the corresponding delay timer with EthTrcvSleepModeExecutionDelay is running, then the Ethernet Transceiver driver

**Note:** A running delay timer with EthTrcvSleepModeExecutionDelay inidicate that a sleep (ETH\_MODE\_DOWN) was already requested. Therefor no further handling for

<span id="page-32-3"></span>**[SWS\_EthTrcv\_00182]** dIf the function is called with ETH\_MODE\_DOWN, EthTrcv WakeupSleepOnDatalineEnabled is set to TRUE and the EthTrcv has not detected a pending wake-up (see SWS\_EthTrcv\_00180), the Ethernet hardware (PHY) is in another mode than sleep mode and has not already triggered a sleep request, the Ethernet Transceiver driver shall trigger a sleep request according to the specification of

**Note:** The Ethernet Transceiver driver is checking if the Ethernet hardware (PHY) has already entered the sleep mode to avoid to trigger the affected Ethernet hardware (PHY) again with a sleep request. This is needed, because the connected Ethernet ECUs trigger a sleep request may be in a different point in time (e.g. if using Ethernet switch port switching the executing of sleep request is delayed by EthIfSwitchOff PortTimeDelay). The Ethernet ECU which shutdown a bit earlier trigger the sleep request and bring the own Ethernet hardware (PHY) and the Ethernet hardware of the connected Ethernet ECUs to sleep mode. The Ethernet Transceiver driver of the ECU which shutdown a bit later detect that the affected Ethernet hardware (PHY) has already reached sleep mode. In this case, the Ethernet hardware (PHY) shall be left as

<span id="page-32-0"></span>**8.3.2.2 ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST or ETH\_MODE\_AC-**

<span id="page-32-1"></span>**[SWS\_EthTrcv\_00118]** dIf EthTrcv\_SetTransceiverMode() is called with parameter ETH\_MODE\_ACTIVE or ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST, EthTrcv WakeupSleepOnDatalineEnabled is not configured and the internal cable diagnostic state is different from ETHTRCV\_CABLEDIAG\_PENDING, the Ethernet Transceiver

• Check for wake-up reasons when entering the transceiver's active mode;

33 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

normal mode.

shall return with E\_OK.c*[\(SRS\\_Eth\\_00151\)](#page-15-6)*

OA TC10 (see [\[3\]](#page-12-6)).c*[\(SRS\\_Eth\\_00151\)](#page-15-6)*

it is and return from the function call.

**TIVE request**

driver shall:

the sleep request is needed.

• If no wake-up reason has been detected, the Ethernet transceiver shall send a

<span id="page-33-2"></span>**[SWS\_EthTrcv\_00207]** dIf EthTrcv\_SetTransceiverMode() is called with parameter ETH\_MODE\_ACTIVE or ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST, EthTrcv WakeupSleepOnDatalineEnabled set to FALSE and the internal cable diagnostic state is different from ETHTRCV\_CABLEDIAG\_PENDING, the Ethernet Transceiver driver

• Invoke the call-out *<EthTrcvWakeUpCallout>* function if configured.

• Invoke the call-out *<EthTrcvWakeUpCallout>* function if configured.

<span id="page-33-0"></span>**[SWS\_EthTrcv\_00183]** dIf the function is called with ETH\_MODE\_ACTIVE,

matically by the statemachine of the Ethernet hardware (PHY),

• Invoke the call-out *<EthTrcvWakeUpCallout>* function if configured.

EthTrcvWakeupSleepOnDatalineEnabled is TRUE and the internal cable diagnostic state is different from ETHTRCV\_CABLEDIAG\_PENDING, the Ethernet Transceiver

• Put the Ethernet hardware (PHY) to normal mode, if not already switched auto-

**Note:** A requested mode with ETH\_MODE\_ACTIVE indicate a passive wake-up. Thus, the Ethernet hardware was remotely woken up by the connected communication partner. In this case no wake-up shall be transmitted on the network. The Ethernet hardware (PHY) should be put to normal mode, due to a received wake-up according to the OA TC10 (see [\[3\]](#page-12-6)). But to increase the robustness for the communication, the Ethernet Transciever Driver shall check the current mode and bring the Ethernet hardware (PHY) to normal mode, if not done by the statemachine Ethernet hardware (PHY).

<span id="page-33-1"></span>**[SWS\_EthTrcv\_00184]** dIf the function is called with ETH\_MODE\_ACTIVE\_WITH\_

EthTrcvWakeupSleepOnDatalineEnabled is TRUE, the internal cable diagnostic state is different from ETHTRCV\_CABLEDIAG\_PENDING and EthTrcv does not currently perform wakeup repetition algorithm (see [\[SWS\\_EthTrcv\\_00194\]](#page-63-4)), the Ethernet

• trigger the Ethernet hardware (PHY) to transmit a wake-up on the network ac-

34 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

• invoke the call-out *<EthTrcvWakeUpCallout>* function if configured.

cording to the specification of OA TC10 (see [\[3\]](#page-12-6)),

wake-up symbol on the bus if configured;

• Put the Ethernet hardware (PHY) to normal mode,

c*[\(SRS\\_Eth\\_00108\)](#page-15-1)*

c*[\(SRS\\_Eth\\_00108\)](#page-15-1)*

c*[\(SRS\\_Eth\\_00108\)](#page-15-1)*

WAKEUP\_REQUEST,

Transceiver driver shall:

c*[\(SRS\\_Eth\\_00108,](#page-15-1) [SRS\\_Eth\\_00154\)](#page-15-5)*

driver shall:

shall:

**Note:** A requested mode with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST indicate an active wake-up. This would result in a trigger of a wake-up on the network

Comment on [\[SWS\\_EthTrcv\\_00183\]](#page-33-0) and [\[SWS\\_EthTrcv\\_00184\]](#page-33-1): In case of former requested mode was ETH\_MODE\_DOWN and new mode is ETH\_MODE\_ ACTIVE or ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST all actions regarding sleep handling will no longer be processed (refer to [\[SWS\\_EthTrcv\\_00193\]](#page-63-2),

Independent of the former mode when ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_RE-QUEST is requested also the number of wakeup repetions will start from beginning

<span id="page-34-3"></span>**[SWS\_EthTrcv\_00044]** dIf development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function

<span id="page-34-4"></span>**[SWS\_EthTrcv\_00045]** dIf development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise

<span id="page-34-6"></span>**[SWS\_EthTrcv\_00094]** dIf the transceiver is already in the requested mode E\_OK shall

<span id="page-34-7"></span>**[SWS\_EthTrcv\_00104]** dEthTrcv\_SetTransceiverMode() shall check the access to the Ethernet transceiver. If the check fails, the function shall raise the production error ETHTRCV\_E\_ACCESS and return E\_NOT\_OK, otherwise pass the production error

<span id="page-34-5"></span>**[SWS\_EthTrcv\_00047]** d*EthTrcv\_Init()* shall be called before

<span id="page-34-2"></span>**[SWS\_EthTrcv\_00048] Definition of API function EthTrcv\_GetTransceiverMode** d

5

35 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

and putting the Ethernet hardware (PHY) implicitely to normal mode.

[\[SWS\\_EthTrcv\\_00194\]](#page-63-4), [\[SWS\\_EthTrcv\\_00195\]](#page-63-5)).

shall raise the development error ETHTRCV\_E\_UNINIT.c*()*

the development error ETHTRCV\_E\_INV\_TRCV\_IDX.c*()*

be returned and no development error shall be raised.c*()*

ETHTRCV\_E\_ACCESS and return E\_OK.c*()*

*EthTrcv\_SetTransceiverMode()*.c*()*

<span id="page-34-1"></span>**8.3.3 EthTrcv\_GetTransceiverMode**

*Service Name* EthTrcv\_GetTransceiverMode

)

*Service ID [hex]* 0x04

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType EthTrcv\_GetTransceiverMode ( uint8 TrcvIdx,

Eth\_ModeType\* TrcvModePtr

(refer to [\[SWS\\_EthTrcv\\_00196\]](#page-63-3)).

<span id="page-34-0"></span>**8.3.2.3 Error handling**

ETH\_MODE\_ACTIVE: the transceiver is enable

E\_NOT\_OK: transceiver could not be initialized

4

<span id="page-35-2"></span>**[SWS\_EthTrcv\_00049]** dThe function shall read the current transceiver mode of the Ethernet hardware (PHY), whereby ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_RE-

<span id="page-35-3"></span>**[SWS\_EthTrcv\_00050]** dIf development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function

<span id="page-35-4"></span>**[SWS\_EthTrcv\_00051]** dIf development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise

<span id="page-35-5"></span>**[SWS\_EthTrcv\_00052]** dIf development error detection is enabled: the function shall check the parameter TrcvModePtr for being valid. If the check fails, the function shall

<span id="page-35-6"></span>**[SWS\_EthTrcv\_00054]** d*EthTrcv\_Init()* shall be called before

<span id="page-35-1"></span>**[SWS\_EthTrcv\_91012] Definition of API function EthTrcv\_GetBusWuReason** d

[EthTrcv\\_WakeupReasonType\\*](#page-25-3) WakeupReasonPtr

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

5

36 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Transceiver Driver

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Transceiver Driver

*Parameters (out)* TrcvModePtr ETH\_MODE\_DOWN: the transceiver is disabled

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the state of the indexed transceiver

QUEST shall always be returned as ETH\_MODE\_ACTIVE.c*()*

shall raise the development error ETHTRCV\_E\_UNINIT.c*()*

the development error ETHTRCV\_E\_INV\_TRCV\_IDX.c*()*

*Syntax* Std\_ReturnType EthTrcv\_GetBusWuReason ( uint8 TrcvIdx,

raise the development error ETHTRCV\_E\_PARAM\_POINTER.c*()*

*Reentrancy* Non Reentrant

*Parameters (inout)* None

*Available via* EthTrcv.h

*EthTrcv\_GetTransceiverMode()*.c*()*

<span id="page-35-0"></span>**8.3.4 EthTrcv\_GetBusWuReason**

*Service Name* EthTrcv\_GetBusWuReason

)

*Service ID [hex]* 0x17

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

c*()*

4 *Parameters (out)* WakeupReasonPtr Pointer to structure of least recent wakeup event, which was

<span id="page-36-1"></span>**[SWS\_EthTrcv\_00186]** dThe function EthTrcv\_GetBusWuReason shall read the stored wake-up reason and provide the information in WakeupReasonPtr.c*[\(SRS\\_Eth\\_-](#page-15-2)*

<span id="page-36-3"></span>**[SWS\_EthTrcv\_00187]** dIf development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function

<span id="page-36-4"></span>**[SWS\_EthTrcv\_00188]** dIf development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise

<span id="page-36-5"></span>**[SWS\_EthTrcv\_00189]** dIf development error detection is enabled: the function shall check the parameter TrcvModePtr for being valid. If the check fails, the function shall

<span id="page-36-6"></span>**[SWS\_EthTrcv\_00190]** dThe function shall be pre compile time configurable On/Off by the configuration parameter: EthTrcvGetBusWuReasonApi [\[ECUC\\_EthTrcv\\_00061\]](#page-90-0).c

<span id="page-36-2"></span>**[SWS\_EthTrcv\_00134] Definition of API function EthTrcv\_CheckWakeup** d

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Transceiver Driver

5

37 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

E\_NOT\_OK: The function could not be successfully executed

*Return value* Std\_ReturnType E\_OK: The function has been successfully executed

been accepted.

been accepted.

*Return value* Std\_ReturnType E\_OK: PHY wake up reason request has

*Description* This function returns the least recent wakeup reasons.

shall raise the development error ETHTRCV\_E\_UNINIT.c*()*

the development error ETHTRCV\_E\_INV\_TRCV\_IDX.c*()*

raise the development error ETHTRCV\_E\_PARAM\_POINTER.c*()*

*Available via* EthTrcv.h

<span id="page-36-0"></span>**8.3.5 EthTrcv\_CheckWakeup**

*Service ID [hex]* 0x0f

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* EthTrcv\_CheckWakeup

)

*Syntax* Std\_ReturnType EthTrcv\_CheckWakeup ( uint8 TrcvIdx

c*[\(SRS\\_Eth\\_00107\)](#page-15-2)*

*[00107\)](#page-15-2)*

*()*

detected by the Ethernet PHY

E\_NOT\_OK: PHY wake up reason request has not

4

<span id="page-37-0"></span>**[SWS\_EthTrcv\_00135]** dIf EthTrcvWakeUpSupport is set to ETHTRCV\_WAKEUP\_ BY\_INTERRUPT or ETHTRCV\_WAKEUP\_BY\_POLLING, the function EthTrcv\_Check Wakeup() shall check if a wake up has been detected and if yes propagate the corresponding wake up source (see EthTrcvWakeupMap configuration [\[ECUC\\_EthTrcv\\_-](#page-87-1)

<span id="page-37-2"></span>**[SWS\_EthTrcv\_00202]** dIf the function EthTrcv\_CheckWakeup() is called, EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE, a wake-up reason which relates to OA TC10 [\[3\]](#page-12-6) compliant Ethernet hardware (PHY) was detected (ETHTRCV\_WUR\_WODL\_WUP, ETHTRCV\_WUR\_WODL\_WUR or ETHTRCV\_WUR\_TRANSFER) and EthTrcvWakeUpSupport is to ETHTRCV\_WAKEUP\_BY\_ASYNCHRONOUS\_CHECK, ETHTRCV\_WAKEUP\_BY\_INTERRUPT or ETHTRCV\_WAKEUP\_BY\_POLLING, then the Ethernet Transceiver driver shall start a delay timer with EthTrcvSleepModeExecu-

• A wake-up has to be propagated to the affected upper layer (EcuM, EthSM, EthIf). As long as EthIf is not aware of the detected wake-up, EthIf attempts to ensure that the requested communication mode matches to the current Ethernet hardware (PHY, Ethernet port) state. In case a wake-up for OA TC10 compliant Ethernet hardware (PHY) arrives, the PHY transits to a normal mode (ETH\_MODE\_ACTIVE). Thus, EthIf may detect a mismatch between the current requested mode (ETH\_MODE\_DOWN) and the current PHY state (ETH\_MODE\_ACTIVE) and re-triggers the PHY to transit back to sleep mode. To avoid this, a timer to delay the sleep mode execution is started. As long as the timer is running, the Ethernet transceiver driver will not execute a requested

• If ETHTRCV\_WAKEUP\_BY\_ASYNCHRONOUS\_CHECK is configured, then the timer to delay a sleep execution may be started twice. First start in the context of this function and second start in the context of the EthTrcv\_Mainfunction where

<span id="page-37-1"></span>**[SWS\_EthTrcv\_00185]** dIf the function EthTrcv\_CheckWakeup() is called and EthTrcv WakeUpSupport is set to ETHTRCV\_WAKEUP\_BY\_ASYNCHRONOUS\_CHECK, the Ethernet Transceiver Driver shall store the request to asynchronously check for a wakeup of used Ethernet hardware (e.g. the OA TC10 compliant PHY) in the context of the

**Note:** Asychronous check for a wake-up could be used for Ethernet switches, due to the time consumption to read out all Ethernet switch ports of an Ethernet switch. E.g. the Ethernet switch is signaled that an interrupt of one or more of its Ethernet switch

38 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

the check for wake-up reasons is performed.

EthTrcv\_MainFunction.c*[\(SRS\\_Eth\\_00108,](#page-15-1) [SRS\\_Eth\\_00107\)](#page-15-2)*

[00027\]](#page-87-1)) to the EcuM by calling EcuM\_SetWakeupEvent.c*[\(SRS\\_Eth\\_00107\)](#page-15-2)*

*Description* Service is called by EthIf in case a wake-up interrupt is detected.

*Available via* EthTrcv.h

tionDelay.c*[\(SRS\\_Eth\\_00107\)](#page-15-2)*

sleep mode.

c*()*

**Note:**

ports occurred. The corresponding host ECU (ECU that maintain an Ethernet switch) has to read out all registers of the cooresponding PHYs, to check which PHYs signaled the interrupt and the reason for the interrupt. This could be done in the context of the EthTrcv\_MainFunction() asynchronously (and NOT synchronously in the context of Eth Trcv\_CheckWakeup() ) to support timing constraints regarding runtime of the host ECU.

<span id="page-38-4"></span>**[SWS\_EthTrcv\_00137]** dIf development error detection is enabled: The function Eth Trcv\_CheckWakeup() shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error ETHTRCV\_E\_UNINIT.c

<span id="page-38-5"></span>**[SWS\_EthTrcv\_00138]** dIf development error detection is enabled: The function Eth Trcv\_CheckWakeup() shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHTRCV\_E\_INV\_TRCV\_IDX.c*()*

<span id="page-38-6"></span>**[SWS\_EthTrcv\_00140]** d*EthTrcv\_Init()* shall be called before *EthTrcv\_Check*

<span id="page-38-1"></span>**[SWS\_EthTrcv\_00055] Definition of API function EthTrcv\_StartAutoNegotiation** d

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Description* Restarts the negotiation of the transmission parameters used by the indexed transceiver

<span id="page-38-2"></span>**[SWS\_EthTrcv\_00056]** dThe function shall restart the automatic negotiation of the transmission parameters used by the indexed transceiver if the internal cable diagnostic state is different from ETHTRCV\_CABLEDIAG\_PENDING. Otherwise, the API

<span id="page-38-3"></span>**[SWS\_EthTrcv\_00057]** dIf development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function

39 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Transceiver Driver

E\_NOT\_OK: transceiver could not be initialized

*()*

*Wakeup()*.c*()*

<span id="page-38-0"></span>**8.3.6 EthTrcv\_StartAutoNegotiation**

*Service Name* EthTrcv\_StartAutoNegotiation

)

*Return value* Std\_ReturnType E\_OK: success

shall raise the development error ETHTRCV\_E\_UNINIT.c*()*

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

shall return with E\_NOT\_OK.c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthTrcv\_StartAutoNegotiation ( uint8 TrcvIdx

<span id="page-39-4"></span>**[SWS\_EthTrcv\_00058]** dIf development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise

<span id="page-39-2"></span>**[SWS\_EthTrcv\_00059]** dThe function shall be pre compile time configurable On/Off by the configuration parameter: EthTrcvStartAutoNegotiationApi [\[ECUC\\_EthTrcv\\_00008\]](#page-93-0)

<span id="page-39-5"></span>**[SWS\_EthTrcv\_00060]** d*EthTrcv\_Init()* shall be called before *EthTrcv\_StartAutoNego-*

<span id="page-39-6"></span>**[SWS\_EthTrcv\_00088]** d*EthTrcv\_StartAutoNegotiation()* shall not be called or required

<span id="page-39-3"></span>**[SWS\_EthTrcv\_91025] Definition of API function EthTrcv\_TransceiverLinkState**

Driver

If EthTrcvPhysLayerType is not set to TRCV\_PHYS\_LAYER\_TYPE\_10BASE\_T1S, the

<span id="page-39-7"></span>**[SWS\_EthTrcv\_00151]** dThe function shall start link training of the indexed transceiver

40 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

• the requested link state is ETHTRCV\_LINK\_STATE\_ACTIVE and

LinkState The link state of a physical connection.

TrcvIdx Index of the transceiver within the context of the Transceiver

E\_NOT\_OK: The request has not been accepted

the development error ETHTRCV\_E\_INV\_TRCV\_IDX.c*()*

by an upper layer BSW software component.c*()*

<span id="page-39-0"></span>**8.3.7 EthTrcv\_TransceiverLinkStateRequest**

*Service Name* EthTrcv\_TransceiverLinkStateRequest

)

<span id="page-39-1"></span>**8.3.7.1 Point to point network topology**

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

*Sync/Async* Asynchronous

*tiation()*.c*()*

**Request** d

*Parameters (in)*

c*()*

if:

and EthTrcvEnablePLCA [\[ECUC\\_EthTrcv\\_00055\]](#page-89-0).c*[\(SRS\\_Eth\\_00149\)](#page-15-7)*

*Syntax* Std\_ReturnType EthTrcv\_TransceiverLinkStateRequest (

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

*Description* Request the given link state for the given transceiver

following requirements of this subsection have to be applied:

[EthTrcv\\_LinkStateType](#page-24-3) LinkState

uint8 TrcvIdx,

• the internal cable diagnostic state is different from ETHTRCV\_CABLEDIAG\_

• EthTrcvConnNeg is set to TRCV\_CONN\_NEG\_MASTER or TRCV\_CONN\_

If EthTrcvConnNeg is set to TRCV\_CONN\_NEG\_SLAVE, the indexed transceiver shall

<span id="page-40-7"></span>**[SWS\_EthTrcv\_00165]** dIf EthTrcv\_TransceiverLinkStateRequest() is called and the internal cable diagnostic state is ETHTRCV\_CABLEDIAG\_PENDING, the Ethernet Transceiver driver shall store the link state request per Ethernet transceiver and pro-

<span id="page-40-4"></span>**[SWS\_EthTrcv\_00152]** dThe function shall stop link training of the indexed transceiver, if the requested link state is ETHTRCV\_LINK\_STATE\_DOWN and EthTrcvConnNeg is

<span id="page-40-5"></span>**[SWS\_EthTrcv\_00153]** dThe function shall put the link down of the indexed transceiver,

<span id="page-40-6"></span>**[SWS\_EthTrcv\_00154]** dIf the Ethernet transceiver is already in the requested link

If EthTrcvPhysLayerType is set to TRCV\_PHYS\_LAYER\_TYPE\_10BASE\_T1S, the fol-

<span id="page-40-2"></span>**[SWS\_EthTrcv\_00197]**{DRAFT} dIf EthTrcvPhysLayerType is set to TRCV\_PHYS\_LAYER\_TYPE\_10BASE\_T1S, the function shall internally store

<span id="page-40-3"></span>**[SWS\_EthTrcv\_00061] Definition of API function EthTrcv\_GetLinkState** d

[EthTrcv\\_LinkStateType\\*](#page-24-3) LinkStatePtr

5

41 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

be put in a state to wait for the link training of the link partner.c*()*

set to TRCV\_CONN\_NEG\_MASTER or TRCV\_CONN\_NEG\_AUTO.c*()*

state, E\_OK shall be returned and no development error shall be raised.c*()*

if the requested link state is ETHTRCV\_LINK\_STATE\_DOWN.c*()*

lowing requirement of this subsection has to be applied:

*Syntax* Std\_ReturnType EthTrcv\_GetLinkState ( uint8 TrcvIdx,

**Note:** this state is needed in context of *EthTrcv\_GetLinkState()*.

the requested link state and return E\_OK.c*()*

<span id="page-40-1"></span>**8.3.8 EthTrcv\_GetLinkState**

*Service ID [hex]* 0x06

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthTrcv\_GetLinkState

)

ceed as specified in [\[SWS\\_EthTrcv\\_00162\]](#page-21-2).c*()*

PENDING and

NEG\_AUTO.

<span id="page-40-0"></span>**8.3.7.2 Bus topology**

ETHTRCV\_LINK\_STATE\_ACTIVE: transceiver is connected

E\_NOT\_OK: transceiver could not be initialized

4 *Parameters (in)* TrcvIdx Index of the transceiver within the context of the Transceiver Driver

*Parameters (out)* LinkStatePtr ETHTRCV\_LINK\_STATE\_DOWN: transceiver is disconnected

<span id="page-41-2"></span>**[SWS\_EthTrcv\_00063]** dIf development error detection is enabled: the function shall check that the service EthTrcv\_Init() was previously called. If the check fails, the func-

<span id="page-41-3"></span>**[SWS\_EthTrcv\_00064]** dIf development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise

<span id="page-41-4"></span>**[SWS\_EthTrcv\_00065]** dIf development error detection is enabled: the function shall check the parameter LinkStatePtr for being valid. If the check fails, the function shall

<span id="page-41-5"></span>**[SWS\_EthTrcv\_00066]** dThe function shall be pre compile time configurable On/Off by the configuration parameter: EthTrcvGetLinkStateApi [\[ECUC\\_EthTrcv\\_00009\]](#page-90-1).c*()*

<span id="page-41-6"></span>**[SWS\_EthTrcv\_00067]** d*EthTrcv\_Init()* shall be called before *EthTrcv\_GetLinkState()*.c

If EthTrcvPhysLayerType is not set to TRCV\_PHYS\_LAYER\_TYPE\_10BASE\_T1S, the

<span id="page-41-1"></span>**[SWS\_EthTrcv\_00062]** dThe function shall read the current transceiver link state, ex-

If EthTrcvWakeupSleepOnDatalineEnabled set to TRUE and the Ethernet Transceiver Driver detect that a sleep process is performed for the given TrcvIdx, then ETHTRCV\_

**Note:** OA TC10 compliant Ethernet hardware is not able to transfer data on the date line, if a sleep process is performed. In that case a link down is reported to the upper

42 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

*Parameters (inout)* None

*Available via* EthTrcv.h

c*()*

*()*

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the link state of the indexed transceiver

tion shall raise the development error ETHTRCV\_E\_UNINIT.c*()*

raise the development error ETHTRCV\_E\_PARAM\_POINTER.c*()*

the development error ETHTRCV\_E\_INV\_TRCV\_IDX.c*()*

following requirement of this subsection has to be applied:

LINK\_STATE\_DOWN shall be returned.c*[\(SRS\\_Eth\\_00040\)](#page-15-8)*

layer, to indicate that communication is not possible on data line.

<span id="page-41-0"></span>**8.3.8.1 Point to point network topology**

pect for the following condition:

If EthTrcvPhysLayerType is set to TRCV\_PHYS\_LAYER\_TYPE\_10BASE\_T1S, the fol-

<span id="page-42-4"></span>**[SWS\_EthTrcv\_00198]**{DRAFT} dThe function shall check the access to the Ethernet PHY to read the link register. If the check fails, the function shall raise the production error ETHTRCV\_E\_ACCESS return E\_NOT\_OK and state

<span id="page-42-5"></span>**[SWS\_EthTrcv\_00199]**{DRAFT} dThe function shall return the stored requested state given by a previous call of *EthTrcv\_TransceiverLinkStateRequest()* (see [\[SWS\\_EthTrcv\\_00197\]](#page-40-2)) and return E\_OK. If *EthTrcv\_TransceiverLinkStateRequest()* was not called before, ETHTRCV\_LINK\_STATE\_DOWN shall be returned with E\_OK.c

<span id="page-42-6"></span>**[SWS\_EthTrcv\_00200]**{DRAFT} dIf the PHY register indicates a link up, the function shall additionally read the PLCA Status register of the PHY. If the PLCA mode is not active, the Ethernet transceiver driver shall report a runtime error

**Note:** In case of head-node failure, the client node will switch the media access mode

ETHTRCV\_E\_MDI\_COMMUNICATION and return E\_NOT\_OK.c*()*

from PLCA to CSMA/CD. Thus, the client node is still able to communicate.

<span id="page-42-2"></span>**[SWS\_EthTrcv\_00068] Definition of API function EthTrcv\_GetBaudRate** d

[EthTrcv\\_BaudRateType\\*](#page-24-4) BaudRatePtr

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Parameters (out)* BaudRatePtr ETHTRCV\_BAUD\_RATE\_10MBIT: 10MBit connection

<span id="page-42-3"></span>**[SWS\_EthTrcv\_00069]** dThe function shall read the current transceiver baud rate.c*()*

43 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Transceiver Driver

ETHTRCV\_BAUD\_RATE\_100MBIT: 100MBit connection ETHTRCV\_BAUD\_RATE\_1000MBIT: 1000MBit connection ETHTRCV\_BAUD\_RATE\_2500MBIT: 2500MBit connection

E\_NOT\_OK: transceiver could not be initialized

lowing requirements of this subsection have to be applied:

<span id="page-42-0"></span>**8.3.8.2 Bus topology**

*()*

ETHTRCV\_LINK\_STATE\_DOWN.c*()*

<span id="page-42-1"></span>**8.3.9 EthTrcv\_GetBaudRate**

*Service ID [hex]* 0x07

*Parameters (inout)* None

*Available via* EthTrcv.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthTrcv\_GetBaudRate

)

*Syntax* Std\_ReturnType EthTrcv\_GetBaudRate ( uint8 TrcvIdx,

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the baud rate of the indexed transceiver

<span id="page-43-2"></span>**[SWS\_EthTrcv\_00070]** dIf development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function

<span id="page-43-3"></span>**[SWS\_EthTrcv\_00071]** dIf development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise

<span id="page-43-4"></span>**[SWS\_EthTrcv\_00072]** dIf development error detection is enabled: the function shall check the parameter BaudRatePtr for being valid. If the check fails, the function shall

<span id="page-43-5"></span>**[SWS\_EthTrcv\_00073]** dThe function shall be pre compile time configurable On/Off by the configuration parameter: EthTrcvGetBaudRateApi [\[ECUC\\_EthTrcv\\_00010\]](#page-89-1).c*()*

<span id="page-43-6"></span>**[SWS\_EthTrcv\_00074]** d*EthTrcv\_Init()* shall be called before

<span id="page-43-9"></span>**[SWS\_EthTrcv\_00089]** d*EthTrcv\_GetBaudRate()* shall not be called or required by an

<span id="page-43-1"></span>**[SWS\_EthTrcv\_00075] Definition of API function EthTrcv\_GetDuplexMode** d

[EthTrcv\\_DuplexModeType\\*](#page-25-4) DuplexModePtr

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Parameters (out)* DuplexModePtr ETHTRCV\_DUPLEX\_MODE\_HALF: half duplex connections

<span id="page-43-7"></span>**[SWS\_EthTrcv\_00076]** dThe function shall read the current transceiver duplex mode.c

<span id="page-43-8"></span>**[SWS\_EthTrcv\_00077]** dIf development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function

44 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Transceiver Driver

ETHTRCV\_DUPLEX\_MODE\_FULL: full duplex connection

E\_NOT\_OK: transceiver could not be initialized

shall raise the development error ETHTRCV\_E\_UNINIT.c*()*

the development error ETHTRCV\_E\_INV\_TRCV\_IDX.c*()*

*EthTrcv\_GetBaudRate()*.c*()*

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Available via* EthTrcv.h

c*()*

*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

upper layer BSW software component.c*()*

<span id="page-43-0"></span>**8.3.10 EthTrcv\_GetDuplexMode**

*Service Name* EthTrcv\_GetDuplexMode

)

*Syntax* Std\_ReturnType EthTrcv\_GetDuplexMode ( uint8 TrcvIdx,

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the duplex mode of the indexed transceiver

shall raise the development error ETHTRCV\_E\_UNINIT.c*()*

raise the development error ETHTRCV\_E\_PARAM\_POINTER.c*()*

<span id="page-44-3"></span>**[SWS\_EthTrcv\_00078]** dIf development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise

<span id="page-44-4"></span>**[SWS\_EthTrcv\_00079]** dIf development error detection is enabled: the function shall check the parameter DuplexModePtr for being valid. If the check fails, the function shall

<span id="page-44-5"></span>**[SWS\_EthTrcv\_00080]** dThe function shall be pre compile time configurable On/Off by the configuration parameter: EthTrcvGetDuplexModeApi [\[ECUC\\_EthTrcv\\_00011\]](#page-90-2).c*()*

<span id="page-44-6"></span>**[SWS\_EthTrcv\_00081]** d*EthTrcv\_Init()* shall be called before

<span id="page-44-7"></span>**[SWS\_EthTrcv\_00090]** d*EthTrcv\_GetDuplexMode()* shall not be called or required by

<span id="page-44-2"></span>**[SWS\_EthTrcv\_91003] Definition of API function EthTrcv\_SetPhyTestMode** d

Mode Test mode to be activated

<span id="page-44-8"></span>**[SWS\_EthTrcv\_00166]** dIf the internal cable diagnostic state is ETHTRCV\_CABLE-

<span id="page-44-1"></span>**[SWS\_EthTrcv\_00147]** dIf development error detection is enabled: the function Eth Trcv\_SetPhyTestMode() shall check the parameter Mode for being supported by the hardware. If the check fails, the function shall raise the development error ETHTRCV\_

<span id="page-44-9"></span>**[SWS\_EthTrcv\_00169]** dThe function shall be pre compile time configurable On/Off by the configuration parameter EthTrcvSetPhyTestModeApi [\[ECUC\\_EthTrcv\\_00047\]](#page-92-0).c*()*

45 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

E\_NOT\_OK: The request has not been accepted.

[EthTrcv\\_PhyTestModeType](#page-26-4) Mode

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

DIAG\_PENDING, EthTrcv\_SetPhyTestMode() shall return E\_NOT\_OK.c*()*

the development error ETHTRCV\_E\_INV\_TRCV\_IDX.c*()*

*EthTrcv\_GetDuplexMode()*.c*()*

an upper layer BSW software component.c*()*

<span id="page-44-0"></span>**8.3.11 EthTrcv\_SetPhyTestMode**

*Service Name* EthTrcv\_SetPhyTestMode

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

c*[\(SRS\\_Eth\\_00117\)](#page-15-3)*

*Parameters (in)*

*Sync/Async* Synchronous

)

*Description* Activates a given test mode.

E\_NOT\_SUPPORTED.c*[\(SRS\\_Eth\\_00117\)](#page-15-3)*

*Syntax* Std\_ReturnType EthTrcv\_SetPhyTestMode ( uint8 TrcvIdx,

raise the development error ETHTRCV\_E\_PARAM\_POINTER.c*()*

<span id="page-45-0"></span>**8.3.12 EthTrcv\_SetPhyLoopbackMode**

*Service Name* EthTrcv\_SetPhyLoopbackMode

)

*Description* Activates a given loopback mode.

ETHTRCV\_E\_NOT\_SUPPORTED.c*[\(SRS\\_Eth\\_00117\)](#page-15-3)*

*Syntax* Std\_ReturnType EthTrcv\_GetPhySignalQuality ( uint8 TrcvIdx,

uint32\* SignalQualityPtr

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Parameters (out)* SignalQualityPtr Pointer to the memory where the signal quality shall be stored. 5

46 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Transceiver Driver

<span id="page-45-1"></span>**8.3.13 EthTrcv\_GetPhySignalQuality**

*Service Name* EthTrcv\_GetPhySignalQuality

)

*Service ID [hex]* 0x10

*Parameters (inout)* None

*Sync/Async* Synchronous

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

c*[\(SRS\\_Eth\\_00117\)](#page-15-3)*

*Parameters (in)*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType EthTrcv\_SetPhyLoopbackMode ( uint8 TrcvIdx,

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

[EthTrcv\\_PhyLoopbackModeType](#page-26-5) Mode

Mode Loopback mode to be activated

<span id="page-45-5"></span>**[SWS\_EthTrcv\_00167]** dIf the internal cable diagnostic state is ETHTRCV\_CABLE-DIAG\_PENDING, the EthTrcv\_SetPhyLoopbackMode() shall return E\_NOT\_OK.c*()*

<span id="page-45-2"></span>**[SWS\_EthTrcv\_00149]** dIf development error detection is enabled: the function Eth Trcv\_SetPhyLoopbackMode shall check the parameter Mode for being supported by the hardware. If the check fails, the function shall raise the development error

<span id="page-45-3"></span>**[SWS\_EthTrcv\_91001] Definition of API function EthTrcv\_GetPhySignalQuality** d

d

<span id="page-45-4"></span>**[SWS\_EthTrcv\_91005] Definition of API function EthTrcv\_SetPhyLoopbackMode**

TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

E\_NOT\_OK: The request has not been accepted.

E\_NOT\_OK: The request has not been accepted.

4

<span id="page-46-1"></span>**[SWS\_EthTrcv\_91007] Definition of API function EthTrcv\_SetPhyTxMode** d

TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

E\_NOT\_OK: The request has not been accepted

Mode Transmission mode to be activated

<span id="page-46-3"></span>**[SWS\_EthTrcv\_00168]** dIf the internal cable diagnostic state is ETHTRCV\_CABLE-

<span id="page-46-2"></span>**[SWS\_EthTrcv\_00148]** dIf development error detection is enabled: the function Eth Trcv\_SetPhyTxMode shall check the parameter Mode for being supported by the hardware. If the check fails, the function shall raise the development error ETHTRCV\_E\_

47 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

DIAG\_PENDING, the EthTrcv\_SetPhyTxMode shall return E\_NOT\_OK.c*()*

*Return value* Std\_ReturnType E\_OK: The request has been accepted

*Description* Obtains the current signal quality of the link of the indexed transceiver

[EthTrcv\\_PhyTxModeType](#page-27-4) Mode

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

*Available via* EthTrcv.h

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

c*[\(SRS\\_Eth\\_00117\)](#page-15-3)*

NOT\_SUPPORTED.c*()*

*Parameters (in)*

*Sync/Async* Synchronous

<span id="page-46-0"></span>**8.3.14 EthTrcv\_SetPhyTxMode**

*Service Name* EthTrcv\_SetPhyTxMode

)

*Description* Activates a given transmission mode.

*Syntax* Std\_ReturnType EthTrcv\_SetPhyTxMode ( uint8 TrcvIdx,

c*[\(SRS\\_Eth\\_00117\)](#page-15-3)*

<span id="page-47-0"></span>**8.3.15 EthTrcv\_ RunCableDiagnostic**

*Service Name* EthTrcv\_RunCableDiagnostic

)

<span id="page-47-1"></span>**8.3.16 EthTrcv\_GetCableDiagnosticsResult**

*Service Name* EthTrcv\_GetCableDiagnosticsResult

)

*Service ID [hex]* 0x14

*Parameters (inout)* None

*Available via* EthTrcv.h

c*[\(SRS\\_Eth\\_00117\)](#page-15-3)*

*Sync/Async* Synchronous

*Service ID [hex]* 0x16

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

c*()*

[00054\]](#page-89-2).c*()*

**Result** d

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType EthTrcv\_RunCableDiagnostic ( uint8 TrcvIdx

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value* Std\_ReturnType E\_OK: The trigger has been accepted.

*Syntax* Std\_ReturnType EthTrcv\_GetCableDiagnosticsResult (

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

*Description* Retrieves the cable diagnostics result of a given transceiver.

uint8 TrcvIdx,

*Description* Trigger the cable diagnostics for the given Ethernet transceiver.

<span id="page-47-3"></span>**[SWS\_EthTrcv\_91011] Definition of API function EthTrcv\_RunCableDiagnostic** d

*Parameters (in)* TrcvIdx Index of the Ethernet transceiver within the context of the

<span id="page-47-4"></span>**[SWS\_EthTrcv\_00170]** dThe function shall be pre compile time configurable On/Off by the configuration parameter EthTrcvEnableCableDiagnosticApi [\[ECUC\\_EthTrcv\\_-](#page-89-2)

<span id="page-47-2"></span>**[SWS\_EthTrcv\_91009] Definition of API function EthTrcv\_GetCableDiagnostics**

[EthTrcv\\_CableDiagResultType\\*](#page-27-5) ResultPtr

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Parameters (out)* ResultPtr Pointer to the location where the cable diagnostics result shall be stored

48 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Transceiver Driver

E\_NOT\_OK: The request has not been accepted

Ethernet Transceiver Driver.

E\_NOT\_OK: The trigger has not been accepted.

<span id="page-48-4"></span>**[SWS\_EthTrcv\_00171]** dThe function shall be pre compile time configurable On/Off by the configuration parameter EthTrcvEnableCableDiagnosticApi [\[ECUC\\_EthTrcv\\_-](#page-89-2)

<span id="page-48-2"></span>**[SWS\_EthTrcv\_91010] Definition of API function EthTrcv\_GetPhyIdentifier** d

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

Transceiver Driver

shall be stored.

stored.

*Description* Obtains the PHY identifier of the Ethernet Transceiver according to IEEE 802.3-2015 chapter

<span id="page-48-5"></span>**[SWS\_EthTrcv\_00172]** dThe function shall be pre compile time configurable On/Off by the configuration parameter EthTrcvGetPhyIdentifierApi [\[ECUC\\_EthTrcv\\_00046\]](#page-91-0).c*()*

<span id="page-48-3"></span>**[SWS\_EthTrcv\_91014] Definition of API function EthTrcv\_GetMacMethod** d

[EthTrcv\\_MacMethodType\\*](#page-28-5) MacModePtr

5

49 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

OrgUniqueIdPtr Pointer to the memory where the Organizationally Unique Identifier shall be stored.

RevisionNrPtr Pointer to the memory where the Revision Number shall be

ModelNrPtr Pointer to the memory where the Manufacturer's Model Number

E\_NOT\_OK: The request has not been accepted

[00054\]](#page-89-2).c*()*

<span id="page-48-0"></span>**8.3.17 EthTrcv\_GetPhyIdentifier**

*Service Name* EthTrcv\_GetPhyIdentifier

)

*Service ID [hex]* 0x15

*Parameters (inout)* None

*Available via* EthTrcv.h

<span id="page-48-1"></span>**8.3.18 EthTrcv\_GetMacMethod**

*Service ID [hex]* 0x18

*Sync/Async* Synchronous

*Service Name* EthTrcv\_GetMacMethod

)

c*[\(SRS\\_Eth\\_00117\)](#page-15-3)*

*Parameters (out)*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType EthTrcv\_GetPhyIdentifier ( uint8 TrcvIdx,

> uint32\* OrgUniqueIdPtr, uint8\* ModelNrPtr, uint8\* RevisionNrPtr

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

22.2.4.3.1 PHY Identifer.

*Syntax* Std\_ReturnType EthTrcv\_GetMacMethod ( uint8\* TrcvIdx,

4

Transceiver Driver

access with collicion detection

ETHTRCV\_MAC\_TYPE\_PLCA: Physical layer collision

E\_NOT\_OK: MacType could not be returned

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Parameters (out)* MacModePtr ETHTRCV\_MAC\_TYPE\_CSMA\_CD: Carrier-sense multiple

avoidance

*Description* Obtains the media access mode of the transceiver when EthTrcvDuplexMode is configured as

<span id="page-49-1"></span>**[SWS\_EthTrcv\_00174]** dIf the parameter EthTrcvDuplexMode is set to ETHTRCV\_ DUPLEX\_MODE\_HALF the function shall return the current transceiver media access

<span id="page-49-3"></span>**[SWS\_EthTrcv\_00175]** dIf development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function

<span id="page-49-4"></span>**[SWS\_EthTrcv\_00176]** dIf development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise

<span id="page-49-5"></span>**[SWS\_EthTrcv\_00177]** dIf development error detection is enabled: the function shall check the parameter MacModePtr for being valid. If the check fails, the function shall

<span id="page-49-6"></span>**[SWS\_EthTrcv\_00178]** d*EthTrcv\_Init()* shall be called before

<span id="page-49-2"></span>**[SWS\_EthTrcv\_00082] Definition of API function EthTrcv\_GetVersionInfo** d

Std\_VersionInfoType\* VersionInfoPtr

5

50 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

*Reentrancy* Non Reentrant

*Return value* Std\_ReturnType E\_OK: success

ETHTRCV\_DUPLEX\_MODE\_HALF

mode. Otherwise, it shall return E\_NOT\_OK.c*[\(SRS\\_Eth\\_00149\)](#page-15-7)*

shall raise the development error ETHTRCV\_E\_UNINIT.c*()*

the development error ETHTRCV\_E\_INV\_TRCV\_IDX.c*()*

raise the development error ETHTRCV\_E\_PARAM\_POINTER.c*()*

*Parameters (inout)* None

*Available via* EthTrcv.h

*EthTrcv\_GetMacMethod()*.c*()*

*Service ID [hex]* 0x0b

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-49-0"></span>**8.3.19 EthTrcv\_GetVersionInfo**

*Service Name* EthTrcv\_GetVersionInfo

*Syntax* void EthTrcv\_GetVersionInfo (

)

c*()*

4

<span id="page-50-2"></span>**[SWS\_EthTrcv\_00093]** dIf development error detection is enabled: the function shall check the parameter VersionInfoPtr for being valid. If the check fails, the function shall

<span id="page-50-3"></span>**[SWS\_EthTrcv\_00173]** dThe function shall be pre compile time configurable On/Off by

<span id="page-50-1"></span>**[SWS\_EthTrcv\_91026]**{DRAFT}**Definition of API function EthTrcv\_MacSecUpdate**

const Mka\_MacSecConfigType\* MACsecCfgPtr,

channel

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

51 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

*Description* Requests the Ethernet Transceiver to update the SecY/PAC of the PHY with the provided

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Transceiver Driver MACsecCfgPtr Pointer to the structure to configure a MACsec Entity (SecY)

has not been accepted

TxSci Secure Channel Identifier for the MACsec's Transmission Secure

parameters. A Transmission Secure Channel with the provided SCI shall be configured during the first call. A pointer to a MACsec Basic Parameters Configuration file shall be provided to

the configuration parameter EthTrcvVersionInfoApi [\[ECUC\\_EthTrcv\\_00004\]](#page-93-1).c*()*

*Parameters (out)* VersionInfoPtr Version information of this module

raise the development error ETHTRCV\_E\_PARAM\_POINTER.c*()*

*Description* Returns the version information of this module

*Return value* None

c*()*

**SecY** d

*Available via* EthTrcv.h

<span id="page-50-0"></span>**8.3.20 EthTrcv\_MacSecUpdateSecY**

*Service Name* EthTrcv\_MacSecUpdateSecY (DRAFT)

)

*Service ID [hex]* 0x19

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

*Parameters (in)*

c*()*

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType EthTrcv\_MacSecUpdateSecY ( uint8 TrcvIdx,

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

create the Secure Channel. **Tags:** atp.Status=DRAFT

uint64 TxSci

<span id="page-51-2"></span>**[SWS\_EthTrcv\_91027]**{DRAFT} **Definition of API function EthTrcv\_MacSecInitRx**

channel

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

<span id="page-51-3"></span>**[SWS\_EthTrcv\_91028]**{DRAFT} **Definition of API function EthTrcv\_MacSecReset**

channel

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

5

52 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Transceiver Driver

has not been accepted

Sci Secure Channel Identifier for the MACsec's Reception Secure

*Description* Requests the Ethernet Transceiver Driver to configure a Reception Secure Channel for the

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Transceiver Driver

has not been accepted

Sci Secure Channel Identifier for the MACsec's Reception Secure

<span id="page-51-0"></span>**8.3.21 EthTrcv\_MacSecInitRxSc**

*Service Name* EthTrcv\_MacSecInitRxSc (DRAFT)

)

*Service ID [hex]* 0x1a

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

*Service ID [hex]* 0x1b

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

<span id="page-51-1"></span>**8.3.22 EthTrcv\_MacSecResetRxSc**

*Service Name* EthTrcv\_MacSecResetRxSc (DRAFT)

)

*Syntax* Std\_ReturnType EthTrcv\_MacSecResetRxSc ( uint8 TrcvIdx, uint64 Sci

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

*Parameters (in)*

c*()*

**RxSc** d

*Parameters (in)*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType EthTrcv\_MacSecInitRxSc ( uint8 TrcvIdx, uint64 Sci

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

given Secure Channel Identifier. **Tags:** atp.Status=DRAFT

**Sc** d

4

Reception Secure Channel for the given Secure Channel Identifier.

<span id="page-52-1"></span>**[SWS\_EthTrcv\_91030]**{DRAFT} **Definition of API function EthTrcv\_MacSecAddTx**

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

53 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

secure association Ssci Short Secure Channel Identifiert used in the MACsec's transmission secure association KeysPtr Pointer to the SAKs Key (and needed Key information) to use in

const Mka\_SakKeyPtrType\* KeysPtr,

*Description* Requests the Ethernet Transceiver Driver to reset to default the MACsec values of the

**Tags:** atp.Status=DRAFT

*Available via* EthTrcv.h

<span id="page-52-0"></span>**8.3.23 EthTrcv\_MacSecAddTxSa**

*Service Name* EthTrcv\_MacSecAddTxSa (DRAFT)

)

*Service ID [hex]* 0x1c

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

c*()*

*Parameters (in)*

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType EthTrcv\_MacSecAddTxSa ( uint8 TrcvIdx, uint8 An, uint64 NextPn, uint32 Ssci,

boolean Active

**Tags:** atp.Status=DRAFT

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

c*()*

**Sa** d

<span id="page-53-0"></span>**8.3.24 EthTrcv\_MacSecUpdateTxSa**

*Service Name* EthTrcv\_MacSecUpdateTxSa (DRAFT)

)

*Service ID [hex]* 0x1d

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

*Service ID [hex]* 0x1e

*Sync/Async* Synchronous

<span id="page-53-1"></span>**8.3.25 EthTrcv\_MacSecDeleteTxSa**

*Service Name* EthTrcv\_MacSecDeleteTxSa (DRAFT)

)

*Syntax* Std\_ReturnType EthTrcv\_MacSecDeleteTxSa ( uint8 TrcvIdx, uint8 An

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

*Parameters (in)* TrcvIdx Index of the Ethernet transceiver within the context of the

5

54 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Ethernet Transceiver Driver

*Parameters (in)*

c*()*

**TxSa** d

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType EthTrcv\_MacSecUpdateTxSa ( uint8 TrcvIdx, uint8 An, uint64 NextPn, boolean Active

**Tags:** atp.Status=DRAFT

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

**TxSa** d

<span id="page-53-2"></span>**[SWS\_EthTrcv\_91029]**{DRAFT}**Definition of API function EthTrcv\_MacSecUpdate**

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Transceiver Driver An Association Number to use in the MACsec's transmission secure

NextPn Next accepted Packet Number in the MACsec's transmission

Active Boolean to enable/disable the MACsec's transmission secure

the given Packet Number. The Active parameter is included to change the specified AN status.

association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Requests the Ethernet Transceiver Driver to update the Transmission Secure Association with

<span id="page-53-3"></span>**[SWS\_EthTrcv\_91031]**{DRAFT} **Definition of API function EthTrcv\_MacSecDelete**

secure association

has not been accepted

4

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

<span id="page-54-1"></span>**[SWS\_EthTrcv\_91032]**{DRAFT} **Definition of API function EthTrcv\_MacSecAddRx**

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Transceiver Driver An Association Number to use in the MACsec's reception secure

LowestPn Lowest accepted Packet Number in the MACsec's reception

Ssci Short Secure Channel Identifiert used in the MACsec's reception

KeysPtr Pointer to the SAKs Key (and needed Key information) to use in the MACsec's reception secure association

Active Boolean to enable/disable the MACsec's reception secure

has not been accepted

Transceiver. The Short Secure Channel Identifier is included to support XPN configurations.

association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

55 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

*Description* Request the Ethernet Transceiver Driver to create a Reception Secure Association in the

secure association

secure association

const Mka\_SakKeyPtrType\* KeysPtr,

*Description* Request the Ethernet Transceiver Driver to remove the Transmission Secure Association

identified by the provided Association Number.

**Tags:** atp.Status=DRAFT

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

<span id="page-54-0"></span>**8.3.26 EthTrcv\_MacSecAddRxSa**

*Service Name* EthTrcv\_MacSecAddRxSa (DRAFT)

)

*Service ID [hex]* 0x1f

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

c*()*

*Parameters (in)*

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType EthTrcv\_MacSecAddRxSa ( uint8 TrcvIdx, uint8 An, uint64 LowestPn, uint32 Ssci,

boolean Active

**Tags:** atp.Status=DRAFT

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

c*()*

**Sa** d

association

has not been accepted

An Association Number to use in the MACsec's transmission secure

<span id="page-55-0"></span>**8.3.27 EthTrcv\_MacSecUpdateRxSa**

*Service Name* EthTrcv\_MacSecUpdateRxSa (DRAFT)

)

*Service ID [hex]* 0x20

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

*Service ID [hex]* 0x21

*Sync/Async* Synchronous

<span id="page-55-1"></span>**8.3.28 EthTrcv\_MacSecDeleteRxSa**

*Service Name* EthTrcv\_MacSecDeleteRxSa (DRAFT)

)

*Syntax* Std\_ReturnType EthTrcv\_MacSecDeleteRxSa ( uint8 TrcvIdx, uint8 An

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

*Parameters (in)* TrcvIdx Index of the Ethernet transceiver within the context of the

5

56 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Ethernet Transceiver Driver

*Parameters (in)*

c*()*

**RxSa** d

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType EthTrcv\_MacSecUpdateRxSa ( uint8 TrcvIdx, uint8 An, uint64 LowestPn, boolean Active

**Tags:** atp.Status=DRAFT

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

**RxSa** d

<span id="page-55-2"></span>**[SWS\_EthTrcv\_91033]**{DRAFT}**Definition of API function EthTrcv\_MacSecUpdate**

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Transceiver Driver An Association Number to use in the MACsec's reception secure

LowestPn Lowest accepted Packet Number in the MACsec's reception

Active Boolean to enable/disable the MACsec's reception secure

has not been accepted

given Packet Number. The Active parameter is included to change the specified AN status.

association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Transceiver Driver to update the Reception Secure Association with the

<span id="page-55-3"></span>**[SWS\_EthTrcv\_91034]**{DRAFT} **Definition of API function EthTrcv\_MacSecDelete**

secure association

4

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Transceiver Driver to remove the Reception Secure Association identified

<span id="page-56-1"></span>**[SWS\_EthTrcv\_91035]**{DRAFT} **Definition of API function EthTrcv\_MacSecGetTx**

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Transceiver Driver

association

Entity (SecY)

has not been accepted

*Parameters (out)* NextPnPtr Pointer to the Next Packet Number read out from the MACsec

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Transceiver Driver to return the Packet Number that is used for the next

57 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

packet in the given Transmission Secure Association.

An Association Number to use in the MACsec's reception secure

by the provided Association Number.

**Tags:** atp.Status=DRAFT

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

*Service ID [hex]* 0x22

*Parameters (inout)* None

*Available via* EthTrcv.h

*Sync/Async* Synchronous

<span id="page-56-0"></span>**8.3.29 EthTrcv\_MacSecGetTxSaNextPn**

)

*Service Name* EthTrcv\_MacSecGetTxSaNextPn (DRAFT)

*Syntax* Std\_ReturnType EthTrcv\_MacSecGetTxSaNextPn ( uint8 TrcvIdx, uint8 An,

uint64\* NextPnPtr

**Tags:** atp.Status=DRAFT

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

c*()*

**SaNextPn** d

*Parameters (in)*

c*()*

association

An Association Number to use in the MACsec's reception secure

has not been accepted

<span id="page-57-0"></span>**8.3.30 EthTrcv\_MacSecGetMacSecStats**

)

*Service Name* EthTrcv\_MacSecGetMacSecStats (DRAFT)

*Syntax* Std\_ReturnType EthTrcv\_MacSecGetMacSecStats ( uint8 TrcvIdx

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

*Description* Request the Ethernet Transceiver Driver to provide MACsec statistics.

**Tags:** atp.Status=DRAFT

<span id="page-57-1"></span>**8.3.31 EthTrcv\_MacSecSetControlledPortEnabled**

*Service Name* EthTrcv\_MacSecSetControlledPortEnabled (DRAFT)

uint8 TrcvIdx,

)

*Syntax* Std\_ReturnType EthTrcv\_MacSecSetControlledPortEnabled (

boolean ControlledPortEnabled

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

*Description* Requests to set the Controlled Port enabled parameter of a PAE.

**Tags:** atp.Status=DRAFT

*Parameters (in)* TrcvIdx Index of the Ethernet transceiver within the context of the

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

<span id="page-57-3"></span>**[SWS\_EthTrcv\_91037]**{DRAFT} **Definition of API function EthTrcv\_MacSecSet**

Ethernet Transceiver Driver

has not been accepted

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Transceiver Driver

ControlledPortEnabled Boolean to activate the Controlled Port of the PAE

has not been accepted

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

58 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**MacSecStats** d

*Service ID [hex]* 0x23

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

**ControlledPortEnabled** d

*Service ID [hex]* 0x24

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

c*()*

*Sync/Async* Asynchronous

<span id="page-57-2"></span>**[SWS\_EthTrcv\_91036]**{DRAFT} **Definition of API function EthTrcv\_MacSecGet**

<span id="page-58-0"></span>**8.3.32 EthTrcv\_EthSwitchMacSecUpdateSecY**

*Service Name* EthTrcv\_EthSwitchMacSecUpdateSecY (DRAFT)

uint8 TrcvIdx,

uint64 TxSci

)

*Syntax* Std\_ReturnType EthTrcv\_EthSwitchMacSecUpdateSecY (

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

create the Secure Channel. **Tags:** atp.Status=DRAFT

<span id="page-58-1"></span>**8.3.33 EthTrcv\_EthSwitchMacSecAddTxSa**

)

*Service ID [hex]* 0x26

*Sync/Async* Asynchronous

*Service Name* EthTrcv\_EthSwitchMacSecAddTxSa (DRAFT)

*Syntax* Std\_ReturnType EthTrcv\_EthSwitchMacSecAddTxSa ( uint8 TrcvIdx, uint8 An, uint64 NextPn, uint32 Ssci,

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

boolean Active

const Mka\_SakKeyPtrType\* KeysPtr,

*Parameters (in)* TrcvIdx Index of the Ethernet transceiver within the context of the

5

59 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Ethernet Transceiver Driver

**SecUpdateSecY** d

*Service ID [hex]* 0x25

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

*Parameters (in)*

c*()*

**SecAddTxSa** d

*Sync/Async* Asynchronous

<span id="page-58-2"></span>**[SWS\_EthTrcv\_91038]**{DRAFT} **Definition of API function EthTrcv\_EthSwitchMac**

const Mka\_MacSecConfigType\* MACsecCfgPtr,

channel

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

<span id="page-58-3"></span>**[SWS\_EthTrcv\_91039]**{DRAFT} **Definition of API function EthTrcv\_EthSwitchMac**

*Description* Requests the Ethernet Transceiver to update the SecY/PAC of the PHY with the provided

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Transceiver Driver MACsecCfgPtr Pointer to the structure to configure a MACsec Entity (SecY)

has not been accepted

TxSci Secure Channel Identifier for the MACsec's Transmission Secure

parameters. A Transmission Secure Channel with the provided SCI shall be configured during the first call. A pointer to a MACsec Basic Parameters Configuration file shall be provided to

4

association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Requests the Ethernet Transceiver Driver to create a Transmission Secure Association in the

<span id="page-59-1"></span>**[SWS\_EthTrcv\_91040]**{DRAFT} **Definition of API function EthTrcv\_SwitchMacSec**

**Tags:** atp.Status=DRAFT

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

<span id="page-59-0"></span>**8.3.34 EthTrcv\_SwitchMacSecAddRxSa**

)

*Service ID [hex]* 0x27

*Parameters (inout)* None

*Sync/Async* Asynchronous

*Service Name* EthTrcv\_SwitchMacSecAddRxSa (DRAFT)

*Syntax* Std\_ReturnType EthTrcv\_SwitchMacSecAddRxSa ( uint8 TrcvIdx, uint8 An, uint64 LowestPn, uint32 Ssci,

boolean Active

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

const Mka\_SakKeyPtrType\* KeysPtr,

c*()*

**AddRxSa** d

*Parameters (in)*

secure association Ssci Short Secure Channel Identifiert used in the MACsec's transmission secure association KeysPtr Pointer to the SAKs Key (and needed Key information) to use in

An Association Number to use in the MACsec's transmission secure

the MACsec's transmission secure association

NextPn Next accepted Packet Number in the MACsec's transmission

Active Boolean to enable/disable the MACsec's transmission secure

Transceiver. The Short Secure Channel Identifier is included to support XPN configurations.

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Transceiver Driver An Association Number to use in the MACsec's transmission secure

LowestPn Lowest accepted Packet Number in the MACsec's reception

Ssci Short Secure Channel Identifiert used in the MACsec's reception

KeysPtr Pointer to the SAKs Key (and needed Key information) to use in the MACsec's reception secure association

Active Boolean to enable/disable the MACsec's reception secure

association

association

5

60 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

secure association

secure association

has not been accepted

4

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

<span id="page-60-1"></span>**[SWS\_EthTrcv\_91041]**{DRAFT} **Definition of API function EthTrcv\_SwitchMacSec**

const Mka\_Stats\_SecYType\* MacSecStats

*Description* Request the Ethernet Transceiver Driver to create a Reception Secure Association in the

**Tags:** atp.Status=DRAFT

<span id="page-60-0"></span>**8.3.35 EthTrcv\_SwitchMacSecGetMacSecStats**

*Service Name* EthTrcv\_SwitchMacSecGetMacSecStats (DRAFT)

)

uint8 TrcvIdx,

*Syntax* Std\_ReturnType EthTrcv\_SwitchMacSecGetMacSecStats (

*Reentrancy* Reentrant for different TrcvIdx, Non reentrant for the same TrcvIdx

*Description* Request the Ethernet Transceiver Driver to provide MACsec statistics.

**Tags:** atp.Status=DRAFT

has not been accepted

Transceiver. The Short Secure Channel Identifier is included to support XPN configurations.

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Transceiver Driver

has not been accepted

participant

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

61 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

MacSecStats Pointer to a structure including the MACsec statistics of an MKA

*Parameters (out)* None

*Available via* EthTrcv.h

**GetMacSecStats** d

*Parameters (in)*

c*()*

*Service ID [hex]* 0x28

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTrcv.h

*Sync/Async* Asynchronous

c*()*

<span id="page-61-3"></span>**[SWS\_EthTrcv\_00108] Definition of callback function EthTrcv\_ReadMiiIndication**

TrcvIdx Index of the transceiver on the MII RegIdx Index of the transceiver register on the MII

*Description* Called when information has been read out via MII interface. Triggered by previous Eth\_Read

<span id="page-61-4"></span>**[SWS\_EthTrcv\_00109] Definition of callback function EthTrcv\_WriteMiiIndication**

TrcvIdx Index of the transceiver on the MII

5

62 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

RegIdx Index of the transceiver register on the MII

Mii call. Can directly be called within Eth\_ReadMii.

RegVal Value contained in the indexed register

CtrlIdx Index of the controller within the context of the Ethernet Driver

CtrlIdx Index of the controller within the context of the Ethernet Driver

<span id="page-61-0"></span>**8.4 Callback notifications**

<span id="page-61-1"></span>**8.4.1 EthTrcv\_ReadMiiIndication**

*Service Name* EthTrcv\_ReadMiiIndication

)

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthTrcv.h

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous

<span id="page-61-2"></span>**8.4.2 EthTrcv\_WriteMiiIndication**

*Service Name* EthTrcv\_WriteMiiIndication

)

*Syntax* void EthTrcv\_WriteMiiIndication ( uint8 CtrlIdx, uint8 TrcvIdx, uint8 RegIdx

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

*Parameters (in)*

c*()*

d

*Sync/Async* Synchronous

*Syntax* void EthTrcv\_ReadMiiIndication (

uint8 CtrlIdx, uint8 TrcvIdx, uint8 RegIdx, uint8 RegVal

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

d

4

*Description* Called when information has been written via MII interface. Triggered by previous Eth\_WriteMii

<span id="page-62-4"></span>**[SWS\_EthTrcv\_00106] Definition of scheduled function EthTrcv\_MainFunction** d

*Description* Used for polling state changes and wakeup reasons. Calls EthIf\_TrcvModeIndication when the

<span id="page-62-5"></span>**[SWS\_EthTrcv\_00107]** dUsed for polling state changes. Calls EthIf\_TrcvModeIndica-

<span id="page-62-6"></span>**[SWS\_EthTrcv\_00141]** dIf EthTrcvWakeUpSupport is set to ETHTRCV\_WAKEUP\_POLLING, the function EthTrcv\_MainFunction() shall check for wake up reasons. If wake-up reasons were detected, the wake-up events shall be stored and EcuM\_CheckWakeup shall be called with the corresponding wake-up

<span id="page-62-2"></span>**[SWS\_EthTrcv\_00191]** dIf EthTrcvWakeUpSupport is set to ETHTRCV\_WAKEUP\_ BY\_ASYNCHRONOUS\_CHECK, the EthTrcv\_MainFunction shall check the maintained Ethernet hardware (PHY) for a signaled wake-up (e.g. Wakeup.Indication if using OA TC10 [\[3\]](#page-12-6) compliant PHYs) of those EthTrcvs where the check for wakeup was requested by EthTrcv\_CheckWakeup. If a wake-up is detected, the Ethernet Transceiver Driver shall inform the EcuM by calling EcuM\_SetWakeupEvent with the

<span id="page-62-3"></span>**[SWS\_EthTrcv\_00192]**{DRAFT} dIf EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE and EthTrcvActAsSlavePassiveEnabled is set to TRUE, the EthTrcv\_Main Function shall evaluate the maintained Ethernet hardware (PHY) for a signaled Sleep.Indication (see [\[3\]](#page-12-6)). If a Sleep.Indication is detected, the Ethernet Transceiver Driver shall inform the EthIf by calling EthIf\_SleepIndication.c*[\(SRS\\_ModeMgm\\_09267,](#page-15-9)*

63 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

source (see EthTrcvWakeupMap configuration [\[ECUC\\_EthTrcv\\_00027\]](#page-87-1)).c*()*

ETHTRCV\_WAKEUP\_BY\_POLLING.

transceiver mode changed. Stores wakeup events if EthTrcvWakeUpSupport is set to

call. Can directly be called within Eth\_WriteMii.

*Return value* None

*Available via* EthTrcv.h

<span id="page-62-0"></span>**8.5 Scheduled functions**

<span id="page-62-1"></span>**8.5.1 EthTrcv\_MainFunction**

*Service ID [hex]* 0x0c

*[SRS\\_Eth\\_00152\)](#page-15-10)*

*Service Name* EthTrcv\_MainFunction

*Available via* SchM\_EthTrcv.h

*Syntax* void EthTrcv\_MainFunction ( void )

tion when the transceiver mode changed.c*()*

corresponding WakeupSource.c*[\(SRS\\_Eth\\_00108\)](#page-15-1)*

c*()*

c*()*

<span id="page-63-2"></span>**[SWS\_EthTrcv\_00193]** dIf EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE, the EthTrcv\_MainFunction shall process running delay timers. If a sleep delay timer exceeds and the requested transceiver mode is still ETH\_MODE\_DOWN, the Ethernet Transceiver driver shall trigger a sleep request according to the specification of OA

The EthTrcv\_MainFunction checks all EthTrcvs with EthTrcvWakeupSleepOnDataline Enabled is set to TRUE where the sleep request was triggered (requested mode ETH\_ MODE\_DOWN): If no SleepFail.Indication was signaled within the configured time period specified by EthTrcvSleepRequestRepetitionPeriod, then the sleep request was confirmed by the connected Ethernet hardware (PHY). Thus, the Ethernet hardware

The following requirements specify the procedure in case a sleep request was rejected

<span id="page-63-4"></span>**[SWS\_EthTrcv\_00194]** dIf EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE, the requested transceiver mode is still ETH\_MODE\_DOWN and SleepFail.Indication was reported less than EthTrcvSleepRequestNumberOfRepetitions, the Ethernet Transceiver driver shall trigger a sleep request according to the specification of OA TC10 (see [\[3\]](#page-12-6)) after EthTrcvSleepRequestRepetitionPeriod has been elapsed.c*[\(SRS\\_-](#page-15-11)*

<span id="page-63-5"></span>**[SWS\_EthTrcv\_00195]** dIf EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE, the requested transceiver mode is still ETH\_MODE\_DOWN and Sleep Fail.Indication was reported EthTrcvSleepRequestNumberOfRepetitions times, the Ethernet Transceiver driver shall call EthIf\_TrcvModeIndication(ETH\_MODE\_DOWN). If EthTrcvForceSleepEnabled is set to true the Ethernet Transceiver driver shall additionally force the Ehternet hardware (PHY) to go to sleep.c*[\(SRS\\_Eth\\_00155\)](#page-15-11)*

<span id="page-63-3"></span>**[SWS\_EthTrcv\_00196]** dAfter each call of EthTrcv\_SetTransceiverMode with ETH\_ MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST for a particular EthTrcv the EthTrcv\_ MainFunction shall repeat a wake-up request EthTrcvWakeupRequestNumberOfRepetitions times with a delay of EthTrcvWakeUpRequestRepetitionPeriod in between as long as no EthTrcv\_SetTransceiverMode with ETH\_MODE\_DOWN occurs for the same

This chapter defines all interfaces required to fulfill the core functionality of the module.

64 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

TC10 (see [\[3\]](#page-12-6)).c*[\(SRS\\_Eth\\_00151\)](#page-15-6)*

by the counter part of the Ethernet connection.

transit to sleep.

*[Eth\\_00155\)](#page-15-11)*

EthTrcv.c*[\(SRS\\_Eth\\_00154\)](#page-15-5)*

<span id="page-63-0"></span>**8.6 Expected interfaces**

<span id="page-63-1"></span>**8.6.1 Mandatory Interfaces**

This chapter lists all interfaces required from other modules.

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

been read out. If the function is triggered by previous call of EthTrcv\_SetTransceiverMode it can directly be called within the trigger function.

local exclusive area.

function offered by the receiver

link partner.

register

register

channel.

**Tags:** atp.Status=draft

sleep indication was detected on the network. This could be used e.g. for Ethernet hardware which is compliant to the OA TC10. In this case the Ethernet hardware (PHY) detect an Sleep.Indication which was triggered by a Sleep.Request of the connected

area.

<span id="page-64-1"></span>**[SWS\_EthTrcv\_00085] Definition of mandatory interfaces in module EthTrcv** d

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

EthIf\_TrcvModeIndication EthIf.h Called asynchronously when a mode change has

SchM\_Enter\_EthTrcv SchM\_<Mip>.h Invokes the SchM\_Enter function to enter a module

SchM\_Exit\_EthTrcv SchM\_<Mip>.h Invokes the SchM\_Exit function to exit an exclusive

This chapter defines all interfaces required to fulfill an optional functionality of the mod-

<span id="page-64-2"></span>**[SWS\_EthTrcv\_00086] Definition of optional interfaces in module EthTrcv** d

Eth\_WriteMii Eth.h Configures a transceiver register or triggers a

EthIf\_SleepIndication (draft) EthIf.h This API is called by the corresponding EthTrcv, if a

EthSwt\_ReadTrcvRegister EthSwt.h Generic API for reading the content of a transceiver

EthSwt\_WriteTrcvRegister EthSwt.h Generic API for writing the content of a transceiver

Icu\_DisableNotification Icu.h This function disables the notification of a channel. Icu\_EnableNotification Icu.h This function enables the notification on the given

65 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

EcuM\_SetWakeupEvent EcuM.h Sets the wakeup event. Eth\_ReadMii Eth.h Reads a transceiver register

*API Function Header File Description*

c*()*

ule.

c*()*

<span id="page-64-0"></span>**8.6.2 Optional Interfaces**

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST: enable the transceiver and request to trigger a wake-up on the network, if the used Ethernet PHY support such a feature. E.g. used for PHYs

This chapter lists all interfaces with configurable target functions. The target function is

<span id="page-65-2"></span>**[SWS\_EthTrcv\_00144] Definition of configurable interface <EthTrcvWakeUpCall-**

TrcvMode ETH\_MODE\_ACTIVE: enable the transceiver

*Description* Indicates an wake-up request for the specified Ethernet Transceiver. The given TrcvMode

remote wake-up .(e.g. trigger a wake-up line for an active user request).

<span id="page-65-3"></span>**[SWS\_EthTrcv\_00145]** dThe callback function shall be configurable by the configura-

The Ethernet Transceiver Driver does not provide any interrupt service routines.

66 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

which are compliant to OA TC10.

indicates if the request is based on a remote request from the network (ETH\_MODE\_ACTIVE) or if the request is based on active user request (ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_ REQUEST). The callback function Ccan be used to trigger integrator code that initiates a

usually a callback function. The function names are configurable.

<span id="page-65-0"></span>**8.6.3 Configurable interfaces**

*Service Name* <EthTrcvWakeUpCallout>

*Reentrancy* Non Reentrant Dont care

*Available via* EthTrcv\_Externals.h

tion parameter: EthTrcvWakeUpCallout.c*()*

<span id="page-65-1"></span>**8.7 InterruptServiceRoutines**

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Asynchronous

)

*Syntax* void <EthTrcvWakeUpCallout> (

uint8 TrcvIdx, Eth\_ModeType TrcvMode

*Parameters (in)* TrcvIdx Index of the Ethernet Transceiver

**out>** d

c*()*

The usage of the Ethernet Transceiver Driver is depicted in the sequence diagrams of

67 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-66-0"></span>**9 Sequence diagrams**

the Ethernet Interface.

<span id="page-67-0"></span>**10 Configuration specification**

<span id="page-67-1"></span>**10.1 How to read this chapter**

EthTrcv.

*ification"* [\[4\]](#page-12-7).

<span id="page-67-3"></span>**10.2.1 EthTrcv**

**Included Containers**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10](#page-67-0) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-67-2) specifies the structure (containers) and the parameters of the module

For details refer to *SWS BSWGeneral, chapter 10.1 "Introduction to configuration spec-*

The following chapters summarize all configuration parameters. The detailed meanings

<span id="page-67-5"></span>**[SWS\_EthTrcv\_00155]** dThe Ethernet Transceiver Driver module shall reject configurations with partition mappings which are not supported by the implementation.c*()*

intend to leave Chapter [10.1](#page-67-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-96-0) specifies published information of the module EthTrcv.

<span id="page-67-2"></span>**10.2 Containers and configuration parameters**

**Description** Configuration of Ethernet Transceiver Driver module

**Container Name Multiplicity Scope / Dependency**

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[EthTrcvConfigSet](#page-68-2) 1 This container contains the configuration parameters and sub

[EthTrcvGeneral](#page-88-1) 1 General configuration of Ethernet Transceiver Driver module

68 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-67-4"></span>containers of the AUTOSAR EthTrcv module.

of the parameters describe Chapters [1](#page-9-0) and Chapter [7.](#page-16-0)

**SWS Item [ECUC\_EthTrcv\_00034]**

**Module Name** EthTrcv

**Post-Build Variant Support** true

<span id="page-68-0"></span>**10.2.2 EthTrcvConfigSet**

**Configuration Parameters**

<span id="page-68-1"></span>**10.2.3 EthTrcvConfig**

**Configuration Parameters**

**Included Containers**

**Parent Container** [EthTrcv](#page-67-4)

**SWS Item [ECUC\_EthTrcv\_00016] Container Name** EthTrcvConfigSet

**SWS Item [ECUC\_EthTrcv\_00012]**

**SWS Item [ECUC\_EthTrcv\_00071]**

**Type** EcucBooleanParamDef

**Parameter Name** EthTrcvActAsSlavePassiveEnabled

**Container Name** EthTrcvConfig **Parent Container** [EthTrcvConfigSet](#page-68-2)

**Parent Container** [EthTrcvConfig](#page-68-3)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** This container contains the configuration parameters and sub containers of the

**Description** Specifies if the ECU is acting as a passive communication slave on the corresponding

in the context of the EthTrcv\_MainFunction.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

69 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

SLAVE\_PASSIVE.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-68-3"></span>ComM channel (corresponding ComM channel has ComMNMVariant set to SLAVE\_

dependency: This parameter is only valid, if EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE and the corresponding ComM channel has set ComMNMVariant to

If the parameter is set to TRUE, the Ethernet transceiver driver shall poll the maintained Ethernet hardware for a signaled Sleep.Indication (according to OA TC10)

<span id="page-68-2"></span>AUTOSAR EthTrcv module.

[EthTrcvConfig](#page-68-3) 1..\* Configuration of the individual transceiver

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of the individual transceiver

PASSIVE).

**Tags:** atp.Status=draft

**SWS Item [ECUC\_EthTrcv\_00025] Parameter Name** EthTrcvConnNeg **Parent Container** [EthTrcvConfig](#page-68-3)

**Type** EcucEnumerationParamDef

<span id="page-69-1"></span>access.

FULL **Range** Full duplex.

HALF

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvConfig](#page-68-3)

**SWS Item [ECUC\_EthTrcv\_00074] Parameter Name** EthTrcvForceSleepEnabled

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthTrcv\_00023] Parameter Name** EthTrcvDuplexMode **Parent Container** [EthTrcvConfig](#page-68-3)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**Range**

**Description** Specifies the connection negotiation of the Ethernet transceiver link.

<span id="page-69-0"></span>TRCV\_CONN\_NEG\_AUTO Automatic Negotiation

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: If EthTrcvEnablePLCA is TRUE this parameter shall be set to TRCV\_ CONN\_NEG\_NONE. If EthTrcvEnablePLCA is FALSE and EthTrcvPhysLayerType is set to TRCV\_PHYS\_LAYER\_TYPE\_10BASE\_T1S this parameter shall be configured (master or slave). Note: 10BASE-T1S can be used with PLCA or CSMA/CD media

disabled. This parameter is ignored if Auto-Negotiation is enabled (EthTrcvConn

Half duplex.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: EthTrcvConnNeg=TRCV\_CONN\_NEG\_AUTO

5

70 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

TRCV\_CONN\_NEG\_MASTER Master TRCV\_CONN\_NEG\_NONE PLCA

TRCV\_CONN\_NEG\_SLAVE Slave

**Description** Specifies the duplex mode of the Ethernet transceiver link if Auto-Negotiation is

Neg=TRCV\_CONN\_NEG\_AUTO).

ETHTRCV\_DUPLEX\_MODE\_

ETHTRCV\_DUPLEX\_MODE\_

4

confirmation of the Ethernet hardware (PHY) of the linked Ethernet communication

If the parameter is set to TRUE, the Ethernet hardware (PHY) support to force its hardware state to the sleep state. This is used, if the Ethernet communication partner do not accept the Sleep.Request after the specified repetitions on Sleep.Request (see EthTrcvSleepRequestNumberOfRepetitions). If EthTrcvSleepRequestNumberOf Repetitions is not available, the EthTransceiver driver shall force the Ethernet hardware

dependency: This parameter is only valid, if EthTrcvWakeupSleepOnDatalineEnabled

(PHY) to sleep state after the first unsuccessful Sleep.Request.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

–

–

**Link time** –

**Post-build time** –

is set to TRUE.

**Description** Specifies the instance ID of the configured transceiver.

<span id="page-70-0"></span>withAuto = true

ETH\_MAC\_LAYER\_ SPEED\_100M

ETH\_MAC\_LAYER\_ SPEED\_2500M

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

ETH\_MAC\_LAYER\_SPEED\_10G – ETH\_MAC\_LAYER\_SPEED\_10M – ETH\_MAC\_LAYER\_SPEED\_1G –

5

71 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Description** Specifies if the Ethernet hardware (PHY) support to go to sleep without the

partner according to the OA TC10.

**Multiplicity** 1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthTrcvIdx **Parent Container** [EthTrcvConfig](#page-68-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [EthTrcvConfig](#page-68-3)

**Multiplicity** 0..1

**Range**

**SWS Item [ECUC\_EthTrcv\_00044] Parameter Name** EthTrcvMacLayerSpeed

**Type** EcucEnumerationParamDef

**Description** Defines the baud rate of the MAC layer.

**Value Configuration Class**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTrcv\_00013]**

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

MAC layer interface (data) bandwith class 1Gbit/ s (e.g. GMII, RGMII, SGMII, RvGMII, USGMII)

10-100Mbit/s (e.g. RMII, RvMII, SMII, MII)

MAC layer interface (data) bandwith class

4

**Post-build time** –

<span id="page-71-0"></span>**Post-build time** –

LIGHT – REDUCED – REVERSED – SERIAL – STANDARD –

UNIVERSAL\_SERIAL –

**Post-build time** –

<span id="page-71-1"></span>**Post-build time** –

**Description** Defines the MAC layer type of the ethernet transceiver.

XGMII

XXGMII

TRCV\_MAC\_LAYER\_TYPE\_

TRCV\_MAC\_LAYER\_TYPE\_

5

72 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

TRCV\_MAC\_LAYER\_TYPE\_XMII MAC layer interface (data) bandwith class

10Gbit/s

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [EthTrcvConfig](#page-68-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**SWS Item [ECUC\_EthTrcv\_00035] Parameter Name** EthTrcvMacLayerType **Parent Container** [EthTrcvConfig](#page-68-3)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**Range**

**SWS Item [ECUC\_EthTrcv\_00043] Parameter Name** EthTrcvMacLayerSubType

**Type** EcucEnumerationParamDef

**Description** Defines the MAC layer subtype of a switch port

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Description** Configuration parameter for the transceiver node ID when the PLCA mode for

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Defines maximum packets allowed to be transmitted within a TO. The maximum burst

**Link time** –

**Post-build time** –

5

73 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

count could differ per ECU within a PLCA mixed segment.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter is only relevant in case that EthTrcvEnablePLCA is set to true. If the value is set to 0, the transceiver is configured as head-node. Note: Within a

PLCA cluster the head-node ID shall be unique. A head-node schedules the transmission cycles and the node ID at the client level defines the transmission order.

10BASE-T1S is used.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [EthTrcvConfig](#page-68-3)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 255 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvConfig](#page-68-3)

**Multiplicity** 0..1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**SWS Item [ECUC\_EthTrcv\_00059]**

**Type** EcucIntegerParamDef

**Parameter Name** EthTrcvPhysLayerPlcaMaxBurstCount

**SWS Item [ECUC\_EthTrcv\_00056]**

**Type** EcucIntegerParamDef

**Parameter Name** EthTrcvPhysLayerPlcaLocalNodeId

**Multiplicity Configuration Class**

**Value Configuration Class**

dependency: This parameter is only relevant in case that EthTrcvEnablePLCA is set to true. If EthTrcvPhysLayerPlcaMaxBurstCount is set to 0 (default value), only one

dependency: This parameter is only relevant in case that EthTrcvEnablePLCA is set to true. Note: For PLCA burst mode to work properly this time should be set greater than

relevant for the head-node transceiver (EthTrcvPhysLayerNodeID = 0) in order to know

dependency: This parameter is only relevant in case that EthTrcvEnablePLCA is set to

4

ethernet frame per TO shall be transmitted.

**Description** Limits the burst frames in bit time. The maximum burst time could differ per ECU within

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Defines the number of communication participants on the mixed segment. This value is

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

when the BEACON has to be transmitted.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Timer for the transmission in bit time to evaluate if a Transmission Opportunity is yield

5

74 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

a PLCA mixed segment.

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvConfig](#page-68-3)

**Multiplicity** 0..1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 128 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvConfig](#page-68-3)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 8 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvConfig](#page-68-3)

**SWS Item [ECUC\_EthTrcv\_00057]**

true.

**Parameter Name** EthTrcvPhysLayerPlcaTransmitOpportunityTimer

or not.

**SWS Item [ECUC\_EthTrcv\_00058]**

**Type** EcucIntegerParamDef

**Parameter Name** EthTrcvPhysLayerPlcaNodeCount

**SWS Item [ECUC\_EthTrcv\_00060]**

**Type** EcucIntegerParamDef

**Parameter Name** EthTrcvPhysLayerPlcaMaxBurstTimer

one IPG.

physical layer interface 1000BASE-T (1Gbit/s, 4

physical layer interface 1000BASE-T1 (1Gbit/s, 1

physical layer interface 100BASE-T1 (100Mbit/s,

physical layer interface 100BASE-TX (100Mbit/s, 2 pairs). Used for consumer electronic.

Physical layer interface 10BASE-T1S (10Mbit/s,

pairs). Used for consumer electronic.

pair). Used for automotive.

1 pair). Used for automotive.

1 pair). Used for automotive.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

The value shall be an integral multiple of EthTrcvMainFunctionPeriod.

hardware (PHY), if a pending wake-up was detected while a ETH\_MODE\_DOWN was

**Description** Specifies the time delay in seconds to execute a sleep (see OA TC10) for a Ethernet

5

75 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-74-0"></span>true. This parameter shall be set identical within a PLCA cluster.

dependency: This parameter is only relevant in case that EthTrcvEnablePLCA is set to

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Specifies the physical layer type of the Ethernet transceiver link.

TRCV\_PHYS\_LAYER\_ TYPE\_1000BASE\_T

TRCV\_PHYS\_LAYER\_ TYPE\_1000BASE\_T1

TRCV\_PHYS\_LAYER\_ TYPE\_100BASE\_T1

TRCV\_PHYS\_LAYER\_ TYPE\_100BASE\_TX

TRCV\_PHYS\_LAYER\_ TYPE\_10BASE\_T1S

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 255 **Default value** 32 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvConfig](#page-68-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvConfig](#page-68-3)

**SWS Item [ECUC\_EthTrcv\_00063]**

**Parameter Name** EthTrcvSleepModeExecutionDelay

requested.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_EthTrcv\_00024] Parameter Name** EthTrcvPhysLayerType

**Type** EcucEnumerationParamDef

**Type** EcucIntegerParamDef

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter is only valid and mandatory, if EthTrcvWakeupSleepOn

of the communication channel was triggered by the upper layer (ETH\_MODE\_DOWN) and a SleepFail.Indication was signaled. Thus, the Ethernet hardware (PHY) of the

dependency: This parameter is only valid, if EthTrcvWakeupSleepOnDatalineEnabled

connected communication partner did not accept the Sleep.Request.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Specifies the repetition period in seconds of repetitions for a Sleep Request (according

The value shall be a integral multiple of EthTrcvMainFunctionPeriod.

is set to TRUE.

to OA TC10).

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

5

76 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Specifies the repetitions to trigger a Sleep.Request (according to OA TC10) if a release

DatalineEnabled is set to TRUE.

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvConfig](#page-68-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvConfig](#page-68-3)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**SWS Item [ECUC\_EthTrcv\_00073]**

**Parameter Name** EthTrcvSleepRequestRepetitionPeriod

**SWS Item [ECUC\_EthTrcv\_00072]**

**Type** EcucIntegerParamDef

**Parameter Name** EthTrcvSleepRequestNumberOfRepetitions

**Type** EcucFloatParamDef

<span id="page-76-0"></span>dependency: This parameter is only valid, if EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE and EthTrcvSleepRequestNumberOfRepetitions is set greater than 0.

enabled (EthTrcvConnNeg=TRCV\_CONN\_NEG\_AUTO) this is the maximum speed

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: EthTrcvConnNeg=TRCV\_CONN\_NEG\_AUTO

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** – **Scope / Dependency** dependency: Only valid if EthTrcvWakeUpSupport is not ETHTRCV\_WAKEUP\_NOT\_

5

77 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

SUPPORTED.

4

**Description** Specifies the speed of the Ethernet transceiver link in [MBit/s]. If AutoNegotiation is

TRCV\_SPEED\_10 10 MBit/s TRCV\_SPEED\_100 100 MBit/s

TRCV\_SPEED\_1000 1000 MBit/s

advertised for Auto-Negotiation.

**Post-build time** –

**Scope / Dependency** scope: local

**Parameter Name** EthTrcvSpeed **Parent Container** [EthTrcvConfig](#page-68-3)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvConfig](#page-68-3)

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthTrcv\_00028] Parameter Name** EthTrcvWakeUpCallout

**Type** EcucFunctionNameDef

**SWS Item [ECUC\_EthTrcv\_00067]**

**Parent Container** [EthTrcvConfig](#page-68-3)

**Parameter Name** EthTrcvWakeupForwardLocalEnabled

**Description** Configuration of the call-out name.

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_EthTrcv\_00022]**

**Type** EcucEnumerationParamDef

If the parameter is set to TRUE, the Ethernet hardware (PHY) activate a local wake up (e.g. via I/O pin), if a remote wake-up on data line (e.g. 100Base-T1) was received

dependency: This parameter is only valid, if EthTrcvWakeupSleepOnDatalineEnabled

If the parameter is set to TRUE, the Ethernet hardware (PHY) transmit a wake-up (WUP or WUR on the data line (e.g. 100Base-T1), when a local wake-up occurred (e.g.

dependency: This parameter is only valid, if EthTrcvWakeupSleepOnDatalineEnabled

via I/O pin), which was triggered by neighboring Ethernet hardware (PHY).

**Pre-compile time** X All Variants

is set to TRUE and if EthTrcvWakeupRemoteEnabled set to TRUE.

**Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

4 **Description** Specifies if remote wake up forwarding is enabled (TRUE) or disabled (FALSE) for OA

**Pre-compile time** X All Variants

is set to TRUE and if EthTrcvWakeupLocalEnabled is set to TRUE.

TC10 compliant Ethernet Transceiver.

**Link time** –

**Post-build time** –

**Description** Specifies if local wake up forwarding is enabled (TRUE) or disabled (FALSE) for OA TC10 compliant Ethernet Transceiver.

**Link time** –

**Post-build time** –

**Description** Defines the time in seconds when a local wake-up (e.g. via I/O pin) triggered by a neighboring PHY is evalutated as a valid wake-up.

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

78 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

(either WUP or WUR).

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvConfig](#page-68-3)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvConfig](#page-68-3)

**Range** [1E-5 .. 0.1]

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTrcv\_00068]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTrcv\_00069]**

**Parameter Name** EthTrcvWakeupLocalDetectionTime

**Parameter Name** EthTrcvWakeupForwardRemoteEnabled

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: This parameter is only valid, if EthTrcvWakeupSleepOnDatalineEnabled

the local wake-up connection (e.g. via I/O pin) to indicate the neighboring PHYs about

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: This parameter is only valid, if EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE. This parameter has to be configured, if EthTrcvWakeupForwardLocal

If the parameter is set to TRUE, the Ethernet hardware (PHY) is able to detect and

react on a wake-up received by a neighboring PHY (e.g. via I/O pin).

**Pre-compile time** X All Variants

**Post-build time** –

**Post-build time** –

**Description** Defines the duration time in seconds how long a local wake-up should be present on

**Post-build time** –

**Post-build time** –

**Description** Specifies if local wake-up is enabled (TRUE) or disabled (FALSE) for OA TC10 compliant Ethernet hardware (PHY).

**Link time** –

**Post-build time** –

5

79 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Enabled is set to TRUE

is set to TRUE.

a wake-up.

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvConfig](#page-68-3)

**Type** EcucFloatParamDef

**Range** [4E-5 .. 0.1]

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvConfig](#page-68-3)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_EthTrcv\_00065] Parameter Name** EthTrcvWakeupLocalEnabled

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthTrcv\_00070]**

**Parameter Name** EthTrcvWakeupLocalDurationTime

dependency: This parameter is only valid, if EthTrcvWakeupSleepOnDatalineEnabled

If the parameter is set to TRUE, the Ethernet hardware (PHY) wake up when receiving a remote wake-up (e.g. via 100Base-T1 data line) triggered by the connected

dependency: This parameter is only valid, if EthTrcvWakeupSleepOnDatalineEnabled

active communication request (ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST)

dependency: This parameter is only valid, if EthTrcvWakeupSleepOnDatalineEnabled

communication request (ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST) was

The value shall be an integral multiple of EthTrcvMainFunctionPeriod.

4

**Description** Specifies if remote wake-up is enabled (TRUE) or disabled (FALSE) for OA TC10 compliant Ethernet hardware (PHY).

**Link time** –

**Post-build time** –

**Description** Specifies the repetitions to trigger a wake-up request (according to OA TC10), if an

**Pre-compile time** X All Variants

was triggered by the upperlayer.

**Link time** –

**Post-build time** –

**Description** Specifies the repetition period in seconds of a wake-up request, if an active

5

80 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

triggered by the upperlayer.

**Pre-compile time** X All Variants

is set to TRUE.

communication partner.

is set to TRUE.

is set to TRUE.

**Parameter Name** EthTrcvWakeUpRequestRepetitionPeriod

**Parameter Name** EthTrcvWakeupRequestNumberOfRepetitions

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvConfig](#page-68-3)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvConfig](#page-68-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvConfig](#page-68-3)

**Multiplicity** 0..1

**SWS Item [ECUC\_EthTrcv\_00062]**

**Value Configuration Class**

**SWS Item [ECUC\_EthTrcv\_00066] Parameter Name** EthTrcvWakeupRemoteEnabled

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTrcv\_00075]**

**Type** EcucIntegerParamDef

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter is only valid, if EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE and EthTrcvSleepRequestNumberOfRepetitions is set greater than 0.

Ethernet hardware (PHY) and if the functionality (wake-up and sleep on dataline) is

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

5

81 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Specifies if wake-up on data line according to OA TC10 is supported by the used

to OA TC10 by the used Ethernet hardware (PHY).

**Type** EcucFloatParamDef

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvConfig](#page-68-3)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvConfig](#page-68-3)

**SWS Item [ECUC\_EthTrcv\_00051] Parameter Name** EthTrcvConfigEcucPartitionRef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTrcv\_00064]**

**Parameter Name** EthTrcvWakeupSleepOnDatalineEnabled

enabled.

used.

**Multiplicity Configuration Class**

**Value Configuration Class**

4 **Description** Maps the Ethernet transceiver configuration to zero or one ECUC partitions. The

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

sources. At least one container is needed if EthTrcvWakeUp Support is not ETHTRCV\_WAKEUP\_NOT\_SUPPORTED.

can be extended by vendor-specific error references.

accessed by a MII interface or Switch interface.

transceiver driver is mapped to.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to the IcuChannel to enable/disable the interrupts for wakeups.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[EthTrcvDemEventParameterRefs](#page-84-1) 0..1 Container for the references to DemEventParameter elements

[EthTrcvMgmtInterface](#page-85-3) 0..1 The choice container allow to configure either the EthTrcv is

[EthTrcvWakeupMap](#page-87-2) 0..7 Container for the mapping of wake up reasons to wake up

82 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_EthTrcv\_00026] Parameter Name** EthTrcvIcuChannelRef **Parent Container** [EthTrcvConfig](#page-68-3)

**Type** Symbolic name reference to IcuChannel

**Container Name Multiplicity Scope / Dependency**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** Reference to EcucPartition

ECUC partition referenced is a subset of the ECUC partitions where the Ethernet

ETHTRCV\_E\_ACCESS: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

TRCV\_SPEED\_10: EcucEnumerationLiteralDef

+destination

TRCV\_SPEED\_100: EcucEnumerationLiteralDef TRCV\_SPEED\_1000: EcucEnumerationLiteralDef

> ETHTRCV\_DUPLEX\_MODE\_HALF: EcucEnumerationLiteralDef

> ETHTRCV\_DUPLEX\_MODE\_FULL: EcucEnumerationLiteralDef

TRCV\_PHYS\_LAYER\_TYPE\_1000BASE\_T1: EcucEnumerationLiteralDef

TRCV\_PHYS\_LAYER\_TYPE\_10BASE\_T1S: EcucEnumerationLiteralDef

TRCV\_MAC\_LAYER\_TYPE\_XXGMII: EcucEnumerationLiteralDef

TRCV\_MAC\_LAYER\_TYPE\_XGMII: EcucEnumerationLiteralDef

TRCV\_MAC\_LAYER\_TYPE\_XMII: EcucEnumerationLiteralDef

TRCV\_PHYS\_LAYER\_TYPE\_100BASE\_T1: EcucEnumerationLiteralDef

TRCV\_PHYS\_LAYER\_TYPE\_1000BASE\_T: EcucEnumerationLiteralDef

TRCV\_PHYS\_LAYER\_TYPE\_100BASE\_TX: EcucEnumerationLiteralDef

TRCV\_CONN\_NEG\_MASTER: EcucEnumerationLiteralDef

TRCV\_CONN\_NEG\_NONE: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

**Figure 10.1: EthTrcvConfig (1/2)**

83 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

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

+literal

+literal +literal

> TRCV\_CONN\_NEG\_SLAVE: EcucEnumerationLiteralDef

TRCV\_CONN\_NEG\_AUTO: EcucEnumerationLiteralDef

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

EthTrcvConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthTrcvIdx: EcucIntegerParamDef

EthTrcvDemEventParameterRefs: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

EthTrcvMgmtInterface: EcucChoiceContainerDef

EthTrcvSpeed: EcucEnumerationParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

EthTrcvDuplexMode: EcucEnumerationParamDef

EthTrcvPhysLayerType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTrcvConnNeg: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

EthTrcvMacLayerType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 withAuto = true symbolicNameValue = true

+subContainer

+subContainer

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

IcuChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 (from ICU)

STANDARD: EcucEnumerationLiteralDef

REDUCED: EcucEnumerationLiteralDef

REVERSED: EcucEnumerationLiteralDef

SERIAL: EcucEnumerationLiteralDef

UNIVERSAL\_SERIAL: EcucEnumerationLiteralDef

LIGHT: EcucEnumerationLiteralDef

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EcucPartition)

> min = 1 max = 255 defaultValue = 32 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

ETH\_MAC\_LAYER\_SPEED\_10M: EcucEnumerationLiteralDef

ETH\_MAC\_LAYER\_SPEED\_100M: EcucEnumerationLiteralDef

ETH\_MAC\_LAYER\_SPEED\_1G: EcucEnumerationLiteralDef

ETH\_MAC\_LAYER\_SPEED\_2500M: EcucEnumerationLiteralDef

ETH\_MAC\_LAYER\_SPEED\_10G: EcucEnumerationLiteralDef

EthTrcvPhysLayerPlcaTransmitOpportunityTimer: EcucIntegerParamDef

EthTrcvPhysLayerPlcaMaxBurstCount: EcucIntegerParamDef

EthTrcvWakeupMap: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 7

+literal

+literal

+literal

+literal

+literal

+subContainer

+literal

+literal

+literal

+literal

+literal

+literal

+destination

EthTrcvConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthTrcvIcuChannelRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference +destination

EthTrcvWakeUpCallout: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTrcvMacLayerSubType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

EthTrcvMacLayerSpeed: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTrcvConfigEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> min = 0 max = 255 defaultValue = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 defaultValue = 8 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+reference

EthTrcvPhysLayerPlcaLocalNodeId: EcucIntegerParamDef

EthTrcvPhysLayerPlcaNodeCount: EcucIntegerParamDef

**Figure 10.2: EthTrcvConfig (2/2)**

84 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-84-2"></span>**[SWS\_EthTrcv\_00157]** dThe ECUC partitions referenced by EthTrcvConfigEcucPartitionRef shall be a subset of the ECUC partitions referenced by EthTrcvEcucPartition

<span id="page-84-3"></span>**[SWS\_EthTrcv\_00158]** dEthTrcvConfig, EthCtrlConfig and EthSwtConfig (if existent in configuration) of one communication channel shall all reference the same ECUC

<span id="page-84-4"></span>**[SWS\_EthTrcv\_CONSTR\_00001]** dIf EthTrcvEcucPartitionRef references one or more ECUC partitions, EthTrcvConfigEcucPartitionRef shall have a multiplicity of one and

**Description** Container for the references to DemEventParameter elements which shall be invoked

vendor-specific error references.

**Description** Reference to the DemEventParameter which shall be issued when the error "Transceiver access failed" has occurred.

<span id="page-84-1"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

85 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

reference one of these ECUC partitions as well.c*()*

<span id="page-84-0"></span>**10.2.4 EthTrcvDemEventParameterRefs**

**SWS Item [ECUC\_EthTrcv\_00017]**

**SWS Item [ECUC\_EthTrcv\_00018] Parameter Name** ETHTRCV\_E\_ACCESS

**Parent Container** [EthTrcvDemEventParameterRefs](#page-84-1)

**Type** Symbolic name reference to DemEventParameter

**Parent Container** [EthTrcvConfig](#page-68-3)

**Configuration Parameters**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Container Name** EthTrcvDemEventParameterRefs

Ref.c*()*

partition.c*()*

an Ethernet Controller and the Ethernet Transceiver. If this container is configured the EthTrcv shall call Eth\_WriteMii / Eth\_ ReadMii API to access the hardware ethernet tranceiver. Note: In case of external MACPHY use this parameter may be enabled.

between an Ethernet Switch and an Ethernet Transceiver. If this container is configured the EthTrcv shall call EthSwt\_WriteTrcv Register / EthSwt\_WriteTrcvRegister API to access the hardware

<span id="page-85-0"></span>**10.2.5 EthTrcvMgmtInterface**

**Post-Build Variant Multiplicity** false

<span id="page-85-1"></span>**10.2.5.1 EthTrcvMiiInterface**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_EthTrcv\_00037] Container Name** EthTrcvMiiInterface **Parent Container** [EthTrcvMgmtInterface](#page-85-3)

**SWS Item [ECUC\_EthTrcv\_00014]**

**Type** EcucIntegerParamDef

**Parameter Name** EthTrcvCtrlIdx **Parent Container** [EthTrcvMiiInterface](#page-85-4)

**Multiplicity** 1

**Range** 0 .. 255 **Default value** –

**Multiplicity Configuration Class**

**Container Choices**

**SWS Item [ECUC\_EthTrcv\_00036] Choice Container Name** EthTrcvMgmtInterface **Parent Container** [EthTrcvConfig](#page-68-3)

**Description** The choice container allow to configure either the EthTrcv is accessed by a MII

**Link time** –

**Post-build time** –

[EthTrcvMiiInterface](#page-85-4) 0..1 This container includes the MII interface configuration between

[EthTrcvSwitchInterface](#page-86-1) 0..1 This container includes the Switch interface configuration

**Description** This container includes the MII interface configuration between an Ethernet Controller

**Link time** –

<span id="page-85-2"></span>**Post-build time** –

5

86 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Description** Specifies the controller used for MII access to the transceiver

of external MACPHY use this parameter may be enabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

ethernet transceiver.

<span id="page-85-4"></span>and the Ethernet Transceiver. If this container is configured the EthTrcv shall call Eth\_ WriteMii / Eth\_ReadMii API to access the hardware ethernet tranceiver. Note: In case

<span id="page-85-3"></span>interface or Switch interface.

**Container Name Multiplicity Scope / Dependency**

4

**Description** Specifies the transceiver index used for MII access to the transceiver.

**Link time** –

**Post-build time** –

**Description** This container includes the Switch interface configuration between an Ethernet Switch

**Link time** –

**Post-build time** –

5

87 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Pre-compile time** X All Variants

ethernet transceiver.

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-86-1"></span>and an Ethernet Transceiver. If this container is configured the EthTrcv shall call Eth Swt\_WriteTrcvRegister / EthSwt\_WriteTrcvRegister API to access the hardware

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthTrcvMiiIdx **Parent Container** [EthTrcvMiiInterface](#page-85-4)

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-86-0"></span>**10.2.5.2 EthTrcvSwitchInterface**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Post-Build Variant Value** false

**Configuration Parameters**

**SWS Item [ECUC\_EthTrcv\_00040] Container Name** EthTrcvSwitchInterface **Parent Container** [EthTrcvMgmtInterface](#page-85-3)

**SWS Item [ECUC\_EthTrcv\_00042] Parameter Name** EthTrcvSwitchPortRef **Parent Container** [EthTrcvSwitchInterface](#page-86-1) **Description** Reference to a switch port.

**Type** Symbolic name reference to EthSwtPort

**SWS Item [ECUC\_EthTrcv\_00038]**

**Type** EcucIntegerParamDef

**Value Configuration Class**

4

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-87-3"></span>**[SWS\_EthTrcv\_00208]**{DRAFT} dThe EthTrcv shall collect the information of the Eth Swt Ports referring to the each EthTrcv instance (e.g. TrcvIdx) during configuration in order to call the EthSwt callbacks of MKA (e.g. EthSwt\_MacSecUpdateSecYIndication, EthSwt\_MacSecAddTxSaNotification, EthSwt\_MacSecAddRxSaNotification and Eth Swt\_MacSecGetMacSecStatsNotification). The EthSwtPort.EthSwtPortTrcvRef links

**Description** Container for the mapping of wake up reasons to wake up sources. At least one

5

88 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-87-2"></span><span id="page-87-1"></span>container is needed if EthTrcvWakeUpSupport is not ETHTRCV\_WAKEUP\_NOT\_

ETHTRCV\_WUR\_BUS 0x02: Bus wake up detected. Available if

ETHTRCV\_WUR\_GENERAL 0x01: General wake up detected, no distinct

supported by hardware.

reason supported by hardware.

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

<span id="page-87-0"></span>**10.2.6 EthTrcvWakeupMap**

**Configuration Parameters**

**Range**

**Multiplicity** 1

**SWS Item [ECUC\_EthTrcv\_00027] Container Name** EthTrcvWakeupMap **Parent Container** [EthTrcvConfig](#page-68-3)

**SWS Item [ECUC\_EthTrcv\_00033] Parameter Name** EthTrcvWakeupReason **Parent Container** [EthTrcvWakeupMap](#page-87-2)

**Type** EcucEnumerationParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthTrcv\_00041] Parameter Name** EthTrcvSwitchRef **Parent Container** [EthTrcvSwitchInterface](#page-86-1)

**Description** Reference to a switch configuration container.

an EthSwtPort to an EthTrcvIdx in the EthSwt configuration.c*()*

SUPPORTED.

**Description** This parameter defines the transceiver wake up reasons.

**Type** Symbolic name reference to EthSwtConfig

4

**Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

<span id="page-88-0"></span>**10.2.7 EthTrcvGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthTrcv\_00001]**

**SWS Item [ECUC\_EthTrcv\_00003] Parameter Name** EthTrcvDevErrorDetect **Parent Container** [EthTrcvGeneral](#page-88-1)

**Container Name** EthTrcvGeneral **Parent Container** [EthTrcv](#page-67-4)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthTrcv\_00029] Parameter Name** EthTrcvWakeupSourceRef **Parent Container** [EthTrcvWakeupMap](#page-87-2)

**Description** Configures the wake-up source defined in EcuM.

**Type** Symbolic name reference to EcuMWakeupSource

**Description** General configuration of Ethernet Transceiver Driver module

**Description** Switches the development error detection and notification on or off.

<span id="page-88-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

5

89 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Value Configuration Class**

ETHTRCV\_WUR\_INTERNAL 0x03: Internal wake up detected. Available if

ETHTRCV\_WUR\_POWER\_ON 0x05: Power on wake up detected. Available if

ETHTRCV\_WUR\_SYSERR 0x07: System error wake up detected. Available

ETHTRCV\_WUR\_RESET 0x04: Reset wake up detected. Available if

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

ETHTRCV\_WUR\_PIN 0x06: Pin wake up detected. Available if

supported by hardware.

supported by hardware.

supported by hardware.

supported by hardware.

if supported by hardware.

4

**Link time** –

<span id="page-89-2"></span>**Post-build time** –

**Description** Enable/disable the APIs for cable diagnostic: EthTrcv\_RunCableDiagnostic, EthTrcv\_

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

<span id="page-89-0"></span>TYPE\_10BASE\_T1S this parameter shall be set to FALSE.

**Pre-compile time** X All Variants

dependency: This parameter is relevant in case that EthTrcvPhysLayerType = TRCV\_ PHYS\_LAYER\_TYPE\_10BASE\_T1S. If PLCA mode is enabled via the parameter Eth TrcvEnablePLCA the following parameter must be configured: \* EthTrcvPhysLayerPlca LocalNodeID, \* EthTrcvPhysLayerPlcaTransmitOpportunityTime, \* EthTrcvPhysLayer PlcaNodeCount, \* EthTrcvPhysLayerPlcaMaxBurstTime, \* EthTrcvPhysLayerPlcaMax

**Description** Enables the transmission with PLCA (Physical Layer Collision Avoidance) TRUE: PLCA

enabled FALSE: PLCA disabled

**Link time** –

**Post-build time** –

5

90 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-89-1"></span>BurstCount.

**Description** Enables / Disables EthTrcv\_GetBaudRate API

dependency: If EthTrcvPhysLayerType is set to TRCV\_PHYS\_LAYER\_

GetCableDiagnosticsResult

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTrcv\_00054]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTrcv\_00055] Parameter Name** EthTrcvEnablePLCA **Parent Container** [EthTrcvGeneral](#page-88-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTrcv\_00010] Parameter Name** EthTrcvGetBaudRateApi

**Parent Container** [EthTrcvGeneral](#page-88-1)

**Multiplicity** 1

**Parameter Name** EthTrcvEnableCableDiagnosticApi

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvGeneral](#page-88-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

4

**Link time** –

<span id="page-90-0"></span>**Post-build time** –

**Description** Enables / Disables API to obtain the recent wake-up reason detected by the used

**Link time** –

<span id="page-90-2"></span>**Post-build time** –

**Link time** –

<span id="page-90-1"></span>**Post-build time** –

**Link time** –

**Post-build time** –

91 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

Ethernet hardware (e.g. PHY).

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTrcv\_00061] Parameter Name** EthTrcvGetBusWuReasonApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTrcv\_00011] Parameter Name** EthTrcvGetDuplexModeApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTrcv\_00009] Parameter Name** EthTrcvGetLinkStateApi

**Type** EcucBooleanParamDef

**Description** Enables / Disables EthTrcv\_GetDuplexMode API

**Description** Enables / Disables EthTrcv\_GetLinkState API

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvGeneral](#page-88-1)

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvGeneral](#page-88-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvGeneral](#page-88-1)

**Value Configuration Class**

**SWS Item [ECUC\_EthTrcv\_00046] Parameter Name** EthTrcvGetPhyIdentifierApi

**Type** EcucBooleanParamDef

**Description** Enables / Disables EthTrcv\_GetPhyIdentifier API.

<span id="page-91-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Only valid if EthTrcvWakeUpSupport is not ETHTRCV\_WAKEUP\_NOT\_

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Specifies the InstanceId of this module instance. If only one instance is present it shall

SUPPORTED

have the Id 0.

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

5

92 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Parent Container** [EthTrcvGeneral](#page-88-1)

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvGeneral](#page-88-1)

**Scope / Dependency** scope: local

**Parameter Name** EthTrcvIndex **Parent Container** [EthTrcvGeneral](#page-88-1)

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**SWS Item [ECUC\_EthTrcv\_00020]**

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthTrcv\_00031]**

**Type** EcucBooleanParamDef

**Parameter Name** EthTrcvGetTransceiverWakeupModeApi

**Description** Enables / Disables EthTrcv\_GetTransceiverWakeupMode API

**Multiplicity** 1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-build time** –

**Description** Specifies the period of main function EthTrcv\_MainFunction in seconds.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-92-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

5

93 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvGeneral](#page-88-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvGeneral](#page-88-1)

**Description** – **Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvGeneral](#page-88-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_EthTrcv\_00047] Parameter Name** EthTrcvSetPhyTestModeApi

**Type** EcucBooleanParamDef

**Description** Enables / Disables EthTrcv\_SetPhyTestMode API.

**SWS Item [ECUC\_EthTrcv\_00002] Parameter Name** EthTrcvMaxTrcvsSupported

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_EthTrcv\_00032] Parameter Name** EthTrcvMainFunctionPeriod

4

**Link time** –

<span id="page-93-0"></span>**Post-build time** –

**Link time** –

<span id="page-93-1"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

94 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Description** Enables / Disables version info API macro implementation

**Description** Enables / Disables EthTrcv\_StartAutoNegotiation API

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvGeneral](#page-88-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTrcvGeneral](#page-88-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_EthTrcv\_00008] Parameter Name** EthTrcvStartAutoNegotiationApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTrcv\_00004] Parameter Name** EthTrcvVersionInfoApi **Parent Container** [EthTrcvGeneral](#page-88-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTrcv\_00005] Parameter Name** EthTrcvVersionInfoApiMacro

**Type** EcucBooleanParamDef

**Description** Enables / Disables version info API

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Wake-up detection is done within the main function. Polling of the Ethernet hardware is only done, if a wake-up was signaled. Otherwise the

Wake-up detection is signaled by interrupt

Ethernet hardware is not checked for wake-up.Used e.g. if Ethernet hardware is OA TC10 compliant and the ECU maintain an

Wake-up detection is done by polling continuouslly within the main function

Wake up is not supported

**SWS Item [ECUC\_EthTrcv\_00030] Parameter Name** EthTrcvWakeUpSupport

**Type** EcucEnumerationParamDef

**Description** Configures how to detect a signaled wake-up by hardware: polling, asychronous check

WAKEUP\_NOT\_SUPPORTED.

ETHTRCV\_WAKEUP\_BY\_ ASYNCHRONOUS\_CHECK

ETHTRCV\_WAKEUP\_BY\_

ETHTRCV\_WAKEUP\_BY\_

ETHTRCV\_WAKEUP\_NOT\_

**Link time** –

**Post-build time** –

**Description** Maps the Ethernet transceiver driver to zero or multiple ECUC partitions to make the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

95 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

an independent instance in each of the partitions.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

INTERRUPT

SUPPORTED

POLLING

via signal, interrupt or to not used/not supported. In case detection of a wake-up is not support (e.g. wake-up detection not needed or Ethernet hardware does not support wake-up detection), the BSWMD pre-configuration shall be set to ETHTRCV\_

Ethernet switch.

modules API available in this partition. The Ethernet transceiver driver will operate as

**Parent Container** [EthTrcvGeneral](#page-88-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthTrcv\_00050] Parameter Name** EthTrcvEcucPartitionRef **Parent Container** [EthTrcvGeneral](#page-88-1)

**Type** Reference to EcucPartition

**Value Configuration Class**

**Range**

EthTrcvMaxTrcvsSupported: EcucIntegerParamDef defaultValue = 1 max = 255 min = 0

EthTrcvVersionInfoApiMacro: EcucBooleanParamDef defaultValue = false EthTrcvStartAutoNegotiationApi: EcucBooleanParamDef

EthTrcvDevErrorDetect: EcucBooleanParamDef defaultValue = false

EthTrcvGetDuplexModeApi: EcucBooleanParamDef

EthTrcvGetBaudRateApi: EcucBooleanParamDef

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

+parameter

**Figure 10.3: EthTrcvGeneral (1/2)**

96 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

EthTrcvVersionInfoApi: EcucBooleanParamDef defaultValue = false

EthTrcvGetLinkStateApi: EcucBooleanParamDef

> min = 0 max = 255

EthTrcvIndex: EcucIntegerParamDef

EthTrcvGetTransceiverWakeupModeApi: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 EthTrcvMainFunctionPeriod: EcucFloatParamDef min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

EthTrcv: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

EthTrcvGeneral: EcucParamConfContainerDef

+container

ETHTRCV\_WAKEUP\_BY\_POLLING: EcucEnumerationLiteralDef

ETHTRCV\_WAKEUP\_BY\_INTERRUPT: EcucEnumerationLiteralDef

ETHTRCV\_WAKEUP\_NOT\_SUPPORTED: EcucEnumerationLiteralDef

ETHTRCV\_WAKEUP\_BY\_ASYNCHRONOUS\_CHECK: EcucEnumerationLiteralDef

> EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EcucPartition)

EthTrcvGeneral: EcucParamConfContainerDef

EthTrcvWakeUpSupport: EcucEnumerationParamDef +literal

+literal

+literal

+literal

+destination

EthTrcvGetPhyIdentifierApi: EcucBooleanParamDef

EthTrcvEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

> EthTrcvSetPhyTestModeApi: EcucBooleanParamDef

EthTrcvEnableCableDiagnosticApi: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

EthTrcvEnablePLCA: EcucBooleanParamDef defaultValue = false

+parameter

+parameter

For details refer to the *chapter 10.3, "Published Information"* in [\[4\]](#page-12-7).

<span id="page-96-0"></span>**10.3 Published Information**

+parameter

+reference

+parameter

+parameter

+parameter

EthTrcvGetBusWuReasonApi: EcucBooleanParamDef defaultValue = false

**Figure 10.4: EthTrcvGeneral (2/2)**

<span id="page-96-1"></span>**[SWS\_EthTrcv\_00156]** dThe module will operate as an independent instance in each of the partitions, means the called API will only target the partition it is called in.c*()*

97 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-97-0"></span>**A Not applicable requirements**

98 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

No items.

<span id="page-98-0"></span>**B Change history of AUTOSAR traceable items**

**AUTOSAR Release R23-11**

<span id="page-98-2"></span>**B.1.1 Added Specification Items in R23-11**

<span id="page-98-3"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-98-4"></span>**B.1.3 Deleted Specification Items in R23-11**

<span id="page-98-5"></span>**B.1.4 Added Constraints in R23-11**

<span id="page-98-6"></span>**B.1.5 Changed Constraints in R23-11**

<span id="page-98-7"></span>**B.1.6 Deleted Constraints in R23-11**

**Number Heading**

[\[SWS\\_EthTrcv\\_-](#page-22-4)

[91015\]](#page-22-4)

none

none

none

none

none

<span id="page-98-1"></span>**B.1 Traceable item history of this document according to**

Definiton of runtime errors in module EthTrcv

**Table B.1: Added Specification Items in R23-11**

99 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-99-0"></span>**B.2 Traceable item history of this document according to**

**Table B.2: Added Specification Items in R22-11**

100 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**AUTOSAR Release R22-11**

<span id="page-99-1"></span>**B.2.1 Added Specification Items in R22-11**

**Number Heading**

[\[SWS\\_EthTrcv\\_-](#page-87-3)

[\[SWS\\_EthTrcv\\_-](#page-50-1)

[\[SWS\\_EthTrcv\\_-](#page-51-2)

[\[SWS\\_EthTrcv\\_-](#page-51-3)

[\[SWS\\_EthTrcv\\_-](#page-53-2)

[\[SWS\\_EthTrcv\\_-](#page-52-1)

[\[SWS\\_EthTrcv\\_-](#page-53-3)

[\[SWS\\_EthTrcv\\_-](#page-54-1)

[\[SWS\\_EthTrcv\\_-](#page-55-2)

[\[SWS\\_EthTrcv\\_-](#page-55-3)

[\[SWS\\_EthTrcv\\_-](#page-56-1)

[\[SWS\\_EthTrcv\\_-](#page-57-2)

[\[SWS\\_EthTrcv\\_-](#page-57-3)

[\[SWS\\_EthTrcv\\_-](#page-58-2)

[\[SWS\\_EthTrcv\\_-](#page-58-3)

[\[SWS\\_EthTrcv\\_-](#page-59-1)

[\[SWS\\_EthTrcv\\_-](#page-60-1)

[00208\]](#page-87-3)

[91026\]](#page-50-1)

[91027\]](#page-51-2)

[91028\]](#page-51-3)

[91029\]](#page-53-2)

[91030\]](#page-52-1)

[91031\]](#page-53-3)

[91032\]](#page-54-1)

[91033\]](#page-55-2)

[91034\]](#page-55-3)

[91035\]](#page-56-1)

[91036\]](#page-57-2)

[91037\]](#page-57-3)

[91038\]](#page-58-2)

[91039\]](#page-58-3)

[91040\]](#page-59-1)

[91041\]](#page-60-1)

<span id="page-100-0"></span>**B.2.2 Changed Specification Items in R22-11**

**Number Heading**

[\[SWS\\_EthTrcv\\_-](#page-21-3)

[\[SWS\\_EthTrcv\\_-](#page-23-5)

[\[SWS\\_EthTrcv\\_-](#page-28-6)

[\[SWS\\_EthTrcv\\_-](#page-30-2)

[\[SWS\\_EthTrcv\\_-](#page-34-2)

[\[SWS\\_EthTrcv\\_-](#page-38-1)

[\[SWS\\_EthTrcv\\_-](#page-40-3)

[\[SWS\\_EthTrcv\\_-](#page-42-2)

[\[SWS\\_EthTrcv\\_-](#page-43-1)

[\[SWS\\_EthTrcv\\_-](#page-49-2)

[\[SWS\\_EthTrcv\\_-](#page-64-1)

[\[SWS\\_EthTrcv\\_-](#page-64-2)

[\[SWS\\_EthTrcv\\_-](#page-23-6)

[\[SWS\\_EthTrcv\\_-](#page-24-5)

[\[SWS\\_EthTrcv\\_-](#page-24-6)

[\[SWS\\_EthTrcv\\_-](#page-24-7)

[\[SWS\\_EthTrcv\\_-](#page-25-5)

[\[SWS\\_EthTrcv\\_-](#page-62-4)

[\[SWS\\_EthTrcv\\_-](#page-61-3)

[\[SWS\\_EthTrcv\\_-](#page-61-4)

5

101 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

[00017\]](#page-21-3)

[00027\]](#page-23-5)

[00028\]](#page-28-6)

[00042\]](#page-30-2)

[00048\]](#page-34-2)

[00055\]](#page-38-1)

[00061\]](#page-40-3)

[00068\]](#page-42-2)

[00075\]](#page-43-1)

[00082\]](#page-49-2)

[00085\]](#page-64-1)

[00086\]](#page-64-2)

[00098\]](#page-23-6)

[00100\]](#page-24-5)

[00101\]](#page-24-6)

[00102\]](#page-24-7)

[00103\]](#page-25-5)

[00106\]](#page-62-4)

[00108\]](#page-61-3)

[00109\]](#page-61-4)

4

5

102 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Number Heading**

[\[SWS\\_EthTrcv\\_-](#page-25-2)

[\[SWS\\_EthTrcv\\_-](#page-36-2)

[\[SWS\\_EthTrcv\\_-](#page-65-2)

[\[SWS\\_EthTrcv\\_-](#page-30-1)

[\[SWS\\_EthTrcv\\_-](#page-28-4)

[\[SWS\\_EthTrcv\\_-](#page-29-3)

[\[SWS\\_EthTrcv\\_-](#page-29-4)

[\[SWS\\_EthTrcv\\_-](#page-31-2)

[\[SWS\\_EthTrcv\\_-](#page-45-3)

[\[SWS\\_EthTrcv\\_-](#page-26-2)

[\[SWS\\_EthTrcv\\_-](#page-44-2)

[\[SWS\\_EthTrcv\\_-](#page-26-3)

[\[SWS\\_EthTrcv\\_-](#page-45-4)

[\[SWS\\_EthTrcv\\_-](#page-27-2)

[\[SWS\\_EthTrcv\\_-](#page-46-1)

[\[SWS\\_EthTrcv\\_-](#page-27-3)

[\[SWS\\_EthTrcv\\_-](#page-47-2)

[\[SWS\\_EthTrcv\\_-](#page-48-2)

[\[SWS\\_EthTrcv\\_-](#page-47-3)

[\[SWS\\_EthTrcv\\_-](#page-35-1)

[\[SWS\\_EthTrcv\\_-](#page-28-7)

[\[SWS\\_EthTrcv\\_-](#page-48-3)

[00114\]](#page-25-2)

[00134\]](#page-36-2)

[00144\]](#page-65-2)

[00201\]](#page-30-1)

[00203\]](#page-28-4)

[00204\]](#page-29-3)

[00205\]](#page-29-4)

[00206\]](#page-31-2)

[91001\]](#page-45-3)

[91002\]](#page-26-2)

[91003\]](#page-44-2)

[91004\]](#page-26-3)

[91005\]](#page-45-4)

[91006\]](#page-27-2)

[91007\]](#page-46-1)

[91008\]](#page-27-3)

[91009\]](#page-47-2)

[91010\]](#page-48-2)

[91011\]](#page-47-3)

[91012\]](#page-35-1)

[91013\]](#page-28-7)

[91014\]](#page-48-3)

4

**Table B.3: Changed Specification Items in R22-11**

**Table B.4: Deleted Specification Items in R22-11**

103 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Number Heading**

**Number Heading**

<span id="page-102-1"></span>**B.2.4 Added Constraints in R22-11**

<span id="page-102-2"></span>**B.2.5 Changed Constraints in R22-11**

<span id="page-102-3"></span>**B.2.6 Deleted Constraints in R22-11**

<span id="page-102-0"></span>**B.2.3 Deleted Specification Items in R22-11**

[\[SWS\\_EthTrcv\\_-](#page-39-3)

[SWS\_EthTrcv\_-

00139]

none

none

none

[91025\]](#page-39-3)

<span id="page-103-0"></span>**B.3 Traceable item history of this document according to**

5

104 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**AUTOSAR Release R21-11**

<span id="page-103-1"></span>**B.3.1 Added Specification Items "in R21-11"**

**Number Heading**

[\[SWS\\_EthTrcv\\_-](#page-17-2)

[\[SWS\\_EthTrcv\\_-](#page-17-3)

[\[SWS\\_EthTrcv\\_-](#page-17-4)

[\[SWS\\_EthTrcv\\_-](#page-17-5)

[\[SWS\\_EthTrcv\\_-](#page-17-6)

[\[SWS\\_EthTrcv\\_-](#page-18-3)

[\[SWS\\_EthTrcv\\_-](#page-18-4)

[\[SWS\\_EthTrcv\\_-](#page-18-5)

[\[SWS\\_EthTrcv\\_-](#page-18-6)

[\[SWS\\_EthTrcv\\_-](#page-18-7)

[\[SWS\\_EthTrcv\\_-](#page-18-8)

[\[SWS\\_EthTrcv\\_-](#page-18-9)

[\[SWS\\_EthTrcv\\_-](#page-21-3)

[\[SWS\\_EthTrcv\\_-](#page-23-5)

[\[SWS\\_EthTrcv\\_-](#page-28-6)

[\[SWS\\_EthTrcv\\_-](#page-28-3)

[\[SWS\\_EthTrcv\\_-](#page-29-1)

[\[SWS\\_EthTrcv\\_-](#page-29-6)

[00003\]](#page-17-2)

[00004\]](#page-17-3)

[00005\]](#page-17-4)

[00006\]](#page-17-5)

[00007\]](#page-17-6)

[00009\]](#page-18-3)

[00010\]](#page-18-4)

[00011\]](#page-18-5)

[00012\]](#page-18-6)

[00013\]](#page-18-7)

[00014\]](#page-18-8)

[00015\]](#page-18-9)

[00017\]](#page-21-3)

[00027\]](#page-23-5)

[00028\]](#page-28-6)

[00029\]](#page-28-3)

[00030\]](#page-29-1)

[00032\]](#page-29-6)

4

5

105 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Number Heading**

[\[SWS\\_EthTrcv\\_-](#page-29-2)

[\[SWS\\_EthTrcv\\_-](#page-29-7)

[\[SWS\\_EthTrcv\\_-](#page-30-2)

[\[SWS\\_EthTrcv\\_-](#page-31-3)

[\[SWS\\_EthTrcv\\_-](#page-34-3)

[\[SWS\\_EthTrcv\\_-](#page-34-4)

[\[SWS\\_EthTrcv\\_-](#page-34-5)

[\[SWS\\_EthTrcv\\_-](#page-34-2)

[\[SWS\\_EthTrcv\\_-](#page-35-2)

[\[SWS\\_EthTrcv\\_-](#page-35-3)

[\[SWS\\_EthTrcv\\_-](#page-35-4)

[\[SWS\\_EthTrcv\\_-](#page-35-5)

[\[SWS\\_EthTrcv\\_-](#page-35-6)

[\[SWS\\_EthTrcv\\_-](#page-38-1)

[\[SWS\\_EthTrcv\\_-](#page-38-2)

[\[SWS\\_EthTrcv\\_-](#page-38-3)

[\[SWS\\_EthTrcv\\_-](#page-39-4)

[\[SWS\\_EthTrcv\\_-](#page-39-2)

[\[SWS\\_EthTrcv\\_-](#page-39-5)

[\[SWS\\_EthTrcv\\_-](#page-40-3)

[\[SWS\\_EthTrcv\\_-](#page-41-1)

[\[SWS\\_EthTrcv\\_-](#page-41-2)

[00035\]](#page-29-2)

[00040\]](#page-29-7)

[00042\]](#page-30-2)

[00043\]](#page-31-3)

[00044\]](#page-34-3)

[00045\]](#page-34-4)

[00047\]](#page-34-5)

[00048\]](#page-34-2)

[00049\]](#page-35-2)

[00050\]](#page-35-3)

[00051\]](#page-35-4)

[00052\]](#page-35-5)

[00054\]](#page-35-6)

[00055\]](#page-38-1)

[00056\]](#page-38-2)

[00057\]](#page-38-3)

[00058\]](#page-39-4)

[00059\]](#page-39-2)

[00060\]](#page-39-5)

[00061\]](#page-40-3)

[00062\]](#page-41-1)

[00063\]](#page-41-2)

4

5

106 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Number Heading**

[\[SWS\\_EthTrcv\\_-](#page-41-3)

[\[SWS\\_EthTrcv\\_-](#page-41-4)

[\[SWS\\_EthTrcv\\_-](#page-41-5)

[\[SWS\\_EthTrcv\\_-](#page-41-6)

[\[SWS\\_EthTrcv\\_-](#page-42-2)

[\[SWS\\_EthTrcv\\_-](#page-42-3)

[\[SWS\\_EthTrcv\\_-](#page-43-2)

[\[SWS\\_EthTrcv\\_-](#page-43-3)

[\[SWS\\_EthTrcv\\_-](#page-43-4)

[\[SWS\\_EthTrcv\\_-](#page-43-5)

[\[SWS\\_EthTrcv\\_-](#page-43-6)

[\[SWS\\_EthTrcv\\_-](#page-43-1)

[\[SWS\\_EthTrcv\\_-](#page-43-7)

[\[SWS\\_EthTrcv\\_-](#page-43-8)

[\[SWS\\_EthTrcv\\_-](#page-44-3)

[\[SWS\\_EthTrcv\\_-](#page-44-4)

[\[SWS\\_EthTrcv\\_-](#page-44-5)

[\[SWS\\_EthTrcv\\_-](#page-44-6)

[\[SWS\\_EthTrcv\\_-](#page-49-2)

[\[SWS\\_EthTrcv\\_-](#page-64-1)

[\[SWS\\_EthTrcv\\_-](#page-64-2)

[\[SWS\\_EthTrcv\\_-](#page-39-6)

[00064\]](#page-41-3)

[00065\]](#page-41-4)

[00066\]](#page-41-5)

[00067\]](#page-41-6)

[00068\]](#page-42-2)

[00069\]](#page-42-3)

[00070\]](#page-43-2)

[00071\]](#page-43-3)

[00072\]](#page-43-4)

[00073\]](#page-43-5)

[00074\]](#page-43-6)

[00075\]](#page-43-1)

[00076\]](#page-43-7)

[00077\]](#page-43-8)

[00078\]](#page-44-3)

[00079\]](#page-44-4)

[00080\]](#page-44-5)

[00081\]](#page-44-6)

[00082\]](#page-49-2)

[00085\]](#page-64-1)

[00086\]](#page-64-2)

[00088\]](#page-39-6)

4

5

107 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Number Heading**

[\[SWS\\_EthTrcv\\_-](#page-43-9)

[\[SWS\\_EthTrcv\\_-](#page-44-7)

[\[SWS\\_EthTrcv\\_-](#page-50-2)

[\[SWS\\_EthTrcv\\_-](#page-34-6)

[\[SWS\\_EthTrcv\\_-](#page-23-6)

[\[SWS\\_EthTrcv\\_-](#page-24-5)

[\[SWS\\_EthTrcv\\_-](#page-24-6)

[\[SWS\\_EthTrcv\\_-](#page-24-7)

[\[SWS\\_EthTrcv\\_-](#page-25-5)

[\[SWS\\_EthTrcv\\_-](#page-34-7)

[\[SWS\\_EthTrcv\\_-](#page-22-5)

[\[SWS\\_EthTrcv\\_-](#page-62-4)

[\[SWS\\_EthTrcv\\_-](#page-62-5)

[\[SWS\\_EthTrcv\\_-](#page-61-3)

[\[SWS\\_EthTrcv\\_-](#page-61-4)

[\[SWS\\_EthTrcv\\_-](#page-18-2)

[\[SWS\\_EthTrcv\\_-](#page-19-2)

[\[SWS\\_EthTrcv\\_-](#page-19-3)

[\[SWS\\_EthTrcv\\_-](#page-25-2)

[\[SWS\\_EthTrcv\\_-](#page-29-5)

[\[SWS\\_EthTrcv\\_-](#page-31-4)

[\[SWS\\_EthTrcv\\_-](#page-32-1)

[00089\]](#page-43-9)

[00090\]](#page-44-7)

[00093\]](#page-50-2)

[00094\]](#page-34-6)

[00098\]](#page-23-6)

[00100\]](#page-24-5)

[00101\]](#page-24-6)

[00102\]](#page-24-7)

[00103\]](#page-25-5)

[00104\]](#page-34-7)

[00105\]](#page-22-5)

[00106\]](#page-62-4)

[00107\]](#page-62-5)

[00108\]](#page-61-3)

[00109\]](#page-61-4)

[00110\]](#page-18-2)

[00111\]](#page-19-2)

[00112\]](#page-19-3)

[00114\]](#page-25-2)

[00115\]](#page-29-5)

[00117\]](#page-31-4)

[00118\]](#page-32-1)

4

5

108 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Number Heading**

[\[SWS\\_EthTrcv\\_-](#page-36-2)

[\[SWS\\_EthTrcv\\_-](#page-37-0)

[\[SWS\\_EthTrcv\\_-](#page-38-4)

[\[SWS\\_EthTrcv\\_-](#page-38-5)

[SWS\_EthTrcv\_-

[\[SWS\\_EthTrcv\\_-](#page-38-6)

[\[SWS\\_EthTrcv\\_-](#page-62-6)

[\[SWS\\_EthTrcv\\_-](#page-65-2)

[\[SWS\\_EthTrcv\\_-](#page-65-3)

[\[SWS\\_EthTrcv\\_-](#page-19-1)

[\[SWS\\_EthTrcv\\_-](#page-44-1)

[\[SWS\\_EthTrcv\\_-](#page-46-2)

[\[SWS\\_EthTrcv\\_-](#page-45-2)

[\[SWS\\_EthTrcv\\_-](#page-39-7)

[\[SWS\\_EthTrcv\\_-](#page-40-4)

[\[SWS\\_EthTrcv\\_-](#page-40-5)

[\[SWS\\_EthTrcv\\_-](#page-40-6)

[\[SWS\\_EthTrcv\\_-](#page-67-5)

[\[SWS\\_EthTrcv\\_-](#page-96-1)

[\[SWS\\_EthTrcv\\_-](#page-84-2)

[\[SWS\\_EthTrcv\\_-](#page-84-3)

[\[SWS\\_EthTrcv\\_-](#page-20-2)

[00134\]](#page-36-2)

[00135\]](#page-37-0)

[00137\]](#page-38-4)

[00138\]](#page-38-5)

00139]

[00140\]](#page-38-6)

[00141\]](#page-62-6)

[00144\]](#page-65-2)

[00145\]](#page-65-3)

[00146\]](#page-19-1)

[00147\]](#page-44-1)

[00148\]](#page-46-2)

[00149\]](#page-45-2)

[00151\]](#page-39-7)

[00152\]](#page-40-4)

[00153\]](#page-40-5)

[00154\]](#page-40-6)

[00155\]](#page-67-5)

[00156\]](#page-96-1)

[00157\]](#page-84-2)

[00158\]](#page-84-3)

[00159\]](#page-20-2)

4

5

109 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Number Heading**

[\[SWS\\_EthTrcv\\_-](#page-20-3)

[\[SWS\\_EthTrcv\\_-](#page-21-4)

[\[SWS\\_EthTrcv\\_-](#page-21-2)

[\[SWS\\_EthTrcv\\_-](#page-30-3)

[\[SWS\\_EthTrcv\\_-](#page-40-7)

[\[SWS\\_EthTrcv\\_-](#page-44-8)

[\[SWS\\_EthTrcv\\_-](#page-45-5)

[\[SWS\\_EthTrcv\\_-](#page-46-3)

[\[SWS\\_EthTrcv\\_-](#page-44-9)

[\[SWS\\_EthTrcv\\_-](#page-47-4)

[\[SWS\\_EthTrcv\\_-](#page-48-4)

[\[SWS\\_EthTrcv\\_-](#page-48-5)

[\[SWS\\_EthTrcv\\_-](#page-50-3)

[\[SWS\\_EthTrcv\\_-](#page-49-1)

[\[SWS\\_EthTrcv\\_-](#page-49-3)

[\[SWS\\_EthTrcv\\_-](#page-49-4)

[\[SWS\\_EthTrcv\\_-](#page-49-5)

[\[SWS\\_EthTrcv\\_-](#page-49-6)

[\[SWS\\_EthTrcv\\_-](#page-31-5)

[\[SWS\\_EthTrcv\\_-](#page-31-1)

[\[SWS\\_EthTrcv\\_-](#page-32-2)

[\[SWS\\_EthTrcv\\_-](#page-32-3)

[00160\]](#page-20-3)

[00161\]](#page-21-4)

[00162\]](#page-21-2)

[00163\]](#page-30-3)

[00165\]](#page-40-7)

[00166\]](#page-44-8)

[00167\]](#page-45-5)

[00168\]](#page-46-3)

[00169\]](#page-44-9)

[00170\]](#page-47-4)

[00171\]](#page-48-4)

[00172\]](#page-48-5)

[00173\]](#page-50-3)

[00174\]](#page-49-1)

[00175\]](#page-49-3)

[00176\]](#page-49-4)

[00177\]](#page-49-5)

[00178\]](#page-49-6)

[00179\]](#page-31-5)

[00180\]](#page-31-1)

[00181\]](#page-32-2)

[00182\]](#page-32-3)

4

5

110 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

**Number Heading**

[\[SWS\\_EthTrcv\\_-](#page-33-0)

[\[SWS\\_EthTrcv\\_-](#page-33-1)

[\[SWS\\_EthTrcv\\_-](#page-37-1)

[\[SWS\\_EthTrcv\\_-](#page-36-1)

[\[SWS\\_EthTrcv\\_-](#page-36-3)

[\[SWS\\_EthTrcv\\_-](#page-36-4)

[\[SWS\\_EthTrcv\\_-](#page-36-5)

[\[SWS\\_EthTrcv\\_-](#page-36-6)

[\[SWS\\_EthTrcv\\_-](#page-62-2)

[\[SWS\\_EthTrcv\\_-](#page-62-3)

[\[SWS\\_EthTrcv\\_-](#page-63-2)

[\[SWS\\_EthTrcv\\_-](#page-63-4)

[\[SWS\\_EthTrcv\\_-](#page-63-5)

[\[SWS\\_EthTrcv\\_-](#page-63-3)

[\[SWS\\_EthTrcv\\_-](#page-40-2)

[\[SWS\\_EthTrcv\\_-](#page-42-4)

[\[SWS\\_EthTrcv\\_-](#page-42-5)

[\[SWS\\_EthTrcv\\_-](#page-42-6)

[\[SWS\\_EthTrcv\\_-](#page-30-1)

[\[SWS\\_EthTrcv\\_-](#page-37-2)

[\[SWS\\_EthTrcv\\_-](#page-28-4)

[\[SWS\\_EthTrcv\\_-](#page-29-3)

[00183\]](#page-33-0)

[00184\]](#page-33-1)

[00185\]](#page-37-1)

[00186\]](#page-36-1)

[00187\]](#page-36-3)

[00188\]](#page-36-4)

[00189\]](#page-36-5)

[00190\]](#page-36-6)

[00191\]](#page-62-2)

[00192\]](#page-62-3)

[00193\]](#page-63-2)

[00194\]](#page-63-4)

[00195\]](#page-63-5)

[00196\]](#page-63-3)

[00197\]](#page-40-2)

[00198\]](#page-42-4)

[00199\]](#page-42-5)

[00200\]](#page-42-6)

[00201\]](#page-30-1)

[00202\]](#page-37-2)

[00203\]](#page-28-4)

[00204\]](#page-29-3)

4

**Table B.5: Added Specification Items in R21-11**

111 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-110-0"></span>**B.3.2 Changed Specification Items "in R21-11"**

**Number Heading**

[\[SWS\\_EthTrcv\\_-](#page-29-4)

[\[SWS\\_EthTrcv\\_-](#page-31-2)

[\[SWS\\_EthTrcv\\_-](#page-33-2)

[\[SWS\\_EthTrcv\\_-](#page-45-3)

[\[SWS\\_EthTrcv\\_-](#page-26-2)

[\[SWS\\_EthTrcv\\_-](#page-44-2)

[\[SWS\\_EthTrcv\\_-](#page-26-3)

[\[SWS\\_EthTrcv\\_-](#page-45-4)

[\[SWS\\_EthTrcv\\_-](#page-27-2)

[\[SWS\\_EthTrcv\\_-](#page-46-1)

[\[SWS\\_EthTrcv\\_-](#page-27-3)

[\[SWS\\_EthTrcv\\_-](#page-47-2)

[\[SWS\\_EthTrcv\\_-](#page-48-2)

[\[SWS\\_EthTrcv\\_-](#page-47-3)

[\[SWS\\_EthTrcv\\_-](#page-35-1)

[\[SWS\\_EthTrcv\\_-](#page-28-7)

[\[SWS\\_EthTrcv\\_-](#page-48-3)

[\[SWS\\_EthTrcv\\_-](#page-39-3)

[\[SWS\\_EthTrcv\\_-](#page-84-4) [CONSTR\\_00001\]](#page-84-4)

[00205\]](#page-29-4)

[00206\]](#page-31-2)

[00207\]](#page-33-2)

[91001\]](#page-45-3)

[91002\]](#page-26-2)

[91003\]](#page-44-2)

[91004\]](#page-26-3)

[91005\]](#page-45-4)

[91006\]](#page-27-2)

[91007\]](#page-46-1)

[91008\]](#page-27-3)

[91009\]](#page-47-2)

[91010\]](#page-48-2)

[91011\]](#page-47-3)

[91012\]](#page-35-1)

[91013\]](#page-28-7)

[91014\]](#page-48-3)

[91025\]](#page-39-3)

none

<span id="page-111-0"></span>**B.3.3 Deleted Specification Items "in R21-11"**

<span id="page-111-1"></span>**B.3.4 Added Constraints "in R21-11"**

<span id="page-111-2"></span>**B.3.5 Changed Constraints "in R21-11"**

<span id="page-111-3"></span>**B.3.6 Deleted Constraints "in R21-11"**

112 of 112 Document ID 431: AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

none

none

none

none