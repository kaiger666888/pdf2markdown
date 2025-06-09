• Possibility to explicitly request or release Ethernet link state added • Replace usage of EthTrcv\_ModeType

• Support for 2500 MBit/s Ethernet

• Fix Ethernet Hardware Initialization • Changed Document Status from

• Clarified Port Mirroring concepts. • Introduced timeout for ARL table

• Added counter synchronization for

• minor corrections / clarifications /

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

editorial changes; For details please refer to the ChangeDocumentation

with the Eth\_ModeType

connection

entries

— AUTOSAR CONFIDENTIAL —

Final to published

cascaded switches

<span id="page-0-0"></span>**Document Title** Specification of Ethernet Switch Driver

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

1 of 149

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 656

• Restructured VLAN-membership as

a port-related configuration

• Introduced configuration of rate

• Introduced filter configuration for

• Introduced Types to read HW-

• Introduced Compensation of

• Added testing functionality for

Time Synchronization

diagnostic use cases

of switch configuration

VLAN or PNC.

• Initial Release

— AUTOSAR CONFIDENTIAL —

• Introduced configuration of minimum

statistic by List pointer; reorganized interfaces to read HW-statistics.

Ethernet switch delays for Global

• Add / update elements to describe MAC interface and physical interface

• Added Possibility to switch off ports and switch instances according to

• Introduced interfaces for verification

• minor corrections / clarifications /

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

editorial changes; For details please refer to the ChangeDocumentation

policers on ingress side

double tagged frames

buffer size for FIFOS

parameter

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2 of 149

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

3 of 149

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and abbreviations](#page-8-0) 9

[3 Related documentation](#page-8-1) 9

[4 Constraints and assumptions](#page-9-1) 10

[5 Dependencies to other modules](#page-10-0) 11

[6 Requirements Tracing](#page-10-1) 11

[7 Functional specification](#page-16-0) 17

[7.1 Ethernet BSW stack](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.1.1 Indexing scheme](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.2 Ethernet Switch Port Mirroring](#page-18-0) . . . . . . . . . . . . . . . . . 19 [7.1.3 State Handling](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.1.4 Handling of cable diagnostic](#page-19-1) . . . . . . . . . . . . . . . . . . 20 [7.1.5 Functional Description](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . 21 [7.1.5.1 Learning Phase at Start-up](#page-20-1) . . . . . . . . . . . . . . 21 [7.1.5.2 Configuration of Egress Port Structure](#page-23-0) . . . . . . . . 24 [7.1.5.3 Vlan-Membership on Switch-ports](#page-25-0) . . . . . . . . . . 26 [7.1.5.4 Rate Policing on Ingress Side](#page-26-0) . . . . . . . . . . . . . 27 [7.1.5.5 VLAN-modification at ingress side](#page-26-1) . . . . . . . . . . 27 [7.1.5.6 Priority-Code-Point-Regeneration](#page-27-0) . . . . . . . . . . . 28 [7.1.5.7 Direct Traffic Class Assignement](#page-27-1) . . . . . . . . . . . 28

[7.1.5.8 Behavior in case of untagged frames in a VLAN net-](#page-27-2)

[7.1.5.9 Behavior in case of double tagged frames in a VLAN](#page-28-0)

[7.1.5.12 Counter synchronization of Ethernet switches which](#page-30-0)

[7.2 Error Classifications](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.2.1 Development Errors](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . 33 [7.2.2 Runtime Errors](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.2.3 Transient Faults](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . 36

— AUTOSAR CONFIDENTIAL —

[7.1.5.10 Switch Management support](#page-28-1) . . . . . . . . . . . . . 29 [7.1.5.11 Global Time support](#page-29-0) . . . . . . . . . . . . . . . . . . 30

[7.1.5.13 Verification of Configuration](#page-30-1) . . . . . . . . . . . . . . 31 [7.1.5.14 Testing and Diagnostic of Switch Ports](#page-31-0) . . . . . . . . 32 [7.1.5.15 Low Power Mode Support](#page-32-0) . . . . . . . . . . . . . . . 33

[work](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28

[network](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . 29

[are connected via uplink ports](#page-30-0) . . . . . . . . . . . . . 31

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

[3.1 Input documents & related standards and norms](#page-8-2) . . . . . . . . . . . . 9 [3.2 Related specification](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . 10

**Table of Contents**

4 of 149

[7.2.4 Production Errors](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.2.5 Extended Production Errors](#page-35-3) . . . . . . . . . . . . . . . . . . . 36

[8 API specification](#page-36-0) 37

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

5 of 149

[8.1 Imported types](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.2 Type definitions](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.2.1 EthSwt\\_StateType](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.2.2 EthSwt\\_ConfigType](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . 39 [8.2.3 EthSwt\\_MacLearningType](#page-38-1) . . . . . . . . . . . . . . . . . . . 39 [8.2.4 EthSwt\\_MgmtInfoType](#page-39-0) . . . . . . . . . . . . . . . . . . . . . 40 [8.2.5 EthSwt\\_PortMirrorCfgType](#page-39-1) . . . . . . . . . . . . . . . . . . . 40 [8.2.6 EthSwt\\_PortMirrorStateType](#page-41-0) . . . . . . . . . . . . . . . . . . 42 [8.2.7 EthSwt\\_ReturnType](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . 42 [8.2.8 EthSwt\\_MgmtOwner](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . 43 [8.2.9 EthSwt\\_Mgmt\\_ObjectType](#page-42-1) . . . . . . . . . . . . . . . . . . . 43 [8.2.10 EthSwt\\_MgmtObjectValidType](#page-43-0) . . . . . . . . . . . . . . . . . 44 [8.3 Function definitions](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.3.1 EthSwt\\_Init](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.3.2 EthSwt\\_SetSwitchPortMode](#page-45-0) . . . . . . . . . . . . . . . . . . 46 [8.3.3 EthSwt\\_GetSwitchPortMode](#page-46-0) . . . . . . . . . . . . . . . . . . 47 [8.3.4 EthSwt\\_StartSwitchPortAutoNegotiation](#page-47-0) . . . . . . . . . . . . 48 [8.3.5 EthSwt\\_GetLinkState](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . 49 [8.3.6 EthSwt\\_GetBaudRate](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . 50 [8.3.7 EthSwt\\_GetDuplexMode](#page-49-1) . . . . . . . . . . . . . . . . . . . . 50 [8.3.8 EthSwt\\_GetPortMacAddr](#page-50-0) . . . . . . . . . . . . . . . . . . . . 51 [8.3.9 EthSwt\\_GetArlTable](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . 52 [8.3.10 EthSwt\\_GetCounterValues](#page-52-0) . . . . . . . . . . . . . . . . . . . 53 [8.3.11 EthSwt\\_GetRxStats](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . 54 [8.3.12 EthSwt\\_GetTxStats](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . 55 [8.3.13 EthSwt\\_GetTxErrorCounterValues](#page-54-1) . . . . . . . . . . . . . . . 55 [8.3.14 EthSwt\\_GetSwitchReg](#page-55-0) . . . . . . . . . . . . . . . . . . . . . 56 [8.3.15 EthSwt\\_SetSwitchReg](#page-56-0) . . . . . . . . . . . . . . . . . . . . . 57 [8.3.16 EthSwt\\_ReadTrcvRegister](#page-57-0) . . . . . . . . . . . . . . . . . . . 58 [8.3.17 EthSwt\\_WriteTrcvRegister](#page-57-1) . . . . . . . . . . . . . . . . . . . 58 [8.3.18 EthSwt\\_EnableVlan](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . 59 [8.3.19 EthSwt\\_StoreConfiguration](#page-59-0) . . . . . . . . . . . . . . . . . . . 60 [8.3.20 EthSwt\\_ResetConfiguration](#page-60-0) . . . . . . . . . . . . . . . . . . . 61 [8.3.21 EthSwt\\_SetMacLearningMode](#page-60-1) . . . . . . . . . . . . . . . . . 61 [8.3.22 EthSwt\\_GetMacLearningMode](#page-61-0) . . . . . . . . . . . . . . . . . 62 [8.3.23 EthSwt\\_NvmSingleBlockCallback](#page-62-0) . . . . . . . . . . . . . . . 63 [8.3.24 EthSwt\\_GetVersionInfo](#page-63-0) . . . . . . . . . . . . . . . . . . . . . 64 [8.3.25 EthSwt\\_EthRxProcessFrame](#page-64-0) . . . . . . . . . . . . . . . . . . 65 [8.3.26 EthSwt\\_EthRxFinishedIndication](#page-65-0) . . . . . . . . . . . . . . . . 66 [8.3.27 EthSwt\\_EthTxPrepareFrame](#page-65-1) . . . . . . . . . . . . . . . . . . 66 [8.3.28 EthSwt\\_EthTxAdaptBufferLength](#page-66-0) . . . . . . . . . . . . . . . 67 [8.3.29 EthSwt\\_SetMgmtInfo](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . 68

[8.3.30 EthSwt\\_EthTxProcessFrame](#page-68-0) . . . . . . . . . . . . . . . . . . 69 [8.3.31 EthSwt\\_EthTxFinishedIndication](#page-68-1) . . . . . . . . . . . . . . . . 69 [8.3.32 EthSwt\\_PortEnableTimeStamp](#page-69-0) . . . . . . . . . . . . . . . . . 70 [8.3.33 EthSwt\\_VerifyConfig](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . 71 [8.3.34 EthSwt\\_SetForwardingMode](#page-70-1) . . . . . . . . . . . . . . . . . . 71 [8.3.35 EthSwt\\_GetPortSignalQuality](#page-71-0) . . . . . . . . . . . . . . . . . . 72 [8.3.36 EthSwt\\_GetPortIdentifier](#page-72-0) . . . . . . . . . . . . . . . . . . . . 73 [8.3.37 EthSwt\\_GetSwitchIdentifier](#page-73-0) . . . . . . . . . . . . . . . . . . . 74 [8.3.38 EthSwt\\_WritePortMirrorConfiguration](#page-73-1) . . . . . . . . . . . . . 74 [8.3.39 EthSwt\\_ReadPortMirrorConfiguration](#page-75-0) . . . . . . . . . . . . . 76 [8.3.40 EthSwt\\_DeletePortMirrorConfiguration](#page-75-1) . . . . . . . . . . . . 76 [8.3.41 EthSwt\\_GetPortMirrorState](#page-76-0) . . . . . . . . . . . . . . . . . . . 77 [8.3.42 EthSwt\\_SetPortMirrorState](#page-77-0) . . . . . . . . . . . . . . . . . . . 78 [8.3.43 EthSwt\\_SetPortTestMode](#page-78-0) . . . . . . . . . . . . . . . . . . . . 79 [8.3.44 EthSwt\\_SetPortLoopbackMode](#page-78-1) . . . . . . . . . . . . . . . . 79 [8.3.45 EthSwt\\_SetPortTxMode](#page-79-0) . . . . . . . . . . . . . . . . . . . . . 80 [8.3.46 EthSwt\\_RunPortCableDiagnostic](#page-80-0) . . . . . . . . . . . . . . . 81 [8.3.47 EthSwt\\_GetPortCableDiagnosticsResult](#page-81-0) . . . . . . . . . . . 82 [8.3.48 EthSwt\\_GetCfgDataRaw](#page-82-0) . . . . . . . . . . . . . . . . . . . . 83 [8.3.49 EthSwt\\_GetCfgDataInfo](#page-82-1) . . . . . . . . . . . . . . . . . . . . . 83 [8.3.50 EthSwt\\_PortLinkStateRequest](#page-83-0) . . . . . . . . . . . . . . . . . 84 [8.3.51 EthSwt\\_GetMaxFIFOBufferFillLevel](#page-84-0) . . . . . . . . . . . . . . 85 [8.3.52 EthSwt\\_GetRxMgmtObject](#page-85-0) . . . . . . . . . . . . . . . . . . . 86 [8.3.53 EthSwt\\_GetTxMgmtObject](#page-86-0) . . . . . . . . . . . . . . . . . . . 87 [8.4 Callback notifications](#page-86-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [8.4.1 EthSwtPersistentConfigurationResultCallback](#page-86-2) . . . . . . . . 87 [8.5 Scheduled functions](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [8.5.1 EthSwt\\_MainFunction](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . 88 [8.5.2 EthSwt\\_BackgroundTask](#page-87-2) . . . . . . . . . . . . . . . . . . . . 88 [8.6 Expected interfaces](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [8.6.1 Mandatory Interfaces](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . 89 [8.6.2 Optional Interfaces](#page-88-2) . . . . . . . . . . . . . . . . . . . . . . . . 89 [8.6.3 Configurable interfaces](#page-89-0) . . . . . . . . . . . . . . . . . . . . . 90 [8.6.3.1 <EthSwtLinkDownCallout>](#page-89-1) . . . . . . . . . . . . . . 90 [8.6.3.2 <EthSwtLinkUpCallout>](#page-90-0) . . . . . . . . . . . . . . . . 91 [8.6.3.3 <GetCfgDataRawDone>](#page-90-1) . . . . . . . . . . . . . . . . 91

[8.7 Service Interfaces](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92

[9.1 Switch Management support](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . . 94

[10.1 Containers and configuration parameters](#page-95-1) . . . . . . . . . . . . . . . . . 96 [10.1.1 EthSwt](#page-95-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [10.1.2 EthSwtConfig](#page-95-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [10.1.3 EthSwtDemEventParameterRefs](#page-99-0) . . . . . . . . . . . . . . . . 100 [10.1.4 EthSwtGeneral](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 102

[9 Sequence diagrams](#page-91-1) 92

[10 Configuration specification](#page-95-0) 96

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

6 of 149

[10.1.5 EthSwtPort](#page-120-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 121 [10.1.6 EthSwtPortIngress](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . . . 128 [10.1.7 EthSwtPortPolicer](#page-131-0) . . . . . . . . . . . . . . . . . . . . . . . . 132 [10.1.8 EthSwtPriorityTrafficClassAssignment](#page-135-0) . . . . . . . . . . . . . 136 [10.1.9 EthSwtPortEgress](#page-136-0) . . . . . . . . . . . . . . . . . . . . . . . . 137 [10.1.10 EthSwtPortScheduler](#page-138-0) . . . . . . . . . . . . . . . . . . . . . . 139 [10.1.11 EthSwtPortSchedulerPredecessor](#page-139-0) . . . . . . . . . . . . . . . 140 [10.1.12 EthSwtPortShaper](#page-140-0) . . . . . . . . . . . . . . . . . . . . . . . . 141 [10.1.13 EthSwtPortFifo](#page-141-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 142 [10.1.14 EthSwtPortVlanMembership](#page-143-0) . . . . . . . . . . . . . . . . . . 144 [10.1.15 EthSwtSpi](#page-144-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 145 [10.1.16 EthSwt Spi Sequence](#page-145-0) . . . . . . . . . . . . . . . . . . . . . . 146 [10.1.17 EthSwtNvm](#page-147-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 148 [10.2 Constraints](#page-148-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 149

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

7 of 149

<span id="page-7-0"></span>**1 Introduction and functional overview**

This indicates the main task of the Ethernet Switch Driver:

a configuration parameter of the Ethernet Interface.

done via the Ethernet Driver [\[4\]](#page-8-6) or the SPI driver [\[5\]](#page-8-7).

to the Communication Hardware Abstraction.

technology in a uniform manner.

8 of 149

In the AUTOSAR Layered Software Architecture [\[1\]](#page-8-3), the Ethernet Switch Driver belongs

Provide to the upper layers (e.g. Ethernet Interface [\[2\]](#page-8-4)) a hardware independent interface comprising a switch with several ports. This interface shall be uniform for all Ethernet switches. Thus, the upper layers may access the underlying communication

A single Ethernet Switch Driver module supports only one type of switch hardware. The Ethernet physical layer ports are configured by the Ethernet Transceiver Driver[\[3\]](#page-8-5). The Ethernet Switch Driver's prefix generates a unique namespace. The Ethernet Interface can access different Ethernet controller types using different Ethernet Switch Drivers using this prefix. The decision which driver to use to access a particular transceiver is

[Figure](#page-7-1) [1.1](#page-7-1) depicts the lower part of the Ethernet stack. Accesses via an SPI- and MII/MDIO-Hardware-Interface for switch specific configuration or functions are directly

<span id="page-7-1"></span>**Figure 1.1: Ethernet Switch Driver in layer architecture**

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

provided by Ethernet controllers to access Ethernet

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

Abbreviation / Acronym: Description:

<span id="page-8-1"></span>**3 Related documentation**

<span id="page-8-3"></span>[1] Layered Software Architecture

<span id="page-8-4"></span>[2] Specification of Ethernet Interface

<span id="page-8-6"></span>[4] Specification of Ethernet Driver

AUTOSAR\_TR\_Glossary

AUTOSAR\_SRS\_Ethernet

<span id="page-8-8"></span>[6] Glossary

9 of 149

AUTOSAR\_SWS\_EthernetDriver

<span id="page-8-7"></span>[5] Specification of SPI Handler/Driver AUTOSAR\_SWS\_SPIHandlerDriver

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SRS\_BSWGeneral

AUTOSAR\_SWS\_EthernetInterface

<span id="page-8-5"></span>[3] Specification of Ethernet Transceiver Driver AUTOSAR\_SWS\_EthernetTransceiverDriver

<span id="page-8-9"></span>[7] General Specification of Basic Software Modules

<span id="page-8-10"></span>[8] Requirements on Ethernet Support in AUTOSAR

<span id="page-8-11"></span>[9] General Requirements on Basic Software Modules

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

DEM Diagnostic Event Manager module EcuM ECU State Manager module

MDIO Management Data Input/Output

<span id="page-8-2"></span>**3.1 Input documents & related standards and norms**

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

sary].

The glossary below includes acronyms and abbreviations and terms relevant to the Network Management Interface module that are not included in the [\[6,](#page-8-8) AUTOSAR glos-

Eth Ethernet Controller Driver (AUTOSAR BSW module) EthIf Ethernet Interface (AUTOSAR BSW module)

EthTrcv Ethernet Transceiver Driver (AUTOSAR BSW module) MII Media Independent Interface (standardized interface

transceivers)

<span id="page-9-4"></span>[10] IEEE 802.1Q-2011 - IEEE Standard for Local and metropolitan area networks - Media Access Control (MAC) Bridges and Virtual Bridged Local Area Networks

AUTOSAR provides a General Specification on Basic Software [\[7,](#page-8-9) SWS\_BSWGeneral]

Thus, the specifications [SWS\_BSWGeneral] [\[7\]](#page-8-9), SRS\_Ethernet [\[8\]](#page-8-10) shall be consid-

The Ethernet Switch Driver module is only able to handle a single thread of execution.

The implementation is limited to 10Mbit/s, 100MBit/s and 1000Mbit/s Ethernet and

Depending on the Ethernet hardware, it may become necessary that implementations deviate from API specifications in respect to the asynchronous/synchronous behavior.

• MAC-based Ingress Filtering: No filtering options for Ethernet frames based on

The Ethernet BSW stack is intended to be used wherever high data rates are required but no hard real-time is required. Of course, it can also be used for less-demanding

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

ered as additional and required specification for Ethernet Switch Driver.

transceivers connected via (gigabit) Media Independent Interface (xMII).

<span id="page-9-5"></span>[11] Specification of Time Synchronization over Ethernet AUTOSAR\_SWS\_TimeSyncOverEthernet

<span id="page-9-6"></span>[12] Specification of NVRAM Manager

<span id="page-9-0"></span>**3.2 Related specification**

<span id="page-9-2"></span>**4.1 Limitations**

AUTOSAR\_SWS\_NVRAMManager

which is also valid for Ethernet Switch Driver.

<span id="page-9-1"></span>**4 Constraints and assumptions**

The execution must not be pre-empted by itself.

MAC-addresses is supported.

<span id="page-9-3"></span>**4.2 Applicability to car domains**

use cases, i.e. for low data rates.

10 of 149

The switch driver does not support the following features:

<span id="page-10-0"></span>**5 Dependencies to other modules**

Modules that use the Ethernet Switch Driver module:

Modules used by the Ethernet Switch Driver module:

but requires their preceding initialization.

**Requirement Description Satisfied by**

hardware in a separate initialization function

shall provide a hardware

abstraction layer

provide version and identification

be able to initialize variables and

shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

<span id="page-10-1"></span>**6 Requirements Tracing**

<span id="page-10-4"></span>**[SRS\_BSW\_00003]** All software modules shall

information

<span id="page-10-5"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall

<span id="page-10-2"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software

<span id="page-10-3"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software

11 of 149

cessing the switch device.

ling/checking the ports.

Dependencies to other Modules:

Interface (MII).

This chapter lists the modules interacting with the Ethernet Switch Driver module.

• Ethernet Interface (EthIf) calls the Ethernet Switch driver for initializing and ac-

• Ethernet Controller Driver (Eth) for transceiver access via Media Independent

• Ethernet Transceiver Driver (EthTrcv) for configuring the PHY ports and control-

• The configuration of the Ethernet Switch device can be either via MDIO or SPI.

• On certain systems the Ethernet switch might share resources with other components, and may depend on their configuration. If those resources are within the scope of other modules (e.g. PLL configuration, memory mapping, etc.) the Ethernet Switch Driver module does not take care of configuring those components

The following tables reference the requirements specified in [\[8\]](#page-8-10) as well as [\[9\]](#page-8-11) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document.

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_EthSwt\\_00131\]](#page-18-1)

[\[SWS\\_EthSwt\\_00006\]](#page-43-3) [\[SWS\\_EthSwt\\_00007\]](#page-44-0) [\[SWS\\_EthSwt\\_00008\]](#page-44-1) [\[SWS\\_EthSwt\\_00011\]](#page-44-2)

[\[SWS\\_EthSwt\\_00099\]](#page-17-1) [\[SWS\\_EthSwt\\_00130\]](#page-17-2)

[\[SWS\\_EthSwt\\_00099\]](#page-17-1) [\[SWS\\_EthSwt\\_00130\]](#page-17-2)

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

In case of an SPI interface access to SPI module is necessary.

[\[SWS\\_EthSwt\\_00022\]](#page-46-1) [\[SWS\\_EthSwt\\_00029\]](#page-47-1) [\[SWS\\_EthSwt\\_00035\]](#page-47-2) [\[SWS\\_EthSwt\\_00042\]](#page-48-1) [\[SWS\\_EthSwt\\_00049\]](#page-49-2) [\[SWS\\_EthSwt\\_00056\]](#page-50-1) [\[SWS\\_EthSwt\\_00058\]](#page-63-1) [\[SWS\\_EthSwt\\_00090\]](#page-59-1) [\[SWS\\_EthSwt\\_00095\]](#page-60-2) [\[SWS\\_EthSwt\\_00109\]](#page-53-1) [\[SWS\\_EthSwt\\_00124\]](#page-64-1) [\[SWS\\_EthSwt\\_00129\]](#page-63-2) [\[SWS\\_EthSwt\\_00177\]](#page-59-2) [\[SWS\\_EthSwt\\_00186\]](#page-61-1) [\[SWS\\_EthSwt\\_00191\]](#page-62-1) [\[SWS\\_EthSwt\\_00202\]](#page-53-2) [\[SWS\\_EthSwt\\_00210\]](#page-56-1) [\[SWS\\_EthSwt\\_00215\]](#page-56-2) [\[SWS\\_EthSwt\\_00220\]](#page-57-2) [\[SWS\\_EthSwt\\_00225\]](#page-58-1) [\[SWS\\_EthSwt\\_00229\]](#page-52-1) [\[SWS\\_EthSwt\\_00230\]](#page-51-1) [\[SWS\\_EthSwt\\_00240\]](#page-28-2) [\[SWS\\_EthSwt\\_00243\]](#page-29-1) [\[SWS\\_EthSwt\\_00249\]](#page-65-2) [\[SWS\\_EthSwt\\_00253\]](#page-65-3) [\[SWS\\_EthSwt\\_00257\]](#page-66-1) [\[SWS\\_EthSwt\\_00261\]](#page-67-1) [\[SWS\\_EthSwt\\_00264\]](#page-67-2) [\[SWS\\_EthSwt\\_00268\]](#page-68-2) [\[SWS\\_EthSwt\\_00273\]](#page-69-1) [\[SWS\\_EthSwt\\_00287\]](#page-70-2) [\[SWS\\_EthSwt\\_00291\]](#page-71-1) [\[SWS\\_EthSwt\\_00297\]](#page-71-2) [\[SWS\\_EthSwt\\_00303\]](#page-72-1) [\[SWS\\_EthSwt\\_00308\]](#page-73-2) [\[SWS\\_EthSwt\\_00312\]](#page-74-0) [\[SWS\\_EthSwt\\_00317\]](#page-75-2) [\[SWS\\_EthSwt\\_00322\]](#page-77-1) [\[SWS\\_EthSwt\\_00327\]](#page-78-2) [\[SWS\\_EthSwt\\_00332\]](#page-78-3) [\[SWS\\_EthSwt\\_00338\]](#page-79-1) [\[SWS\\_EthSwt\\_00344\]](#page-80-1) [\[SWS\\_EthSwt\\_00350\]](#page-81-1) [\[SWS\\_EthSwt\\_00362\]](#page-54-2) [\[SWS\\_EthSwt\\_00370\]](#page-55-1) [\[SWS\\_EthSwt\\_00379\]](#page-69-2) [\[SWS\\_EthSwt\\_00403\]](#page-82-2) [\[SWS\\_EthSwt\\_00405\]](#page-83-1) [\[SWS\\_EthSwt\\_00427\]](#page-76-1) [\[SWS\\_EthSwt\\_00432\]](#page-85-1)

[\[SWS\\_EthSwt\\_00131\]](#page-18-1)

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-11-1"></span>**[SRS\_BSW\_00171]** Optional functionality of a

<span id="page-11-0"></span>**[SRS\_BSW\_00347]** A Naming seperation of different

be in place

12 of 149

instances of BSW drivers shall

— AUTOSAR CONFIDENTIAL —

Basic-SW component that is not required in the ECU shall be configurable at pre-compile-time

[\[SWS\\_EthSwt\\_00386\]](#page-34-0) [\[SWS\\_EthSwt\\_00387\]](#page-34-1) [\[SWS\\_EthSwt\\_00389\]](#page-34-2) [\[SWS\\_EthSwt\\_00390\]](#page-34-3) [\[SWS\\_EthSwt\\_00391\]](#page-34-4) [\[SWS\\_EthSwt\\_00392\]](#page-34-5) [\[SWS\\_EthSwt\\_00393\]](#page-34-6)

[\[SWS\\_EthSwt\\_00128\]](#page-63-3) [\[SWS\\_EthSwt\\_00164\]](#page-33-0)

[\[SWS\\_EthSwt\\_00113\]](#page-35-4) [\[SWS\\_EthSwt\\_00395\]](#page-35-5)

[\[SWS\\_EthSwt\\_00016\]](#page-45-1) [\[SWS\\_EthSwt\\_00164\]](#page-33-0)

[\[SWS\\_EthSwt\\_00165\]](#page-38-2)

[\[SWS\\_EthSwt\\_00123\]](#page-37-2)

[\[SWS\\_EthSwt\\_00120\]](#page-17-3) [\[SWS\\_EthSwt\\_00154\]](#page-34-7) [\[SWS\\_EthSwt\\_00156\]](#page-33-1) [\[SWS\\_EthSwt\\_00157\]](#page-33-2) [\[SWS\\_EthSwt\\_00180\]](#page-18-2)

[\[SWS\\_EthSwt\\_00114\]](#page-87-3) [\[SWS\\_EthSwt\\_00115\]](#page-87-4)

[\[SWS\\_EthSwt\\_00154\]](#page-34-7) [\[SWS\\_EthSwt\\_00156\]](#page-33-1) [\[SWS\\_EthSwt\\_00157\]](#page-33-2) [\[SWS\\_EthSwt\\_00180\]](#page-18-2)

[\[SWS\\_EthSwt\\_00154\]](#page-34-7) [\[SWS\\_EthSwt\\_00156\]](#page-33-1) [\[SWS\\_EthSwt\\_00157\]](#page-33-2) [\[SWS\\_EthSwt\\_00180\]](#page-18-2)

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-12-6"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

errors.

<span id="page-12-4"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

API

<span id="page-12-5"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

error

<span id="page-12-8"></span>**[SRS\_BSW\_00395]** The Basic Software Module

dependencies

module is called

BSW Scheduler

<span id="page-12-7"></span>**[SRS\_BSW\_00406]** A static status variable denoting

<span id="page-12-0"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

be done

<span id="page-12-9"></span>**[SRS\_BSW\_00433]** Main processing functions are

13 of 149

Modules shall allow the enabling/disabling of detection and reporting of development

Modules shall not return specific development error codes via the

<span id="page-12-3"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_EthSwt\\_00001\]](#page-32-3)

configuration for detecting an

if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW

instances of BSW modules shall

only allowed to be called from task bodies provided by the

<span id="page-12-1"></span>**[SRS\_BSW\_323]** No description [\[SWS\\_EthSwt\\_00009\]](#page-33-3)

<span id="page-12-2"></span>**[SRS\_BSW\_369]** No description [\[SWS\\_EthSwt\\_00009\]](#page-33-3)

— AUTOSAR CONFIDENTIAL —

specifications shall list all configuration parameter

[\[SWS\\_EthSwt\\_00032\]](#page-47-4) [\[SWS\\_EthSwt\\_00060\]](#page-50-2) [\[SWS\\_EthSwt\\_00061\]](#page-51-2) [\[SWS\\_EthSwt\\_00086\]](#page-59-3) [\[SWS\\_EthSwt\\_00087\]](#page-59-4) [\[SWS\\_EthSwt\\_00091\]](#page-60-3) [\[SWS\\_EthSwt\\_00092\]](#page-60-4) [\[SWS\\_EthSwt\\_00111\]](#page-51-3) [\[SWS\\_EthSwt\\_00117\]](#page-89-2) [\[SWS\\_EthSwt\\_00118\]](#page-90-2) [\[SWS\\_EthSwt\\_00125\]](#page-62-2) [\[SWS\\_EthSwt\\_00126\]](#page-63-4) [\[SWS\\_EthSwt\\_00127\]](#page-63-5) [\[SWS\\_EthSwt\\_00136\]](#page-22-0) [\[SWS\\_EthSwt\\_00162\]](#page-22-1) [\[SWS\\_EthSwt\\_00181\]](#page-22-2) [\[SWS\\_EthSwt\\_00182\]](#page-60-5) [\[SWS\\_EthSwt\\_00183\]](#page-61-2) [\[SWS\\_EthSwt\\_00187\]](#page-61-3) [\[SWS\\_EthSwt\\_00188\]](#page-62-3) [\[SWS\\_EthSwt\\_00193\]](#page-86-3) [\[SWS\\_EthSwt\\_00194\]](#page-86-4) [\[SWS\\_EthSwt\\_00196\]](#page-63-6) [\[SWS\\_EthSwt\\_00197\]](#page-52-2) [\[SWS\\_EthSwt\\_00203\]](#page-90-3) [\[SWS\\_EthSwt\\_00204\]](#page-90-4) [\[SWS\\_EthSwt\\_00226\]](#page-20-2) [\[SWS\\_EthSwt\\_00227\]](#page-38-3) [\[SWS\\_EthSwt\\_00228\]](#page-52-3) [\[SWS\\_EthSwt\\_00235\]](#page-52-4)

[\[SWS\\_EthSwt\\_00134\]](#page-26-2) [\[SWS\\_EthSwt\\_00172\]](#page-58-2) [\[SWS\\_EthSwt\\_00173\]](#page-59-5)

[\[SWS\\_EthSwt\\_00018\]](#page-45-2) [\[SWS\\_EthSwt\\_00019\]](#page-45-3) [\[SWS\\_EthSwt\\_00023\]](#page-46-2) [\[SWS\\_EthSwt\\_00025\]](#page-46-3) [\[SWS\\_EthSwt\\_00026\]](#page-46-4) [\[SWS\\_EthSwt\\_00038\]](#page-48-2) [\[SWS\\_EthSwt\\_00044\]](#page-49-3) [\[SWS\\_EthSwt\\_00045\]](#page-49-4) [\[SWS\\_EthSwt\\_00051\]](#page-49-5) [\[SWS\\_EthSwt\\_00052\]](#page-50-3) [\[SWS\\_EthSwt\\_00154\]](#page-34-7) [\[SWS\\_EthSwt\\_00156\]](#page-33-1) [\[SWS\\_EthSwt\\_00157\]](#page-33-2) [\[SWS\\_EthSwt\\_00164\]](#page-33-0) [\[SWS\\_EthSwt\\_00217\]](#page-57-3) [\[SWS\\_EthSwt\\_00222\]](#page-58-3) [\[SWS\\_EthSwt\\_00398\]](#page-46-5)

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-13-0"></span>**[SRS\_ETH\_00087]** Semi-Static Auto-Configuration [\[SWS\\_EthSwt\\_00031\]](#page-47-3)

<span id="page-13-1"></span>**[SRS\_ETH\_00114]** Ethernet Switch Filtering and Policing

underlying EthTrcv module(s)

— AUTOSAR CONFIDENTIAL —

<span id="page-13-2"></span>**[SRS\_ETH\_00118]** Transparent interface to

14 of 149

[\[SWS\\_EthSwt\\_00037\]](#page-48-3) [\[SWS\\_EthSwt\\_00038\]](#page-48-2) [\[SWS\\_EthSwt\\_00117\]](#page-89-2) [\[SWS\\_EthSwt\\_00118\]](#page-90-2) [\[SWS\\_EthSwt\\_00154\]](#page-34-7) [\[SWS\\_EthSwt\\_00203\]](#page-90-3) [\[SWS\\_EthSwt\\_00204\]](#page-90-4) [\[SWS\\_EthSwt\\_00430\]](#page-85-2) [\[SWS\\_EthSwt\\_00431\]](#page-85-3)

[\[SWS\\_EthSwt\\_00217\]](#page-57-3) [\[SWS\\_EthSwt\\_00222\]](#page-58-3)

[\[SWS\\_EthSwt\\_00133\]](#page-25-1) [\[SWS\\_EthSwt\\_00134\]](#page-26-2) [\[SWS\\_EthSwt\\_00135\]](#page-27-3) [\[SWS\\_EthSwt\\_00172\]](#page-58-2) [\[SWS\\_EthSwt\\_00173\]](#page-59-5) [\[SWS\\_EthSwt\\_00178\]](#page-27-4) [\[SWS\\_EthSwt\\_00179\]](#page-27-5) [\[SWS\\_EthSwt\\_00234\]](#page-25-2)

[\[SWS\\_EthSwt\\_00086\]](#page-59-3) [\[SWS\\_EthSwt\\_00087\]](#page-59-4) [\[SWS\\_EthSwt\\_00091\]](#page-60-3) [\[SWS\\_EthSwt\\_00092\]](#page-60-4) [\[SWS\\_EthSwt\\_00125\]](#page-62-2) [\[SWS\\_EthSwt\\_00126\]](#page-63-4) [\[SWS\\_EthSwt\\_00127\]](#page-63-5) [\[SWS\\_EthSwt\\_00136\]](#page-22-0) [\[SWS\\_EthSwt\\_00182\]](#page-60-5) [\[SWS\\_EthSwt\\_00183\]](#page-61-2) [\[SWS\\_EthSwt\\_00193\]](#page-86-3) [\[SWS\\_EthSwt\\_00194\]](#page-86-4) [\[SWS\\_EthSwt\\_00196\]](#page-63-6)

[\[SWS\\_EthSwt\\_00416\]](#page-18-3) [\[SWS\\_EthSwt\\_00417\]](#page-18-4) [\[SWS\\_EthSwt\\_00418\]](#page-18-5) [\[SWS\\_EthSwt\\_00419\]](#page-18-6) [\[SWS\\_EthSwt\\_00420\]](#page-19-2) [\[SWS\\_EthSwt\\_91017\]](#page-39-2) [\[SWS\\_EthSwt\\_91020\]](#page-41-2)

[\[SWS\\_EthSwt\\_00240\]](#page-28-2) [\[SWS\\_EthSwt\\_00241\]](#page-29-2) [\[SWS\\_EthSwt\\_00242\]](#page-29-3) [\[SWS\\_EthSwt\\_00243\]](#page-29-1) [\[SWS\\_EthSwt\\_00245\]](#page-30-2) [\[SWS\\_EthSwt\\_00282\]](#page-29-4) [\[SWS\\_EthSwt\\_00378\]](#page-30-3)

[\[SWS\\_EthSwt\\_00181\]](#page-22-2) [\[SWS\\_EthSwt\\_91012\]](#page-70-3) [\[SWS\\_EthSwt\\_91013\]](#page-70-4)

[\[SWS\\_EthSwt\\_00106\]](#page-53-3) [\[SWS\\_EthSwt\\_00199\]](#page-53-4) [\[SWS\\_EthSwt\\_00372\]](#page-54-3) [\[SWS\\_EthSwt\\_00373\]](#page-55-2)

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-14-5"></span>**[SRS\_ETH\_00119]** Access to hardware status of ports

<span id="page-14-7"></span>**[SRS\_ETH\_00120]** Hardware access via MII and/or SPI

<span id="page-14-1"></span>**[SRS\_ETH\_00122]** Persistent storage of

configurations

<span id="page-14-0"></span>**[SRS\_ETH\_00123]** Testing and diagnostic of switch ports

<span id="page-14-4"></span>**[SRS\_ETH\_00125]** The Ethernet Switch Driver shall

<span id="page-14-2"></span>**[SRS\_ETH\_00126]** Independent reset of host ECU

<span id="page-14-6"></span>**[SRS\_ETH\_00128]** The Ethernet Switch Driver shall

per port

15 of 149

management

support switch frame

and switch hardware

provide statistic counter values

— AUTOSAR CONFIDENTIAL —

<span id="page-14-3"></span>**[SRS\_ETH\_00121]** Configuration of forwarding rules [\[SWS\\_EthSwt\\_00132\]](#page-23-1)

[\[SWS\\_EthSwt\\_00233\]](#page-28-3)

[\[SWS\\_EthSwt\\_00206\]](#page-55-3) [\[SWS\\_EthSwt\\_00207\]](#page-56-3) [\[SWS\\_EthSwt\\_00211\]](#page-56-4) [\[SWS\\_EthSwt\\_00212\]](#page-56-5) [\[SWS\\_EthSwt\\_00216\]](#page-57-4) [\[SWS\\_EthSwt\\_00221\]](#page-57-5)

[\[SWS\\_EthSwt\\_00192\]](#page-89-3)

[\[SWS\\_EthSwt\\_00293\]](#page-71-3) [\[SWS\\_EthSwt\\_00299\]](#page-72-2) [\[SWS\\_EthSwt\\_00305\]](#page-73-3) [\[SWS\\_EthSwt\\_00309\]](#page-74-1) [\[SWS\\_EthSwt\\_00313\]](#page-75-3) [\[SWS\\_EthSwt\\_00318\]](#page-77-2) [\[SWS\\_EthSwt\\_00323\]](#page-77-3) [\[SWS\\_EthSwt\\_00328\]](#page-78-4) [\[SWS\\_EthSwt\\_00334\]](#page-79-2) [\[SWS\\_EthSwt\\_00340\]](#page-80-2) [\[SWS\\_EthSwt\\_00346\]](#page-81-2) [\[SWS\\_EthSwt\\_00421\]](#page-44-3) [\[SWS\\_EthSwt\\_00422\]](#page-44-4) [\[SWS\\_EthSwt\\_00424\]](#page-74-2) [\[SWS\\_EthSwt\\_00425\]](#page-76-2) [\[SWS\\_EthSwt\\_00426\]](#page-76-3) [\[SWS\\_EthSwt\\_91014\]](#page-71-4) [\[SWS\\_EthSwt\\_91015\]](#page-72-3) [\[SWS\\_EthSwt\\_91016\]](#page-73-4) [\[SWS\\_EthSwt\\_91018\]](#page-73-5) [\[SWS\\_EthSwt\\_91019\]](#page-75-4) [\[SWS\\_EthSwt\\_91021\]](#page-76-4) [\[SWS\\_EthSwt\\_91022\]](#page-77-4) [\[SWS\\_EthSwt\\_91023\]](#page-78-5) [\[SWS\\_EthSwt\\_91024\]](#page-79-3) [\[SWS\\_EthSwt\\_91025\]](#page-81-3) [\[SWS\\_EthSwt\\_91029\]](#page-78-6) [\[SWS\\_EthSwt\\_91030\]](#page-82-3) [\[SWS\\_EthSwt\\_91031\]](#page-82-4) [\[SWS\\_EthSwt\\_91032\]](#page-90-5)

[\[SWS\\_EthSwt\\_91002\]](#page-39-3) [\[SWS\\_EthSwt\\_91004\]](#page-64-2) [\[SWS\\_EthSwt\\_91005\]](#page-65-4) [\[SWS\\_EthSwt\\_91006\]](#page-65-5) [\[SWS\\_EthSwt\\_91007\]](#page-66-2) [\[SWS\\_EthSwt\\_91008\]](#page-67-3) [\[SWS\\_EthSwt\\_91009\]](#page-68-3) [\[SWS\\_EthSwt\\_91010\]](#page-68-4) [\[SWS\\_EthSwt\\_91028\]](#page-69-3)

[\[SWS\\_EthSwt\\_00292\]](#page-30-4)

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-15-5"></span>**[SRS\_ETH\_00458]** No description [\[SWS\\_EthSwt\\_00128\]](#page-63-3)

<span id="page-15-0"></span>**[SRS\_Eth\_00114]** Ethernet Switch Filtering and Policing

<span id="page-15-6"></span>**[SRS\_Eth\_00122]** Persistent storage of

<span id="page-15-4"></span>**[SRS\_Eth\_00120]** Hardware access via MII and/or SPI

configurations

<span id="page-15-3"></span>**[SRS\_Eth\_00123]** Testing and diagnostic of switch ports

<span id="page-15-2"></span>**[SRS\_Eth\_00125]** The Ethernet Switch Driver shall

<span id="page-15-1"></span>**[SRS\_Eth\_00126]** Independent reset of host ECU

16 of 149

management

support switch frame

and switch hardware

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_EthSwt\\_00198\]](#page-53-5) [\[SWS\\_EthSwt\\_00231\]](#page-52-5) [\[SWS\\_EthSwt\\_91000\]](#page-54-4) [\[SWS\\_EthSwt\\_91001\]](#page-54-5)

<span id="page-16-2"></span>**[SRS\_Eth\_00128]** The Ethernet Switch Driver shall

per port

<span id="page-16-0"></span>**7 Functional specification**

<span id="page-16-1"></span>**7.1 Ethernet BSW stack**

addressed transceiver driver.

17 of 149

provide statistic counter values

Ethernet BSW modules also form a layered software stack.

[chapter](#page-95-0) [10](#page-95-0) in some parts has to be written to the switch device.

As part of the AUTOSAR Layered Software Architecture according to [Figure](#page-17-4) [7.1,](#page-17-4) the

[Figure](#page-17-4) [7.1](#page-17-4) depicts the basic Ethernet BSW stack. The EthIf module accesses several switches using one or more Ethernet Switch Driver modules. The role of the Ethernet transceiver driver is to configure and control the physical layer ports (PHY) integrated into or connected to a switch. Whereas, the role of the Ethernet switch driver is the configuration and control of the switch. In case the Ethernet interface wants to access a PHY, it has to use the APIs of the switch driver which forward the API call to the

By separating the transceiver driver from the switch driver, different hardware architectures will be supported. In HW-Variant 1, the PHYs are separate devices from different vendors. They are connected via MII and MDIO to a switch which is integrated in to a µC. In HW-Variant 2, the switch has integrated PHYs. In HW-Variant 3, the µC can control the switch via MDIO or SPI and the switch has three external PHYs which can be controlled via MDIO. In this case, different Ethernet transceiver drivers might occur.

Please note that the functional behavior of the ingress and egress port of a switch is implemented in hardware in the switch devices (see [\[10\]](#page-9-4)). Thus, the configuration from

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-17-4"></span>**Figure 7.1: Basic Structure of the Ethernet BSW stack.(Note: The different hardware**

Users of the Ethernet Switch Driver identify switch resources using an indexing scheme

<span id="page-17-5"></span>**Figure 7.2: Ethernet Switch Driver indexing scheme**

<span id="page-17-1"></span>**[SWS\_EthSwt\_00099]** dThe Ethernet Switch Driver shall use a zero-based index to abstract the access for upper software layers.c*[\(SRS\\_BSW\\_00161,](#page-10-2) [SRS\\_BSW\\_00162\)](#page-10-3)*

<span id="page-17-2"></span>**[SWS\_EthSwt\_00130]** dThe SwitchPortIdx is an index for a port at the switch.c

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**variants are alternative setups)**

<span id="page-17-0"></span>**7.1.1 Indexing scheme**

as depicted in [Figure](#page-17-5) [7.2.](#page-17-5)

<span id="page-17-3"></span>*[\(SRS\\_BSW\\_00161,](#page-10-2) [SRS\\_BSW\\_00162\)](#page-10-3)*

18 of 149

**[SWS\_EthSwt\_00120]** dThe parameter EthSwtIdx within the configuration shall cor-

<span id="page-18-2"></span>**[SWS\_EthSwt\_00180]** dThe parameter [EthSwtIndex](#page-109-0) shall be used to distinguish different instances of a switch driver module in case the API Det\_ReportError (uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 ErrorId)

<span id="page-18-1"></span>**[SWS\_EthSwt\_00131]** dIn case different Switch devices are used in one ECU, the function names of the different Ethernet Switch drivers must be modified such that no two functions with the same names are generated. It is the responsibility of the user to take care that no two functions with the same names are configured. The names may be extended with a vendor ID or a type ID.c*[\(SRS\\_BSW\\_00003,](#page-10-4) [SRS\\_BSW\\_00347\)](#page-11-0)*

Ethernet switch port mirroring use the common established functionality of the Ethernet switch hardware to mirror traffic of one or more Ethernet switch ports (mirrored port) to a another Ethernet switch port (capture port). The mirroring configuration is given by the port mirror configuration (see [\[SWS\\_EthSwt\\_91017\]](#page-39-2)). The port mirror configuration is set up per Ethernet switch. The configuration is stored persistently by the Ethernet switch driver. Therefore a shadow buffer is used to store the port mirror configuration during runtime and stored persistently according to the NvM storing strategy (e.g. store the shadow buffer persistently upon ECU shutdown). The port mirror configuration could be activated and de-activated, respectively, explicitly via dedicated APIs. The port mirroring is controlled by a dedicated diagnostic CDD with receive diagnostic

**[SWS\_EthSwt\_00416]** dThe port mirror configuration (see [\[SWS\\_EthSwt\\_91017\]](#page-39-2) ) shall be written to a shadow buffer of the Ethernet switch driver per Ethernet Switch by

<span id="page-18-4"></span>**[SWS\_EthSwt\_00417]** dThe port mirror configuration shall be enabled and disabled, respectively, per Ethernet Switch by calling [EthSwt\\_SetPortMirrorState](#page-77-5). The current state of the stored port mirror configuration shall be stored persistently, to outlast an ECU reset and to restore the port mirroring activities after an ECU reset.c

**[SWS\_EthSwt\_00418]** dThe stored port mirror configuration shall be marked as "to be deleted" by calling [EthSwt\\_DeletePortMirrorConfiguration](#page-75-5), if the port mirroring of the given Ethernet switch index is disabled (see [\[SWS\\_EthSwt\\_91022\]](#page-77-4). Otherwise the request to delete the port mirror configuration shall be rejected.c*[\(SRS\\_ETH\\_-](#page-14-0)*

**Note:** The shadow buffer is stored persistently according to the NvM storing strategy,

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

calling [EthSwt\\_WritePortMirrorConfiguration](#page-74-3).c*[\(SRS\\_ETH\\_00123\)](#page-14-0)*

**Note:** One port mirror configuration is maintained per Ethernet switch.

<span id="page-18-6"></span>e.g. store the shadow buffer persistently upon ECU shutdown.

respond to the argument used in the API.c*[\(SRS\\_BSW\\_00413\)](#page-12-0)*

is called.c*[\(SRS\\_BSW\\_00413,](#page-12-0) [SRS\\_BSW\\_323,](#page-12-1) [SRS\\_BSW\\_369\)](#page-12-2)*

<span id="page-18-0"></span>**7.1.2 Ethernet Switch Port Mirroring**

<span id="page-18-5"></span>*[\(SRS\\_ETH\\_00123\)](#page-14-0)*

*[00123\)](#page-14-0)*

19 of 149

<span id="page-18-3"></span>request and forward them to the Ethernet switch driver.

**[SWS\_EthSwt\_00419]** dThe current port mirroring state shall be returned by calling

<span id="page-19-2"></span>**[SWS\_EthSwt\_00420]** dThe port mirror configuration per Ethernet switch shall be returned by calling [EthSwt\\_ReadPortMirrorConfiguration](#page-75-6).c*[\(SRS\\_ETH\\_00123\)](#page-14-0)*

**[SWS\_EthSwt\_00435]** dAll functions apart from [EthSwt\\_SetSwitchPortMode](#page-45-4), [EthSwt\\_GetSwitchPortMode](#page-46-6), [EthSwt\\_StartSwitchPortAutoNegotiation](#page-47-5), [EthSwt\\_GetLinkState](#page-48-4), [EthSwt\\_GetBaudRate](#page-49-6), [EthSwt\\_GetDuplexMode](#page-50-4), [EthSwt\\_ReadTrcvRegister](#page-57-6), [EthSwt\\_WriteTrcvRegister](#page-57-7), [EthSwt\\_Init](#page-43-4), [EthSwt\\_MainFunction](#page-87-5) and [EthSwt\\_BackgroundTask](#page-87-6) may only be called in state

If a function which can only run (succeed with E\_OK) in the states [ETHSWT\\_STATE\\_-](#page-38-5) [PORTINIT\\_COMPLETED](#page-38-5) and [ETHSWT\\_STATE\\_ACTIVE](#page-38-4) is called before state [ETH-](#page-38-5)[SWT\\_STATE\\_PORTINIT\\_COMPLETED](#page-38-5) is reached, the Ethernet switch driver shall raise

**[SWS\_EthSwt\_00436]** d[ETHSWT\\_STATE\\_PORTINIT\\_COMPLETED](#page-38-5) shall be reached

**Note:** [ETHSWT\\_STATE\\_PORTINIT\\_COMPLETED](#page-38-5) can be reached either by the function

**[SWS\_EthSwt\_00437]** d[ETHSWT\\_STATE\\_ACTIVE](#page-38-4) shall be reached, when the Ether-

**Note:** The initialization of the Ethernet switch takes longer than the initialization of the

Cable diagnostic measurement is triggered by calling [EthSwt\\_RunPortCableDiag](#page-80-3)[nostic](#page-80-3). The current state of the cable diagnostic measurement is polled by calling [EthSwt\\_GetPortCableDiagnosticsResult](#page-81-4). If [EthSwt\\_GetPortCableDiag](#page-81-4)[nosticsResult](#page-81-4) return with other value then ETHTRCV\_CABLEDIAG\_PENDING, then

Its up to the caller to re-trigger cable diagnostic again, if the measurement failed by

**[SWS\_EthSwt\_00428]** dThe cable diagnostic APIs ([EthSwt\\_RunPortCableDiag](#page-80-3)[nostic](#page-80-3), [EthSwt\\_GetPortCableDiagnosticsResult](#page-81-4)) shall only be called for Ethernet switch ports of a Ethernet switch, where the Ethernet switch ports reference an

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

[EthSwt\\_Init](#page-43-4) or by a background task (see [\[SWS\\_EthSwt\\_91104\]](#page-87-7)).

[EthSwt\\_GetPortMirrorState](#page-76-5).c*[\(SRS\\_ETH\\_00123\)](#page-14-0)*

the runtime error [ETHSWT\\_INIT\\_NOT\\_COMPLETED](#page-35-6).c*()*

as soon as the port initialization has finished.c*()*

net switch initialization has finished.c*()*

<span id="page-19-1"></span>**7.1.4 Handling of cable diagnostic**

the cable diagnostic has finished.

Ethernet transceiver.c*()*

20 of 149

returning ETHTRCV\_CABLEDIAG\_ERROR.

Ethernet switch ports.

<span id="page-19-0"></span>**7.1.3 State Handling**

[ETHSWT\\_STATE\\_ACTIVE](#page-38-4).

**Note:** The upper layer is a CDD that triggers the cable diagnostic measurement and maintains the cable diagnostic result. The EthSwt forwards the API calls to the EthTrcv

<span id="page-20-2"></span>**[SWS\_EthSwt\_00226]** dThe switch driver shall support a learning phase which can be

Note: After assembly and initial power-up of the network, three learning phases follow which include MAC-Learning and IP-Address Assignment. Afterwards the learned parameters are stored to one or several non-volatile memories to make them available for subsequent start-ups. This process is shown in [Figure](#page-20-3) [7.3.](#page-20-3) As an example for triggering this process, the DCM receives a diagnostic request via a bus system or a broadcast message in the Ethernet network. This diagnostic request can be forwarded to an SWC or CCD which triggers the auto-configuration process. However, the trigger

<span id="page-20-3"></span>**Figure 7.3: Learning Process**

MAC-Learning (Optional Step): In this phase, messages need to be sent through the network and the switch will learn new MAC addresses (cf. [Figure](#page-21-0) [7.4\)](#page-21-0). These MACaddresses will be stored in addition to predefined addresses, e.g. multicast MAC addresses which are configured during the vehicle network design. If static learning is

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

(see [\[SWS\\_EthSwt\\_00429\]](#page-81-5) and [\[SWS\\_EthSwt\\_00346\]](#page-81-2)).

divided into several sequential steps.c*[\(SRS\\_ETH\\_00087\)](#page-13-0)*

<span id="page-20-0"></span>**7.1.5 Functional Description**

is not part of this specification.

21 of 149

<span id="page-20-1"></span>**7.1.5.1 Learning Phase at Start-up**

executed, i.e. MAC address will be persistently stored, it might be possible to add

If software MAC learning is supported by switch hardware and the switch hardware expects an external µC (see Variant 2 and 3 in [Figure](#page-17-4) [7.1\)](#page-17-4), packets with unknown MAC Source Address will be routed to this µC. The MAC learning is done by integration code. It is intentionally not defined where this algorithm is located within the AUTOSAR stack

<span id="page-21-0"></span>**Figure 7.4: MAC-learning within the switch**

IP-Address Assignment: In this phase, ECUs without a predefined IP-address will start to acquire an IP-address via DHCP (cf. [Figure](#page-22-3) [7.5\)](#page-22-3). Thus, these ECUs will run a DHCP-client while the ECU with the switch will run a DHCP server. In order to be able to assign always the same IP-address to a certain node, the DHCP server needs the information at which port the MAC address has been received. This port information can be interpreted as a "domain name" in the internet which is resolved to an IP address using a domain name server (DNS). With this port information the DHCPserver will assign the IP-address according to the IP-Assignment Table to the node. As mentioned above, this allows the assignment of MAC addresses by the Tier 1 and assignment of IP addresses by the OEM. With this mechanism it is also possible to assign different IP addresses to several VLANs at the same port. For this purpose, the IP-Assignment Table needs to be extended with a VLAN-column. Please note that the

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

MAC-Learning-Phase can be combined with this phase.

22 of 149

dynamically learned entries in the tables.

as this might need a very time-optimized solution.

<span id="page-22-3"></span>**Figure 7.5: IP-address assignment via DHCP**

<span id="page-22-0"></span>**[SWS\_EthSwt\_00136]** dThe Ethernet Switch driver shall support an API which allows to store learned parameters like address resolution tables in a persistent manner by using the API [EthSwt\\_StoreConfiguration](#page-59-6). This persistent storage can be done in an NVRAM of the host CPU which runs the Ethernet Switch driver. Alternatively, this can be done in a memory of the switch itself. The trigger for storing the learned configuration or resetting the stored configuration can be done e.g. by a DCM.c*[\(SRS\\_-](#page-14-1)*

**[SWS\_EthSwt\_00181]** dThe Ethernet Switch driver shall support an API which allows to reset learned parameters like address resolution tables by using the API [EthSwt\\_-](#page-60-6)

<span id="page-22-1"></span>**[SWS\_EthSwt\_00162]** dThe switch driver shall provide APIs to read the MAC-address to switch port mapping from the switch device to support the IP-address assignment

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

[ResetConfiguration](#page-60-6).c*[\(SRS\\_ETH\\_00126,](#page-14-2) [SRS\\_ETH\\_00087\)](#page-13-0)*

by using the API [EthSwt\\_GetPortMacAddr](#page-50-5).c*[\(SRS\\_ETH\\_00087\)](#page-13-0)*

<span id="page-22-2"></span>*[ETH\\_00122,](#page-14-1) [SRS\\_ETH\\_00087\)](#page-13-0)*

23 of 149

**[SWS\_EthSwt\_00407]** dUnused ARL table entries shall be removed from the ARL table after the timeout configured via [EthSwtArlTableEntryTimeout](#page-96-0), if this parame-

As shown in [Figure](#page-23-2) [7.6,](#page-23-2) the switch consists of a certain number of ports. Each port has its own set of egress FIFOs in which the incoming packets will be buffered. How the messages in the FIFOs will be forwarded depends mainly on the shaping and port scheduling mechanisms. Thus, the parameterization of the egress port influences the latency of messages within the network. Please note that the egress port structures in [Figure](#page-23-2) [7.6](#page-23-2) are meant as an example. Other structures with different FIFO numbers are

<span id="page-23-2"></span>**Figure 7.6: Ethernet Egress Port Structure**

Considering the limitations of the hardware, such port structures shall be configurable

**[SWS\_EthSwt\_00132]** dThe configuration of the Ethernet switch driver shall support different Ethernet egress port structures by the configuration [EthSwtPortEgress](#page-136-1).c

As Switch HW has very vendor specific structure a more specific description of the applying algorithms is not feasible here. The Routing takes place inside the Switch

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-23-1"></span>within e.g. an initialization phase of the Ethernet Switch (see Section 10.1.6ff.)

ters is present in the configuration.c*()*

possible.

*[\(SRS\\_ETH\\_00121\)](#page-14-3)*

HW.

24 of 149

**Implementation note:**

<span id="page-23-0"></span>**7.1.5.2 Configuration of Egress Port Structure**

The configuration of the Schedulers is done with the container [EthSwtPortEgress](#page-136-1) and its sub-container [EthSwtPortScheduler](#page-138-1) with multiplicity 1 to \*. As depicted in [Figure](#page-23-2) [7.6](#page-23-2) multiple schedulers on one port are possible. The Scheduler link which points from Predecessor to Predecessor is done with the references [EthSwtPortE](#page-140-1)[gressPredecessorRef](#page-140-1). Shaper Algorithms are configured with the container [Eth-](#page-140-2)[SwtPortShaper](#page-140-2) and are linked to their FIFO through the [EthSwtPortEgressPre](#page-141-1)[decessorFifoRef](#page-141-1). One FIFO can have multiple schedulers additionally to a shaper

[EthSwtPortSchedulerPredecessorOrder](#page-140-3) could be used to define the service weight of a FIFO if [EthSwtPortSchedulerAlgorithm](#page-139-1) is configured to [ETH-](#page-139-2)[SWT\\_SCHEDULER\\_DEFICIT\\_ROUND\\_ROBIN](#page-139-2) or [ETHSWT\\_SCHEDULER\\_STRICT\\_PRI-](#page-139-3)[ORITY](#page-139-3). In case of [EthSwtPortSchedulerAlgorithm](#page-139-1) is [ETHSWT\\_SCHEDULER\\_-](#page-139-3) [STRICT\\_PRIORITY](#page-139-3) the [EthSwtPortSchedulerPredecessorOrder](#page-140-3) defines the

The FIFO which is referenced (via Shaper or directly) by the Scheduler with the highest value of [EthSwtPortSchedulerPredecessorOrder](#page-140-3) is the FIFO with the highest

Besides the modeling of egress ports, it is necessary to specify how incoming packets are forwarded to the egress ports. For this purpose, different assignment policies of packets to egress port FIFOs are implemented in switches. As an example, the Ethernet priority field can be evaluated and mapped to a so-called traffic class. Such a traffic class is again mapped to an egress FIFO. Other header information of the Ethernet frame can be also used for the assignment of Ethernet frames to egress FIFOs. For the mapping to a certain traffic class, the following tables are necessary. While the first table shows the mapping of ingress-ports to traffic classes, the second table shows the priority-based mapping which can be defined per ingress port. Both tables are in conflict with each other, i.e. it has to be decided which mapping is applied.

algorithm and the port-scheduler.

1. Ingress-Port to Traffic Class Mapping

e.g. Port2, Port3, Port4 7 e.g. Port1 6 - 5 - 4 - 3 - 2 - 1 - 0

**Port-based Mapping Traffic Class**

2. PCP-field (Priority Code Point) to Traffic Class Mapping

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

order of the schedulers,

priority.

25 of 149

**PCP-based Mapping Traffic Class**

**Traffic Class FIFO (if 4 FIFOs available)**

After mapping the packets to a traffic class, they will be mapped to a certain FIFO at the egress side of the switch. This mapping can vary from egress port to

While the frame forwarding is a hardware mechanism of the switch, the tables how the frames will be forwarded shall be configurable (see Section 10.1.12ff.).

Please note that the traffic class assignment is done after the priority regenera-

<span id="page-25-1"></span>**[SWS\_EthSwt\_00133]** dThe switch configuration shall support to configure the Ethernet frame forwarding mechanisms of a switch by the configuration parameters [Eth-](#page-130-0)[SwtPortTrafficClassAssignment](#page-130-0), [EthSwtPriorityTrafficClassAssign-](#page-135-1)

<span id="page-25-2"></span>**[SWS\_EthSwt\_00234]** dThe Parameter [EthSwtPortFifoMinimumLength](#page-142-0) shall define the minimum length for one dedicated FIFO on one Switch.c*[\(SRS\\_ETH\\_00121\)](#page-14-3)*

**Note:** The actual length can be longer. The decision on the length is very likely to be taken by the Switch HW or fixed by the Switch design. To define the minimum in ECUC

Every Port holds the list of Vlan-Memberships. This Membership describe ingress and

For each VLAN identifier a table is necessary which stores at which egress port the corresponding VLAN is tagged or untagged. For an 8-port switch, this table could look

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

egress behavior in terms of filtering, and rate policing and tagging or untagging.

like the following example where T stands for tagging and U for untagging:

[ment](#page-135-1), [EthSwtPortFifoTrafficClassAssignment](#page-143-1).c*[\(SRS\\_ETH\\_00121\)](#page-14-3)*

is supposed to guarantee that some priorities have enough egress buffer.

Prio 0 7 Prio 1 6 Prio 2-7 5 - 4 - 3 - 2 - 1 - 0

egress port.

tion.

26 of 149

3. Traffic Class to FIFO Mapping

7 3 6 2 5-0 1 - 0

<span id="page-25-0"></span>**7.1.5.3 Vlan-Membership on Switch-ports**

**1 2 3 4 5 6 7 8**

Incoming packets which contain a VLAN-ID of e.g. 1 can be forwarded to the ports 1, 2, 4, and 8. At ports 1, 2, and 8 these packets will be transmitted with the VLAN tag and at port 4 the tag will be removed. If a broadcast message with e.g. VLAN-ID 2 will be received at port 2. It will be forwarded to port 1, 4, and 8. The other ports 3, 5, 6, and 7 are not in the same VLAN. Thus, the packet will not be forwarded to these egress ports. The table considers only messages, which contain a VLAN-ID within the

<span id="page-26-2"></span>**[SWS\_EthSwt\_00134]** dThe switch configuration shall support the configuration how packets will be forwarded with respect to configured VLANs by using the configuration parameters of the subcontainer [EthSwtPortVlanMembership](#page-143-2).c*[\(SRS\\_ETH\\_00121,](#page-14-3)*

Note: VLAN-Memberships of a port are modeled with the container [EthSwt-](#page-143-2)[PortVlanMembership](#page-143-2) where the [EthSwtPortVlanDefaultPriority](#page-143-3) and [Eth-](#page-144-1)

If HW supports Rate Policing a policer can be configured using the parameters [EthSwtPortRatePolicedTimeInterval](#page-134-0), [EthSwtPortRatePolicedByte-](#page-133-0)[Count](#page-133-0), [EthSwtPortRatePolicedPriority](#page-133-1) and [EthSwtPortRateVlanMem-](#page-135-2)

It is possible to rate only on Priority configuring no membership reference. If the polic-

An example of a rate limit definition might be a maximum number of data Bytes inside

The policer can either drop the violating frame or block the violating Source based on the MAC-Address depending on the configuration parameter [EthSwtPortRateVio-](#page-134-1)

Another table specifies a port-based modification of the VLAN-ID or an insertion of the

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

1 T T - U - - - T 2 T U - T - - - T

**VLAN Forwarding Table VLAN-ID Port Number**

switch. (see also 10.1.12).

[SwtPortVlanForwardingType](#page-144-1) are configured.

ing shall only check the Vlan, the Priority can be omitted.

the payload allowed to pass over a 5 ms period.

<span id="page-26-1"></span>**7.1.5.5 VLAN-modification at ingress side**

VLAN-ID into the Ethernet message:

<span id="page-26-0"></span>**7.1.5.4 Rate Policing on Ingress Side**

*[SRS\\_ETH\\_00114\)](#page-13-1)*

[bershipRef](#page-135-2).

[lationAction](#page-134-1).

27 of 149

. . . 4094

**1 2 3 4 5 6 7 8**

In this example, all incoming messages at port one will get the VLAN-ID 2 no matter they already had one before. At port 4, all incoming messages will get a 6 as their VLAN-ID. At the remaining ports, no VLAN-IDs will be inserted and an existing VLAN-

**[SWS\_EthSwt\_00135]** dThe switch configuration shall support the configuration how VLANs will be inserted into packets or existing VLANs will be modified by the configu-

Within the VLAN-tag, the PCP-field (priority code point) is another parameter which can be modified at an ingress port of an Ethernet switch. For this purpose a so-called

**0 1 2 3 4 5 6 7**

0 1 2 3 4 5 6 7

**Table 7.1: In this table, the "Ingress PCP" is mapped to the "Regenerated PCP".**

<span id="page-27-4"></span>**[SWS\_EthSwt\_00178]** dThe switch configuration shall support the configuration how the PCP field of incoming packets will be modified before they are forwarded to the egress port, i.e. a priority regeneration table can be configured (Please also refer to [EthSwtPriorityRegeneration](#page-131-1),[EthSwtPriorityRe](#page-132-0)[generationIngressPriority](#page-132-0) and [EthSwtPriorityRegenerationRegener-](#page-132-1)

<span id="page-27-5"></span>**[SWS\_EthSwt\_00179]** dThe switch configuration shall support the configuration of a default traffic class for incoming frames (Please also refer to [EthSwtPortTraffic-](#page-130-0)

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-27-2"></span>**7.1.5.8 Behavior in case of untagged frames in a VLAN network**

ration [EthSwtPortIngressVlanModification](#page-129-0).c*[\(SRS\\_ETH\\_00121\)](#page-14-3)*

VLAN-ID 2 - - 6 - - - -

<span id="page-27-3"></span>ID in the Ethernet-message will remain without modification.

<span id="page-27-0"></span>**7.1.5.6 Priority-Code-Point-Regeneration**

priority regeneration table has to be defined:

[atedPriority](#page-132-1).c*[\(SRS\\_ETH\\_00121\)](#page-14-3)*

<span id="page-27-1"></span>**7.1.5.7 Direct Traffic Class Assignement**

[ClassAssignment](#page-130-0)).c*[\(SRS\\_ETH\\_00121\)](#page-14-3)*

There are three ways to handle untagged frames:

**Priority Regeneration Table**

**Ingress PCP**

Regenerated PCP

28 of 149

**Ingress VLAN Modification/Insertion Table**

**Port Number**

• Drop all untagged frames at ingreess side of the port

• Tag all untagged frames with a default Vlan and default priority.

To drop all untagged frames at the ingress side of the port the parameter [EthSwt-](#page-129-1)[PortIngressDropUntagged](#page-129-1) need be set to TRUE and the parameters [EthSwt-](#page-128-0)[PortIngressDefaultVlan](#page-128-0) and [EthSwtPortIngressDefaultPriority](#page-128-1) need not be set by setting the multiplicity of both parameters to 0. To add a Default Tag to the untagged frame the parameter [EthSwtPortIngressDropUntagged](#page-129-1) need be set to FALSE and the parameters [EthSwtPortIngressDefaultVlan](#page-128-0) and [EthSwt-](#page-128-1)

To forward untagged frames from ingress to egress side the parameter [EthSwtPort-](#page-129-1)[IngressDropUntagged](#page-129-1) need be set to FALSE and the parameters [EthSwtPort-](#page-128-0)[IngressDefaultVlan](#page-128-0) and if [EthSwtPortIngressDefaultPriority](#page-128-1) can be set according to internal forwarding rules. This Default Vlan than needs to be configured to be untagged on the egress port by [EthSwtPortVlanForwardingType](#page-144-1) set to

Note: The handling of untagged frames by the HW is expected to be located before all other modifications of the VLan and the Priority and before the Traffic Class assigne-

<span id="page-28-3"></span>**[SWS\_EthSwt\_00233]** dThe Switch Driver shall support the configuration of dropping double tagged frames via the configuration parameter [EthSwtDropDoubleTagged](#page-97-0) if the Switch hardware supports dropping of double tagged frames.c*[\(SRS\\_Eth\\_00114\)](#page-15-0)*

Switch Management enables the possibility to control an Ethernet frame regarding a Switch-Port specific ingress and egress handling as well as providing a Switch-Port specific timestamp. This functionality is essential for other BSW modules, in particular for EthTSyn, which requires Port specific information associated to a time synchroniza-

For an introduction of the basic HW architecture and interaction, please refer to [\[4,](#page-8-6)

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**[SWS\_EthSwt\_00240]** dThe Switch driver shall offer Switch management APIs

<span id="page-28-0"></span>**7.1.5.9 Behavior in case of double tagged frames in a VLAN network**

**Implementation Hint:** If there is a Vlan-Tag there is also a priority.

[PortIngressDefaultPriority](#page-128-1) need be set to the intended tag.

• Forward untagged

[ETHSWT\\_SENT\\_UNTAGGED](#page-144-2).

<span id="page-28-1"></span>**7.1.5.10 Switch Management support**

tion or path-delay measurement frame.

• [EthSwt\\_EthRxProcessFrame](#page-64-3)

<span id="page-28-2"></span>SWS\_EthernetDriver].

29 of 149

ment.

• [EthSwt\\_EthRxFinishedIndication](#page-65-6)

• [EthSwt\\_EthTxAdaptBufferLength](#page-66-3)

• [EthSwt\\_EthTxProcessFrame](#page-68-5) and

• [EthSwt\\_EthTxFinishedIndication](#page-68-6)

**[SWS\_EthSwt\_00241]** dThe Switch Driver management APIs

if [EthSwtManagementSupportApi](#page-111-0) is set to TRUE.c*[\(SRS\\_BSW\\_00171,](#page-11-1) [SRS\\_-](#page-14-4)*

Note: Switch management APIs support the EthIf to gather / modify Switch-Port spe-

shall support the Ethernet Driver to gather the Switch specific management information out of an Ethernet frame for reception or to prepare an Ethernet frame for management mode conformant frame transmission, e.g. the egress route of a frame.c*[\(SRS\\_ETH\\_-](#page-14-4)*

**[SWS\_EthSwt\_00242]** dThe Switch Driver management APIs [EthSwt\\_EthTxPro](#page-68-5)[cessFrame](#page-68-5) and [EthSwt\\_EthTxFinishedIndication](#page-68-6) shall return immediately, if [EthSwt\\_SetMgmtInfo](#page-67-4) has not been called before a call of [EthSwt\\_EthTxPro-](#page-68-5)

**[SWS\_EthSwt\_00282]** dIf the management information for reception will not be available within the time specified in the configuration parameter [EthSwtMgmtInfoIndi](#page-112-0)[cationTimeout](#page-112-0), the pointer [MgmtInfoPtr](#page-67-5) shall be set to NULL before calling the

For more details regarding time measurement with Switches, please refer to [\[11,](#page-9-5)

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

function EthIf\_SwitchMgmtInfoIndication.c*[\(SRS\\_ETH\\_00125\)](#page-14-4)*

• [EthSwt\\_EthTxPrepareFrame](#page-66-4)

• [EthSwt\\_EthRxProcessFrame](#page-64-3)

• [EthSwt\\_EthTxPrepareFrame](#page-66-4)

• [EthSwt\\_SetMgmtInfo](#page-67-4)

<span id="page-29-4"></span>[cessFrame](#page-68-5).c*[\(SRS\\_ETH\\_00125\)](#page-14-4)*

<span id="page-29-0"></span>**7.1.5.11 Global Time support**

<span id="page-29-1"></span>SWS\_TimeSyncOverEthernet].

• [EthSwt\\_EthRxFinishedIndication](#page-65-6)

• [EthSwt\\_EthTxAdaptBufferLength](#page-66-3)

• [EthSwt\\_EthTxProcessFrame](#page-68-5) and

• [EthSwt\\_EthTxFinishedIndication](#page-68-6)

• [EthSwt\\_SetMgmtInfo](#page-67-4)

<span id="page-29-2"></span>cific communication attributes.

*[ETH\\_00125\)](#page-14-4)*

<span id="page-29-3"></span>*[00125\)](#page-14-4)*

30 of 149

**[SWS\_EthSwt\_00243]** dThe Switch driver shall access the port specific hardware time stamps if EthSwtPortTimeStampSupport of the port is set to TRUE.c*[\(SRS\\_BSW\\_-](#page-11-1)*

**[SWS\_EthSwt\_00378]** dIf [EthSwt\\_PortEnableTimeStamp](#page-69-4) is called for a PortIdx, the switch driver shall enable the time-stamping for this port if [EthSwtPortTimeS-](#page-125-0)

<span id="page-30-2"></span>**[SWS\_EthSwt\_00245]** dThe Switch driver shall inform the EthIf about the availability of port specific ingress and egress timestamps using the APIs EthIf\_SwitchIngressTimeStampIndication and EthIf\_SwitchEgressTimeStampIndication , if [EthSwtGlobalTimeSup-](#page-109-1)

**Note:** Global Time support typically requires the activation of the Switch management

<span id="page-30-0"></span>**7.1.5.12 Counter synchronization of Ethernet switches which are connected via**

Some Ethernet Switches provide the possibility to synchronize their internal clock. For Ethernet switches which are connected via uplink ports it is not necessary to measure the delay between the connected uplink ports, if the clock synchronization clock is

**[SWS\_EthSwt\_00408]** dThe Switch driver shall enable clock synchronization with another Ethernet switch to which it is connected via uplink port, if [EthSwtClockSyn-](#page-96-1)

**[SWS\_EthSwt\_CONSTR\_00409]** dThe port specific timestamping (EthSwtPortTime StampSupport) can be set to TRUE, if clock synchronization for connected Ethernet switches is deactivated ([EthSwtClockSynchronizationSupport](#page-96-1) set to FALSE).c

**[SWS\_EthSwt\_CONSTR\_00410]** dThe port specific timestamping ([EthSwtPort-](#page-125-0)[TimeStampSupport](#page-125-0)) can be set to TRUE, if [EthSwtClockSynchronization-](#page-96-1)[Support](#page-96-1) is activated and [EthSwtPortRole](#page-124-0) is not [ETHSWT\\_UP\\_LINK\\_PORT](#page-124-1). Eth SwtPorts with [EthSwtPortRole](#page-124-0) [ETHSWT\\_UP\\_LINK\\_PORT](#page-124-1) are connected to another Ethernet switch and not considered for the time delay compensation, if [EthSwt-](#page-96-1)

There are some situations where the Host controller needs to verify the Switch config-

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

activated ([EthSwtClockSynchronizationSupport](#page-96-1) set to TRUE).

[tampSupport](#page-125-0) is set to TRUE for this port.c*[\(SRS\\_ETH\\_00125\)](#page-14-4)*

[portApi](#page-109-1) is set to TRUE.c*[\(SRS\\_ETH\\_00125\)](#page-14-4)*

support functionality within the Switch device.

[chronizationSupport](#page-96-1) is set to TRUE.c*()*

[ClockSynchronizationSupport](#page-96-1) is activated.c*()*

<span id="page-30-1"></span>**7.1.5.13 Verification of Configuration**

**uplink ports**

*()*

<span id="page-30-4"></span>uration.

31 of 149

<span id="page-30-3"></span>*[00171,](#page-11-1) [SRS\\_ETH\\_00125\)](#page-14-4)*

**[SWS\_EthSwt\_00292]** dIf the parameter [EthSwtVerifyConfigApi](#page-117-0) is set to TRUE the function [EthSwt\\_VerifyConfig](#page-70-5) shall be used to verify switch configuration.c

**Implementation hint:** As Switch configuration is highly HW-Architecture dependent

In some use cases, it is necessary to stop frame forwarding during the verification

The function [EthSwt\\_VerifyConfig](#page-70-5) could for example do the following steps:

• Stop frame forwarding by calling [EthSwt\\_SetForwardingMode\(](#page-70-6)FALSE).

by calling [EthSwt\\_SetForwardingMode\(](#page-70-6)TRUE)(if disabled in step 1).

• In case the switch configuration is valid then frame forwarding shall be enabled

• In case the switch configuration is not valid then the switch shall be reset and

**Note:** Please note that a reset of the Host Controller does not necessarily need a reset of the connected Switch HW. This needs to be evaluated individually very carefully as a reset raises the risk of uncontrolled communication during reset phase of the host

**Note:** The Verification of the Switch Configuration as described above is just an example how and when this Verification may be done. It is very dependent on the used switch HW as well as the individual HW-Architecture and even Power supply and Reset strategy of the Switch of the ECU how the Configuration is verified or even how it can be verified. The only thing what this Module specifies is the interface to the upper layer

If configured, the Ethernet Switch Driver provides following interfaces to apply Testing

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

the steps inside the function are implementation specific.

to apply some verification on the switch configuration.

<span id="page-31-0"></span>**7.1.5.14 Testing and Diagnostic of Switch Ports**

• [EthSwt\\_GetPortSignalQuality](#page-71-5)

• [EthSwt\\_GetPortIdentifier](#page-72-4)

• [EthSwt\\_GetSwitchIdentifier](#page-73-6)

• [EthSwt\\_GetPortMirrorState](#page-76-5)

• [EthSwt\\_SetPortMirrorState](#page-77-5)

• [EthSwt\\_WritePortMirrorConfiguration](#page-74-3)

• [EthSwt\\_ReadPortMirrorConfiguration](#page-75-6)

• Verify the switch configuration

reconfigured.

and diagnostic functionalities

controller.

32 of 149

using the optional function [EthSwt\\_SetForwardingMode](#page-70-6)

*[\(SRS\\_Eth\\_00126\)](#page-15-1)*

• [EthSwt\\_SetPortTestMode](#page-78-7)

• [EthSwt\\_SetPortTxMode](#page-79-5)

• [EthSwt\\_GetCfgDataRaw](#page-82-5)

• [EthSwt\\_GetCfgDataInfo](#page-82-6)

<span id="page-32-0"></span>**7.1.5.15 Low Power Mode Support**

<span id="page-32-1"></span>**7.2 Error Classifications**

the respective subsections below

to [Table](#page-33-4) [7.2.](#page-33-4)c*[\(SRS\\_BSW\\_00385\)](#page-12-3)*

<span id="page-32-2"></span>**7.2.1 Development Errors**

BSW modules.

33 of 149

shall be set to an inactive or low power mode.c*()*

Transceiver-(Phy)-HW.

• [EthSwt\\_SetPortLoopbackMode](#page-79-4)

• [EthSwt\\_GetPortCableDiagnosticsResult](#page-81-4)

The Availabiliy of these functions is strongly depending on the possibilities of the used

**[SWS\_EthSwt\_00376]** dIf [EthSwtLowPowerModeSupport](#page-111-1) is set to TRUE and at least one EthSwtPort of a Ethernet switch is enabled and the corresponding Ethernet switch HW is in an inactive or low power mode the Ethernet switch HW shall be set

**[SWS\_EthSwt\_00377]** dIf [EthSwtLowPowerModeSupport](#page-111-1) is set to TRUE and no Eth SwtPort for a certain Ethernet switch is enabled, the corresponding Ethernet switch HW

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-32-3"></span>**[SWS\_EthSwt\_00001] Development Error Types** dThe EthSwt Module shall be able to detect the following errors and exceptions depending on its configuration according

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

to an active mode in which forwarding of Ethernet frames is possible.c*()*

0x06

<span id="page-33-4"></span>**Type of error Related error code Value [hex]** Invalid switch index ETHSWT\_E\_INV\_SWITCH\_IDX 0x01 EthSwt module was not initialized ETHSWT\_E\_UNINIT 0x02 Invalid pointer in parameter list ETHSWT\_E\_PARAM\_POINTER 0x03

Invalid Controller Index ETHSWT\_E\_INV\_CTRL\_IDX 0x07 Invalid input parameter ETHSWT\_E\_INV\_PARAM 0x08 Invalid configuration ETHSWT\_E\_INIT\_FAILED 0x09

<span id="page-33-11"></span><span id="page-33-8"></span><span id="page-33-7"></span><span id="page-33-6"></span>ETHSWT\_E\_INV\_API 0x05

<span id="page-33-10"></span><span id="page-33-9"></span>ETHSWT\_E\_INV\_SWITCHPORT\_IDX

<span id="page-33-5"></span>**Table 7.2: Development Errors**

<span id="page-33-3"></span>**[SWS\_EthSwt\_00009]** dIf development error detection is enabled, the function [Eth-](#page-43-4)[Swt\\_Init](#page-43-4) shall check the parameter [CfgPtr](#page-44-5) for being valid. If the check fails, [EthSwt\\_Init](#page-43-4) shall raise the development error [ETHSWT\\_E\\_INIT\\_FAILED](#page-33-5).c*[\(SRS\\_-](#page-12-1)*

<span id="page-33-0"></span>**[SWS\_EthSwt\_00164]** dThe switch driver shall check whether the lower layer driver, i.e. the EthTrcv provides the APIs which can be called by an upper layer module (Eth If) of the switch driver and will be forwarded to the lower layer. In case of missing APIs, the switch driver shall raise the development error [ETHSWT\\_E\\_INV\\_API](#page-33-6) if APIs are missing in the lower layer module.c*[\(SRS\\_BSW\\_00369,](#page-12-4) [SRS\\_BSW\\_00386,](#page-12-5) [SRS\\_-](#page-13-2)*

**Note:** This check will be performed upon calling a certain API. For this check the input parameter SwitchPortIdx and a configuration table which needs to be derived from the configuration of the Ethernet transceiver drivers which are attached to the Ethernet switch driver are necessary. This functionality is necessary if development error tracing is activated. This check is necessary because an Ethernet switch driver API can be called by an upper layer module with the argument SwitchPortIdx. This value of this SwitchPortIdx can be in a valid range, but some Ethernet transceiver driver which are used by the switch driver support the API and some do not support this API.

**[SWS\_EthSwt\_00156]** dThe function [EthSwt\\_SetSwitchPortMode](#page-45-4) shall check whether the EthTrcv\_SetTransceiverMode API of the indexed transceiver driver is available by checking whether for this SwitchPortIdx the corresponding EthTrcv API is available. If this is not the case, the function shall return E\_NOT\_OK and if development error tracing is activated by [EthSwtDevErrorDetect](#page-102-0) the [ETHSWT\\_-](#page-33-6) [E\\_INV\\_API](#page-33-6) shall be raised.c*[\(SRS\\_BSW\\_00413,](#page-12-0) [SRS\\_BSW\\_323,](#page-12-1) [SRS\\_BSW\\_369,](#page-12-2)*

**[SWS\_EthSwt\_00157]** dThe function [EthSwt\\_GetSwitchPortMode](#page-46-6) shall check whether the EthTrcv\_GetTransceiverMode API of the indexed transceiver driver is available by checking whether for this SwitchPortIdx the corresponding EthTrcv API is available. If this is not the case, the function shall return E\_NOT\_OK and if

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Note:** Please note that in case of variant pre-compile NULL\_PTR is allowed.

<span id="page-33-1"></span>In order to resolve this conflict, this check has been implemented.

Invalid API which is not available by

*[BSW\\_323,](#page-12-1) [SRS\\_BSW\\_369\)](#page-12-2)*

another module

*[ETH\\_00118\)](#page-13-2)*

<span id="page-33-2"></span>*[SRS\\_ETH\\_00118\)](#page-13-2)*

34 of 149

Invalid switch port index

development error tracing is activated by [EthSwtDevErrorDetect](#page-102-0) the [ETHSWT\\_-](#page-33-6) [E\\_INV\\_API](#page-33-6) shall be raised.c*[\(SRS\\_BSW\\_00413,](#page-12-0) [SRS\\_BSW\\_323,](#page-12-1) [SRS\\_BSW\\_369,](#page-12-2)*

**[SWS\_EthSwt\_00386]** dIf development error detection is enabled, all functions except [EthSwt\\_Init](#page-43-4) shall check that the service [EthSwt\\_Init](#page-43-4) was previously called. If the check fails, the function shall raise the development error [ETHSWT\\_E\\_UNINIT](#page-33-7).c

**[SWS\_EthSwt\_00387]** dIf development error detection is enabled, all functions with input parameter SwitchIdx shall check the parameter for being valid. If the check fails, the functions shall raise the development error [ETHSWT\\_E\\_INV\\_SWITCH\\_IDX](#page-33-8).c

**[SWS\_EthSwt\_00389]** dIf development error detection is enabled, all functions with input parameter SwitchPortIdx or PortIdx shall check the parameter for being valid. If the check fails, the functions shall raise the development error [ETHSWT\\_E\\_-](#page-33-8)

<span id="page-34-3"></span>**[SWS\_EthSwt\_00390]** dIf development error detection is enabled, all functions with input parameter CtrlIdx shall check the parameter for being valid. If the check fails, the functions shall raise the development error [ETHSWT\\_E\\_INV\\_CTRL\\_IDX](#page-33-9).c*[\(SRS\\_-](#page-12-6)*

**[SWS\_EthSwt\_00391]** dIf development error detection is enabled, all functions with input parameter BufIdx shall check the parameter for being valid. If the check fails, the functions shall raise the development error [ETHSWT\\_E\\_INV\\_PARAM](#page-33-10).c*[\(SRS\\_BSW\\_-](#page-12-6)*

**[SWS\_EthSwt\_00392]** dIf development error detection is enabled, all functions with inout or output pointer parameter shall check the parameter for being valid. If the check fails, the functions shall raise the development error [ETHSWT\\_E\\_PARAM\\_POINTER](#page-33-11).c

<span id="page-34-6"></span>**[SWS\_EthSwt\_00393]** dIf development error tracing is activated by [EthSwtDevEr](#page-102-0)[rorDetect](#page-102-0), the functions which call an Ethernet Transceiver API and do not obtain the functionality directly from the switch port interface shall check whether the API of the indexed transceiver driver is available. If this is not the case, the functions shall

<span id="page-34-7"></span>**[SWS\_EthSwt\_00154]** dThe function [EthSwt\\_GetLinkState](#page-48-4) shall check whether the EthTrcv\_GetLinkState API of the indexed transceiver driver is available by checking whether for this SwitchPortIdx the corresponding EthTrcv API is available. If this is not the case, the function shall return E\_NOT\_OK and if development error tracing is activated by [EthSwtDevErrorDetect](#page-102-0) the [ETHSWT\\_E\\_INV\\_API](#page-33-6) shall be raised.c*[\(SRS\\_ETH\\_00118,](#page-13-2) [SRS\\_ETH\\_00119,](#page-14-5) [SRS\\_BSW\\_00413,](#page-12-0) [SRS\\_BSW\\_323,](#page-12-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

raise the development error [ETHSWT\\_E\\_INV\\_API](#page-33-6).c*[\(SRS\\_BSW\\_00350\)](#page-12-6)*

<span id="page-34-0"></span>*[SRS\\_ETH\\_00118\)](#page-13-2)*

<span id="page-34-1"></span>*[\(SRS\\_BSW\\_00350\)](#page-12-6)*

<span id="page-34-2"></span>*[\(SRS\\_BSW\\_00350\)](#page-12-6)*

<span id="page-34-4"></span>*[BSW\\_00350\)](#page-12-6)*

*[\(SRS\\_BSW\\_00350\)](#page-12-6)*

*[SRS\\_BSW\\_369\)](#page-12-2)*

35 of 149

<span id="page-34-5"></span>*[00350\)](#page-12-6)*

[INV\\_SWITCH\\_IDX](#page-33-8).c*[\(SRS\\_BSW\\_00350\)](#page-12-6)*

0x01

<span id="page-35-0"></span>**7.2.2 Runtime Errors**

**[SWS\_EthSwt\_00434]** d

<span id="page-35-1"></span>**7.2.3 Transient Faults**

There are no transient errors.

<span id="page-35-2"></span>**7.2.4 Production Errors**

<span id="page-35-4"></span>**[SWS\_EthSwt\_00113]** d

Detection Criteria:

There are no production errors.

<span id="page-35-3"></span>**7.2.5 Extended Production Errors**

Recommended DTC: N/A

Secondary Parameters: N/A Time Required: N/A Monitor Frequency N/A MIL illumination: N/A

c*[\(SRS\\_BSW\\_00385\)](#page-12-3)*

36 of 149

<span id="page-35-5"></span>**[SWS\_EthSwt\_00395]** d

Error Name: ETHSWT\_E\_ACCESS Short Description: Ethernet Switch Access Failure

Initialization of ports is not

finished

c*()*

**Type of error Relevance Related error code Value [hex]**

Runtime ETHSWT\_INIT\_

Long Description: This production error shall be issued when the switch is not accessible.

**Table 7.4: ETHSWT\_E\_ACCESS**

— AUTOSAR CONFIDENTIAL —

<span id="page-35-7"></span>Fail When access to the Ethernet Switch

Pass When access to the Ethernet Switch

fails the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_

succeeds the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_ PREPASSED to DEM.

PREFAILED to DEM.

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Table 7.3: Runtime Errors**

<span id="page-35-6"></span>NOT\_COMPLETED

mode together with the Ethernet transceiver mode and the mode of the two referenced modules was found inconsistent the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_

mode together with the Ethernet transceiver mode and the mode of the two referenced modules was found consistent the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_ PREPASSED to DEM.

PREFAILED to DEM.

an inconsistent state between Ethernet switch port and the referenced Ethernet

Fail When getting the Ethernet switch port

Pass When getting the Ethernet switch port

Error Name: ETHSWT\_E\_SYNCPORT2PHY

Recommended DTC: N/A

Secondary Parameters: N/A Time Required: N/A Monitor Frequency N/A MIL illumination: N/A

<span id="page-36-0"></span>**8 API specification**

This chapter lists all types included from the following files:

Rte\_Dem\_Type.h Dem\_EventStatusType Eth\_GeneralTypes.h EthTrcv\_BaudRateType

Eth\_GeneralTypes.h EthTrcv\_CableDiagResultType

5

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

Eth\_GeneralTypes.h EthTrcv\_DuplexModeType

*Module Header File Imported Type* Rte\_Dem\_Type.h Dem\_EventIdType Dem

<span id="page-36-1"></span>**8.1 Imported types**

**[SWS\_EthSwt\_00002]** d

Eth\_GeneralTypes

37 of 149

c*[\(SRS\\_BSW\\_00385\)](#page-12-3)*

Detection Criteria:

<span id="page-36-2"></span>modes.

transceiver Mode.

Short Description: Ethernet switch port and the referenced Ethernet transceiver are in contradicting

Long Description: While getting the Ethernet switch port mode, the Ethernet switch driver detected

**Table 7.5: ETHSWT\_E\_SYNCPORT2PHY**

4

Eth\_GeneralTypes.h EthTrcv\_PhyLoopbackModeType

Eth\_GeneralTypes.h EthTrcv\_PhyTestModeType Eth\_GeneralTypes.h EthTrcv\_PhyTxModeType

Eth\_GeneralTypes.h Eth\_BufIdxType Eth\_GeneralTypes.h Eth\_CounterType

Eth\_GeneralTypes.h Eth\_DataType

Eth\_GeneralTypes.h Eth\_MacVlanType Eth\_GeneralTypes.h Eth\_ModeType Eth\_GeneralTypes.h Eth\_RxStatsType

Eth\_GeneralTypes.h Eth\_TimeStampType

Eth\_GeneralTypes.h Eth\_TxStatsType

Rte\_NvM\_Type.h NvM\_RequestResultType

Spi.h Spi\_NumberOfDataType

Spi.h Spi\_SequenceType

Std\_Types.h Std\_VersionInfoType

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

Spi.h Spi\_AsyncModeType

Spi.h Spi\_ChannelType Spi.h Spi\_DataBufferType

Rte\_NvM\_Type.h NvM\_BlockIdType NvM

Std\_Types.h Std\_ReturnType Std

Spi

c*()*

38 of 149

<span id="page-37-0"></span>**8.2 Type definitions**

<span id="page-37-1"></span>**8.2.1 EthSwt\_StateType**

<span id="page-37-2"></span>**[SWS\_EthSwt\_00123]** d

Eth\_GeneralTypes.h Eth\_TxErrorCounterValuesType

Eth\_GeneralTypes.h EthTrcv\_LinkStateType

*Module Header File Imported Type*

ETHSWT\_STATE\_UNINIT 0x00 Switch is not yet configured ETHSWT\_STATE\_INIT 0x01 Switch driver is initialized

ETHSWT\_STATE\_ACTIVE 0x03 Switch is active *Description* Status supervision used for Development Error Detection. The state shall be available for

<span id="page-38-7"></span><span id="page-38-6"></span><span id="page-38-5"></span><span id="page-38-4"></span>0x02 Port initialization is completed

<span id="page-38-8"></span>– If hardware learning disabled, the switch must not learn new MAC addresses

– If hardware learning enabled, the switch learns new MAC addresses

– If software learning enabled, the hardware

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

host CPU

5

— AUTOSAR CONFIDENTIAL —

learning is disabled and the switch forwards packets with an unknown source address to a

*Name* EthSwt\_StateType *Kind* Enumeration

*Available via* Eth\_GeneralTypes.h

c*[\(SRS\\_BSW\\_00406\)](#page-12-7)*

<span id="page-38-0"></span>**8.2.2 EthSwt\_ConfigType**

*Name* EthSwt\_ConfigType

<span id="page-38-1"></span>**8.2.3 EthSwt\_MacLearningType**

*Name* EthSwt\_MacLearningType

ETHSWT\_ MACLEARNING\_ HWDISABLED

ETHSWT\_ MACLEARNING\_ HWENABLED

ETHSWT\_ MACLEARNING\_ SWENABLED

<span id="page-38-2"></span>**[SWS\_EthSwt\_00165]** d

*Kind* Structure

*Available via* EthSwt.h

c*[\(SRS\\_BSW\\_00395\)](#page-12-8)*

<span id="page-38-3"></span>**[SWS\_EthSwt\_00227]** d

*Kind* Enumeration

*Elements*

*Range*

39 of 149

*Range*

ETHSWT\_STATE\_ PORTINIT\_COMPLETED

implementation specific *Type* –

*Comment* – *Description* Implementation specific structure of the post build configuration.

debugging.

4

*Description* The interpretation of this value

*Available via* Eth\_GeneralTypes.h

<span id="page-39-0"></span>**8.2.4 EthSwt\_MgmtInfoType**

*Name* EthSwt\_MgmtInfoType

*Available via* Eth\_GeneralTypes.h

<span id="page-39-1"></span>**8.2.5 EthSwt\_PortMirrorCfgType**

*Name* EthSwt\_PortMirrorCfgType

srcMacAddrFilter

dstMacAddrFilter

*Type* Array of uint8

*Type* Array of uint8

*Comment* Specifies the source MAC address

*Comment* Specifies the destination MAC address

5

— AUTOSAR CONFIDENTIAL —

[0..255,0..255,0..255,0..255,0..255,0..255] that should be mirrored. If set to 0,0,0,0,0,0, no source MAC address filtering shall take place.

[0..255,0..255,0..255,0..255,0..255,0..255] that should be mirrored. If set to 0,0,0,0,0,0, no destination MAC address filtering shall take place.

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*Size* 6

*Size* 6

c*[\(SRS\\_Eth\\_00125\)](#page-15-2)*

<span id="page-39-2"></span>**[SWS\_EthSwt\_91017]** d

*Kind* Structure

*Elements*

40 of 149

<span id="page-39-4"></span>SwitchIdx

SwitchPortIdx

*Type* uint8

*Type* uint8

*Comment* Switch index

*Comment* Port index of the switch

*Description* Type for holding the management information received/transmitted on Switches (ports).

<span id="page-39-3"></span>**[SWS\_EthSwt\_91002]** d

*Kind* Structure

*Elements*

c*[\(SRS\\_ETH\\_00087\)](#page-13-0)*

4

tagging

*Comment* Specifies the VLAN address 0..4094 that should be mirrored. If set to 65535, no VLAN filtering shall take place.

*Comment* Divider if only a subset of received frames should be mirrored. E.g.

*Comment* specifies the mode how the mirrored traffic should be tagged : 0x00 ==

*Comment* Specifies the bit mask of Ethernet switch ingress port traffic direction to

Ethernet switch port with EthSwtPortIdx=2

*Comment* Specifies the bit mask of Ethernet switch egress port traffic direction to

Ethernet switch port with EthSwtPortIdx=0

*Comment* Specifies the Ethernet switch port which capture the mirrored traffic

*Comment* Specifies the VLAN address 0..4094 which shall be used for re-tagging

5

— AUTOSAR CONFIDENTIAL —

MirroringPacketDivider = 2 means every second frames is mirrored

No VLAN retagging; 0x01 == VLAN retagging; 0x03 == VLAN Double

be mirrored. The bit mask is calculated depending of the values of Eth SwtPortIdx. (e.g. set EthSwtPortIdx == 2 => TrafficDirectionIngressBit Mask = 0b0000 0000 0000 0000 0000 0000 0000 0100). 0b0 == enable ingress port mirroring 0b1 == disable ingress port mirroring Example: TrafficDirectionIngressBitMask = 0b0000 0000 0000 0000 0000 0000 0000 0100 => Ingress traffic mirroring is enabled of

be mirrored. The bit mask is calculated depending of the values of Eth SwtPortIdx. (e.g. set EthSwtPortIdx == 2 => TrafficDirectionEgressBit Mask = 0b0000 0000 0000 0000 0000 0000 0000 0100). 0b0 == enable egress port mirroring 0b1 == disable egress port mirroring Example: TrafficDirectionEgressBitMask = 0b0000 0000 0000 0000 0000 0000 0000 0001 => Egress traffic mirroring is enabled of

if MirroringMode is set to 0x01 (VLAN re-tagging). If the value is set to 65535, the value shall be ignored, because the VLAN address for re-tagging is provided by the Ethernet switch configuration

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

VlanIdFilter

*Type* uint16

*Type* uint8

*Type* uint8

TrafficDirectionIngressBitMask *Type* uint32

TrafficDirectionEgressBitMask *Type* uint32

*Type* uint8

*Type* uint8

*Type* uint8

CapturePortIdx

ReTaggingVlanId

DoubleTaggingVlanId

41 of 149

MirroringPacketDivider

MirroringMode

double-tagging if MirroringMode is set to 0x02 (VLAN double tagging). If the value is set to 65535, the value shall be ignored, because the VLAN address for double tagging is provided by the Ethernet switch

4

configuration *Description* The EthSwt\_PortMirrorCfgType specify the port mirror configuration which is set up per Ethernet

*Available via* Eth\_GeneralTypes.h

<span id="page-41-0"></span>**8.2.6 EthSwt\_PortMirrorStateType**

*Name* EthSwt\_PortMirrorStateType

PORT\_MIRRORING\_

PORT\_MIRRORING\_

configuration per Ethernet switch.

*Range* 0x00 port mirroring disabled

*Description* Type to request or obtain the port mirroring state (enable/disable) for a particular port mirror

*Description* Overlayed return value of Std\_ReturnType for Ethernet switch driver API EthSwt\_WritePortMirror

— AUTOSAR CONFIDENTIAL —

configuration are not accessible by the Ethernet switch driver)

Configuration, if the port mirroring configuration is not supported by Ethernet switch driver or by the Ethernet switch hardware (e.g. the configured mirrored traffic direction (see SWS\_EthSwt\_91017 "TrafficDirectionIngressBitMask" and "TrafficDirectionEgressBitMask") for ingress and egress traffic of the same port is not supported, or the addressed Ethernet switch ports within the port mirror

DISABLED

ENABLED

*Range* ETHSWT\_PORT\_MIRRORING\_

*Available via* Eth\_GeneralTypes.h

c*()*

42 of 149

SUPPORTED

CONFIGURATION\_NOT\_

c*[\(SRS\\_ETH\\_00123\)](#page-14-0)*

<span id="page-41-2"></span>**[SWS\_EthSwt\_91020]** d

*Kind* Enumeration

*Available via* Eth\_GeneralTypes.h

<span id="page-41-1"></span>**8.2.7 EthSwt\_ReturnType**

**[SWS\_EthSwt\_91033]** d

c*[\(SRS\\_ETH\\_00123\)](#page-14-0)*

Configuration. One port mirror configuration is maintained per Ethernet Switch.

*Comment* Specifies the VLAN address 0..4094 which shall be used for

switch. The configuration is written to the Ethernet switch driver by calling EthSwt\_WritePortMirror

0x01 port mirroring enabled

0x02 port mirroring configuration is not

hardware

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

supported by Ethernet switch driver or by the Ethernet switch

0x01 Object used and EthSwt collects needed data

0x02 Object used and the upper layer does calculations

<span id="page-42-2"></span>0x00 Object unused

<span id="page-42-0"></span>**8.2.8 EthSwt\_MgmtOwner**

*Name* EthSwt\_MgmtOwner *Kind* Enumeration

*Available via* Eth\_GeneralTypes.h

<span id="page-42-1"></span>**8.2.9 EthSwt\_Mgmt\_ObjectType**

*Name* EthSwt\_MgmtObjectType

Validation

IngressTimestamp

EgressTimestamp

MgmtInfo

Ownership

*Available via* Eth\_GeneralTypes.h

**[SWS\_EthSwt\_91037]** d

*Kind* Structure

ETHSWT\_MGMT\_OBJ\_

ETHSWT\_MGMT\_OBJ\_ OWNED\_BY\_ETHSWT

ETHSWT\_MGMT\_OBJ\_ OWNED\_BY\_UPPER\_

*Description* Holds information if upper layer or EthSwt is owner of mgmt\_obj.

*Type* [EthSwt\\_MgmtObjectValidType](#page-43-5)

*Type* Eth\_TimeStampType

*Type* Eth\_TimeStampType

*Type* [EthSwt\\_MgmtInfoType](#page-39-4)

*Type* [EthSwt\\_MgmtOwner](#page-42-2)

*Comment* The ownership of MgmtObj.

*Comment* The validation information for the mgmt\_obj.

*Comment* The ingress timestamp value out of the switch.

*Comment* The egress timestamp value out of the switch.

*Description* Provides information about all struct member elements. The ownership gives information whether EthSwt has finished its activities in providing all struct member elements.

**[SWS\_EthSwt\_00433]** dA MgmtObject is just allowed to be owned between EthSwt and only one <UPPER\_LAYER>. The structure element can be identified unambigu-

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*Comment* Received/Transmitted Management information of the switches.

UNUSED

LAYER

**[SWS\_EthSwt\_91035]** d

*Range*

c*()*

*Elements*

c*()*

43 of 149

ously using the DataPtr in Rx- and BufIdx in Tx-context, because both elements are

*Comment* IngressTimestampValid shall be set to E\_NOT\_OK if ingress timestamp is not available

*Comment* EgressTimestampValid shall be set to E\_NOT\_OK if ingress timestamp is not available.

available(e.g. timeout). *Description* Will be set from EthSwt and marks EthSwt\_MgmtObject as valid or not. So the upper layer will be

*Comment* MgmtInfoValid shall be set to E\_NOT\_OK if ingress timestamp is not

definitively unique within the RxIndication() / TxConfirmation() context.c*()*

<span id="page-43-0"></span>**8.2.10 EthSwt\_MgmtObjectValidType**

*Name* EthSwt\_MgmtObjectValidType

<span id="page-43-5"></span>IngressTimestampValid

EgressTimestampValid

MgmtInfoValid

*Available via* Eth\_GeneralTypes.h

<span id="page-43-1"></span>**8.3 Function definitions**

<span id="page-43-2"></span>**8.3.1 EthSwt\_Init**

44 of 149

<span id="page-43-3"></span>**[SWS\_EthSwt\_00006]** d

*Service Name* EthSwt\_Init

*Syntax* void EthSwt\_Init **(**

**)**

*Type* Std\_ReturnType

*Type* Std\_ReturnType

*Type* Std\_ReturnType

able to detect inconsistencies.

This is a list of functions provided for upper layer modules.

<span id="page-43-4"></span>const EthSwt\_ConfigType**\*** CfgPtr

5

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**[SWS\_EthSwt\_91036]** d

*Kind* Structure

*Elements*

c*()*

<span id="page-44-5"></span>4

<span id="page-44-0"></span>**[SWS\_EthSwt\_00007]** dThe function [EthSwt\\_Init](#page-43-4) shall store the access to the con-

<span id="page-44-1"></span>**[SWS\_EthSwt\_00008]** dThe function [EthSwt\\_Init](#page-43-4) shall change the state of all switches controlled by this Switch Driver from [ETHSWT\\_STATE\\_UNINIT](#page-38-6) to [ETHSWT\\_-](#page-38-7)

<span id="page-44-3"></span>**[SWS\_EthSwt\_00421]** dThe EthSwt shall check for enabled port mirror configuration. The enabled port mirror configuration shall be activated by reconfiguring the Ethernet switch hardware according to the port mirror configuration, before frame forwarding is

<span id="page-44-4"></span>**[SWS\_EthSwt\_00422]** dIf the PortMirrorState is set to 0x01 (port mirroring enabled), then the stored port mirror configuration for the given Ethernet switch shall be written to hardware registers of the given Ethernet switch and enable port mirroring.c*[\(SRS\\_-](#page-15-3)*

**[SWS\_EthSwt\_00423]** dIf the PortMirrorState is set to 0x00 (port mirroring disabled) the corresponding hardware registers of the given Ethernet switch shall be reset (to the

<span id="page-44-2"></span>**[SWS\_EthSwt\_00011]** dAfter initialization of the Ethernet switch within the [EthSwt\\_-](#page-87-6) [BackgroundTask](#page-87-6), the Ethernet switch shall enter an inactive or low power mode if [EthSwtLowPowerModeSupport](#page-111-1) is set to TRUE. If [EthSwtLowPowerModeSupport](#page-111-1) is not defined or set to FALSE the Ethernet switch shall enter an active state.c*[\(SRS\\_-](#page-10-5)*

Note: The execution of this function may take a long time (e.g. port structure, VLAN configuration, internal Ethernet switch engine ... a.s.o.) and therefore cannot be called by EcuM or BswM. Instead it should be called e.g. by a background task (see [Eth-](#page-87-6)

**[SWS\_EthSwt\_00374]** dAll Ethernet switch HW ports which are not configured as a EthSwtPort shall be switched off during initialization. This Ethernet switch HW ports

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*Parameters (in)* CfgPtr Points to the implementation specific structure

figuration structure for subsequent API calls.c*[\(SRS\\_BSW\\_00101\)](#page-10-5)*

HW's default values) and the port mirroring shall be disabled.c*()*

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthSwt.h

[STATE\\_INIT](#page-38-7).c*[\(SRS\\_BSW\\_00101\)](#page-10-5)*

being enabled.c*[\(SRS\\_Eth\\_00123\)](#page-15-3)*

c*[\(SRS\\_BSW\\_00101\)](#page-10-5)*

*[Eth\\_00123\)](#page-15-3)*

*[BSW\\_00101\)](#page-10-5)*

45 of 149

[Swt\\_BackgroundTask](#page-87-6)).

shall never be switched on during runtimec*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Description* Initializes the Ethernet Switch Driver

**[SWS\_EthSwt\_00375]** dAll EthSwtPorts shall be set to ETH\_MODE\_DOWN during ini-

<span id="page-45-1"></span>**[SWS\_EthSwt\_00016]** dThe Ethernet Switch Driver shall check the access to the Ethernet Switch hardware, i.e. by trying to read or write registers during the configuration of the switch. If the access to the registers fails, the function shall raise the extended production error [ETHSWT\\_E\\_ACCESS](#page-35-7) and return E\_NOT\_OK.c*[\(SRS\\_BSW\\_00386\)](#page-12-5)*

**Note:** Access to the Ethernet Switch hardware is device dependent, e.g. access

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

PortMode ETH\_MODE\_DOWN: Disable the addressed Ethernet switch port

or ETHSWT\_STATE\_INIT.

at the given Ethernet switch ETH\_MODE\_ACTIVE: Enable the addressed Ethernet switch port at the given Ethernet switch

E\_NOT\_OK: The indexed switch port could not be set to Port Mode, or the function is called in state ETHSWT\_STATE\_UNINIT

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

SwitchPortIdx Index of the port at the addressed switch

<span id="page-45-3"></span>**[SWS\_EthSwt\_00019]** dThe function [EthSwt\\_SetSwitchPortMode](#page-45-4) shall put the indexed port of the switch into the specified mode. If EthSwtPort references an EthTrcv then the function EthTrcv\_SetTransceiverMode of the Ethernet Transceiver Driver shall additionally be called with the corresponding transceiver mode.c*[\(SRS\\_ETH\\_-](#page-13-2)*

**[SWS\_EthSwt\_00396]** dWhen calling the function [EthSwt\\_SetSwitchPortMode](#page-45-4) with mode ETH\_MODE\_DOWN, the EthSwt shall disable the Ethernet switch port directly

— AUTOSAR CONFIDENTIAL —

through the Ethernet Controller Mii, access through SPI, ... etc.

*Syntax* Std\_ReturnType EthSwt\_SetSwitchPortMode **(** uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_ModeType PortMode

<span id="page-45-0"></span>**8.3.2 EthSwt\_SetSwitchPortMode**

*Service Name* EthSwt\_SetSwitchPortMode

<span id="page-45-4"></span>**)**

*Sync/Async* Synchronous /Asynchronous

*Return value* Std\_ReturnType E\_OK: success

for reduction of power consumption, if it is possible.c*()*

*Description* Enables/disables the indexed switch port

<span id="page-45-2"></span>**[SWS\_EthSwt\_00018]** d

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

c*[\(SRS\\_ETH\\_00118\)](#page-13-2)*

*[00118\)](#page-13-2)*

46 of 149

*Parameters (in)*

*Reentrancy* Non Reentrant

tialization.c*()*

**[SWS\_EthSwt\_00397]** dWhen calling the function [EthSwt\\_SetSwitchPortMode](#page-45-4), the function shall check the access to the Ethernet switch driver. If the check fails, the function shall raise the extended production error [ETHSWT\\_E\\_ACCESS](#page-35-7) and return E\_NOT\_OK, otherwise pass the extended production error [ETHSWT\\_E\\_ACCESS](#page-35-7) and re-

<span id="page-46-5"></span>**[SWS\_EthSwt\_00398]** dIf EthSwtPort does not references an EthTrcv, EthSwt shall indicate a mode of the port by the API EthIf\_SwitchPortModeIndication latest

<span id="page-46-1"></span>**[SWS\_EthSwt\_00022]** dThe function [EthSwt\\_SetSwitchPortMode](#page-45-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwt-](#page-116-0)

<span id="page-46-2"></span>**[SWS\_EthSwt\_00023]** dIf the switch is already in the requested mode E\_OK shall be

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

<span id="page-46-4"></span>**[SWS\_EthSwt\_00026]** dThe function [EthSwt\\_GetSwitchPortMode](#page-46-6) shall read the mode of the indexed port of the switch. If EthSwtPort references an EthTrcv then the function shall additionally call the corresponding function EthTrcv\_Get-

— AUTOSAR CONFIDENTIAL —

TransceiverMode of the Ethernet Transceiver Driver.c*[\(SRS\\_ETH\\_00118\)](#page-13-2)*

Ethernet switch is disabled ETH\_MODE\_ACTIVE: The Ethernet

E\_NOT\_OK: The mode of the indexed switch port could not be obtained, or the function is called in state ETHSWT\_STATE\_

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

switch port of the given Ethernet switch is enabled

UNINIT or ETHSWT\_STATE\_INIT.

*Parameters (out)* SwitchModePtr ETH\_MODE\_DOWN: The Ethernet switch port of the given

during the next [EthSwt\\_MainFunction](#page-87-5).c*[\(SRS\\_ETH\\_00118\)](#page-13-2)*

*Syntax* Std\_ReturnType EthSwt\_GetSwitchPortMode **(** uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_ModeType**\*** SwitchModePtr

returned and no development error shall be raised.c*[\(SRS\\_ETH\\_00118\)](#page-13-2)*

[SetSwitchPortModeApi](#page-116-0).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-46-0"></span>**8.3.3 EthSwt\_GetSwitchPortMode**

*Service Name* EthSwt\_GetSwitchPortMode

<span id="page-46-6"></span>**)**

*Sync/Async* Synchronous /Asynchronous

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the mode of the indexed switch port

<span id="page-46-3"></span>**[SWS\_EthSwt\_00025]** d

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* EthSwt.h

c*[\(SRS\\_ETH\\_00118\)](#page-13-2)*

47 of 149

*Reentrancy* Non Reentrant

turn E\_OK.c*()*

**[SWS\_EthSwt\_00399]** dIf the obtained modes of the EthSwtPort and the EthTrcv are not aligned, the function [EthSwt\\_GetSwitchPortMode](#page-46-6) shall raise the extended pro-

If EthTrcv\_GetTransceiverMode returns E\_NOT\_OK, the [EthSwt\\_GetSwitch-](#page-46-6)

**[SWS\_EthSwt\_00400]** dIf the function [EthSwt\\_GetSwitchPortMode](#page-46-6) is called, the function shall check the access to the Ethernet Switch Driver. If the check fails, the function shall raise the extended production error [ETHSWT\\_E\\_ACCESS](#page-35-7) and return E\_NOT\_OK, otherwise pass the production error [ETHSWT\\_E\\_ACCESS](#page-35-7) and return

<span id="page-47-1"></span>**[SWS\_EthSwt\_00029]** dThe function [EthSwt\\_GetSwitchPortMode](#page-46-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwt-](#page-108-0)

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

<span id="page-47-4"></span>**[SWS\_EthSwt\_00032]** dThe function [EthSwt\\_StartSwitchPortAutoNegotia](#page-47-5)[tion](#page-47-5) shall restart the automatic negotiation of the used transmission parameters of the referenced Ethernet transceiver driver by calling the function EthTrcv\_StartAu-

— AUTOSAR CONFIDENTIAL —

E\_NOT\_OK: Automatic negotiation could not be started for the indexed switch port, or the function is called in state ETHSWT\_

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

STATE\_UNINIT or ETHSWT\_STATE\_INIT.

duction error [ETHSWT\\_E\\_SYNCPORT2PHY](#page-36-2) and return E\_NOT\_OK.

[PortMode](#page-46-6) shall also return E\_NOT\_OK without raising an error.c*()*

[GetSwitchPortModeApi](#page-108-0).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-47-0"></span>**8.3.4 EthSwt\_StartSwitchPortAutoNegotiation**

*Service Name* EthSwt\_StartSwitchPortAutoNegotiation

*Return value* Std\_ReturnType E\_OK: success

*Description* Starts the auto-negotiation of the indexed switch port

**)**

*Sync/Async* Asynchronous /Asynchronous

*Syntax* Std\_ReturnType EthSwt\_StartSwitchPortAutoNegotiation **(**

<span id="page-47-5"></span>uint8 SwitchIdx, uint8 SwitchPortIdx

E\_OK.c*()*

<span id="page-47-3"></span>**[SWS\_EthSwt\_00031]** d

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

<span id="page-47-2"></span>toNegotiation.c*[\(SRS\\_ETH\\_00087\)](#page-13-0)*

c*[\(SRS\\_ETH\\_00087\)](#page-13-0)*

48 of 149

*Reentrancy* Non Reentrant

ETHTRCV\_LINK\_STATE\_ACTIVE: Switch port is connected

E\_NOT\_OK: Link state of the indexed switch port could not be obtained, or the function is called in state ETHSWT\_STATE\_

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

UNINIT or ETHSWT\_STATE\_INIT.

**[SWS\_EthSwt\_00035]** dThe function [EthSwt\\_StartSwitchPortAutoNegotia](#page-47-5)[tion](#page-47-5) shall be pre compile time configurable On/Off by the configuration parameter:

[EthSwtStartSwitchPortAutoNegotiationApi](#page-117-1).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-48-4"></span>EthTrcv\_LinkStateType**\*** LinkStatePtr

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

*Parameters (out)* LinkStatePtr ETHTRCV\_LINK\_STATE\_DOWN: Switch port is disconnected

<span id="page-48-2"></span>**[SWS\_EthSwt\_00038]** dThe function [EthSwt\\_GetLinkState](#page-48-4) shall read the current (link) state of the indexed switch port. If the indexed Ethernet port references an Ethernet transceiver, the link state shall be obtained by calling the function EthTrcv\_- GetLinkState of the Ethernet Transceiver Driver. If the indexed Ethernet Switch port does not reference an Ethernet transceiver, the state shall be obtained from the MAC interface of the Switch port. If the MAC interface is not able to provide a link state (e.g. Ethernet hardware does not support a link state of the MAC interface), the API shall

• If the current mode of the indexed switch port is ETH\_MODE\_ACTIVE, then

• If the current mode of the indexed switch port is ETH\_MODE\_DOWN, then

— AUTOSAR CONFIDENTIAL —

<span id="page-48-0"></span>**8.3.5 EthSwt\_GetLinkState**

*Service Name* EthSwt\_GetLinkState

**)**

*Sync/Async* Synchronous /Asynchronous

*Syntax* Std\_ReturnType EthSwt\_GetLinkState **(** uint8 SwitchIdx, uint8 SwitchPortIdx,

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the link state of the indexed switch port

return the following state which is derived from the current mode:

ETHTRCV\_LINK\_STATE\_ACTIVE shall be returned

ETHTRCV\_LINK\_STATE\_DOWN shall be returned

<span id="page-48-1"></span>c*[\(SRS\\_ETH\\_00118,](#page-13-2) [SRS\\_ETH\\_00119\)](#page-14-5)*

<span id="page-48-3"></span>**[SWS\_EthSwt\_00037]** d

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Available via* EthSwt.h

c*[\(SRS\\_ETH\\_00119\)](#page-14-5)*

49 of 149

*Reentrancy* Non Reentrant

**[SWS\_EthSwt\_00042]** dThe function [EthSwt\\_GetLinkState](#page-48-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwt-](#page-105-0)

<span id="page-49-6"></span>EthTrcv\_BaudRateType**\*** BaudRatePtr

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

<span id="page-49-4"></span>**[SWS\_EthSwt\_00045]** dThe function [EthSwt\\_GetBaudRate](#page-49-6) shall read the current baud rate of the indexed switch port. If the indexed Ethernet port reference an Ethernet transceiver, the baud rate shall be obtained by the function EthTrcv\_GetBaudRate of the Ethernet Transceiver Driver. If the indexed Ethernet Switch port does not reference an Ethernet transceiver, the baud rate shall be obtained from the MAC interface of the

<span id="page-49-2"></span>**[SWS\_EthSwt\_00049]** dThe function [EthSwt\\_GetBaudRate](#page-49-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetBaudRateApi](#page-103-0).c

— AUTOSAR CONFIDENTIAL —

ETHTRCV\_BAUD\_RATE\_100MBIT: 100MBit connection ETHTRCV\_BAUD\_RATE\_1000MBIT: 1000MBit connection ETHTRCV\_BAUD\_RATE\_2500MBIT: 2500MBit connection

UNINIT or ETHSWT\_STATE\_INIT.

E\_NOT\_OK: Baud rate of the indexed switch port could not be obtained, or the function is called in state ETHSWT\_STATE\_

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*Parameters (out)* BaudRatePtr ETHTRCV\_BAUD\_RATE\_10MBIT: 10MBit connection

[GetLinkStateApi](#page-105-0).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-49-0"></span>**8.3.6 EthSwt\_GetBaudRate**

*Service Name* EthSwt\_GetBaudRate

**)**

*Sync/Async* Synchronous /Asynchronous

*Syntax* Std\_ReturnType EthSwt\_GetBaudRate **(** uint8 SwitchIdx, uint8 SwitchPortIdx,

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the baud rate of the indexed switch port

<span id="page-49-3"></span>**[SWS\_EthSwt\_00044]** d

*Service ID [hex]* 0x07

*Parameters (inout)* None

*Available via* EthSwt.h

Switch port.c*[\(SRS\\_ETH\\_00118\)](#page-13-2)*

<span id="page-49-1"></span>**8.3.7 EthSwt\_GetDuplexMode**

c*[\(SRS\\_ETH\\_00118\)](#page-13-2)*

*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-49-5"></span>**[SWS\_EthSwt\_00051]** d

50 of 149

*Reentrancy* Non Reentrant

ETHTRCV\_DUPLEXMODE\_FULL: full duplex connection

UNINIT or ETHSWT\_STATE\_INIT.

E\_NOT\_OK: duplex mode of the indexed switch port could not be obtained, or the function is called in state ETHSWT\_STATE\_

*Service Name* EthSwt\_GetDuplexMode

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Available via* EthSwt.h

[eApi](#page-105-1).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-50-2"></span>**[SWS\_EthSwt\_00060]** d

*Service ID [hex]* 0x09

51 of 149

<span id="page-50-0"></span>**8.3.8 EthSwt\_GetPortMacAddr**

*Service Name* EthSwt\_GetPortMacAddr

**)**

*Sync/Async* Synchronous /Asynchronous

*Syntax* Std\_ReturnType EthSwt\_GetPortMacAddr **(** uint8 SwitchIdx,

> <span id="page-50-5"></span>const uint8**\*** MacAddrPtr, uint8**\*** PortIdxPtr

c*[\(SRS\\_ETH\\_00118\)](#page-13-2)*

*Reentrancy* Non Reentrant

**)**

*Sync/Async* Synchronous /Asynchronous

*Syntax* Std\_ReturnType EthSwt\_GetDuplexMode **(** uint8 SwitchIdx, uint8 SwitchPortIdx,

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the duplex mode of the indexed switch port

<span id="page-50-4"></span>EthTrcv\_DuplexModeType**\*** DuplexModePtr

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

<span id="page-50-3"></span>**[SWS\_EthSwt\_00052]** dThe function [EthSwt\\_GetDuplexMode](#page-50-4) shall read the current duplex mode of the indexed switch port. If the indexed Ethernet port reference an Ethernet transceiver, the duplex mode shall be obtained by calling the function EthTrcv\_ GetDuplexMode of the Ethernet Transceiver Driver. If the indexed Ethernet Switch port does not reference an Ethernet transceiver, the duplex mode shall be

<span id="page-50-1"></span>**[SWS\_EthSwt\_00056]** dThe function [EthSwt\\_GetDuplexMode](#page-50-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetDuplexMod-](#page-105-1)

5

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

obtained from the MAC interface of the Switch port.c*[\(SRS\\_ETH\\_00118\)](#page-13-2)*

*Parameters (out)* DuplexModePtr ETHTRCV\_DUPLEX\_MODE\_HALF: half duplex connections

4

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

*Description* Obtains the port over which this MAC-address at the indexed switch can be reached. The result

<span id="page-51-2"></span>**[SWS\_EthSwt\_00061]** dThe function [EthSwt\\_GetPortMacAddr](#page-50-5) shall return the port index over which the given MAC-address is reachable within the indexed switch. If for the PortIdxPtr the maximal possible value (255) is returned the given MAC address cannot be reached via a port of this switch. If multiple ports were found the API returns

<span id="page-51-1"></span>**[SWS\_EthSwt\_00230]** dThe function [EthSwt\\_GetPortMacAddr](#page-50-5) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetPort-](#page-106-0)

port of this switch. If multiple ports were found the API returns E\_NOT\_OK.

MacAddrPtr MAC-address for which a switch port is searched over which the

E\_NOT\_OK: multiple ports were found

might be used for a DHCP-server which will need the port/MAC-resolution. If for the PortIdxPtr the maximal possible value (255) is returned the given MAC address cannot be reached via a

node with this MAC-address can be reached.

*Reentrancy* Non Reentrant

*Parameters (out)* PortIdxPtr Pointer to the port index

*Return value* Std\_ReturnType E\_OK: success

*Parameters (inout)* None

*Available via* EthSwt.h

E\_NOT\_OK.c*[\(SRS\\_ETH\\_00087\)](#page-13-0)*

[MacAddrApi](#page-106-0).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

*Service Name* EthSwt\_GetArlTable

**)**

*Sync/Async* Synchronous /Asynchronous

*Syntax* Std\_ReturnType EthSwt\_GetArlTable **(** uint8 switchIdx,

<span id="page-51-4"></span>uint16**\*** numberOfElements,

Eth\_MacVlanType**\*** arlTableListPointer

*Parameters (in)* switchIdx Index of the switch within the context of the Ethernet Switch Driver *Parameters (inout)* numberOfElements In: Maximum number of elements which can be written into the

5

— AUTOSAR CONFIDENTIAL —

*Parameters (out)* arlTableListPointer Returns a pointer to the memory where the ARL table of the

the EthSwitch module.

and port shall be stored.

arlTable Out: Number of elements which are currently available in

switch consisting of a list of structs with MAC-address, VLAN-ID

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-51-0"></span>**8.3.9 EthSwt\_GetArlTable**

<span id="page-51-3"></span>**[SWS\_EthSwt\_00111]** d

*Service ID [hex]* 0x0a

52 of 149

*Reentrancy* Non Reentrant

c*[\(SRS\\_ETH\\_00087\)](#page-13-0)*

E\_NOT\_OK: requested switchIdx is not valid or inactive

The function will copy all or numberOfElements into the output list. If input value of numberOf Elements is 0 the function will not copy any data but only return the number of valid entries in

4

*Description* Obtains the address resolution table of a switch and copies the list into a user provided buffer.

the cache. arlTableListPointer may be NULL\_PTR in this case.

<span id="page-52-3"></span>**[SWS\_EthSwt\_00228]** dThe function [EthSwt\\_GetArlTable](#page-51-4) shall provide a list of structs with MAC-address, VLAN-ID and port for the indexed switch.c*[\(SRS\\_ETH\\_-](#page-13-0)*

**[SWS\_EthSwt\_00197]** dIf the numberOfElements is greater 0x00, the arlTableList-Pointer shall be filled with up to numberOfElements elements. numberOfElements

<span id="page-52-4"></span>**[SWS\_EthSwt\_00235]** dThe [EthSwt\\_GetArlTable](#page-51-4) API shall return only the numberOfElements if the numberOfElements is set to 0x00. In this case no data will be copied and a NULLPTR can be used for the arlTableListPointer.c*[\(SRS\\_ETH\\_00087\)](#page-13-0)*

<span id="page-52-1"></span>**[SWS\_EthSwt\_00229]** dThe function [EthSwt\\_GetArlTable](#page-51-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetArlTableApi](#page-103-1).c

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

*Parameters (out)* CounterPtr counter values according to IETF RFC 1757, RFC 1643 and RFC 2233.

5

— AUTOSAR CONFIDENTIAL —

E\_NOT\_OK: counter values read failure

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

shall return the number of copied elements.c*[\(SRS\\_ETH\\_00087\)](#page-13-0)*

*Return value* Std\_ReturnType E\_OK: success

*Available via* EthSwt.h

c*[\(SRS\\_ETH\\_00087\)](#page-13-0)*

*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-52-5"></span>**[SWS\_EthSwt\_00231]** d

*Service ID [hex]* 0x0c

*Parameters (inout)* None

53 of 149

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-52-0"></span>**8.3.10 EthSwt\_GetCounterValues**

*Service Name* EthSwt\_GetCounterValues

<span id="page-52-6"></span>**)**

*Syntax* Std\_ReturnType EthSwt\_GetCounterValues **(** uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_CounterType**\*** CounterPtr

*Return value* Std\_ReturnType E\_OK: success

<span id="page-52-2"></span>*[00087\)](#page-13-0)*

4 *Description* Reads a list with drop counter values of the corresponding port of the switch. The meaning of

<span id="page-53-3"></span>**[SWS\_EthSwt\_00106]** d [EthSwt\\_GetCounterValues](#page-52-6) shall read a list with drop counter values of the corresponding port of the switch. The meaning of these values is

<span id="page-53-1"></span>**[SWS\_EthSwt\_00109]** dThe function [EthSwt\\_GetCounterValues](#page-52-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetCoun-](#page-104-0)

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

Monitoring Management Information Base)

E\_NOT\_OK: drop counter could not be obtained

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*Parameters (out)* RxStats List of values according to IETF RFC 2819 (Remote Network

*Description* Returns a list of statistic counters defined with Eth\_RxTatsType. The majority of these Counters

<span id="page-53-4"></span>**[SWS\_EthSwt\_00199]** d[EthSwt\\_GetRxStats](#page-53-6) shall return a list of statistic counters defined with Eth\_RxStatsType. The majority of these Counters are derived from the

<span id="page-53-2"></span>**[SWS\_EthSwt\_00202]** dThe function [EthSwt\\_GetRxStats](#page-53-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetRxStatsApi](#page-107-0).c

— AUTOSAR CONFIDENTIAL —

these values is described at Eth\_CounterType.

described at Eth\_CounterType.c*[\(SRS\\_ETH\\_00128\)](#page-14-6)*

*Syntax* Std\_ReturnType EthSwt\_GetRxStats **(**

*Return value* Std\_ReturnType E\_OK: success

are derived from the IETF RFC2819.

<span id="page-53-6"></span>uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_RxStatsType**\*** RxStats

*Available via* EthSwt.h

[terValuesApi](#page-104-0).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

*Service Name* EthSwt\_GetRxStats

**)**

*Sync/Async* Synchronous /Asynchronous

<span id="page-53-0"></span>**8.3.11 EthSwt\_GetRxStats**

<span id="page-53-5"></span>**[SWS\_EthSwt\_00198]** d

*Service ID [hex]* 0x0d

*Parameters (inout)* None

*Available via* EthSwt.h

IETF RFC2819.c*[\(SRS\\_ETH\\_00128\)](#page-14-6)*

c*[\(SRS\\_Eth\\_00128\)](#page-16-2)*

*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

54 of 149

*Reentrancy* Non Reentrant

c*[\(SRS\\_Eth\\_00128\)](#page-16-2)*

<span id="page-54-0"></span>**8.3.12 EthSwt\_GetTxStats**

*Service Name* EthSwt\_GetTxStats

**)**

*Syntax* Std\_ReturnType EthSwt\_GetTxStats **(**

*Return value* Std\_ReturnType E\_OK: success

available.

<span id="page-54-1"></span>**8.3.13 EthSwt\_GetTxErrorCounterValues**

*Service Name* EthSwt\_GetTxErrorCounterValues

**)**

*Syntax* Std\_ReturnType EthSwt\_GetTxErrorCounterValues **(** uint8 SwitchIdx, uint8 SwitchPortIdx,

Eth\_TxErrorCounterValuesType**\*** TxStats

<span id="page-54-7"></span>5

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-54-6"></span>uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_TxStatsType**\*** TxStats

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

*Description* Returns the list of Transmission Statistics out of IETF RFC1213 defined with Eth\_TxStatsType,

<span id="page-54-3"></span>**[SWS\_EthSwt\_00372]** d[EthSwt\\_GetTxStats](#page-54-6) shall return the list of Transmission Statistics out of IETF RFC1213 defined with Eth\_TxStatsType, where the maximal possible value shall denote an invalid value, e.g. this counter is not available.c

**[SWS\_EthSwt\_00362]** dThe function [EthSwt\\_GetTxStats](#page-54-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetTxStatsApi](#page-109-2).c

E\_NOTOK: Tx-statistics could not be obtained

where the maximal possible value shall denote an invalid value, e.g. this counter is not

*Parameters (out)* TxStats List of values to read statistic values for transmission.

<span id="page-54-5"></span>**[SWS\_EthSwt\_91001]** d

*Service ID [hex]* 0x20

*Parameters (inout)* None

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00128\)](#page-16-2)*

<span id="page-54-2"></span>*[\(SRS\\_ETH\\_00128\)](#page-14-6)*

*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-54-4"></span>**[SWS\_EthSwt\_91000]** d

*Service ID [hex]* 0x21

55 of 149

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

4

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Drive SwitchPortIdx Index of the port at the addressed switch

*Description* Returns the list of Transmission Error Counters out of IETF RFC1213 and RFC1643 defined

<span id="page-55-2"></span>**[SWS\_EthSwt\_00373]** d[EthSwt\\_GetTxErrorCounterValues](#page-54-7) returns the list of Transmission Error Counters out of IETF RFC1213 and RFC1643 defined with Eth\_- TxErrorCounterValuesType, where the maximal possible value shall denote an

<span id="page-55-1"></span>**[SWS\_EthSwt\_00370]** dThe function [EthSwt\\_GetTxErrorCounterValues](#page-54-7) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwt-](#page-108-1)

page Address of a register page

5

— AUTOSAR CONFIDENTIAL —

register Address of a register

*Parameters (out)* registerContent Content of the addresses register

transmission.

E\_NOTOK: Tx-statistics could not be obtained

with Eth\_TxErrorCounterValuesType, where the maximal possible value shall denote an invalid

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*Parameters (out)* TxStats List of values to read statistic error counter values for

value, e.g. this counter is not available.

invalid value, e.g. this counter is not available.c*[\(SRS\\_ETH\\_00128\)](#page-14-6)*

[GetTxErrorCounterValuesApi](#page-108-1).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

*Syntax* Std\_ReturnType EthSwt\_GetSwitchReg **(** uint8 SwitchIdx, uint32 page, uint32 register, uint32**\*** registerContent

*Return value* Std\_ReturnType E\_OK: success,

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None

*Available via* EthSwt.h

<span id="page-55-0"></span>**8.3.14 EthSwt\_GetSwitchReg**

*Service Name* EthSwt\_GetSwitchReg

<span id="page-55-4"></span>**)**

*Sync/Async* Synchronous /Asynchronous

<span id="page-55-3"></span>**[SWS\_EthSwt\_00206]** d

*Service ID [hex]* 0x0e

*Parameters (inout)* None

*Parameters (in)*

56 of 149

*Reentrancy* Non Reentrant

c*[\(SRS\\_Eth\\_00128\)](#page-16-2)*

E\_NOT\_OK: drop counter could not be obtained

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

E\_NOT\_OK: drop counter could not be obtained

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

4

<span id="page-56-3"></span>**[SWS\_EthSwt\_00207]** dThe function [EthSwt\\_GetSwitchReg](#page-55-4) shall read the content

<span id="page-56-1"></span>**[SWS\_EthSwt\_00210]** dThe function [EthSwt\\_GetSwitchReg](#page-55-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetSwitchRe-](#page-108-2)

> page Address of a register page register Address of a register

registerContent Content of the addresses register

<span id="page-56-5"></span>**[SWS\_EthSwt\_00212]** dThe function [EthSwt\\_SetSwitchReg](#page-56-6) shall write the content

<span id="page-56-2"></span>**[SWS\_EthSwt\_00215]** dThe function [EthSwt\\_SetSwitchReg](#page-56-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtSetSwitchRe-](#page-116-1)

— AUTOSAR CONFIDENTIAL —

*Return value* Std\_ReturnType E\_OK: success

*Available via* EthSwt.h

[gApi](#page-108-2).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-56-4"></span>**[SWS\_EthSwt\_00211]** d

*Service ID [hex]* 0x0f

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

[gApi](#page-116-1).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

of a switch register.c*[\(SRS\\_Eth\\_00120\)](#page-15-4)*

c*[\(SRS\\_Eth\\_00120\)](#page-15-4)*

57 of 149

*Parameters (in)*

*Reentrancy* Non Reentrant

<span id="page-56-0"></span>**8.3.15 EthSwt\_SetSwitchReg**

*Service Name* EthSwt\_SetSwitchReg

<span id="page-56-6"></span>**)**

*Sync/Async* Synchronous /Asynchronous

*Syntax* Std\_ReturnType EthSwt\_SetSwitchReg **(** uint8 SwitchIdx, uint32 page, uint32 register, uint32 registerContent

*Return value* Std\_ReturnType E\_OK: success

*Description* Generic API for writing the content of a switch register

of a switch register.c*[\(SRS\\_Eth\\_00120\)](#page-15-4)*

c*[\(SRS\\_Eth\\_00120\)](#page-15-4)*

*Description* Generic API for reading the content of a switch register

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

E\_NOT\_OK: Content of the transceiver could not be obtained, or the function is called in state ETHSWT\_STATE\_UNINIT or

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

SwitchPortIdx Index of the port at the addressed switch

<span id="page-57-3"></span>**[SWS\_EthSwt\_00217]** dThe function [EthSwt\\_ReadTrcvRegister](#page-57-6) shall read the specified transceiver register through the MII or SPI of the indexed switch port.c*[\(SRS\\_-](#page-13-2)*

**[SWS\_EthSwt\_00220]** dThe function [EthSwt\\_ReadTrcvRegister](#page-57-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtReadTr-](#page-114-0)

<span id="page-57-7"></span>5

— AUTOSAR CONFIDENTIAL —

ETHSWT\_STATE\_INIT.

RegIdx Index of the register

*Parameters (out)* RegValPtr Pointer to the register content

*Description* Generic API for reading the content of a transceiver register

*Return value* Std\_ReturnType E\_OK: success

<span id="page-57-0"></span>**8.3.16 EthSwt\_ReadTrcvRegister**

*Service Name* EthSwt\_ReadTrcvRegister

<span id="page-57-6"></span>**)**

*Sync/Async* Synchronous /Asynchronous

*Syntax* Std\_ReturnType EthSwt\_ReadTrcvRegister **(** uint8 SwitchIdx, uint8 SwitchPortIdx, uint8 RegIdx, uint16**\*** RegValPtr

<span id="page-57-4"></span>**[SWS\_EthSwt\_00216]** d

*Service ID [hex]* 0x10

*Parameters (inout)* None

*Available via* EthSwt.h

<span id="page-57-2"></span>*[ETH\\_00118,](#page-13-2) [SRS\\_ETH\\_00120\)](#page-14-7)*

[cvRegisterApi](#page-114-0).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-57-1"></span>**8.3.17 EthSwt\_WriteTrcvRegister**

*Service Name* EthSwt\_WriteTrcvRegister

**)**

*Syntax* Std\_ReturnType EthSwt\_WriteTrcvRegister **(** uint8 SwitchIdx, uint8 SwitchPortIdx, uint8 RegIdx, uint16 RegVal

<span id="page-57-5"></span>**[SWS\_EthSwt\_00221]** d

58 of 149

c*[\(SRS\\_Eth\\_00120\)](#page-15-4)*

*Parameters (in)*

*Reentrancy* Non Reentrant

E\_NOT\_OK: Content given by RegVal could not be written to the given register (RegIdx) of the transceiver, or the function is called in state ETHSWT\_STATE\_UNINIT or ETHSWT\_STATE\_INIT.

4

SwitchPortIdx Index of the port at the addressed switch

RegVal Content for the indexed register

<span id="page-58-3"></span>**[SWS\_EthSwt\_00222]** dThe function [EthSwt\\_WriteTrcvRegister](#page-57-7) shall write the specified transceiver register through the MII or SPI of the indexed switch port.c*[\(SRS\\_-](#page-13-2)*

**[SWS\_EthSwt\_00225]** dThe function [EthSwt\\_WriteTrcvRegister](#page-57-7) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtWriteTr-](#page-118-0)

RegIdx Index of the register

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

VlanId VLAN-ID to a preconfigured configuration on the given ingress

SwitchPortIdx Index of the port at the addressed switch

port 5

— AUTOSAR CONFIDENTIAL —

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

<span id="page-58-1"></span>*[ETH\\_00118,](#page-13-2) [SRS\\_ETH\\_00120\)](#page-14-7)*

<span id="page-58-0"></span>**8.3.18 EthSwt\_EnableVlan**

*Service Name* EthSwt\_EnableVlan

**)**

*Sync/Async* Synchronous /Asynchronous

*Syntax* Std\_ReturnType EthSwt\_EnableVlan **(**

<span id="page-58-4"></span>uint8 SwitchIdx, uint8 SwitchPortIdx, uint16 VlanId, boolean Enable

<span id="page-58-2"></span>**[SWS\_EthSwt\_00172]** d

*Service ID [hex]* 0x12

*Parameters (in)*

59 of 149

*Reentrancy* Non Reentrant

[cvRegisterApi](#page-118-0).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

c*[\(SRS\\_Eth\\_00120\)](#page-15-4)*

*Parameters (in)*

*Reentrancy* Non Reentrant

*Sync/Async* Synchronous /Asynchronous

*Return value* Std\_ReturnType E\_OK: success

*Description* Generic API for writing the content of a transceiver register

4

<span id="page-59-5"></span>**[SWS\_EthSwt\_00173]** dThe function [EthSwt\\_EnableVlan](#page-58-4) shall enable or disable a pre-configured VLAN at a certain port of a switch.c*[\(SRS\\_ETH\\_00121,](#page-14-3) [SRS\\_ETH\\_-](#page-13-1)*

<span id="page-59-2"></span>**[SWS\_EthSwt\_00177]** dThe function [EthSwt\\_EnableVlan](#page-58-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtEnableVlanApi](#page-103-2).c

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

*Description* Stores the configuration of the learned MAC/Port tables of a switch in a persistent manner and

**[SWS\_EthSwt\_00087]** dThe function [EthSwt\\_StoreConfiguration](#page-59-6) shall store the configuration of the learned MAC/Port tables of a switch in a persistent manner. This can be done in two ways: 1.) Reading out the parameters and storing them in the NV-RAM of the host CPU using the NV-RAM manager. 2.) Advising the switch to store the configuration data in its local NV-RAM.c*[\(SRS\\_ETH\\_00087,](#page-13-0) [SRS\\_ETH\\_00122\)](#page-14-1)*

— AUTOSAR CONFIDENTIAL —

E\_NOT\_OK: Configuration could not be persistently stored

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*[00114\)](#page-13-1)*

*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-59-3"></span>**[SWS\_EthSwt\_00086]** d

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

<span id="page-59-1"></span>60 of 149

*Reentrancy* Non Reentrant

c*[\(SRS\\_ETH\\_00121,](#page-14-3) [SRS\\_ETH\\_00114\)](#page-13-1)*

<span id="page-59-0"></span>**8.3.19 EthSwt\_StoreConfiguration**

*Service Name* EthSwt\_StoreConfiguration

<span id="page-59-6"></span>**)**

*Sync/Async* Synchronous /Asynchronous

<span id="page-59-4"></span>c*[\(SRS\\_ETH\\_00087,](#page-13-0) [SRS\\_ETH\\_00122\)](#page-14-1)*

*Return value* Std\_ReturnType E\_OK: success

will be used by e.g. CDD.

*Syntax* Std\_ReturnType EthSwt\_StoreConfiguration **(** uint8 SwitchIdx

*Return value* Std\_ReturnType E\_OK: success

*Description* Enables or disables a pre-configured VLAN at a certain port of a switch.

Enable 1 = VLAN-configuration enabled 0 = VLAN-configuration disabled (frames with given VLAN-ID will be dropped)

E\_NOT\_OK: buffer level could not be obtained

E\_NOT\_OK: configuration could not be persistently resetted

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**[SWS\_EthSwt\_00090]** dThe function [EthSwt\\_StoreConfiguration](#page-59-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtStoreCon-](#page-117-2)

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

*Description* Resets the configuration of the learned MAC/Port tables of a switch in a persistent manner and

<span id="page-60-4"></span>**[SWS\_EthSwt\_00092]** dThe function [EthSwt\\_ResetConfiguration](#page-60-6) shall reset the configuration of the learned MAC/Port tables of a switch in a persistent manner. This can be done in two ways: 1.) Overwriting the learned parameters in the NV-RAM of the host CPU with preconfigured default values. 2.) Advising the switch to reset the learned configuration data in its local NV-RAM.c*[\(SRS\\_ETH\\_00122,](#page-14-1) [SRS\\_ETH\\_00087\)](#page-13-0)*

<span id="page-60-2"></span>**[SWS\_EthSwt\_00095]** dThe function [EthSwt\\_ResetConfiguration](#page-60-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtResetCon-](#page-114-1)

— AUTOSAR CONFIDENTIAL —

will be used by e.g. CDD. The statically configured entries shall still remain.

[figurationApi](#page-117-2).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-60-0"></span>**8.3.20 EthSwt\_ResetConfiguration**

*Service Name* EthSwt\_ResetConfiguration

<span id="page-60-6"></span>**)**

*Sync/Async* Synchronous /Asynchronous

c*[\(SRS\\_ETH\\_00087,](#page-13-0) [SRS\\_ETH\\_00122\)](#page-14-1)*

[figurationApi](#page-114-1).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-60-1"></span>**8.3.21 EthSwt\_SetMacLearningMode**

<span id="page-60-5"></span>**[SWS\_EthSwt\_00182]** d

61 of 149

*Return value* Std\_ReturnType E\_OK: success

*Syntax* Std\_ReturnType EthSwt\_ResetConfiguration **(** uint8 SwitchIdx

<span id="page-60-3"></span>**[SWS\_EthSwt\_00091]** d

*Service ID [hex]* 0x14

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Reentrancy* Non Reentrant

*Service Name* EthSwt\_SetMacLearningMode

**)**

*Sync/Async* Synchronous /Asynchronous

*Return value* Std\_ReturnType E\_OK: success

*Service ID [hex]* 0x15

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*[SRS\\_ETH\\_00087\)](#page-13-0)*

<span id="page-61-1"></span>the different modes.

<span id="page-61-3"></span>**[SWS\_EthSwt\_00187]** d

*Service ID [hex]* 0x16

62 of 149

c*[\(SRS\\_ETH\\_00087,](#page-13-0) [SRS\\_ETH\\_00122\)](#page-14-1)*

[MacLearningModeApi](#page-114-2).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-61-0"></span>**8.3.22 EthSwt\_GetMacLearningMode**

*Service Name* EthSwt\_GetMacLearningMode

**)**

*Syntax* Std\_ReturnType EthSwt\_GetMacLearningMode **(** uint8 SwitchIdx, uint8 SwitchPortIdx,

*Parameters (in)*

*Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_SetMacLearningMode **(** uint8 SwitchIdx, uint8 SwitchPortIdx,

<span id="page-61-4"></span>EthSwt\_MacLearningType MacLearningMode

SwitchPortIdx Index of the port at the addressed switch

*Description* Sets the MAC learning mode in one of the tree modes: 1.) HW learning enabled, 2.) Hardware

the switch hardware needs to support the different learning modes.

<span id="page-61-2"></span>**[SWS\_EthSwt\_00183]** dThe function [EthSwt\\_SetMacLearningMode](#page-61-4) shall set the MAC learning mode according to [EthSwt\\_MacLearningType](#page-38-8).c*[\(SRS\\_ETH\\_00122,](#page-14-1)*

**Note:** This feature is hardware dependent, i.e. the switch hardware needs to support

**[SWS\_EthSwt\_00186]** dThe function [EthSwt\\_SetMacLearningMode](#page-61-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtSet-](#page-114-2)

EthSwt\_MacLearningType**\*** MacLearningMode

<span id="page-61-5"></span>5

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

learning disabled, 3.) Software learning enabled. Note: This feature is hardware dependent, i.e.

E\_NOT\_OK: configuration could be persistently reset

MacLearningMode Defines whether MAC addresses shall be learned and if they shall be learned in software or hardware.

4

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

shall be learned in software or hardware.

3.) Software learning enabled. Note: This feature is hardware dependent, i.e. the switch

E\_NOT\_OK: configuration could be persistently reset

*Parameters (out)* MacLearningMode Defines whether MAC addresses shall be learned and if they

*Description* Returns the MAC learning mode, i.e. 1.) HW learning enabled, 2.) Hardware learning disabled,

<span id="page-62-3"></span>**[SWS\_EthSwt\_00188]** dThe function [EthSwt\\_GetMacLearningMode](#page-61-5) shall return the MAC learning mode according to [EthSwt\\_MacLearningType](#page-38-8).c*[\(SRS\\_ETH\\_-](#page-13-0)*

**Note:** This feature is hardware dependent, i.e. the switch hardware needs to support

**[SWS\_EthSwt\_00191]** dThe function [EthSwt\\_GetMacLearningMode](#page-61-5) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGet-](#page-105-2)

hardware needs to support the different learning modes

*Sync/Async* Synchronous /Asynchronous

*Return value* Std\_ReturnType E\_OK: success

*Reentrancy* Non Reentrant

*Parameters (inout)* None

*Available via* EthSwt.h

<span id="page-62-1"></span>the different learning modes.

<span id="page-62-2"></span>**[SWS\_EthSwt\_00125]** d

*Service ID [hex]* 0x17

*Parameters (inout)* None *Parameters (out)* None

63 of 149

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

[MacLearningModeApi](#page-105-2).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-62-0"></span>**8.3.23 EthSwt\_NvmSingleBlockCallback**

*Service Name* EthSwt\_NvmSingleBlockCallback

**)**

*Syntax* Std\_ReturnType EthSwt\_NvmSingleBlockCallback **(** uint8 ServiceId,

<span id="page-62-4"></span>NvM\_RequestResultType JobResult

*Parameters (in)* ServiceId Unique Service ID of NVRAM manager service

5

— AUTOSAR CONFIDENTIAL —

JobResult Covers the job result of the previous processed single block job.

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

c*[\(SRS\\_ETH\\_00087\)](#page-13-0)*

*[00087\)](#page-13-0)*

E\_NOT\_OK: Callback function has not been processed

4

<span id="page-63-4"></span>**[SWS\_EthSwt\_00126]** dThe function [EthSwt\\_NvmSingleBlockCallback](#page-62-4) shall be called by the NVRAMManager [\[12\]](#page-9-6) after the switch configuration has been stored or

<span id="page-63-6"></span>**[SWS\_EthSwt\_00196]** dThe function [EthSwt\\_NvmSingleBlockCallback](#page-62-4) shall call the function <user>\_PersistentConfigurationResult to provide the JobResult to the caller of [EthSwt\\_StoreConfiguration](#page-59-6) or [EthSwt\\_ResetConfiguration](#page-60-6).c

**[SWS\_EthSwt\_00127]** dThe function [EthSwt\\_NvmSingleBlockCallback](#page-62-4) shall always return E\_OK according to SWS\_NvM\_00368.c*[\(SRS\\_ETH\\_00122,](#page-14-1) [SRS\\_ETH\\_-](#page-13-0)*

<span id="page-63-3"></span>**[SWS\_EthSwt\_00128]** dThe function [EthSwt\\_NvmSingleBlockCallback](#page-62-4) shall raise a development error if the JobResult equals NVM\_REQ\_NOT\_OK, i.e. the write request has been finished unsuccessfully.c*[\(SRS\\_BSW\\_00369,](#page-12-4) [SRS\\_ETH\\_00458\)](#page-15-5)*

**Note:** Please note that a production error at this point is not necessary because the

<span id="page-63-2"></span>**[SWS\_EthSwt\_00129]** dThe function [EthSwt\\_NvmSingleBlockCallback](#page-62-4) shall be pre compile time configurable On/Off by the existence of the container [EthSwtNvm](#page-147-1).c

NvM will raise also a production error if the write to NV RAM was not successful.

<span id="page-63-7"></span>Std\_VersionInfoType**\*** VersionInfoPtr

5

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

successfully *Description* Function will be called by the NVRAMManager after the switch configuration has been stored or

*Return value* Std\_ReturnType E\_OK: success

reset in the the NV RAM.c*[\(SRS\\_ETH\\_00122,](#page-14-1) [SRS\\_ETH\\_00087\)](#page-13-0)*

resetted.

*Available via* EthSwt\_NvM.h

c*[\(SRS\\_ETH\\_00087,](#page-13-0) [SRS\\_ETH\\_00122\)](#page-14-1)*

<span id="page-63-5"></span>*[\(SRS\\_ETH\\_00122,](#page-14-1) [SRS\\_ETH\\_00087\)](#page-13-0)*

*[00087\)](#page-13-0)*

*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-63-1"></span>**[SWS\_EthSwt\_00058]** d

*Service ID [hex]* 0x18

64 of 149

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-63-0"></span>**8.3.24 EthSwt\_GetVersionInfo**

*Service Name* EthSwt\_GetVersionInfo

*Syntax* void EthSwt\_GetVersionInfo **(**

**)**

4

*Parameters (out)* VersionInfoPtr Pointer to where to store the version information of this module.

<span id="page-64-1"></span>**[SWS\_EthSwt\_00124]** dThe function [EthSwt\\_GetVersionInfo](#page-63-7) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtVersionIn-](#page-117-3)

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

*Available via* EthSwt.h

[foApi](#page-117-3).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-64-2"></span>**[SWS\_EthSwt\_91004]** d

*Service ID [hex]* 0x23

*Parameters (inout)*

65 of 149

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-64-0"></span>**8.3.25 EthSwt\_EthRxProcessFrame**

*Service Name* EthSwt\_EthRxProcessFrame

**)**

*Syntax* Std\_ReturnType EthSwt\_EthRxProcessFrame **(** uint8 CtrlIdx,

*Parameters (in)* CtrlIdx Ethernet Controller index

*Parameters (out)* IsMgmtFrameOnlyPtr Information about the kind of frame

*Return value* Std\_ReturnType E\_OK: Frame successfully processed

<span id="page-64-3"></span>Eth\_BufIdxType BufIdx, uint8**\*\*** DataPtr, uint16**\*** LengthPtr,

boolean**\*** IsMgmtFrameOnlyPtr

BufIdx Ethernet Rx Buffer index

frame

frame

*Description* Function inspects the Ethernet frame passed by the data pointer for management information and stores it for later use in EthSwt\_EthRxFinishedIndication(). 5

— AUTOSAR CONFIDENTIAL —

LengthPtr IN: Pointer to the length of the frame received

information length.

normal communication.

processed in common receive process

E\_NOT\_OK: Frame processing failed

DataPtr IN: Pointer to the position of the EtherType of a common Ethernet

OUT: Pointer to the position of the EtherType in the management

FALSE: Frame is not only for management purpose, but also for

TRUE: Frame is only for management purpose and must not be

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

OUT: Pointer to the length decreased by the management

*Description* Returns the version information of this module.

4

<span id="page-65-2"></span>**[SWS\_EthSwt\_00249]** dThe function [EthSwt\\_EthRxProcessFrame](#page-64-3) shall be pre compile time configurable ON/OFF by the configuration parameter: [EthSwtManage-](#page-111-0)

*Available via* EthSwt\_Eth.h

[mentSupportApi](#page-111-0) .c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-65-0"></span>**8.3.26 EthSwt\_EthRxFinishedIndication**

*Service Name* EthSwt\_EthRxFinishedIndication

**)**

*Syntax* Std\_ReturnType EthSwt\_EthRxFinishedIndication **(**

<span id="page-65-6"></span>uint8 CtrlIdx, Eth\_BufIdxType BufIdx

*Parameters (in)* CtrlIdx Ethernet Controller index

[ManagementSupportApi](#page-111-0) .c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-65-1"></span>**8.3.27 EthSwt\_EthTxPrepareFrame**

*Return value* Std\_ReturnType E\_OK: Frame successfully processed

BufIdx Ethernet Rx Buffer index

*Description* Indication for a finished receive process for a specific Ethernet frame, which results in providing

<span id="page-65-3"></span>**[SWS\_EthSwt\_00253]** dThe function [EthSwt\\_EthRxFinishedIndication](#page-65-6) shall be pre compile time configurable ON/OFF by the configuration parameter: [EthSwt-](#page-111-0)

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

the management information retrieved during EthSwt\_EthRxProcessFrame().

E\_NOT\_OK: Frame processing failed

c*[\(SRS\\_Eth\\_00125\)](#page-15-2)*

<span id="page-65-4"></span>**[SWS\_EthSwt\_91005]** d

*Service ID [hex]* 0x24

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EthSwt\_Eth.h

c*[\(SRS\\_Eth\\_00125\)](#page-15-2)*

<span id="page-65-5"></span>**[SWS\_EthSwt\_91006]** d

66 of 149

*Service Name* EthSwt\_EthTxPrepareFrame

**)**

*Service ID [hex]* 0x25

*Parameters (out)* None

<span id="page-66-1"></span>c*[\(SRS\\_Eth\\_00125\)](#page-15-2)*

<span id="page-66-2"></span>**[SWS\_EthSwt\_91007]** d

*Service ID [hex]* 0x26

*Parameters (in)* None

67 of 149

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EthSwt\_Eth.h

[mentSupportApi](#page-111-0) .c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-66-0"></span>**8.3.28 EthSwt\_EthTxAdaptBufferLength**

*Service Name* EthSwt\_EthTxAdaptBufferLength

**)**

*Syntax* void EthSwt\_EthTxAdaptBufferLength **(**

uint16**\*** LengthPtr

*Parameters (inout)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_EthTxPrepareFrame **(** uint8 CtrlIdx,

*Parameters (in)* CtrlIdx Ethernet Controller index

<span id="page-66-4"></span>Eth\_BufIdxType BufIdx, uint8**\*\*** DataPtr, uint16**\*** LengthPtr

*Return value* Std\_ReturnType E\_OK: Frame successfully prepared

BufIdx Ethernet Rx Buffer index

frame

frame

*Description* Prepares the Ethernet frame for common Ethernet communication (frame shall be handled by

**[SWS\_EthSwt\_00257]** dThe function [EthSwt\\_EthTxPrepareFrame](#page-66-4) shall be pre compile time configurable ON/OFF by the configuration parameter: [EthSwtManage-](#page-111-0)

<span id="page-66-3"></span>5

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

processing of EthSwt\_EthTxFinishedIndication().

information

DataPtr IN: Pointer to the position of the EtherType of a common Ethernet

E\_NOT\_OK: Frame preparation failed

switch according to the common address resolution behavior) and stores the information for

LengthPtr IN: Pointer to the length of the buffer without management

management information

OUT: Pointer to the position of the EtherType in the management

OUT: Pointer to the modified length needed for buffer and

OUT: Pointer to the modified length needed for buffer and

4

**[SWS\_EthSwt\_00261]** dThe function [EthSwt\\_EthTxAdaptBufferLength](#page-66-3) shall be pre compile time configurable ON/OFF by the configuration parameter: [EthSwtMan-](#page-111-0)

information.

management information.

*Parameters (inout)* LengthPtr IN: Pointer to the length of the buffer without management

*Description* Modifies the buffer length to be able to insert management information.

*Parameters (out)* None *Return value* None

<span id="page-67-1"></span>c*[\(SRS\\_Eth\\_00125\)](#page-15-2)*

*Available via* EthSwt\_Eth.h

<span id="page-67-0"></span>**8.3.29 EthSwt\_SetMgmtInfo**

*Service Name* EthSwt\_SetMgmtInfo

**)**

<span id="page-67-3"></span>**[SWS\_EthSwt\_91008]** d

*Service ID [hex]* 0x27

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

[portApi](#page-111-0) .c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

c*[\(SRS\\_Eth\\_00125\)](#page-15-2)*

68 of 149

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

[agementSupportApi](#page-111-0) .c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

*Syntax* Std\_ReturnType EthSwt\_SetMgmtInfo **(** uint8 CtrlIdx,

<span id="page-67-4"></span>Eth\_BufIdxType BufIdx,

const EthSwt\_MgmtInfoType**\*** MgmtInfoPtr

CtrlIdx Ethernet Controller index BufIdx Ethernet Rx Buffer index

*Return value* Std\_ReturnType E\_OK: Management infos successfully set

<span id="page-67-5"></span>MgmtInfoPtr Pointer to the management information

management information to achieve transmission only on specific ports.

*Description* Extends the Ethernet frame prepared previously by EthSwt\_EthTxPrepareFrame() with the

<span id="page-67-2"></span>**[SWS\_EthSwt\_00264]** dThe function [EthSwt\\_SetMgmtInfo](#page-67-4) shall be pre compile time configurable ON/OFF by the configuration parameter: [EthSwtManagementSup-](#page-111-0)

— AUTOSAR CONFIDENTIAL —

E\_NOT\_OK: Setting of management infos failed

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-68-0"></span>**8.3.30 EthSwt\_EthTxProcessFrame**

*Service Name* EthSwt\_EthTxProcessFrame

**)**

*Syntax* Std\_ReturnType EthSwt\_EthTxProcessFrame **(** uint8 CtrlIdx,

*Parameters (in)* CtrlIdx Ethernet Controller index

<span id="page-68-5"></span>Eth\_BufIdxType BufIdx, uint8**\*\*** DataPtr, uint16**\*** LengthPtr

*Return value* Std\_ReturnType E\_OK: Frame successfully processed

*Description* Function inserts management information into the Ethernet frame.

*Syntax* Std\_ReturnType EthSwt\_EthTxFinishedIndication **(**

uint8 CtrlIdx, Eth\_BufIdxType BufIdx

BufIdx Ethernet Rx Buffer index

frame

frame

<span id="page-68-2"></span>**[SWS\_EthSwt\_00268]** dThe function [EthSwt\\_EthTxProcessFrame](#page-68-5) shall be pre compile time configurable ON/OFF by the configuration parameter: [EthSwtManage-](#page-111-0)

<span id="page-68-6"></span>5

— AUTOSAR CONFIDENTIAL —

LengthPtr IN: Pointer to the length of the received frame

information length

DataPtr IN: Pointer to the position of the EtherType of a common Ethernet

E\_NOT\_OK: Frame processing failed

OUT: Pointer to the position of the EtherType in the management

OUT: Pointer to the length decreased by the management

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-68-3"></span>**[SWS\_EthSwt\_91009]** d

*Service ID [hex]* 0x28

*Parameters (out)* None

c*[\(SRS\\_Eth\\_00125\)](#page-15-2)*

<span id="page-68-4"></span>**[SWS\_EthSwt\_91010]** d

*Service ID [hex]* 0x29

69 of 149

*Sync/Async* Synchronous

*Available via* EthSwt\_Eth.h

[mentSupportApi](#page-111-0) .c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-68-1"></span>**8.3.31 EthSwt\_EthTxFinishedIndication**

*Service Name* EthSwt\_EthTxFinishedIndication

**)**

*Parameters (inout)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

4

<span id="page-69-1"></span>**[SWS\_EthSwt\_00273]** dThe function [EthSwt\\_EthTxFinishedIndication](#page-68-6) shall be pre compile time configurable ON/OFF by the configuration parameter: [EthSwt-](#page-111-0)

E\_NOT\_OK: Frame processing failed

BufIdx Ethernet Rx Buffer index

*Reentrancy* Non Reentrant

*Available via* EthSwt\_Eth.h

*Parameters (inout)* None *Parameters (out)* None

c*[\(SRS\\_Eth\\_00125\)](#page-15-2)*

<span id="page-69-3"></span>**[SWS\_EthSwt\_91028]** d

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

<span id="page-69-2"></span>c*[\(SRS\\_Eth\\_00125\)](#page-15-2)*

70 of 149

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (in)* CtrlIdx Ethernet Controller index

[ManagementSupportApi](#page-111-0) .c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-69-0"></span>**8.3.32 EthSwt\_PortEnableTimeStamp**

*Service Name* EthSwt\_PortEnableTimeStamp

**)**

*Syntax* Std\_ReturnType EthSwt\_PortEnableTimeStamp **(** uint8 CtrlIdx,

<span id="page-69-4"></span>Eth\_BufIdxType BufIdx,

EthSwt\_MgmtInfoType**\*** MgmtInfoPtr

CtrlIdx Ethernet Controller index BufIdx Ethernet Rx Buffer index

*Return value* Std\_ReturnType E\_OK: Time stamping on egress successfully enabled

*Description* Activates egress time stamping on a dedicated message object on a dedicated port of a Switch

the message type is always "time stamped" by network design.

— AUTOSAR CONFIDENTIAL —

MgmtInfoPtr Management information including SwitchIdx and SwitchPortIdx

if EthSwtPortTimeStampSupport is set to TRUE for this port. The selective activation of dedicated message objects for time stamping reduces the number of notification calls only to the required calls. Some HW does store once the egress time stamp marker and some HW needs it always before transmission. There will be no disabled functionality, due to the fact, that

E\_NOT\_OK: Enabling of time stamping on egress has been failed

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*Return value* Std\_ReturnType E\_OK: Frame successfully processed

*Description* Indication for a finished transmit process for a specific Ethernet frame.

**[SWS\_EthSwt\_00379]** dThe function [EthSwt\\_PortEnableTimeStamp](#page-69-4) shall be pre compile time configurable ON/OFF by the configuration parameter: [EthSwtGlobal-](#page-109-1)

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

*Parameters (out)* Result Result of verification, TRUE: configureation verified ok, FALSE:

*Description* Verifies the Switch Configuration depending on the HW-Architecture, HW-capability and the

<span id="page-70-2"></span>**[SWS\_EthSwt\_00287]** dThe function [EthSwt\\_VerifyConfig](#page-70-5) shall be compile time configurable On/Off by the configuration parameter: [EthSwtVerifyConfigApi](#page-117-0).c

<span id="page-70-6"></span>5

— AUTOSAR CONFIDENTIAL —

*Return value* Std\_ReturnType E\_OK: Configuration verificaton succeeded,

intended accuracy of this verification.

configuraton values found corrupted

E\_NOT\_OK: Configuration verification not succeeded.

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

[TimeSupportApi](#page-109-1) .c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-70-0"></span>**8.3.33 EthSwt\_VerifyConfig**

*Service Name* EthSwt\_VerifyConfig

<span id="page-70-5"></span>**)**

*Syntax* Std\_ReturnType EthSwt\_VerifyConfig **(** uint8 SwitchIdx, boolean**\*** Result

<span id="page-70-3"></span>**[SWS\_EthSwt\_91012]** d

*Service ID [hex]* 0x31

*Parameters (inout)* None

*Available via* EthSwt.h

<span id="page-70-1"></span>**8.3.34 EthSwt\_SetForwardingMode**

*Service Name* EthSwt\_SetForwardingMode

**)**

*Syntax* Std\_ReturnType EthSwt\_SetForwardingMode **(** uint8 SwitchIdx, boolean mode

c*[\(SRS\\_ETH\\_00126\)](#page-14-2)*

*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-70-4"></span>**[SWS\_EthSwt\_91013]** d

*Service ID [hex]* 0x32

71 of 149

*Sync/Async* Synchronous

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

E\_NOT\_OK: stopping of frame forwarding not succeeded.

E\_NOT\_OK: signal quality could not be read (i.e. no Ethernet transceiver is available for this Ethernet switch port)

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

4

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

*Description* Configures switch to start or stop forwarding for all ports. This API call may be used during

<span id="page-71-1"></span>**[SWS\_EthSwt\_00291]** dThe function [EthSwt\\_SetForwardingMode](#page-70-6) shall be compile time configurable On/Off by the configuration parameter: [EthSwtSetForward-](#page-114-3)

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

*Parameters (out)* SignalQualityPtr Pointer to the memory where the signal quality shall be stored.

*Description* The function retrieves the signal quality of the link of the indexed Ethernet switch port. If no

transceiver is referenced the signal quality shall be set to 0xFFFFFFFF.

<span id="page-71-3"></span>**[SWS\_EthSwt\_00293]** dThe function [EthSwt\\_GetPortSignalQuality](#page-71-5) shall obtain the signal quality by calling the function EthTrcv\_GetPhySignalQuality of the referenced Ethernet Transceiver Driver. If the current signal quality is not available, the

— AUTOSAR CONFIDENTIAL —

*Return value* Std\_ReturnType E\_OK: stopping of frame forwarding succeeded,

switch configuration verification.

*Syntax* Std\_ReturnType EthSwt\_GetPortSignalQuality **(** uint8 SwitchIdx, uint8 PortIdx,

<span id="page-71-5"></span>uint32**\*** SignalQualityPtr

*Return value* Std\_ReturnType E\_OK: signal quality could be read.

<span id="page-71-2"></span>signal quality shall be set to 0xFFFFFFFF.c*[\(SRS\\_Eth\\_00123\)](#page-15-3)*

mode True Forewarding enabled, False Forwarding disabled

*Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

[ingModeApi](#page-114-3).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-71-0"></span>**8.3.35 EthSwt\_GetPortSignalQuality**

*Service Name* EthSwt\_GetPortSignalQuality

**)**

c*[\(SRS\\_ETH\\_00126\)](#page-14-2)*

<span id="page-71-4"></span>**[SWS\_EthSwt\_91014]** d

*Service ID [hex]* 0x33

*Parameters (inout)* None

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00123\)](#page-15-3)*

72 of 149

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**[SWS\_EthSwt\_00297]** dThe function [EthSwt\\_GetPortSignalQuality](#page-71-5) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGet-](#page-107-1)

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

> OrgUniqueIdPtr Pointer to the memory where the Organizationally Unique Identifier (OUI) shall be stored. ModelNrPtr Pointer to the memory where the Manufacturer's Model Number

RevisionNrPtr Pointer to the memory where the Revision Number shall be

transceiver could be read.

E\_NOT\_OK: organizationally unique identifier of the Ethernet transceiver could not be obtained (i.e. OUI is not available).

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

shall be stored.

stored.

<span id="page-72-2"></span>**[SWS\_EthSwt\_00299]** dThe function [EthSwt\\_GetPortIdentifier](#page-72-4) shall return the value of the organizationally unique identifier (OUI 24 bit) of the indexed Ethernet switch port that is connected to the indexed Ethernet switch. It shall set the 8 most significant bits of the OUI to 0xFFxxxxxx. If the Ethernet switch port references an Ethernet transceiver, the function shall obtain the OUI by calling the function EthTrcv\_Get-PhyIdentifier and set the 8 most significant bits of the OUI to 0x00xxxxxx.c*[\(SRS\\_-](#page-15-3)*

**[SWS\_EthSwt\_00394]** dIf neither the Ethernet switch port nor the Ethernet Transceiver Driver can provide an OUI the function [EthSwt\\_GetPortIdentifier](#page-72-4) shall return

— AUTOSAR CONFIDENTIAL —

*Return value* Std\_ReturnType E\_OK: organizationally unique identifier of the Ethernet

*Description* This function retrieves the OUI (24 bit) of the indexed Ethernet switch port.

[PortSignalQualityApi](#page-107-1).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

*Syntax* Std\_ReturnType EthSwt\_GetPortIdentifier **(** uint8 SwitchIdx, uint8 PortIdx,

> <span id="page-72-4"></span>uint32**\*** OrgUniqueIdPtr, uint8**\*** ModelNrPtr, uint8**\*** RevisionNrPtr

<span id="page-72-0"></span>**8.3.36 EthSwt\_GetPortIdentifier**

*Service Name* EthSwt\_GetPortIdentifier

**)**

<span id="page-72-3"></span>**[SWS\_EthSwt\_91015]** d

*Service ID [hex]* 0x34

*Parameters (inout)* None

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00123\)](#page-15-3)*

*[Eth\\_00123\)](#page-15-3)*

<span id="page-72-1"></span>E\_NOT\_OK.c*()*

73 of 149

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**[SWS\_EthSwt\_00303]** dThe function [EthSwt\\_GetPortIdentifier](#page-72-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetPor-](#page-106-1)

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

Identifier shall be stored.

switch. This function shall provide the OUI of Ethernet switch. The OUI has a size of 24 bit. If a ethernet switch can provide the OUI the 8 most significant bits of the OUI shall be set to 0x00xxxxxx. If a Ethernet switch can not provide the OUI the 8 most significant bits of the OUI

E\_NOT\_OK: organizationally unique identifier of the Ethernet switch could not be read (i.e. no OUI is available for this Ethernet

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*Parameters (out)* OrgUniqueIdPtr Pointer to the memory where the Organizationally Unique

*Return value* Std\_ReturnType E\_OK: organizationally unique identifier of the Ethernet switch

switch) *Description* Obtain the Organizationally Unique Identifier that is given by the IEEE of the indexed Ethernet

<span id="page-73-3"></span>**[SWS\_EthSwt\_00305]** dThe function [EthSwt\\_GetSwitchIdentifier](#page-73-6) shall return the value of the organizationally unique identifier of the indexed Ethernet switch.c

**[SWS\_EthSwt\_00308]** dThe function [EthSwt\\_GetSwitchIdentifier](#page-73-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwt-](#page-108-3)

— AUTOSAR CONFIDENTIAL —

could be read.

[tIdentifierApi](#page-106-1).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-73-0"></span>**8.3.37 EthSwt\_GetSwitchIdentifier**

*Service Name* EthSwt\_GetSwitchIdentifier

<span id="page-73-6"></span>**)**

*Syntax* Std\_ReturnType EthSwt\_GetSwitchIdentifier **(** uint8 SwitchIdx, uint32**\*** OrgUniqueIdPtr

shall be set to 0xFFxxxxxx.

[GetSwitchIdentifierApi](#page-108-3).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-73-1"></span>**8.3.38 EthSwt\_WritePortMirrorConfiguration**

<span id="page-73-4"></span>**[SWS\_EthSwt\_91016]** d

*Service ID [hex]* 0x35

*Parameters (inout)* None

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00123\)](#page-15-3)*

<span id="page-73-2"></span>*[\(SRS\\_Eth\\_00123\)](#page-15-3)*

<span id="page-73-5"></span>**[SWS\_EthSwt\_91018]** d

74 of 149

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-74-4"></span><span id="page-74-3"></span>Driver, where the Ethernet switch port is located, that has to be

Pointer of the port configuration, which shall be stored in a

E\_NOT\_OK: the port mirror configuration for the indexed Ethernet switch port was not written. (i.e. indexed ethernet switch

ETHSWT\_PORT\_MIRRORING\_CONFIGURATION\_NOT\_ SUPPORTED: port mirroring configuration is not supported by Ethernet switch driver or by the Ethernet switch hardware

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

shadow buffer in the Ethernet switch driver

*Service Name* EthSwt\_WritePortMirrorConfiguration

**)**

Ptr

*Service ID [hex]* 0x36

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00123\)](#page-15-3)*

hardware, e.g.:

net switch driver

c*[\(SRS\\_Eth\\_00123\)](#page-15-3)*

75 of 149

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_WritePortMirrorConfiguration **(** uint8 MirroredSwitchIdx,

PortMirrorConfiguration

given MirroredSwitchIdx.

tion within the Ethernet switch driver.c*[\(SRS\\_Eth\\_00123\)](#page-15-3)*

traffic of the same port is not supported

[SwtWritePortMirrorConfigurationApi](#page-118-1).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

const EthSwt\_PortMirrorCfgType**\*** PortMirrorConfigurationPtr

MirroredSwitchIdx Index of the switch within the context of the Ethernet Switch

switch port was written.

is not available)

mirrored

*Return value* Std\_ReturnType E\_OK: the port mirror configuration for the indexed Ethernet

*Description* Store the given port mirror configuration in a shadow buffer in the Ethernet switch driver for the

<span id="page-74-1"></span>**[SWS\_EthSwt\_00309]** dThe function [EthSwt\\_WritePortMirrorConfiguration](#page-74-3) shall store the port mirror configuration of the given [MirroredSwitchIdx](#page-74-4) in a shadow buffer. The [MirroredSwitchIdx](#page-74-4) shall be used to identify the port mirror configura-

<span id="page-74-0"></span>**[SWS\_EthSwt\_00312]** dThe function [EthSwt\\_WritePortMirrorConfiguration](#page-74-3) shall be pre compile time configurable On/Off by the configuration parameter: [Eth-](#page-118-1)

<span id="page-74-2"></span>**[SWS\_EthSwt\_00424]** dThe function shall return with ETH-SWT\_PORT\_MIRRORING\_CONFIGURATION\_NOT\_SUPPORTED, if the port mirroring configuration is not supported by the Ethernet switch driver or by the Ethernet switch

• the configured mirrored traffic direction (see [\[SWS\\_EthSwt\\_91017\]](#page-39-2) "TrafficDirectionIngressBitMask" and "TrafficDirectionEgressBitMask") for ingress and egress

• mirrored ports and capture ports, respectively, are not available within the Ether-

— AUTOSAR CONFIDENTIAL —

<span id="page-75-6"></span>Switch Driver, where the Ethernet switch ports are located, that

Pointer to the memory where the port configuration shall be

E\_NOT\_OK: the port mirror configuration for the indexed Ethernet switch was not red successfully. (i.e. indexed Ethernet

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-75-0"></span>**8.3.39 EthSwt\_ReadPortMirrorConfiguration**

*Service Name* EthSwt\_ReadPortMirrorConfiguration

**)**

*Syntax* Std\_ReturnType EthSwt\_ReadPortMirrorConfiguration **(** uint8 MirroredSwitchIdx,

*Description* Obtain the port mirror configuration of the given Ethernet switch.

[SwtReadPortMirrorConfigurationApi](#page-113-0).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

*Syntax* Std\_ReturnType EthSwt\_DeletePortMirrorConfiguration **(** uint8 MirroredSwitchIdx

<span id="page-75-1"></span>**8.3.40 EthSwt\_DeletePortMirrorConfiguration**

*Service Name* EthSwt\_DeletePortMirrorConfiguration

**)**

EthSwt\_PortMirrorCfgType**\*** PortMirrorConfigurationPtr

have to be mirrored

switch is not available)

switch port was red successfully.

*Parameters (in)* MirroredSwitchIdx Index of the Ethernet switch within the context of the Ethernet

stored. *Return value* Std\_ReturnType E\_OK: the port mirror configuration for the indexed Ethernet

<span id="page-75-3"></span>**[SWS\_EthSwt\_00313]** dThe function [EthSwt\\_ReadPortMirrorConfiguration](#page-75-6) shall return the port mirror configuration identified by the given MirroredSwitchIdx. If no port mirror configuration is found for the MirroredSwitchIdx, the function shall return

<span id="page-75-2"></span>**[SWS\_EthSwt\_00317]** dThe function [EthSwt\\_ReadPortMirrorConfiguration](#page-75-6) shall be pre compile time configurable On/Off by the configuration parameter: [Eth-](#page-113-0)

<span id="page-75-5"></span>5

— AUTOSAR CONFIDENTIAL —

<span id="page-75-4"></span>**[SWS\_EthSwt\_91019]** d

*Service ID [hex]* 0x37

*Parameters (inout)* None

*Available via* EthSwt.h

E\_NOT\_OK.c*[\(SRS\\_Eth\\_00123\)](#page-15-3)*

**[SWS\_EthSwt\_91034]** d

*Service ID [hex]* 0

76 of 149

*Sync/Async* Synchronous

c*[\(SRS\\_Eth\\_00123\)](#page-15-3)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Parameters (out)* PortMirrorConfiguration Ptr

E\_NOT\_OK: Port mirror configuration was not deleted successfully. (e.g. the port mirroring is enabled)

configuration was found for the given MirroredSwitchIdx, the return value shall be E\_OK.

4

*Parameters (in)* MirroredSwitchIdx Index of the switch within the context of the Ethernet Switch Driver.

*Return value* Std\_ReturnType E\_OK: Port mirror configuration was deleted successfully

*Description* Delete the stored port mirror configuration of the given MirroredSwitchIdx. If no port mirror

<span id="page-76-2"></span>**[SWS\_EthSwt\_00425]** dThe function [EthSwt\\_DeletePortMirrorConfigura](#page-75-5)[tion](#page-75-5) shall mark the stored port mirror configuration in the shadow buffer of the given

<span id="page-76-3"></span>**[SWS\_EthSwt\_00426]** dIf a port mirroring for the given MirroredSwitchIdx is enabled, the request to delete the configuration shall be rejected by returning E\_NOT\_OK. Only those port configurations are allowed to be deleted, where the port mirroring of the

<span id="page-76-1"></span>**[SWS\_EthSwt\_00427]** dThe function [EthSwt\\_DeletePortMirrorConfigura](#page-75-5)[tion](#page-75-5) shall be pre compile time configurable On/Off by the configuration parameter:

<span id="page-76-5"></span>EthSwt\_PortMirrorStateType**\*** PortMirrorStatePtr

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

5

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

[EthSwtDeletePortMirrorConfigurationApi](#page-102-1).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

MirroredSwitchIdx as "to be deleted".c*[\(SRS\\_Eth\\_00123\)](#page-15-3)*

given MirroredSwitchIdx is disabled.c*[\(SRS\\_Eth\\_00123\)](#page-15-3)*

*Syntax* Std\_ReturnType EthSwt\_GetPortMirrorState **(** uint8 SwitchIdx, uint8 PortIdx,

<span id="page-76-0"></span>**8.3.41 EthSwt\_GetPortMirrorState**

*Service Name* EthSwt\_GetPortMirrorState

**)**

<span id="page-76-4"></span>**[SWS\_EthSwt\_91021]** d

*Service ID [hex]* 0x38

*Parameters (inout)* None

77 of 149

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Reentrancy* Reentrant for different MirroredSwitchIdx. Non reentrant for the same SwitchIdx.

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

c*()*

PORT\_MIRRORING\_ENABLED or PORT\_MIRRORING\_ DISABLED)of the given Ethernet switch port shall be stored.

E\_NOT\_OK: the port mirror configuration for the indexed Ethernet switch returned not successfully. (i.e. indexed ethernet

4 *Parameters (out)* PortMirrorStatePtr Pointer to the memory where the port mirroring state (either

*Return value* Std\_ReturnType E\_OK: the port mirroring state for the indexed Ethernet switch

<span id="page-77-2"></span>**[SWS\_EthSwt\_00318]** dThe function [EthSwt\\_GetPortMirrorState](#page-76-5) shall return

<span id="page-77-1"></span>**[SWS\_EthSwt\_00322]** dThe function [EthSwt\\_GetPortMirrorState](#page-76-5) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetPort-](#page-107-2)

EthSwt\_PortMirrorStateType PortMirrorState

*Return value* Std\_ReturnType E\_OK: the requested port mirroring state for the indexed Ethernet

— AUTOSAR CONFIDENTIAL —

*Description* Request to set the given port mirroring state of the port mirror configuration for the given

MirroredSwitchIdx Index of the Ethernet switch within the context of the Ethernet

switch port was set successfully.

PortMirrorState Contain the requested port mirroring state either PORT\_

Switch Driver, where the port mirroring configuration is located

MIRRORING\_ENABLED or PORT\_MIRRORING\_DISABLED

E\_NOT\_OK: the requested port mirroring state for the indexed Ethernet switch was not set successfully. (i.e. indexed Ethernet switch is not available, no port mirrior configuration is available)

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

that has to be enabled and disabled, repectively.

*Description* Obtain the current status of the port mirroring for the indexed Ethernet switch port

the port mirroring state of the indexed ethernet switch port.c*[\(SRS\\_Eth\\_00123\)](#page-15-3)*

*Available via* EthSwt.h

[MirrorStateApi](#page-107-2).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-77-0"></span>**8.3.42 EthSwt\_SetPortMirrorState**

*Service Name* EthSwt\_SetPortMirrorState

**)**

*Syntax* Std\_ReturnType EthSwt\_SetPortMirrorState **(**

Ethernet switch.

<span id="page-77-5"></span>uint8 MirroredSwitchIdx,

<span id="page-77-4"></span>**[SWS\_EthSwt\_91022]** d

*Service ID [hex]* 0x39

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

<span id="page-77-3"></span>c*[\(SRS\\_Eth\\_00123\)](#page-15-3)*

78 of 149

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(SRS\\_Eth\\_00123\)](#page-15-3)*

port returned successfully.

switch port is not available)

**[SWS\_EthSwt\_00323]** dThe function [EthSwt\\_SetPortMirrorState](#page-77-5) shall request the given port mirroring state for the port mirroring configuration of the indexed Ethernet switch, and store the requested port mirror state in a shadow buffer.c*[\(SRS\\_Eth\\_00123\)](#page-15-3)*

<span id="page-78-2"></span>**[SWS\_EthSwt\_00327]** dThe function [EthSwt\\_SetPortMirrorState](#page-77-5) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtSetPort-](#page-115-0)

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

E\_NOT\_OK: the port test mode for the indexed Ethernet switch was not set successfully. (i.e. indexed Ethernet switch port is not

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

PortIdx Index of the port at the addressed switch

was set successfully.

Mode Test mode to be activated

*Return value* Std\_ReturnType E\_OK: the port test mode for the indexed Ethernet switch port

available)

<span id="page-78-4"></span>**[SWS\_EthSwt\_00328]** dThe function [EthSwt\\_SetPortTestMode](#page-78-7) shall forward the call with the given test mode by calling the function EthTrcv\_SetPhyTestMode of

<span id="page-78-3"></span>**[SWS\_EthSwt\_00332]** dThe function [EthSwt\\_SetPortTestMode](#page-78-7) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtSetPortTest-](#page-115-1)

— AUTOSAR CONFIDENTIAL —

[MirrorStateApi](#page-115-0).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-78-0"></span>**8.3.43 EthSwt\_SetPortTestMode**

*Service Name* EthSwt\_SetPortTestMode

**)**

*Syntax* Std\_ReturnType EthSwt\_SetPortTestMode **(** uint8 SwitchIdx, uint8 PortIdx,

<span id="page-78-7"></span>EthTrcv\_PhyTestModeType Mode

*Description* Activates a given test mode of the indexed Ethernet switch port.

the referenced Ethernet Transceiver Driver.c*[\(SRS\\_Eth\\_00123\)](#page-15-3)*

<span id="page-78-6"></span>**[SWS\_EthSwt\_91029]** d

*Service ID [hex]* 0x3a

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

[ModeApi](#page-115-1).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-78-5"></span>**[SWS\_EthSwt\_91023]** d

79 of 149

<span id="page-78-1"></span>**8.3.44 EthSwt\_SetPortLoopbackMode**

c*[\(SRS\\_Eth\\_00123\)](#page-15-3)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthSwt\_SetPortLoopbackMode

**)**

*Service ID [hex]* 0x3b

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

[LoopbackModeApi](#page-115-2).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-79-0"></span>**8.3.45 EthSwt\_SetPortTxMode**

*Service Name* EthSwt\_SetPortTxMode

**)**

*Syntax* Std\_ReturnType EthSwt\_SetPortTxMode **(** uint8 SwitchIdx, uint8 PortIdx,

<span id="page-79-5"></span>EthTrcv\_PhyTxModeType Mode

<span id="page-79-3"></span>**[SWS\_EthSwt\_91024]** d

*Service ID [hex]* 0x3c

80 of 149

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(SRS\\_Eth\\_00123\)](#page-15-3)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_SetPortLoopbackMode **(** uint8 SwitchIdx, uint8 PortIdx,

<span id="page-79-4"></span>EthTrcv\_PhyLoopbackModeType Mode

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

Ethernet switch port was activated successfully.

indexed Ethernet switch port is not available)

E\_NOT\_OK: the port mirroring loop-back back mode for the indexed Ethernet switch port was not activated successfully. (i.e.

PortIdx Index of the port at the addressed switch

Mode Loop-back mode to be activated

*Return value* Std\_ReturnType E\_OK: the port mirroring loop-back back mode for the indexed

<span id="page-79-2"></span>**[SWS\_EthSwt\_00334]** dThe function [EthSwt\\_SetPortLoopbackMode](#page-79-4) shall forward the call with the given loop-back mode by calling the function EthTrcv\_SetPhyLoop-

<span id="page-79-1"></span>**[SWS\_EthSwt\_00338]** dThe function [EthSwt\\_SetPortLoopbackMode](#page-79-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtSetPort-](#page-115-2)

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver 5

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

backMode of the referenced Ethernet Transceiver Driver.c*[\(SRS\\_Eth\\_00123\)](#page-15-3)*

*Description* Activates a given test loop-back mode of the indexed Ethernet switch port.

E\_NOT\_OK: the port Tx mode for the indexed Ethernet switch port was not activated successfully. (i.e. indexed Ethernet switch

4 PortIdx Index of the port at the addressed switch Mode Transmission mode to be activated

*Return value* Std\_ReturnType E\_OK: the port Tx mode for the indexed Ethernet switch port was

<span id="page-80-2"></span>**[SWS\_EthSwt\_00340]** dThe function [EthSwt\\_SetPortTxMode](#page-79-5) shall forward the call with the given transmission mode by calling the function EthTrcv\_SetPhyTxMode of

**[SWS\_EthSwt\_00344]** dThe function [EthSwt\\_SetPortTxMode](#page-79-5) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtSetPortTxMod-](#page-116-2)

*Reentrancy* Reentrant for different SwitchIdx and PortIdx. Non reentrant for the same SwitchIdx and Port

<span id="page-80-3"></span>Driver.

*Return value* Std\_ReturnType E\_OK: The trigger to run the cable diagnostic has been accepted

5

— AUTOSAR CONFIDENTIAL —

accepted *Description* Trigger the cable diagnostics of the given Ethernet Switch port (PortIdx) by calling EthTrcv\_Run CableDiagnostic of the referenced Ethernet transceiver.

PortIdx Index of the port at the addressed switch.

SwitchIdxIdx Index of the switch within the context of the Ethernet Switch

E\_NOT\_OK: The trigger to run the cable diagnostic has not been

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*Description* Activates a given transmission mode of the indexed Ethernet switch port.

<span id="page-80-1"></span>the referenced Ethernet Transceiver Driver.c*[\(SRS\\_Eth\\_00123\)](#page-15-3)*

*Syntax* Std\_ReturnType EthSwt\_RunPortCableDiagnostic **(** uint8 SwitchIdxIdx, uint8 PortIdx

activated successfully.

port is not available)

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

[eApi](#page-116-2).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

**[SWS\_EthSwt\_91011]** d

*Service ID [hex]* 0x45

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

81 of 149

*Sync/Async* Asynchronous

<span id="page-80-0"></span>**8.3.46 EthSwt\_RunPortCableDiagnostic**

*Service Name* EthSwt\_RunPortCableDiagnostic

**)**

Idx.

c*[\(SRS\\_Eth\\_00123\)](#page-15-3)*

4

<span id="page-81-5"></span>**[SWS\_EthSwt\_00429]** dThe function [EthSwt\\_RunPortCableDiagnostic](#page-80-3) shall forward the call by calling EthTrcv\_RunCableDiagnostic of the referenced Ethernet

*Available via* EthSwt.h

<span id="page-81-0"></span>**8.3.47 EthSwt\_GetPortCableDiagnosticsResult**

*Service Name* EthSwt\_GetPortCableDiagnosticsResult

**)**

*Syntax* Std\_ReturnType EthSwt\_GetPortCableDiagnosticsResult **(**

EthTrcv\_CableDiagResultType**\*** ResultPtr

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

*Parameters (out)* ResultPtr Pointer to the location where the cable diagnostics result shall be stored *Return value* Std\_ReturnType E\_OK:the port cable diagnostic result for the indexed Ethernet

*Description* Retrieves the cable diagnostics result of the indexed Ethernet switch port respectively the

<span id="page-81-2"></span>**[SWS\_EthSwt\_00346]** dThe function [EthSwt\\_GetPortCableDiagnosticsRe](#page-81-4)[sult](#page-81-4) shall obtain the cable diagnostics result by calling the function EthTrcv\_Get-CableDiagnosticsResult of the referenced Ethernet Transceiver Driver.c*[\(SRS\\_-](#page-15-3)*

**[SWS\_EthSwt\_00350]** dThe function [EthSwt\\_GetPortCableDiagnosticsRe](#page-81-4)[sult](#page-81-4) shall be pre compile time configurable On/Off by the configuration parameter:

— AUTOSAR CONFIDENTIAL —

[EthSwtGetPortCableDiagnosticsResultApi](#page-106-2).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

referenced Ethernet Transceiver Driver.

switch port was obtained successfully.

Ethernet switch port is not available)

E\_NOT\_OK: the port cable diagnostic result for the indexed Ethernet switch port was not obtained successfully. (i.e. indexed

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-81-4"></span>uint8 SwitchIdx, uint8 PortIdx,

Transceiver Driver.c*()*

<span id="page-81-3"></span>**[SWS\_EthSwt\_91025]** d

*Service ID [hex]* 0x3f

*Parameters (inout)* None

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00123\)](#page-15-3)*

<span id="page-81-1"></span>*[Eth\\_00123\)](#page-15-3)*

82 of 149

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*()*

SwitchIdx Index of the Ethernet switch within the context of the Ethernet

Offset Offset of the Ethernet switch memory from where the reading

indexed Ethernet switch is not available)

E\_NOT\_OK: the data read was not triggered successfully (i.e.

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

Switch Driver

Length Length of data in bytes that shall be copied

starts

<span id="page-82-2"></span>**[SWS\_EthSwt\_00403]** dThe function [EthSwt\\_GetCfgDataRaw](#page-82-5) shall only be avail-

**[SWS\_EthSwt\_00404]** dWhen calling the function [EthSwt\\_GetCfgDataRaw](#page-82-5), the function shall check the access to the Ethernet switch driver. If the check fails, the function shall raise the extended production error [ETHSWT\\_E\\_ACCESS](#page-35-7) and return E\_NOT\_OK, otherwise pass the extended production error [ETHSWT\\_E\\_ACCESS](#page-35-7) and re-

<span id="page-82-6"></span>5

— AUTOSAR CONFIDENTIAL —

*Parameters (out)* BufferPtr Pointer to the location where the data shall be copied *Return value* Std\_ReturnType E\_OK: the data read was triggered successfully

*Description* Retrieves the data in memory of the indexed Ethernet switch in variable length

able if parameter EthSwtGetCfgRaw is set to TRUE.c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

<span id="page-82-0"></span>**8.3.48 EthSwt\_GetCfgDataRaw**

*Service Name* EthSwt\_GetCfgDataRaw

<span id="page-82-5"></span>**)**

*Syntax* Std\_ReturnType EthSwt\_GetCfgDataRaw **(** uint8 SwitchIdx, uint32 Offset, uint16 Length, uint8**\*** BufferPtr

<span id="page-82-3"></span>**[SWS\_EthSwt\_91030]** d

*Service ID [hex]* 0x41

*Parameters (inout)* None

*Available via* EthSwt.h

<span id="page-82-1"></span>**8.3.49 EthSwt\_GetCfgDataInfo**

*Service Name* EthSwt\_GetCfgDataInfo

<span id="page-82-4"></span>**[SWS\_EthSwt\_91031]** d

c*[\(SRS\\_Eth\\_00123\)](#page-15-3)*

turn E\_OK.c*()*

83 of 149

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

4

*Parameters (in)* SwitchIdx Index of the Ethernet switch within the context of the Ethernet

*Description* Retrieves the total size of data and the memory start address of the indexed Ethernet Switch.

<span id="page-83-1"></span>**[SWS\_EthSwt\_00405]** dThe function [EthSwt\\_GetCfgDataInfo](#page-82-6) shall only be avail-

**[SWS\_EthSwt\_00406]** dWhen calling the function [EthSwt\\_GetCfgDataInfo](#page-82-6), the function shall check the access to the Ethernet switch driver. If the check fails, the function shall raise the extended production error [ETHSWT\\_E\\_ACCESS](#page-35-7) and return E\_NOT\_OK, otherwise pass the extended production error [ETHSWT\\_E\\_ACCESS](#page-35-7) and re-

*Return value* Std\_ReturnType E\_OK: the data was obtained successfully

able if parameter EthSwtGetCfgRaw is set to TRUE.c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

Switch Driver

data shall be copied

DataAdressPtr Pointer to the location where the start address of the

DataSizePtr Pointer to the location where the total size of the configuration

Ethernet switch is not available)

configuration registers shall be copied

E\_NOT\_OK: the data was not obtained successfully. (i.e. indexed

*Syntax* Std\_ReturnType EthSwt\_GetCfgDataInfo **(** uint8 SwitchIdx, uint32**\*** DataSizePtr, uint32**\*** DataAdressPtr

**)**

*Service ID [hex]* 0x42

*Parameters (inout)* None

*Available via* EthSwt.h

<span id="page-83-0"></span>**8.3.50 EthSwt\_PortLinkStateRequest**

*Service Name* EthSwt\_PortLinkStateRequest

**)**

Idx.

*Syntax* Std\_ReturnType EthSwt\_PortLinkStateRequest **(** uint8 SwitchIdx, uint8 PortIdx,

<span id="page-83-2"></span>EthTrcv\_LinkStateType PortLinkState

*Reentrancy* Reentrant for different SwitchIdx and PortIdx. Non reentrant for the same SwitchIdx and Port

5

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

c*[\(SRS\\_Eth\\_00123\)](#page-15-3)*

turn E\_OK.c*()*

**[SWS\_EthSwt\_91123]** d

*Service ID [hex]* 0x49

84 of 149

*Sync/Async* Asynchronous

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

state ETHSWT\_STATE\_PORTINIT\_COMPLETED or ETHSWT\_

E\_NOT\_OK: Request has not been accepted. (e.g. the indexed

Ethernet switch port does not reference an EthTrcv)

4

Driver. PortIdx Index of the port at the addressed switch.

*Return value* Std\_ReturnType E\_OK: Request has been accepted and if the function call is in

*Description* Request a link state by calling EthTrcv\_TransceiverLinkStateRequest with the TrcvIdx of the

**[SWS\_EthSwt\_00415]** dThe function [EthSwt\\_PortLinkStateRequest](#page-83-2) shall request the given link state for the indexed Ethernet switch port of the switch by calling the EthTrcv\_TransceiverLinkStateRequest with the given EthTrcv\_- LinkStateType. If the EthSwtPort does not reference an EthTrcv, then the function

STATE\_ACTIVE

Ethernet transceiver which is referenced by the Ethernet Switch port (PortIdx).

*Parameters (in)*

c*()*

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

shall return E\_NOT\_OK.c*()*

**[SWS\_EthSwt\_91050]** d

*Service ID [hex]* 0x48

*Parameters (inout)* None

*Parameters (out)* SwitchPortEgressFifo

*Parameters (in)*

85 of 149

*Sync/Async* Synchronous

<span id="page-84-0"></span>**8.3.51 EthSwt\_GetMaxFIFOBufferFillLevel**

*Service Name* EthSwt\_GetMaxFIFOBufferFillLevel

**)**

Idx.

BufferLevelPtr

*Syntax* Std\_ReturnType EthSwt\_GetMaxFIFOBufferFillLevel **(**

uint8 SwitchPortEgressFifoIdx,

uint32**\*** SwitchPortEgressFifoBufferLevelPtr

*Reentrancy* Reentrant for different SwitchIdx and PortIdx. Non reentrant for the same SwitchIdx and Port

stored 5

— AUTOSAR CONFIDENTIAL —

Switch Driver.

Ethernet switch.

SwitchIdx Index of the Ethernet switch within the context of the Ethernet

SwitchPortEgressFifoIdx Index of the egress FIFO of the addressed Ethernet switch port

Pointer to a memory location, where the maximum amount of allocated FIFO buffer (in bytes) since the last read out shall be

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

SwitchPortIdx Index of the Ethernet switch egress port at the addressed

<span id="page-84-1"></span>uint8 SwitchIdx, uint8 SwitchPortIdx,

SwitchIdx Index of the switch within the context of the Ethernet Switch

PortLinkState The Ethernet link state of a physical Ethernet connection.

E\_NOT\_OK: The maximal FIFO buffer level could not be obtained

E\_NOT\_OK: management object could not be obtained

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

4

*Description* The function retrieves the maximum amount of allocated FIFO buffer of the indexed Ethernet

<span id="page-85-2"></span>**[SWS\_EthSwt\_00430]** dThe function [EthSwt\\_GetMaxFIFOBufferFillLevel](#page-84-1) shall read out the maximum amount of allocated FIFO buffer since the last read out.c

**[SWS\_EthSwt\_00431]** dWhen the maximum amount of allocated FIFO buffer is read out, the value shall be reset to 0x00000000 explicitly, if it is not done by the hardware.c

**[SWS\_EthSwt\_00432]** dThe function [EthSwt\\_GetMaxFIFOBufferFillLevel](#page-84-1) shall be pre compile time configurable On/Off by the configuration parameter: [Eth-](#page-105-3)

[SwtGetMaxFIFOBufferFillLevelApi](#page-105-3).c*[\(SRS\\_BSW\\_00171\)](#page-11-1)*

*Syntax* Std\_ReturnType EthSwt\_GetRxMgmtObject **(** uint8 CtrlIdx,

Eth\_DataType**\*** DataPtr,

*Parameters (in)* CtrlIdx Index of an Ethernet Interface controller

*Parameters (out)* MgmtObjectPtr Pointer to the management object.

*Description* Obtains the MgmtObject of the (in this context) unique DataPtr.

*Return value* Std\_ReturnType E\_OK: success

DataPtr Ethernet data pointer

— AUTOSAR CONFIDENTIAL —

EthSwt\_MgmtObjectType**\*\*** MgmtObjectPtr

set to 0xFFFFFFFF. This API may be called by e.g. a CDD.

switch egress port. If the Ethernet switch hardware does not support Ethernet switch port based maximal FIFO buffer level, the content of SwitchPortEgressFifoBufferLevelPtr shall be

*Return value* Std\_ReturnType E\_OK: success

*Available via* EthSwt.h

<span id="page-85-3"></span>*[\(SRS\\_ETH\\_00119\)](#page-14-5)*

<span id="page-85-1"></span>*[\(SRS\\_ETH\\_00119\)](#page-14-5)*

<span id="page-85-0"></span>**8.3.52 EthSwt\_GetRxMgmtObject**

*Service Name* EthSwt\_GetRxMgmtObject

**)**

**[SWS\_EthSwt\_91038]** d

*Service ID [hex]* 0x47

*Parameters (inout)* None

*Available via* EthSwt.h

c*()*

86 of 149

*Sync/Async* Synchronous *Reentrancy* Reentrant

c*()*

E\_NOT\_OK: management object could not be obtained

<span id="page-86-0"></span>**8.3.53 EthSwt\_GetTxMgmtObject**

*Service Name* EthSwt\_GetTxMgmtObject

**)**

*Syntax* Std\_ReturnType EthSwt\_GetTxMgmtObject **(** uint8 CtrlIdx,

Eth\_BufIdxType BufIdx,

*Parameters (in)* CtrlIdx Index of an Ethernet Interface controller

*Parameters (out)* MgmtObjectPtr Pointer to the management object.

*Description* Obtains the MgmtObject of the (in this context) unique BufIdx.

*Return value* Std\_ReturnType E\_OK: success

<span id="page-86-2"></span>**8.4.1 EthSwtPersistentConfigurationResultCallback**

*Service Name* <EthSwtPersistentConfigurationResultCallback>

**)**

*Syntax* void <EthSwtPersistentConfigurationResultCallback> **(** NvM\_RequestResultType JobResult

*Parameters (in)* JobResult Covers the job result of the previous processed single block job.

<span id="page-86-4"></span>**[SWS\_EthSwt\_00194]** dThe callback function <EthSwtPersistentConfigurationResult-Callback> shall be called by the [EthSwt\\_NvmSingleBlockCallback](#page-62-4) to inform the

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*Description* Job end notification of EthSwt\_StoreConfiguration or EthSwt\_ResetConfiguration

EthSwt\_MgmtObjectType**\*\*** MgmtObjectPtr

BufIdx Ethernet Rx Buffer index

**[SWS\_EthSwt\_91039]** d

*Service ID [hex]* 0x44

*Parameters (inout)* None

*Available via* EthSwt.h

<span id="page-86-1"></span>**8.4 Callback notifications**

<span id="page-86-3"></span>**[SWS\_EthSwt\_00193]** d

*Service ID [hex]* 0x1b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

87 of 149

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* EthSwtExternals.h

c*[\(SRS\\_ETH\\_00122,](#page-14-1) [SRS\\_ETH\\_00087\)](#page-13-0)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

caller of [EthSwt\\_StoreConfiguration](#page-59-6) or [EthSwt\\_ResetConfiguration](#page-60-6) about

<span id="page-87-4"></span>**[SWS\_EthSwt\_00115]** dThe [EthSwt\\_MainFunction](#page-87-5) support asynchronous behavior of API calls. This function is directly called by Basic Software Scheduler.c*[\(SRS\\_-](#page-12-9)*

*Description* The background task should be scheduled as often as possible when no other task runs. It may

— AUTOSAR CONFIDENTIAL —

<span id="page-87-6"></span>be used for switch and port initialization in case the EthSwt\_Init function needs too much time.

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

the state of the past calls.c*[\(SRS\\_ETH\\_00122,](#page-14-1) [SRS\\_ETH\\_00087\)](#page-13-0)*

<span id="page-87-0"></span>**8.5 Scheduled functions**

<span id="page-87-1"></span>**8.5.1 EthSwt\_MainFunction**

<span id="page-87-5"></span>*Service Name* EthSwt\_MainFunction

*Syntax* void EthSwt\_MainFunction **(** void **)**

*Description* Service to support asynchronous behavior of API calls

<span id="page-87-3"></span>**[SWS\_EthSwt\_00114]** d

*Service ID [hex]* 0x1c

c*[\(SRS\\_BSW\\_00433\)](#page-12-9)*

*[BSW\\_00433\)](#page-12-9)*

*Available via* EthSwt\_SchM.h

<span id="page-87-2"></span>**8.5.2 EthSwt\_BackgroundTask**

*Service Name* EthSwt\_BackgroundTask

*Syntax* void EthSwt\_BackgroundTask **(** void **)**

<span id="page-87-7"></span>**[SWS\_EthSwt\_91104]** d

*Service ID [hex]* 0x46

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthSwt.h

c*()*

88 of 149

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return

function offered by the receiver

parameters used by the indexed transceiver

<span id="page-88-0"></span>**8.6 Expected interfaces**

<span id="page-88-1"></span>**8.6.1 Mandatory Interfaces**

No mandatory Interfaces defined.

<span id="page-88-2"></span>**8.6.2 Optional Interfaces**

tionality of the module.

89 of 149

**[SWS\_EthSwt\_00098]** d

tionality of the module.

In this chapter all external interfaces required from other modules are listed.

This chapter defines all external interfaces which are required to fulfill the core func-

This chapter defines all external interfaces which are required to fulfill an optional func-

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

Det\_ReportError Det.h Service to report development errors.

Eth\_WriteMii Eth.h Configures a transceiver register or triggers a

EthTrcv\_GetBaudRate EthTrcv.h Obtains the baud rate of the indexed transceiver EthTrcv\_GetDuplexMode EthTrcv.h Obtains the duplex mode of the indexed transceiver

EthTrcv\_GetLinkState EthTrcv.h Obtains the link state of the indexed transceiver EthTrcv\_GetTransceiverMode EthTrcv.h Obtains the state of the indexed transceiver EthTrcv\_SetTransceiverMode EthTrcv.h Enables / disables the indexed transceiver EthTrcv\_StartAutoNegotiation EthTrcv.h Restarts the negotiation of the transmission

NvM\_GetErrorStatus NvM.h Service to read the block dependent error/status

NvM\_ReadBlock NvM.h Service to copy the data of the NV block to its

NvM\_WriteBlock NvM.h Service to copy the data of the RAM block to its

Spi\_Cancel Spi.h Service cancels the specified on-going sequence

5

— AUTOSAR CONFIDENTIAL —

Spi\_AsyncTransmit Spi.h Service to transmit data on the SPI bus.

Eth\_ReadMii Eth.h Reads a transceiver register

value.

information.

transmission.

corresponding RAM block.

corresponding NV block.

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*API Function Header File Description*

from an IB SPI Handler/Driver Channel specified by

for the EB SPI Handler/Driver Channel specified.

Handler/Driver Channel specified by parameter.

for SPI busses handled asynchronously.

4

Spi\_ReadIB Spi.h Service for reading synchronously one or more data

Spi\_SetAsyncMode Spi.h Service to set the asynchronous mechanism mode

Spi\_SetupEB Spi.h Service to setup the buffers and the length of data

Spi\_WriteIB Spi.h Service for writing one or more data to an IB SPI

c*[\(SRS\\_Eth\\_00122,](#page-15-6) [SRS\\_ETH\\_00118,](#page-13-2) [SRS\\_ETH\\_00119,](#page-14-5) [SRS\\_ETH\\_00120,](#page-14-7) [SRS\\_-](#page-13-0)*

<span id="page-89-3"></span>**[SWS\_EthSwt\_00192]** dThe NvM APIs will only be used if the respective block is not

In this chapter all interfaces are listed where the target function could be configured.

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

5

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

The names of these kind of interfaces are not fixed because they are configurable.

Spi\_SyncTransmit Spi.h Service to transmit data on the SPI bus

configured for NvM\_ReadAll and NvM\_WriteAll.c*[\(SRS\\_Eth\\_00122\)](#page-15-6)*

parameter.

*API Function Header File Description*

*[ETH\\_00087,](#page-13-0) [SRS\\_ETH\\_00125,](#page-14-4) [SRS\\_BSW\\_00375\)](#page-0-0)*

<span id="page-89-0"></span>**8.6.3 Configurable interfaces**

<span id="page-89-1"></span>**8.6.3.1 <EthSwtLinkDownCallout>**

*Service Name* <EthSwtLinkDownCallout>

**)**

*Syntax* void <EthSwtLinkDownCallout> **(**

uint8 SwitchIdx, uint8 PortIdx

*Description* Is called, if a link which is configured goes down.

<span id="page-89-2"></span>**[SWS\_EthSwt\_00117]** d

*Service ID [hex]* 0x19

*Parameters (inout)* None *Parameters (out)* None *Return value* None

90 of 149

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

4

<span id="page-90-2"></span>**[SWS\_EthSwt\_00118]** dThe function <EthSwtLinkDownCallout> shall be called if a link, which is configured, goes down (link loss). The function provides the Switch index and the Port index, such that the port which went down can be identified.c*[\(SRS\\_-](#page-14-5)*

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

<span id="page-90-4"></span>**[SWS\_EthSwt\_00204]** dThe function <EthSwtLinkUpCallout> shall be called if a link, which is configured, goes up. The function provides the Switch index and the Port index, such that the port which went up can be identified.c*[\(SRS\\_ETH\\_00119,](#page-14-5)*

**Note:** If the hardware cannot signal a link up with an interrupt, the status of the link

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

has to be determined in polling mode by checking the state of the link.

*Available via* EthSwt\_Externals.h

*[ETH\\_00119,](#page-14-5) [SRS\\_ETH\\_00087\)](#page-13-0)*

<span id="page-90-0"></span>**8.6.3.2 <EthSwtLinkUpCallout>**

*Service Name* <EthSwtLinkUpCallout>

*Syntax* void <EthSwtLinkUpCallout> **(**

*Description* Is called, if a link which is configured goes up

**)**

uint8 SwitchIdx, uint8 PortIdx

<span id="page-90-3"></span>**[SWS\_EthSwt\_00203]** d

*Service ID [hex]* 0x1a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*[SRS\\_ETH\\_00087\)](#page-13-0)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EthSwt\_Externals.h

<span id="page-90-1"></span>**8.6.3.3 <GetCfgDataRawDone>**

<span id="page-90-5"></span>**[SWS\_EthSwt\_91032]** d

91 of 149

c*[\(SRS\\_ETH\\_00119,](#page-14-5) [SRS\\_ETH\\_00087\)](#page-13-0)*

c*[\(SRS\\_ETH\\_00119,](#page-14-5) [SRS\\_ETH\\_00087\)](#page-13-0)*

*Service Name* <GetCfgDataRawDone>

*Service ID [hex]* 0x43

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_Eth\\_00123\)](#page-15-3)*

-

 

92 of 149

 -

 " ""

the EthTrcv for API calls to the EthIf:

 

  !

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* EthSwt\_Externals.h

<span id="page-91-0"></span>**8.7 Service Interfaces**

<span id="page-91-1"></span>**9 Sequence diagrams**

*Syntax* void <GetCfgDataRawDone> **(**

**)**

uint8 SwitchIdx

*Parameters (in)* SwitchIdx Index of the Ethernet switch where the Configuration is read.

*Description* The call of the function EthSwt\_GetCfgDataRaw() triggers a asynchrony read of a certain

The following sequence diagram shows the interaction between the DHCP-Server in

**Figure 9.1**

The following sequence diagram shows the interaction between the EthIf, EthSwt and

— AUTOSAR CONFIDENTIAL —

«module» EthIf

uint8\*\*)

<GetCfgDataRawDone> shall be called]

No direct access is necessary from the application layer.

the TCP/IP-module and the Ethernet Switch Driver:

EthIf\_GetPhysAddr(uint8, uint8\*\*)

DHCP-Server in TCPIP Module

memory section of the Ethernet switch driver. If the read is done, the configured callout function

AUTOSAR CP R19-11

«module» EthSwt

EthSwt\_GetPortMacAddr(Std\_ReturnType, uint8, const uint8\*,

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

EthTrcv\_SetTransceiverMode or EthTrcv\_GetTransceiverMode

> EthTrcv\_GetDuplexMode, EthTrdv\_GetLinkState, EthTrcv\_GetBaudRate, EthTrcv\_StartAutoNegotiation

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

«module» EthSwt

EthSwt\_SetSwitchPortMode or EthSwt\_GetSwitchPortMode

**Figure 9.2**

The following sequence diagram shows the interaction between the EthIf, EthSwt, and

**Figure 9.3**

— AUTOSAR CONFIDENTIAL —

«module» EthSwt

«module» EthIf

 -

 

the EthTrcv for API calls which are initiated by the EthIf:

EthSwt\_GetDuplexMode, EthSwt\_GetLinkState, EthSwt\_GetBaudRate,

EthSwt\_StartSwitchPortAutoNegotiation

«module» EthIf

 

 

 

 

- 

-

-

 

 

93 of 149

 

 - 

-

 -

-  AUTOSAR CP R19-11

«module» EthTrcv

«module» EthTrcv

-

 

«Module» :Eth

EthSwt\_EthTxAdaptBufferLength(uint16\*\*)

<span id="page-93-0"></span>**9.1 Switch Management support**

opt EthSt Tx Switch management info activation [EthSwtSwitchManagementSupport == ON]

> opt EthSwt Tx Switch management info processing [EthSwtSwitchManagementSupport == ON]

opt EthSwt Tx Switch management info processing [EthSwtSwitchManagementSupport == ON]

94 of 149

opt EthSwt Tx Switch management info processing [EthSwtSwitchManagementSupport == ON]

EthSwt\_MainFunction()

TxMgmtObject.Ownership ==

Update Tx Managenment Info

[(TxMgmtObject.Ownership ==

(Management Info Available)]:

TxMgmtObject.Ownership =

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_<UPPER\_LAYER>

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_ETHSWT) &&

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_ETHSWT

«Module» :EthSwt

Eth\_ProvideTxBuffer(BufReq\_ReturnType, uint8, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*, uint16\*\*)

Eth\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType , boolean, uint16, const uint8\*)

EthSwt\_EthTxPrepareFrame(Std\_ReturnType, uint8, Eth\_BufIdxType, uint8\*\*\*, uint16\*\*)

EthSwt\_EthTxFinishedIndication(Std\_ReturnType, uint8, Eth\_BufIdxType)

EthSwt\_SetMgmtInfo(Std\_ReturnType, uint8, Eth\_BufIdxType, const EthSwt\_MgmtInfoType\*)

EthSwt\_EthTxProcessFrame(Std\_ReturnType, uint8, Eth\_BufIdxType, uint8\*\*\*, uint16\*\*)

EthIf\_TxConfirmation(uint8, Eth\_BufIdxType, Std\_ReturnType)

EthSwt\_GetTxMgmtObject(Std\_ReturnType, uint8, Eth\_BufIdxType, EthSwt\_MgmtObjectType\*\*\*)

**Figure 9.4: Switch Management support for transmission**

— AUTOSAR CONFIDENTIAL —

opt EthSwt Tx Switch management info preparation [EthSwtSwitchManagementSupport == ON]

«Module» :EthIf

Eth Rx frame()

«Module» :Eth

«Module» :EthIf

> -

95 of 149

 

opt EthSwt Rx Switch management info processing [EthSwtSwitchManagementSupport == ON]

> EthSwt\_GetRxMgmtObject (Std\_ReturnType, uint8, Eth\_DataType\*, EthSwt\_MgmtObjectType\*\*\*)

EthIf\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*, const Eth\_DataType\*, uint16)

«Module» :EthSwt

opt EthSwt Rx Switch management info processing [EthSwtSwitchManagementSupport == ON]

> opt EthSwt Rx Switch management info processing [EthSwtSwitchManagementSupport == ON]

> > EthSwt\_EthRxFinishedIndication (Std\_ReturnType, uint8, Eth\_BufIdxType)

RxMgmtObject.Ownership ==

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_ETHSWT

IsMgmtFrameOnly = TRUE / FALSE

[IsMgmtFrameOnly == FALSE]:

EthSwt\_EthRxProcessFrame(Std\_ReturnType, uint8, Eth\_BufIdxType, uint8\*\*\*, uint16\*\*, boolean\*\*)

opt EthSwt Rx Switch management info processing [EthIfSwitchManagementSupport == ON]

**Figure 9.5: Management support for reception**

— AUTOSAR CONFIDENTIAL —

Update Rx Managenment Info

[(RxMgmtObject.Ownership ==

(Management Info Available)]:

RxMgmtObject.Ownership =

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_<UPPER\_LAYER>

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_ETHSWT) &&

EthSwt\_MainFunction()

AUTOSAR CP R19-11

EthRxFrame

<span id="page-95-0"></span>**10 Configuration specification**

<span id="page-95-1"></span>**10.1 Containers and configuration parameters**

of the parameters describe [chapter](#page-16-0) [7](#page-16-0) and [chapter](#page-36-0) [8.](#page-36-0)

**Module SWS Item** ECUC\_EthSwt\_00046

**SWS Item** [ECUC\_EthSwt\_00001]

**Container Name** EthSwtConfig **Parent Container** [EthSwt](#page-95-5)

<span id="page-95-5"></span>true

COMPILE

[EthSwtConfig](#page-95-4) 1..\* Configuration of one Ethernet Switch.

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of one Ethernet Switch.

<span id="page-95-4"></span>true

**Module Name** EthSwt

Swt.

<span id="page-95-2"></span>**10.1.1 EthSwt**

**Post-Build Variant**

**Supported Config**

**Included Containers**

<span id="page-95-3"></span>**10.1.2 EthSwtConfig**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

96 of 149

**Support**

**Variants**

[section](#page-148-0) [10.2](#page-148-0) specifies the structure (containers) and the parameters of the module Eth

The following chapters summarize all configuration parameters. The detailed meanings

**[SWS\_EthSwt\_00414]** dThe Ethernet Switch Driver module shall reject configurations

with partition mappings which are not supported by the implementation.c*()*

**Module Description** Configuration of the EthSwt (Ethernet Switch Driver) module.

[EthSwtGeneral](#page-101-1) 1 General configuration of Ethernet Switch Driver module.

VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Name** EthSwtArlTableEntryTimeout [ECUC\_EthSwt\_00127]

**Description** If present, this parameter specifies the timeout in seconds for removing

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** EthSwtClockSynchronizationSupport [ECUC\_EthSwt\_00128]

**Description** This parameter defines, if a Ethernet switch shall enable clock

hardware supports clock synchronization.

— AUTOSAR CONFIDENTIAL —

via uplink port.

entries are not removed automatically.

<span id="page-96-0"></span>unused entries from the ARL table of the Ethernet switch. Otherwise,

<span id="page-96-1"></span>synchronization with another Ethernet switch to which it is connected

If this parameter is set to TRUE the clock synchronization between connected Ethernet switches is activated and the clocks of the Ethernet switches are synchronized. If this parameter is set to FALSE the clock synchronization between connected Ethernet switches is deactivated.

This parameter shall only be set to TRUE if the Ethernet switch

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Parent Container** [EthSwtConfig](#page-95-4)

**Range** [1 .. 65535]

**Scope / Dependency** scope: local

**Parent Container** [EthSwtConfig](#page-95-4)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

97 of 149

**Default Value** false

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

true

**Type** EcucFloatParamDef

false

false

**Multiplicity** 0..1

**Default Value** 300

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Name** EthSwtDropDoubleTagged [ECUC\_EthSwt\_00073]

<span id="page-97-0"></span>frames.

all ports.

be set to FALSE.

**Description** This parameter defines if a switch shall drop double tagged (Q in Q)

If this parameter is set to TRUE double tagged frames are dropped at

This parameter shall only be set to TRUE when Switch-HW supports the filtering of double tagged frames as filtering by SW is NOT possible!

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

If this parameter is set to FALSE, then double tagged frames are forwarded. If double tagging is used as a feature, this parameter must

**Parent Container** [EthSwtConfig](#page-95-4)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtConfig](#page-95-4)

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtConfig](#page-95-4)

**Type** Reference to EcucPartition

true

true

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Multiplicity**

**Value**

98 of 149

**Type** EcucBooleanParamDef

true

**Name** EthSwtIdx [ECUC\_EthSwt\_00004]

false

**Description** Specifies the instance ID of the configured Ethernet Switch.

**Link time** – **Post-build time** –

**Name** EthSwtConfigEcucPartitionRef [ECUC\_EthSwt\_00130]

**Description** Maps the configuration of one single Ethernet switch to zero or one

— AUTOSAR CONFIDENTIAL —

<span id="page-97-1"></span>ECUC partitions. The ECUC partition referenced is a subset of the ECUC partitions where the Ethernet switch driver is mapped to.

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** EthSwtManagementEthCtrlRef [ECUC\_EthSwt\_00110]

**Type** Symbolic name reference to EthCtrlConfig

false

false

**Description** Reference to the Ethernet controller connected to the management

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** Reference to the port where the management CPU is connected to.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** EthSwtManagementPortRef [ECUC\_EthSwt\_00111]

port where the management frames will be transmitted/received.

**Multiplicity**

**Class**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtConfig](#page-95-4)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtConfig](#page-95-4)

**Scope / Dependency** scope: local

**Type** Reference to EthSwtPort

false

false

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

99 of 149

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

0..1 Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-specific error references.

<span id="page-99-1"></span>Ecu to store switch configuration.

shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized

errors are provided in this container and can be extended by

case the module requires non volatile memory in the

**Included Containers**

[EthSwtDemEvent](#page-99-1) [ParameterRefs](#page-99-1)

**Container Name Multiplicity Scope / Dependency**

<span id="page-99-0"></span>**10.1.3 EthSwtDemEventParameterRefs**

**Parent Container** [EthSwtConfig](#page-95-4)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

100 of 149

**Multiplicity**

**Multiplicity**

**SWS Item** [ECUC\_EthSwt\_00016]

**Container Name** EthSwtDemEventParameterRefs

true

**Parent Container** [EthSwtDemEventParameterRefs](#page-99-1)

true

true

[EthSwtNvm](#page-147-1) 0..1 Configuration of one Ethernet Switch Nvm usage in

[EthSwtSpi](#page-144-3) 0..1 Configuration of one Ethernet Switch SPI access (if SPI is used).

**Description** Container for the references to DemEventParameter elements which

**Pre-compile time** X All Variants

**Description** Reference to the DemEventParameter which shall be issued when the

— AUTOSAR CONFIDENTIAL —

error "Ethernet Switch Access Failure" has occurred.

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

vendor-specific error references.

**Link time** – **Post-build time** –

**Name** ETHSWT\_E\_ACCESS [ECUC\_EthSwt\_00006]

**Type** Symbolic name reference to DemEventParameter

[EthSwtPort](#page-120-1) 1..\* Configuration of one Ethernet Switch Port.

**Pre-compile time** X VARIANT-PRE-COMPILE

error "Ethernet switch port and the referenced Ethernet transceiver are

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Name** ETHSWT\_E\_SYNCPORT2PHY [ECUC\_EthSwt\_00125]

**Type** Symbolic name reference to DemEventParameter

**Description** Reference to the DemEventParameter which shall be issued when the

in contradicting modes" has occurred.

**Parent Container** [EthSwtDemEventParameterRefs](#page-99-1)

true

true

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

101 of 149

**Class**

EthSwtEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtDropDoubleTagged: EcucBooleanParamDef defaultValue = false

+reference

+destination

+parameter

+parameter

+parameter

EthCtrlConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

<span id="page-101-1"></span>Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

+destination

+destination

+destination

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

EthSwtArlTableEntryTimeout: EcucFloatParamDef min = 1 max = 65535 defaultValue = 300 lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtClockSynchronizationSupport: EcucBooleanParamDef defaultValue = false

EthSwt: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtGeneral: EcucParamConfContainerDef

EthSwtIdx: EcucIntegerParamDef

symbolicNameValue = true

EthSwtManagementEthCtrlRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true EthSwtManagementPortRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

EthSwtSpi: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtNvm: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtConfigEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+subContainer

+subContainer

+subContainer

+reference

**SWS Item** [ECUC\_EthSwt\_00003]

**Container Name** EthSwtGeneral

**Parent Container** [EthSwt](#page-95-5)

+reference

ETHSWT\_E\_ACCESS: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

ETHSWT\_E\_SYNCPORT2PHY: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

**Figure 10.1: EthSwt**

— AUTOSAR CONFIDENTIAL —

min = 0 max = 255

+reference

+reference

+container

+parameter

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

EthSwtDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

<span id="page-101-0"></span>**10.1.4 EthSwtGeneral**

102 of 149

**Description** General configuration of Ethernet Switch Driver module.

**Name** EthSwtDeletePortMirrorConfigurationApi [ECUC\_EthSwt\_00133]

**Pre-compile time** X All Variants

**Description** Enables / Disables EthSwt\_DeletePortMirrorConfiguration API

**Link time** – **Post-build time** –

**Description** Switches the development error detection and notification on or off.

<span id="page-102-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** EthSwtEnableCableDiagnosticApi [ECUC\_EthSwt\_00135]

EthSwt\_RunPortCableDiagnostic, EthSwt\_GetPortCableDiagnosticsResult

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Description** Enable/disable the APIs for cable diagnostic:

**Name** EthSwtDevErrorDetect [ECUC\_EthSwt\_00002]

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value**

103 of 149

**Type** EcucBooleanParamDef

<span id="page-102-1"></span>false

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** – **Post-build time** –

<span id="page-103-0"></span>**Link time** – **Post-build time** –

**Name** EthSwtGetBaudRateApi [ECUC\_EthSwt\_00121]

**Description** Enables / Disables EthSwt\_GetBaudRate API

<span id="page-103-1"></span>**Link time** – **Post-build time** –

<span id="page-103-2"></span>**Link time** – **Post-build time** –

**Name** EthSwtEnableVlanApi [ECUC\_EthSwt\_00055]

**Description** Enables / Disables EthSwt\_EnableVLAN API.

**Name** EthSwtGetArlTableApi [ECUC\_EthSwt\_00052]

**Description** Enables / Disables EthSwt\_GetArlTable API.

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

104 of 149

**Value Configuration**

**Value**

**Class**

**Value Configuration**

**Value**

**Class**

**Class**

**Name** EthSwtGetCfgDataRawDone [ECUC\_EthSwt\_00124]

**Description** Defines the function name for <GetCfgDataRawDone>

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: The function GetCfgDataRawDone shall only be configured if parameter EthSwtGetCfgRaw is set to TRUE.

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** Disable /Enable support of reading raw data from switch memory

<span id="page-104-0"></span>**Link time** – **Post-build time** –

**Name** EthSwtGetCounterValuesApi [ECUC\_EthSwt\_00053]

**Description** Enables / Disables EthSwt\_GetCounterValues API

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** – **Post-build time** –

**Name** EthSwtGetCfgRaw [ECUC\_EthSwt\_00123]

**Parent Container** [EthSwtGeneral](#page-101-1)

**Type** EcucFunctionNameDef

false

false

**Multiplicity** 0..1

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

105 of 149

**Value Configuration**

**Value**

**Class**

**Name** EthSwtGetDuplexModeApi [ECUC\_EthSwt\_00122]

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-105-2"></span>**Link time** – **Post-build time** –

**Name** EthSwtGetMacLearningModeApi [ECUC\_EthSwt\_00061]

**Description** Enables / Disables EthSwt\_GetMacLearningMode API.

**Link time** – **Post-build time** –

**Name** EthSwtGetMaxFIFOBufferFillLevelApi [ECUC\_EthSwt\_00131]

**Description** Enables / Disables EthSwt\_GetMaxFIFOBufferFillLevel API.

— AUTOSAR CONFIDENTIAL —

<span id="page-105-3"></span>Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-105-0"></span>**Link time** – **Post-build time** –

**Description** Enables / Disables EthSwt\_GetDuplexMode API

**Name** EthSwtGetLinkStateApi [ECUC\_EthSwt\_00120]

**Description** Enables / Disables EthSwt\_GetLinkState API

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Type** EcucBooleanParamDef

<span id="page-105-1"></span>false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Default Value**

106 of 149

**Value Configuration**

**Value**

**Class**

**Value Configuration**

**Value**

**Class**

**Value Configuration**

**Value**

**Class**

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

107 of 149

**Value Configuration**

**Value**

**Class**

**Value Configuration**

**Value**

**Class**

false

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** – **Post-build time** –

<span id="page-106-0"></span>**Link time** – **Post-build time** –

**Name** EthSwtGetPortMacAddrApi [ECUC\_EthSwt\_00051]

**Description** Enables / Disables EthSwt\_GetPortMacAddr API.

<span id="page-106-2"></span>**Link time** – **Post-build time** –

**Name** EthSwtGetPortCableDiagnosticsResultApi [ECUC\_EthSwt\_00092]

**Description** Enables / Disables EthSwt\_GetPortCableDiagnosticsResult API

<span id="page-106-1"></span>**Link time** – **Post-build time** –

**Name** EthSwtGetPortIdentifierApi [ECUC\_EthSwt\_00083]

**Description** Enables / Disables EthSwt\_GetPortIdentifier API

**Value**

**Class**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Type** EcucBooleanParamDef

<span id="page-107-2"></span>false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

108 of 149

**Value Configuration**

**Value**

**Class**

**Value Configuration**

**Value**

**Class**

**Name** EthSwtGetPortMirrorStateApi [ECUC\_EthSwt\_00087]

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** – **Post-build time** –

<span id="page-107-1"></span>**Link time** – **Post-build time** –

**Name** EthSwtGetPortSignalQualityApi [ECUC\_EthSwt\_00082]

<span id="page-107-0"></span>**Link time** – **Post-build time** –

**Name** EthSwtGetRxStatsApi [ECUC\_EthSwt\_00065]

**Description** Enables / Disables EthSwt\_GetRxStats API.

**Description** Enables / Disables EthSwt\_GetPortSignalQuality API

**Description** Enables / Disables EthSwt\_GetPortMirrorState API

**Name** EthSwtGetSwitchIdentifierApi [ECUC\_EthSwt\_00084]

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** EthSwtGetTxErrorCounterValuesApi [ECUC\_EthSwt\_00100]

— AUTOSAR CONFIDENTIAL —

<span id="page-108-1"></span>Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Description** Enables/Disables Eth\_GetTxErrorCounterValues API.

<span id="page-108-2"></span>**Link time** – **Post-build time** –

**Name** EthSwtGetSwitchRegApi [ECUC\_EthSwt\_00066]

**Description** Enables / Disables EthSwt\_GetSwitchReg API.

<span id="page-108-0"></span>**Link time** – **Post-build time** –

**Name** EthSwtGetSwitchPortModeApi [ECUC\_EthSwt\_00118]

**Description** Enables / Disables EthSwt\_GetSwitchPortMode API

**Description** Enables / Disables EthSwt\_GetSwitchIdentifier API

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default Value** false

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Type** EcucBooleanParamDef

<span id="page-108-3"></span>false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

109 of 149

**Value Configuration**

**Value**

**Class**

**Value Configuration**

**Value**

**Class**

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value**

110 of 149

**Range** 0 .. 255

**Type** EcucBooleanParamDef

false

**Name** EthSwtIndex [ECUC\_EthSwt\_00033]

false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

false

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Enables/Disables the Global Time APIs used amongst others by Global Time Synchronization over Ethernet.

**Pre-compile time** X All Variants

**Description** Specifies the InstanceId of this module instance. If only one instance is

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** – **Post-build time** –

<span id="page-109-0"></span>present it shall have the Id 0.

<span id="page-109-1"></span>**Link time** – **Post-build time** –

**Name** EthSwtGlobalTimeSupportApi [ECUC\_EthSwt\_00107]

<span id="page-109-2"></span>**Link time** – **Post-build time** –

**Name** EthSwtGetTxStatsApi [ECUC\_EthSwt\_00099]

**Description** Enables/Disables Eth\_GetTxStats API.

false

**Value**

**Class**

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** Defines the function name for the <EthSwtLinkDownCallout> callout.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** Defines the function name for the <EthSwtLinkUpCallout> callout.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** EthSwtLinkUpCallout [ECUC\_EthSwt\_00116]

**Name** EthSwtLinkDownCallout [ECUC\_EthSwt\_00115]

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Type** EcucFunctionNameDef

false

false

**Multiplicity** 0..1

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Type** EcucFunctionNameDef

false

false

**Multiplicity** 0..1

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

111 of 149

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Class**

**Name** EthSwtLowPowerModeSupport [ECUC\_EthSwt\_00102]

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** The cycle time of the periodic main function of EthSwt. Defined in

**Pre-compile time** X All Variants

<span id="page-111-0"></span>Switch-port specific communication attribute access.

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** – **Post-build time** –

**Name** EthSwtManagementSupportApi [ECUC\_EthSwt\_00108]

**Description** Enables/Disables the Switch management APIs to support a

**Link time** – **Post-build time** –

**Name** EthSwtMainFunctionPeriod [ECUC\_EthSwt\_00071]

seconds .

false

**Description** Disable / Enable support of low power mode.

**Parent Container** [EthSwtGeneral](#page-101-1)

**Type** EcucBooleanParamDef

<span id="page-111-1"></span>false

false

**Multiplicity** 0..1

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

false

**Type** EcucFloatParamDef

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Scope / Dependency**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

112 of 149

**Value**

**Class**

**Range** ]0 .. INF[

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Name** EthSwtMgmtInfoIndicationTimeout [ECUC\_EthSwt\_00109]

Unit: seconds

false

**Description** Enables / Disables the callback API

false

**Description** This parameter specifies the timeout while the Switch driver is waiting

The value 0 deactivates the timeout supervision.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** EthSwtPersistentConfigurationResult [ECUC\_EthSwt\_00062]

**Link time** – **Post-build time** –

<User>\_PersistentConfigurationResult.

**Pre-compile time** X All Variants

**Name** EthSwtPersistentConfigurationResultCallback [ECUC\_EthSwt\_00063]

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<EthSwtPersistentConfigurationResultCallback>.

<span id="page-112-0"></span>for management information out of the Switch for reception.

**Parent Container** [EthSwtGeneral](#page-101-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** [0 .. INF[

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Multiplicity** 0..1

**Description** Defines the function name for

false

false

**Type** EcucFunctionNameDef

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value**

**Multiplicity**

**Value**

113 of 149

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** Defines header files for callback functions which shall be included in

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** – **Post-build time** –

<span id="page-113-0"></span>**Link time** – **Post-build time** –

**Name** EthSwtReadPortMirrorConfigurationApi [ECUC\_EthSwt\_00086]

**Description** Enables / Disables EthSwt\_ReadPortMirrorConfiguration API

**Link time** – **Post-build time** –

**Name** EthSwtPublicCddHeaderFile [ECUC\_EthSwt\_00064]

case of CDDs.

false

false

**Multiplicity**

**Class**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Type** EcucStringParamDef

**Multiplicity** 0..\*

**Length** 1–32

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

114 of 149

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Name** EthSwtReadTrcvRegisterApi [ECUC\_EthSwt\_00069]

**Description** Enables / Disables EthSwt\_ReadTrcvRegister API.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

<span id="page-114-2"></span>Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** – **Post-build time** –

**Name** EthSwtSetMacLearningModeApi [ECUC\_EthSwt\_00060]

**Description** Enables / Disables EthSwt\_SetMacLearningMode API.

<span id="page-114-3"></span>**Link time** – **Post-build time** –

**Name** EthSwtSetForwardingModeApi [ECUC\_EthSwt\_00104]

**Description** Enables /disables EthSwt\_SetForwardingMode API.

<span id="page-114-1"></span>**Link time** – **Post-build time** –

**Name** EthSwtResetConfigurationApi [ECUC\_EthSwt\_00049]

**Description** Enables / Disables EthSwt\_ResetConfiguration API.

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default Value**

115 of 149

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Type** EcucBooleanParamDef

<span id="page-114-0"></span>false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Value Configuration**

**Value**

**Class**

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

116 of 149

**Value Configuration**

**Value**

**Class**

**Value Configuration**

**Value**

**Class**

false

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** – **Post-build time** –

<span id="page-115-1"></span>**Link time** – **Post-build time** –

**Name** EthSwtSetPortTestModeApi [ECUC\_EthSwt\_00089]

**Description** Enables / Disables EthSwt\_SetPortTestMode API

<span id="page-115-2"></span>**Link time** – **Post-build time** –

**Name** EthSwtSetPortLoopbackModeApi [ECUC\_EthSwt\_00090]

**Description** Enables / Disables EthSwt\_SetPortLoopbackModeApi API

<span id="page-115-0"></span>**Link time** – **Post-build time** –

**Name** EthSwtSetPortMirrorStateApi [ECUC\_EthSwt\_00088]

**Description** Enables / Disables EthSwt\_SetPortMirrorState API

**Value**

**Class**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Type** EcucBooleanParamDef

<span id="page-116-2"></span>false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

117 of 149

**Value Configuration**

**Value**

**Class**

**Value Configuration**

**Value**

**Class**

**Name** EthSwtSetPortTxModeApi [ECUC\_EthSwt\_00091]

**Description** Enables / Disables EthSwt\_SetPortTxModeApi API

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** – **Post-build time** –

<span id="page-116-1"></span>**Link time** – **Post-build time** –

**Name** EthSwtSetSwitchRegApi [ECUC\_EthSwt\_00067]

**Description** Enables / Disables EthSwt\_SetSwitchReg API.

<span id="page-116-0"></span>**Link time** – **Post-build time** –

**Name** EthSwtSetSwitchPortModeApi [ECUC\_EthSwt\_00117]

**Description** Enables / Disables EthSwt\_SetSwitchPortMode API

**Name** EthSwtStartSwitchPortAutoNegotiationApi [ECUC\_EthSwt\_00119]

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-117-3"></span>**Link time** – **Post-build time** –

<span id="page-117-0"></span>**Link time** – **Post-build time** –

**Name** EthSwtVerifyConfigApi [ECUC\_EthSwt\_00105]

**Description** Enables /disables EthSwt\_VerifyConfig API.

**Name** EthSwtVersionInfoApi [ECUC\_EthSwt\_00031]

**Description** Enables / Disables version info API.

**Description** Enables / Disables EthSwt\_StartSwitchPortAutoNegotiation API

<span id="page-117-2"></span>**Link time** – **Post-build time** –

**Name** EthSwtStoreConfigurationApi [ECUC\_EthSwt\_00050]

**Description** Enables / Disables EthSwt\_StoreConfiguration API.

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

118 of 149

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default Value** false

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Type** EcucBooleanParamDef

<span id="page-117-1"></span>false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Value Configuration**

**Value**

**Class**

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-101-1)

**Type** Reference to EcucPartition

true

true

**Multiplicity** 0..\*

**Post-Build Variant**

**Post-Build Variant**

**Multiplicity**

**Value**

119 of 149

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Value Configuration**

**Value**

**Class**

false

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Maps the Ethernet switch driver to zero or multiple ECUC partitions to

— AUTOSAR CONFIDENTIAL —

<span id="page-118-2"></span>make the modules API available in this partition. The Ethernet switch driver will operate as an independent instance in each of the partitions.

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** – **Post-build time** –

<span id="page-118-1"></span>**Link time** – **Post-build time** –

**Name** EthSwtWritePortMirrorConfigurationApi [ECUC\_EthSwt\_00085]

**Description** Enables / Disables EthSwt\_WritePortMirrorConfiguration API

<span id="page-118-0"></span>**Link time** – **Post-build time** –

**Name** EthSwtWriteTrcvRegisterApi [ECUC\_EthSwt\_00070]

**Description** Enables / Disables EthSwt\_WriteTrcvRegister API.

**Name** EthSwtEcucPartitionRef [ECUC\_EthSwt\_00129]

**Value**

**Class**

EthSwtResetConfigurationApi: EcucBooleanParamDef

EthSwtStoreConfigurationApi: EcucBooleanParamDef

EthSwtGetPortMacAddrApi: EcucBooleanParamDef

EthSwtGetCounterValuesApi: EcucBooleanParamDef

> EthSwtEnableVlanApi: EcucBooleanParamDef

EthSwtGetMacLearningModeApi: EcucBooleanParamDef

> EthSwtGetRxStatsApi: EcucBooleanParamDef

EthSwtSetSwitchRegApi: EcucBooleanParamDef

EthSwtWriteTrcvRegisterApi: EcucBooleanParamDef

EthSwtPersistentConfigurationResultCallback: EcucFunctionNameDef

EthSwtDeletePortMirrorConfigurationApi: EcucBooleanParamDef

> EthSwtPublicCddHeaderFile: EcucStringParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \* minLength = 1 maxLength = 32

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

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

+parameter

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

EthSwtIndex: EcucIntegerParamDef

EthSwtDevErrorDetect: EcucBooleanParamDef

EthSwtVersionInfoApi: EcucBooleanParamDef

EthSwtGetMaxFIFOBufferFillLevelApi: EcucBooleanParamDef

> EthSwtGetArlTableApi: EcucBooleanParamDef

EthSwtSetMacLearningModeApi: EcucBooleanParamDef

EthSwtPersistentConfigurationResult: EcucBooleanParamDef

> EthSwtGetSwitchRegApi: EcucBooleanParamDef

EthSwtReadTrcvRegisterApi: EcucBooleanParamDef

EthSwtLinkDownCallout: EcucFunctionNameDef

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

> EthSwtMainFunctionPeriod: EcucFloatParamDef

**Figure 10.2: EthSwtGeneral (1/2)**

— AUTOSAR CONFIDENTIAL —

EthSwtLinkUpCallout: EcucFunctionNameDef

min = 0 max = INF

defaultValue = false

defaultValue = false

min = 0 max = 255

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

**Multiplicity**

**Class**

120 of 149

**Configuration Class**

**Value Configuration**

**No Included Containers**

EthSwtGeneral: EcucParamConfContainerDef

**Scope / Dependency** scope: ECU

EthSwtGetPortIdentifierApi: EcucBooleanParamDef

EthSwtWritePortMirrorConfigurationApi: EcucBooleanParamDef

> EthSwtGetPortMirrorStateApi: EcucBooleanParamDef

EthSwtSetPortTestModeApi: EcucBooleanParamDef

EthSwtSetPortTxModeApi: EcucBooleanParamDef

EcucBooleanParamDef

EthSwtSetForwardingModeApi: EcucBooleanParamDef

EthSwtGlobalTimeSupportApi: EcucBooleanParamDef

EthSwtMgmtInfoIndicationTimeout: EcucFloatParamDef

EthSwtGetSwitchPortModeApi: EcucBooleanParamDef

> EthSwtGetLinkStateApi: EcucBooleanParamDef

EthSwtGetDuplexModeApi: EcucBooleanParamDef

EthSwtGetCfgDataRawDone: EcucFunctionNameDef

EcucPartition: EcucParamConfContainerDef

(from EcucPartition)

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-120-1"></span>Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

defaultValue = false

min = 0 max = INF

EcucBooleanParamDef EthSwtGetTxErrorCounterValuesApi:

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

+parameter

+destination

EthSwtGetTxStatsApi: EcucBooleanParamDef defaultValue = false

EthSwtGetPortSignalQualityApi: EcucBooleanParamDef

EcucParamConfContainerDef +parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

EthSwtGeneral:

EthSwtGetSwitchIdentifierApi: EcucBooleanParamDef

EthSwtReadPortMirrorConfigurationApi: EcucBooleanParamDef

> EthSwtSetPortMirrorStateApi: EcucBooleanParamDef

EthSwtSetPortLoopbackModeApi: EcucBooleanParamDef

EthSwtGetPortCableDiagnosticsResultApi:

EthSwtLowPowerModeSupport: EcucBooleanParamDef

> EthSwtVerifyConfigApi: EcucBooleanParamDef

EthSwtManagementSupportApi: EcucBooleanParamDef

EthSwtSetSwitchPortModeApi: EcucBooleanParamDef

EthSwtStartSwitchPortAutoNegotiationApi: EcucBooleanParamDef

> EthSwtGetBaudRateApi: EcucBooleanParamDef

EthSwtGetCfgRaw: EcucBooleanParamDef

EthSwtEcucPartitionRef: EcucReferenceDef

EthSwtEnableCableDiagnosticApi: EcucBooleanParamDef

**Figure 10.3: EthSwtGeneral (2/2)**

— AUTOSAR CONFIDENTIAL —

lowerMultiplicity = 0 upperMultiplicity = \*

+reference

+parameter

**SWS Item** [ECUC\_EthSwt\_00005]

**Description** Configuration of one Ethernet Switch Port.

**Container Name** EthSwtPort **Parent Container** [EthSwtConfig](#page-95-4)

<span id="page-120-0"></span>**10.1.5 EthSwtPort**

121 of 149

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

defaultValue = false

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Parent Container** [EthSwtPort](#page-120-1)

**Range** 0 .. 255

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtPort](#page-120-1)

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

122 of 149

true

**Name** EthSwtPortIdx [ECUC\_EthSwt\_00013]

false

**Description** Specifies the instance ID of the configured Ethernet Switch Port.

**Link time** – **Post-build time** –

**Name** EthSwtPortMacLayerSpeed [ECUC\_EthSwt\_00114]

ETH\_MAC\_LAYER\_SPEE

ETH\_MAC\_LAYER\_SPEE

ETH\_MAC\_LAYER\_SPEE

ETH\_MAC\_LAYER\_SPEE

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** X VARIANT-LINK-TIME,

**Description** Defines the baud rate of the MAC layer.

D\_100M

D\_10G

D\_10M

D\_1G

true

true

D\_2500M

**Type** EcucEnumerationParamDef **Range** ETH\_MAC\_LAYER\_SPEE

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

VARIANT-POST-BUILD

(to provide direct connection between

8b/10b-coded media-independent

**Pre-compile time** X VARIANT-PRE-COMPILE

REVERSED reversed media-independent interface

SERIAL low-power and low pin-count serial

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Post-build time** –

**Name** EthSwtPortMacLayerType [ECUC\_EthSwt\_00072]

**Description** Defines the MAC layer type of this EthSwtPort.

AYER\_TYPE\_XGMII

ETHSWT\_PORT\_MAC\_L AYER\_TYPE\_XMII

— AUTOSAR CONFIDENTIAL —

interface STANDARD standard media-independent interface UNIVERSAL\_SERIAL Universal low-power and low pin-count

two Ethernet MACs)

serial 8b/10b-coded

media-independent interface

VARIANT-POST-BUILD

VARIANT-POST-BUILD

MAC layer interface (data) bandwith class 1Gbit/s (e.g. GMII, RGMII, SGMII, RvGMII, USGMII)

MAC layer interface (data) bandwith class 100Mbit/s (e.g. RMII, RvMII,

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

SMII, RvMII)

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Range** REDUCED Reduced media-independent interface

**Name** EthSwtPortMacLayerSubType [ECUC\_EthSwt\_00113]

**Description** Defines the MAC layer subtype of this EthSwtPort.

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtPort](#page-120-1)

**Type** EcucEnumerationParamDef

true

true

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtPort](#page-120-1)

**Type** EcucEnumerationParamDef **Range** ETHSWT\_PORT\_MAC\_L

**Multiplicity** 0..1

**Multiplicity**

**Multiplicity**

**Value**

**Class**

123 of 149

**Class**

MAC layer interface (data) bandwith

VARIANT-POST-BUILD

VARIANT-POST-BUILD

physical layer interface 1000BASE-T (1Gbit/s, 4 pairs). Used for consumer

physical layer interface 1000BASE-T1 (1Gbit/s, 1 pair). Used for automotive.

physical layer interface 100BASE-T1

physical layer interface 100BASE-TX

(100Mbit/s, 1 pair). Used for

(100Mbit/s, 2 pairs). Used for

VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

consumer electronic.

class 10Gbit/s

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

electronic.

automotive.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: If a EthSwtPort has an EthSwtPortPhysicalLayerType

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

ETHSWT\_PORT\_MAC\_L AYER\_TYPE\_XXGMII

**Post-build time** –

**Post-build time** –

**Name** EthSwtPortPhysicalLayerType [ECUC\_EthSwt\_00054]

ETHSWT\_PORT\_1000BA

ETHSWT\_PORT\_100BAS

ETHSWT\_PORT\_100BAS

**Post-build time** –

**Post-build time** –

then EthSwtPort shall reference an EthTrcv.

— AUTOSAR CONFIDENTIAL —

**Description** Defines the physical layer type of this EthSwtPort.

true

true

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtPort](#page-120-1)

**Type** EcucEnumerationParamDef **Range** ETHSWT\_PORT\_1000BA

SE\_T

SE\_T1

E\_T1

E\_TX

true

true

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Multiplicity**

**Multiplicity**

**Value**

**Class**

124 of 149

**Multiplicity**

**Multiplicity**

**Value**

**Class**

(host ecu). The host ECU controls the connected CouplingElement (e.g.

A CouplingPort can be connected to

CouplingElement located on the same ECU (CouplingElement.ecuInstance) using the CouplingPortConnection. This is used to model a cascaded

Ethernet switch).

switch.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

another CouplingPort of a

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Name** EthSwtPortPredefinedMacAddresses [ECUC\_EthSwt\_00032]

**Description** Specifies a list of 48-bit physical addresses (MAC addresses) which

addresses can be learned during runtime.

can be reached via this port in network byte order. Note that further

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** Set a special role of the Ethernet switch port. It is either a host port or

**Range** ETHSWT\_HOST\_PORT The hostPort is connected to an ECU

<span id="page-124-1"></span>ETHSWT\_UP\_LINK\_POR

<span id="page-124-0"></span>a up link port. If not configured it is a standard port.

**Parent Container** [EthSwtPort](#page-120-1)

**Type** EcucStringParamDef

**Regular Expression** [0-9a-fA-F]{2}[[:-][0-9a-fA-F]{2}]{5}

true

true

**Name** EthSwtPortRole [ECUC\_EthSwt\_00101]

**Type** EcucEnumerationParamDef

T

true

true

**Multiplicity** 0..\*

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtPort](#page-120-1)

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

125 of 149

dependency: One Ethernet switch shall have either exactly one host port or at least one up link port. In case of having a host port also

A master switch shall be connected by one host port with the host ecu.

A slave switch shall be connected to a master switch by one up link

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: EthSwtPortTimeStampSupport can only be set to TRUE,

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

\* if (EthSwtClockSynchronizationSupport is FALSE) OR \* if ((EthSwtClockSynchronizationSupport is TRUE) AND (EthSwtPortRole is NOT ETHSWT\_UP\_LINK\_PORT))

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: If EthSwtPortPhysicalLayerType is defined, then EthSwtPortTrcvRef holds the reference to the corresponding EthTrcv.

VARIANT-POST-BUILD

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

multiple up link port can exist.

**Name** EthSwtPortTimeStampSupport [ECUC\_EthSwt\_00112]

**Description** Enables/Disables the Switch-port specific timestamping.

**Scope / Dependency** scope: local

**Parent Container** [EthSwtPort](#page-120-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtPort](#page-120-1)

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

126 of 149

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

<span id="page-125-0"></span>port.

true

**Name** EthSwtPortTrcvRef [ECUC\_EthSwt\_00041]

connected with.

**Type** Symbolic name reference to EthTrcvConfig

true

true

**Description** Reference to the Ethernet transceiver driver this EthSwtPort is

**Post-build time** –

0..4095 Description Determines the membership of this port to

received and transmitted via this port.

+destination

the virtual network, i.e. frames with this VID can be

EthTrcvConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPortVlanMembershipId: EcucIntegerParamDef

EthSwtPortVlanDefaultPriority: EcucIntegerParamDef

ETHSWT\_NOT\_SENT: EcucEnumerationLiteralDef ETHSWT\_SENT\_UNTAGGED: EcucEnumerationLiteralDef ETHSWT\_SENT\_TAGGED: EcucEnumerationLiteralDef

ETHSWT\_HOST\_PORT: EcucEnumerationLiteralDef ETHSWT\_UP\_LINK\_PORT: EcucEnumerationLiteralDef

EthSwtPortTimeStampSupport: EcucBooleanParamDef

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

min = 0 max = 4094

min = 0 max = 7

+literal

+literal

+literal

+literal

+parameter

+literal

+parameter

+parameter

EthTrcvIdx: EcucIntegerParamDef

symbolicNameValue = true

min = 0 max = 255

+parameter

**Included Containers**

[EthSwtPortVlan](#page-143-2) [Membership](#page-143-2)

127 of 149

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

**Container Name Multiplicity Scope / Dependency**

[EthSwtPortEgress](#page-136-1) 1 Configuration of one Ethernet Switch Port Egress behavior. [EthSwtPortIngress](#page-127-1) 1 Configuration of one Ethernet Switch Port ingress behavior.

> EthSwtPortIdx: EcucIntegerParamDef

symbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

+parameter

+reference

+subContainer

+subContainer

+subContainer

+parameter

EthSwtPortVlanMembership: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 4095

EthSwtPortVlanForwardingType: EcucEnumerationParamDef

+parameter

EthSwtPortIngress: EcucParamConfContainerDef

EthSwtPortRole: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtPortEgress: EcucParamConfContainerDef

**Figure 10.4: EthSwt Port (1/2)**

— AUTOSAR CONFIDENTIAL —

EthSwtPortTrcvRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

> EthSwtPortPredefinedMacAddresses: EcucStringParamDef

regularExpression = [0-9a-fA-F]{2}[[:-][0-9a-fA-F]{2}]{5}

min = 0 max = 255

ETHSWT\_PORT\_100BASE\_TX: EcucEnumerationLiteralDef ETHSWT\_PORT\_1000BASE\_T: EcucEnumerationLiteralDef ETHSWT\_PORT\_100BASE\_T1: EcucEnumerationLiteralDef ETHSWT\_PORT\_1000BASE\_T1: EcucEnumerationLiteralDef

ETHSWT\_PORT\_MAC\_LAYER\_TYPE\_XXGMII: EcucEnumerationLiteralDef

STANDARD: EcucEnumerationLiteralDef

REDUCED: EcucEnumerationLiteralDef

REVERSED: EcucEnumerationLiteralDef

SERIAL: EcucEnumerationLiteralDef

UNIVERSAL\_SERIAL: EcucEnumerationLiteralDef

ETH\_MAC\_LAYER\_SPEED\_10M: EcucEnumerationLiteralDef ETH\_MAC\_LAYER\_SPEED\_100M: EcucEnumerationLiteralDef ETH\_MAC\_LAYER\_SPEED\_1G: EcucEnumerationLiteralDef ETH\_MAC\_LAYER\_SPEED\_10G: EcucEnumerationLiteralDef ETH\_MAC\_LAYER\_SPEED\_2500M: EcucEnumerationLiteralDef

<span id="page-127-1"></span>Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

ETHSWT\_PORT\_MAC\_LAYER\_TYPE\_XGMII: EcucEnumerationLiteralDef

ETHSWT\_PORT\_MAC\_LAYER\_TYPE\_XMII: EcucEnumerationLiteralDef

EthSwtPortPhysicalLayerType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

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

+literal

**Figure 10.5: EthSwt Port (2/2)**

Please note that the functional behavior of the ingress and egress port of a switch is implemented in hardware in the switch devices (see [\[10\]](#page-9-4)). Thus, the configuration of EthSwtPort and described in the following has to be written to the switch device or is

**Description** Configuration of one Ethernet Switch Port ingress behavior.

— AUTOSAR CONFIDENTIAL —

+literal

+literal

+literal

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

EthSwtPortMacLayerType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

related to the switch configuration.

**Parent Container** [EthSwtPort](#page-120-1)

**SWS Item** [ECUC\_EthSwt\_00014] **Container Name** EthSwtPortIngress

<span id="page-127-0"></span>**10.1.6 EthSwtPortIngress**

128 of 149

EthSwtPortMacLayerSubType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtPortMacLayerSpeed: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

**Configuration Parameters**

**Multiplicity** 0..1

**Range** 0 .. 7 **Default Value** 0

**Scope / Dependency** scope: local

**Parent Container** [EthSwtPortIngress](#page-127-1)

**Multiplicity** 0..1

**Default Value** 1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

129 of 149

**Range** 0 .. 4094

**Description** Default VLAN for ingress.

true

true

**Type** EcucIntegerParamDef

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [EthSwtPortIngress](#page-127-1)

**Description** Default priority for ingress.

<span id="page-128-1"></span>true

true

configured.

**Name** EthSwtPortIngressDefaultVlan [ECUC\_EthSwt\_00095]

**Type** EcucIntegerParamDef

**Name** EthSwtPortIngressDefaultPriority [ECUC\_EthSwt\_00096]

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: If EthSwtPortIngressDefaultPriority is configured (multiplicity set to 1) then EthSwtPortIngressDefaultVlan shall be

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-128-0"></span>EthSwtPortIngressDropUntagged shall be set to FALSE.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

If EthSwtPortIngressDefaultVlan is configured

dependency: If EthSwtPortIngressDefaultVlan is configured (multiplicity set to 1) then EthSwtPortIngressDefaultPriority shall be configured.

If EthSwtPortIngressDefaultVlan is configured

**Name** EthSwtPortIngressDropUntagged [ECUC\_EthSwt\_00097]

<span id="page-129-0"></span>parameters shall not be configured.

**Description** If this parameter is defined all messages which arrive at this ingress

**Name** EthSwtPortIngressVlanModification [ECUC\_EthSwt\_00015]

happen at this ingress port.

defined one.

**Description** Defines the ingress behavior for untagged frames.

<span id="page-129-1"></span>EthSwtPortIngressDropUntagged shall be set to FALSE.

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: If EthSwtPortIngressDropUntagged is set to TRUE then EthSwtPortIngressDefaultVlan and EthSwtPortIngressDefaultPriority

port will be tagged with this VLAN Id. This tagging happen also if the arriving message already has a VLAN Id, it will be overwritten by the

If this parameter is not defined no changes to the VLAN Id shall

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Scope / Dependency** scope: local

**Parent Container** [EthSwtPortIngress](#page-127-1)

**Type** EcucBooleanParamDef

true

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtPortIngress](#page-127-1)

**Type** EcucIntegerParamDef

true

true

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

130 of 149

**Range** 0 .. 4095

**Scope / Dependency** scope: ECU

**Name** EthSwtPortTrafficClassAssignment [ECUC\_EthSwt\_00023]

assignment is done.

**Description** If this parameter is defined all arriving messages at this ingress port shall be assigned this traffic class.

<span id="page-130-0"></span>If this parameter is not defined no general port based traffic class

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

0..8 Defines a priority regeneration where the

EthSwtPriorityRegenerationIngressPriority is replaced by EthSwtPriorityRegenerationRegeneratedPriority.

The EthSwtPriorityRegeneration is optional in case no

In case a EthSwtPriorityRegeneration is defined it shall

(EthSwtPriorityTrafficClassAssignmentPriority) arriving at this ingress port or, if enabled regenerated priorities (EthSwtPriorityRegeneration), shall be assigned to a

(EthSwtPriorityTrafficClassAssignmentTrafficClass).

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

priority regeneration shall be performed.

have 8 mappings, one for each priority.

messages with a specific priority

traffic class

— AUTOSAR CONFIDENTIAL —

0..8 Defines a priority based traffic class assignment. All

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Parent Container** [EthSwtPortIngress](#page-127-1)

**Type** EcucIntegerParamDef

true

true

**Container Name Multiplicity Scope / Dependency**

[EthSwtPortPolicer](#page-133-2) 0..32760 Definition of Rate Policing parameters.

**Multiplicity** 0..1

**Range** 0 .. 7

**Scope / Dependency** scope: ECU

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Included Containers**

[EthSwtPriorityTraffic](#page-135-1) [ClassAssignment](#page-135-1)

131 of 149

[EthSwtPriority](#page-131-1) [Regeneration](#page-131-1)

**Multiplicity**

**Multiplicity**

**Value**

**Class**

EthSwtPortRateVlanMembershipRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 4095

+destination

EthSwtPortVlanMembership: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 4095

EthSwtPriorityRegenerationIngressPriority: EcucIntegerParamDef

+literal

+literal

BLOCK\_SOURCE: EcucEnumerationLiteralDef

DROP\_FRAME: EcucEnumerationLiteralDef

EthSwtPriorityRegenerationRegeneratedPriority: EcucIntegerParamDef

EthSwtPortIngressDefaultVlan: EcucIntegerParamDef

EthSwtPortIngressDefaultPriority: EcucIntegerParamDef

EthSwtPriorityTrafficClassAssignmentPriority: EcucIntegerParamDef

EthSwtPriorityTrafficClassAssignmentTrafficClass: EcucIntegerParamDef

min = 0 max = 7

EthSwtPortRatePolicedByteCount: EcucIntegerParamDef

+subContainer

EthSwtPortRatePolicedTimeInterval: EcucFloatParamDef

+reference

EthSwtPortRatePolicedPriority: EcucIntegerParamDef

min = 1

min = 0 max = INF

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1 EthSwtPortRateViolationAction: EcucEnumerationParamDef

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

min = 0 max = 7

min = 0 max = 4094 lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 1

min = 0 max = 7

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 0

min = 0 max = 7

<span id="page-131-1"></span>Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPortIngress: EcucParamConfContainerDef

+subContainer

EthSwtPriorityRegeneration: EcucParamConfContainerDef

EthSwtPortIngressVlanModification: EcucIntegerParamDef

EthSwtPortTrafficClassAssignment: EcucIntegerParamDef

EthSwtPortIngressDropUntagged: EcucBooleanParamDef defaultValue = FALSE

EthSwtPriorityTrafficClassAssignment: EcucParamConfContainerDef

**Figure 10.6: EthSwtPortIngress**

— AUTOSAR CONFIDENTIAL —

lowerMultiplicity = 0 upperMultiplicity = 8

lowerMultiplicity = 0 upperMultiplicity = 8

EthSwtPortPolicer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 32760

> min = 0 max = 4095 lowerMultiplicity = 0 upperMultiplicity = 1

> min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+subContainer

**SWS Item** [ECUC\_EthSwt\_00057] **Container Name** EthSwtPriorityRegeneration

**Parent Container** [EthSwtPortIngress](#page-127-1)

<span id="page-131-0"></span>**10.1.7 EthSwtPortPolicer**

132 of 149

+parameter

+subContainer

+subContainer

**Description** Defines a priority regeneration where the

true

**Parent Container** [EthSwtPriorityRegeneration](#page-131-1)

true

**Parent Container** [EthSwtPriorityRegeneration](#page-131-1)

true

**Type** EcucIntegerParamDef

**Type** EcucIntegerParamDef

**Description** Message priority of the incoming message.

**Name** EthSwtPriorityRegenerationRegeneratedPriority [ECUC\_EthSwt\_00059]

**Description** Message priority the incoming message will be tagged with.

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range** 0 .. 7

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

133 of 149

**Range** 0 .. 7

**Scope / Dependency** scope: ECU

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

EthSwtPriorityRegenerationIngressPriority is replaced by

The EthSwtPriorityRegeneration is optional in case no priority

In case a EthSwtPriorityRegeneration is defined it shall have 8

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

<span id="page-132-1"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-132-0"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

EthSwtPriorityRegenerationRegeneratedPriority.

regeneration shall be performed.

mappings, one for each priority.

**Name** EthSwtPriorityRegenerationIngressPriority [ECUC\_EthSwt\_00058]

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-133-0"></span>received in a configured EthSwtPortRatePolicedTimeInterval.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-133-1"></span>priority is given this rate policy is not considering priority.

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**No Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range** 1 ..

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Range** 0 .. 7

**Parent Container** [EthSwtPortPolicer](#page-133-2)

**Type** EcucIntegerParamDef

true

true

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

134 of 149

**Value Configuration**

**Value**

**Class**

**Multiplicity**

**Multiplicity**

**SWS Item** [ECUC\_EthSwt\_00074] **Container Name** EthSwtPortPolicer **Parent Container** [EthSwtPortIngress](#page-127-1)

**Parent Container** [EthSwtPortPolicer](#page-133-2)

**Type** EcucIntegerParamDef

true

**Description** Definition of Rate Policing parameters.

**Name** EthSwtPortRatePolicedByteCount [ECUC\_EthSwt\_00075]

18446744073709551615

**Name** EthSwtPortRatePolicedPriority [ECUC\_EthSwt\_00077]

**Description** Defines the priority which this rate policy shall be limited on. If no

**Description** Amount of Byte Counts (excluding Header information) which can be

<span id="page-133-2"></span>true

<span id="page-134-1"></span>Source based on the MAC-Address is

violation of the rate policy is dropped.

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: If no priority is configured the rate policing only applies to

EthSwtPortRatePolicedByteCount can be received without a rate

**Pre-compile time** X VARIANT-PRE-COMPILE

blocked. DROP\_FRAME The received frame which led to the

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-134-0"></span>the configured EthSwtPortRateVlanMembershipRef.

**Name** EthSwtPortRatePolicedTimeInterval [ECUC\_EthSwt\_00076]

**Name** EthSwtPortRateViolationAction [ECUC\_EthSwt\_00078]

**Description** Action to be taken when the rate policy criteria defined for this EthSwtPortPolicer are met.

**Range** BLOCK\_SOURCE All incoming traffic from the violating

**Description** Time interval in seconds where a configured

limitation.

true

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtPortPolicer](#page-133-2)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** ]0 .. INF[

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

135 of 149

**Parent Container** [EthSwtPortPolicer](#page-133-2)

**Type** EcucEnumerationParamDef

true

**Class**

**Name** EthSwtPortRateVlanMembershipRef [ECUC\_EthSwt\_00081]

<span id="page-135-2"></span>If no EthSwtPortRateVlanMembershipRef is configured the rate policing applies only on the configured EthSwtPortRatePolicedPriority.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-135-1"></span>specific priority (EthSwtPriorityTrafficClassAssignmentPriority) arriving

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

(EthSwtPriorityRegeneration), shall be assigned to a traffic class

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** Defines a priority based traffic class assignment. All messages with a

**Name** EthSwtPriorityTrafficClassAssignmentPriority [ECUC\_EthSwt\_00028]

— AUTOSAR CONFIDENTIAL —

at this ingress port or, if enabled regenerated priorities

(EthSwtPriorityTrafficClassAssignmentTrafficClass).

**Description** References the Vlans this rate policy shall apply to.

**Type** Reference to EthSwtPortVlanMembership

true

true

**Parent Container** [EthSwtPortPolicer](#page-133-2)

**Multiplicity** 0..4095

**Scope / Dependency** scope: local

<span id="page-135-0"></span>**10.1.8 EthSwtPriorityTrafficClassAssignment**

**Container Name** EthSwtPriorityTrafficClassAssignment

true

**Parent Container** [EthSwtPriorityTrafficClassAssignment](#page-135-1)

**SWS Item** [ECUC\_EthSwt\_00027]

**Parent Container** [EthSwtPortIngress](#page-127-1)

**Description** Message priority.

**Type** EcucIntegerParamDef

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range** 0 .. 7

**Multiplicity**

**Multiplicity**

136 of 149

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Default Value Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Description** Traffic Class value.

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

<span id="page-136-0"></span>**10.1.9 EthSwtPortEgress**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value**

137 of 149

**Value**

**Class**

**Range** 0 .. 7

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtPort](#page-120-1)

**Parent Container** [EthSwtPortEgress](#page-136-1)

<span id="page-136-1"></span>structure.

**Type** Reference to EthSwtPortScheduler

true

**SWS Item** [ECUC\_EthSwt\_00007] **Container Name** EthSwtPortEgress

**Description** Configuration of one Ethernet Switch Port Egress behavior.

**Name** EthSwtPortEgressLastSchedulerRef [ECUC\_EthSwt\_00008]

**Description** Reference to the port scheduler which is the last in the egress port

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

true

**Name** EthSwtPriorityTrafficClassAssignmentTrafficClass [ECUC\_EthSwt\_00029]

**Parent Container** [EthSwtPriorityTrafficClassAssignment](#page-135-1)

true

**Value**

**Class**

EthSwtPortSchedulerPredecessor: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPortEgressPredecessorRef: EcucChoiceReferenceDef

+reference

EthSwtPortEgressPredecessorFifoRef: EcucReferenceDef

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Pre-compile time** X VARIANT-PRE-COMPILE

+subContainer

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Value Configuration**

**Included Containers**

**Scope / Dependency** scope: local

EthSwtPortEgress: EcucParamConfContainerDef

**Container Name Multiplicity Scope / Dependency**

+reference

+subContainer

+subContainer

+subContainer

[EthSwtPortFifo](#page-141-2) 1..\* Represents a Fifo in the egress port. [EthSwtPortScheduler](#page-138-1) 1..\* Represents a Scheduler in the egress port. [EthSwtPortShaper](#page-140-2) 0..\* Represents a Shaper in the egress port.

> EthSwtPortEgressLastSchedulerRef: EcucReferenceDef

EthSwtPortScheduler: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

EthSwtPortShaper: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtPortFifo: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Figure 10.7: EthSwtPortEgress (1/2)**

— AUTOSAR CONFIDENTIAL —

+destination

+reference

+destination

+destination

+destination

**Class**

138 of 149

ETHSWT\_SCHEDULER\_STRICT\_PRIORITY: EcucEnumerationLiteralDef

+literal

EthSwtPortSchedulerAlgorithm: EcucEnumerationParamDef

ETHSWT\_SCHEDULER\_DEFICIT\_ROUND\_ROBIN: EcucEnumerationLiteralDef

+literal

EthSwtPortShaperIdleSlope: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtPortSchedulerPredecessorOrder: EcucIntegerParamDef

EthSwtPortFifoTrafficClassAssignment: EcucIntegerParamDef

EthSwtPortFifoMinimumLength: EcucIntegerParamDef

> EthSwtPortEgressFifoIdx: EcucIntegerParamDef

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 8

+parameter

+parameter

+parameter

**Figure 10.8: EthSwtPortEgress (2/2)**

+parameter

+parameter

+parameter

min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-138-1"></span>min = 0 lowerMultiplicity = 1 upperMultiplicity = 1

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

ETHSWT\_SCHEDULER\_WEIGHTED\_ROUND\_ROBIN: EcucEnumerationLiteralDef

EthSwtPortEgress: EcucParamConfContainerDef

EthSwtPortScheduler: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPortShaper: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

**SWS Item** [ECUC\_EthSwt\_00017] **Container Name** EthSwtPortScheduler **Parent Container** [EthSwtPortEgress](#page-136-1)

**Description** Represents a Scheduler in the egress port.

true

<span id="page-138-0"></span>**10.1.10 EthSwtPortScheduler**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

139 of 149

EthSwtPortSchedulerPredecessor: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

EthSwtPortFifo: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

AUTOSAR CP R19-11

+literal

<span id="page-139-1"></span>deficit round robin

weighted round robin

strict priority

**Pre-compile time** X VARIANT-PRE-COMPILE

1..\* Defines an ordered list of predecessors for this

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-139-4"></span>scheduler.

**Description** Defines an ordered list of predecessors for this scheduler.

**Name** EthSwtPortSchedulerAlgorithm [ECUC\_EthSwt\_00018]

<span id="page-139-2"></span>DEFICIT\_ROUND\_ROBIN

<span id="page-139-3"></span>ETHSWT\_SCHEDULER\_ STRICT\_PRIORITY

ETHSWT\_SCHEDULER\_ WEIGHTED\_ROUND\_RO

**Parent Container** [EthSwtPortScheduler](#page-138-1)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

[EthSwtPortScheduler](#page-139-4)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

140 of 149

[Predecessor](#page-139-4)

**Scope / Dependency** scope: local

**Value**

**Class**

**Description** Defines the scheduler algorithm.

BIN

true

**Container Name Multiplicity Scope / Dependency**

<span id="page-139-0"></span>**10.1.11 EthSwtPortSchedulerPredecessor**

**SWS Item** [ECUC\_EthSwt\_00019]

**Parent Container** [EthSwtPortScheduler](#page-138-1)

**Container Name** EthSwtPortSchedulerPredecessor

true

**Type** EcucEnumerationParamDef **Range** ETHSWT\_SCHEDULER\_

**Name** EthSwtPortSchedulerPredecessorOrder [ECUC\_EthSwt\_00020]

<span id="page-140-3"></span>This value has to be understood as a relative value, i.e. the value shows only the relative ordering of the elements. The highest value has the highest priority and gaps are allowed (not dense based). The values need to be unique within one EthSwtPortScheduler.

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-140-1"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

[EthSwtPortFifo,EthSwtPortScheduler,EthSwtPortShaper]

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Parent Container** [EthSwtPortSchedulerPredecessor](#page-139-4)

**Type** EcucIntegerParamDef

true

**Parent Container** [EthSwtPortSchedulerPredecessor](#page-139-4)

true

**Multiplicity** 1

**Range** 0 ..

**Scope / Dependency** scope: ECU

**Type** Choice reference to

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_EthSwt\_00021] **Container Name** EthSwtPortShaper **Parent Container** [EthSwtPortEgress](#page-136-1)

**Description** Represents a Shaper in the egress port.

<span id="page-140-2"></span>true

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Post-Build Variant**

**Multiplicity**

141 of 149

<span id="page-140-0"></span>**10.1.12 EthSwtPortShaper**

**Value**

**Class**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Description** Defines the order of the scheduler predecessors.

18446744073709551615

**Name** EthSwtPortEgressPredecessorRef [ECUC\_EthSwt\_00010]

**Description** Choice reference to the scheduler predecessor.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

<span id="page-141-2"></span>Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-141-1"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Name** EthSwtPortShaperIdleSlope [ECUC\_EthSwt\_00042]

18446744073709551615

**Name** EthSwtPortEgressPredecessorFifoRef [ECUC\_EthSwt\_00009]

**Description** Reference to the fifo which is the predecessor for this shaper.

**Description** Defines the increase of credit in bits per second for the AVB shaper.

**Multiplicity**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 0..1

**Range** 0 ..

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_EthSwt\_00011]

**Description** Represents a Fifo in the egress port.

true

**Container Name** EthSwtPortFifo **Parent Container** [EthSwtPortEgress](#page-136-1)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

<span id="page-141-0"></span>**10.1.13 EthSwtPortFifo**

**Post-Build Variant**

**Multiplicity**

142 of 149

**Value**

**Class**

**Parent Container** [EthSwtPortShaper](#page-140-2)

**Type** Reference to EthSwtPortFifo

true

**Parent Container** [EthSwtPortShaper](#page-140-2)

**Type** EcucIntegerParamDef

true

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Name** EthSwtPortEgressFifoIdx [ECUC\_EthSwt\_00132]

18446744073709551615

<span id="page-142-0"></span>**Link time** – **Post-build time** –

**Name** EthSwtPortFifoMinimumLength [ECUC\_EthSwt\_00098]

18446744073709551615

egress port

true

**Description** Specifies the instance ID of the fifo of the configured Ethernet switch

**Pre-compile time** X All Variants

**Description** FIFO minimum length in Byte. This assignment is used to configure a guaranteed size of a configured FIFO.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Multiplicity**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range** 0 ..

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [EthSwtPortFifo](#page-141-2)

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtPortFifo](#page-141-2)

**Type** EcucIntegerParamDef

true

true

**Multiplicity** 0..1

**Range** 0 ..

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Multiplicity**

**Multiplicity**

**Value**

**Class**

143 of 149

**Type** EcucIntegerParamDef

**Name** EthSwtPortFifoTrafficClassAssignment [ECUC\_EthSwt\_00012]

**Description** Description Determines the membership of this port to the virtual

**Name** EthSwtPortVlanDefaultPriority [ECUC\_EthSwt\_00056]

**Description** Determines the standard output-priority outgoing messages will be

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-143-2"></span>network, i.e. frames with this VID can be received and transmitted via

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** Defines which traffic classes are assigned to this Fifo.

**Parent Container** [EthSwtPortFifo](#page-141-2)

**Type** EcucIntegerParamDef

<span id="page-143-1"></span>true

**Multiplicity** 0..8

**Range** 0 .. 7

**Scope / Dependency** scope: ECU

<span id="page-143-0"></span>**10.1.14 EthSwtPortVlanMembership**

**Parent Container** [EthSwtPort](#page-120-1)

**SWS Item** [ECUC\_EthSwt\_00079] **Container Name** EthSwtPortVlanMembership

this port.

true

**Parent Container** [EthSwtPortVlanMembership](#page-143-2)

true

**Type** EcucIntegerParamDef

<span id="page-143-3"></span>tagged with.

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range** 0 .. 7

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

144 of 149

**Value**

**Class**

<span id="page-144-1"></span>shall not be sent at this port.

shall sent untagged.

port.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

The message with the specific VLAN Id shall be sent with its VLAN Id at this

The message with the specific VLAN Id

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

<span id="page-144-0"></span>**10.1.15 EthSwtSpi**

**Value**

**Class**

145 of 149

**Range** 0 .. 4094

**Scope / Dependency** scope: ECU

**Container Name** EthSwtSpi **Parent Container** [EthSwtConfig](#page-95-4)

**SWS Item** [ECUC\_EthSwt\_00030]

**Value**

**Class**

**Parent Container** [EthSwtPortVlanMembership](#page-143-2)

**Type** EcucEnumerationParamDef

D

GED

true

**Parent Container** [EthSwtPortVlanMembership](#page-143-2)

true

**Type** EcucIntegerParamDef

**Name** EthSwtPortVlanForwardingType [ECUC\_EthSwt\_00026]

ETHSWT\_SENT\_TAGGE

<span id="page-144-2"></span>ETHSWT\_SENT\_UNTAG

**Name** EthSwtPortVlanMembershipId [ECUC\_EthSwt\_00080]

**Description** Determines the VID of the virtual network this port belongs to.

**Description** Configuration of one Ethernet Switch SPI access (if SPI is used).

— AUTOSAR CONFIDENTIAL —

<span id="page-144-3"></span>Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Description** Defines how the message with a specific VLAN Id shall be handled.

**Range** ETHSWT\_NOT\_SENT The message with the specific VLAN Id

sequence. One SPI sequence used by EthSwt driver is in exclusive use for it. No other driver is allowed to access this sequence. EthSwt driver may use one sequence to access n EthSwt hardware chips of the same type or n sequences are used to access one single EthSwt hardware chip. If a EthSwt hardware has no SPI interface, there is no instance of this container.

**Post-Build Variant**

**Configuration Class**

**Included Containers**

**Configuration Parameters**

<span id="page-145-0"></span>**10.1.16 EthSwt Spi Sequence**

**Parent Container** [EthSwtSpi](#page-144-3)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 0..1

**Multiplicity**

**Multiplicity**

**Default Value**

146 of 149

**SWS Item** [ECUC\_EthSwt\_00034] **Container Name** EthSwtSpiSequence

container.

true

**Parent Container** [EthSwtSpiSequence](#page-145-1)

**Type** EcucBooleanParamDef

true

**Container Name Multiplicity Scope / Dependency**

**Pre-compile time** X All Variants

[EthSwtSpiSequence](#page-145-1) 1..\* Container gives EthSwt driver information about one SPI

**Description** Container gives EthSwt driver information about one SPI sequence.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** EthSwtSpiAccessSynchronous [ECUC\_EthSwt\_00036]

**Description** This parameter is used to define whether the access to the Spi

sequence is synchronous or asynchronous.

— AUTOSAR CONFIDENTIAL —

<span id="page-145-1"></span>One SPI sequence used by EthSwt driver is in exclusive use for it. No other driver is allowed to access this sequence. EthSwt driver may use one sequence to access n EthSwt hardware chips of the same type or n sequences are used to access one single EthSwt hardware chip. If a EthSwt hardware has no SPI interface, there is no instance of this

true: SPI access is synchronous. false: SPI access is asynchronous.

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** – **Post-build time** –

**Multiplicity**

**Multiplicity**

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: ECU

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtSpiSequence: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+reference

+subContainer

+parameter

+subContainer

**Multiplicity** 0..\*

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

147 of 149

**Parent Container** [EthSwtSpiSequence](#page-145-1)

true

true

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

EthSwtSpi: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtSpiSequenceName: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \* requiresSymbolicNameValue = true EthSwtSpiAccessSynchronous: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.9: EthSwt SPI Interaction**

— AUTOSAR CONFIDENTIAL —

SpiSequence: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+destination

SpiSequenceId: EcucIntegerParamDef symbolicNameValue = true

max = 255

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

+parameter

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** EthSwtSpiSequenceName [ECUC\_EthSwt\_00035]

**Description** Reference to a Spi sequence configuration container.

**Type** Symbolic name reference to SpiSequence

true

true

**Multiplicity**

**Multiplicity**

**Value**

**Class**

<span id="page-147-0"></span>**10.1.17 EthSwtNvm**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Multiplicity**

**Multiplicity**

**SWS Item** [ECUC\_EthSwt\_00043]

true

**Description** Configuration of one Ethernet Switch Nvm usage in case the module

**Name** EthSwtConfigurationNvmBlockDescriptorRef [ECUC\_EthSwt\_00134]

configuration to store e.g. the port mirror configurations

**Pre-compile time** X All Variants

configuration to store e.g. the learned ARL table

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** – **Post-build time** –

**Description** Reference to the Nvm block description in the Nvm module

**Link time** – **Post-build time** –

**Name** EthSwtTableNvmBlockDescriptorRef [ECUC\_EthSwt\_00044]

**Description** Reference to the Nvm block description in the Nvm module

**Link time** – **Post-build time** –

**Type** Symbolic name reference to NvMBlockDescriptor

true

**Type** Symbolic name reference to NvMBlockDescriptor

false

**Pre-compile time** X All Variants

<span id="page-147-1"></span>requires non volatile memory in the Ecu to store switch configuration.

**Container Name** EthSwtNvm **Parent Container** [EthSwtConfig](#page-95-4)

**Parent Container** [EthSwtNvm](#page-147-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtNvm](#page-147-1)

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

148 of 149

min = 2 max = 65535

+parameter

+destination

+destination

EthSwtNvm: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

<span id="page-148-0"></span>**10.2 Constraints**

[SwtEcucPartitionRef](#page-118-2).c*()*

tion.c*()*

149 of 149

EthSwtTableNvmBlockDescriptorRef: EcucReferenceDef requiresSymbolicNameValue = true

**Figure 10.10: EthSwt Nvm Interaction**

**[SWS\_EthSwt\_CONSTR\_00413]** dThe module will operate as an independent instance in each of the partitions (see [EthSwtEcucPartitionRef](#page-118-2)), means the called

**[SWS\_EthSwt\_CONSTR\_00411]** dThe ECUC partitions referenced by [EthSwtCon](#page-97-1)[figEcucPartitionRef](#page-97-1) shall be a subset of the ECUC partitions referenced by [Eth-](#page-118-2)

**[SWS\_EthSwt\_CONSTR\_00412]** d[EthSwtConfig](#page-95-4), EthCtrlConfig and EthTrcvConfig of one communication channel shall all reference the same ECUC parti-

**[SWS\_EthSwt\_CONSTR\_00438]** dIf [EthSwtEcucPartitionRef](#page-118-2) references one or more ECUC partitions, [EthSwtConfigEcucPartitionRef](#page-97-1) shall have a multiplicity

— AUTOSAR CONFIDENTIAL —

Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

EthSwtConfigurationNvmBlockDescriptorRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference

+reference

of one and reference one of these ECUC partitions as well.c*()*

API will only target the partition it is called in.c*()*

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

NvMNvramBlockIdentifier: EcucIntegerParamDef symbolicNameValue = true

NvMBlockDescriptor: EcucParamConfContainerDef upperMultiplicity = 65536 lowerMultiplicity = 1