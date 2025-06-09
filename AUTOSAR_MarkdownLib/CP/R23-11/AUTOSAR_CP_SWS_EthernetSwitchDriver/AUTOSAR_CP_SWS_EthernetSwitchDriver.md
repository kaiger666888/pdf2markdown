**Document Title** Specification of Ethernet Switch Driver

**Document Change History**

added

errors

5

1 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

• Removed

VLAN definition

• Implemented MACSec

related requirements

• Implemented Derterministic Communication with TSN

• Added 10BASE-T1S support

• Concept 710 (Deterministic

communication with TSN) incorporated

• Remodel EthSwtPort MAC address and

• Clarified return values and development

EthSwtMgmtInfoIndicationTimeout

• Interaction with the Firewall module

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 656

• Support for Ethernet wake on data line

• Modified description of return values in

• Updated the types for ReTaggingVlanId

EthSwt\_DeletePortMirrorConfiguration,

• Possibility to explicitly request or release

• Replace usage of EthTrcv\_ModeType

• Support for 2500 MBit/s Ethernet

• Fix Ethernet Hardware Initialization

• Clarified Port Mirroring concepts.

• Added counter synchronization for

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

cascaded switches

• Changed Document Status from Final to

• Introduced timeout for ARL table entries

EthSwt\_PortLinkStateRequest, EthSwt\_GetMaxFIFOBufferFillLevel

EthSwt\_StoreConfiguration, EthSwt\_ResetConfiguration

and DoubleTaggingVlanId

Ethernet link state added

with the Eth\_ModeType

• Fix service IDs for

• Editorial changes

connection

published

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

2 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

• Restructured VLAN-membership as a port-related configuration parameter

• Introduced configuration of rate policers

• Introduced filter configuration for double

• Introduced configuration of minimum

• Introduced Types to read HW- statistic by List pointer; reorganized interfaces to

• Introduced Compensation of Ethernet

• Add / update elements to describe MAC

• Added testing functionality for diagnostic

• Added Possibility to switch off ports and switch instances according to VLAN or

• Introduced interfaces for verification of

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

switch delays for Global Time

interface and physical interface

on ingress side

tagged frames

buffer size for FIFOS

read HW-statistics.

Synchronization

use cases

switch configuration

• Initial Release

3 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

PNC.

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-9-0) 10

[2 Acronyms, abbreviations and definitons](#page-10-0) 11

[3 Related documentation](#page-12-0) 13

[4 Constraints and assumptions](#page-14-0) 15

[5 Dependencies to other modules](#page-17-0) 18

[6 Requirements Tracing](#page-18-0) 19

[7 Functional specification](#page-22-0) 23

[7.1 Ethernet BSW stack](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.1.1 Indexing scheme](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.1.2 Ethernet Switch Port Mirroring](#page-23-1) . . . . . . . . . . . . . . . . . 24 [7.1.3 State Handling](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.1.4 Handling of cable diagnostic](#page-25-0) . . . . . . . . . . . . . . . . . . 26 [7.1.5 Functional Description](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . 26 [7.1.5.1 Learning Phase at Start-up](#page-25-2) . . . . . . . . . . . . . . 26 [7.1.5.2 Frame forwarding process](#page-29-0) . . . . . . . . . . . . . . . 30 [7.1.5.3 Switch Management support](#page-58-0) . . . . . . . . . . . . . 59 [7.1.5.4 Global Time support](#page-60-0) . . . . . . . . . . . . . . . . . . 61

[7.1.5.5 Counter synchronization of Ethernet switches which](#page-60-1)

[7.2 Error Classifications](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [7.2.1 Development Errors](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . 64 [7.2.2 Runtime Errors](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [7.2.3 Transient Faults](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . 66 [7.2.4 Production Errors](#page-65-2) . . . . . . . . . . . . . . . . . . . . . . . . 66 [7.2.5 Extended Production Errors](#page-65-3) . . . . . . . . . . . . . . . . . . . 66

5 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[7.1.5.6 Verification of Configuration](#page-61-0) . . . . . . . . . . . . . . 62 [7.1.5.7 Testing and Diagnostic of Switch Ports](#page-61-1) . . . . . . . . 62 [7.1.5.8 Low Power Mode Support](#page-62-0) . . . . . . . . . . . . . . . 63

[are connected via uplink ports](#page-60-1) . . . . . . . . . . . . . 61

[3.1 Input documents & related standards and norms](#page-12-1) . . . . . . . . . . . . 13 [3.2 Related specification](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[4.1 Constraints](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.2 Assumptions](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.3 Applicability to car domains](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . 17

[2.1 Acronyms and abbreviations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.2 Definitions](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.2.1 Ethernet packet](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.2.2 Ethernet frame](#page-10-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.2.3 Stream](#page-10-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.2.4 Stream identification](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

[8 API specification](#page-67-0) 68

6 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[8.1 Imported types](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [8.2 Type definitions](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [8.2.1 EthSwt\\_StateType](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . . 69 [8.2.2 EthSwt\\_ConfigType](#page-68-2) . . . . . . . . . . . . . . . . . . . . . . . 69 [8.2.3 EthSwt\\_MacLearningType](#page-69-0) . . . . . . . . . . . . . . . . . . . 70 [8.2.4 EthSwt\\_MgmtInfoType](#page-69-1) . . . . . . . . . . . . . . . . . . . . . 70 [8.2.5 EthSwt\\_PortMirrorCfgType](#page-69-2) . . . . . . . . . . . . . . . . . . . 70 [8.2.6 EthSwt\\_PortMirrorStateType](#page-71-0) . . . . . . . . . . . . . . . . . . 72 [8.2.7 EthSwt\\_ReturnType](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . 72 [8.2.8 EthSwt\\_MgmtOwner](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . 73 [8.2.9 EthSwt\\_Mgmt\\_ObjectType](#page-72-1) . . . . . . . . . . . . . . . . . . . 73 [8.2.10 EthSwt\\_MgmtObjectValidType](#page-73-0) . . . . . . . . . . . . . . . . . 74 [8.3 Function definitions](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [8.3.1 EthSwt\\_Init](#page-73-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [8.3.2 EthSwt\\_SetSwitchPortMode](#page-75-0) . . . . . . . . . . . . . . . . . . 76 [8.3.3 EthSwt\\_GetSwitchPortMode](#page-76-0) . . . . . . . . . . . . . . . . . . 77 [8.3.4 EthSwt\\_StartSwitchPortAutoNegotiation](#page-77-0) . . . . . . . . . . . . 78 [8.3.5 EthSwt\\_CheckWakeup](#page-78-0) . . . . . . . . . . . . . . . . . . . . . 79 [8.3.6 EthSwt\\_GetSwitchPortWakeupReason](#page-78-1) . . . . . . . . . . . . 79 [8.3.7 EthSwt\\_GetLinkState](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . 80 [8.3.8 EthSwt\\_GetBaudRate](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . 81 [8.3.9 EthSwt\\_GetDuplexMode](#page-81-0) . . . . . . . . . . . . . . . . . . . . 82 [8.3.10 EthSwt\\_GetPortMacAddr](#page-82-0) . . . . . . . . . . . . . . . . . . . . 83 [8.3.11 EthSwt\\_GetArlTable](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . 84 [8.3.12 EthSwt\\_GetCounterValues](#page-84-0) . . . . . . . . . . . . . . . . . . . 85 [8.3.13 EthSwt\\_GetRxStats](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . . 85 [8.3.14 EthSwt\\_GetTxStats](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . 86 [8.3.15 EthSwt\\_GetTxErrorCounterValues](#page-86-0) . . . . . . . . . . . . . . . 87 [8.3.16 EthSwt\\_GetSwitchReg](#page-86-1) . . . . . . . . . . . . . . . . . . . . . 87 [8.3.17 EthSwt\\_SetSwitchReg](#page-87-0) . . . . . . . . . . . . . . . . . . . . . 88 [8.3.18 EthSwt\\_ReadTrcvRegister](#page-88-0) . . . . . . . . . . . . . . . . . . . 89 [8.3.19 EthSwt\\_WriteTrcvRegister](#page-89-0) . . . . . . . . . . . . . . . . . . . 90 [8.3.20 EthSwt\\_EnableVlan](#page-89-1) . . . . . . . . . . . . . . . . . . . . . . . 90 [8.3.21 EthSwt\\_StoreConfiguration](#page-90-0) . . . . . . . . . . . . . . . . . . . 91 [8.3.22 EthSwt\\_ResetConfiguration](#page-91-0) . . . . . . . . . . . . . . . . . . . 92 [8.3.23 EthSwt\\_SetMacLearningMode](#page-91-1) . . . . . . . . . . . . . . . . . 92 [8.3.24 EthSwt\\_GetMacLearningMode](#page-92-0) . . . . . . . . . . . . . . . . . 93 [8.3.25 EthSwt\\_NvmSingleBlockCallback](#page-93-0) . . . . . . . . . . . . . . . 94 [8.3.26 EthSwt\\_GetVersionInfo](#page-94-0) . . . . . . . . . . . . . . . . . . . . . 95 [8.3.27 EthSwt\\_EthRxProcessFrame](#page-94-1) . . . . . . . . . . . . . . . . . . 95 [8.3.28 EthSwt\\_EthRxFinishedIndication](#page-95-0) . . . . . . . . . . . . . . . . 96 [8.3.29 EthSwt\\_EthTxPrepareFrame](#page-96-0) . . . . . . . . . . . . . . . . . . 97 [8.3.30 EthSwt\\_EthTxAdaptBufferLength](#page-97-0) . . . . . . . . . . . . . . . 98 [8.3.31 EthSwt\\_SetMgmtInfo](#page-97-1) . . . . . . . . . . . . . . . . . . . . . . 98 [8.3.32 EthSwt\\_EthTxProcessFrame](#page-98-0) . . . . . . . . . . . . . . . . . . 99

[8.3.33 EthSwt\\_EthTxFinishedIndication](#page-99-0) . . . . . . . . . . . . . . . . 100 [8.3.34 EthSwt\\_PortEnableTimeStamp](#page-99-1) . . . . . . . . . . . . . . . . . 100 [8.3.35 EthSwt\\_VerifyConfig](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . 101 [8.3.36 EthSwt\\_SetForwardingMode](#page-101-0) . . . . . . . . . . . . . . . . . . 102 [8.3.37 EthSwt\\_GetPortSignalQuality](#page-101-1) . . . . . . . . . . . . . . . . . . 102 [8.3.38 EthSwt\\_GetPortIdentifier](#page-102-0) . . . . . . . . . . . . . . . . . . . . 103 [8.3.39 EthSwt\\_GetSwitchIdentifier](#page-103-0) . . . . . . . . . . . . . . . . . . . 104 [8.3.40 EthSwt\\_WritePortMirrorConfiguration](#page-104-0) . . . . . . . . . . . . . 105 [8.3.41 EthSwt\\_ReadPortMirrorConfiguration](#page-105-0) . . . . . . . . . . . . . 106 [8.3.42 EthSwt\\_DeletePortMirrorConfiguration](#page-106-0) . . . . . . . . . . . . 107 [8.3.43 EthSwt\\_GetPortMirrorState](#page-106-1) . . . . . . . . . . . . . . . . . . . 107 [8.3.44 EthSwt\\_SetPortMirrorState](#page-107-0) . . . . . . . . . . . . . . . . . . . 108 [8.3.45 EthSwt\\_SetPortTestMode](#page-108-0) . . . . . . . . . . . . . . . . . . . . 109 [8.3.46 EthSwt\\_SetPortLoopbackMode](#page-109-0) . . . . . . . . . . . . . . . . 110 [8.3.47 EthSwt\\_SetPortTxMode](#page-109-1) . . . . . . . . . . . . . . . . . . . . . 110 [8.3.48 EthSwt\\_RunPortCableDiagnostic](#page-110-0) . . . . . . . . . . . . . . . 111 [8.3.49 EthSwt\\_GetPortCableDiagnosticsResult](#page-111-0) . . . . . . . . . . . 112 [8.3.50 EthSwt\\_GetCfgDataRaw](#page-112-0) . . . . . . . . . . . . . . . . . . . . 113 [8.3.51 EthSwt\\_GetCfgDataInfo](#page-112-1) . . . . . . . . . . . . . . . . . . . . . 113 [8.3.52 EthSwt\\_PortLinkStateRequest](#page-113-0) . . . . . . . . . . . . . . . . . 114 [8.3.53 EthSwt\\_GetMaxFIFOBufferFillLevel](#page-114-0) . . . . . . . . . . . . . . 115 [8.3.54 EthSwt\\_GetRxMgmtObject](#page-115-0) . . . . . . . . . . . . . . . . . . . 116 [8.3.55 EthSwt\\_GetTxMgmtObject](#page-115-1) . . . . . . . . . . . . . . . . . . . 116 [8.3.56 EthSwt\\_MacSecUpdateSecY](#page-116-0) . . . . . . . . . . . . . . . . . . 117 [8.3.57 EthSwt\\_MacSecUpdateSecYNotification](#page-117-0) . . . . . . . . . . . 118 [8.3.58 EthSwt\\_MacSecInitRxSc](#page-117-1) . . . . . . . . . . . . . . . . . . . . 118 [8.3.59 EthSwt\\_MacSecResetRxSc](#page-118-0) . . . . . . . . . . . . . . . . . . 119 [8.3.60 EthSwt\\_MacSecAddTxSa](#page-118-1) . . . . . . . . . . . . . . . . . . . . 119 [8.3.61 EthSwt\\_MacSecAddTxSaNotification](#page-119-0) . . . . . . . . . . . . . 120 [8.3.62 EthSwt\\_MacSecUpdateTxSa](#page-120-0) . . . . . . . . . . . . . . . . . . 121 [8.3.63 EthSwt\\_MacSecDeleteTxSa](#page-120-1) . . . . . . . . . . . . . . . . . . 121 [8.3.64 EthSwt\\_MacSecAddRxSa](#page-121-0) . . . . . . . . . . . . . . . . . . . 122 [8.3.65 EthSwt\\_MacSecAddRxSaNotification](#page-122-0) . . . . . . . . . . . . . 123 [8.3.66 EthSwt\\_MacSecUpdateRxSa](#page-122-1) . . . . . . . . . . . . . . . . . . 123 [8.3.67 EthSwt\\_MacSecDeleteRxSa](#page-123-0) . . . . . . . . . . . . . . . . . . 124 [8.3.68 EthSwt\\_MacSecGetTxSaNextPn](#page-124-0) . . . . . . . . . . . . . . . . 125 [8.3.69 EthSwt\\_MacSecGetMacSecStats](#page-124-1) . . . . . . . . . . . . . . . 125 [8.3.70 EthSwt\\_MacSecGetMacSecStatsNotification](#page-125-0) . . . . . . . . . 126 [8.3.71 EthSwt\\_MacSecSetControlledPortEnabled](#page-125-1) . . . . . . . . . . 126 [8.3.72 EthSwt\\_ExtractStreamHandleIdx](#page-126-0) . . . . . . . . . . . . . . . . 127 [8.3.73 EthSwt\\_GetStreamHandleIdxStatistics](#page-127-0) . . . . . . . . . . . . 128 [8.3.74 EthSwt\\_SetStreamHandleIdxConfiguration](#page-127-1) . . . . . . . . . . 128 [8.4 Callback notifications](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 129 [8.4.1 EthSwtPersistentConfigurationResultCallback](#page-128-1) . . . . . . . . 129 [8.5 Scheduled functions](#page-128-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 129 [8.5.1 EthSwt\\_MainFunction](#page-128-3) . . . . . . . . . . . . . . . . . . . . . . 129

7 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[8.5.2 EthSwt\\_BackgroundTask](#page-129-0) . . . . . . . . . . . . . . . . . . . . 130 [8.6 Expected interfaces](#page-129-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 130 [8.6.1 Mandatory Interfaces](#page-129-2) . . . . . . . . . . . . . . . . . . . . . . 130 [8.6.2 Optional Interfaces](#page-129-3) . . . . . . . . . . . . . . . . . . . . . . . . 130 [8.6.3 Configurable interfaces](#page-131-0) . . . . . . . . . . . . . . . . . . . . . 132 [8.6.3.1 <EthSwtLinkDownCallout>](#page-131-1) . . . . . . . . . . . . . . 132 [8.6.3.2 <EthSwtLinkUpCallout>](#page-131-2) . . . . . . . . . . . . . . . . 132 [8.6.3.3 <GetCfgDataRawDone>](#page-132-0) . . . . . . . . . . . . . . . . 133

[8.7 Service Interfaces](#page-132-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 133

[9.1 Switch Management support](#page-134-0) . . . . . . . . . . . . . . . . . . . . . . . . 135

[10.1 Containers and configuration parameters](#page-136-1) . . . . . . . . . . . . . . . . . 137 [10.1.1 EthSwt](#page-136-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 137 [10.1.2 EthSwtGeneral](#page-138-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 139 [10.1.3 EthSwtConfig](#page-157-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 158 [10.1.4 EthSwtAtsGroupInstanceTable](#page-160-0) . . . . . . . . . . . . . . . . . 161 [10.1.5 EthSwtAtsGroupInstanceEntry](#page-161-0) . . . . . . . . . . . . . . . . . 162 [10.1.6 EthSwtDemEventParameterRefs](#page-161-1) . . . . . . . . . . . . . . . . 162 [10.1.7 EthSwtMacForwardingTable](#page-162-0) . . . . . . . . . . . . . . . . . . 163 [10.1.8 EthSwtNvm](#page-163-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 164 [10.1.9 EthSwtPSCM](#page-165-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 166 [10.1.10 EthSwtAtsInstanceTable](#page-165-1) . . . . . . . . . . . . . . . . . . . . 166 [10.1.11 EthSwtAtsInstanceEntry](#page-166-0) . . . . . . . . . . . . . . . . . . . . 167 [10.1.12 EthSwtPSFP](#page-168-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 169 [10.1.13 EthSwtFilterMaxSduSizeTable](#page-169-0) . . . . . . . . . . . . . . . . . 170 [10.1.14 EthSwtFilterMaxSduSizeEntry](#page-170-0) . . . . . . . . . . . . . . . . . 171 [10.1.15 EthSwtFlowMeteringTable](#page-171-0) . . . . . . . . . . . . . . . . . . . 172 [10.1.16 EthSwtFlowMeteringEntry](#page-171-1) . . . . . . . . . . . . . . . . . . . 172 [10.1.17 EthSwtStreamFilterTable](#page-174-0) . . . . . . . . . . . . . . . . . . . . 175 [10.1.18 EthSwtStreamFilterEntry](#page-175-0) . . . . . . . . . . . . . . . . . . . . 176 [10.1.19 EthSwtAssignedStreamHandle](#page-179-0) . . . . . . . . . . . . . . . . . 180 [10.1.20 EthSwtStreamGateTable](#page-180-0) . . . . . . . . . . . . . . . . . . . . 181 [10.1.21 EthSwtStreamGateEntry](#page-180-1) . . . . . . . . . . . . . . . . . . . . 181 [10.1.22 EthSwtPort](#page-181-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 182 [10.1.23 EthSwtPortEgress](#page-187-0) . . . . . . . . . . . . . . . . . . . . . . . . 188 [10.1.24 EthSwtPortEgressScheduler](#page-190-0) . . . . . . . . . . . . . . . . . . 191 [10.1.25 EthSwtPortEgressSchedulerPredecessor](#page-191-0) . . . . . . . . . . . 192 [10.1.26 EthSwtPortFifo](#page-192-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 193 [10.1.27 EthSwtPortQueue](#page-193-0) . . . . . . . . . . . . . . . . . . . . . . . . 194 [10.1.28 EthSwtPortEgressQueueTransmissionSelection](#page-195-0) . . . . . . . 196 [10.1.29 EthSwtPortEgressQueueTransmissionSelectionCBSConfig](#page-196-0) . 197 [10.1.30 EthSwtPortShaper](#page-198-0) . . . . . . . . . . . . . . . . . . . . . . . . 199 [10.1.31 EthSwtPortIngress](#page-199-0) . . . . . . . . . . . . . . . . . . . . . . . . 200 [10.1.32 EthSwtPortIngressScheduler](#page-203-0) . . . . . . . . . . . . . . . . . . 204

[9 Sequence diagrams](#page-133-0) 134

[10 Configuration specification](#page-136-0) 137

8 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[10.1.33 EthSwtPortOutboundVlanPriorityAssignment](#page-204-0) . . . . . . . . . 205 [10.1.34 EthSwtPortPolicer](#page-205-0) . . . . . . . . . . . . . . . . . . . . . . . . 206 [10.1.35 EthSwtPortPriorityRegeneration](#page-208-0) . . . . . . . . . . . . . . . . 209 [10.1.36 EthSwtPortPriorityTrafficClassAssignment](#page-209-0) . . . . . . . . . . . 210 [10.1.37 EthSwtSpi](#page-210-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 211 [10.1.38 EthSwtSpiSequence](#page-210-1) . . . . . . . . . . . . . . . . . . . . . . . 211 [10.1.39 EthSwtStreamIdentificationTable](#page-212-0) . . . . . . . . . . . . . . . . 213 [10.1.40 EthSwtStreamIdentificationEntry](#page-214-0) . . . . . . . . . . . . . . . . 215 [10.1.41 EthSwtStreamFilterAction](#page-216-0) . . . . . . . . . . . . . . . . . . . . 217 [10.1.42 EthSwtStreamFilterActionDestinationPortModification](#page-217-0) . . . . 218 [10.1.43 EthSwtStreamFilterActionVlanModification](#page-218-0) . . . . . . . . . . 219 [10.1.44 EthSwtStreamFilterRule](#page-219-0) . . . . . . . . . . . . . . . . . . . . . 220 [10.1.45 EthSwtStreamFilterIPDestAddress](#page-223-0) . . . . . . . . . . . . . . . 224 [10.1.46 EthSwtStreamFilterIPSrcAddress](#page-224-0) . . . . . . . . . . . . . . . 225 [10.1.47 EthSwtStreamFilterMACDestAddress](#page-225-0) . . . . . . . . . . . . . 226 [10.1.48 EthSwtStreamFilterMACSrcAddress](#page-226-0) . . . . . . . . . . . . . . 227 [10.1.49 EthSwtStreamFilterTcpDestPort](#page-227-0) . . . . . . . . . . . . . . . . 228 [10.1.50 EthSwtStreamFilterTcpSrcPort](#page-228-0) . . . . . . . . . . . . . . . . . 229 [10.1.51 EthSwtStreamFilterUdpDestPort](#page-229-0) . . . . . . . . . . . . . . . . 230 [10.1.52 EthSwtStreamFilterUdpSrcPort](#page-230-0) . . . . . . . . . . . . . . . . . 231 [10.1.53 EthSwtVlanMembership](#page-231-0) . . . . . . . . . . . . . . . . . . . . . 232 [10.1.54 EthSwtVlanMembershipPortRefEntry](#page-231-1) . . . . . . . . . . . . . 232 [10.2 Constraints](#page-233-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 234

[A Change History](#page-235-0) 236

[lease R22-11](#page-235-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 236 [A.1.1 Added Specification Items in R22-11](#page-235-2) . . . . . . . . . . . . . . 236 [A.1.2 Changed Specification Items in R22-11](#page-237-0) . . . . . . . . . . . . 238 [A.1.3 Deleted Specification Items in R22-11](#page-241-0) . . . . . . . . . . . . . 242 [A.1.4 Added Constraints in R22-11](#page-241-1) . . . . . . . . . . . . . . . . . . 242 [A.1.5 Changed Constraints in R22-11](#page-241-2) . . . . . . . . . . . . . . . . 242 [A.1.6 Deleted Constraints in R22-11](#page-241-3) . . . . . . . . . . . . . . . . . 242

[lease R23-11](#page-241-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 242 [A.2.1 Added Specification Items in R23-11](#page-241-5) . . . . . . . . . . . . . . 242 [A.2.2 Changed Specification Items in R23-11](#page-242-0) . . . . . . . . . . . . 243 [A.2.3 Deleted Specification Items in R23-11](#page-243-0) . . . . . . . . . . . . . 244 [A.2.4 Added Constraints in R23-11](#page-243-1) . . . . . . . . . . . . . . . . . . 244 [A.2.5 Changed Constraints in R23-11](#page-243-2) . . . . . . . . . . . . . . . . 244 [A.2.6 Deleted Constraints in R23-11](#page-244-0) . . . . . . . . . . . . . . . . . 245

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-235-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-241-4)

9 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-9-0"></span>**1 Introduction and functional overview**

This indicates the main task of the Ethernet Switch Driver:

a configuration parameter of the Ethernet Interface.

done via the Ethernet Driver [\[4\]](#page-12-5) or the SPI driver [\[5\]](#page-12-6).

to the Communication Hardware Abstraction.

technology in a uniform manner.

In the AUTOSAR Layered Software Architecture [\[1\]](#page-12-2), the Ethernet Switch Driver belongs

Provide to the upper layers (e.g. Ethernet Interface [\[2\]](#page-12-3)) a hardware independent interface comprising a switch with several ports. This interface shall be uniform for all Ethernet switches. Thus, the upper layers may access the underlying communication

A single Ethernet Switch Driver module supports only one type of switch hardware. The Ethernet physical layer ports are configured by the Ethernet Transceiver Driver[\[3\]](#page-12-4). The Ethernet Switch Driver's prefix generates a unique namespace. The Ethernet Interface can access different Ethernet controller types using different Ethernet Switch Drivers using this prefix. The decision which driver to use to access a particular transceiver is

[Figure](#page-9-1) [1.1](#page-9-1) depicts the lower part of the Ethernet stack. Accesses via an SPI- and MII/MDIO-Hardware-Interface for switch specific configuration or functions are directly

<span id="page-9-1"></span>**Figure 1.1: Ethernet Switch Driver in layer architecture**

10 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

provided by Ethernet controllers to access Ethernet

<span id="page-10-0"></span>**2 Acronyms, abbreviations and definitons**

DEM Diagnostic Event Manager module EcuM ECU State Manager module

MDIO Management Data Input/Output

OA TC10 Open Alliance TC10 specification (see [\[7\]](#page-12-8))

Eth Ethernet Controller Driver (AUTOSAR BSW module) EthIf Ethernet Interface (AUTOSAR BSW module)

EthTrcv Ethernet Transceiver Driver (AUTOSAR BSW module) MII Media Independent Interface (standardized interface

**Definition:** An "Ethernet packet" is an on-wire format defined by [\[8,](#page-12-9) IEEE Std 802.3- 2022] which includes the following parts: Preamble (7 bytes), SFD (start frame delim-

**Definition:** An "Ethernet frame" is on-wire format defined [\[8,](#page-12-9) IEEE Std 802.3-2022] which includes the following parts: MAC destination address field (6 bytes), MAC source address field (6 bytes), Type field (2 bytes), MAC client data field (inlcude optional Q-Tag (4 bytes)) (up to 1982 bytes), optional PAD (padding bytes), FCS (frame

**Definition:** A "stream" represent multiple Ethernet frames which are grouped by

11 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

transceivers)

<span id="page-10-1"></span>**2.1 Acronyms and abbreviations**

<span id="page-10-2"></span>**2.2 Definitions**

<span id="page-10-3"></span>**2.2.1 Ethernet packet**

<span id="page-10-4"></span>**2.2.2 Ethernet frame**

check sequence, 4 bytes)

<span id="page-10-5"></span>**2.2.3 Stream**

iter, 1 byte), Ethernet frame (up to 2000 bytes))

similar frame attributes (e.g. MAC source address)

Acronym / Abbreviation: Description:

The glossary below includes acronyms, abbreviations and definitions relevant to the Ethernet Switch Driver module that are not included in the [\[6,](#page-12-7) AUTOSAR glossary].

**Definition:** The term "Stream identification" is derived from [\[9,](#page-12-10) IEEE Std 802.1Q-2022] and represent the functionality to identify received Ethernet frames based on a particular set of frame attributes. Frames carrying different sets of frame attributes can

12 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-11-0"></span>**2.2.4 Stream identification**

only be identified with a single stream

<span id="page-12-0"></span>**3 Related documentation**

<span id="page-12-2"></span>[1] Layered Software Architecture

<span id="page-12-3"></span>[2] Specification of Ethernet Interface

<span id="page-12-5"></span>[4] Specification of Ethernet Driver

<span id="page-12-7"></span>[6] Glossary

<span id="page-12-9"></span>[8] IEEE 802.3-2022

<span id="page-12-6"></span>[5] Specification of SPI Handler/Driver

AUTOSAR\_FO\_TR\_Glossary

<https://www.ieee802.org/3/>

Bridges and Bridged Networks <https://ieeexplore.ieee.org/>

AUTOSAR\_CP\_SRS\_Ethernet

Bridges and Bridged Networks <https://ieeexplore.ieee.org/>

<https://ieeexplore.ieee.org/>

<span id="page-12-11"></span>[10] General Specification of Basic Software Modules

<span id="page-12-12"></span>[11] Requirements on Ethernet Support in AUTOSAR

<span id="page-12-13"></span>[12] General Requirements on Basic Software Modules

Frame Replication and Elimination for Reliability

<span id="page-12-16"></span>[15] Specification of Time Synchronization over Ethernet AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SRS\_BSWGeneral

AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-12-4"></span>[3] Specification of Ethernet Transceiver Driver

AUTOSAR\_CP\_SWS\_EthernetDriver

AUTOSAR\_CP\_SWS\_SPIHandlerDriver

<span id="page-12-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-12-8"></span>[7] OPEN Sleep/Wake-up Specification for Automotive Ethernet <http://www.opensig.org/Automotive-Ethernet-Specifications/>

<span id="page-12-10"></span>[9] IEEE 802.1Q-2022 - IEEE Standard for Local and Metropolitan Area Network -

<span id="page-12-14"></span>[13] IEEE 802.1Q-2018 - IEEE Standard for Local and Metropolitan Area Network -

<span id="page-12-15"></span>[14] IEEE 802.1CB-2017 - IEEE Standard for Local and Metropolitan Area Network -

13 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-13-1"></span>[16] Specification of NVRAM Manager

<span id="page-13-0"></span>**3.2 Related specification**

AUTOSAR\_CP\_SWS\_NVRAMManager

AUTOSAR provides a General Specification on Basic Software [\[10,](#page-12-11)

Thus, the specifications [SWS\_BSWGeneral] [\[10\]](#page-12-11), SRS\_Ethernet [\[11\]](#page-12-12) shall be consid-

14 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

SWS\_BSWGeneral] which is also valid for Ethernet Switch Driver.

ered as additional and required specification for Ethernet Switch Driver.

<span id="page-14-0"></span>**4 Constraints and assumptions**

The following constraints have to be considered:

cution. The execution must not be pre-empted by itself.

forwarding processing steps are covered by AUTOSAR:

<span id="page-14-2"></span>IEEE specified bridge execution order Coverage by AUTOSAR

Frame Type Acceptance filter ([Q]:6.9 f)) covered (see [paragraph](#page-31-0) [7.1.5.2.1\)](#page-31-0)

Priority Code Point Decoding ([Q]:6.9.3) "derivation of priority" covered (see

Priority Regeneration ([Q]:6.9.4) covered (see [paragraph](#page-33-0) [7.1.5.2.2\)](#page-33-0)

5

15 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

• The Ethernet switch driver module is only able to handle a single thread of exe-

• The implementation is limited to 10Mbit/s, 100MBit/s and 1000Mbit/s Ethernet bandwidth and to PHYs connected via (gigabit) Media Independent Interface

• External MACPHY connected with an Ethernet switch over SPI are not supported.

• The Ethernet switch driver support only passive stream identification. Active stream identification is not supported and therefore features like frame replica-

• Stream identification is considered in the out-facing. Thus, stream identification

• The Ethernet switch driver support only a subset of the IEEE specified forwarding process in an Ethernet switch. [Table](#page-14-2) [4.1](#page-14-2) give an overview which IEEE specfied

n/a

"Port-based VLAN Classification" covered

(see [paragraph](#page-31-0) [7.1.5.2.1\)](#page-31-0)

covered (see [paragraph](#page-31-0) [7.1.5.2.1\)](#page-31-0)

[paragraph](#page-31-0) [7.1.5.2.1\)](#page-31-0)

• The Ethernet switch driver do only support VLAN-aware Ethernet switches

<span id="page-14-1"></span>**4.1 Constraints**

(xMII).

filter mechanism)

classification ([Q]:6.12)

Function(s) ([CB]:9.1.1.5)

tion are not supported

is applied only at ingress side

Default priority assignment ([AC]:13.1) n/a

support of the EISS ([Q]:6.9.1) n/a

Ingress VID translation ([Q]:6.9 f)) n/a

Placeholder FRER functionality n/a

Placeholder MacSEC (incl. corresponding

Port-based VLAN Classification ([Q]:6.9 d))

XOR Port-and-Protocol-based VLAN

Outfacing Input Stream Identification

covered (see [paragraph](#page-47-1) [7.1.5.2.7\)](#page-47-1)

covered (see [paragraph](#page-47-1) [7.1.5.2.7\)](#page-47-1)

covered (see [paragraph](#page-53-0) [7.1.5.2.9\)](#page-53-0)

untagged" (see [paragraph](#page-58-1) [7.1.5.2.10\)](#page-58-1)

n/a (note: only passive stream identification

4

Ingress filtering ([Q]:8.6.2) covered (see [paragraph](#page-39-0) [7.1.5.2.4\)](#page-39-0) Frame filtering ([Q]:8.6.3) covered (see [paragraph](#page-46-0) [7.1.5.2.5\)](#page-46-0) Egress filtering ([Q]:8.6.4) covered (see [paragraph](#page-47-0) [7.1.5.2.6\)](#page-47-0)

Maximum SDU Size Filtering ([Q]:8.6.5.3.1) covered (see [paragraph](#page-47-1) [7.1.5.2.7\)](#page-47-1) Stream Gating ([Q]:8.6.5.4) covered (see [paragraph](#page-47-1) [7.1.5.2.7\)](#page-47-1) Flow metering ([Q]:8.6.5.5) covered (see [paragraph](#page-47-1) [7.1.5.2.7\)](#page-47-1)

Queuing frames ([Q]:8.6.6) covered (see [paragraph](#page-53-0) [7.1.5.2.9\)](#page-53-0)

Priority Code Point Encoding ([Q]:6.9.3) covered (see [paragraph](#page-58-1) [7.1.5.2.10\)](#page-58-1)

support of the EISS ([Q]:6.9.2) covered "VLAN forwarding tagged or

n/a

**Table 4.1: AUTOSAR coverage of IEEE specified bridge execution order**

• Depending on the Ethernet hardware, it may become necessary that implementations deviate from API specifications in respect to the asynchronous/synchronous

16 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

n/a

n/a

is supported)

Infacing Output Stream Identification

Stream filtering ([Q]:8.6.5.3) (selection

ATS Eligibility Time Assignment

Function(s) ([CB]:9.1.1.4)

Function(s) ([CB]:9.1.1.3)

queuing management

classification mechanism)

<span id="page-15-0"></span>**4.2 Assumptions**

behavior.

Infacing Input Stream Identification

Outfacing Output Stream Identification

Shapers and Transmission selection and

Placeholder MacSEC (incl. corresponding

Placeholder FRER functionality n/a

Egress VID translation ([Q]:6.9 g)) n/a

The following assumptions have to be considered

Active topology enforcement ([Q]:8.6.1) n/a

Function(s) ([CB]:9.1.1.2)

process)

9([Q]:8.6.5.6)

<span id="page-16-0"></span>**4.3 Applicability to car domains**

use cases, i.e. for low data rates.

The Ethernet BSW stack is intended to be used wherever high data rates are required but no hard real-time is required. Of course, it can also be used for less-demanding

17 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-17-0"></span>**5 Dependencies to other modules**

Modules that use the Ethernet Switch Driver module:

Modules used by the Ethernet Switch Driver module:

but requires their preceding initialization.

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

18 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

In case of an SPI interface access to SPI module is necessary.

[\[SWS\\_EthSwt\\_91041\]](#page-127-2) [\[SWS\\_EthSwt\\_91042\]](#page-127-3)

[\[SWS\\_EthSwt\\_00006\]](#page-73-3) [\[SWS\\_EthSwt\\_00007\]](#page-74-0) [\[SWS\\_EthSwt\\_00008\]](#page-74-1) [\[SWS\\_EthSwt\\_00011\]](#page-74-2)

[\[SWS\\_EthSwt\\_00099\]](#page-23-3) [\[SWS\\_EthSwt\\_00130\]](#page-23-4)

[\[SWS\\_EthSwt\\_00099\]](#page-23-3) [\[SWS\\_EthSwt\\_00130\]](#page-23-4)

[\[SWS\\_EthSwt\\_00022\]](#page-76-1) [\[SWS\\_EthSwt\\_00029\]](#page-77-1) [\[SWS\\_EthSwt\\_00035\]](#page-77-2) [\[SWS\\_EthSwt\\_00042\]](#page-80-1) [\[SWS\\_EthSwt\\_00049\]](#page-81-1) [\[SWS\\_EthSwt\\_00056\]](#page-82-1) [\[SWS\\_EthSwt\\_00058\]](#page-94-2) [\[SWS\\_EthSwt\\_00090\]](#page-90-1) [\[SWS\\_EthSwt\\_00095\]](#page-91-2) [\[SWS\\_EthSwt\\_00124\]](#page-94-3) [\[SWS\\_EthSwt\\_00129\]](#page-94-4) [\[SWS\\_EthSwt\\_00177\]](#page-90-2) [\[SWS\\_EthSwt\\_00186\]](#page-92-1) [\[SWS\\_EthSwt\\_00191\]](#page-93-1) [\[SWS\\_EthSwt\\_00202\]](#page-85-1) [\[SWS\\_EthSwt\\_00210\]](#page-87-1) [\[SWS\\_EthSwt\\_00215\]](#page-88-1) [\[SWS\\_EthSwt\\_00220\]](#page-88-2) [\[SWS\\_EthSwt\\_00225\]](#page-89-2) [\[SWS\\_EthSwt\\_00229\]](#page-83-1) [\[SWS\\_EthSwt\\_00230\]](#page-82-2) [\[SWS\\_EthSwt\\_00240\]](#page-59-0) [\[SWS\\_EthSwt\\_00243\]](#page-60-2) [\[SWS\\_EthSwt\\_00249\]](#page-95-1) [\[SWS\\_EthSwt\\_00253\]](#page-96-1) [\[SWS\\_EthSwt\\_00257\]](#page-96-2) [\[SWS\\_EthSwt\\_00261\]](#page-97-2) [\[SWS\\_EthSwt\\_00264\]](#page-98-1) [\[SWS\\_EthSwt\\_00268\]](#page-98-2) [\[SWS\\_EthSwt\\_00273\]](#page-99-2) [\[SWS\\_EthSwt\\_00287\]](#page-100-1) [\[SWS\\_EthSwt\\_00291\]](#page-101-2) [\[SWS\\_EthSwt\\_00297\]](#page-102-1) [\[SWS\\_EthSwt\\_00303\]](#page-103-1) [\[SWS\\_EthSwt\\_00308\]](#page-103-2) [\[SWS\\_EthSwt\\_00312\]](#page-104-1) [\[SWS\\_EthSwt\\_00317\]](#page-105-1) [\[SWS\\_EthSwt\\_00322\]](#page-107-1) [\[SWS\\_EthSwt\\_00327\]](#page-108-1) [\[SWS\\_EthSwt\\_00332\]](#page-108-2) [\[SWS\\_EthSwt\\_00338\]](#page-109-2) [\[SWS\\_EthSwt\\_00344\]](#page-110-1) [\[SWS\\_EthSwt\\_00350\]](#page-111-1) [\[SWS\\_EthSwt\\_00362\]](#page-85-2) [\[SWS\\_EthSwt\\_00370\]](#page-86-2) [\[SWS\\_EthSwt\\_00379\]](#page-100-2) [\[SWS\\_EthSwt\\_00403\]](#page-112-2) [\[SWS\\_EthSwt\\_00405\]](#page-113-1) [\[SWS\\_EthSwt\\_00427\]](#page-106-2) [\[SWS\\_EthSwt\\_00432\]](#page-115-2) [\[SWS\\_EthSwt\\_00441\]](#page-78-2) [\[SWS\\_EthSwt\\_00443\]](#page-79-1)

[\[SWS\\_EthSwt\\_00009\]](#page-63-1) [\[SWS\\_EthSwt\\_00154\]](#page-64-0) [\[SWS\\_EthSwt\\_00156\]](#page-63-2) [\[SWS\\_EthSwt\\_00157\]](#page-63-3)

[\[SWS\\_EthSwt\\_00386\]](#page-64-1) [\[SWS\\_EthSwt\\_00387\]](#page-64-2) [\[SWS\\_EthSwt\\_00389\]](#page-64-3) [\[SWS\\_EthSwt\\_00390\]](#page-64-4) [\[SWS\\_EthSwt\\_00391\]](#page-64-5) [\[SWS\\_EthSwt\\_00392\]](#page-64-6)

[\[SWS\\_EthSwt\\_00180\]](#page-23-5)

[\[SWS\\_EthSwt\\_00131\]](#page-23-2)

[\[SWS\\_EthSwt\\_00393\]](#page-64-7)

[\[SWS\\_EthSwt\\_91043\]](#page-126-1)

[\[SWS\\_EthSwt\\_00131\]](#page-23-2)

<span id="page-18-0"></span>**6 Requirements Tracing**

<span id="page-18-9"></span>**[FO\_RS\_Fw\_00011]** Hardware-Accelerated Filtering Support

<span id="page-18-4"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-18-8"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-18-1"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software shall

<span id="page-18-2"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software shall

<span id="page-18-6"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-18-3"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-18-5"></span>**[SRS\_BSW\_00347]** A Naming seperation of different

place

<span id="page-18-7"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

Modules shall check passed API

instances of BSW drivers shall be in

Modules shall allow the enabling/ disabling of detection and reporting of

5

19 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

parameters for validity

development errors.

pre-compile-time

**Requirement Description Satisfied by**

version and identification information

provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

provide a hardware abstraction layer

component that is not required in the ECU shall be configurable at

able to initialize variables and hardware in a separate initialization

The following tables reference the requirements specified in [\[11\]](#page-12-12) as well as [\[12\]](#page-12-13) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document.

[\[SWS\\_EthSwt\\_00009\]](#page-63-1) [\[SWS\\_EthSwt\\_00128\]](#page-93-2) [\[SWS\\_EthSwt\\_00154\]](#page-64-0) [\[SWS\\_EthSwt\\_00156\]](#page-63-2) [\[SWS\\_EthSwt\\_00157\]](#page-63-3) [\[SWS\\_EthSwt\\_00164\]](#page-63-4)

[\[SWS\\_EthSwt\\_00016\]](#page-74-3) [\[SWS\\_EthSwt\\_00164\]](#page-63-4)

[\[SWS\\_EthSwt\\_00120\]](#page-23-6) [\[SWS\\_EthSwt\\_00154\]](#page-64-0) [\[SWS\\_EthSwt\\_00156\]](#page-63-2) [\[SWS\\_EthSwt\\_00157\]](#page-63-3)

[\[SWS\\_EthSwt\\_00114\]](#page-128-4) [\[SWS\\_EthSwt\\_00115\]](#page-128-5)

[\[SWS\\_EthSwt\\_00060\]](#page-82-3) [\[SWS\\_EthSwt\\_00061\]](#page-29-1) [\[SWS\\_EthSwt\\_00086\]](#page-90-3) [\[SWS\\_EthSwt\\_00087\]](#page-28-0) [\[SWS\\_EthSwt\\_00091\]](#page-91-3) [\[SWS\\_EthSwt\\_00092\]](#page-28-1) [\[SWS\\_EthSwt\\_00098\]](#page-130-0) [\[SWS\\_EthSwt\\_00111\]](#page-83-2) [\[SWS\\_EthSwt\\_00117\]](#page-131-3) [\[SWS\\_EthSwt\\_00118\]](#page-131-4) [\[SWS\\_EthSwt\\_00125\]](#page-93-3) [\[SWS\\_EthSwt\\_00126\]](#page-93-4) [\[SWS\\_EthSwt\\_00127\]](#page-93-5) [\[SWS\\_EthSwt\\_00182\]](#page-91-4) [\[SWS\\_EthSwt\\_00183\]](#page-92-2) [\[SWS\\_EthSwt\\_00187\]](#page-92-3) [\[SWS\\_EthSwt\\_00188\]](#page-92-4) [\[SWS\\_EthSwt\\_00193\]](#page-128-6) [\[SWS\\_EthSwt\\_00194\]](#page-128-7) [\[SWS\\_EthSwt\\_00196\]](#page-93-6) [\[SWS\\_EthSwt\\_00197\]](#page-83-3) [\[SWS\\_EthSwt\\_00203\]](#page-131-5) [\[SWS\\_EthSwt\\_00204\]](#page-132-2) [\[SWS\\_EthSwt\\_00226\]](#page-25-3) [\[SWS\\_EthSwt\\_00227\]](#page-69-3) [\[SWS\\_EthSwt\\_00228\]](#page-83-4)

[\[SWS\\_EthSwt\\_00442\]](#page-79-2) [\[SWS\\_EthSwt\\_91040\]](#page-78-3)

[\[SWS\\_EthSwt\\_00173\]](#page-90-4) [\[SWS\\_EthSwt\\_00233\]](#page-33-1) [\[SWS\\_EthSwt\\_00491\]](#page-51-0) [\[SWS\\_EthSwt\\_00492\]](#page-51-1) [\[SWS\\_EthSwt\\_00493\]](#page-51-2) [\[SWS\\_EthSwt\\_00494\]](#page-51-3) [\[SWS\\_EthSwt\\_00601\]](#page-40-0) [\[SWS\\_EthSwt\\_00602\]](#page-48-0) [\[SWS\\_EthSwt\\_00604\]](#page-48-1) [\[SWS\\_EthSwt\\_00605\]](#page-49-0) [\[SWS\\_EthSwt\\_00606\]](#page-49-1) [\[SWS\\_EthSwt\\_00607\]](#page-50-0) [\[SWS\\_EthSwt\\_00608\]](#page-50-1) [\[SWS\\_EthSwt\\_00609\]](#page-51-4)

[\[SWS\\_EthSwt\\_CONSTR\\_00489\]](#page-50-2) [\[SWS\\_EthSwt\\_CONSTR\\_00602\]](#page-48-2) [\[SWS\\_EthSwt\\_CONSTR\\_00603\]](#page-49-2)

[\[SWS\\_EthSwt\\_00180\]](#page-23-5)

[\[SWS\\_EthSwt\\_00098\]](#page-130-0)

[\[SWS\\_EthSwt\\_00395\]](#page-66-0)

[\[SWS\\_EthSwt\\_00165\]](#page-68-3)

[\[SWS\\_EthSwt\\_00123\]](#page-68-4)

[\[SWS\\_EthSwt\\_00180\]](#page-23-5)

[\[SWS\\_EthSwt\\_00235\]](#page-83-5)

4

<span id="page-19-4"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_EthSwt\\_00001\]](#page-63-5) [\[SWS\\_EthSwt\\_00113\]](#page-65-4)

<span id="page-19-2"></span>**[SRS\_Eth\_00087]** Semi-Static Auto-Configuration [\[SWS\\_EthSwt\\_00031\]](#page-77-3) [\[SWS\\_EthSwt\\_00032\]](#page-77-4)

<span id="page-19-3"></span>**[SRS\_Eth\_00114]** Ethernet Switch Filtering and Policing [\[SWS\\_EthSwt\\_00134\]](#page-41-0) [\[SWS\\_EthSwt\\_00172\]](#page-89-3)

5

20 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Requirement Description Satisfied by**

Modules shall not return specific development error codes via the API

configuration and conditions for

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

instances of BSW modules shall be

allowed to be called from task bodies provided by the BSW Scheduler

specifications shall list all configuration parameter dependencies

detecting an error

<span id="page-19-1"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-19-5"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-19-7"></span>**[SRS\_BSW\_00395]** The Basic Software Module

<span id="page-19-6"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

<span id="page-19-0"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

done

<span id="page-19-9"></span>**[SRS\_BSW\_00433]** Main processing functions are only

<span id="page-19-8"></span>**[SRS\_Eth\_00107]** The Ethernet Transceiver Driver shall

reason.

support access to the wake up

<span id="page-19-10"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall report wake-up reasons

[\[SWS\\_EthSwt\\_00018\]](#page-75-1) [\[SWS\\_EthSwt\\_00019\]](#page-75-2) [\[SWS\\_EthSwt\\_00023\]](#page-76-2) [\[SWS\\_EthSwt\\_00025\]](#page-76-3) [\[SWS\\_EthSwt\\_00026\]](#page-76-4) [\[SWS\\_EthSwt\\_00038\]](#page-80-2) [\[SWS\\_EthSwt\\_00044\]](#page-80-3) [\[SWS\\_EthSwt\\_00045\]](#page-81-2) [\[SWS\\_EthSwt\\_00051\]](#page-81-3) [\[SWS\\_EthSwt\\_00052\]](#page-82-4) [\[SWS\\_EthSwt\\_00098\]](#page-130-0) [\[SWS\\_EthSwt\\_00154\]](#page-64-0) [\[SWS\\_EthSwt\\_00156\]](#page-63-2) [\[SWS\\_EthSwt\\_00157\]](#page-63-3) [\[SWS\\_EthSwt\\_00164\]](#page-63-4) [\[SWS\\_EthSwt\\_00217\]](#page-88-3) [\[SWS\\_EthSwt\\_00222\]](#page-89-4) [\[SWS\\_EthSwt\\_00398\]](#page-75-3) [\[SWS\\_EthSwt\\_00440\]](#page-78-4) [\[SWS\\_EthSwt\\_91003\]](#page-78-5)

[\[SWS\\_EthSwt\\_00098\]](#page-130-0) [\[SWS\\_EthSwt\\_00117\]](#page-131-3) [\[SWS\\_EthSwt\\_00118\]](#page-131-4) [\[SWS\\_EthSwt\\_00154\]](#page-64-0) [\[SWS\\_EthSwt\\_00203\]](#page-131-5) [\[SWS\\_EthSwt\\_00204\]](#page-132-2) [\[SWS\\_EthSwt\\_00430\]](#page-115-3) [\[SWS\\_EthSwt\\_00431\]](#page-115-4)

[\[SWS\\_EthSwt\\_00207\]](#page-87-2) [\[SWS\\_EthSwt\\_00211\]](#page-87-3) [\[SWS\\_EthSwt\\_00212\]](#page-87-4) [\[SWS\\_EthSwt\\_00216\]](#page-88-4) [\[SWS\\_EthSwt\\_00217\]](#page-88-3) [\[SWS\\_EthSwt\\_00221\]](#page-89-5)

[\[SWS\\_EthSwt\\_00134\]](#page-41-0) [\[SWS\\_EthSwt\\_00135\]](#page-42-0) [\[SWS\\_EthSwt\\_00172\]](#page-89-3) [\[SWS\\_EthSwt\\_00173\]](#page-90-4) [\[SWS\\_EthSwt\\_00178\]](#page-34-0) [\[SWS\\_EthSwt\\_00179\]](#page-45-0) [\[SWS\\_EthSwt\\_00234\]](#page-56-0) [\[SWS\\_EthSwt\\_00455\]](#page-44-0) [\[SWS\\_EthSwt\\_00460\]](#page-46-1) [\[SWS\\_EthSwt\\_00461\]](#page-46-2) [\[SWS\\_EthSwt\\_00462\]](#page-47-2) [\[SWS\\_EthSwt\\_00463\]](#page-47-3) [\[SWS\\_EthSwt\\_00611\]](#page-32-0) [\[SWS\\_EthSwt\\_00612\]](#page-33-2)

[\[SWS\\_EthSwt\\_00091\]](#page-91-3) [\[SWS\\_EthSwt\\_00092\]](#page-28-1) [\[SWS\\_EthSwt\\_00098\]](#page-130-0) [\[SWS\\_EthSwt\\_00125\]](#page-93-3) [\[SWS\\_EthSwt\\_00126\]](#page-93-4) [\[SWS\\_EthSwt\\_00127\]](#page-93-5) [\[SWS\\_EthSwt\\_00182\]](#page-91-4) [\[SWS\\_EthSwt\\_00183\]](#page-92-2) [\[SWS\\_EthSwt\\_00192\]](#page-130-1) [\[SWS\\_EthSwt\\_00193\]](#page-128-6) [\[SWS\\_EthSwt\\_00194\]](#page-128-7) [\[SWS\\_EthSwt\\_00196\]](#page-93-6)

[\[SWS\\_EthSwt\\_00305\]](#page-103-3) [\[SWS\\_EthSwt\\_00309\]](#page-104-2) [\[SWS\\_EthSwt\\_00313\]](#page-105-2) [\[SWS\\_EthSwt\\_00318\]](#page-107-2) [\[SWS\\_EthSwt\\_00323\]](#page-108-3) [\[SWS\\_EthSwt\\_00328\]](#page-108-4) [\[SWS\\_EthSwt\\_00334\]](#page-109-3) [\[SWS\\_EthSwt\\_00340\]](#page-110-2) [\[SWS\\_EthSwt\\_00346\]](#page-111-2) [\[SWS\\_EthSwt\\_00416\]](#page-24-1) [\[SWS\\_EthSwt\\_00417\]](#page-24-2) [\[SWS\\_EthSwt\\_00418\]](#page-24-3) [\[SWS\\_EthSwt\\_00419\]](#page-24-4) [\[SWS\\_EthSwt\\_00420\]](#page-24-5) [\[SWS\\_EthSwt\\_00421\]](#page-74-4) [\[SWS\\_EthSwt\\_00422\]](#page-74-5) [\[SWS\\_EthSwt\\_00424\]](#page-104-3) [\[SWS\\_EthSwt\\_00425\]](#page-106-3) [\[SWS\\_EthSwt\\_00426\]](#page-106-4) [\[SWS\\_EthSwt\\_91014\]](#page-101-3) [\[SWS\\_EthSwt\\_91015\]](#page-102-4) [\[SWS\\_EthSwt\\_91016\]](#page-103-4) [\[SWS\\_EthSwt\\_91017\]](#page-69-4) [\[SWS\\_EthSwt\\_91018\]](#page-104-4) [\[SWS\\_EthSwt\\_91019\]](#page-105-3) [\[SWS\\_EthSwt\\_91020\]](#page-71-2) [\[SWS\\_EthSwt\\_91021\]](#page-106-5) [\[SWS\\_EthSwt\\_91022\]](#page-107-3) [\[SWS\\_EthSwt\\_91023\]](#page-109-4) [\[SWS\\_EthSwt\\_91024\]](#page-109-5) [\[SWS\\_EthSwt\\_91025\]](#page-111-3) [\[SWS\\_EthSwt\\_91029\]](#page-108-5) [\[SWS\\_EthSwt\\_91030\]](#page-112-3) [\[SWS\\_EthSwt\\_91031\]](#page-112-4)

[\[SWS\\_EthSwt\\_00222\]](#page-89-4)

[\[SWS\\_EthSwt\\_00613\]](#page-58-3)

[\[SWS\\_EthSwt\\_91032\]](#page-132-3)

[\[SWS\\_EthSwt\\_CONSTR\\_00452\]](#page-32-1) [\[SWS\\_EthSwt\\_CONSTR\\_00453\]](#page-32-2) [\[SWS\\_EthSwt\\_CONSTR\\_00454\]](#page-32-3) [\[SWS\\_EthSwt\\_CONSTR\\_00457\]](#page-45-1) [\[SWS\\_EthSwt\\_CONSTR\\_00495\]](#page-55-1)

4

<span id="page-20-4"></span>**[SRS\_Eth\_00119]** Access to hardware status of ports [\[SWS\\_EthSwt\\_00037\]](#page-79-3) [\[SWS\\_EthSwt\\_00038\]](#page-80-2)

<span id="page-20-5"></span>**[SRS\_Eth\_00120]** Hardware access via MII and/or SPI [\[SWS\\_EthSwt\\_00098\]](#page-130-0) [\[SWS\\_EthSwt\\_00206\]](#page-86-3)

<span id="page-20-2"></span>**[SRS\_Eth\_00121]** Configuration of forwarding rules [\[SWS\\_EthSwt\\_00132\]](#page-58-2) [\[SWS\\_EthSwt\\_00133\]](#page-55-0)

<span id="page-20-1"></span>**[SRS\_Eth\_00122]** Persistent storage of configurations [\[SWS\\_EthSwt\\_00086\]](#page-90-3) [\[SWS\\_EthSwt\\_00087\]](#page-28-0)

<span id="page-20-0"></span>**[SRS\_Eth\_00123]** Testing and diagnostic of switch ports [\[SWS\\_EthSwt\\_00293\]](#page-102-2) [\[SWS\\_EthSwt\\_00299\]](#page-102-3)

5

21 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Requirement Description Satisfied by**

EthTrcv module(s)

<span id="page-20-3"></span>**[SRS\_Eth\_00118]** Transparent interface to underlying

[\[SWS\\_EthSwt\\_00098\]](#page-130-0) [\[SWS\\_EthSwt\\_00240\]](#page-59-0) [\[SWS\\_EthSwt\\_00241\]](#page-59-1) [\[SWS\\_EthSwt\\_00242\]](#page-59-2) [\[SWS\\_EthSwt\\_00243\]](#page-60-2) [\[SWS\\_EthSwt\\_00245\]](#page-60-3) [\[SWS\\_EthSwt\\_00378\]](#page-60-4) [\[SWS\\_EthSwt\\_91002\]](#page-69-5) [\[SWS\\_EthSwt\\_91004\]](#page-94-5) [\[SWS\\_EthSwt\\_91005\]](#page-95-2) [\[SWS\\_EthSwt\\_91006\]](#page-96-3) [\[SWS\\_EthSwt\\_91007\]](#page-97-3) [\[SWS\\_EthSwt\\_91008\]](#page-97-4) [\[SWS\\_EthSwt\\_91009\]](#page-98-3) [\[SWS\\_EthSwt\\_91010\]](#page-99-3) [\[SWS\\_EthSwt\\_91028\]](#page-99-4)

[\[SWS\\_EthSwt\\_00292\]](#page-61-2) [\[SWS\\_EthSwt\\_91012\]](#page-100-3)

[\[SWS\\_EthSwt\\_00106\]](#page-84-2) [\[SWS\\_EthSwt\\_00198\]](#page-84-3) [\[SWS\\_EthSwt\\_00199\]](#page-85-3) [\[SWS\\_EthSwt\\_00231\]](#page-84-4) [\[SWS\\_EthSwt\\_00372\]](#page-85-4) [\[SWS\\_EthSwt\\_00373\]](#page-86-4) [\[SWS\\_EthSwt\\_91000\]](#page-86-5) [\[SWS\\_EthSwt\\_91001\]](#page-85-5)

[\[SWS\\_EthSwt\\_00469\]](#page-35-2) [\[SWS\\_EthSwt\\_00471\]](#page-35-3) [\[SWS\\_EthSwt\\_00472\]](#page-36-0) [\[SWS\\_EthSwt\\_00475\]](#page-36-1) [\[SWS\\_EthSwt\\_00476\]](#page-37-0) [\[SWS\\_EthSwt\\_00477\]](#page-37-1) [\[SWS\\_EthSwt\\_00478\]](#page-37-2) [\[SWS\\_EthSwt\\_00479\]](#page-37-3) [\[SWS\\_EthSwt\\_00480\]](#page-38-0) [\[SWS\\_EthSwt\\_00481\]](#page-38-1) [\[SWS\\_EthSwt\\_00482\]](#page-38-2) [\[SWS\\_EthSwt\\_00483\]](#page-38-3) [\[SWS\\_EthSwt\\_00484\]](#page-38-4) [\[SWS\\_EthSwt\\_00486\]](#page-38-5) [\[SWS\\_EthSwt\\_00487\]](#page-39-1) [\[SWS\\_EthSwt\\_00610\]](#page-39-2)

[\[SWS\\_EthSwt\\_00613\]](#page-58-3) [\[SWS\\_EthSwt\\_00614\]](#page-34-2)

[\[SWS\\_EthSwt\\_CONSTR\\_00464\]](#page-34-1) [\[SWS\\_EthSwt\\_CONSTR\\_00468\]](#page-35-4) [\[SWS\\_EthSwt\\_CONSTR\\_00470\]](#page-35-5) [\[SWS\\_EthSwt\\_CONSTR\\_00485\]](#page-38-6)

[\[SWS\\_EthSwt\\_00613\]](#page-58-3)

[\[SWS\\_EthSwt\\_91013\]](#page-101-4)

4

**Requirement Description Satisfied by**

support switch frame management

provide statistic counter values per

<span id="page-21-1"></span>**[SRS\_Eth\_00178]** Ethernet Switch Stream Identification [\[SWS\\_EthSwt\\_00465\]](#page-35-0) [\[SWS\\_EthSwt\\_00467\]](#page-35-1)

**Table 6.1: RequirementsTracing**

22 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-21-3"></span>**[SRS\_Eth\_00125]** The Ethernet Switch Driver shall

<span id="page-21-4"></span>**[SRS\_Eth\_00126]** Independent reset of host ECU and switch hardware

<span id="page-21-5"></span>**[SRS\_Eth\_00128]** The Ethernet Switch Driver shall

port

<span id="page-21-2"></span>**[SRS\_Eth\_00179]** Ethernet Switch Transmission

<span id="page-21-0"></span>**[SRS\_Eth\_00180]** Ethernet Switch port scheduling of egress queues

Selection Algorithm

<span id="page-22-0"></span>**7 Functional specification**

Ethernet BSW modules also form a layered software stack.

[chapter](#page-136-0) [10](#page-136-0) in some parts has to be written to the switch device.

As part of the AUTOSAR Layered Software Architecture according to [Figure](#page-22-2) [7.1,](#page-22-2) the

[Figure](#page-22-2) [7.1](#page-22-2) depicts the basic Ethernet BSW stack. The EthIf module accesses several switches using one or more Ethernet Switch Driver modules. The role of the Ethernet transceiver driver is to configure and control the physical layer ports (PHY) integrated into or connected to a switch. Whereas, the role of the Ethernet switch driver is the configuration and control of the switch. In case the Ethernet interface wants to access a PHY, it has to use the APIs of the switch driver which forward the API call to the

By separating the transceiver driver from the switch driver, different hardware architectures will be supported. In HW-Variant 1, the PHYs are separate devices from different vendors. They are connected via MII and MDIO to a switch which is integrated into a microcontroller. In HW-Variant 2, the switch has integrated PHYs. In HW-Variant 3, the microcontroller can control the switch via MDIO or SPI and the switch has three external PHYs which can be controlled via MDIO. In this case, different Ethernet transceiver

Please note that the functional behavior of the ingress and egress port of a switch is implemented in hardware in the switch devices (see [\[13\]](#page-12-14)). Thus, the configuration from

<span id="page-22-2"></span>**Figure 7.1: Basic Structure of the Ethernet BSW stack.(Note: The different hardware**

23 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-22-1"></span>**7.1 Ethernet BSW stack**

addressed transceiver driver.

**variants are alternative setups)**

drivers might occur.

Users of the Ethernet Switch Driver identify switch resources using an indexing scheme

<span id="page-23-7"></span>**Figure 7.2: Ethernet Switch Driver indexing scheme**

<span id="page-23-3"></span>**[SWS\_EthSwt\_00099]** dThe Ethernet Switch Driver shall use a zero-based index to abstract the access for upper software layers.c*[\(SRS\\_BSW\\_00161,](#page-18-1) [SRS\\_BSW\\_00162\)](#page-18-2)*

<span id="page-23-4"></span>**[SWS\_EthSwt\_00130]** dThe SwitchPortIdx is an index for a port at the switch.c

<span id="page-23-6"></span>**[SWS\_EthSwt\_00120]** dThe parameter EthSwtIdx within the configuration shall cor-

<span id="page-23-5"></span>**[SWS\_EthSwt\_00180]** dThe parameter [EthSwtIndex](#page-145-0) shall be used to distinguish different instances of a switch driver module in case the API Det\_ReportError (uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 ErrorId)

<span id="page-23-2"></span>**[SWS\_EthSwt\_00131]** dIn case different Switch devices are used in one ECU, the function names of the different Ethernet Switch drivers must be modified such that no two functions with the same names are generated. It is the responsibility of the user to take care that no two functions with the same names are configured. The names may be extended with a vendor ID or a type ID.c*[\(SRS\\_BSW\\_00003,](#page-18-4) [SRS\\_BSW\\_00347\)](#page-18-5)*

Ethernet switch port mirroring use the common established functionality of the Ethernet switch hardware to mirror traffic of one or more Ethernet switch ports (mirrored port) to a another Ethernet switch port (capture port). The mirroring configuration is given by the port mirror configuration (see [\[SWS\\_EthSwt\\_91017\]](#page-69-4)). The port mirror configuration is set up per Ethernet switch. The configuration is stored persistently by the Ethernet switch driver. Therefore a shadow buffer is used to store the port mirror configura-

24 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

respond to the argument used in the API.c*[\(SRS\\_BSW\\_00413\)](#page-19-0)*

is called.c*[\(SRS\\_BSW\\_00413,](#page-19-0) [SRS\\_BSW\\_00323,](#page-18-3) [SRS\\_BSW\\_00369\)](#page-19-1)*

<span id="page-23-0"></span>**7.1.1 Indexing scheme**

as depicted in [Figure](#page-23-7) [7.2.](#page-23-7)

*[\(SRS\\_BSW\\_00161,](#page-18-1) [SRS\\_BSW\\_00162\)](#page-18-2)*

<span id="page-23-1"></span>**7.1.2 Ethernet Switch Port Mirroring**

tion during runtime and stored persistently according to the NvM storing strategy (e.g. store the shadow buffer persistently upon ECU shutdown). The port mirror configuration could be activated and de-activated, respectively, explicitly via dedicated APIs. The port mirroring is controlled by a dedicated diagnostic CDD with receive diagnostic

<span id="page-24-1"></span>**[SWS\_EthSwt\_00416]** dThe port mirror configuration (see [\[SWS\\_EthSwt\\_91017\]](#page-69-4) ) shall be written to a shadow buffer of the Ethernet switch driver per Ethernet Switch by

<span id="page-24-2"></span>**[SWS\_EthSwt\_00417]** dThe port mirror configuration shall be enabled and disabled, respectively, per Ethernet Switch by calling [EthSwt\\_SetPortMirrorState](#page-107-4). The current state of the stored port mirror configuration shall be stored persistently, to outlast an ECU reset and to restore the port mirroring activities after an ECU reset.c

<span id="page-24-3"></span>**[SWS\_EthSwt\_00418]** dThe stored port mirror configuration shall be marked as "to be deleted" by calling [EthSwt\\_DeletePortMirrorConfiguration](#page-106-6), if the port mirroring of the given Ethernet switch index is disabled (see [\[SWS\\_EthSwt\\_91022\]](#page-107-3). Otherwise the request to delete the port mirror configuration shall be rejected.c*[\(SRS\\_Eth\\_-](#page-20-0)*

**Note:** The shadow buffer is stored persistently according to the NvM storing strategy,

<span id="page-24-4"></span>**[SWS\_EthSwt\_00419]** dThe current port mirroring state shall be returned by calling

<span id="page-24-5"></span>**[SWS\_EthSwt\_00420]** dThe port mirror configuration per Ethernet switch shall be returned by calling [EthSwt\\_ReadPortMirrorConfiguration](#page-105-4).c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

**[SWS\_EthSwt\_00435]** dAll functions apart from [EthSwt\\_SetSwitchPortMode](#page-75-4), [EthSwt\\_GetSwitchPortMode](#page-76-5), [EthSwt\\_StartSwitchPortAutoNegotiation](#page-77-5), [EthSwt\\_GetLinkState](#page-79-4), [EthSwt\\_GetBaudRate](#page-80-4), [EthSwt\\_GetDuplexMode](#page-81-4), [EthSwt\\_ReadTrcvRegister](#page-88-5), [EthSwt\\_WriteTrcvRegister](#page-89-6), [EthSwt\\_Init](#page-73-4), [EthSwt\\_MainFunction](#page-128-8) and [EthSwt\\_BackgroundTask](#page-129-4) may only be called in state

If a function which can only run (succeed with E\_OK) in the states [ETHSWT\\_STATE\\_-](#page-68-6) [PORTINIT\\_COMPLETED](#page-68-6) and [ETHSWT\\_STATE\\_ACTIVE](#page-68-5) is called before state [ETH-](#page-68-6)[SWT\\_STATE\\_PORTINIT\\_COMPLETED](#page-68-6) is reached, the Ethernet switch driver shall raise

**[SWS\_EthSwt\_00436]** d[ETHSWT\\_STATE\\_PORTINIT\\_COMPLETED](#page-68-6) shall be reached

25 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

calling [EthSwt\\_WritePortMirrorConfiguration](#page-104-5).c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

**Note:** One port mirror configuration is maintained per Ethernet switch.

e.g. store the shadow buffer persistently upon ECU shutdown.

[EthSwt\\_GetPortMirrorState](#page-106-7).c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

the runtime error ETHSWT\_INIT\_NOT\_COMPLETED.c*()*

as soon as the port initialization has finished.c*()*

request and forward them to the Ethernet switch driver.

*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

<span id="page-24-0"></span>**7.1.3 State Handling**

[ETHSWT\\_STATE\\_ACTIVE](#page-68-5).

*[00123\)](#page-20-0)*

**Note:** [ETHSWT\\_STATE\\_PORTINIT\\_COMPLETED](#page-68-6) can be reached either by the function

**[SWS\_EthSwt\_00437]** d[ETHSWT\\_STATE\\_ACTIVE](#page-68-5) shall be reached, when the Ether-

**Note:** The initialization of the Ethernet switch takes longer than the initialization of the

Cable diagnostic measurement is triggered by calling [EthSwt\\_RunPortCableDiag](#page-110-3)[nostic](#page-110-3). The current state of the cable diagnostic measurement is polled by calling [EthSwt\\_GetPortCableDiagnosticsResult](#page-111-4). If [EthSwt\\_GetPortCableDiag](#page-111-4)[nosticsResult](#page-111-4) return with other value then ETHTRCV\_CABLEDIAG\_PENDING, then

Its up to the caller to re-trigger cable diagnostic again, if the measurement failed by

**[SWS\_EthSwt\_00428]** dThe cable diagnostic APIs ([EthSwt\\_RunPortCableDiag](#page-110-3)[nostic](#page-110-3), [EthSwt\\_GetPortCableDiagnosticsResult](#page-111-4)) shall only be called for Ethernet switch ports of a Ethernet switch, where the Ethernet switch ports reference an

**Note:** The upper layer is a CDD that triggers the cable diagnostic measurement and maintains the cable diagnostic result. The EthSwt forwards the API calls to the EthTrcv

<span id="page-25-3"></span>**[SWS\_EthSwt\_00226]** dThe switch driver shall support a learning phase which can be

Note: After assembly and initial power-up of the network, three learning phases follow which include MAC-Learning and IP-Address Assignment. Afterwards the learned parameters are stored to one or several non-volatile memories to make them available for subsequent start-ups. This process is shown in [Figure](#page-26-0) [7.3.](#page-26-0) As an example for triggering this process, the DCM receives a diagnostic request via a bus system or a broadcast message in the Ethernet network. This diagnostic request can be forwarded to an SWC which triggers the auto-configuration process. However, the trigger is not

26 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[EthSwt\\_Init](#page-73-4) or by a background task (see [\[SWS\\_EthSwt\\_91104\]](#page-129-5)).

net switch initialization has finished.c*()*

<span id="page-25-0"></span>**7.1.4 Handling of cable diagnostic**

the cable diagnostic has finished.

Ethernet transceiver.c*()*

<span id="page-25-1"></span>**7.1.5 Functional Description**

part of this specification.

<span id="page-25-2"></span>**7.1.5.1 Learning Phase at Start-up**

returning ETHTRCV\_CABLEDIAG\_ERROR.

(see [\[SWS\\_EthSwt\\_00429\]](#page-111-5) and [\[SWS\\_EthSwt\\_00346\]](#page-111-2)).

divided into several sequential steps.c*[\(SRS\\_Eth\\_00087\)](#page-19-2)*

Ethernet switch ports.

<span id="page-26-0"></span>**Figure 7.3: Learning Process**

MAC-Learning (Optional Step): In this phase, messages need to be sent through the network and the switch will learn new MAC addresses (cf. [Figure](#page-27-0) [7.4\)](#page-27-0). These MACaddresses will be stored in addition to predefined addresses, e.g. multicast MAC addresses which are configured during the vehicle network design. If static learning is executed, i.e. MAC address will be persistently stored, it might be possible to add

If software MAC learning is supported by switch hardware and the switch hardware expects an external microcontroller (see Variant 2 and 3 in [Figure](#page-22-2) [7.1\)](#page-22-2), packets with unknown MAC Source Address will be routed to this microcontroller. The MAC learning is done by integration code. It is intentionally not defined where this algorithm is located

27 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

within the AUTOSAR stack as this might need a very time-optimized solution.

dynamically learned entries in the tables.

<span id="page-27-0"></span>**Figure 7.4: MAC-learning within the switch**

IP-Address Assignment: In this phase, ECUs without a predefined IP-address will start to acquire an IP-address via DHCP (cf. [Figure](#page-28-2) [7.5\)](#page-28-2). Thus, these ECUs will run a DHCP-client while the ECU with the switch will run a DHCP server. In order to be able to assign always the same IP-address to a certain node, the DHCP server needs the information at which port the MAC address has been received. This port information can be interpreted as a "domain name" in the internet which is resolved to an IP address using a domain name server (DNS). With this port information the DHCPserver will assign the IP-address according to the IP-Assignment Table to the node. As mentioned above, this allows the assignment of MAC addresses by the Tier 1 and assignment of IP addresses by the OEM. With this mechanism it is also possible to assign different IP addresses to several VLANs at the same port. For this purpose, the IP-Assignment Table needs to be extended with a VLAN-column. Please note that the

28 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

MAC-Learning-Phase can be combined with this phase.

<span id="page-28-2"></span>**Figure 7.5: IP-address assignment via DHCP**

<span id="page-28-0"></span>**[SWS\_EthSwt\_00087]** dThe function [EthSwt\\_StoreConfiguration](#page-90-5) shall request to store the configuration of the learned MAC/Port tables of a switch in a persistent manner. This can be done in two ways: 1.) Reading out the parameters and storing them in the NV-RAM of the host CPU using the NV-RAM manager. 2.) Advising the

In both alternatives [<EthSwtPersistentConfigurationResultCallback>](#page-128-9) shall be invoked if [EthSwtPersistentConfigurationResultCallback](#page-148-0) is configured. In case of storage to switch local NV-RAM, JobResult shall be set to NVM\_REQ\_OK to indicate success or to NVM\_REQ\_NOT\_OK to indicate failure.c*[\(SRS\\_Eth\\_00087,](#page-19-2) [SRS\\_-](#page-20-1)*

<span id="page-28-1"></span>**[SWS\_EthSwt\_00092]** dThe function [EthSwt\\_ResetConfiguration](#page-91-5) shall request to reset the configuration of the learned MAC/Port tables of a switch in a persistent manner. This can be done in two ways: 1.) Overwriting the learned parameters in the

29 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

switch to store the configuration data in its local NV-RAM.

*[Eth\\_00122\)](#page-20-1)*

NV-RAM of the host CPU with preconfigured default values. 2.) Advising the switch to

In both alternatives [<EthSwtPersistentConfigurationResultCallback>](#page-128-9) shall be invoked if [EthSwtPersistentConfigurationResultCallback](#page-148-0) is configured. In case of storage to switch local NV-RAM, JobResult shall be set to NVM\_REQ\_OK to indicate success or to NVM\_REQ\_NOT\_OK to indicate failure.c*[\(SRS\\_Eth\\_00122,](#page-20-1) [SRS\\_-](#page-19-2)*

<span id="page-29-1"></span>**[SWS\_EthSwt\_00061]** dThe function [EthSwt\\_GetPortMacAddr](#page-82-5) shall return the port index over which the given MAC-address is reachable within the indexed switch. If for the PortIdxPtr the maximal possible value (255) is returned the given MAC address cannot be reached via a port of this switch. If multiple ports were found the API returns

<span id="page-29-2"></span>**[SWS\_EthSwt\_00163]** dThe Ethernet Switch driver shall support an API which allows to reset learned parameters like address resolution tables by using the API [EthSwt\\_-](#page-91-5)

**[SWS\_EthSwt\_00407]** dUnused ARL table entries shall be removed from the ARL table after the timeout configured via [EthSwtArlTableEntryTimeout](#page-157-1), if this parame-

As shown in [Figure](#page-30-0) [7.6,](#page-30-0) the Ethernet switch consists of a certain number of Ethernet switch ports. A single physical Ethernet port is logically divided in an ingress port and an egress port. A frame is received by an Ethernet switch port in the role of an ingress port. This frame is processed within the Ethernet switch and most likely forwarded to one or more Ethernet switch ports in the role of an egress port. This process is called the "frame forwarding process". A frame forwarding process considers among others

• An Ethernet frame is typically not forwarded to the Ethernet switch port where it

• A unicast Ethernet frame could be forwarded to exactly one egress port. (Please note, for some reasons (e.g. mirroring or unkown unicast Ethernet frame) a uni-

• A multicast Ethernet frame (e.g. SOME/IP-SD offer frame) could be forwarded to

• A broadcast Ethernet frame (e.g. ARP frame) is forwarded to all egress ports

except the Ethernet switch port from where the frame has been received.

Please note: The route of the frame within an Ethernet switch from an ingress port to

30 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

cast Ethernet frame may forwarded to multiple egress ports)

one or multipe egress ports is called "internal frame route".

reset the learned configuration data in its local NV-RAM.

*[Eth\\_00087\)](#page-19-2)*

E\_NOT\_OK.c*[\(SRS\\_Eth\\_00087\)](#page-19-2)*

[ResetConfiguration](#page-91-5).c*()*

the follwoing points:

has been received.

one or more egress ports.

ters is present in the configuration.c*()*

<span id="page-29-0"></span>**7.1.5.2 Frame forwarding process**

P6 P7 P8 P9 P…

Ethernet switch

Frame forwarding process

<span id="page-30-0"></span>P1 P2 P3 P4 P5 P6 P7 P8 P9 P…

**Figure 7.6: Simplified frame forwarding process within an Ethernt switch**

The forwarding process consists of multiple frame processing stages. Some frame processing stages are always performed (e.g. check of VLAN membership ) and some frame processing stages are performed if they are configured (e.g. flow metering). A frame processing stage may qualify a received frame as invalid. Such a frame is discarded and therefore not forwarded to the subsequential frame processing stage. [\[9,](#page-12-10) IEEE Std 802.1Q] specifies the frame forwarding process and particular frame processing stages. [Figure](#page-31-1) [7.7](#page-31-1) shows an overview of the processing stages which are

31 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

P4 P5

VLAN Membership

Rx

Tx

Egress

supported by AUTOSAR (please refer to [section](#page-14-1) [4.1\)](#page-14-1)

Ingress P1

P2 P3

Ethernet switch

P1 P2 P3 P4 P5 P6 P7 P8 P9 P…

**Figure 7.7: Overview of frame processing stages within an Ethernet switch supported**

Most likely Ethernet frames are not modified in an Ethernet switch. Important information which impact the Ethernet frame attributes (e.g. VLAN-ID, priority) are kept in a separate memory section for each Ethernet frame while traveling through the processing stages. In this specification such a section is called "Ethernet frame meta information". If an Ethernet frame arrive at an ingress port, a Ethernet frame meta information is assigned to this Ethernet frame. The Ethernet frame meta information contain important state values (e.g. stream handle id, outbound priority value). Available entries in the Ethernet frame meta information could be updated (e.g. destination port vector, priority). The Ethernet frame meta information is available along the internal frame route. At the very last processing stage all relevant entries of the Ethernet frame meta information which impact the Ethernet frame attributes are written to the

The following chapters describe the behaviour of the supported processing stages.

AUTOSAR Ethernet switches are exclusively VLAN-aware (refer to chapter [section](#page-14-1) [4.1\)](#page-14-1). If an Ethernet frame is received, then an AUTOSAR Ethernet switch ensures the availability of a VLAN-ID and a priority for this Ethernet frame before forwarding to the next processing stage. Therefore the so-called "frame type acceptance filter", "port-based VLAN classification" and "priority-code-point decoding" is performed by an

32 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-31-0"></span>**7.1.5.2.1 Ensure VLAN-ID and priority availability**

Ingress filtering

Stream Identification (optional) Priority-code-point regeneration

Ensure VLAN-ID and priority availability

Egress filtering Frame filtering

Per-stream filtering and policing (optional) Transmission selection algorithm

Priority-code-point encoding and VLAN forwarding (tagged or untagged)

P4 P5 P6 P7 P8 P9 P…

VLAN Membership

Rx

Tx

**by AUTOSAR**

Ethernet frame.

<span id="page-31-1"></span>Egress

Ingress P1

P2 P3

Ethernet switch. The following chapters describe how to ensure VLAN-ID and priority

Ethernet frames carrying a TPID set to 0x8100 are considered as tagged Ethernet frames, i.e. they carry a VLAN-tag. For Ethernet frames which are received without an VLAN-tag, a specific Ethernet switch handling could be configured via the AUTOSAR

• Drop all untagged Ethernet frames at ingress side of the Ethernet port where the

• Tag all untagged Ethernet frames at ingress side with a default VLAN and default

Note: The handling of untagged Ethernet frames by the Ethernet switch is expected to be performed before all other modifications of the VLAN (e.g. VLAN modification). This applies also for the VLAN priority handling, which is expected to be performed before

Basically, an Ethernet switch tag all Ethernet frames internally for its internal processing with hardware specific default value for a VLAN-tag. This hardware specific default value can be overwritten via [EthSwtPortIngressDefaultVlan](#page-199-1) and [EthSwtPort-](#page-199-2)

<span id="page-32-1"></span>**[SWS\_EthSwt\_CONSTR\_00452]**{DRAFT} dIf [EthSwtPortIngressDefaultVlan](#page-199-1) and [EthSwtPortIngressDefaultPriority](#page-199-2) for a particular Ethernet port is available, then the default VLAN and the default priority of this hardware Ethernet switch

<span id="page-32-2"></span>**[SWS\_EthSwt\_CONSTR\_00453]**{DRAFT} dA configuration of an ingress port shall be rejected as invalid, where [EthSwtPortIngressDropUntagged](#page-200-0) is set to TRUE, and the parameters [EthSwtPortIngressDefaultVlan](#page-199-1) and [EthSwtPortIngressDe](#page-199-2)[faultPriority](#page-199-2) are configured (multiplicity of both parameters are 0).c*[\(SRS\\_Eth\\_-](#page-20-2)*

<span id="page-32-0"></span>**[SWS\_EthSwt\_00611]**{DRAFT} dIf parameter [EthSwtPortIngressDropUntagged](#page-200-0) of an specific ingress port is set to TRUE and a Ethernet frame without a VLAN-tag (untagged Ethernet frame) is received at this specific ingress port, then this Ethernet

<span id="page-32-3"></span>**[SWS\_EthSwt\_CONSTR\_00454]**{DRAFT} dA configuration of an specific ingress port shall either have both parameters [EthSwtPortIngressDefaultVlan](#page-199-1) and [EthSwt-](#page-199-2)[PortIngressDefaultPriority](#page-199-2) configured or none of them.c*[\(SRS\\_Eth\\_00121\)](#page-20-2)*

33 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Implementation Hint:** A VLAN-tag consist of a VLAN-ID and the VLAN priority.

There are two ways to handle untagged Ethernet frames at ingress side:

a Traffic Class assignement (see subsequential chapters) is done.

port shall be configured with the available values.c*[\(SRS\\_Eth\\_00121\)](#page-20-2)*

[IngressDefaultPriority](#page-199-2) per Ethernet switch port

frame shall be dropped.c*[\(SRS\\_Eth\\_00121\)](#page-20-2)*

**7.1.5.2.1.1 Handling of untagged Ethernet frames**

availability.

Ethernet switch driver.

VLAN priority.

*[00121\)](#page-20-2)*

Ethernet frame was received

<span id="page-33-2"></span>**[SWS\_EthSwt\_00612]**{DRAFT} dIf parameter [EthSwtPortIngressDropUntagged](#page-200-0) of an specific ingress port is set to FALSE, the parameters [EthSwtPortIngressDe](#page-199-1)[faultVlan](#page-199-1) and [EthSwtPortIngressDefaultPriority](#page-199-2) are configured and a Ethernet frame without a VLAN-tag (untagged Ethernet frame) is received at this specific ingress port, then the default vlan and default priority shall be assigend to this Ethernet frame and handled for further processing by the Ethernet switch.c*[\(SRS\\_Eth\\_00121\)](#page-20-2)*

Note: If a Ethernet frame shall be sent without a VLAN-tag (untagged Ethernet frame) of a specific VLAN-ID and on a particular egress port, then EthSwtVlanForwardingType of this VLAN-ID at this Ethernet port need to be set to ETHSWT\_SENT\_UN-

AUTOSAR support to configure the handling for so-called "double tagged" Ethernet frames per Ethernet switch. Double tagged Ethernet frames contain two VLAN-tags. The first tag is called "S-TAG" (service provider tag) and the second tag is called "C-TAG" (customer tag). Per default the forwarding of double tagged frames is supported. In the forwarding process the S-TAG is considered. For some use cases it is necessary to avoid handdling of such Ethernet frames. Therefore a boolean parameter [EthSwt-](#page-158-0)[DropDoubleTagged](#page-158-0) is available. The Ethernet Switch Driver supports a configuration of dropping double tagged frames via the configuration parameter [EthSwtDropDou](#page-158-0)[bleTagged](#page-158-0), if the Ethernet switch hardware supports dropping of double tagged Eth-

<span id="page-33-1"></span>**[SWS\_EthSwt\_00233]** dIf parameter [EthSwtDropDoubleTagged](#page-158-0) is set to TRUE, double tagged Ethernet frames shall be dropped independent on which Ethernet switch

Note: Dropping of double tagged Ethernet frames depend on the configuration of the

If an Ethernet frame pass the processing stage to ensure VLAN-ID and priority availability, then the co-called "priority regeneration" is performed. This processing step is mandatory and will always be executed. The PCP-field (priority code point) within an VLAN-tag of an received Ethernet frame can be modified at an ingress port of an Ethernet switch. For this purpose a so-called priority regeneration table has to be defined:

**0 1 2 3 4 5 6 7**

0 1 2 3 4 5 6 7

**Table 7.1: In this table, the "Ingress PCP" is mapped to the "Regenerated PCP".**

34 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

TAGGED (see [subparagraph](#page-39-3) [7.1.5.2.4.1\)](#page-39-3)

ernet frames.

TPID for the outer VLAN-tag.

**Priority Regeneration Table**

**Ingress PCP**

Regenerated PCP

<span id="page-33-0"></span>**7.1.5.2.2 Priority-Code-Point-Regeneration**

**7.1.5.2.1.2 Handling of double tagged Ethernet frames**

port this Ethernet frame has been received.c*[\(SRS\\_Eth\\_00114\)](#page-19-3)*

<span id="page-34-0"></span>**[SWS\_EthSwt\_00178]**{OBSOLETE} dReplaced by [\[SWS\\_EthSwt\\_00614\]](#page-34-2). The switch configuration shall support the configuration how the PCP field of incoming Ethernet frames will be modified before they are forwarded to the egress port, i.e. a priority regeneration table can be configured (Please refer to [EthSwtPortPriorityRegener](#page-208-1)[ation](#page-208-1),[EthSwtPortPriorityRegenerationIngressPCP](#page-208-2) and [EthSwtPortPri-](#page-208-3)

<span id="page-34-2"></span>**[SWS\_EthSwt\_00614]**{DRAFT} dIf an Ethernet frame is forwarded within an Ethernet switch, then the Ethernet switch shall perform a PCP regeneration for the PCP of this Ethernet frame by considering the configured priority regeneration table (see [EthSwtPortPriorityRegeneration](#page-208-1),[EthSwtPortPriorityRegen](#page-208-2)[erationIngressPCP](#page-208-2) and [EthSwtPortPriorityRegenerationRegenerated-](#page-208-3)[Priority](#page-208-3)) available at the [EthSwtPortIngress](#page-199-3), where this Ethernet frame was

Please note: If no modification is required, than the PCP ingress and PCP regenerated

If an Ethernet frame pass the "priority-code-point regeneration" than a so-called "stream identification" could be performed by an Ethernet switch, if this processing stage is configured. Otherwise the Ethernet switch forward the Ethernet frame to the

[\[14,](#page-12-15) IEEE Std 802.1CB] defines stream identification. A stream identification is the mandatory pre-condition to perform "per-stream filtering and policing" in a later processing stage. The stream identification function is used to identify a Ethernet frame according particular Ethernet frame attributes. If the Ethernet frame match, then a so-called "stream handle id" is assigned to the Ethernet frame. Therefore the stream handle id is added to Ethernet frame meta information. If the Ethernet frame reaches the processing stage "per-stream filtering and policing", then this stream handle id is used to find a corresponding [EthSwtStreamFilterEntry](#page-175-1) to perform e.g. a flow

If the Ethernet switch HW supports this feature, then it can be configured by using the sub container [EthSwtStreamIdentificationTable](#page-212-1). [EthSwtStreamIden](#page-212-1)[tificationTable](#page-212-1) represents a table, where multipe [EthSwtStreamIdentifica](#page-214-1)[tionEntry](#page-214-1)s form an ordered list. Each entry represents an stream identification definition. The stream identification definition applies to streams within an Ethernet switch. Ethernet frames (i.e. streams) are received by an ingress port. A stream identification could be defined in dependency of ingress ports or independent of ingress ports. Therefore a stream identification could reference 0...n ingress ports ([EthSwtPort-](#page-199-3)

<span id="page-34-1"></span>**[SWS\_EthSwt\_CONSTR\_00464]**{DRAFT} dIf an [EthSwtStreamIdentificatio](#page-214-1)[nEntry](#page-214-1) is configured, then it shall be possible that this [EthSwtStreamIdentifi-](#page-214-1)

35 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[orityRegenerationRegeneratedPriority](#page-208-3).c*[\(SRS\\_Eth\\_00121\)](#page-20-2)*

received.c*[\(SRS\\_Eth\\_00180\)](#page-21-0)*

should have the same value.

metering.

[Ingress](#page-199-3)).

**7.1.5.2.3 Stream identification**

next processing stage "ingress filtering".

[cationEntry](#page-214-1) could reference none, one or multiple ingress via [EthSwtStreamI-](#page-215-0)

<span id="page-35-0"></span>**[SWS\_EthSwt\_00465]**{DRAFT} dIf an [EthSwtStreamIdentificationEntry](#page-214-1) references one or multiple ingress ports, then the stream identification shall be processed

<span id="page-35-1"></span>**[SWS\_EthSwt\_00467]**{DRAFT} dIf an [EthSwtStreamIdentificationEntry](#page-214-1) references no ingress ports, then the stream identification shall be processed for all

<span id="page-35-4"></span>**[SWS\_EthSwt\_CONSTR\_00468]**{DRAFT} dIf a configured [EthSwtStreamIdenti](#page-214-1)[ficationEntry](#page-214-1) references an [EthSwtPortIngress](#page-199-3), then this stream identification definition shall reference the same [EthSwtPortIngress](#page-199-3) exclusively one time.c

The configuration of an [EthSwtStreamIdentificationEntry](#page-214-1) which references ingress ports define the dependency between an [EthSwtStreamIdentificatio](#page-214-1)[nEntry](#page-214-1) and the stream route of a received Ethernet frame (i.e. stream) within an

<span id="page-35-2"></span>**[SWS\_EthSwt\_00469]**{DRAFT} dIf an Ethernet frame (i.e stream) has been received, then the stream identification shall be processed by configured [EthSwtStreamIden-](#page-214-1)

Multiple [EthSwtStreamIdentificationEntry](#page-214-1)s are configured as an ordered list of an [EthSwtStreamIdentificationTable](#page-212-1). The position within the ordered list is defined with the configured value of [EthSwtStreamIdentificationPosition](#page-214-2). The list is processed in ascending order by the Ethernet switch. As soon as the first [EthSwtStreamIdentificationEntry](#page-214-1) matches, the Ethernet switch will threat this Ethernet frame according to the configuration that is associated with this [EthSwt-](#page-214-1)[StreamIdentificationEntry](#page-214-1). Subsequential [EthSwtStreamIdentificatio](#page-214-1)[nEntry](#page-214-1)s of the odered list will not be applied. In case a received Ethernet frame does not match any of the [EthSwtStreamIdentificationEntry](#page-214-1)s, the Ethernet frame

<span id="page-35-5"></span>**[SWS\_EthSwt\_CONSTR\_00470]**{DRAFT} dEvery [EthSwtStreamIdentifica](#page-214-1)[tionEntry](#page-214-1) shall have a unique position value configured via [EthSwtStreamI](#page-214-2)[dentificationPosition](#page-214-2). The value shall start with 0 and continue in ascending order with no gaps for each subsequential [EthSwtStreamIdentificationEntry](#page-214-1).c

Note: The position value forms a ordered list of [EthSwtStreamIdentificatio-](#page-214-1)

<span id="page-35-3"></span>**[SWS\_EthSwt\_00471]**{DRAFT} dIf a Ethernet frame (i.e stream) has been received, then the Ethernet switch shall check for a matching [EthSwtStreamIdentifica](#page-214-1)[tionEntry](#page-214-1) in ascending order according the [EthSwtStreamIdentificationPo-](#page-214-2)

36 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Ethernet switch. Therefore this stream route is called the "internal stream route".

[tificationEntry](#page-214-1) where the internal stream route match.c*[\(SRS\\_Eth\\_00178\)](#page-21-1)*

for streams received via any of the referencing ingress ports.c*[\(SRS\\_Eth\\_00178\)](#page-21-1)*

[dentificationIngressPortRef](#page-215-0).c*[\(SRS\\_Eth\\_00178\)](#page-21-1)*

streams received via any ingress port.c*[\(SRS\\_Eth\\_00178\)](#page-21-1)*

will be forwarded to the next frame processing stage.

*[\(SRS\\_Eth\\_00178\)](#page-21-1)*

*[\(SRS\\_Eth\\_00178\)](#page-21-1)*

[nEntry](#page-214-1)s

[sition](#page-214-2), starting with [EthSwtStreamIdentificationPosition](#page-214-2) configured with

<span id="page-36-0"></span>**[SWS\_EthSwt\_00472]**{DRAFT} dIf a received Ethernet frame (i.e stream) does not match any [EthSwtStreamIdentificationEntry](#page-214-1)s, the Ethernet frame shall be forwarded to the next frame processing stage without applying any further stream identi-

An [EthSwtStreamIdentificationEntry](#page-214-1) consist of the [EthSwtStreamFilter-](#page-219-1)[Rule](#page-219-1) (multiplicity 1) a [EthSwtStreamHandleAssignment](#page-214-3) (multiplicity 1) and addi-

The elements of an [EthSwtStreamIdentificationEntry](#page-214-1) define the filter rules and filter actions. The order to perform the stream identification (apply filter rules,

<span id="page-36-1"></span>**[SWS\_EthSwt\_00475]**{DRAFT} dIf a Ethernet frame (i.e. stream) has been received and the internal stream route match to a configured [EthSwtStreamIdentifica](#page-214-1)[tionEntry](#page-214-1), then this stream identification shall be processed in the following order:

2. If the [EthSwtStreamFilterRule](#page-219-1) identifies a match, the configured stream handle id (see [EthSwtStreamHandleAssignment](#page-214-3)) shall be added to the Ethernet frame meta information and, if [EthSwtStreamFilterAction](#page-216-1) is config-

• It is implementation specific in which processing stage a configured [EthSwt-](#page-216-1)[StreamFilterAction](#page-216-1) is performed. For example, if the filter action [EthSwt-](#page-216-2)[StreamFilterActionDropFrame](#page-216-2) set to TRUE and a stream is identified, then it makes sense to immediatly drop the Ethernet frame and abort the forwarding process. But if the filter action is configured to [EthSwtStreamFilterAction-](#page-217-1)[DestinationPortModification](#page-217-1), then the action should be considered after

• If a filter rule is empty (no filter rule primitves configured (see [subparagraph](#page-37-4) [7.1.5.2.3.1\)](#page-37-4)), then the Ethernet frame (i.e. stream) pass this filter per default. Thus, the configured stream handle id (see [EthSwtStreamHandleAssign](#page-214-3)[ment](#page-214-3)) is added to the Ethernet frame meta information. The stream processing

An [EthSwtStreamIdentificationEntry](#page-214-1) is considered as an empty stream identification definition, where none of the optional elements are defined. Thus, incoming Ethernet frames which match the internal stream route of an empty stream identification definition, always idenfied as match of this [EthSwtStreamIdentificationEn-](#page-214-1)

37 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

tionally of the optional element [EthSwtStreamFilterAction](#page-216-1).

perform filter actions and further stream handling) is statically defined.

value 0.c*[\(SRS\\_Eth\\_00178\)](#page-21-1)*

c*[\(SRS\\_Eth\\_00178\)](#page-21-1)*

[try](#page-214-1) per default.

Note:

fication handling.c*[\(SRS\\_Eth\\_00178\)](#page-21-1)*

1. Apply the [EthSwtStreamFilterRule](#page-219-1)

egress filtering is finalized.

proceed with the "ingress filtering"

ured, consider the filter action to be performed

<span id="page-37-0"></span>**[SWS\_EthSwt\_00476]**{DRAFT} dA configured [EthSwtStreamIdentificatio](#page-214-1)[nEntry](#page-214-1) where no optional elements are configured, shall be considered as empty stream identification, where incoming Ethernet frames always pass.c*[\(SRS\\_Eth\\_00178\)](#page-21-1)*

An [EthSwtStreamIdentificationEntry](#page-214-1) has always a filter rule configured ([Eth-](#page-219-1)[SwtStreamFilterRule](#page-219-1)). [EthSwtStreamFilterRule](#page-219-1) defines which parts of a received Ethernet frame are considered for the filtering (e.g. MAC source address, IP destination address a.s.o). The [EthSwtStreamFilterRule](#page-219-1) could contain multiple filter rules. One particular filter rule (e.g. [EthSwtStreamFilterMACDestAddress](#page-225-1))

<span id="page-37-1"></span>**[SWS\_EthSwt\_00477]**{DRAFT} dIf an [EthSwtStreamFilterRule](#page-219-1) have multiple filter rule primitives configured (e.g. [EthSwtStreamFilterMACSrcAddress](#page-226-1) and [EthSwtStreamFilterVlanId](#page-220-0)), then the filter rule primitives shall be considered as

Note: A received Ethernet frame (i.e. stream) matches the filter, if all configured filter rule primitives are matches. E.g. if [EthSwtStreamFilterMACSrcAddress](#page-226-1) and [EthSwtStreamFilterVlanId](#page-220-0) is configured, then a stream matches, if the source MAC address AND the VLAN-ID match the defined values. A stream where for example only the [EthSwtStreamFilterMACSrcAddress](#page-226-1) matches is considered as NOT

<span id="page-37-2"></span>**[SWS\_EthSwt\_00478]**{DRAFT} dIf a Ethernet frame (i.e. stream) has been received, the internal stream route for this Ethernet frame matches to an configured [EthSwt-](#page-214-1)[StreamIdentificationEntry](#page-214-1), the [EthSwtStreamFilterRule](#page-219-1) of this [EthSwt-](#page-214-1)[StreamIdentificationEntry](#page-214-1) have filter rule primitives configured (e.g. [EthSwt-](#page-226-1)[StreamFilterMACSrcAddress](#page-226-1) and [EthSwtStreamFilterVlanId](#page-220-0)) and the Ethernet frame matches all configured filter rule primitives, then this Ethernet frame shall

<span id="page-37-3"></span>**[SWS\_EthSwt\_00479]**{DRAFT} dIf an Ethernet frame (i.e. stream) has been received, the internal stream route for this Ethernet frame matches to an configured [EthSwt-](#page-214-1)[StreamIdentificationEntry](#page-214-1) and a particular filter rule primitive in the [EthSwt-](#page-219-1)[StreamFilterRule](#page-219-1) of this entry is not configured, then this filter rule primitive shall

Note: Not configured filter rule primitives within an existing [EthSwtStreamFilter-](#page-219-1)[Rule](#page-219-1) are called "wildcard filter rule primitives". In order to qualify an Ethernet frame (i.e. stream) as matching stream, an Ethernet frame must match all filter rule primitives, as all filter rule primitives are AND-linked. Therefore, an empty [EthSwtStreamFil](#page-219-1)[terRule](#page-219-1), i.e. without any filter rule primitives configured, will match every received Ethernet frame where the internal frame route of Ethernet frame match to configura-

38 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-37-4"></span>**7.1.5.2.3.1 Stream identification and filter rules**

is called a "filter rule primitive".

matching Ethernet frame.

AND-linked filter rules.c*[\(SRS\\_Eth\\_00178\)](#page-21-1)*

be qualified as matching stream.c*[\(SRS\\_Eth\\_00178\)](#page-21-1)*

be considered as matching filter rule primitive.c*[\(SRS\\_Eth\\_00178\)](#page-21-1)*

tion of the according [EthSwtStreamIdentificationEntry](#page-214-1).

**7.1.5.2.3.2 Stream identification and filter action**

[EthSwtStreamIdentificationEntry](#page-214-1).

*[\(SRS\\_Eth\\_00178\)](#page-21-1)*

blocked.c*[\(SRS\\_Eth\\_00178\)](#page-21-1)*

the according egress port(s).

[tionEgressPortRef](#page-218-3).c*[\(SRS\\_Eth\\_00178\)](#page-21-1)*

An [EthSwtStreamIdentificationEntry](#page-214-1) could define a filter action ([EthSwt-](#page-216-1)[StreamFilterAction](#page-216-1)). The filter action describe the expected behaviour, if a matching stream has been detected. A filter action always refer to the filter rule of the same

<span id="page-38-0"></span>**[SWS\_EthSwt\_00480]**{DRAFT} dIf a Ethernet frame (i.e. stream) has been qualified as matching stream and an [EthSwtStreamFilterAction](#page-216-1) is configured, then this

<span id="page-38-1"></span>**[SWS\_EthSwt\_00481]**{DRAFT} dIf a filter action is applied on a Ethernet frame (i.e. stream) and the corresponding [EthSwtStreamFilterAction](#page-216-1) has [EthSwtStream-](#page-216-2)[FilterActionDropFrame](#page-216-2) set to TRUE, then this Ethernet frame shall be dropped.c

<span id="page-38-2"></span>**[SWS\_EthSwt\_00482]**{DRAFT} dIf a filter action is applied on a Ethernet frame (i.e. stream) and the corresponding [EthSwtStreamFilterAction](#page-216-1) [EthSwtStreamFil](#page-216-3)[terActionBlockSource](#page-216-3) set to TRUE, then this Ethernet frame and all sub sequential receptions of Ethernet frames with the same source MAC address shall be

<span id="page-38-3"></span>**[SWS\_EthSwt\_00483]**{DRAFT} dIf a filter action is applied on a Ethernet frame (i.e. stream) and the corresponding [EthSwtStreamFilterAction](#page-216-1) has an [EthSwt-](#page-218-1)[StreamFilterActionVlanModification](#page-218-1) configured, then the VLAN-ID of this Ethernet frame shall be modified with the configured VLAN-ID given by [EthSwt-](#page-218-2)

An Ethernet switch determine the egress destination of an Ethernet frame within the forwarding process. An egress destination for an Ethernet frame could include one or multiple destination ports (egress ports). This egress destination could be modified if [EthSwtStreamFilterActionDestinationPortModification](#page-217-1) is configured. The egress destination which is used for the modification is configured as reference to

<span id="page-38-4"></span>**[SWS\_EthSwt\_00484]**{DRAFT} dIf a filter action [EthSwtStreamFilterAction-](#page-217-1)[DestinationPortModification](#page-217-1) is configured, then the egress destination which is used for the modification shall be determined according the configured references to egress ports via [EthSwtStreamFilterActionDestinationPortModifica-](#page-218-3)

<span id="page-38-6"></span>**[SWS\_EthSwt\_CONSTR\_00485]**{DRAFT} dIf a filter action [EthSwtStreamFilter-](#page-217-1)[ActionDestinationPortModification](#page-217-1) is configured, then this [EthSwtStream-](#page-217-1)[FilterActionDestinationPortModification](#page-217-1) shall reference the same [Eth-](#page-187-1)[SwtPortEgress](#page-187-1) via [EthSwtStreamFilterActionDestinationPortModifi-](#page-218-3)

<span id="page-38-5"></span>**[SWS\_EthSwt\_00486]**{DRAFT} dIf a filter action is applied on a Ethernet frame (i.e. stream), the corresponding [EthSwtStreamFilterAction](#page-216-1) has an [Eth-](#page-217-1)[SwtStreamFilterActionDestinationPortModification](#page-217-1) configured and the

39 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[cationEgressPortRef](#page-218-3) exclusively one time.c*[\(SRS\\_Eth\\_00178\)](#page-21-1)*

[StreamFilterActionVlanModificationVlanId](#page-218-2).c*[\(SRS\\_Eth\\_00178\)](#page-21-1)*

filter action shall be applied on this Ethernet frame.c*[\(SRS\\_Eth\\_00178\)](#page-21-1)*

[EthSwtStreamFilterActionDestinationPortModificationType](#page-217-2) is set to [ETHSWT\\_STREAM\\_EGRESS\\_DESTINATION\\_OVERWRITE](#page-217-3), then the egress destination of this Ethernet frame shall be overwritten with the configured egress destination (see [EthSwtStreamFilterActionDestinationPortModificationE-](#page-218-3)

<span id="page-39-1"></span>**[SWS\_EthSwt\_00487]**{DRAFT} dIf a filter action is applied on a Ethernet frame (i.e. stream), the corresponding [EthSwtStreamFilterAction](#page-216-1) has an [Eth-](#page-217-1)[SwtStreamFilterActionDestinationPortModification](#page-217-1) configured and the [EthSwtStreamFilterActionDestinationPortModificationType](#page-217-2) is set to [ETHSWT\\_STREAM\\_EGRESS\\_DESTINATION\\_EXTEND](#page-217-4), then the egress destination of this Ethernet frame shall be extended with the configured egress destination (see [EthSwtStreamFilterActionDestinationPortModificationE-](#page-218-3)

<span id="page-39-2"></span>**[SWS\_EthSwt\_00610]**{DRAFT} dIf a filter action is applied on a Ethernet frame (i.e. stream), the corresponding [EthSwtStreamFilterAction](#page-216-1) has an [EthSwtStreamFilterActionDestinationPortModification](#page-217-1) configured and the [EthSwtStreamFilterActionDestinationPortModificationType](#page-217-2) is set to [ETHSWT\\_STREAM\\_EGRESS\\_DESTINATION\\_LIMIT](#page-217-5), then the egress destination of this Ethernet frame shall be extended with the configured egress destination (see [EthSwtStreamFilterActionDestinationPortModificationE](#page-218-3)[gressPortRef](#page-218-3), but limited to those referenced egress ports where this Ethernet frame is allowed to be transmitted according to the egress port state (e.g. VLAN mem-

Note: use case for [\[SWS\\_EthSwt\\_00610\]](#page-39-2) is to limit/restrict the egress ports on which

If an Ethernet frame pass the "priority-code-point regeneration" and the optional "stream identification" frame processing stage, then a so-called ingress filtering is performed by an Ethernet switch. The following sub chapters describe the details of the

For each Ethernet switch port a VLAN membership could be defined. An Ethernet switch port could be member of 0..\* VLANs. The VLAN membership impacts the frame processing. A VLAN Membership describes ingress and egress behavior in terms of

40 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[gressPortRef](#page-218-3)).c*[\(SRS\\_Eth\\_00178\)](#page-21-1)*

[gressPortRef](#page-218-3)).c*[\(SRS\\_Eth\\_00178\)](#page-21-1)*

bership, assigned MAC address)).c*[\(SRS\\_Eth\\_00178\)](#page-21-1)*

packet are allowed to egress the Ethernet switch.

<span id="page-39-0"></span>**7.1.5.2.4 Ingress filtering**

<span id="page-39-3"></span>**7.1.5.2.4.1 Vlan-Membership**

filtering, tagging or untagging.

processing.

**Vlan-Membership - ingress implications**

aborted.c*[\(SRS\\_Eth\\_00114\)](#page-19-3)*

VLAN-membership handling.

**VLAN Forwarding Table VLAN-ID Port Number**

Examples of communication scenarios:

. . . 4094

**Vlan-Membership - egress implications**

If an Ethernet frame has been received, then the Ethernet switch inspect the frame regarding a VLAN-tag. If an VLAN-tag within the received Ethernet frame exist, the Ethernet switch evaluates the received VLAN identifier (VLAN-ID). If the Ethernet switch port from where the Ethernet frame has been received is member of the VLAN which is associated with the received VLAN-ID, then the frame processing will continue, otherwise the frame is discarded and no further frame processing will be performed. Thus,

<span id="page-40-0"></span>**[SWS\_EthSwt\_00601]**{DRAFT} dIf an Ethernet switch port, from where the Ethernet frame has been received, is member of the VLAN according to the configuration of [EthSwtVlanMembership](#page-231-2) and the VLAN-ID of the received Ethernet match to the configured VLAN membership of this Ethernet switch port, then the frame processing shall continue, otherwise the Ethernet frame shall be discarded and frame processing

Please note: VLAN-membership egress handling is performed in processing stage "egress filtering", but it is described in this section, since this gives an overview of the

If a received Ethernet frame with an particular VLAN-ID passed all processing stages, the Ethernet switch has to add the frame to an egress queue according to the internal frame route. Thereby, the VLAN membership defines with [EthSwtVlanForwarding-](#page-232-0)[Type](#page-232-0), if an Ethernet frame with a particular VLAN-ID shall be sent on the affected port with a VLAN-tag ([ETHSWT\\_SENT\\_TAGGED](#page-232-1), or if this Ethernet frame shall be sent on the affected port without the VLAN-tag ([ETHSWT\\_SENT\\_UNTAGGED](#page-232-2)), or if this Ethernet

For each VLAN-ID a table is necessary which stores at which egress port an Ethernet frame with the corresponding VLAN-ID is sent tagged, sent untagged or not sent. For an 8-port switch, this table could look like the following example where T stands for

**1 2 3 4 5 6 7 8**

41 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

1 T T - U - - - T 2 T U - T - - - N

frame shall not be sent on the affected port ([ETHSWT\\_NOT\\_SENT](#page-232-3)).

tagging, U for untagging, N for not sent and "-" not member of this VLAN:

all supported VLAN-IDs are configured in [EthSwtVlanMembership](#page-231-2).

• Incoming Ethernet frames which contain a VLAN-ID of e.g. 1 can be forwarded to the ports 1, 2, 4, and 8. At ports 1, 2, and 8 these Ethernet frames will be transmitted with the VLAN-tag and at port 4 the VLAN-tag will be removed. Ethernet frames which contain a VLAN-ID e.g. 1 received on ports 3,5,6 and 7 will

• If a broadcast message with e.g. VLAN-ID 2 will be received at port 2, it will be forwarded to port 1,4 and 8. At ports 1 and 4 these Ethernet frames will be transmitted with the VLAN-tag and on port 8 it will not be send, since the forwarding type is configured with N ([ETHSWT\\_NOT\\_SENT](#page-232-3)). The other ports 3, 5, 6, and 7 are not in the same VLAN. Thus, the Ethernet frame will not be forwarded

• If a broadcast message with e.g. VLAN-ID 2 will be received at port 8, it will be forwarded to port 1,2 and 4. At ports 1 and 4 these Ethernet frames will be transmitted with the VLAN-tag and on port 2 the VLAN-tag will be removed. The other ports 3, 5, 6, and 7 are not in the same VLAN. Thus, the Ethernet frame will

The table considers only messages, which contain a VLAN-ID within the Ethernet

<span id="page-41-0"></span>**[SWS\_EthSwt\_00134]**{OBSOLETE} dReplaced by [\[SWS\\_EthSwt\\_00450\]](#page-41-1). The switch configuration shall support the configuration how packets will be forwarded with respect to configured VLANs by using the configuration parameters of the subcontainer [Eth-](#page-231-2)

<span id="page-41-1"></span>**[SWS\_EthSwt\_00450]** dIf an Ethernet frame has been received and the Ethernet frame passes the Egress filtering, then the Ethernet frame shall be forwarded to the

• If egress port is configured to [ETHSWT\\_SENT\\_TAGGED](#page-232-1), then the Ethernet frame

• else If egress port is configured to [ETHSWT\\_SENT\\_UNTAGGED](#page-232-2), then the Ethernet

• else if egress port is configured to [ETHSWT\\_NOT\\_SENT](#page-232-3), then the Ethernet frame

Note: VLAN-Memberships of a port are modeled with the container [EthSwtVlanMem](#page-231-2)[bership](#page-231-2) where the associated ports are referenced via [EthSwtVlanMembership-](#page-232-4)

42 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[PortRef](#page-232-4) and the according [EthSwtVlanForwardingType](#page-232-0) is configured.

Egress port according the [EthSwtVlanForwardingType](#page-232-0) configuration:

be discarded.

switch.

c*()*

to these egress ports.

not be forwarded to these egress ports.

shall be transmitted with a VLAN tag,

shall be dropped

frame shall be transmitted without a VLAN tag,

[SwtVlanMembership](#page-231-2).c*[\(SRS\\_Eth\\_00121,](#page-20-2) [SRS\\_Eth\\_00114\)](#page-19-3)*

**7.1.5.2.4.2 VLAN-modification at ingress side**

process) This is specified with another table, e.g.:

ID in the Ethernet frame will remain without modification.

received Ethernet frame for the internal frame processing:

filtering is used (see [paragraph](#page-47-1) [7.1.5.2.7\)](#page-47-1)

• priority regeneration based on ingress PCP (regenerated priority)

[gressVlanModification](#page-200-1).c*[\(SRS\\_Eth\\_00121\)](#page-20-2)*

**Ingress VLAN Modification/Insertion Table**

**7.1.5.2.4.3 Priority handling**

**Port Number**

frame.c*()*

It is possible to define a port-based modification of the VLAN-ID or an insertion of a VLAN-ID into a received Ethernet frame. (Please note, as described in [subsubsec](#page-29-0)[tion](#page-29-0) [7.1.5.2,](#page-29-0) the Ethernet frame itself will not be modified, but the change is stored in the Ethernet frame meta information to be considered in the subsequential forwarding

**1 2 3 4 5 6 7 8**

In this example, all incoming Ethernet frames at port 1 will get the VLAN-ID 2 no matter if they already had one before. At port 4, all incoming Ethernet frames will get 6 as their VLAN-ID. At the remaining ports, no VLAN-IDs will be inserted and an existing VLAN-

<span id="page-42-0"></span>**[SWS\_EthSwt\_00135]**{OBSOLETE} dReplaced by [\[SWS\\_EthSwt\\_00451\]](#page-42-1). The switch configuration shall support the configuration how VLANs will be inserted into Ethernet frames or existing VLANs will be modified by the configuration [EthSwtPortIn-](#page-200-1)

<span id="page-42-1"></span>**[SWS\_EthSwt\_00451]** dIf an Ethernet frame has been received, the [EthSwtPortIn](#page-200-1)[gressVlanModification](#page-200-1) is configured and the VLAN-ID of the received Ethernet frame match to the configured VLAN-ID of [EthSwtPortIngressVlanModifica](#page-200-1)[tion](#page-200-1), then the Ethernet switch shall consider the configured VLAN-ID for this Ethernet

A VLAN-tag of an Ethernet frame consist of a VLAN-ID and the VLAN priority. The VLAN priority within a VLAN-tag is called the PCP-field (priority code point). The PCP defines the priority with which this Ethernet frame shall be handled in an Ethernet network. The PCP is a 3bit value and defines the lowest priority with 0 and highest priority with 7. The prioritisation of Ethernet traffic supports the quality of service technique on a switched Ethernet network. From the Ethernet switch perspective the priority received with an Ethernet frame could be re-defined for the internal frame processing. AUTOSAR supports the following methodes to re-define the internal priority of a

• definition of an internal priority value (IPV) which could be configured if stream

43 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

VLAN-ID 2 - - 6 - - - -

The methods to re-define the (internal) priority of a received Ethernet frame could coexit. It is possible to have an IPV configured besided the table for priority regeneration.

• regenerated priority and internal priority values are used for the traffic class as-

An internal priority value could be defined by configuring an [EthSwtPSFP](#page-168-1) (per-stream filtering and policing) in combination with an [EthSwtStreamFilterTable](#page-174-1), where an [EthSwtStreamFilterEntry](#page-175-1) references an [EthSwtStreamGateEntry](#page-180-2) which has an [EthSwtStreamGateIPV](#page-180-3). As described before, the internal priority value is used to assign a traffic class to an Ethernet frame. Please refer to [paragraph](#page-47-1) [7.1.5.2.7](#page-47-1) for

The Ethernet switch performs a so-called "priority to traffic class assignment" for each received Ethernet frame that arrives at the ingress filtering processing stage. The selected priority is used to assign a particular Ethernet frame to a dedicated traffic class (please note: the usage of a traffic class is described in [paragraph](#page-53-0) [7.1.5.2.9\)](#page-53-0). The priority selection of a particular Ethernet frame for the internal Ethernet frame

44 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

• regenerated priority is used for the outbound priority assignment

The usage of a re-defined priority differs partly:

further description regarding the configuration.

processing is depicted in [Figure](#page-44-1) [7.8.](#page-44-1)

<span id="page-43-0"></span>**7.1.5.2.4.4 Priority to traffic class assignment**

signment of an Ethernet frame

**Internal priority value**

Is an IPV available?

Yes

No

Processed Ethernet frame

**procession**

[ityRegeneration](#page-208-1)).

Use IPV as priority

Use regenerated priority as priority

<span id="page-44-1"></span>**Figure 7.8: Priority Selection process to select the priority for the internal Ethernet frame**

The Ethernet switch has to check if the internal frame route of a received Ethernet frame is processed by a per-stream filtering to determine the stream gate and the availability of the according "internal priority value" (IPV, see [EthSwtStreamGateIPV](#page-180-3)). If an IPV is available, then the Ethernet switch selects the IPV as priority for the traffic class assignment, otherwise the regenerated priority value (see [EthSwtPortPrior-](#page-208-1)

<span id="page-44-0"></span>**[SWS\_EthSwt\_00455]**{DRAFT} dIf an Ethernet switch has to select a priority value for a received Ethernet frame, the Ethernet switch detects that the received Ethernet frame is handled by an [EthSwtStreamFilterEntry](#page-175-1) and the [EthSwtStreamFilterEn](#page-175-1)[try](#page-175-1) references a stream gate (see [EthSwtStreamGateEntry](#page-180-2)), then the configured IPV ([EthSwtStreamGateIPV](#page-180-3)) shall be used as priority to map this Ethernet frame to a traffic class. Otherwise the Ethernet switch shall use the regenerated priority value

Note: see [paragraph](#page-47-1) [7.1.5.2.7](#page-47-1) for further details about per-stream filtering and policing.

For the mapping of an Ethernet frame to a certain traffic class, a table is necessary where the priorities are mapped to traffic classes. Eight traffic classes are specified, similarly to the eight specified VLAN priorities. Most likely eight priorities are mapped to the eight traffic classes. It is also supported to map multiple priorities to one traffic class. The table for the priority based mapping can be defined at the ingress port.

45 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

(see [EthSwtPortPriorityRegeneration](#page-208-1)).c*[\(SRS\\_Eth\\_00121\)](#page-20-2)*

[Table](#page-45-2) [7.2](#page-45-2) shows an example for priority to traffic class mapping.

AUTOSAR CP R23-11

Perform priority to traffic class assignment

<span id="page-45-2"></span>**Priority Traffic Class**

**Table 7.2: In this table, "Priorities" are mapped to a particular "Traffic class".**

<span id="page-45-4"></span>**[SWS\_EthSwt\_00456]** dIf [EthSwtPortTrafficClassAssignment](#page-201-0) is configured and a Ethernet frame is received at an ingress port, then this Ethernet frame shall be assigned to the traffic class which corresponds to the priority configured at Eth-

As alternative to configure a table for priority to traffic class assignment, it is possible to configure an ingress port to traffic class assignment. This is used to simplify the configuration. This configuration will result also in a table for priority to traffic class assignment. All incoming traffic of the according ingress port is mapped to the according traffic class. [Table](#page-45-3) [7.3](#page-45-3) shows an example for ingress port to traffic class mapping.

**Table 7.3: In this table, "Ingress ports" are mapped to a particular "Traffic Class"**

<span id="page-45-0"></span>**[SWS\_EthSwt\_00179]** dIf an untagged Ethernet frame is received and [EthSwtPort-](#page-200-0)[IngressDropUntagged](#page-200-0) is set to False for an ingress port, the EthSwtPriority-TrafficClassAssignment container shall be used to set the default traffic class for the default VLAN configured at [EthSwtPortIngressDefaultVlan](#page-199-1).c*[\(SRS\\_Eth\\_-](#page-20-2)*

<span id="page-45-1"></span>**[SWS\_EthSwt\_CONSTR\_00457]**{DRAFT} dIf the same [EthSwtPortIngress](#page-199-3) need to configure a priority to traffic class assignment, then exclusively either [EthSwtPort-](#page-201-0)[TrafficClassAssignment](#page-201-0) or [EthSwtPortPriorityTrafficClassAssign-](#page-209-1)

46 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Prio 0 7 Prio 1 6 Prio 2-7 5 - 4 - 3 - 2 - 1 - 0

SwtPriorityTrafficClassAssignment.c*()*

<span id="page-45-3"></span>**Ingress port Traffic Class**

e.g. Port2, Port3, Port4 7 e.g. Port1 6 - 5 - 4 - 3 - 2 - 1 - 0

[ment](#page-209-1) shall be configured.c*[\(SRS\\_Eth\\_00121\)](#page-20-2)*

*[00121\)](#page-20-2)*

**7.1.5.2.4.5 Outbound priority assignment**

The outbound priority is configured at an ingress port.

boundVlanPriority configuration.c*()*

priority in the VLAN-tag.

*[\(SRS\\_Eth\\_00121\)](#page-20-2)*

<span id="page-46-0"></span>**7.1.5.2.5 Frame filtering**

cess to setup the ARL table.

shall be aborted.c*[\(SRS\\_Eth\\_00121\)](#page-20-2)*

It is possible to define a particular VLAN priority at the ingress port for outgoing Ethernet frames. This VLAN priority is called outbound VLAN priority. An outbound VLAN priority could be assigned to a regenerated priority. Therefore a mapping between the regenerated priority (see [EthSwtPortOutboundVlanPriorityAssign](#page-204-1)[mentRegeneratedPriority](#page-204-1)) to an outbound VLAN priority (see [EthSwtPortOut](#page-204-2)[boundVlanPriorityAssignmentOutboundVlanPriority](#page-204-2)) could be configured.

<span id="page-46-3"></span>**[SWS\_EthSwt\_00459]** dIf [EthSwtPortOutboundVlanPriorityAssignment](#page-204-3) is configured at an ingress port and Ethernet frames arrive at this ingress port, then an outbound VLAN priority according to the regenerated VLAN priority shall be assigned according to the [EthSwtPortOutboundVlanPriorityAssignment](#page-204-3), Eth-SwtPriorityRegeneratedIngressVlanPriority, and EthSwtPriorityOut-

The outbound VLAN priority is used within the VLAN-tag as VLAN priority for an Ethernet frame which is transmitted on the network. The outbound VLAN priority is added to the Ethernet frame meta information. Therefore, the outbound VLAN priority does not impact the internal used priority of a particular Ethernet frame and vice versa. As soon as an Ethernet frame is transmitted with a VLAN-tag and this Ethernet frame has an assigned outbound VLAN priority, then this outbound VLAN priority is used as VLAN

<span id="page-46-1"></span>**[SWS\_EthSwt\_00460]**{DRAFT} dIf an Ethernet frame has to be transmitted on a particular egress port, this Ethernet frame is transmitted with a VLAN-tag and an outbound VLAN priority is assgined to this Ethernet frame, then this Ethernet frame shall be transmitted with the VLAN priority set to the assigned outbound VLAN priority.c

If an Ethernet frame passes the "ingress filtering", then a so-called "frame filtering" is performed by an Ethernet switch. This processing stage has the focus on the destination MAC address of the received Ethernet frame. The Ethernet switch check if this destination MAC address is available in the internal address resolution table (ARL). Please refer to chapter [subsubsection](#page-25-2) [7.1.5.1](#page-25-2) for further information regarding the pro-

<span id="page-46-2"></span>**[SWS\_EthSwt\_00461]**{DRAFT} dIf the destination MAC address of a received Ethernet frame is qualified as a MAC unicast/multicast address and this MAC address is available in the ARL table, then this Ethernet frame shall be forwarded for further processing. Otherwise this Ethernet frame shall be dropped and the forwarding process

47 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Note: If the destination MAC address of a received Ethernet frame is qualified as a MAC broadcast address, then this Ethernet frame is forwarded for further processing.

If the Ethernet frame is forwarded, then the Ethernet frame is assigned to the corresponding egress port(s) according the ARL table entries. If the frame is forwarded and MAC address learning is enabled, the source MAC address is added into the ARL

If an Ethernet frame pass the "frame filtering" than a so-called "egress filtering" is performed by an Ethernet switch. This processing stage has the focus on the VLAN membership. The previous processing stage "frame filtering" assigned this Ethernet to one or multiple egress ports. The egress filtering inspect the VLAN membership of the egress ports where the received Ethernet frame has been assigned to and the VLAN-ID of the received Ethernet frame. The egress filtering process keep the Ethernet frame assignment to those egress ports where the VLAN-ID of the received Ethernet frame and the VLAN membership of the egress port match. Otherwise the assignment of the

<span id="page-47-2"></span>**[SWS\_EthSwt\_00462]**{DRAFT} dIf the VLAN membership of a egress port match to the VLAN-ID of a received Ethernet frame and this Ethernet frame has been assigned to this egress port, then the assignment of this Ethernet frame to this egress port shall be kept. Otherwise the assignment of this Ethernet frame to the affected egress port

<span id="page-47-3"></span>**[SWS\_EthSwt\_00463]**{DRAFT} dAfter the egress filtering has been finalized for an received Ethernet frame and the Ethernet frame is still assigned to a least one egress port, then this Ethernet frame shall be forwarded for further processing. Otherwise this Ethernet frame shall be dropped and the forwarding process shall be aborted.c

If an Ethernet frame pass the "egress filtering" than a so-called "per stream filtering and policing" could be performed by an Ethernet switch, if this processing stage is configured. Otherwise the Ethernet switch forward the Ethernet frame to the next procession

[\[9,](#page-12-10) IEEE Std 802.1Q] defines per-stream filtering and policing. Per stream filtering and policing could be configured with [EthSwtPSFP](#page-168-1). The neighboring configuration container [EthSwtAtsInstanceTable](#page-165-2) represent a table of so-called "aynchronous traffic shapers", which could be used by [EthSwtPSFP](#page-168-1). Both [EthSwtPSFP](#page-168-1) and [Eth-](#page-165-2)[SwtAtsInstanceTable](#page-165-2) reside below the superordinated [EthSwtPSCM](#page-165-3) (per stream

48 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

No check in ARL table is performed.

Ethernet frame to a egress port is removed.

<span id="page-47-1"></span>**7.1.5.2.7 Per-stream filtering and policing**

stage "transmission selection algorithm".

classification and metering).

shall be removed.c*[\(SRS\\_Eth\\_00121\)](#page-20-2)*

*[\(SRS\\_Eth\\_00121\)](#page-20-2)*

<span id="page-47-0"></span>**7.1.5.2.6 Egress filtering**

table.

The [EthSwtPSFP](#page-168-1) container include the following tables:

tables of [EthSwtPSFP](#page-168-1) and [EthSwtAtsInstanceTable](#page-165-2).

[MaxSduSizeEntry](#page-170-1) exists

[teringEntry](#page-171-3) exists

[terEntry](#page-175-1) exists

[try](#page-180-2) exists

[GateTable](#page-180-4).

*[\(SRS\\_Eth\\_00114\)](#page-19-3)*

• [EthSwtFilterMaxSduSizeTable](#page-169-1), if configured at least one [EthSwtFilter-](#page-170-1)

• [EthSwtFlowMeteringTable](#page-171-2), if configured at least one [EthSwtFlowMe-](#page-171-3)

• [EthSwtStreamFilterTable](#page-174-1), if configured at least one [EthSwtStreamFil-](#page-175-1)

• [EthSwtStreamGateTable](#page-180-4), if configured at least one [EthSwtStreamGateEn-](#page-180-2)

If the Ethernet switch HW supports this feature, then it can be configured by using the

The [EthSwtStreamFilterTable](#page-174-1) represents the core table, because an entry of the [EthSwtStreamFilterTable](#page-174-1) could reference one entry from the [EthSwt-](#page-169-1)[FilterMaxSduSizeTable](#page-169-1), [EthSwtFlowMeteringTable](#page-171-2) and [EthSwtStream-](#page-180-4)

The [EthSwtStreamFilterTable](#page-174-1) could have multiple [EthSwtStreamFilterEn](#page-175-1)[try](#page-175-1)s, where each entry represents a stream filter. [EthSwtStreamFilterEntry](#page-175-1)s are configured as an ordered list. The position within the ordered list is defined with the configured value of [EthSwtStreamFilterEntryPosition](#page-175-2). The list is processed in ascending order by the Ethernet switch. As soon as the first [EthSwtStreamFilter-](#page-175-1)[Entry](#page-175-1) matches, the Ethernet switch will threat this Ethernet frame according to the configuration that is associated with this [EthSwtStreamFilterEntry](#page-175-1). Subsequential [EthSwtStreamFilterEntry](#page-175-1)s of the odered list will not be applied. In case a received Ethernet frame does not match any of the [EthSwtStreamFilterEntry](#page-175-1)s,

<span id="page-48-2"></span>**[SWS\_EthSwt\_CONSTR\_00602]**{DRAFT} dEvery [EthSwtStreamFilterEntry](#page-175-1) shall have a unique position value configured via [EthSwtStreamFilterEntryPo](#page-175-2)[sition](#page-175-2). The value shall start with 0 and continue in ascending order with no gaps for

<span id="page-48-0"></span>**[SWS\_EthSwt\_00602]**{DRAFT} dIf a Ethernet frame (i.e stream) arrives at processing stage per-stream filtering and policing, then the Ethernet switch shall check for a matching [EthSwtStreamFilterEntry](#page-175-1) in ascending order according the [EthSwt-](#page-175-2)[StreamFilterEntryPosition](#page-175-2), starting with [EthSwtStreamFilterEntryPosi-](#page-175-2)

<span id="page-48-1"></span>**[SWS\_EthSwt\_00604]**{DRAFT} dIf an arrived Ethernet frame (i.e stream) does not match any [EthSwtStreamFilterEntry](#page-175-1)s, the Ethernet frame shall be forwarded to the next frame processing stage without applying any further stream filter handlings.c

49 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

the Ethernet frame will be forwarded to the next frame processing stage.

each subsequential [EthSwtStreamFilterEntry](#page-175-1).c*[\(SRS\\_Eth\\_00114\)](#page-19-3)*

[tion](#page-175-2) configured with value 0.c*[\(SRS\\_Eth\\_00114\)](#page-19-3)*

Note: The position value forms a ordered list of [EthSwtStreamFilterEntry](#page-175-1)s

An [EthSwtStreamFilterEntry](#page-175-1) consist of [EthSwtAssignedStreamHandle](#page-179-1) , [EthSwtStreamFilterPriority](#page-176-0), [EthSwtFilterMaxSduSizeRef](#page-176-1) and additionally the optional references to the neighboring tables:EthSwtAssignedStreamHan-

A match of Ethernet frame to an stream filter is identified by considering [EthSwtAs-](#page-179-1)

<span id="page-49-0"></span>**[SWS\_EthSwt\_00605]**{DRAFT} dIf an Ethernet frame (i.e. stream) arrives at processing stage per-stream-filtering-and-policing, and this Ethernet Frame carries an Ethernet frame meta information which contains a stream handle id (see [EthSwt-](#page-214-3)[StreamHandleAssignment](#page-214-3)) assigned by the stream-identification processing stage, then the Ethernet switch shall scan the [EthSwtStreamFilterTable](#page-174-1) (with respect to [\[SWS\\_EthSwt\\_00602\]](#page-48-0)) for an [EthSwtStreamFilterEntry](#page-175-1) where its [EthSwtAs](#page-179-1)[signedStreamHandle](#page-179-1) and [EthSwtStreamFilterPriority](#page-176-0) match to the stream handle id and priority of the arrived Ethernet frame (see [EthSwtStreamHandleAs](#page-214-3)[signment](#page-214-3) and [EthSwtPortPriorityRegenerationRegeneratedPriority](#page-208-3)). Ohterwise the per-stream-filtering-and-policing process shall be aborted for this Ethernet frame and the Ethernet frame shall be forwarded to the next processing stage.c

If an Ethernet switch detect an Ethernet frame which match to an [EthSwtStream-](#page-175-1)[FilterEntry](#page-175-1), then the size of the Ethernet frame will be evaluated by considering the maximal acceptable Ethernet frame size referenced by the [EthSwtStreamFil-](#page-175-1)

<span id="page-49-2"></span>**[SWS\_EthSwt\_CONSTR\_00603]**{DRAFT} dAll [EthSwtStreamFilterEntry](#page-175-1)s shall have a reference to a value of max-sdu-size via [EthSwtFilterMaxSduSizeRef](#page-176-1) con-

Note: The definition of [EthSwtFilterMaxSduSizeEntry](#page-170-1) includes the size of

Implementation hint: An Ethernet switch hardware does not need (and probably does not) consider the length of Preamble, SFD and minimum IPG in its native filtering mechanism. In general, these three elements can be considered as known constants in an engineered Ethernet network by the Ethernet switch engine, such that an Ethernet switch can easily be configured to behave according to the definition of [EthSwtFil-](#page-170-1)

<span id="page-49-1"></span>**[SWS\_EthSwt\_00606]**{DRAFT} dIf an Ethernet switch detect a match of an Ethernet frame to an [EthSwtStreamFilterEntry](#page-175-1) according to [\[SWS\\_EthSwt\\_00605\]](#page-49-0), then the Ethernet switch shall evaluate, if the frame size of this Ethernet frame (i.e. stream) exceeds the value of the [EthSwtFilterMaxSduSizeEntry](#page-170-1) referenced by the [Eth-](#page-175-1)

• If the frame size of the Ethernet frame exceeds the referenced max-sdu-size and then the per-stream-filtering-and-policing process shall be aborted for this

50 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

dle, [EthSwtFlowMeteringEntryRef](#page-177-0) and [EthSwtStreamGateEntryRef](#page-177-1)

[signedStreamHandle](#page-179-1) and [EthSwtStreamFilterPriority](#page-176-0)

[terEntry](#page-175-1) via [EthSwtFilterMaxSduSizeRef](#page-176-1).

Preamble, SFD and minimum IPG (see [subsection](#page-169-0) [10.1.13\)](#page-169-0)

[SwtStreamFilterEntry](#page-175-1) via [EthSwtFilterMaxSduSizeRef](#page-176-1):

Ethernet frame and the Ethernet frame shall be dropped.

*[\(SRS\\_Eth\\_00114\)](#page-19-3)*

figured.c*[\(SRS\\_Eth\\_00114\)](#page-19-3)*

[terMaxSduSizeEntry](#page-170-1)

• If the frame size of the Ethernet frame is equal or smaller than the referenced max-sdu-size, then the per-stream-filtering-and-policing processing shall con-

<span id="page-50-0"></span>**[SWS\_EthSwt\_00607]**{DRAFT} dIf the evaluation of the Ethernet frame size result to continue with the per-stream-filtering-and-policing processing according to [\[SWS\\_EthSwt\\_00606\]](#page-49-1) and the [EthSwtStreamFilterEntry](#page-175-1) reference a [EthSwt-](#page-180-2)[StreamGateEntry](#page-180-2), then the Ethernet switch shall assign the configured internal priority value (see [EthSwtStreamGateIPV](#page-180-3)) by updating the Ethernet frame meta infor-

Note: The internal priority value is used for the traffic class assignment (see [sub](#page-43-0)[paragraph](#page-43-0) [7.1.5.2.4.4\)](#page-43-0)The internal prioity value is modeled as an 32bit value, but only the least 3 signification bits are considered. Thus, the internal priority value directly

The state of a gate could be open or close. If a gate is open, then Ethernet frames could pass through for further processing. Otherwise a gate is closed and Ethernet frames are not permitted to pass through. Please note, AUTOSAR supports only open

<span id="page-50-2"></span>**[SWS\_EthSwt\_CONSTR\_00489]**{DRAFT} dIf a [EthSwtPSFP](#page-168-1) is configured, then the corresponding Ethernet switch hardware shall be configured such that Ethernet frames

<span id="page-50-1"></span>**[SWS\_EthSwt\_00608]**{DRAFT} dIf the evaluation of the Ethernet frame size result to continue with the per-stream-filtering-and-policing processing according to [\[SWS\\_EthSwt\\_00606\]](#page-49-1), then the Ethernet switch shall perform the actions in dependency of the affected [EthSwtStreamFilterEntry](#page-175-1) configuration in the following or-

1. If the [EthSwtStreamFilterEntry](#page-175-1) reference a [EthSwtStreamGateEntry](#page-180-2), then the Ethernet switch shall assign the conifgured internal priority value (see [EthSwtStreamGateIPV](#page-180-3)) to the Ethernet frame by updating its Ethernet frame

2. If the [EthSwtStreamFilterEntry](#page-175-1) reference a [EthSwtFlowMeteringEn](#page-171-3)[try](#page-171-3), then the Ethernet switch shall apply the flow metering configuration on the

3. If the [EthSwtStreamFilterEntry](#page-175-1) reference a [EthSwtAtsInstanceEntry](#page-166-1), then the Ethernet switch shall apply the asynchronous traffic shaper configuration

A [EthSwtPSFP](#page-168-1) has the possibility to define a flow metering by configuring a ([EthSwt-](#page-171-2)[FlowMeteringTable](#page-171-2)). The table contain one or multiple [EthSwtFlowMeterin](#page-171-3)[gEntry](#page-171-3)s. Each [EthSwtFlowMeteringEntry](#page-171-3) represents a configuration of one flow

51 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

(i.e. streams) could always pass through (open gate).c*[\(SRS\\_Eth\\_00114\)](#page-19-3)*

matches to the VLAN priority of an received Ethernet frame and an traffic class.

tinue.

gates.

der:

meta information.

Ethernet frame.

c*[\(SRS\\_Eth\\_00114\)](#page-19-3)*

on the Ethernet frame.

c*[\(SRS\\_Eth\\_00114\)](#page-19-3)*

mation of this Ethernet framec*[\(SRS\\_Eth\\_00114\)](#page-19-3)*

metering. One [EthSwtStreamFilterEntry](#page-175-1) could reference excatly one [EthSwt-](#page-171-3)[FlowMeteringEntry](#page-171-3). The configuration of the flow metering support to limit the rate

<span id="page-51-0"></span>**[SWS\_EthSwt\_00491]**{DRAFT} dIf an Ethernet frame match to [EthSwtStreamIden](#page-214-1)[tificationEntry](#page-214-1), this Ethernet frame pass the filtering and a [EthSwtFlowMe](#page-171-3)[teringEntry](#page-171-3) is available, then this Ethernet frame shall be handled by this [EthSwt-](#page-171-3)

<span id="page-51-1"></span>**[SWS\_EthSwt\_00492]**{DRAFT} dA configured [EthSwtFlowMeteringEntry](#page-171-3) shall perform the metering according to the configuration: [EthSwtFlowMeteringColor-](#page-173-0)[Mode](#page-173-0), [EthSwtFlowMeteringCIR](#page-172-0), [EthSwtFlowMeteringCBS](#page-172-1), [EthSwtFlowMe](#page-173-1)[teringEIR](#page-173-1), [EthSwtFlowMeteringEBS](#page-173-2) and [EthSwtFlowMeterCF](#page-171-4)c*[\(SRS\\_Eth\\_-](#page-19-3)*

A [EthSwtPSCM](#page-165-3) has the possibility to define asynchronous traffic shaping by configuring a ([EthSwtAtsInstanceTable](#page-165-2)). The table contain one or multiple [Eth-](#page-166-1)[SwtAtsInstanceEntry](#page-166-1)s. Each [EthSwtAtsInstanceEntry](#page-166-1) represents a configuration of one asynchronous traffic shaper. One [EthSwtStreamFilterEntry](#page-175-1) could reference excatly one [EthSwtAtsInstanceEntry](#page-166-1). The configuration of an asynchronous traffic shapping support to shape Ethernet traffic according a so-called elgi-

<span id="page-51-2"></span>**[SWS\_EthSwt\_00493]**{DRAFT} dIf asynchronous traffic shaping is configured [Eth-](#page-166-1)[SwtAtsInstanceEntry](#page-166-1) and applied on an Ethernet frame, then a elegibility time shall be assigned to this Ethernet frame by updating its Ethernet frame meta informa-

<span id="page-51-3"></span>**[SWS\_EthSwt\_00494]**{DRAFT} dA configured [EthSwtAtsInstanceEntry](#page-166-1) shall perform the scheduling according to the following configuration: [EthSwtPor](#page-167-0)[tATSCommitedBurstSize](#page-167-0) , [EthSwtPortATSCommitedInformationRate](#page-167-1) and

Note: [EthSwtAtsGroupMaximumResidenceTime](#page-161-2) is available by the referenced [EthSwtAtsGroupInstanceEntry](#page-161-3) (referenced via EthSwtPortATSScheduler-

An [EthSwtAtsGroupInstanceEntry](#page-161-3) represents one so-called "ATS Scheduler Group". All ATS instances ([EthSwtAtsInstanceEntry](#page-166-1)s) which belonging to the same ATS Scheduler Group (referencing the same [EthSwtAtsGroupInstanceEn](#page-161-3)[try](#page-161-3)) use the same [EthSwtAtsGroupMaximumResidenceTime](#page-161-2). For an ATS Scheduler Group the eligibility assignment algorithm ensures, that Ethernet frames which have been received in a specific order will also be transmitted in that same order if they have been processed by any ATS instance belonging to that ATS scheduler group.

<span id="page-51-4"></span>**[SWS\_EthSwt\_00609]**{DRAFT} dIf multiple [EthSwtAtsInstanceEntry](#page-166-1)s reference the same [EthSwtAtsGroupInstanceEntry](#page-161-3) and Ethernet frames are processed by those [EthSwtAtsInstanceEntry](#page-166-1), then the Ethernet switch elegibility assignment algorithm shall ensure, that processed Ethernet frames are transmitted in the same

52 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

order as they have been arrived at the Ethernet switchc*[\(SRS\\_Eth\\_00114\)](#page-19-3)*

[EthSwtAtsGroupMaximumResidenceTime](#page-161-2).c*[\(SRS\\_Eth\\_00114\)](#page-19-3)*

GroupRef) which is part of the [EthSwtAtsGroupInstanceTable](#page-160-1).

of Ethernet frames (i.e. streams).

*[00114\)](#page-19-3)*

bility time .

tion.c*[\(SRS\\_Eth\\_00114\)](#page-19-3)*

[FlowMeteringEntry](#page-171-3).c*[\(SRS\\_Eth\\_00114\)](#page-19-3)*

**7.1.5.2.8 Interaction with the Firewall module**

CP\_SWS\_Firewall.

[Figure](#page-52-0) [7.9\)](#page-52-0)

**filter rules**

The network packet inspection with per-stream filtering can be supported by the AUTOSAR firewall module to perform more advanced inspection techniques like stateful packet inspection and deep packet inspection. This chapter describes the functionality required by the Firewall module in the EthSwtDrv to perform efficient network packet inspection and filtering supported by per-stream filtering. More details about the interaction between the firewall module and per-stream filtering can be found in

When a network packet is passed to the firewall for inspection, it has already passed the inspection by per-stream filtering. The firewall needs to know the perstream filtering filter rule that allows the network packet to pass. This filter rule is modeled by the StreamHandleIdentifier in the EthSwtDrv. The value of the StreamHandleIdentifier can be added by the switch core to the network packet by modifying the network packet header and adding metadata to the network packet.

<span id="page-52-1"></span>**[SWS\_EthSwt\_00500]**{DRAFT} dWhen [EthSwt\\_ExtractStreamHandleIdx](#page-126-2) is called, the EthSwtDrv shall extract the StreamHandleIdentifier from the passed network packet, write the value to the [StreamHandleIdxPtr](#page-126-3) and return E\_OK.c*()*

Many switches support counting statistics of the per-stream filtering filter rules, i.e., they count how often the filter rules provided matches to network packets. The firewall module requires this statistics information to raise Security Events (SEvs) to the IdsM. The counting statistics is typically implemented in terms of buckets, where a bucket counts the number of matches for multiple filter rules (see

<span id="page-52-0"></span>**Figure 7.9: Example configuration of buckets counting matches of per-stream filtering**

53 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

This metadata is however not standardized and depends on the switch vendor.

**Extraction of StreamHandleIdentifier from network packet**

**Read out of StreamHandleIdentifier counting statistics**

<span id="page-53-2"></span>**[SWS\_EthSwt\_00501]**{DRAFT} dWhen [EthSwt\\_GetStreamHandleIdxStatis](#page-127-4)[tics](#page-127-4) is called, the EthSwtDrv shall read the count values for the buckets from the switch and return them to the EthIf by calling EthIf\_StreamHandleIdxStatistics, where NumberOfBuckets is set to the number of buckets configured in the switch and the StreamHandleIdxStatisticsPtr points to the concatenated count

Depending on the switch type, the bucket values are either reset upon read-out or keeping their count values. The EthSwtDrv shall provide a uniform handling of the count values independent of the switch type to ensure correct handling of the count

<span id="page-53-3"></span>**[SWS\_EthSwt\_00502]**{DRAFT} dThe EthSwtDrv shall provide monotonically increasing count values via EthIf\_StreamHandleIdxStatistics starting with 0 upon boot up. If the count values are reset by the switch, the EthSwtDrv shall buffer the last read out count values and add them to the count values that were retrieved

The firewall module can be switched by the BswM into different states, i.e., it can be switched to enable a different set of firewall rules to be active. This use-case also extends to the per-stream filtering filter rules, which should follow the state of the

<span id="page-53-1"></span>**[SWS\_EthSwt\_00503]**{DRAFT} dWhen [EthSwt\\_SetStreamHandleIdxConfigu](#page-127-5)[ration](#page-127-5) is called, the EthSwtDrv shall set the filter rule of the StreamHandleIden-

<span id="page-53-4"></span>**[SWS\_EthSwt\_00504]**{DRAFT} dAfter successfully setting the filter rule active/passive according to [\[SWS\\_EthSwt\\_00503\]](#page-53-1), the EthSwtDrv shall call EthIf\_StreamHandleIdxConfiguration for this [StreamHandleIdx](#page-127-6) with [StreamHandleIdxAc-](#page-127-7)

If an Ethernet frame pass all previous processing stages of the forwarding process, then this Ethernet frame has been assigned to a traffic class at ingress side by the processing stage "ingress filtering". Additionally, this Ethernet frame has also been assigned to one or multiple egress ports by processing the stages "frame filtering" and "egress filtering". As result, the forwarding process is adding the Ethernet frame to the queue according the traffic class assignment of each egress port where this Ethernet frame has been assigned. [Figure](#page-54-0) [7.10](#page-54-0) shows the linkage between the priority

54 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

• Active, if [StreamHandleIdxActivityStatus](#page-127-7) is set to TRUE

[tivityStatus](#page-127-7) set to the current activity status of this filter rule.c*()*

• Passive, if [StreamHandleIdxActivityStatus](#page-127-7) is set to FALSE

values per bucket. Each count value has a length of 4 Byte.c*()*

**Runtime management of per-stream filtering filter rules**

firewall module to ensure coherent packet filtering.

tifier identified by the [StreamHandleIdx](#page-127-6) to

<span id="page-53-0"></span>**7.1.5.2.9 Transmission selection algorithm**

values in the firewall module

from the switch.c*()*

c*()*

of an received Ethernet frame and the according egress queue via the traffic class

Ingress Egress

<span id="page-54-0"></span>**Figure 7.10: Traffic class assignment as linkage between the priority at ingress side and**

Each egress port supports up to 8 queues. Each traffic class is mapped to excatly one queue. [Figure](#page-55-2) [7.11](#page-55-2) shows the linkage between the priority of an received Ethernet

55 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

frame and the according egress queue via the traffic class assignment.

traffic class usage

traffic class to egress

queue assignment Egress queue

Priority Priority to traffic class

assignment

assignment.

**a queue at egress side**

TC\_0 maps to Queue\_0

TC\_7 maps to Queue\_7

TC\_... maps to Queue\_…

Determination of priority

Traffic class (TC) 0..7

Ingress Egress

<span id="page-55-2"></span>**Figure 7.11: Mapping between the priority of an received Ethernet frame and the egress**

May be a Ethernet switch hardware cannot provide 8 queues per egress port. In such a case only a subset of traffic classes should be used. Starting from traffic class 0 in consecutive and ascending order. [Table](#page-55-3) [7.4](#page-55-3) shows an example of traffic class to egress port queue mapping, if only 4 queues are provided by an Ethernet switch hardware.

**Table 7.4: In this table,"Queue" to "Traffic class" at an egress port is depict**

<span id="page-55-0"></span>**[SWS\_EthSwt\_00133]**{OBSOLETE} dReplaced by [\[SWS\\_EthSwt\\_CONSTR\\_00495\]](#page-55-1). The Ethernet switch configuration shall support to configure the linkage between the priority of an received Ethernet frame and the according queue of an egress port via the traffic class assignment. Therefore the priority to traffic class assignment at an ingress port (exclusively either via [EthSwtPortTrafficClassAssignment](#page-201-0) or [Eth-](#page-209-1)[SwtPortPriorityTrafficClassAssignment](#page-209-1)) and the traffic class to a queue assignment at the egress port ( via [EthSwtPortQueueTrafficClassAssignment](#page-194-0))

<span id="page-55-1"></span>**[SWS\_EthSwt\_CONSTR\_00495]**{DRAFT} dThe Ethernet switch configuration shall support to configure the linkage between the priority of an received Ethernet frame

56 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-55-3"></span>**Traffic Class Queue (if 4 Queues available)**

0 0 1 1 2 2 3 3

shall be configured.c*[\(SRS\\_Eth\\_00121\)](#page-20-2)*

Regenerated Priority

**port queues**

IPV

AUTOSAR CP R23-11

Egress Port

and the according queue of an egress port via the traffic class assignment. Therefore the priority to traffic class assignment at an ingress port (exclusively either via [EthSwtPortTrafficClassAssignment](#page-201-0) or [EthSwtPortPriorityTraffic-](#page-209-1)[ClassAssignment](#page-209-1)) and the traffic class to a queue assignment at the egress port ( via [EthSwtPortQueueTrafficClassAssignment](#page-194-0)) shall be configured.c*[\(SRS\\_-](#page-20-2)*

<span id="page-56-0"></span>**[SWS\_EthSwt\_00234]** dThe Parameter [EthSwtPortQueueMinimumLength](#page-194-1) shall define the minimum length for one queue of an dedicated egress port.c*[\(SRS\\_Eth\\_-](#page-20-2)*

**Note:** The actual queue length can be longer. The decision on the queue length is most likely to be taken by the Ethernet switch hardware or fixed by the Ethernet switch design. The definition of the minimum queue length in the configuration is supposed to

Each egress queue (see [EthSwtPortQueue](#page-193-1)) has to configure the algorithm to select the Ethernet frames for transmission. Therefore each egress queue has an mandatory sub containter [EthSwtPortEgressQueueTransmissionSelection](#page-195-1). [Eth-](#page-195-1)[SwtPortEgressQueueTransmissionSelection](#page-195-1) defines the selection algorithm via [EthSwtPortEgressQueueTransmissionSelectionAlgorithm](#page-195-2) (e.g. credit based shaper, asynchronous traffic shaper ... a.s.o.). Each [EthSwtPortQueue](#page-193-1) is connected to an port scheduler. The port scheduler has to schedule all connected egress queues. Each port scheduler has an mandatory sub container [EthSwtPortE](#page-190-1)[gressScheduler](#page-190-1) which defines the scheduler algorithm via [EthSwtPortSched](#page-190-2)[ulerAlgorithm](#page-190-2) (e.g. strict priority, weighted round robin ... a.s.o.). Multiple egress schedulers at the same egress port could be configured and connected in an cascaded manner. Thus, the output of an egress scheduler is used as an input for the sub sequential egress port scheduler. [Figure](#page-57-0) [7.12](#page-57-0) shows examples for an egress port

57 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

guarantee that some priorities have enough egress buffer.

*[Eth\\_00121\)](#page-20-2)*

*[00121\)](#page-20-2)*

structure.

Port Scheduler

Port Scheduler

(Strict

Prio, WRR)

(Strict

Prio, WRR)

Port

Scheduler

(Strict Prio,

WRR)

Transmission selection

Traffic class assignment

Transmission selection Traffic class assignment

Transmission selection Traffic class assignment

Transmission selection Traffic class assignment

Transmission selection

Traffic class assignment

Transmission selection Traffic class assignment

Transmission selection Traffic class assignment

<span id="page-57-0"></span>Transmission selection Traffic class assignment

**Figure 7.12: Examples for an egress port structure**

The port scheduler algorithm schedule its input (either an egress queue or an egress port scheduler) by considering the according properties (e.g. traffic class assignment). Once the port scheduler algorithm has decided which of its input should be handled, the port scheduler select an Ethernet frame from the according egress queue based

• If the transmission selection alogrithm is configured as credit based shaper, then the according egress queue is handled as FIFO. The egress queue has an budget of credits, which is increased in the idle phase and decreased for each transmis-

• If the transmission selection alogrithm is configured as asynchronous traffic shaper, then the according egress queue is handled as queue. Each Ethernet frame of the queue has an assigned eligibility time. According the eligibility time a Ethernet frame is selected from this egress queue. The Ethernet frames are not handled according the arrival in this egress queue, but according the assigned

• If the transmission selection alogrithm is configured as unshaped, then the ac-

• If the transmission selection alogrithm is configured as enhanced traffic shaping,

Note: The parameterization of the egress port influences the latency of Ethernet frames

58 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

then the according egress queue is handled is handled as queue

Queue 1

Queue 2

Queue 3

Queue 1

Queue 2

Queue 3

on the configured transmission selection algorithm:

sion of Ethernet frame from this egress queue.

cording egress queue is handled as FIFO

within the network.

eligibility time which has been added at the ingress side

**…** Queue n

**…** Queue n

The configuration of the egress port schedulers is done with the container [EthSwt-](#page-190-1)[PortEgressScheduler](#page-190-1) and its sub-container [EthSwtPortEgressScheduler-](#page-191-1)[Predecessor](#page-191-1) with multiplicity 1 to \*. Egress port scheduler connect its predecessors with the predecessor references [EthSwtPortEgressPredecessorRef](#page-192-1). An egress port scheduler could either have an further egress port scheduler or a egress port

<span id="page-58-2"></span>**[SWS\_EthSwt\_00132]**{OBSOLETE} dReplaced by[\[SWS\\_EthSwt\\_00613\]](#page-58-3). The configuration of the Ethernet switch driver shall support different egress port structures by the

<span id="page-58-3"></span>**[SWS\_EthSwt\_00613]**{DRAFT} dIf an Ethernet frame is added to an [EthSwt-](#page-193-1)[PortQueue](#page-193-1), then the Ethernet switch shall handle this Ethernet frame according the configured transmission selection algorithm ([EthSwtPortEgressQueueTrans](#page-195-1)[missionSelection](#page-195-1)) of this [EthSwtPortQueue](#page-193-1) and with respect to the configured egress port structure ([EthSwtPortEgressScheduler](#page-190-1), [EthSwtPortEgressS](#page-191-1)[chedulerPredecessor](#page-191-1)) of the corresponding egress port ([EthSwtPortEgress](#page-187-1))c

An Ethernet frame which is selected by the very last [EthSwtPortEgressScheduler](#page-190-1), will be transfered from the egress queue to the Ethernet network. As preparation for the transmission a so-called "Priority Code Point Encoding" and "VLAN forwarding" is performed. This is the last procession stage in the frame forwarding process. This processing stage ensure that all information of the Ethernet frame meta information are written in the Ethernet frame before the frame is forwared to an PHY. The Ethernet frame meta information contain the latest state of the Ethernet frame from the path through the Ethernet switch. An Example for the content of an Ethernet frame meta

• [EthSwtPortOutboundVlanPriorityAssignmentOutboundVlanPrior](#page-204-2)[ity](#page-204-2): the Ethernet frame will be transmitted with this priority in the VLAN-tag

• [EthSwtVlanForwardingType](#page-232-0) set to [ETHSWT\\_SENT\\_TAGGED](#page-232-1): the Etherent

Switch Management enables the possibility to control an Ethernet frame regarding a Switch-Port specific ingress and egress handling as well as providing a Switch-Port specific timestamp. This functionality is essential for other BSW modules, in particular for EthTSyn, which requires Port specific information associated to a time synchroniza-

59 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

configuration [EthSwtPortEgressScheduler](#page-190-1).c*[\(SRS\\_Eth\\_00121\)](#page-20-2)*

*[\(SRS\\_Eth\\_00121,](#page-20-2) [SRS\\_Eth\\_00179,](#page-21-2) [SRS\\_Eth\\_00180\)](#page-21-0)*

frame will be transmitted with an VLAN-tag

<span id="page-58-0"></span>**7.1.5.3 Switch Management support**

tion or path-delay measurement frame.

<span id="page-58-1"></span>**7.1.5.2.10 Transmission on the network**

queue as predecessor.

information:

For an introduction of the basic HW architecture and interaction, please refer to [\[4,](#page-12-5)

if [EthSwtManagementSupportApi](#page-147-0) is set to TRUE.c*[\(SRS\\_BSW\\_00171,](#page-18-6) [SRS\\_Eth\\_-](#page-21-3)*

Note: Switch management APIs support the EthIf to gather / modify Switch-Port spe-

shall support the Ethernet Driver to gather the Switch specific management information out of an Ethernet frame for reception or to prepare an Ethernet frame for management mode conformant frame transmission, e.g. the egress route of a frame.c*[\(SRS\\_Eth\\_-](#page-21-3)*

<span id="page-59-2"></span>**[SWS\_EthSwt\_00242]** dThe Switch Driver management APIs [EthSwt\\_EthTxPro](#page-98-4)[cessFrame](#page-98-4) and [EthSwt\\_EthTxFinishedIndication](#page-99-5) shall return immediately, if [EthSwt\\_SetMgmtInfo](#page-97-6) has not been called before a call of [EthSwt\\_EthTxPro-](#page-98-4)

60 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-59-0"></span>**[SWS\_EthSwt\_00240]** dThe Switch driver shall offer Switch management APIs

SWS\_EthernetDriver].

*[00125\)](#page-21-3)*

*[00125\)](#page-21-3)*

• [EthSwt\\_EthRxProcessFrame](#page-94-6)

• [EthSwt\\_EthTxPrepareFrame](#page-96-4)

• [EthSwt\\_EthRxProcessFrame](#page-94-6)

• [EthSwt\\_EthTxPrepareFrame](#page-96-4)

• [EthSwt\\_SetMgmtInfo](#page-97-6)

[cessFrame](#page-98-4).c*[\(SRS\\_Eth\\_00125\)](#page-21-3)*

• [EthSwt\\_EthRxFinishedIndication](#page-95-3)

• [EthSwt\\_EthTxAdaptBufferLength](#page-97-5)

• [EthSwt\\_EthTxProcessFrame](#page-98-4) and

• [EthSwt\\_EthTxFinishedIndication](#page-99-5)

• [EthSwt\\_SetMgmtInfo](#page-97-6)

cific communication attributes.

• [EthSwt\\_EthRxFinishedIndication](#page-95-3)

• [EthSwt\\_EthTxAdaptBufferLength](#page-97-5)

• [EthSwt\\_EthTxProcessFrame](#page-98-4) and

• [EthSwt\\_EthTxFinishedIndication](#page-99-5)

<span id="page-59-1"></span>**[SWS\_EthSwt\_00241]** dThe Switch Driver management APIs

For more details regarding time measurement with Switches, please refer to [\[15,](#page-12-16)

<span id="page-60-2"></span>**[SWS\_EthSwt\_00243]** dThe Switch driver shall access the port specific hardware time stamps if EthSwtPortTimeStampSupport of the port is set to TRUE.c*[\(SRS\\_BSW\\_-](#page-18-6)*

<span id="page-60-4"></span>**[SWS\_EthSwt\_00378]** dIf [EthSwt\\_PortEnableTimeStamp](#page-99-6) is called for a PortIdx, the switch driver shall enable the time-stamping for this port if [EthSwtPortTimeS-](#page-184-0)

<span id="page-60-3"></span>**[SWS\_EthSwt\_00245]** dThe Switch driver shall inform the EthIf about the availability of port specific ingress and egress timestamps using the APIs EthIf\_SwitchIngressTimeStampIndication and EthIf\_SwitchEgressTimeStampIndication , if [EthSwtGlobalTimeSup-](#page-145-1)

**Note:** Global Time support typically requires the activation of the Switch management

<span id="page-60-1"></span>**7.1.5.5 Counter synchronization of Ethernet switches which are connected via**

Some Ethernet Switches provide the possibility to synchronize their internal clock. For Ethernet switches which are connected via uplink ports it is not necessary to measure the delay between the connected uplink ports, if the clock synchronization clock is

**[SWS\_EthSwt\_00408]** dThe Switch driver shall enable clock synchronization with another Ethernet switch to which it is connected via uplink port, if [EthSwtClockSyn-](#page-157-2)

**[SWS\_EthSwt\_CONSTR\_00409]** dThe port specific timestamping (EthSwtPortTimeStampSupport) can be set to TRUE, if clock synchronization for connected Ethernet switches is deactivated ([EthSwtClockSynchronizationSupport](#page-157-2) set to FALSE).c

**[SWS\_EthSwt\_CONSTR\_00410]** dThe port specific timestamping ([EthSwtPort-](#page-184-0)[TimeStampSupport](#page-184-0)) can be set to TRUE, if [EthSwtClockSynchronization-](#page-157-2)[Support](#page-157-2) is activated and [EthSwtPortRole](#page-184-1) is not [ETHSWT\\_UP\\_LINK\\_PORT](#page-184-2). Eth-SwtPorts with [EthSwtPortRole](#page-184-1) [ETHSWT\\_UP\\_LINK\\_PORT](#page-184-2) are connected to another Ethernet switch and not considered for the time delay compensation, if [EthSwt-](#page-157-2)

61 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

activated ([EthSwtClockSynchronizationSupport](#page-157-2) set to TRUE).

[tampSupport](#page-184-0) is set to TRUE for this port.c*[\(SRS\\_Eth\\_00125\)](#page-21-3)*

[portApi](#page-145-1) is set to TRUE.c*[\(SRS\\_Eth\\_00125\)](#page-21-3)*

support functionality within the Switch device.

[chronizationSupport](#page-157-2) is set to TRUE.c*()*

[ClockSynchronizationSupport](#page-157-2) is activated.c*()*

**uplink ports**

*()*

<span id="page-60-0"></span>**7.1.5.4 Global Time support**

SWS\_TimeSyncOverEthernet].

*[00171,](#page-18-6) [SRS\\_Eth\\_00125\)](#page-21-3)*

<span id="page-61-0"></span>**7.1.5.6 Verification of Configuration**

• Verify the switch configuration

reconfigured.

and diagnostic functionalities

controller.

the steps inside the function are implementation specific.

to apply some verification on the switch configuration.

<span id="page-61-1"></span>**7.1.5.7 Testing and Diagnostic of Switch Ports**

• [EthSwt\\_GetPortSignalQuality](#page-101-6)

• [EthSwt\\_GetPortIdentifier](#page-102-5)

• [EthSwt\\_GetSwitchIdentifier](#page-103-5)

• [EthSwt\\_WritePortMirrorConfiguration](#page-104-5)

using the optional function [EthSwt\\_SetForwardingMode](#page-101-5)

uration.

*[\(SRS\\_Eth\\_00126\)](#page-21-4)*

There are some situations where the Host controller needs to verify the Switch config-

<span id="page-61-2"></span>**[SWS\_EthSwt\_00292]** dIf the parameter [EthSwtVerifyConfigApi](#page-152-0) is set to TRUE the function [EthSwt\\_VerifyConfig](#page-100-4) shall be used to verify switch configuration.c

**Implementation hint:** As Switch configuration is highly HW-Architecture dependent

In some use cases, it is necessary to stop frame forwarding during the verification

The function [EthSwt\\_VerifyConfig](#page-100-4) could for example do the following steps:

• Stop frame forwarding by calling [EthSwt\\_SetForwardingMode\(](#page-101-5)FALSE).

by calling [EthSwt\\_SetForwardingMode\(](#page-101-5)TRUE)(if disabled in step 1).

• In case the switch configuration is valid then frame forwarding shall be enabled

• In case the switch configuration is not valid then the switch shall be reset and

**Note:** Please note that a reset of the Host Controller does not necessarily need a reset of the connected Switch HW. This needs to be evaluated individually very carefully as a reset raises the risk of uncontrolled communication during reset phase of the host

**Note:** The Verification of the Switch Configuration as described above is just an example how and when this Verification may be done. It is very dependent on the used switch HW as well as the individual HW-Architecture and even Power supply and Reset strategy of the Switch of the ECU how the Configuration is verified or even how it can be verified. The only thing what this Module specifies is the interface to the upper layer

If configured, the Ethernet Switch Driver provides following interfaces to apply Testing

62 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

• [EthSwt\\_ReadPortMirrorConfiguration](#page-105-4)

• [EthSwt\\_GetPortCableDiagnosticsResult](#page-111-4)

The Availabiliy of these functions is strongly depending on the possibilities of the used

**[SWS\_EthSwt\_00376]** dIf [EthSwtLowPowerModeSupport](#page-147-1) is set to TRUE and at least one EthSwtPort of a Ethernet switch is enabled and the corresponding Ethernet switch HW is in an inactive or low power mode the Ethernet switch HW shall be set

**[SWS\_EthSwt\_00377]** dIf [EthSwtLowPowerModeSupport](#page-147-1) is set to TRUE and no EthSwtPort for a certain Ethernet switch is enabled, the corresponding Ethernet switch

Section 7.2 "Error Handling" of the document [\[10,](#page-12-11) SWS\_BSW General] describes the error handling of the Basic Software in detail. Above all, it constitutes a classification

Based on this foundation, the following section specifies particular errors arranged in

63 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

to an active mode in which forwarding of Ethernet frames is possible.c*()*

scheme consisting of five error types which may occur in BSW modules.

HW shall be set to an inactive or low power mode.c*()*

• [EthSwt\\_GetPortMirrorState](#page-106-7)

• [EthSwt\\_SetPortMirrorState](#page-107-4)

• [EthSwt\\_SetPortLoopbackMode](#page-109-6)

• [EthSwt\\_SetPortTestMode](#page-108-6)

• [EthSwt\\_SetPortTxMode](#page-109-7)

• [EthSwt\\_GetCfgDataRaw](#page-112-5)

• [EthSwt\\_GetCfgDataInfo](#page-112-6)

<span id="page-62-0"></span>**7.1.5.8 Low Power Mode Support**

<span id="page-62-1"></span>**7.2 Error Classifications**

the respective subsections below

Transceiver-(Phy)-HW.

ETHSWT\_E\_INV\_API 0x05

<span id="page-63-0"></span>**7.2.1 Development Errors**

Invalid API which is not available by another

*[BSW\\_00323,](#page-18-3) [SRS\\_BSW\\_00369\)](#page-19-1)*

*[00369,](#page-19-1) [SRS\\_Eth\\_00118\)](#page-20-3)*

c*[\(SRS\\_BSW\\_00385\)](#page-19-4)*

module

*[00118\)](#page-20-3)*

<span id="page-63-5"></span>**[SWS\_EthSwt\_00001] Definiton of development errors in module EthSwt** d

Invalid switch port index ETHSWT\_E\_INV\_SWITCHPORT\_IDX 0x06 Invalid Controller Index ETHSWT\_E\_INV\_CTRL\_IDX 0x07 Invalid input parameter ETHSWT\_E\_INV\_PARAM 0x08 Invalid configuration ETHSWT\_E\_INIT\_FAILED 0x09

**Note:** Please note that in case of variant pre-compile NULL\_PTR is allowed.

In order to resolve this conflict, this check has been implemented.

<span id="page-63-1"></span>**[SWS\_EthSwt\_00009]** dIf development error detection is enabled, the function [Eth-](#page-73-4)[Swt\\_Init](#page-73-4) shall check the parameter [CfgPtr](#page-73-5) for being valid. If the check fails, [EthSwt\\_Init](#page-73-4) shall raise the development error ETHSWT\_E\_INIT\_FAILED.c*[\(SRS\\_-](#page-18-3)*

<span id="page-63-4"></span>**[SWS\_EthSwt\_00164]** dThe switch driver shall check whether the lower layer driver, i.e. the EthTrcv provides the APIs which can be called by an upper layer module (EthIf) of the switch driver and will be forwarded to the lower layer. In case of missing APIs, the switch driver shall raise the development error ETHSWT\_E\_INV\_API if APIs are missing in the lower layer module.c*[\(SRS\\_BSW\\_00369,](#page-19-1) [SRS\\_BSW\\_00386,](#page-19-5) [SRS\\_Eth\\_-](#page-20-3)*

**Note:** This check will be performed upon calling a certain API. For this check the input parameter SwitchPortIdx and a configuration table which needs to be derived from the configuration of the Ethernet transceiver drivers which are attached to the Ethernet switch driver are necessary. This functionality is necessary if development error tracing is activated. This check is necessary because an Ethernet switch driver API can be called by an upper layer module with the argument SwitchPortIdx. This value of this SwitchPortIdx can be in a valid range, but some Ethernet transceiver driver which are used by the switch driver support the API and some do not support this API.

<span id="page-63-2"></span>**[SWS\_EthSwt\_00156]** dThe function [EthSwt\\_SetSwitchPortMode](#page-75-4) shall check whether the EthTrcv\_SetTransceiverMode API of the indexed transceiver driver is available by checking whether for this SwitchPortIdx the corresponding EthTrcv API is available. If this is not the case, the function shall raise the development error ETHSWT\_E\_INV\_API.c*[\(SRS\\_BSW\\_00413,](#page-19-0) [SRS\\_BSW\\_00323,](#page-18-3) [SRS\\_BSW\\_-](#page-19-1)*

<span id="page-63-3"></span>**[SWS\_EthSwt\_00157]** dThe function [EthSwt\\_GetSwitchPortMode](#page-76-5) shall check whether the EthTrcv\_GetTransceiverMode API of the indexed transceiver driver is available by checking whether for this SwitchPortIdx the corresponding EthTrcv

64 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Type of error Related error code Error value* Invalid switch index ETHSWT\_E\_INV\_SWITCH\_IDX 0x01 EthSwt module was not initialized ETHSWT\_E\_UNINIT 0x02 Invalid pointer in parameter list ETHSWT\_E\_PARAM\_POINTER 0x03

API is available. If this is not the case, the function shall raise the development error ETHSWT\_E\_INV\_API.c*[\(SRS\\_BSW\\_00413,](#page-19-0) [SRS\\_BSW\\_00323,](#page-18-3) [SRS\\_BSW\\_-](#page-19-1)*

<span id="page-64-1"></span>**[SWS\_EthSwt\_00386]** dIf development error detection is activated by EthSwtDev-ErrorDetect, all functions except [EthSwt\\_Init](#page-73-4) shall check that the service [Eth-](#page-73-4)[Swt\\_Init](#page-73-4) was previously called. If the check fails, the function shall raise the devel-

<span id="page-64-2"></span>**[SWS\_EthSwt\_00387]** dIf development error detection is activated by EthSwtDev-ErrorDetect, all functions with input parameter SwitchIdx shall check the parameter for being valid. If the check fails, the functions shall raise the development error ETH-

<span id="page-64-3"></span>**[SWS\_EthSwt\_00389]** dIf development error detection is enabled, all functions with input parameter SwitchPortIdx or PortIdx shall check the parameter for being valid. If the check fails, the functions shall raise the development error ETHSWT\_E\_-

<span id="page-64-4"></span>**[SWS\_EthSwt\_00390]** dIf development error detection is enabled, all functions with input parameter CtrlIdx shall check the parameter for being valid. If the check fails, the functions shall raise the development error ETHSWT\_E\_INV\_CTRL\_IDX.c*[\(SRS\\_-](#page-18-7)*

<span id="page-64-5"></span>**[SWS\_EthSwt\_00391]** dIf development error detection is enabled, all functions with input parameter BufIdx shall check the parameter for being valid. If the check fails, the functions shall raise the development error ETHSWT\_E\_INV\_PARAM.c*[\(SRS\\_BSW\\_-](#page-18-7)*

<span id="page-64-6"></span>**[SWS\_EthSwt\_00392]** dIf development error detection is enabled, all functions with inout or output pointer parameter shall check the parameter for being valid. If the check fails, the functions shall raise the development error ETHSWT\_E\_PARAM\_POINTER.c

<span id="page-64-7"></span>**[SWS\_EthSwt\_00393]** dIf development error tracing is activated by [EthSwtDevEr](#page-138-1)[rorDetect](#page-138-1), the functions which call an Ethernet Transceiver API and do not obtain the functionality directly from the switch port interface shall check whether the API of the indexed transceiver driver is available. If this is not the case, the functions shall

<span id="page-64-0"></span>**[SWS\_EthSwt\_00154]** dIf development error detection is activated by EthSwt-DevErrorDetect, the function [EthSwt\\_GetLinkState](#page-79-4) shall check whether the EthTrcv\_GetLinkState API of the indexed transceiver driver is available by checking whether for this SwitchPortIdx the corresponding EthTrcv API is available. If this is not the case, the function shall raise the development error ETHSWT\_- E\_INV\_API.c*[\(SRS\\_Eth\\_00118,](#page-20-3) [SRS\\_Eth\\_00119,](#page-20-4) [SRS\\_BSW\\_00413,](#page-19-0) [SRS\\_BSW\\_-](#page-18-3)*

65 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

raise the development error ETHSWT\_E\_INV\_API.c*[\(SRS\\_BSW\\_00350\)](#page-18-7)*

opment error ETHSWT\_E\_UNINIT.c*[\(SRS\\_BSW\\_00350\)](#page-18-7)*

SWT\_E\_INV\_SWITCH\_IDX.c*[\(SRS\\_BSW\\_00350\)](#page-18-7)*

INV\_SWITCH\_IDX.c*[\(SRS\\_BSW\\_00350\)](#page-18-7)*

*[00369,](#page-19-1) [SRS\\_Eth\\_00118\)](#page-20-3)*

*[BSW\\_00350\)](#page-18-7)*

*[\(SRS\\_BSW\\_00350\)](#page-18-7)*

*[00323,](#page-18-3) [SRS\\_BSW\\_00369\)](#page-19-1)*

*[00350\)](#page-18-7)*

<span id="page-65-0"></span>**7.2.2 Runtime Errors**

<span id="page-65-1"></span>**7.2.3 Transient Faults**

There are no transient faults.

<span id="page-65-2"></span>**7.2.4 Production Errors**

<span id="page-65-4"></span>**[SWS\_EthSwt\_00113]** d

Detection Criteria:

There are no production errors.

<span id="page-65-3"></span>**7.2.5 Extended Production Errors**

Recommended DTC: N/A

Secondary Parameters: N/A Time Required: N/A Monitor Frequency N/A MIL illumination: N/A

c*[\(SRS\\_BSW\\_00385\)](#page-19-4)*

Error Name: ETHSWT\_E\_ACCESS Short Description: Ethernet Switch Access Failure

c*()*

<span id="page-65-6"></span>**[SWS\_EthSwt\_00434] Definiton of runtime errors in module EthSwt** d

*Type of error Related error code Error value* Initialization of ports is not finished ETHSWT\_INIT\_NOT\_COMPLETED 0x01

Long Description: This production error shall be issued when the switch is not accessible.

**Table 7.5: ETHSWT\_E\_ACCESS**

66 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-65-5"></span>Fail When access to the Ethernet Switch

Pass When access to the Ethernet Switch

status

to DEM.

status

to DEM.

fails the module shall report the extended production error with event

DEM\_EVENT\_STATUS\_PREFAILED

succeeds the module shall report the extended production error with event

DEM\_EVENT\_STATUS\_PREPASSED

mode together with the Ethernet transceiver mode and the mode of the two referenced modules was found inconsistent the module shall report the extended production error with event

DEM\_EVENT\_STATUS\_PREFAILED

DEM\_EVENT\_STATUS\_PREPASSED

mode together with the Ethernet transceiver mode and the mode of the two referenced modules was found consistent the module shall report the extended production error with event

<span id="page-66-0"></span>**[SWS\_EthSwt\_00395]** d

Detection Criteria:

Recommended DTC: N/A

Secondary Parameters: N/A Time Required: N/A Monitor Frequency N/A MIL illumination: N/A

c*[\(SRS\\_BSW\\_00385\)](#page-19-4)*

Error Name: ETHSWT\_E\_SYNCPORT2PHY

<span id="page-66-1"></span>modes.

transceiver Mode.

Short Description: Ethernet switch port and the referenced Ethernet transceiver are in contradicting

Long Description: While getting the Ethernet switch port mode, the Ethernet switch driver detected

**Table 7.6: ETHSWT\_E\_SYNCPORT2PHY**

67 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

an inconsistent state between Ethernet switch port and the referenced Ethernet

Fail When getting the Ethernet switch port

Pass When getting the Ethernet switch port

status

to DEM.

status

to DEM.

<span id="page-67-0"></span>**8 API specification**

This chapter lists all types included from the following files:

*Module Header File Imported Type* ComStack\_Types ComStackTypes.h TimeStampType (draft) Dem Rte\_Dem\_Type.h Dem\_EventIdType

<span id="page-67-2"></span>**[SWS\_EthSwt\_00002] Definition of imported datatypes of module EthSwt** d

Rte\_Dem\_Type.h Dem\_EventStatusType Eth\_GeneralTypes.h Eth\_BufIdxType Eth\_GeneralTypes.h Eth\_CounterType Eth\_GeneralTypes.h Eth\_DataType Eth\_GeneralTypes.h Eth\_MacVlanType Eth\_GeneralTypes.h Eth\_ModeType Eth\_GeneralTypes.h Eth\_RxStatsType

Eth\_GeneralTypes.h Eth\_TxErrorCounterValuesType

Eth\_GeneralTypes.h EthTrcv\_PhyLoopbackModeType Eth\_GeneralTypes.h EthTrcv\_PhyTestModeType Eth\_GeneralTypes.h EthTrcv\_PhyTxModeType

Eth\_GeneralTypes.h EthTrcv\_WakeupReasonType

Mka.h Mka\_ConfidentialityOffsetType (DRAFT) Mka.h Mka\_MacSecConfigType (DRAFT) Mka.h Mka\_SakKeyPtrType (DRAFT) Mka.h Mka\_Stats\_Rx\_ScType (DRAFT) Mka.h Mka\_Stats\_Rx\_SecYType (DRAFT) Mka.h Mka\_Stats\_SecYType (DRAFT) Mka.h Mka\_Stats\_Tx\_ScType (DRAFT) Mka.h Mka\_Stats\_Tx\_SecYType (DRAFT)

Mka.h Mka\_ValidateFramesType (DRAFT)

Rte\_NvM\_Type.h NvM\_BlockIdType Rte\_NvM\_Type.h NvM\_BlockRequestType

Rte\_NvM\_Type.h NvM\_RequestResultType Spi.h Spi\_AsyncModeType Spi.h Spi\_ChannelType Spi.h Spi\_DataBufferType

Spi.h Spi\_NumberOfDataType

5

68 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Eth\_GeneralTypes.h Eth\_TxStatsType Eth\_GeneralTypes.h EthTrcv\_BaudRateType Eth\_GeneralTypes.h EthTrcv\_CableDiagResultType Eth\_GeneralTypes.h EthTrcv\_DuplexModeType Eth\_GeneralTypes.h EthTrcv\_LinkStateType

<span id="page-67-1"></span>**8.1 Imported types**

Eth

EthTrcv

Mka

NvM

Spi

4

ETHSWT\_STATE\_UNINIT 0x00 Switch is not yet configured ETHSWT\_STATE\_INIT 0x01 Switch driver is initialized

ETHSWT\_STATE\_ACTIVE 0x03 Switch is active *Description* Status supervision used for Development Error Detection. The state shall be available for

69 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-68-9"></span><span id="page-68-8"></span><span id="page-68-6"></span><span id="page-68-5"></span>0x02 Port initialization is completed

Spi.h Spi\_SequenceType

Std\_Types.h Std\_VersionInfoType

<span id="page-68-4"></span>**[SWS\_EthSwt\_00123] Definition of datatype EthSwt\_StateType** d

<span id="page-68-3"></span>**[SWS\_EthSwt\_00165] Definition of datatype EthSwt\_ConfigType** d

<span id="page-68-7"></span>implementation specific *Type* –

*Comment* – *Description* Implementation specific structure of the post build configuration.

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

ETHSWT\_STATE\_ PORTINIT\_COMPLETED

debugging.

c*()*

*Range*

<span id="page-68-0"></span>**8.2 Type definitions**

<span id="page-68-1"></span>**8.2.1 EthSwt\_StateType**

*Name* EthSwt\_StateType *Kind* Enumeration

*Available via* Eth\_GeneralTypes.h

<span id="page-68-2"></span>**8.2.2 EthSwt\_ConfigType**

*Kind* Structure

*Available via* EthSwt.h

c*[\(SRS\\_BSW\\_00395\)](#page-19-7)*

*Elements*

*Name* EthSwt\_ConfigType

c*[\(SRS\\_BSW\\_00406\)](#page-19-6)*

<span id="page-69-7"></span>– If hardware learning disabled, the switch must not learn new MAC addresses

– If hardware learning enabled, the switch learns new MAC addresses

– If software learning enabled, the hardware

host CPU

learning is disabled and the switch forwards packets with an unknown source address to a

<span id="page-69-0"></span>**8.2.3 EthSwt\_MacLearningType**

*Name* EthSwt\_MacLearningType

ETHSWT\_ MACLEARNING\_ HWDISABLED

ETHSWT\_ MACLEARNING\_ HWENABLED

ETHSWT\_ MACLEARNING\_ SWENABLED

*Description* The interpretation of this value

*Available via* Eth\_GeneralTypes.h

<span id="page-69-1"></span>**8.2.4 EthSwt\_MgmtInfoType**

*Kind* Structure

*Elements*

*Name* EthSwt\_MgmtInfoType

*Available via* Eth\_GeneralTypes.h

<span id="page-69-2"></span>**8.2.5 EthSwt\_PortMirrorCfgType**

*Name* EthSwt\_PortMirrorCfgType

srcMacAddrFilter

*Type* Array of uint8

*Size* 6

*Kind* Structure

*Elements*

c*[\(SRS\\_Eth\\_00125\)](#page-21-3)*

<span id="page-69-6"></span>SwitchIdx

SwitchPortIdx

*Type* uint8 *Comment* Switch index

*Type* uint8

c*[\(SRS\\_Eth\\_00087\)](#page-19-2)*

*Kind* Enumeration

*Range*

<span id="page-69-3"></span>**[SWS\_EthSwt\_00227] Definition of datatype EthSwt\_MacLearningType** d

<span id="page-69-5"></span>**[SWS\_EthSwt\_91002] Definition of datatype EthSwt\_MgmtInfoType** d

*Comment* Port index of the switch

*Description* Type for holding the management information received/transmitted on Switches (ports).

<span id="page-69-4"></span>**[SWS\_EthSwt\_91017] Definition of datatype EthSwt\_PortMirrorCfgType** d

<span id="page-69-8"></span>5

70 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[0..255,0..255,0..255,0..255,0..255,0..255] that should be mirrored. If set to 0,0,0,0,0,0, no source MAC address filtering shall take place.

[0..255,0..255,0..255,0..255,0..255,0..255] that should be mirrored. If set to 0,0,0,0,0,0, no destination MAC address filtering shall take place.

MirroringPacketDivider = 2 means every second frames is mirrored

No VLAN retagging; 0x01 == VLAN retagging; 0x02 == VLAN Double

be mirrored. The bit mask is calculated depending of the values of Eth SwtPortIdx. (e.g. set EthSwtPortIdx == 2 => TrafficDirectionIngressBit Mask = 0b0000 0000 0000 0000 0000 0000 0000 0100). 0b0 == enable ingress port mirroring 0b1 == disable ingress port mirroring Example: TrafficDirectionIngressBitMask = 0b0000 0000 0000 0000 0000 0000 0000 0100 => Ingress traffic mirroring is enabled of

be mirrored. The bit mask is calculated depending of the values of Eth SwtPortIdx. (e.g. set EthSwtPortIdx == 2 => TrafficDirectionEgressBit Mask = 0b0000 0000 0000 0000 0000 0000 0000 0100). 0b0 == enable egress port mirroring 0b1 == disable egress port mirroring Example: TrafficDirectionEgressBitMask = 0b0000 0000 0000 0000 0000 0000 0000 0001 => Egress traffic mirroring is enabled of

if MirroringMode is set to 0x01 (VLAN re-tagging). If the value is set to 65535, the value shall be ignored, because the VLAN address for re-tagging is provided by the Ethernet switch configuration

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

71 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

4

*Comment* Specifies the source MAC address

*Comment* Specifies the destination MAC address

tagging

dstMacAddrFilter

VlanIdFilter

*Type* Array of uint8

*Size* 6

*Type* uint16

*Type* uint8

*Type* uint8

TrafficDirectionIngressBitMask *Type* uint32

TrafficDirectionEgressBitMask *Type* uint32

*Type* uint8

*Type* uint16

CapturePortIdx

ReTaggingVlanId

DoubleTaggingVlanId

MirroringPacketDivider

MirroringMode

double-tagging if MirroringMode is set to 0x02 (VLAN double tagging). If the value is set to 65535, the value shall be ignored, because the VLAN address for double tagging is provided by the Ethernet switch

4

configuration *Description* The EthSwt\_PortMirrorCfgType specify the port mirror configuration which is set up per Ethernet

<span id="page-71-2"></span>**[SWS\_EthSwt\_91020] Definition of datatype EthSwt\_PortMirrorStateType** d

*Description* Type to request or obtain the port mirroring state (enable/disable) for a particular port mirror

<span id="page-71-5"></span>**[SWS\_EthSwt\_91033] Definition of Std\_ReturnType-extension for module EthSwt**

*Description* Overlayed return value of Std\_ReturnType for Ethernet switch driver API EthSwt\_WritePortMirror

72 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

configuration are not accessible by the Ethernet switch driver)

Configuration, if the port mirroring configuration is not supported by Ethernet switch driver or by the Ethernet switch hardware (e.g. the configured mirrored traffic direction (see SWS\_EthSwt\_91017 "TrafficDirectionIngressBitMask" and "TrafficDirectionEgressBitMask") for ingress and egress traffic of the same port is not supported, or the addressed Ethernet switch ports within the port mirror

*Range* 0x00 port mirroring disabled

Configuration. One port mirror configuration is maintained per Ethernet Switch.

*Comment* Specifies the VLAN address 0..4094 which shall be used for

switch. The configuration is written to the Ethernet switch driver by calling EthSwt\_WritePortMirror

<span id="page-71-4"></span>0x01 port mirroring enabled

0x02 port mirroring configuration is not

hardware

supported by Ethernet switch driver or by the Ethernet switch

*Type* uint16

*Available via* Eth\_GeneralTypes.h

<span id="page-71-0"></span>**8.2.6 EthSwt\_PortMirrorStateType**

*Name* EthSwt\_PortMirrorStateType

PORT\_MIRRORING\_

PORT\_MIRRORING\_

configuration per Ethernet switch.

DISABLED

ENABLED

*Kind* Enumeration

*Available via* Eth\_GeneralTypes.h

<span id="page-71-1"></span>**8.2.7 EthSwt\_ReturnType**

*Range* ETHSWT\_PORT\_

*Available via* Eth\_GeneralTypes.h

MIRRORING\_

<span id="page-71-3"></span>SUPPORTED

CONFIGURATION\_NOT\_

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

d

c*()*

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

0x01 Object used and EthSwt collects needed data

0x02 Object used and the upper layer does calculations

<span id="page-72-0"></span>**8.2.8 EthSwt\_MgmtOwner**

*Range*

c*()*

*Elements*

c*()*

*Name* EthSwt\_MgmtOwner *Kind* Enumeration

*Available via* Eth\_GeneralTypes.h

<span id="page-72-1"></span>**8.2.9 EthSwt\_Mgmt\_ObjectType**

*Name* EthSwt\_MgmtObjectType

<span id="page-72-3"></span>Validation

IngressTimestamp

EgressTimestamp

MgmtInfo

Ownership

*Available via* Eth\_GeneralTypes.h

*Kind* Structure

<span id="page-72-4"></span>**[SWS\_EthSwt\_91035] Definition of datatype EthSwt\_MgmtOwner** d

<span id="page-72-2"></span>0x00 Object unused

ETHSWT\_MGMT\_OBJ\_

ETHSWT\_MGMT\_OBJ\_ OWNED\_BY\_ETHSWT

ETHSWT\_MGMT\_OBJ\_ OWNED\_BY\_UPPER\_

*Description* Holds information if upper layer or EthSwt is owner of mgmt\_obj.

<span id="page-72-5"></span>**[SWS\_EthSwt\_91037] Definition of datatype EthSwt\_MgmtObjectType** d

*Type* [EthSwt\\_MgmtObjectValidType](#page-73-6)

*Type* TimeStampType

*Type* TimeStampType

*Type* [EthSwt\\_MgmtInfoType](#page-69-6)

*Type* [EthSwt\\_MgmtOwner](#page-72-2)

*Comment* The ownership of MgmtObj.

definitively unique within the RxIndication() / TxConfirmation() context.c*()*

*Comment* The validation information for the mgmt\_obj.

*Comment* The ingress timestamp value out of the switch.

*Comment* The egress timestamp value out of the switch.

*Description* Provides information about all struct member elements. The ownership gives information whether EthSwt has finished its activities in providing all struct member elements.

**[SWS\_EthSwt\_00433]** dA MgmtObject is just allowed to be owned between EthSwt and only one <UPPER\_LAYER>. The structure element can be identified unambiguously using the DataPtr in Rx- and BufIdx in Tx-context, because both elements are

73 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Comment* Received/Transmitted Management information of the switches.

UNUSED

LAYER

<span id="page-73-0"></span>**8.2.10 EthSwt\_MgmtObjectValidType**

*Name* EthSwt\_MgmtObjectValidType

<span id="page-73-6"></span>IngressTimestampValid

EgressTimestampValid

MgmtInfoValid

*Available via* Eth\_GeneralTypes.h

<span id="page-73-1"></span>**8.3 Function definitions**

*Service Name* EthSwt\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthSwt.h

c*[\(SRS\\_BSW\\_00101\)](#page-18-8)*

*Syntax* void EthSwt\_Init (

<span id="page-73-5"></span>)

*Description* Initializes the Ethernet Switch Driver

<span id="page-73-2"></span>**8.3.1 EthSwt\_Init**

*Type* Std\_ReturnType

*Type* Std\_ReturnType

*Type* Std\_ReturnType

able to detect inconsistencies.

This is a list of functions provided for upper layer modules.

<span id="page-73-3"></span>**[SWS\_EthSwt\_00006] Definition of API function EthSwt\_Init** d

<span id="page-73-4"></span>[const EthSwt\\_ConfigType\\*](#page-68-7) CfgPtr

*Parameters (in)* CfgPtr Points to the implementation specific structure

74 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Kind* Structure

*Elements*

c*()*

<span id="page-73-7"></span>**[SWS\_EthSwt\_91036] Definition of datatype EthSwt\_MgmtObjectValidType** d

*Comment* IngressTimestampValid shall be set to E\_NOT\_OK if ingress timestamp is not available

*Comment* EgressTimestampValid shall be set to E\_NOT\_OK if ingress timestamp is not available.

available(e.g. timeout). *Description* Will be set from EthSwt and marks EthSwt\_MgmtObject as valid or not. So the upper layer will be

*Comment* MgmtInfoValid shall be set to E\_NOT\_OK if ingress timestamp is not

<span id="page-74-0"></span>**[SWS\_EthSwt\_00007]** dThe function [EthSwt\\_Init](#page-73-4) shall store the access to the con-

<span id="page-74-1"></span>**[SWS\_EthSwt\_00008]** dThe function [EthSwt\\_Init](#page-73-4) shall change the state of all switches controlled by this Switch Driver from [ETHSWT\\_STATE\\_UNINIT](#page-68-8) to [ETHSWT\\_-](#page-68-9)

<span id="page-74-4"></span>**[SWS\_EthSwt\_00421]** dThe EthSwt shall check for enabled port mirror configuration. The enabled port mirror configuration shall be activated by reconfiguring the Ethernet switch hardware according to the port mirror configuration, before frame forwarding is

<span id="page-74-5"></span>**[SWS\_EthSwt\_00422]** dIf the PortMirrorState is set to 0x01 (port mirroring enabled), then the stored port mirror configuration for the given Ethernet switch shall be written to hardware registers of the given Ethernet switch and enable port mirroring.c*[\(SRS\\_-](#page-20-0)*

**[SWS\_EthSwt\_00423]** dIf the PortMirrorState is set to 0x00 (port mirroring disabled) the corresponding hardware registers of the given Ethernet switch shall be reset (to the

<span id="page-74-2"></span>**[SWS\_EthSwt\_00011]** dAfter initialization of the Ethernet switch within the [EthSwt\\_-](#page-129-4) [BackgroundTask](#page-129-4), the Ethernet switch shall enter an inactive or low power mode if [EthSwtLowPowerModeSupport](#page-147-1) is set to TRUE. If [EthSwtLowPowerModeSupport](#page-147-1) is not defined or set to FALSE the Ethernet switch shall enter an active state.c*[\(SRS\\_-](#page-18-8)*

Note: The execution of this function may take a long time (e.g. port structure, VLAN configuration, internal Ethernet switch engine ... a.s.o.) and therefore cannot be called by EcuM or BswM. Instead it should be called e.g. by a background task (see [Eth-](#page-129-4)

**[SWS\_EthSwt\_00374]** dAll Ethernet switch HW ports which are not configured as a EthSwtPort shall be switched off during initialization. This Ethernet switch HW ports

**[SWS\_EthSwt\_00375]** dAll EthSwtPorts shall be set to ETH\_MODE\_DOWN during ini-

<span id="page-74-3"></span>**[SWS\_EthSwt\_00016]** dThe function [EthSwt\\_Init](#page-73-4) shall check the access to the Ethernet Switch hardware, i.e. by trying to read or write registers during the configuration of the switch. If the access to the registers fails, the function shall raise the extended production error [ETHSWT\\_E\\_ACCESS](#page-65-5) and return E\_NOT\_OK.c*[\(SRS\\_BSW\\_00386\)](#page-19-5)*

**Note:** Access to the Ethernet Switch hardware is device dependent, e.g. access

75 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

through the Ethernet Controller Mii, access through SPI, ... etc.

figuration structure for subsequent API calls.c*[\(SRS\\_BSW\\_00101\)](#page-18-8)*

HW's default values) and the port mirroring shall be disabled.c*()*

[STATE\\_INIT](#page-68-9).c*[\(SRS\\_BSW\\_00101\)](#page-18-8)*

being enabled.c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

*[Eth\\_00123\)](#page-20-0)*

*[BSW\\_00101\)](#page-18-8)*

tialization.c*()*

[Swt\\_BackgroundTask](#page-129-4)).

shall never be switched on during runtimec*()*

<span id="page-75-0"></span>**8.3.2 EthSwt\_SetSwitchPortMode**

*Service Name* EthSwt\_SetSwitchPortMode

<span id="page-75-4"></span>)

*Return value* Std\_ReturnType E\_OK: success

*Description* Enables/disables the indexed switch port

for reduction of power consumption, if it is possible.c*()*

during the next [EthSwt\\_MainFunction](#page-128-8).c*[\(SRS\\_Eth\\_00118\)](#page-20-3)*

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00118\)](#page-20-3)*

*[00118\)](#page-20-3)*

turn E\_OK.c*()*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_SetSwitchPortMode ( uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_ModeType PortMode

<span id="page-75-1"></span>**[SWS\_EthSwt\_00018] Definition of API function EthSwt\_SetSwitchPortMode** d

SwitchPortIdx Index of the port at the addressed switch

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

PortMode ETH\_MODE\_DOWN: Disable the addressed Ethernet switch port at the given Ethernet switch

port at the given Ethernet switch

or ETHSWT\_STATE\_INIT.

<span id="page-75-2"></span>**[SWS\_EthSwt\_00019]** dThe function [EthSwt\\_SetSwitchPortMode](#page-75-4) shall put the indexed port of the switch into the specified mode. If EthSwtPort references an EthTrcv then the function EthTrcv\_SetTransceiverMode of the Ethernet Transceiver Driver shall additionally be called with the corresponding transceiver mode.c*[\(SRS\\_Eth\\_-](#page-20-3)*

**[SWS\_EthSwt\_00396]** dWhen calling the function [EthSwt\\_SetSwitchPortMode](#page-75-4) with mode ETH\_MODE\_DOWN, the EthSwt shall disable the Ethernet switch port directly

**[SWS\_EthSwt\_00397]** dWhen calling the function [EthSwt\\_SetSwitchPortMode](#page-75-4), the function shall check the access to the Ethernet switch driver. If the check fails, the function shall raise the extended production error [ETHSWT\\_E\\_ACCESS](#page-65-5) and return E\_NOT\_OK, otherwise pass the extended production error [ETHSWT\\_E\\_ACCESS](#page-65-5) and re-

<span id="page-75-3"></span>**[SWS\_EthSwt\_00398]** dIf EthSwtPort does not references an EthTrcv, EthSwt shall indicate a mode of the port by the API EthIf\_SwitchPortModeIndication latest

76 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

ETH\_MODE\_ACTIVE: Enable the addressed Ethernet switch

E\_NOT\_OK: The indexed switch port could not be set to Port Mode, or the function is called in state ETHSWT\_STATE\_UNINIT

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST: Enable the addressed Ethernet switch port at the given Ethernet switch and request to trigger a wake-up on the network. (This could be used e.g. for Ethernet hardware which is compatible with the OA TC10)

Ethernet switch is disabled ETH\_MODE\_ACTIVE: The Ethernet

E\_NOT\_OK: The mode of the indexed switch port could not be

switch port of the given Ethernet switch is enabled

ETHSWT\_STATE\_UNINIT or ETHSWT\_STATE\_INIT.

obtained, or the function is called in state

<span id="page-76-1"></span>**[SWS\_EthSwt\_00022]** dThe function [EthSwt\\_SetSwitchPortMode](#page-75-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwt-](#page-151-0)

<span id="page-76-2"></span>**[SWS\_EthSwt\_00023]** dIf the switch is already in the requested mode E\_OK shall be

<span id="page-76-3"></span>**[SWS\_EthSwt\_00025] Definition of API function EthSwt\_GetSwitchPortMode** d

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

<span id="page-76-4"></span>**[SWS\_EthSwt\_00026]** dThe function [EthSwt\\_GetSwitchPortMode](#page-76-5) shall read the mode of the indexed port of the switch. If EthSwtPort references an EthTrcv then the function shall additionally call the corresponding function EthTrcv\_Get-

**[SWS\_EthSwt\_00439]** dThe function shall report the active mode always as ETH\_MODE\_ACTIVE, even though the previous requested (via [EthSwt\\_SetSwitch-](#page-75-4)

**[SWS\_EthSwt\_00399]** dIf the obtained modes of the EthSwtPort and the EthTrcv are not aligned, the function [EthSwt\\_GetSwitchPortMode](#page-76-5) shall raise the extended pro-

If EthTrcv\_GetTransceiverMode returns E\_NOT\_OK, the [EthSwt\\_GetSwitch-](#page-76-5)

77 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

TransceiverMode of the Ethernet Transceiver Driver.c*[\(SRS\\_Eth\\_00118\)](#page-20-3)*

[PortMode](#page-75-4)) mode was ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST.c*()*

duction error [ETHSWT\\_E\\_SYNCPORT2PHY](#page-66-1) and return E\_NOT\_OK.

[PortMode](#page-76-5) shall also return E\_NOT\_OK without raising an error.c*()*

*Parameters (out)* SwitchModePtr ETH\_MODE\_DOWN: The Ethernet switch port of the given

returned and no development error shall be raised.c*[\(SRS\\_Eth\\_00118\)](#page-20-3)*

[SetSwitchPortModeApi](#page-151-0).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

<span id="page-76-0"></span>**8.3.3 EthSwt\_GetSwitchPortMode**

*Service Name* EthSwt\_GetSwitchPortMode

<span id="page-76-5"></span>)

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the mode of the indexed switch port

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00118\)](#page-20-3)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_GetSwitchPortMode ( uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_ModeType\* SwitchModePtr

**[SWS\_EthSwt\_00400]** dIf the function [EthSwt\\_GetSwitchPortMode](#page-76-5) is called, the function shall check the access to the Ethernet Switch Driver. If the check fails, the function shall raise the extended production error [ETHSWT\\_E\\_ACCESS](#page-65-5) and return E\_NOT\_OK, otherwise pass the production error [ETHSWT\\_E\\_ACCESS](#page-65-5) and return

<span id="page-77-1"></span>**[SWS\_EthSwt\_00029]** dThe function [EthSwt\\_GetSwitchPortMode](#page-76-5) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwt-](#page-144-0)

<span id="page-77-3"></span>**[SWS\_EthSwt\_00031] Definition of API function EthSwt\_StartSwitchPortAutoNe-**

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

<span id="page-77-4"></span>**[SWS\_EthSwt\_00032]** dThe function [EthSwt\\_StartSwitchPortAutoNegotia](#page-77-5)[tion](#page-77-5) shall restart the automatic negotiation of the used transmission parameters of the referenced Ethernet transceiver driver by calling the function EthTrcv\_StartAu-

<span id="page-77-2"></span>**[SWS\_EthSwt\_00035]** dThe function [EthSwt\\_StartSwitchPortAutoNegotia](#page-77-5)[tion](#page-77-5) shall be pre compile time configurable On/Off by the configuration parameter:

78 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[EthSwtStartSwitchPortAutoNegotiationApi](#page-152-1).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

E\_NOT\_OK: Automatic negotiation could not be started for the indexed switch port, or the function is called in state ETHSWT\_STATE\_UNINIT or ETHSWT\_STATE\_INIT.

*Syntax* Std\_ReturnType EthSwt\_StartSwitchPortAutoNegotiation (

<span id="page-77-5"></span>uint8 SwitchIdx, uint8 SwitchPortIdx

[GetSwitchPortModeApi](#page-144-0).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

<span id="page-77-0"></span>**8.3.4 EthSwt\_StartSwitchPortAutoNegotiation**

*Service Name* EthSwt\_StartSwitchPortAutoNegotiation

*Return value* Std\_ReturnType E\_OK: success

*Description* Starts the auto-negotiation of the indexed switch port

)

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

toNegotiation.c*[\(SRS\\_Eth\\_00087\)](#page-19-2)*

c*[\(SRS\\_Eth\\_00087\)](#page-19-2)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

E\_OK.c*()*

**gotiation** d

E\_NOT\_OK: request to check for a wake-up is not accepted

switch ports which reference an EthTrcv. For those Ethernet switch ports the call is forwarded to the referenced EthTrcv. The function could be called in context of an interrupt service routine or

Note: Interrupt service routine consuming time has to be considered, since all EthSwtPorts of the maintained Ethernet switches has to be checked. Therefore the call is forwarded to the referred EthTrcv where the request to check for wake-up is stored. The check of the Ethernet

hardware is done asynchronously in the context of the EthTrcv\_MainFunction.

<span id="page-78-0"></span>**8.3.5 EthSwt\_CheckWakeup**

*Service ID [hex]* 0x4c

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00118\)](#page-20-3)*

*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

*[Eth\\_00118\)](#page-20-3)*

**Reason** d

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* EthSwt\_CheckWakeup

<span id="page-78-6"></span>)

*Syntax* Std\_ReturnType EthSwt\_CheckWakeup ( uint8 SwitchIdx

on task level

<span id="page-78-1"></span>**8.3.6 EthSwt\_GetSwitchPortWakeupReason**

*Service Name* EthSwt\_GetSwitchPortWakeupReason

)

*Service ID [hex]* 0x4b

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType EthSwt\_GetSwitchPortWakeupReason ( uint8 SwitchIdx, uint8 SwitchPortIdx,

EthTrcv\_WakeupReasonType Reason

<span id="page-78-5"></span>**[SWS\_EthSwt\_91003] Definition of API function EthSwt\_CheckWakeup** d

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

*Description* API is called by EthIf. The Ethernet switch driver request to check for a wake-up at all Ethernet

<span id="page-78-4"></span>**[SWS\_EthSwt\_00440]** dThe function [EthSwt\\_CheckWakeup](#page-78-6) shall iterate over the Ethernet switch ports of the indexed Ethernet switch and forward the call to EthTrcv\_- CheckWakeup for those Ethernet switch ports, which reference an EthTrcv.c*[\(SRS\\_-](#page-20-3)*

<span id="page-78-2"></span>**[SWS\_EthSwt\_00441]** dThe function [EthSwt\\_CheckWakeup](#page-78-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtCheckWakeupApi](#page-138-2)c

<span id="page-78-3"></span>**[SWS\_EthSwt\_91040] Definition of API function EthSwt\_GetSwitchPortWakeup**

<span id="page-78-7"></span>5

79 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Return value* Std\_ReturnType E\_OK: request to check for a wake-up is accepted

4

*Parameters (out)* Reason Pointer to structure of least recent wakeup event, which was

*Return value* Std\_ReturnType E\_OK: Ethernet switch port wake up reason request has

Trcv\_GetBusWuReason(...) of the referenced EthTrcv

Switch driver

been accepted.

been accepted.

*Description* This function obtains the wake up reasons of the the indexed Ethernet switch port by calling Eth

<span id="page-79-2"></span>**[SWS\_EthSwt\_00442]** dThe function [EthSwt\\_GetSwitchPortWakeupReason](#page-78-7) shall read the current wake-up reason of the indexed Ethernet switch port by forwarding the call to EthTrcv\_GetBusWuReason of the referenced EthTrcv. If the indexed Ethernet switch port has no reference to an EthTrcv, the function shall return E\_NOT\_OK.c

<span id="page-79-1"></span>**[SWS\_EthSwt\_00443]** dThe function [EthSwt\\_GetSwitchPortWakeupReason](#page-78-7) shall be pre compile time configurable On/Off by the configuration parameter: [Eth-](#page-144-1)

<span id="page-79-3"></span>**[SWS\_EthSwt\_00037] Definition of API function EthSwt\_GetLinkState** d

<span id="page-79-4"></span>EthTrcv\_LinkStateType\* LinkStatePtr

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

*Parameters (out)* LinkStatePtr ETHTRCV\_LINK\_STATE\_DOWN: Switch port is disconnected

5

80 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[SwtGetSwitchPortWakeupReasonApi](#page-144-1)c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

*Syntax* Std\_ReturnType EthSwt\_GetLinkState ( uint8 SwitchIdx, uint8 SwitchPortIdx,

SwitchIdx Index of the Ethernet switch within the context of the Ethernet

detected by the Ethernet switch port

E\_NOT\_OK: Ethernet switch port wake up reason request has not

ETHTRCV\_LINK\_STATE\_ACTIVE: Switch port is connected

SwitchPortIdx Index of the Ethernet switch port index in the context of the Ethernet switch driver

*Reentrancy* Reentrant

*Parameters (inout)* None

*Available via* EthSwt.h

<span id="page-79-0"></span>**8.3.7 EthSwt\_GetLinkState**

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthSwt\_GetLinkState

)

c*[\(SRS\\_Eth\\_00107\)](#page-19-8)*

*[\(SRS\\_Eth\\_00107\)](#page-19-8)*

*Parameters (in)*

E\_NOT\_OK: Link state of the indexed switch port could not be

ETHSWT\_STATE\_UNINIT or ETHSWT\_STATE\_INIT.

obtained, or the function is called in state

4

<span id="page-80-2"></span>**[SWS\_EthSwt\_00038]** dThe function [EthSwt\\_GetLinkState](#page-79-4) shall read the current (link) state of the indexed switch port. If the indexed Ethernet port references an Ethernet transceiver, the link state shall be obtained by calling the function EthTrcv\_- GetLinkState of the Ethernet Transceiver Driver. If the indexed Ethernet Switch port does not reference an Ethernet transceiver, the state shall be obtained from the MAC interface of the Switch port. If the MAC interface is not able to provide a link state (e.g. Ethernet hardware does not support a link state of the MAC interface), the API shall

• If the current mode of the indexed switch port is ETH\_MODE\_ACTIVE, then

• If the current mode of the indexed switch port is ETH\_MODE\_DOWN, then

<span id="page-80-1"></span>**[SWS\_EthSwt\_00042]** dThe function [EthSwt\\_GetLinkState](#page-79-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwt-](#page-141-0)

<span id="page-80-3"></span>**[SWS\_EthSwt\_00044] Definition of API function EthSwt\_GetBaudRate** d

<span id="page-80-4"></span>EthTrcv\_BaudRateType\* BaudRatePtr

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

5

81 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the link state of the indexed switch port

return the following state which is derived from the current mode:

ETHTRCV\_LINK\_STATE\_ACTIVE shall be returned

ETHTRCV\_LINK\_STATE\_DOWN shall be returned

c*[\(SRS\\_Eth\\_00118,](#page-20-3) [SRS\\_Eth\\_00119\)](#page-20-4)*

<span id="page-80-0"></span>**8.3.8 EthSwt\_GetBaudRate**

*Service ID [hex]* 0x07

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthSwt\_GetBaudRate

)

*Syntax* Std\_ReturnType EthSwt\_GetBaudRate ( uint8 SwitchIdx, uint8 SwitchPortIdx,

[GetLinkStateApi](#page-141-0).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00119\)](#page-20-4)*

ETHTRCV\_BAUD\_RATE\_100MBIT: 100MBit connection ETHTRCV\_BAUD\_RATE\_1000MBIT: 1000MBit connection ETHTRCV\_BAUD\_RATE\_2500MBIT: 2500MBit connection

E\_NOT\_OK: Baud rate of the indexed switch port could not be

ETHSWT\_STATE\_UNINIT or ETHSWT\_STATE\_INIT.

ETHTRCV\_DUPLEXMODE\_FULL: full duplex connection

ETHSWT\_STATE\_UNINIT or ETHSWT\_STATE\_INIT.

obtained, or the function is called in state

E\_NOT\_OK: duplex mode of the indexed switch port could not be

obtained, or the function is called in state

4

<span id="page-81-2"></span>**[SWS\_EthSwt\_00045]** dThe function [EthSwt\\_GetBaudRate](#page-80-4) shall read the current baud rate of the indexed switch port. If the indexed Ethernet port reference an Ethernet transceiver, the baud rate shall be obtained by the function EthTrcv\_GetBaudRate of the Ethernet Transceiver Driver. If the indexed Ethernet Switch port does not reference an Ethernet transceiver, the baud rate shall be obtained from the MAC interface of the

<span id="page-81-1"></span>**[SWS\_EthSwt\_00049]** dThe function [EthSwt\\_GetBaudRate](#page-80-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetBaudRateApi](#page-139-0).c

<span id="page-81-3"></span>**[SWS\_EthSwt\_00051] Definition of API function EthSwt\_GetDuplexMode** d

<span id="page-81-4"></span>EthTrcv\_DuplexModeType\* DuplexModePtr

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

82 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Parameters (out)* DuplexModePtr ETHTRCV\_DUPLEX\_MODE\_HALF: half duplex connections

*Parameters (out)* BaudRatePtr ETHTRCV\_BAUD\_RATE\_10MBIT: 10MBit connection

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the baud rate of the indexed switch port

*Available via* EthSwt.h

Switch port.c*[\(SRS\\_Eth\\_00118\)](#page-20-3)*

<span id="page-81-0"></span>**8.3.9 EthSwt\_GetDuplexMode**

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00118\)](#page-20-3)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthSwt\_GetDuplexMode

)

*Syntax* Std\_ReturnType EthSwt\_GetDuplexMode ( uint8 SwitchIdx, uint8 SwitchPortIdx,

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the duplex mode of the indexed switch port

c*[\(SRS\\_Eth\\_00118\)](#page-20-3)*

*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

<span id="page-82-4"></span>**[SWS\_EthSwt\_00052]** dThe function [EthSwt\\_GetDuplexMode](#page-81-4) shall read the current duplex mode of the indexed switch port. If the indexed Ethernet port reference an Ethernet transceiver, the duplex mode shall be obtained by calling the function EthTrcv\_GetDuplexMode of the Ethernet Transceiver Driver. If the indexed Ethernet Switch port does not reference an Ethernet transceiver, the duplex mode shall be

<span id="page-82-1"></span>**[SWS\_EthSwt\_00056]** dThe function [EthSwt\\_GetDuplexMode](#page-81-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetDuplexMod-](#page-141-1)

<span id="page-82-3"></span>**[SWS\_EthSwt\_00060] Definition of API function EthSwt\_GetPortMacAddr** d

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

*Description* Obtains the port over which this MAC-address at the indexed switch can be reached. The result

<span id="page-82-2"></span>**[SWS\_EthSwt\_00230]** dThe function [EthSwt\\_GetPortMacAddr](#page-82-5) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetPort-](#page-142-0)

83 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

port of this switch. If multiple ports were found the API returns E\_NOT\_OK.

MacAddrPtr MAC-address for which a switch port is searched over which the

E\_NOT\_OK: multiple ports were found

might be used for a DHCP-server which will need the port/MAC-resolution. If for the PortIdxPtr the maximal possible value (255) is returned the given MAC address cannot be reached via a

node with this MAC-address can be reached.

obtained from the MAC interface of the Switch port.c*[\(SRS\\_Eth\\_00118\)](#page-20-3)*

[eApi](#page-141-1).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

*Service ID [hex]* 0x09

*Parameters (inout)* None

*Available via* EthSwt.h

[MacAddrApi](#page-142-0).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

c*[\(SRS\\_Eth\\_00087\)](#page-19-2)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-82-0"></span>**8.3.10 EthSwt\_GetPortMacAddr**

*Service Name* EthSwt\_GetPortMacAddr

)

*Syntax* Std\_ReturnType EthSwt\_GetPortMacAddr ( uint8 SwitchIdx,

*Parameters (out)* PortIdxPtr Pointer to the port index

*Return value* Std\_ReturnType E\_OK: success

<span id="page-82-5"></span>const uint8\* MacAddrPtr, uint8\* PortIdxPtr

arlTable Out: Number of elements which are currently available in

switch consisting of a list of structs with MAC-address, VLAN-ID

E\_NOT\_OK: requested switchIdx is not valid or inactive

<span id="page-83-0"></span>**8.3.11 EthSwt\_GetArlTable**

*Service ID [hex]* 0x0a

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00087\)](#page-19-2)*

*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

*[00087\)](#page-19-2)*

*Service Name* EthSwt\_GetArlTable

)

*Syntax* Std\_ReturnType EthSwt\_GetArlTable ( uint8 switchIdx,

*Return value* Std\_ReturnType E\_OK: success

<span id="page-83-2"></span>**[SWS\_EthSwt\_00111] Definition of API function EthSwt\_GetArlTable** d

Eth\_MacVlanType\* arlTableListPointer

*Parameters (in)* switchIdx Index of the switch within the context of the Ethernet Switch Driver *Parameters (inout)* numberOfElements In: Maximum number of elements which can be written into the

*Parameters (out)* arlTableListPointer Returns a pointer to the memory where the ARL table of the

*Description* Obtains the address resolution table of a switch and copies the list into a user provided buffer.

the cache. arlTableListPointer may be NULL\_PTR in this case.

<span id="page-83-4"></span>**[SWS\_EthSwt\_00228]** dThe function [EthSwt\\_GetArlTable](#page-83-6) shall provide a list of structs with MAC-address, VLAN-ID and port for the indexed switch.c*[\(SRS\\_Eth\\_-](#page-19-2)*

<span id="page-83-3"></span>**[SWS\_EthSwt\_00197]** dIf the numberOfElements is greater 0x00, the arlTableList-Pointer shall be filled with up to numberOfElements elements. numberOfElements

<span id="page-83-5"></span>**[SWS\_EthSwt\_00235]** dThe [EthSwt\\_GetArlTable](#page-83-6) API shall return only the numberOfElements if the numberOfElements is set to 0x00. In this case no data will be copied and a NULLPTR can be used for the arlTableListPointer.c*[\(SRS\\_Eth\\_00087\)](#page-19-2)*

<span id="page-83-1"></span>**[SWS\_EthSwt\_00229]** dThe function [EthSwt\\_GetArlTable](#page-83-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetArlTableApi](#page-139-1).c

84 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

shall return the number of copied elements.c*[\(SRS\\_Eth\\_00087\)](#page-19-2)*

the EthSwitch module.

and port shall be stored.

The function will copy all or numberOfElements into the output list. If input value of numberOf Elements is 0 the function will not copy any data but only return the number of valid entries in

<span id="page-83-6"></span>uint16\* numberOfElements,

<span id="page-84-0"></span>**8.3.12 EthSwt\_GetCounterValues**

*Service Name* EthSwt\_GetCounterValues

<span id="page-84-5"></span>)

*Return value* Std\_ReturnType E\_OK: success

described at Eth\_CounterType.c*[\(SRS\\_Eth\\_00128\)](#page-21-5)*

*Syntax* Std\_ReturnType EthSwt\_GetRxStats (

*Return value* Std\_ReturnType E\_OK: success

<span id="page-84-6"></span>uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_RxStatsType\* RxStats

*Service ID [hex]* 0x0c

*Parameters (inout)* None

*Available via* EthSwt.h

<span id="page-84-1"></span>**8.3.13 EthSwt\_GetRxStats**

*Service ID [hex]* 0x0d

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthSwt\_GetRxStats

)

c*[\(SRS\\_Eth\\_00128\)](#page-21-5)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_GetCounterValues ( uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_CounterType\* CounterPtr

<span id="page-84-4"></span>**[SWS\_EthSwt\_00231] Definition of API function EthSwt\_GetCounterValues** d

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

*Parameters (out)* CounterPtr counter values according to IETF RFC 1757, RFC 1643 and RFC 2233.

*Description* Reads a list with drop counter values of the corresponding port of the switch. The meaning of

<span id="page-84-2"></span>**[SWS\_EthSwt\_00106]** d [EthSwt\\_GetCounterValues](#page-84-5) shall read a list with drop counter values of the corresponding port of the switch. The meaning of these values is

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

5

85 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Monitoring Management Information Base)

E\_NOT\_OK: drop counter could not be obtained

*Parameters (out)* RxStats List of values according to IETF RFC 2819 (Remote Network

these values is described at Eth\_CounterType.

<span id="page-84-3"></span>**[SWS\_EthSwt\_00198] Definition of API function EthSwt\_GetRxStats** d

E\_NOT\_OK: counter values read failure

4 *Description* Returns a list of statistic counters defined with Eth\_RxTatsType. The majority of these Counters

<span id="page-85-3"></span>**[SWS\_EthSwt\_00199]** d[EthSwt\\_GetRxStats](#page-84-6) shall return a list of statistic counters defined with Eth\_RxStatsType. The majority of these Counters are derived from the

<span id="page-85-1"></span>**[SWS\_EthSwt\_00202]** dThe function [EthSwt\\_GetRxStats](#page-84-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetRxStatsApi](#page-143-0).c

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

*Description* Returns the list of Transmission Statistics out of IETF RFC1213 defined with Eth\_TxStatsType,

<span id="page-85-4"></span>**[SWS\_EthSwt\_00372]** d[EthSwt\\_GetTxStats](#page-85-6) shall return the list of Transmission Statistics out of IETF RFC1213 defined with Eth\_TxStatsType, where the maximal possible value shall denote an invalid value, e.g. this counter is not available.c

<span id="page-85-2"></span>**[SWS\_EthSwt\_00362]** dThe function [EthSwt\\_GetTxStats](#page-85-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetTxStatsApi](#page-145-2).c

86 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

E\_NOTOK: Tx-statistics could not be obtained

where the maximal possible value shall denote an invalid value, e.g. this counter is not

*Parameters (out)* TxStats List of values to read statistic values for transmission.

<span id="page-85-5"></span>**[SWS\_EthSwt\_91001] Definition of API function EthSwt\_GetTxStats** d

are derived from the IETF RFC2819.

*Available via* EthSwt.h

IETF RFC2819.c*[\(SRS\\_Eth\\_00128\)](#page-21-5)*

c*[\(SRS\\_Eth\\_00128\)](#page-21-5)*

*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

<span id="page-85-0"></span>**8.3.14 EthSwt\_GetTxStats**

*Service ID [hex]* 0x20

*Parameters (inout)* None

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00128\)](#page-21-5)*

*[\(SRS\\_Eth\\_00128\)](#page-21-5)*

*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthSwt\_GetTxStats

)

*Syntax* Std\_ReturnType EthSwt\_GetTxStats (

*Return value* Std\_ReturnType E\_OK: success

available.

<span id="page-85-6"></span>uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_TxStatsType\* TxStats

<span id="page-86-0"></span>**8.3.15 EthSwt\_GetTxErrorCounterValues**

*Service Name* EthSwt\_GetTxErrorCounterValues

)

*Return value* Std\_ReturnType E\_OK: success,

*Service ID [hex]* 0x21

*Parameters (inout)* None

*Available via* EthSwt.h

<span id="page-86-1"></span>**8.3.16 EthSwt\_GetSwitchReg**

*Service ID [hex]* 0x0e

*Sync/Async* Synchronous

*Service Name* EthSwt\_GetSwitchReg

<span id="page-86-7"></span>)

c*[\(SRS\\_Eth\\_00128\)](#page-21-5)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_GetTxErrorCounterValues ( uint8 SwitchIdx, uint8 SwitchPortIdx,

**ues** d

<span id="page-86-5"></span>**[SWS\_EthSwt\_91000] Definition of API function EthSwt\_GetTxErrorCounterVal-**

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Drive SwitchPortIdx Index of the port at the addressed switch

*Description* Returns the list of Transmission Error Counters out of IETF RFC1213 and RFC1643 defined

<span id="page-86-4"></span>**[SWS\_EthSwt\_00373]** d[EthSwt\\_GetTxErrorCounterValues](#page-86-6) returns the list of Transmission Error Counters out of IETF RFC1213 and RFC1643 defined with Eth\_- TxErrorCounterValuesType, where the maximal possible value shall denote an

<span id="page-86-2"></span>**[SWS\_EthSwt\_00370]** dThe function [EthSwt\\_GetTxErrorCounterValues](#page-86-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwt-](#page-145-3)

5

87 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-86-3"></span>**[SWS\_EthSwt\_00206] Definition of API function EthSwt\_GetSwitchReg** d

transmission.

E\_NOTOK: Tx-statistics could not be obtained

with Eth\_TxErrorCounterValuesType, where the maximal possible value shall denote an invalid

<span id="page-86-6"></span>Eth\_TxErrorCounterValuesType\* TxStats

*Parameters (out)* TxStats List of values to read statistic error counter values for

value, e.g. this counter is not available.

invalid value, e.g. this counter is not available.c*[\(SRS\\_Eth\\_00128\)](#page-21-5)*

[GetTxErrorCounterValuesApi](#page-145-3).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

*Syntax* Std\_ReturnType EthSwt\_GetSwitchReg ( uint8 SwitchIdx, uint32 page, uint32 register, uint32\* registerContent

4

<span id="page-87-2"></span>**[SWS\_EthSwt\_00207]** dThe function [EthSwt\\_GetSwitchReg](#page-86-7) shall read the content

<span id="page-87-1"></span>**[SWS\_EthSwt\_00210]** dThe function [EthSwt\\_GetSwitchReg](#page-86-7) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetSwitchRe-](#page-144-2)

<span id="page-87-3"></span>**[SWS\_EthSwt\_00211] Definition of API function EthSwt\_SetSwitchReg** d

page Address of a register page register Address of a register

registerContent Content of the addresses register

<span id="page-87-4"></span>**[SWS\_EthSwt\_00212]** dThe function [EthSwt\\_SetSwitchReg](#page-87-5) shall write the content

88 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

page Address of a register page

register Address of a register

*Parameters (out)* registerContent Content of the addresses register

*Description* Generic API for reading the content of a switch register

*Return value* Std\_ReturnType E\_OK: success

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

E\_NOT\_OK: drop counter could not be obtained

E\_NOT\_OK: drop counter could not be obtained

*Reentrancy* Non Reentrant

*Parameters (inout)* None

*Available via* EthSwt.h

[gApi](#page-144-2).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

*Service ID [hex]* 0x0f

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

to the switch register.c*[\(SRS\\_Eth\\_00120\)](#page-20-5)*

c*[\(SRS\\_Eth\\_00120\)](#page-20-5)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-87-0"></span>**8.3.17 EthSwt\_SetSwitchReg**

*Service Name* EthSwt\_SetSwitchReg

<span id="page-87-5"></span>)

*Syntax* Std\_ReturnType EthSwt\_SetSwitchReg ( uint8 SwitchIdx, uint32 page, uint32 register, uint32 registerContent

*Return value* Std\_ReturnType E\_OK: success

*Description* Generic API for writing the content of a switch register

of a switch register.c*[\(SRS\\_Eth\\_00120\)](#page-20-5)*

c*[\(SRS\\_Eth\\_00120\)](#page-20-5)*

*Parameters (in)*

<span id="page-88-1"></span>**[SWS\_EthSwt\_00215]** dThe function [EthSwt\\_SetSwitchReg](#page-87-5) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtSetSwitchRe-](#page-151-1)

<span id="page-88-4"></span>**[SWS\_EthSwt\_00216] Definition of API function EthSwt\_ReadTrcvRegister** d

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

E\_NOT\_OK: Content of the transceiver could not be obtained, or the function is called in state ETHSWT\_STATE\_UNINIT or

SwitchPortIdx Index of the port at the addressed switch

<span id="page-88-3"></span>**[SWS\_EthSwt\_00217]** dThe function [EthSwt\\_ReadTrcvRegister](#page-88-5) shall read the specified transceiver register through the MII or SPI of the indexed switch port.c*[\(SRS\\_-](#page-20-3)*

<span id="page-88-2"></span>**[SWS\_EthSwt\_00220]** dThe function [EthSwt\\_ReadTrcvRegister](#page-88-5) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtReadTr-](#page-149-0)

89 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

ETHSWT\_STATE\_INIT.

RegIdx Index of the register

[gApi](#page-151-1).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

*Service ID [hex]* 0x10

*Parameters (inout)* None

*Available via* EthSwt.h

*[Eth\\_00118,](#page-20-3) [SRS\\_Eth\\_00120\)](#page-20-5)*

[cvRegisterApi](#page-149-0).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

c*[\(SRS\\_Eth\\_00120\)](#page-20-5)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-88-0"></span>**8.3.18 EthSwt\_ReadTrcvRegister**

*Service Name* EthSwt\_ReadTrcvRegister

<span id="page-88-5"></span>)

*Syntax* Std\_ReturnType EthSwt\_ReadTrcvRegister ( uint8 SwitchIdx, uint8 SwitchPortIdx, uint8 RegIdx, uint16\* RegValPtr

*Parameters (out)* RegValPtr Pointer to the register content

*Description* Generic API for reading the content of a transceiver register

*Return value* Std\_ReturnType E\_OK: success

<span id="page-89-0"></span>**8.3.19 EthSwt\_WriteTrcvRegister**

*Service Name* EthSwt\_WriteTrcvRegister

<span id="page-89-6"></span>)

*Return value* Std\_ReturnType E\_OK: success

*Description* Generic API for writing the content of a transceiver register

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*[Eth\\_00118,](#page-20-3) [SRS\\_Eth\\_00120\)](#page-20-5)*

<span id="page-89-1"></span>**8.3.20 EthSwt\_EnableVlan**

*Service ID [hex]* 0x12

*Sync/Async* Synchronous

*Service Name* EthSwt\_EnableVlan

)

*Syntax* Std\_ReturnType EthSwt\_EnableVlan (

<span id="page-89-7"></span>uint8 SwitchIdx, uint8 SwitchPortIdx, uint16 VlanId, boolean Enable

[cvRegisterApi](#page-153-0).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

c*[\(SRS\\_Eth\\_00120\)](#page-20-5)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_WriteTrcvRegister ( uint8 SwitchIdx, uint8 SwitchPortIdx, uint8 RegIdx, uint16 RegVal

<span id="page-89-5"></span>**[SWS\_EthSwt\_00221] Definition of API function EthSwt\_WriteTrcvRegister** d

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

E\_NOT\_OK: Content given by RegVal could not be written to the given register (RegIdx) of the transceiver, or the function is called in state ETHSWT\_STATE\_UNINIT or ETHSWT\_STATE\_INIT.

SwitchPortIdx Index of the port at the addressed switch

RegVal Content for the indexed register

<span id="page-89-4"></span>**[SWS\_EthSwt\_00222]** dThe function [EthSwt\\_WriteTrcvRegister](#page-89-6) shall write the specified transceiver register through the MII or SPI of the indexed switch port.c*[\(SRS\\_-](#page-20-3)*

<span id="page-89-2"></span>**[SWS\_EthSwt\_00225]** dThe function [EthSwt\\_WriteTrcvRegister](#page-89-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtWriteTr-](#page-153-0)

5

90 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-89-3"></span>**[SWS\_EthSwt\_00172] Definition of API function EthSwt\_EnableVlan** d

RegIdx Index of the register

4

port

<span id="page-90-4"></span>**[SWS\_EthSwt\_00173]** dThe function [EthSwt\\_EnableVlan](#page-89-7) shall enable or disable a pre-configured VLAN at a certain port of a switch.c*[\(SRS\\_Eth\\_00121,](#page-20-2) [SRS\\_Eth\\_00114\)](#page-19-3)*

<span id="page-90-2"></span>**[SWS\_EthSwt\_00177]** dThe function [EthSwt\\_EnableVlan](#page-89-7) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtEnableVlanApi](#page-139-2).c

<span id="page-90-3"></span>**[SWS\_EthSwt\_00086] Definition of API function EthSwt\_StoreConfiguration** d

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

not accepted

*Return value* Std\_ReturnType E\_OK: Request to persistently store the MAC/Port table was accepted

*Description* Trigger the storage/reset of the configuration of the learned MAC/Port tables of a switch in a

<span id="page-90-1"></span>**[SWS\_EthSwt\_00090]** dThe function [EthSwt\\_StoreConfiguration](#page-90-5) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtStoreCon-](#page-152-2)

91 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

persistent manner and will be used by e.g. CDD.

SwitchPortIdx Index of the port at the addressed switch

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

VlanId VLAN-ID to a preconfigured configuration on the given ingress

Enable 1 = VLAN-configuration enabled 0 = VLAN-configuration disabled (frames with given VLAN-ID will be dropped)

E\_NOT\_OK: buffer level could not be obtained

E\_NOT\_OK: Request to persistently store the MAC/Port table was

*Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00087,](#page-19-2) [SRS\\_Eth\\_00122\)](#page-20-1)*

[figurationApi](#page-152-2).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(SRS\\_Eth\\_00121,](#page-20-2) [SRS\\_Eth\\_00114\)](#page-19-3)*

<span id="page-90-0"></span>**8.3.21 EthSwt\_StoreConfiguration**

*Service Name* EthSwt\_StoreConfiguration

<span id="page-90-5"></span>)

*Syntax* Std\_ReturnType EthSwt\_StoreConfiguration ( uint8 SwitchIdx

*Return value* Std\_ReturnType E\_OK: success

*Description* Enables or disables a pre-configured VLAN at a certain port of a switch.

*Parameters (in)*

E\_NOT\_OK: Request to persistently reset the MAC/Port table was

<span id="page-91-0"></span>**8.3.22 EthSwt\_ResetConfiguration**

*Service Name* EthSwt\_ResetConfiguration

<span id="page-91-5"></span>)

*Service ID [hex]* 0x14

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00087,](#page-19-2) [SRS\\_Eth\\_00122\)](#page-20-1)*

[figurationApi](#page-149-1).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

<span id="page-91-1"></span>**8.3.23 EthSwt\_SetMacLearningMode**

*Service Name* EthSwt\_SetMacLearningMode

)

*Return value* Std\_ReturnType E\_OK: success

*Service ID [hex]* 0x15

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_SetMacLearningMode ( uint8 SwitchIdx, uint8 SwitchPortIdx,

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_ResetConfiguration ( uint8 SwitchIdx

<span id="page-91-3"></span>**[SWS\_EthSwt\_00091] Definition of API function EthSwt\_ResetConfiguration** d

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

not accepted *Description* The function shall request to reset and store the configuration of the learned MAC/Port tables of

<span id="page-91-2"></span>**[SWS\_EthSwt\_00095]** dThe function [EthSwt\\_ResetConfiguration](#page-91-5) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtResetCon-](#page-149-1)

<span id="page-91-4"></span>**[SWS\_EthSwt\_00182] Definition of API function EthSwt\_SetMacLearningMode** d

SwitchPortIdx Index of the port at the addressed switch

5

92 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

E\_NOT\_OK: configuration could be persistently reset

MacLearningMode Defines whether MAC addresses shall be learned and if they shall be learned in software or hardware.

<span id="page-91-6"></span>[EthSwt\\_MacLearningType](#page-69-7) MacLearningMode

a Ethernet switch in a persistent manner. This could be used by e.g. a CDD.

*Return value* Std\_ReturnType E\_OK: Request to persistently reset the MAC/Port table was accepted

4 *Description* Sets the MAC learning mode in one of the tree modes: 1.) HW learning enabled, 2.) Hardware

the switch hardware needs to support the different learning modes.

<span id="page-92-2"></span>**[SWS\_EthSwt\_00183]** dThe function [EthSwt\\_SetMacLearningMode](#page-91-6) shall set the MAC learning mode according to [EthSwt\\_MacLearningType](#page-69-7).c*[\(SRS\\_Eth\\_00122,](#page-20-1)*

**Note:** This feature is hardware dependent, i.e. the switch hardware needs to support

<span id="page-92-1"></span>**[SWS\_EthSwt\_00186]** dThe function [EthSwt\\_SetMacLearningMode](#page-91-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtSet-](#page-150-0)

<span id="page-92-3"></span>**[SWS\_EthSwt\_00187] Definition of API function EthSwt\_GetMacLearningMode** d

<span id="page-92-5"></span>[EthSwt\\_MacLearningType\\*](#page-69-7) MacLearningMode

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

shall be learned in software or hardware.

3.) Software learning enabled. Note: This feature is hardware dependent, i.e. the switch

E\_NOT\_OK: configuration could be persistently reset

*Parameters (out)* MacLearningMode Defines whether MAC addresses shall be learned and if they

*Description* Returns the MAC learning mode, i.e. 1.) HW learning enabled, 2.) Hardware learning disabled,

<span id="page-92-4"></span>**[SWS\_EthSwt\_00188]** dThe function [EthSwt\\_GetMacLearningMode](#page-92-5) shall return the MAC learning mode according to [EthSwt\\_MacLearningType](#page-69-7).c*[\(SRS\\_Eth\\_-](#page-19-2)*

**Note:** This feature is hardware dependent, i.e. the switch hardware needs to support

93 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

hardware needs to support the different learning modes

*Available via* EthSwt.h

*[SRS\\_Eth\\_00087\)](#page-19-2)*

the different modes.

c*[\(SRS\\_Eth\\_00087,](#page-19-2) [SRS\\_Eth\\_00122\)](#page-20-1)*

[MacLearningModeApi](#page-150-0).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

<span id="page-92-0"></span>**8.3.24 EthSwt\_GetMacLearningMode**

*Service Name* EthSwt\_GetMacLearningMode

)

*Return value* Std\_ReturnType E\_OK: success

*Service ID [hex]* 0x16

*Parameters (inout)* None

*Available via* EthSwt.h

the different learning modes.

c*[\(SRS\\_Eth\\_00087\)](#page-19-2)*

*[00087\)](#page-19-2)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_GetMacLearningMode ( uint8 SwitchIdx, uint8 SwitchPortIdx,

learning disabled, 3.) Software learning enabled. Note: This feature is hardware dependent, i.e.

<span id="page-93-1"></span>**[SWS\_EthSwt\_00191]** dThe function [EthSwt\\_GetMacLearningMode](#page-92-5) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGet-](#page-141-2)

<span id="page-93-3"></span>**[SWS\_EthSwt\_00125] Definition of callback function EthSwt\_NvmSingleBlock**

block job

successfully *Description* Function will be called by the NVRAMManager after the switch configuration has been stored or

<span id="page-93-4"></span>**[SWS\_EthSwt\_00126]** dThe function [EthSwt\\_NvmSingleBlockCallback](#page-93-7) shall be called by the NVRAMManager [\[16\]](#page-13-1) after the switch configuration has been stored or

<span id="page-93-6"></span>**[SWS\_EthSwt\_00196]** dThe function [EthSwt\\_NvmSingleBlockCallback](#page-93-7) shall call the function <user>\_PersistentConfigurationResult to provide the JobResult to the caller of [EthSwt\\_StoreConfiguration](#page-90-5) or [EthSwt\\_ResetConfiguration](#page-91-5).c

<span id="page-93-5"></span>**[SWS\_EthSwt\_00127]** dThe function [EthSwt\\_NvmSingleBlockCallback](#page-93-7) shall always return E\_OK according to SWS\_NvM\_00368.c*[\(SRS\\_Eth\\_00122,](#page-20-1) [SRS\\_Eth\\_-](#page-19-2)*

<span id="page-93-2"></span>**[SWS\_EthSwt\_00128]** dThe function [EthSwt\\_NvmSingleBlockCallback](#page-93-7) shall raise a development error if the JobResult equals NVM\_REQ\_NOT\_OK, i.e. the write

**Note:** Please note that a production error at this point is not necessary because the

94 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

NvM will raise also a production error if the write to NV RAM was not successful.

BlockRequest The request type (read, write, ... etc.) of the previous processed

JobResult Covers the job result of the previous processed single block job.

E\_NOT\_OK: Callback function has not been processed

[MacLearningModeApi](#page-141-2).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

<span id="page-93-0"></span>**8.3.25 EthSwt\_NvmSingleBlockCallback**

*Service Name* EthSwt\_NvmSingleBlockCallback

)

*Return value* Std\_ReturnType E\_OK: success

reset in the the NV RAM.c*[\(SRS\\_Eth\\_00122,](#page-20-1) [SRS\\_Eth\\_00087\)](#page-19-2)*

request has been finished unsuccessfully.c*[\(SRS\\_BSW\\_00369\)](#page-19-1)*

resetted.

*Service ID [hex]* 0x17

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EthSwt\_NvM.h

c*[\(SRS\\_Eth\\_00087,](#page-19-2) [SRS\\_Eth\\_00122\)](#page-20-1)*

*[\(SRS\\_Eth\\_00122,](#page-20-1) [SRS\\_Eth\\_00087\)](#page-19-2)*

*Syntax* Std\_ReturnType EthSwt\_NvmSingleBlockCallback (

<span id="page-93-7"></span>NvM\_BlockRequestType BlockRequest, NvM\_RequestResultType JobResult

**Callback** d

*Parameters (in)*

*[00087\)](#page-19-2)*

<span id="page-94-4"></span>**[SWS\_EthSwt\_00129]** dThe function [EthSwt\\_NvmSingleBlockCallback](#page-93-7) shall be pre compile time configurable On/Off by the existence of the container [EthSwtNvm](#page-163-1).c

<span id="page-94-2"></span>**[SWS\_EthSwt\_00058] Definition of API function EthSwt\_GetVersionInfo** d

<span id="page-94-7"></span>Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out)* VersionInfoPtr Pointer to where to store the version information of this module.

<span id="page-94-3"></span>**[SWS\_EthSwt\_00124]** dThe function [EthSwt\\_GetVersionInfo](#page-94-7) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtVersionIn-](#page-153-1)

<span id="page-94-5"></span>**[SWS\_EthSwt\_91004] Definition of API function EthSwt\_EthRxProcessFrame** d

*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

<span id="page-94-0"></span>**8.3.26 EthSwt\_GetVersionInfo**

*Service ID [hex]* 0x18

*Return value* None

c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

*Available via* EthSwt.h

[foApi](#page-153-1).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

*Service ID [hex]* 0x23

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-94-1"></span>**8.3.27 EthSwt\_EthRxProcessFrame**

*Service Name* EthSwt\_EthRxProcessFrame

)

*Syntax* Std\_ReturnType EthSwt\_EthRxProcessFrame ( uint8 CtrlIdx,

*Parameters (in)* CtrlIdx Ethernet Controller index

<span id="page-94-6"></span>Eth\_BufIdxType BufIdx, uint8\*\* DataPtr, uint16\* LengthPtr,

boolean\* IsMgmtFrameOnlyPtr

BufIdx Ethernet Rx Buffer index

5

95 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* EthSwt\_GetVersionInfo

*Syntax* void EthSwt\_GetVersionInfo (

*Description* Returns the version information of this module.

)

OUT: Pointer to the position of the EtherType in the management

FALSE: Frame is not only for management purpose, but also for

TRUE: Frame is only for management purpose and must not be

OUT: Pointer to the length decreased by the management

4

frame

*Parameters (inout)*

*Available via* EthSwt\_Eth.h

[mentSupportApi](#page-147-0) .c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

<span id="page-95-0"></span>**8.3.28 EthSwt\_EthRxFinishedIndication**

*Service Name* EthSwt\_EthRxFinishedIndication

<span id="page-95-3"></span>)

*Service ID [hex]* 0x24

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EthSwt\_Eth.h

c*[\(SRS\\_Eth\\_00125\)](#page-21-3)*

c*[\(SRS\\_Eth\\_00125\)](#page-21-3)*

**tion** d

frame

*Description* Function inspects the Ethernet frame passed by the data pointer for management information and stores it for later use in EthSwt\_EthRxFinishedIndication().

<span id="page-95-1"></span>**[SWS\_EthSwt\_00249]** dThe function [EthSwt\\_EthRxProcessFrame](#page-94-6) shall be pre compile time configurable ON/OFF by the configuration parameter: [EthSwtManage-](#page-147-0)

<span id="page-95-2"></span>**[SWS\_EthSwt\_91005] Definition of API function EthSwt\_EthRxFinishedIndica-**

BufIdx Ethernet Rx Buffer index

*Description* Indication for a finished receive process for a specific Ethernet frame, which results in providing

96 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

the management information retrieved during EthSwt\_EthRxProcessFrame().

*Parameters (out)* IsMgmtFrameOnlyPtr Information about the kind of frame

*Return value* Std\_ReturnType E\_OK: Frame successfully processed

*Syntax* Std\_ReturnType EthSwt\_EthRxFinishedIndication ( uint8 CtrlIdx, Eth\_BufIdxType BufIdx

*Parameters (in)* CtrlIdx Ethernet Controller index

*Return value* Std\_ReturnType E\_OK: Frame successfully processed

LengthPtr IN: Pointer to the length of the frame received

information length.

normal communication.

processed in common receive process

E\_NOT\_OK: Frame processing failed

E\_NOT\_OK: Frame processing failed

DataPtr IN: Pointer to the position of the EtherType of a common Ethernet

<span id="page-96-1"></span>**[SWS\_EthSwt\_00253]** dThe function [EthSwt\\_EthRxFinishedIndication](#page-95-3) shall be pre compile time configurable ON/OFF by the configuration parameter: [EthSwt-](#page-147-0)

<span id="page-96-3"></span>**[SWS\_EthSwt\_91006] Definition of API function EthSwt\_EthTxPrepareFrame** d

BufIdx Ethernet Rx Buffer index

frame

frame

*Description* Prepares the Ethernet frame for common Ethernet communication (frame shall be handled by

<span id="page-96-2"></span>**[SWS\_EthSwt\_00257]** dThe function [EthSwt\\_EthTxPrepareFrame](#page-96-4) shall be pre compile time configurable ON/OFF by the configuration parameter: [EthSwtManage-](#page-147-0)

97 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

processing of EthSwt\_EthTxFinishedIndication().

information

DataPtr IN: Pointer to the position of the EtherType of a common Ethernet

E\_NOT\_OK: Frame preparation failed

switch according to the common address resolution behavior) and stores the information for

LengthPtr IN: Pointer to the length of the buffer without management

management information

OUT: Pointer to the position of the EtherType in the management

OUT: Pointer to the modified length needed for buffer and

[ManagementSupportApi](#page-147-0) .c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

*Syntax* Std\_ReturnType EthSwt\_EthTxPrepareFrame ( uint8 CtrlIdx,

*Parameters (in)* CtrlIdx Ethernet Controller index

<span id="page-96-4"></span>Eth\_BufIdxType BufIdx, uint8\*\* DataPtr, uint16\* LengthPtr

*Return value* Std\_ReturnType E\_OK: Frame successfully prepared

<span id="page-96-0"></span>**8.3.29 EthSwt\_EthTxPrepareFrame**

*Service Name* EthSwt\_EthTxPrepareFrame

)

*Service ID [hex]* 0x25

*Parameters (out)* None

c*[\(SRS\\_Eth\\_00125\)](#page-21-3)*

*Available via* EthSwt\_Eth.h

[mentSupportApi](#page-147-0) .c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

*Parameters (inout)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-97-0"></span>**8.3.30 EthSwt\_EthTxAdaptBufferLength**

*Service Name* EthSwt\_EthTxAdaptBufferLength

)

*Service ID [hex]* 0x26

*Parameters (in)* None

*Parameters (out)* None *Return value* None

c*[\(SRS\\_Eth\\_00125\)](#page-21-3)*

*Available via* EthSwt\_Eth.h

<span id="page-97-1"></span>**8.3.31 EthSwt\_SetMgmtInfo**

*Service ID [hex]* 0x27

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthSwt\_SetMgmtInfo

)

[agementSupportApi](#page-147-0) .c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

*Syntax* Std\_ReturnType EthSwt\_SetMgmtInfo ( uint8 CtrlIdx,

<span id="page-97-6"></span>Eth\_BufIdxType BufIdx,

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void EthSwt\_EthTxAdaptBufferLength ( uint16\* LengthPtr

**Length** d

<span id="page-97-3"></span>**[SWS\_EthSwt\_91007] Definition of API function EthSwt\_EthTxAdaptBuffer**

*Parameters (inout)* LengthPtr IN: Pointer to the length of the buffer without management

*Description* Modifies the buffer length to be able to insert management information.

<span id="page-97-5"></span>information.

<span id="page-97-2"></span>**[SWS\_EthSwt\_00261]** dThe function [EthSwt\\_EthTxAdaptBufferLength](#page-97-5) shall be pre compile time configurable ON/OFF by the configuration parameter: [EthSwtMan-](#page-147-0)

<span id="page-97-4"></span>**[SWS\_EthSwt\_91008] Definition of API function EthSwt\_SetMgmtInfo** d

[const EthSwt\\_MgmtInfoType\\*](#page-69-6) MgmtInfoPtr

CtrlIdx Ethernet Controller index BufIdx Ethernet Rx Buffer index

*Return value* Std\_ReturnType E\_OK: Management infos successfully set

MgmtInfoPtr Pointer to the management information

5

98 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

E\_NOT\_OK: Setting of management infos failed

management information.

OUT: Pointer to the modified length needed for buffer and

4 *Description* Extends the Ethernet frame prepared previously by EthSwt\_EthTxPrepareFrame() with the

<span id="page-98-1"></span>**[SWS\_EthSwt\_00264]** dThe function [EthSwt\\_SetMgmtInfo](#page-97-6) shall be pre compile time configurable ON/OFF by the configuration parameter: [EthSwtManagementSup-](#page-147-0)

<span id="page-98-3"></span>**[SWS\_EthSwt\_91009] Definition of API function EthSwt\_EthTxProcessFrame** d

BufIdx Ethernet Rx Buffer index

frame

frame

<span id="page-98-2"></span>**[SWS\_EthSwt\_00268]** dThe function [EthSwt\\_EthTxProcessFrame](#page-98-4) shall be pre compile time configurable ON/OFF by the configuration parameter: [EthSwtManage-](#page-147-0)

99 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

LengthPtr IN: Pointer to the length of the received frame

information length

DataPtr IN: Pointer to the position of the EtherType of a common Ethernet

E\_NOT\_OK: Frame processing failed

OUT: Pointer to the position of the EtherType in the management

OUT: Pointer to the length decreased by the management

*Available via* EthSwt.h

[portApi](#page-147-0) .c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

<span id="page-98-0"></span>**8.3.32 EthSwt\_EthTxProcessFrame**

*Service Name* EthSwt\_EthTxProcessFrame

)

*Service ID [hex]* 0x28

*Parameters (out)* None

c*[\(SRS\\_Eth\\_00125\)](#page-21-3)*

*Available via* EthSwt\_Eth.h

[mentSupportApi](#page-147-0) .c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

*Parameters (inout)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_EthTxProcessFrame ( uint8 CtrlIdx,

*Parameters (in)* CtrlIdx Ethernet Controller index

<span id="page-98-4"></span>Eth\_BufIdxType BufIdx, uint8\*\* DataPtr, uint16\* LengthPtr

*Return value* Std\_ReturnType E\_OK: Frame successfully processed

*Description* Function inserts management information into the Ethernet frame.

c*[\(SRS\\_Eth\\_00125\)](#page-21-3)*

management information to achieve transmission only on specific ports.

<span id="page-99-0"></span>**8.3.33 EthSwt\_EthTxFinishedIndication**

*Service Name* EthSwt\_EthTxFinishedIndication

<span id="page-99-5"></span>)

*Service ID [hex]* 0x29

*Parameters (inout)* None *Parameters (out)* None

c*[\(SRS\\_Eth\\_00125\)](#page-21-3)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EthSwt\_Eth.h

*Syntax* Std\_ReturnType EthSwt\_EthTxFinishedIndication ( uint8 CtrlIdx, Eth\_BufIdxType BufIdx

*Parameters (in)* CtrlIdx Ethernet Controller index

[ManagementSupportApi](#page-147-0) .c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

<span id="page-99-1"></span>**8.3.34 EthSwt\_PortEnableTimeStamp**

*Service Name* EthSwt\_PortEnableTimeStamp

)

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_PortEnableTimeStamp ( uint8 CtrlIdx,

<span id="page-99-6"></span>Eth\_BufIdxType BufIdx,

[EthSwt\\_MgmtInfoType\\*](#page-69-6) MgmtInfoPtr

CtrlIdx Ethernet Controller index BufIdx Ethernet Rx Buffer index

*Return value* Std\_ReturnType E\_OK: Time stamping on egress successfully enabled

5

100 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Return value* Std\_ReturnType E\_OK: Frame successfully processed

*Description* Indication for a finished transmit process for a specific Ethernet frame.

d

<span id="page-99-3"></span>**[SWS\_EthSwt\_91010] Definition of API function EthSwt\_EthTxFinishedIndication**

BufIdx Ethernet Rx Buffer index

<span id="page-99-2"></span>**[SWS\_EthSwt\_00273]** dThe function [EthSwt\\_EthTxFinishedIndication](#page-99-5) shall be pre compile time configurable ON/OFF by the configuration parameter: [EthSwt-](#page-147-0)

<span id="page-99-4"></span>**[SWS\_EthSwt\_91028] Definition of API function EthSwt\_PortEnableTimeStamp** d

E\_NOT\_OK: Frame processing failed

MgmtInfoPtr Management information including SwitchIdx and SwitchPortIdx

E\_NOT\_OK: Enabling of time stamping on egress has been failed

4 *Description* Activates egress time stamping on a dedicated message object on a dedicated port of a Switch

the message type is always "time stamped" by network design.

<span id="page-100-2"></span>**[SWS\_EthSwt\_00379]** dThe function [EthSwt\\_PortEnableTimeStamp](#page-99-6) shall be pre compile time configurable ON/OFF by the configuration parameter: [EthSwtGlobal-](#page-145-1)

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

*Parameters (out)* Result Result of verification, TRUE: configureation verified ok, FALSE:

*Description* Verifies the Switch Configuration depending on the HW-Architecture, HW-capability and the

<span id="page-100-1"></span>**[SWS\_EthSwt\_00287]** dThe function [EthSwt\\_VerifyConfig](#page-100-4) shall be compile time configurable On/Off by the configuration parameter: [EthSwtVerifyConfigApi](#page-152-0).c

101 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Return value* Std\_ReturnType E\_OK: Configuration verificaton succeeded,

intended accuracy of this verification.

configuraton values found corrupted

E\_NOT\_OK: Configuration verification not succeeded.

<span id="page-100-3"></span>**[SWS\_EthSwt\_91012] Definition of API function EthSwt\_VerifyConfig** d

*Available via* EthSwt.h

<span id="page-100-0"></span>**8.3.35 EthSwt\_VerifyConfig**

*Service ID [hex]* 0x31

*Parameters (inout)* None

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00126\)](#page-21-4)*

*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthSwt\_VerifyConfig

<span id="page-100-4"></span>)

*Syntax* Std\_ReturnType EthSwt\_VerifyConfig ( uint8 SwitchIdx, boolean\* Result

[TimeSupportApi](#page-145-1) .c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

c*[\(SRS\\_Eth\\_00125\)](#page-21-3)*

if EthSwtPortTimeStampSupport is set to TRUE for this port. The selective activation of dedicated message objects for time stamping reduces the number of notification calls only to the required calls. Some HW does store once the egress time stamp marker and some HW needs it always before transmission. There will be no disabled functionality, due to the fact, that

<span id="page-101-0"></span>**8.3.36 EthSwt\_SetForwardingMode**

*Service Name* EthSwt\_SetForwardingMode

<span id="page-101-5"></span>)

*Service ID [hex]* 0x32

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

[ingModeApi](#page-149-2).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

<span id="page-101-1"></span>**8.3.37 EthSwt\_GetPortSignalQuality**

*Service Name* EthSwt\_GetPortSignalQuality

)

*Service ID [hex]* 0x33

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(SRS\\_Eth\\_00126\)](#page-21-4)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_SetForwardingMode ( uint8 SwitchIdx, boolean mode

<span id="page-101-4"></span>**[SWS\_EthSwt\_91013] Definition of API function EthSwt\_SetForwardingMode** d

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

*Description* Configures switch to start or stop forwarding for all ports. This API call may be used during

<span id="page-101-2"></span>**[SWS\_EthSwt\_00291]** dThe function [EthSwt\\_SetForwardingMode](#page-101-5) shall be compile time configurable On/Off by the configuration parameter: [EthSwtSetForward-](#page-149-2)

<span id="page-101-3"></span>**[SWS\_EthSwt\_91014] Definition of API function EthSwt\_GetPortSignalQuality** d

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

*Parameters (out)* SignalQualityPtr Pointer to the memory where the signal quality shall be stored.

5

102 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Return value* Std\_ReturnType E\_OK: stopping of frame forwarding succeeded,

switch configuration verification.

*Syntax* Std\_ReturnType EthSwt\_GetPortSignalQuality ( uint8 SwitchIdx, uint8 PortIdx,

<span id="page-101-6"></span>uint32\* SignalQualityPtr

*Return value* Std\_ReturnType E\_OK: signal quality could be read.

mode True Forewarding enabled, False Forwarding disabled

E\_NOT\_OK: stopping of frame forwarding not succeeded.

E\_NOT\_OK: signal quality could not be read (i.e. no Ethernet transceiver is available for this Ethernet switch port)

4 *Description* The function retrieves the signal quality of the link of the indexed Ethernet switch port. If no

<span id="page-102-2"></span>**[SWS\_EthSwt\_00293]** dThe function [EthSwt\\_GetPortSignalQuality](#page-101-6) shall obtain the signal quality by calling the function EthTrcv\_GetPhySignalQuality of the referenced Ethernet Transceiver Driver. If the current signal quality is not available, the

<span id="page-102-1"></span>**[SWS\_EthSwt\_00297]** dThe function [EthSwt\\_GetPortSignalQuality](#page-101-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGet-](#page-143-1)

<span id="page-102-4"></span>**[SWS\_EthSwt\_91015] Definition of API function EthSwt\_GetPortIdentifier** d

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

> OrgUniqueIdPtr Pointer to the memory where the Organizationally Unique Identifier (OUI) shall be stored. ModelNrPtr Pointer to the memory where the Manufacturer's Model Number

RevisionNrPtr Pointer to the memory where the Revision Number shall be

transceiver could be read.

E\_NOT\_OK: organizationally unique identifier of the Ethernet transceiver could not be obtained (i.e. OUI is not available).

shall be stored.

stored.

<span id="page-102-3"></span>**[SWS\_EthSwt\_00299]** dThe function [EthSwt\\_GetPortIdentifier](#page-102-5) shall return the value of the organizationally unique identifier (OUI 24 bit) of the indexed Ethernet switch port that is connected to the indexed Ethernet switch. It shall set the 8 most significant

103 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Return value* Std\_ReturnType E\_OK: organizationally unique identifier of the Ethernet

*Description* This function retrieves the OUI (24 bit) of the indexed Ethernet switch port.

signal quality shall be set to 0xFFFFFFFF.c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

*Syntax* Std\_ReturnType EthSwt\_GetPortIdentifier ( uint8 SwitchIdx, uint8 PortIdx,

> <span id="page-102-5"></span>uint32\* OrgUniqueIdPtr, uint8\* ModelNrPtr, uint8\* RevisionNrPtr

[PortSignalQualityApi](#page-143-1).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

<span id="page-102-0"></span>**8.3.38 EthSwt\_GetPortIdentifier**

*Service Name* EthSwt\_GetPortIdentifier

)

*Service ID [hex]* 0x34

*Parameters (inout)* None

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

transceiver is referenced the signal quality shall be set to 0xFFFFFFFF.

bits of the OUI to 0xFFxxxxxx. If the Ethernet switch port references an Ethernet transceiver, the function shall obtain the OUI by calling the function EthTrcv\_Get-PhyIdentifier and set the 8 most significant bits of the OUI to 0x00xxxxxx.c*[\(SRS\\_-](#page-20-0)*

**[SWS\_EthSwt\_00394]** dIf neither the Ethernet switch port nor the Ethernet Transceiver Driver can provide an OUI the function [EthSwt\\_GetPortIdentifier](#page-102-5) shall return

<span id="page-103-1"></span>**[SWS\_EthSwt\_00303]** dThe function [EthSwt\\_GetPortIdentifier](#page-102-5) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetPor-](#page-142-1)

<span id="page-103-4"></span>**[SWS\_EthSwt\_91016] Definition of API function EthSwt\_GetSwitchIdentifier** d

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

Identifier shall be stored.

switch. This function shall provide the OUI of Ethernet switch. The OUI has a size of 24 bit. If a ethernet switch can provide the OUI the 8 most significant bits of the OUI shall be set to 0x00xxxxxx. If a Ethernet switch can not provide the OUI the 8 most significant bits of the OUI

E\_NOT\_OK: organizationally unique identifier of the Ethernet switch could not be read (i.e. no OUI is available for this Ethernet

could be read.

*Parameters (out)* OrgUniqueIdPtr Pointer to the memory where the Organizationally Unique

*Return value* Std\_ReturnType E\_OK: organizationally unique identifier of the Ethernet switch

switch) *Description* Obtain the Organizationally Unique Identifier that is given by the IEEE of the indexed Ethernet

<span id="page-103-3"></span>**[SWS\_EthSwt\_00305]** dThe function [EthSwt\\_GetSwitchIdentifier](#page-103-5) shall return the value of the organizationally unique identifier of the indexed Ethernet switch.c

<span id="page-103-2"></span>**[SWS\_EthSwt\_00308]** dThe function [EthSwt\\_GetSwitchIdentifier](#page-103-5) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwt-](#page-143-2)

104 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*[Eth\\_00123\)](#page-20-0)*

E\_NOT\_OK.c*()*

[tIdentifierApi](#page-142-1).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

<span id="page-103-0"></span>**8.3.39 EthSwt\_GetSwitchIdentifier**

*Service Name* EthSwt\_GetSwitchIdentifier

<span id="page-103-5"></span>)

*Service ID [hex]* 0x35

*Parameters (inout)* None

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_GetSwitchIdentifier ( uint8 SwitchIdx, uint32\* OrgUniqueIdPtr

shall be set to 0xFFxxxxxx.

[GetSwitchIdentifierApi](#page-143-2).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

<span id="page-104-0"></span>**8.3.40 EthSwt\_WritePortMirrorConfiguration**

*Service Name* EthSwt\_WritePortMirrorConfiguration

)

Ptr

*Service ID [hex]* 0x36

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

hardware, e.g.:

net switch driver

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**uration** d

*Parameters (in)*

<span id="page-104-4"></span>**[SWS\_EthSwt\_91018] Definition of API function EthSwt\_WritePortMirrorConfig-**

mirrored

available)

*Description* Store the given port mirror configuration in a shadow buffer in the Ethernet switch driver for the

<span id="page-104-2"></span>**[SWS\_EthSwt\_00309]** dThe function [EthSwt\\_WritePortMirrorConfiguration](#page-104-5) shall store the port mirror configuration of the given [MirroredSwitchIdx](#page-104-6) in a shadow buffer. The [MirroredSwitchIdx](#page-104-6) shall be used to identify the port mirror configura-

<span id="page-104-1"></span>**[SWS\_EthSwt\_00312]** dThe function [EthSwt\\_WritePortMirrorConfiguration](#page-104-5) shall be pre compile time configurable On/Off by the configuration parameter: [Eth-](#page-153-2)

<span id="page-104-3"></span>**[SWS\_EthSwt\_00424]** dThe function shall return with ETH-SWT\_PORT\_MIRRORING\_CONFIGURATION\_NOT\_SUPPORTED, if the port mirroring configuration is not supported by the Ethernet switch driver or by the Ethernet switch

• the configured mirrored traffic direction (see [\[SWS\\_EthSwt\\_91017\]](#page-69-4) "TrafficDirectionIngressBitMask" and "TrafficDirectionEgressBitMask") for ingress and egress

• mirrored ports and capture ports, respectively, are not available within the Ether-

105 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Return value* Std\_ReturnType E\_OK: the port mirror configuration for the indexed Ethernet

[const EthSwt\\_PortMirrorCfgType\\*](#page-69-8) PortMirrorConfigurationPtr

MirroredSwitchIdx Index of the switch within the context of the Ethernet Switch

switch port was written.

<span id="page-104-6"></span><span id="page-104-5"></span>Driver, where the Ethernet switch port is located, that has to be

E\_NOT\_OK: the port mirror configuration for the indexed Ethernet switch port was not written. (i.e. indexed ethernet switch is not

[ETHSWT\\_PORT\\_MIRRORING\\_CONFIGURATION\\_NOT\\_-](#page-71-3) [SUPPORTED](#page-71-3): port mirroring configuration is not supported by Ethernet switch driver or by the Ethernet switch hardware

Pointer of the port configuration, which shall be stored in a

shadow buffer in the Ethernet switch driver

*Syntax* Std\_ReturnType EthSwt\_WritePortMirrorConfiguration ( uint8 MirroredSwitchIdx,

PortMirrorConfiguration

given MirroredSwitchIdx.

tion within the Ethernet switch driver.c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

traffic of the same port is not supported

[SwtWritePortMirrorConfigurationApi](#page-153-2).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

<span id="page-105-4"></span>Switch Driver, where the Ethernet switch ports are located, that

Pointer to the memory where the port configuration shall be

E\_NOT\_OK: the port mirror configuration for the indexed Ethernet switch was not read successfully. (i.e. indexed Ethernet switch is

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

**uration** d

<span id="page-105-0"></span>**8.3.41 EthSwt\_ReadPortMirrorConfiguration**

*Service Name* EthSwt\_ReadPortMirrorConfiguration

)

*Service ID [hex]* 0x37

*Parameters (inout)* None

*Available via* EthSwt.h

E\_NOT\_OK.c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Parameters (out)* PortMirrorConfiguration Ptr

<span id="page-105-3"></span>**[SWS\_EthSwt\_91019] Definition of API function EthSwt\_ReadPortMirrorConfig-**

*Parameters (in)* MirroredSwitchIdx Index of the Ethernet switch within the context of the Ethernet

stored. *Return value* Std\_ReturnType E\_OK: the port mirror configuration for the indexed Ethernet

<span id="page-105-2"></span>**[SWS\_EthSwt\_00313]** dThe function [EthSwt\\_ReadPortMirrorConfiguration](#page-105-4) shall return the port mirror configuration identified by the given MirroredSwitchIdx. If no port mirror configuration is found for the MirroredSwitchIdx, the function shall return

<span id="page-105-1"></span>**[SWS\_EthSwt\_00317]** dThe function [EthSwt\\_ReadPortMirrorConfiguration](#page-105-4) shall be pre compile time configurable On/Off by the configuration parameter: [Eth-](#page-149-3)

106 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

not available)

[EthSwt\\_PortMirrorCfgType\\*](#page-69-8) PortMirrorConfigurationPtr

have to be mirrored

switch port was red successfully.

*Syntax* Std\_ReturnType EthSwt\_ReadPortMirrorConfiguration ( uint8 MirroredSwitchIdx,

*Description* Obtain the port mirror configuration of the given Ethernet switch.

[SwtReadPortMirrorConfigurationApi](#page-149-3).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

E\_NOT\_OK: Port mirror configuration was not deleted successfully. (e.g. the port mirroring is enabled)

configuration was found for the given MirroredSwitchIdx, the return value shall be E\_OK.

<span id="page-106-0"></span>**8.3.42 EthSwt\_DeletePortMirrorConfiguration**

*Service Name* EthSwt\_DeletePortMirrorConfiguration

MirroredSwitchIdx as "to be deleted".c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

given MirroredSwitchIdx is disabled.c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

*Syntax* Std\_ReturnType EthSwt\_GetPortMirrorState ( uint8 SwitchIdx, uint8 PortIdx,

<span id="page-106-1"></span>**8.3.43 EthSwt\_GetPortMirrorState**

*Service Name* EthSwt\_GetPortMirrorState

)

*Service ID [hex]* 0x38

<span id="page-106-6"></span>)

*Service ID [hex]* 0x4a

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Sync/Async* Synchronous

**uration** d

c*()*

<span id="page-106-8"></span>**[SWS\_EthSwt\_91034] Definition of API function EthSwt\_DeletePortMirrorConfig-**

*Syntax* Std\_ReturnType EthSwt\_DeletePortMirrorConfiguration ( uint8 MirroredSwitchIdx

*Reentrancy* Reentrant for different MirroredSwitchIdx. Non reentrant for the same SwitchIdx.

*Parameters (in)* MirroredSwitchIdx Index of the switch within the context of the Ethernet Switch Driver.

*Return value* Std\_ReturnType E\_OK: Port mirror configuration was deleted successfully

*Description* Delete the stored port mirror configuration of the given MirroredSwitchIdx. If no port mirror

<span id="page-106-3"></span>**[SWS\_EthSwt\_00425]** dThe function [EthSwt\\_DeletePortMirrorConfigura](#page-106-6)[tion](#page-106-6) shall mark the stored port mirror configuration in the shadow buffer of the given

<span id="page-106-4"></span>**[SWS\_EthSwt\_00426]** dIf a port mirroring for the given MirroredSwitchIdx is enabled, the request to delete the configuration shall be rejected by returning E\_NOT\_OK. Only those port configurations are allowed to be deleted, where the port mirroring of the

<span id="page-106-2"></span>**[SWS\_EthSwt\_00427]** dThe function [EthSwt\\_DeletePortMirrorConfigura](#page-106-6)[tion](#page-106-6) shall be pre compile time configurable On/Off by the configuration parameter:

<span id="page-106-5"></span>**[SWS\_EthSwt\_91021] Definition of API function EthSwt\_GetPortMirrorState** d

[EthSwt\\_PortMirrorStateType\\*](#page-71-4) PortMirrorStatePtr

<span id="page-106-7"></span>5

107 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[EthSwtDeletePortMirrorConfigurationApi](#page-138-3).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

PORT\_MIRRORING\_ENABLED or PORT\_MIRRORING\_ DISABLED)of the given Ethernet switch port shall be stored.

E\_NOT\_OK: the port mirror configuration for the indexed Ethernet switch returned not successfully. (i.e. indexed ethernet switch

4

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

*Return value* Std\_ReturnType E\_OK: the port mirroring state for the indexed Ethernet switch port

<span id="page-107-2"></span>**[SWS\_EthSwt\_00318]** dThe function [EthSwt\\_GetPortMirrorState](#page-106-7) shall return

<span id="page-107-1"></span>**[SWS\_EthSwt\_00322]** dThe function [EthSwt\\_GetPortMirrorState](#page-106-7) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetPort-](#page-143-3)

<span id="page-107-3"></span>**[SWS\_EthSwt\_91022] Definition of API function EthSwt\_SetPortMirrorState** d

[EthSwt\\_PortMirrorStateType](#page-71-4) PortMirrorState

*Return value* Std\_ReturnType E\_OK: the requested port mirroring state for the indexed Ethernet

5

108 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

MirroredSwitchIdx Index of the Ethernet switch within the context of the Ethernet

switch port was set successfully.

PortMirrorState Contain the requested port mirroring state either PORT\_

Switch Driver, where the port mirroring configuration is located

MIRRORING\_ENABLED or PORT\_MIRRORING\_DISABLED

E\_NOT\_OK: the requested port mirroring state for the indexed Ethernet switch was not set successfully. (i.e. indexed Ethernet switch is not available, no port mirrior configuration is available)

that has to be enabled and disabled, repectively.

returned successfully.

port is not available)

*Parameters (out)* PortMirrorStatePtr Pointer to the memory where the port mirroring state (either

*Description* Obtain the current status of the port mirroring for the indexed Ethernet switch port

the port mirroring state of the indexed ethernet switch port.c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None

*Available via* EthSwt.h

[MirrorStateApi](#page-143-3).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

<span id="page-107-0"></span>**8.3.44 EthSwt\_SetPortMirrorState**

*Service Name* EthSwt\_SetPortMirrorState

)

*Service ID [hex]* 0x39

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_SetPortMirrorState (

<span id="page-107-4"></span>uint8 MirroredSwitchIdx,

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

4

<span id="page-108-3"></span>**[SWS\_EthSwt\_00323]** dThe function [EthSwt\\_SetPortMirrorState](#page-107-4) shall request the given port mirroring state for the port mirroring configuration of the indexed Ethernet switch, and store the requested port mirror state in a shadow buffer.c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

<span id="page-108-1"></span>**[SWS\_EthSwt\_00327]** dThe function [EthSwt\\_SetPortMirrorState](#page-107-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtSetPort-](#page-150-1)

<span id="page-108-5"></span>**[SWS\_EthSwt\_91029] Definition of API function EthSwt\_SetPortTestMode** d

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

E\_NOT\_OK: the port test mode for the indexed Ethernet switch was not set successfully. (i.e. indexed Ethernet switch port is not

PortIdx Index of the port at the addressed switch

*Return value* Std\_ReturnType E\_OK: the port test mode for the indexed Ethernet switch port was

available)

<span id="page-108-4"></span>**[SWS\_EthSwt\_00328]** dThe function [EthSwt\\_SetPortTestMode](#page-108-6) shall forward the call with the given test mode by calling the function EthTrcv\_SetPhyTestMode of

<span id="page-108-2"></span>**[SWS\_EthSwt\_00332]** dThe function [EthSwt\\_SetPortTestMode](#page-108-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtSetPortTest-](#page-151-2)

109 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

set successfully.

Mode Test mode to be activated

<span id="page-108-6"></span>EthTrcv\_PhyTestModeType Mode

*Description* Activates a given test mode of the indexed Ethernet switch port.

the referenced Ethernet Transceiver Driver.c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

*Description* Request to set the given port mirroring state of the port mirror configuration for the given

Ethernet switch.

*Available via* EthSwt.h

[MirrorStateApi](#page-150-1).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

<span id="page-108-0"></span>**8.3.45 EthSwt\_SetPortTestMode**

*Service Name* EthSwt\_SetPortTestMode

)

*Service ID [hex]* 0x3a

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

[ModeApi](#page-151-2).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_SetPortTestMode ( uint8 SwitchIdx, uint8 PortIdx,

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

<span id="page-109-0"></span>**8.3.46 EthSwt\_SetPortLoopbackMode**

*Service Name* EthSwt\_SetPortLoopbackMode

)

*Service ID [hex]* 0x3b

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

[LoopbackModeApi](#page-150-2).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

<span id="page-109-1"></span>**8.3.47 EthSwt\_SetPortTxMode**

*Service ID [hex]* 0x3c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthSwt\_SetPortTxMode

)

*Syntax* Std\_ReturnType EthSwt\_SetPortTxMode ( uint8 SwitchIdx, uint8 PortIdx,

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_SetPortLoopbackMode ( uint8 SwitchIdx, uint8 PortIdx,

<span id="page-109-6"></span>EthTrcv\_PhyLoopbackModeType Mode

d

<span id="page-109-4"></span>**[SWS\_EthSwt\_91023] Definition of API function EthSwt\_SetPortLoopbackMode**

PortIdx Index of the port at the addressed switch

Mode Loop-back mode to be activated

*Return value* Std\_ReturnType E\_OK: the port mirroring loop-back back mode for the indexed

<span id="page-109-3"></span>**[SWS\_EthSwt\_00334]** dThe function [EthSwt\\_SetPortLoopbackMode](#page-109-6) shall forward the call with the given loop-back mode by calling the function EthTrcv\_SetPhyLoop-

<span id="page-109-2"></span>**[SWS\_EthSwt\_00338]** dThe function [EthSwt\\_SetPortLoopbackMode](#page-109-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtSetPort-](#page-150-2)

backMode of the referenced Ethernet Transceiver Driver.c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

<span id="page-109-5"></span>**[SWS\_EthSwt\_91024] Definition of API function EthSwt\_SetPortTxMode** d

5

110 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-109-7"></span>EthTrcv\_PhyTxModeType Mode

*Description* Activates a given test loop-back mode of the indexed Ethernet switch port.

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

Ethernet switch port is not available)

Ethernet switch port was activated successfully.

E\_NOT\_OK: the port mirroring loop-back mode for the indexed Ethernet switch port was not activated successfully. (i.e. indexed

E\_NOT\_OK: the port Tx mode for the indexed Ethernet switch port was not activated successfully. (i.e. indexed Ethernet switch port

4

Mode Transmission mode to be activated

*Return value* Std\_ReturnType E\_OK: the port Tx mode for the indexed Ethernet switch port was

<span id="page-110-2"></span>**[SWS\_EthSwt\_00340]** dThe function [EthSwt\\_SetPortTxMode](#page-109-7) shall forward the call with the given transmission mode by calling the function EthTrcv\_SetPhyTxMode of

<span id="page-110-1"></span>**[SWS\_EthSwt\_00344]** dThe function [EthSwt\\_SetPortTxMode](#page-109-7) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtSetPortTxMod-](#page-151-3)

<span id="page-110-4"></span>**[SWS\_EthSwt\_91011] Definition of API function EthSwt\_RunPortCableDiagnos-**

*Reentrancy* Reentrant for different SwitchIdx and PortIdx. Non reentrant for the same SwitchIdx and Port

<span id="page-110-3"></span>Driver.

*Return value* Std\_ReturnType E\_OK: The trigger to run the cable diagnostic has been accepted

accepted *Description* Trigger the cable diagnostics of the given Ethernet Switch port (PortIdx) by calling EthTrcv\_Run CableDiagnostic of the referenced Ethernet transceiver.

111 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

PortIdx Index of the port at the addressed switch.

SwitchIdxIdx Index of the switch within the context of the Ethernet Switch

E\_NOT\_OK: The trigger to run the cable diagnostic has not been

*Description* Activates a given transmission mode of the indexed Ethernet switch port.

the referenced Ethernet Transceiver Driver.c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

*Syntax* Std\_ReturnType EthSwt\_RunPortCableDiagnostic ( uint8 SwitchIdxIdx, uint8 PortIdx

activated successfully.

is not available)

*Parameters (in)*

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

[eApi](#page-151-3).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

*Service ID [hex]* 0x45

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Parameters (in)*

c*()*

*Sync/Async* Asynchronous

<span id="page-110-0"></span>**8.3.48 EthSwt\_RunPortCableDiagnostic**

*Service Name* EthSwt\_RunPortCableDiagnostic

)

Idx.

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

**tic** d

PortIdx Index of the port at the addressed switch

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

<span id="page-111-5"></span>**[SWS\_EthSwt\_00429]** dThe function [EthSwt\\_RunPortCableDiagnostic](#page-110-3) shall forward the call by calling EthTrcv\_RunCableDiagnostic of the referenced Ethernet

<span id="page-111-3"></span>**[SWS\_EthSwt\_91025] Definition of API function EthSwt\_GetPortCableDiagnos-**

EthTrcv\_CableDiagResultType\* ResultPtr

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

*Parameters (out)* ResultPtr Pointer to the location where the cable diagnostics result shall be stored *Return value* Std\_ReturnType E\_OK:the port cable diagnostic result for the indexed Ethernet

*Description* Retrieves the cable diagnostics result of the indexed Ethernet switch port respectively the

<span id="page-111-2"></span>**[SWS\_EthSwt\_00346]** dThe function [EthSwt\\_GetPortCableDiagnosticsRe](#page-111-4)[sult](#page-111-4) shall obtain the cable diagnostics result by calling the function EthTrcv\_Get-CableDiagnosticsResult of the referenced Ethernet Transceiver Driver.c*[\(SRS\\_-](#page-20-0)*

<span id="page-111-1"></span>**[SWS\_EthSwt\_00350]** dThe function [EthSwt\\_GetPortCableDiagnosticsRe](#page-111-4)[sult](#page-111-4) shall be pre compile time configurable On/Off by the configuration parameter:

112 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[EthSwtGetPortCableDiagnosticsResultApi](#page-142-2).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

referenced Ethernet Transceiver Driver.

switch port was obtained successfully.

Ethernet switch port is not available)

E\_NOT\_OK: the port cable diagnostic result for the indexed Ethernet switch port was not obtained successfully. (i.e. indexed

*Syntax* Std\_ReturnType EthSwt\_GetPortCableDiagnosticsResult (

<span id="page-111-4"></span>uint8 SwitchIdx, uint8 PortIdx,

Transceiver Driver.c*()*

*Service ID [hex]* 0x3f

*Parameters (inout)* None

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

*[Eth\\_00123\)](#page-20-0)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**ticsResult** d

<span id="page-111-0"></span>**8.3.49 EthSwt\_GetPortCableDiagnosticsResult**

*Service Name* EthSwt\_GetPortCableDiagnosticsResult

)

<span id="page-112-0"></span>**8.3.50 EthSwt\_GetCfgDataRaw**

*Service Name* EthSwt\_GetCfgDataRaw

<span id="page-112-5"></span>)

*Service ID [hex]* 0x41

*Parameters (inout)* None

*Available via* EthSwt.h

<span id="page-112-1"></span>**8.3.51 EthSwt\_GetCfgDataInfo**

*Service ID [hex]* 0x42

*Sync/Async* Synchronous

*Service Name* EthSwt\_GetCfgDataInfo

)

*Syntax* Std\_ReturnType EthSwt\_GetCfgDataInfo ( uint8 SwitchIdx, uint32\* DataSizePtr, uint32\* DataAdressPtr

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

turn E\_OK.c*()*

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_GetCfgDataRaw ( uint8 SwitchIdx, uint32 Offset, uint16 Length, uint8\* BufferPtr

<span id="page-112-3"></span>**[SWS\_EthSwt\_91030] Definition of API function EthSwt\_GetCfgDataRaw** d

SwitchIdx Index of the Ethernet switch within the context of the Ethernet

Offset Offset of the Ethernet switch memory from where the reading

indexed Ethernet switch is not available)

E\_NOT\_OK: the data read was not triggered successfully (i.e.

Switch Driver

Length Length of data in bytes that shall be copied

starts

<span id="page-112-2"></span>**[SWS\_EthSwt\_00403]** dThe function [EthSwt\\_GetCfgDataRaw](#page-112-5) shall only be avail-

**[SWS\_EthSwt\_00404]** dWhen calling the function [EthSwt\\_GetCfgDataRaw](#page-112-5), the function shall check the access to the Ethernet switch driver. If the check fails, the function shall raise the extended production error [ETHSWT\\_E\\_ACCESS](#page-65-5) and return E\_NOT\_OK, otherwise pass the extended production error [ETHSWT\\_E\\_ACCESS](#page-65-5) and re-

<span id="page-112-4"></span>**[SWS\_EthSwt\_91031] Definition of API function EthSwt\_GetCfgDataInfo** d

<span id="page-112-6"></span>5

113 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Parameters (out)* BufferPtr Pointer to the location where the data shall be copied *Return value* Std\_ReturnType E\_OK: the data read was triggered successfully

*Description* Retrieves the data in memory of the indexed Ethernet switch in variable length

able if parameter EthSwtGetCfgRaw is set to TRUE.c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

4

Switch Driver

data shall be copied

DataAdressPtr Pointer to the location where the start address of the

DataSizePtr Pointer to the location where the total size of the configuration

Ethernet switch is not available)

configuration registers shall be copied

E\_NOT\_OK: the data was not obtained successfully. (i.e. indexed

*Parameters (in)* SwitchIdx Index of the Ethernet switch within the context of the Ethernet

*Description* Retrieves the total size of data and the memory start address of the indexed Ethernet Switch.

<span id="page-113-1"></span>**[SWS\_EthSwt\_00405]** dThe function [EthSwt\\_GetCfgDataInfo](#page-112-6) shall only be avail-

**[SWS\_EthSwt\_00406]** dWhen calling the function [EthSwt\\_GetCfgDataInfo](#page-112-6), the function shall check the access to the Ethernet switch driver. If the check fails, the function shall raise the extended production error [ETHSWT\\_E\\_ACCESS](#page-65-5) and return E\_NOT\_OK, otherwise pass the extended production error [ETHSWT\\_E\\_ACCESS](#page-65-5) and re-

<span id="page-113-3"></span>**[SWS\_EthSwt\_91123] Definition of API function EthSwt\_PortLinkStateRequest** d

<span id="page-113-2"></span>EthTrcv\_LinkStateType PortLinkState

*Reentrancy* Reentrant for different SwitchIdx and PortIdx. Non reentrant for the same SwitchIdx and Port

Driver. PortIdx Index of the port at the addressed switch.

5

114 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

SwitchIdx Index of the switch within the context of the Ethernet Switch

PortLinkState The Ethernet link state of a physical Ethernet connection.

*Return value* Std\_ReturnType E\_OK: the data was obtained successfully

able if parameter EthSwtGetCfgRaw is set to TRUE.c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

*Reentrancy* Reentrant

*Parameters (inout)* None

*Available via* EthSwt.h

<span id="page-113-0"></span>**8.3.52 EthSwt\_PortLinkStateRequest**

*Service Name* EthSwt\_PortLinkStateRequest

)

Idx.

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType EthSwt\_PortLinkStateRequest ( uint8 SwitchIdx, uint8 PortIdx,

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

turn E\_OK.c*()*

*Parameters (out)*

state ETHSWT\_STATE\_PORTINIT\_COMPLETED or

Ethernet switch port does not reference an EthTrcv)

E\_NOT\_OK: Request has not been accepted. (e.g. the indexed

4 *Return value* Std\_ReturnType E\_OK: Request has been accepted and if the function call is in

*Description* Request a link state by calling EthTrcv\_TransceiverLinkStateRequest with the TrcvIdx of the

**[SWS\_EthSwt\_00415]** dThe function [EthSwt\\_PortLinkStateRequest](#page-113-2) shall request the given link state for the indexed Ethernet switch port of the switch by calling the EthTrcv\_TransceiverLinkStateRequest with the given EthTrcv\_- LinkStateType. If the EthSwtPort does not reference an EthTrcv, then the function

<span id="page-114-2"></span>**[SWS\_EthSwt\_91050] Definition of API function EthSwt\_GetMaxFIFOBufferFill**

uint32\* SwitchPortEgressFifoBufferLevelPtr

*Reentrancy* Reentrant for different SwitchIdx and PortIdx. Non reentrant for the same SwitchIdx and Port

stored *Return value* Std\_ReturnType E\_OK: The FIFO buffer fill level was written to the address pointed

*Description* The function retrieves the maximum amount of allocated FIFO buffer of the indexed Ethernet

115 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

set to 0xFFFFFFFF. This API may be called by e.g. a CDD.

Switch Driver.

Ethernet switch.

SwitchIdx Index of the Ethernet switch within the context of the Ethernet

SwitchPortEgressFifoIdx Index of the egress FIFO of the addressed Ethernet switch port

switch egress port. If the Ethernet switch hardware does not support Ethernet switch port based maximal FIFO buffer level, the content of SwitchPortEgressFifoBufferLevelPtr shall be

to by SwitchPortEgressFifoBufferLevelPtr.

Pointer to a memory location, where the maximum amount of allocated FIFO buffer (in bytes) since the last read out shall be

E\_NOT\_OK: The maximal FIFO buffer level could not be obtained

SwitchPortIdx Index of the Ethernet switch egress port at the addressed

*Available via* EthSwt.h

shall return E\_NOT\_OK.c*()*

*Service ID [hex]* 0x48

*Parameters (inout)* None

*Available via* EthSwt.h

*Parameters (out)* SwitchPortEgressFifo

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

<span id="page-114-0"></span>**8.3.53 EthSwt\_GetMaxFIFOBufferFillLevel**

*Service Name* EthSwt\_GetMaxFIFOBufferFillLevel

)

Idx.

BufferLevelPtr

*Syntax* Std\_ReturnType EthSwt\_GetMaxFIFOBufferFillLevel ( uint8 SwitchIdx, uint8 SwitchPortIdx,

<span id="page-114-1"></span>uint8 SwitchPortEgressFifoIdx,

c*()*

**Level** d

ETHSWT\_STATE\_ACTIVE

Ethernet transceiver which is referenced by the Ethernet Switch port (PortIdx).

<span id="page-115-3"></span>**[SWS\_EthSwt\_00430]** dThe function [EthSwt\\_GetMaxFIFOBufferFillLevel](#page-114-1) shall read out the maximum amount of allocated FIFO buffer since the last read out.c

<span id="page-115-4"></span>**[SWS\_EthSwt\_00431]** dWhen the maximum amount of allocated FIFO buffer is read out, the value shall be reset to 0x00000000 explicitly, if it is not done by the hardware.c

<span id="page-115-2"></span>**[SWS\_EthSwt\_00432]** dThe function [EthSwt\\_GetMaxFIFOBufferFillLevel](#page-114-1) shall be pre compile time configurable On/Off by the configuration parameter: [Eth-](#page-142-3)

<span id="page-115-5"></span>**[SWS\_EthSwt\_91038] Definition of API function EthSwt\_GetRxMgmtObject** d

[EthSwt\\_MgmtObjectType\\*\\*](#page-72-3) MgmtObjectPtr

[SwtGetMaxFIFOBufferFillLevelApi](#page-142-3).c*[\(SRS\\_BSW\\_00171\)](#page-18-6)*

*Syntax* Std\_ReturnType EthSwt\_GetRxMgmtObject ( uint8 CtrlIdx,

Eth\_DataType\* DataPtr,

*Parameters (in)* CtrlIdx Index of an Ethernet Interface controller

*Parameters (out)* MgmtObjectPtr Pointer to the management object.

*Description* Obtains the MgmtObject of the (in this context) unique DataPtr.

*Syntax* Std\_ReturnType EthSwt\_GetTxMgmtObject ( uint8 CtrlIdx,

Eth\_BufIdxType BufIdx,

*Return value* Std\_ReturnType E\_OK: success

DataPtr Ethernet data pointer

<span id="page-115-6"></span>**[SWS\_EthSwt\_91039] Definition of API function EthSwt\_GetTxMgmtObject** d

[EthSwt\\_MgmtObjectType\\*\\*](#page-72-3) MgmtObjectPtr

5

116 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

E\_NOT\_OK: management object could not be obtained

*[\(SRS\\_Eth\\_00119\)](#page-20-4)*

*[\(SRS\\_Eth\\_00119\)](#page-20-4)*

<span id="page-115-0"></span>**8.3.54 EthSwt\_GetRxMgmtObject**

*Service Name* EthSwt\_GetRxMgmtObject

)

*Service ID [hex]* 0x47

*Parameters (inout)* None

*Available via* EthSwt.h

*Service ID [hex]* 0x44

<span id="page-115-1"></span>**8.3.55 EthSwt\_GetTxMgmtObject**

*Service Name* EthSwt\_GetTxMgmtObject

)

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

E\_NOT\_OK: management object could not be obtained

4

<span id="page-116-1"></span>**[SWS\_EthSwt\_91124]**{DRAFT} **Definition of API function EthSwt\_MacSecUpdate**

MgmtInfoPtr Pointer to the management information within the context of an

MACsecCfgPtr Pointer to the structure to configure a MACsec Entity (SecY)

TxSci Secure Channel Identifier for the MACsec's Transmission Secure

parameters. A Transmission Secure Channel with the provided SCI shall be configured during the first call. A pointer to a MACsec Basic Parameters Configuration file shall be provided to

context of EthSwt.

has not been accepted

channel

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

117 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Description* Requests the Ethernet Switch to update the SecY/PAC of the PHY with the provided

create the Secure Channel. **Tags:** atp.Status=DRAFT

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

[const EthSwt\\_MgmtInfoType\\*](#page-69-6) MgmtInfoPtr, const Mka\_MacSecConfigType\* MACsecCfgPtr,

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

*Parameters (in)* CtrlIdx Index of an Ethernet Interface controller

*Parameters (out)* MgmtObjectPtr Pointer to the management object.

*Description* Obtains the MgmtObject of the (in this context) unique BufIdx.

*Return value* Std\_ReturnType E\_OK: success

BufIdx Ethernet Rx Buffer index

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Available via* EthSwt.h

*Service ID [hex]* 0x4d

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Parameters (in)*

c*()*

*Sync/Async* Asynchronous

<span id="page-116-0"></span>**8.3.56 EthSwt\_MacSecUpdateSecY**

*Service Name* EthSwt\_MacSecUpdateSecY (DRAFT)

)

*Syntax* Std\_ReturnType EthSwt\_MacSecUpdateSecY (

uint64 TxSci

c*()*

**SecY** d

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

<span id="page-117-0"></span>**8.3.57 EthSwt\_MacSecUpdateSecYNotification**

*Service Name* EthSwt\_MacSecUpdateSecYNotification (DRAFT) *Syntax* void EthSwt\_MacSecUpdateSecYNotification (

)

**UpdateSecYNotification** d

*Service ID [hex]* 0x58

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthSwt.h

*Service ID [hex]* 0x4e

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

<span id="page-117-1"></span>**8.3.58 EthSwt\_MacSecInitRxSc**

*Service Name* EthSwt\_MacSecInitRxSc (DRAFT)

)

*Syntax* Std\_ReturnType EthSwt\_MacSecInitRxSc (

Secure Channel Identifier. **Tags:** atp.Status=DRAFT

uint64 Sci

c*()*

**Sc** d

*Sync/Async* Synchronous

<span id="page-117-3"></span>**[SWS\_EthSwt\_91135]**{DRAFT} **Definition of callback function EthSwt\_MacSec**

[const EthSwt\\_MgmtInfoType\\*](#page-69-6) MgmtInfoPtr

*Parameters (in)* MgmtInfoPtr Pointer to the management information within the context of an

<span id="page-117-2"></span>**[SWS\_EthSwt\_91125]**{DRAFT} **Definition of API function EthSwt\_MacSecInitRx**

MgmtInfoPtr Pointer to the management information within the context of an

Sci Secure Channel Identifier for the MACsec's Reception Secure

context of EthSwt.

has not been accepted

channel

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Requests the Ethernet Switch Driver to configure a Reception Secure Channel for the given

118 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

[const EthSwt\\_MgmtInfoType\\*](#page-69-6) MgmtInfoPtr,

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

context of EthSwt.

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

*Description* Callback to notify that EthSwt\_MacSecUpdateSecY finished. **Tags:** atp.Status=DRAFT

<span id="page-118-0"></span>**8.3.59 EthSwt\_MacSecResetRxSc**

*Service Name* EthSwt\_MacSecResetRxSc (DRAFT)

)

*Service ID [hex]* 0x4f

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

<span id="page-118-1"></span>**8.3.60 EthSwt\_MacSecAddTxSa**

*Service Name* EthSwt\_MacSecAddTxSa (DRAFT)

)

*Service ID [hex]* 0x50

*Parameters (in)*

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType EthSwt\_MacSecAddTxSa (

boolean Active

uint8 An, uint64 NextPn, uint32 Ssci,

*Parameters (in)*

c*()*

**Sa** d

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType EthSwt\_MacSecResetRxSc (

**Tags:** atp.Status=DRAFT

uint64 Sci

**RxSc** d

<span id="page-118-2"></span>**[SWS\_EthSwt\_91126]**{DRAFT} **Definition of API function EthSwt\_MacSecReset**

MgmtInfoPtr Pointer to the management information within the context of an

Sci Secure Channel Identifier for the MACsec's Reception Secure

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's transmission secure

context of EthSwt.

association 5

119 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

context of EthSwt.

has not been accepted

channel

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Requests the Ethernet Switch Driver to reset to default the MACsec values of the Reception Secure Channel for the given Secure Channel Identifier.

<span id="page-118-3"></span>**[SWS\_EthSwt\_91127]**{DRAFT} **Definition of API function EthSwt\_MacSecAddTx**

[EthSwt\\_MgmtInfoType\\*](#page-69-6) MgmtInfoPtr,

const Mka\_SakKeyPtrType\* KeysPtr,

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

[const EthSwt\\_MgmtInfoType\\*](#page-69-6) MgmtInfoPtr,

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

4

NextPn Next accepted Packet Number in the MACsec's transmission

Active Boolean to enable/disable the MACsec's transmission secure

Transceiver. The Short Secure Channel Identifier is included to support XPN configurations.

has not been accepted

the MACsec's transmission secure association

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

secure association Ssci Short Secure Channel Identifiert used in the MACsec's transmission secure association KeysPtr Pointer to the SAKs Key (and needed Key information) to use in

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

<span id="page-119-1"></span>**[SWS\_EthSwt\_91136]**{DRAFT} **Definition of callback function EthSwt\_MacSec**

[const EthSwt\\_MgmtInfoType\\*](#page-69-6) MgmtInfoPtr

*Parameters (in)* MgmtInfoPtr Pointer to the management information within the context of an

120 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

context of EthSwt.

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

*Description* Requests the Ethernet Switch Driver to create a Transmission Secure Association in the

**Tags:** atp.Status=DRAFT

<span id="page-119-0"></span>**8.3.61 EthSwt\_MacSecAddTxSaNotification**

)

*Service Name* EthSwt\_MacSecAddTxSaNotification (DRAFT) *Syntax* void EthSwt\_MacSecAddTxSaNotification (

*Description* Callback to notify that EthSwt\_MacSecAddTxSa finished. **Tags:** atp.Status=DRAFT

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

**AddTxSaNotification** d

*Service ID [hex]* 0x59

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthSwt.h

*Sync/Async* Synchronous

c*()*

c*()*

<span id="page-120-0"></span>**8.3.62 EthSwt\_MacSecUpdateTxSa**

*Service Name* EthSwt\_MacSecUpdateTxSa (DRAFT)

)

*Service ID [hex]* 0x51

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Service ID [hex]* 0x52

*Sync/Async* Synchronous

<span id="page-120-1"></span>**8.3.63 EthSwt\_MacSecDeleteTxSa**

*Service Name* EthSwt\_MacSecDeleteTxSa (DRAFT)

)

*Syntax* Std\_ReturnType EthSwt\_MacSecDeleteTxSa (

uint8 An

*Parameters (in)*

c*()*

**TxSa** d

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType EthSwt\_MacSecUpdateTxSa (

**Tags:** atp.Status=DRAFT

uint8 An, uint64 NextPn, boolean Active

**TxSa** d

<span id="page-120-2"></span>**[SWS\_EthSwt\_91128]**{DRAFT} **Definition of API function EthSwt\_MacSecUpdate**

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's transmission secure

NextPn Next accepted Packet Number in the MACsec's transmission

Active Boolean to enable/disable the MACsec's transmission secure

given Packet Number. The Active parameter is included to change the specified AN status.

context of EthSwt.

secure association

has not been accepted

association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Requests the Ethernet Switch Driver to update the Transmission Secure Association with the

<span id="page-120-3"></span>**[SWS\_EthSwt\_91129]**{DRAFT} **Definition of API function EthSwt\_MacSecDelete**

[const EthSwt\\_MgmtInfoType\\*](#page-69-6) MgmtInfoPtr,

*Parameters (in)* MgmtInfoPtr Pointer to the management information within the context of an

5

121 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

context of EthSwt.

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

[const EthSwt\\_MgmtInfoType\\*](#page-69-6) MgmtInfoPtr,

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

4

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Switch Driver to remove the Transmission Secure Association identified

<span id="page-121-1"></span>**[SWS\_EthSwt\_91130]**{DRAFT} **Definition of API function EthSwt\_MacSecAddRx**

[const EthSwt\\_MgmtInfoType\\*](#page-69-6) MgmtInfoPtr,

const Mka\_SakKeyPtrType\* KeysPtr,

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

by the provided Association Number.

**Tags:** atp.Status=DRAFT

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

<span id="page-121-0"></span>**8.3.64 EthSwt\_MacSecAddRxSa**

*Service Name* EthSwt\_MacSecAddRxSa (DRAFT)

)

*Service ID [hex]* 0x53

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

c*()*

*Parameters (in)*

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType EthSwt\_MacSecAddRxSa (

boolean Active

uint8 An, uint64 LowestPn, uint32 Ssci,

c*()*

**Sa** d

association

has not been accepted

An Association Number to use in the MACsec's transmission secure

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's reception secure

LowestPn Lowest accepted Packet Number in the MACsec's reception

Ssci Short Secure Channel Identifiert used in the MACsec's reception

KeysPtr Pointer to the SAKs Key (and needed Key information) to use in the MACsec's reception secure association

Active Boolean to enable/disable the MACsec's reception secure

has not been accepted

Transceiver. The Short Secure Channel Identifier is included to support XPN configurations.

context of EthSwt.

secure association

secure association

association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

122 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Description* Request the Ethernet Switch Driver to create a Reception Secure Association in the

**Tags:** atp.Status=DRAFT

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

<span id="page-122-0"></span>**8.3.65 EthSwt\_MacSecAddRxSaNotification**

)

*Service Name* EthSwt\_MacSecAddRxSaNotification (DRAFT) *Syntax* void EthSwt\_MacSecAddRxSaNotification (

**AddRxSaNotification** d

*Service ID [hex]* 0x5a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthSwt.h

<span id="page-122-1"></span>**8.3.66 EthSwt\_MacSecUpdateRxSa**

*Service Name* EthSwt\_MacSecUpdateRxSa (DRAFT)

)

*Service ID [hex]* 0x54

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType EthSwt\_MacSecUpdateRxSa (

uint8 An, uint64 LowestPn, boolean Active

c*()*

**RxSa** d

*Sync/Async* Synchronous

<span id="page-122-3"></span>**[SWS\_EthSwt\_91137]**{DRAFT} **Definition of callback function EthSwt\_MacSec**

[const EthSwt\\_MgmtInfoType\\*](#page-69-6) MgmtInfoPtr

*Parameters (in)* MgmtInfoPtr Pointer to the management information within the context of an

<span id="page-122-2"></span>**[SWS\_EthSwt\_91131]**{DRAFT} **Definition of API function EthSwt\_MacSecUpdate**

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's reception secure

LowestPn Lowest accepted Packet Number in the MACsec's reception

Active Boolean to enable/disable the MACsec's reception secure

context of EthSwt.

secure association

association

association

5

123 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

[const EthSwt\\_MgmtInfoType\\*](#page-69-6) MgmtInfoPtr,

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

context of EthSwt.

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

*Description* Callback to notify that EthSwt\_MacSecAddRxSa finished. **Tags:** atp.Status=DRAFT

4 *Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Switch Driver to update the Reception Secure Association with the given

<span id="page-123-1"></span>**[SWS\_EthSwt\_91132]**{DRAFT} **Definition of API function EthSwt\_MacSecDelete**

[const EthSwt\\_MgmtInfoType\\*](#page-69-6) MgmtInfoPtr,

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

the provided Association Number.

**Tags:** atp.Status=DRAFT

**Tags:** atp.Status=DRAFT

*Available via* EthSwt.h

*Service ID [hex]* 0x55

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Sync/Async* Synchronous

<span id="page-123-0"></span>**8.3.67 EthSwt\_MacSecDeleteRxSa**

*Service Name* EthSwt\_MacSecDeleteRxSa (DRAFT)

)

*Syntax* Std\_ReturnType EthSwt\_MacSecDeleteRxSa (

uint8 An

c*()*

**RxSa** d

*Parameters (in)*

c*()*

has not been accepted

Packet Number. The Active parameter is included to change the specified AN status.

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's reception secure

context of EthSwt.

has not been accepted

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Switch Driver to remove the Reception Secure Association identified by

124 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

<span id="page-124-0"></span>**8.3.68 EthSwt\_MacSecGetTxSaNextPn**

)

*Service ID [hex]* 0x56

*Parameters (inout)* None

*Available via* EthSwt.h

*Service ID [hex]* 0x57

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous

<span id="page-124-1"></span>**8.3.69 EthSwt\_MacSecGetMacSecStats**

)

*Service Name* EthSwt\_MacSecGetMacSecStats (DRAFT)

*Syntax* Std\_ReturnType EthSwt\_MacSecGetMacSecStats (

*Sync/Async* Synchronous

*Service Name* EthSwt\_MacSecGetTxSaNextPn (DRAFT)

uint8 An,

*Syntax* Std\_ReturnType EthSwt\_MacSecGetTxSaNextPn (

uint64\* NextPnPtr

**SaNextPn** d

*Parameters (in)*

c*()*

**SecStats** d

<span id="page-124-2"></span>**[SWS\_EthSwt\_91133]**{DRAFT} **Definition of API function EthSwt\_MacSecGetTx**

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's reception secure

context of EthSwt.

association

Entity (SecY)

has not been accepted

*Parameters (out)* NextPnPtr Pointer to the Next Packet Number read out from the MACsec

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Switch Driver to return the Packet Number that is used for the next packet

<span id="page-124-3"></span>**[SWS\_EthSwt\_91134]**{DRAFT} **Definition of API function EthSwt\_MacSecGetMac**

[const EthSwt\\_MgmtInfoType\\*](#page-69-6) MgmtInfoPtr

*Parameters (in)* MgmtInfoPtr Pointer to the management information within the context of an

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

5

125 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

context of EthSwt.

has not been accepted

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

[const EthSwt\\_MgmtInfoType\\*](#page-69-6) MgmtInfoPtr,

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

in the given Transmission Secure Association.

**Tags:** atp.Status=DRAFT

4

<span id="page-125-2"></span>**[SWS\_EthSwt\_91138]**{DRAFT} **Definition of callback function EthSwt\_MacSec**

MgmtInfoPtr Pointer to the management information within the context of an

MacSecStats Pointer to a structure including the MACsec statistics of an MKA

context of EthSwt.

participant

*Description* Callback to notify that EthSwt\_MacSecGetMacSecStats finished and provide the requested

<span id="page-125-3"></span>**[SWS\_EthSwt\_91139]**{DRAFT} **Definition of API function EthSwt\_MacSecSetCon-**

5

126 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[const EthSwt\\_MgmtInfoType\\*](#page-69-6) MgmtInfoPtr,

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

[const EthSwt\\_MgmtInfoType\\*](#page-69-6) MgmtInfoPtr, const Mka\_Stats\_SecYType\* MacSecStats

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

*Description* Request the Ethernet Switch Driver to provide MACsec statistics.

**Tags:** atp.Status=DRAFT

<span id="page-125-0"></span>**8.3.70 EthSwt\_MacSecGetMacSecStatsNotification**

*Service Name* EthSwt\_MacSecGetMacSecStatsNotification (DRAFT) *Syntax* void EthSwt\_MacSecGetMacSecStatsNotification (

*Available via* EthSwt.h

**GetMacSecStatsNotification** d

*Service ID [hex]* 0x5b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthSwt.h

**trolledPortEnabled** d

*Service ID [hex]* 0x5c

*Sync/Async* Synchronous

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

)

statistics.

**Tags:** atp.Status=DRAFT

<span id="page-125-1"></span>**8.3.71 EthSwt\_MacSecSetControlledPortEnabled**

*Service Name* EthSwt\_MacSecSetControlledPortEnabled (DRAFT)

)

*Syntax* Std\_ReturnType EthSwt\_MacSecSetControlledPortEnabled (

boolean ControlledPortEnabled

c*()*

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

4

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

<span id="page-126-1"></span>**[SWS\_EthSwt\_91043]**{DRAFT} **Definition of API function EthSwt\_ExtractStream**

LenByte Length (bytes) of the payload in received frame.

<span id="page-126-3"></span>E\_NOT\_OK: The operation failed to execute

MgmtInfoPtr Pointer to the management information within the context of an

context of EthSwt.

ControlledPortEnabled Boolean to activate the Controlled Port of the PAE

has not been accepted

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

*Description* Requests to set the Controlled Port enabled parameter of a PAE.

*Syntax* Std\_ReturnType EthSwt\_ExtractStreamHandleIdx (

uint16 LenByte,

**Tags:** atp.Status=draft

<span id="page-126-2"></span>const Eth\_DataType\* DataPtr,

*Parameters (in)* DataPtr Pointer to payload of received Ethernet frame.

*Parameters (out)* StreamHandleIdxPtr Pointer to the StreamHandleIdx extracted from the network packet

*Description* Extracts the StreamHandleIdx from the switch vendor specific part of the network packet header

127 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Return value* Std\_ReturnType E\_OK: The operation was carried out successfully

uint8\* StreamHandleIdxPtr

**Tags:** atp.Status=DRAFT

*Parameters (in)*

c*()*

**HandleIdx** d

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Service ID [hex]* 0x5d

*Parameters (inout)* None

*Available via* EthSwt.h

c*[\(FO\\_RS\\_Fw\\_00011\)](#page-18-9)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-126-0"></span>**8.3.72 EthSwt\_ExtractStreamHandleIdx**

*Service Name* EthSwt\_ExtractStreamHandleIdx (draft)

)

<span id="page-127-0"></span>**8.3.73 EthSwt\_GetStreamHandleIdxStatistics**

*Service Name* EthSwt\_GetStreamHandleIdxStatistics (draft)

<span id="page-127-4"></span>)

*Syntax* void EthSwt\_GetStreamHandleIdxStatistics ( uint8 SwitchIdx

*Description* Requests the bucket counter values from the switch **Tags:** atp.Status=draft

<span id="page-127-1"></span>**8.3.74 EthSwt\_SetStreamHandleIdxConfiguration**

*Service Name* EthSwt\_SetStreamHandleIdxConfiguration (draft)

StreamHandleIdxActivity

**Tags:** atp.Status=draft

)

<span id="page-127-7"></span>Status

the switch.

*Syntax* void EthSwt\_SetStreamHandleIdxConfiguration ( uint8 SwitchIdx, uint8 StreamHandleIdx,

**dleIdxStatistics** d

*Service ID [hex]* 0x5e

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthSwt.h

c*[\(FO\\_RS\\_Fw\\_00011\)](#page-18-9)*

**dleIdxConfiguration** d

*Service ID [hex]* 0x5f

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthSwt.h

c*[\(FO\\_RS\\_Fw\\_00011\)](#page-18-9)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-127-3"></span>**[SWS\_EthSwt\_91042]**{DRAFT} **Definition of API function EthSwt\_GetStreamHan-**

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

<span id="page-127-2"></span>**[SWS\_EthSwt\_91041]**{DRAFT} **Definition of API function EthSwt\_SetStreamHan-**

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver StreamHandleIdx Pointer to the StreamHandleIdx for which the status shall be set

inactive) to be set

*Description* This function is called by the EthIf module to control the activity status of a StreamHandleIdx in

128 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-127-6"></span><span id="page-127-5"></span>Activity status of the StreamHandleIdx (True = active, False =

boolean StreamHandleIdxActivityStatus

<span id="page-128-0"></span>**8.4 Callback notifications**

**rationResultCallback>** d

*Service ID [hex]* 0x1b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* EthSwtExternals.h

<span id="page-128-2"></span>**8.5 Scheduled functions**

<span id="page-128-3"></span>**8.5.1 EthSwt\_MainFunction**

*Service ID [hex]* 0x1c

c*[\(SRS\\_BSW\\_00433\)](#page-19-9)*

*[BSW\\_00433\)](#page-19-9)*

<span id="page-128-8"></span>*Service Name* EthSwt\_MainFunction

*Available via* EthSwt\_SchM.h

*Syntax* void EthSwt\_MainFunction ( void )

*Description* Service to support asynchronous behavior of API calls

c*[\(SRS\\_Eth\\_00122,](#page-20-1) [SRS\\_Eth\\_00087\)](#page-19-2)*

<span id="page-128-1"></span>**8.4.1 EthSwtPersistentConfigurationResultCallback**

*Service Name* <EthSwtPersistentConfigurationResultCallback>

<span id="page-128-9"></span>)

*Syntax* void <EthSwtPersistentConfigurationResultCallback> ( NvM\_RequestResultType JobResult

<span id="page-128-6"></span>**[SWS\_EthSwt\_00193] Definition of callback function <EthSwtPersistentConfigu-**

*Parameters (in)* JobResult Covers the job result of the previous processed single block job.

<span id="page-128-7"></span>**[SWS\_EthSwt\_00194]** dThe callback function <EthSwtPersistentConfigurationResult-Callback> shall be called by the [EthSwt\\_NvmSingleBlockCallback](#page-93-7) to inform the caller of [EthSwt\\_StoreConfiguration](#page-90-5) or [EthSwt\\_ResetConfiguration](#page-91-5) about

<span id="page-128-4"></span>**[SWS\_EthSwt\_00114] Definition of scheduled function EthSwt\_MainFunction** d

<span id="page-128-5"></span>**[SWS\_EthSwt\_00115]** dThe [EthSwt\\_MainFunction](#page-128-8) support asynchronous behavior of API calls. This function is directly called by Basic Software Scheduler.c*[\(SRS\\_-](#page-19-9)*

129 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Description* Job end notification of EthSwt\_StoreConfiguration or EthSwt\_ResetConfiguration

the state of the past calls.c*[\(SRS\\_Eth\\_00122,](#page-20-1) [SRS\\_Eth\\_00087\)](#page-19-2)*

<span id="page-129-0"></span>**8.5.2 EthSwt\_BackgroundTask**

*Service ID [hex]* 0x46

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthSwt.h

<span id="page-129-1"></span>**8.6 Expected interfaces**

<span id="page-129-2"></span>**8.6.1 Mandatory Interfaces**

No mandatory Interfaces defined.

<span id="page-129-3"></span>**8.6.2 Optional Interfaces**

tionality of the module.

tionality of the module.

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthSwt\_BackgroundTask

*Syntax* void EthSwt\_BackgroundTask ( void )

<span id="page-129-5"></span>**[SWS\_EthSwt\_91104] Definition of API function EthSwt\_BackgroundTask** d

*Description* The background task should be scheduled as often as possible when no other task runs. It may

This chapter defines all external interfaces which are required to fulfill the core func-

This chapter defines all external interfaces which are required to fulfill an optional func-

130 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

In this chapter all external interfaces required from other modules are listed.

<span id="page-129-4"></span>be used for switch and port initialization in case the EthSwt\_Init function needs too much time.

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

successfully set the StreamHandleIdx activity status

successfully retrieved the bucket counter values

parameters used by the indexed transceiver

from an IB SPI Handler/Driver Channel specified by

for the EB SPI Handler/Driver Channel specified.

Handler/Driver Channel specified by parameter.

for SPI busses handled asynchronously.

function offered by the receiver

EthIf\_Cbk.h The function is called by the EthSwtDrv once it has

**Tags:** atp.Status=draft

in the switch.

from the switch. **Tags:** atp.Status=draft

information.

transmission.

parameter.

corresponding RAM block.

corresponding NV block.

<span id="page-130-0"></span>**[SWS\_EthSwt\_00098] Definition of optional interfaces in module EthSwt** d

Det\_ReportError Det.h Service to report development errors.

Eth\_WriteMii Eth.h Configures a transceiver register or triggers a

EthIf\_StreamHandleIdxStatistics (draft) EthIf\_Cbk.h The function is called by the EthSwtDrv once it has

EthTrcv\_GetBaudRate EthTrcv.h Obtains the baud rate of the indexed transceiver EthTrcv\_GetDuplexMode EthTrcv.h Obtains the duplex mode of the indexed transceiver EthTrcv\_GetLinkState EthTrcv.h Obtains the link state of the indexed transceiver EthTrcv\_GetTransceiverMode EthTrcv.h Obtains the state of the indexed transceiver EthTrcv\_SetTransceiverMode EthTrcv.h Enables / disables the indexed transceiver EthTrcv\_StartAutoNegotiation EthTrcv.h Restarts the negotiation of the transmission

NvM\_GetErrorStatus NvM.h Service to read the block dependent error/status

NvM\_ReadBlock NvM.h Service to copy the data of the NV block to its

NvM\_WriteBlock NvM.h Service to copy the data of the RAM block to its

Spi\_Cancel Spi.h Service cancels the specified on-going sequence

Spi\_ReadIB Spi.h Service for reading synchronously one or more data

Spi\_SetAsyncMode Spi.h Service to set the asynchronous mechanism mode

Spi\_SetupEB Spi.h Service to setup the buffers and the length of data

Spi\_WriteIB Spi.h Service for writing one or more data to an IB SPI

c*[\(SRS\\_Eth\\_00122,](#page-20-1) [SRS\\_Eth\\_00118,](#page-20-3) [SRS\\_Eth\\_00119,](#page-20-4) [SRS\\_Eth\\_00120,](#page-20-5) [SRS\\_Eth\\_-](#page-19-2)*

<span id="page-130-1"></span>**[SWS\_EthSwt\_00192]** dThe NvM APIs will only be used if the respective block is not

131 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Spi\_SyncTransmit Spi.h Service to transmit data on the SPI bus

configured for NvM\_ReadAll and NvM\_WriteAll.c*[\(SRS\\_Eth\\_00122\)](#page-20-1)*

*[00087,](#page-19-2) [SRS\\_Eth\\_00125,](#page-21-3) [SRS\\_BSW\\_00375\)](#page-19-10)*

Spi\_AsyncTransmit Spi.h Service to transmit data on the SPI bus.

Eth\_ReadMii Eth.h Reads a transceiver register

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

*API Function Header File Description*

EthIf\_StreamHandleIdxConfiguration

(draft)

<span id="page-131-0"></span>**8.6.3 Configurable interfaces**

<span id="page-131-1"></span>**8.6.3.1 <EthSwtLinkDownCallout>**

*Service Name* <EthSwtLinkDownCallout>

)

*Service ID [hex]* 0x19

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EthSwt\_Externals.h

*[Eth\\_00119,](#page-20-4) [SRS\\_Eth\\_00087\)](#page-19-2)*

*Service ID [hex]* 0x1a

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-131-2"></span>**8.6.3.2 <EthSwtLinkUpCallout>**

*Service Name* <EthSwtLinkUpCallout>

*Syntax* void <EthSwtLinkUpCallout> (

)

<span id="page-131-7"></span>uint8 SwitchIdx, uint8 PortIdx

c*[\(SRS\\_Eth\\_00119,](#page-20-4) [SRS\\_Eth\\_00087\)](#page-19-2)*

*Syntax* void <EthSwtLinkDownCallout> (

<span id="page-131-6"></span>uint8 SwitchIdx, uint8 PortIdx

*Description* Is called, if a link which is configured goes down.

d

In this chapter all interfaces are listed where the target function could be configured.

<span id="page-131-3"></span>**[SWS\_EthSwt\_00117] Definition of callback function <EthSwtLinkDownCallout>**

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

<span id="page-131-4"></span>**[SWS\_EthSwt\_00118]** dThe function [<EthSwtLinkDownCallout>](#page-131-6) shall be called if a link, which is configured, goes down (link loss). The function provides the Switch index and the Port index, such that the port which went down can be identified.c*[\(SRS\\_-](#page-20-4)*

<span id="page-131-5"></span>**[SWS\_EthSwt\_00203] Definition of callback function <EthSwtLinkUpCallout>** d

5

132 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

The names of these kind of interfaces are not fixed because they are configurable.

4 *Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

<span id="page-132-2"></span>**[SWS\_EthSwt\_00204]** dThe function [<EthSwtLinkUpCallout>](#page-131-7) shall be called if a link, which is configured, goes up. The function provides the Switch index and the Port index, such that the port which went up can be identified.c*[\(SRS\\_Eth\\_00119,](#page-20-4) [SRS\\_-](#page-19-2)*

**Note:** If the hardware cannot signal a link up with an interrupt, the status of the link

<span id="page-132-3"></span>**[SWS\_EthSwt\_91032] Definition of callback function <GetCfgDataRawDone>** d

*Parameters (in)* SwitchIdx Index of the Ethernet switch where the Configuration is read.

*Description* The call of the function EthSwt\_GetCfgDataRaw() triggers a asynchrony read of a certain

133 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<GetCfgDataRawDone> shall be called]

No direct access is necessary from the application layer.

memory section of the Ethernet switch driver. If the read is done, the configured callout function

has to be determined in polling mode by checking the state of the link.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*[Eth\\_00087\)](#page-19-2)*

*Available via* EthSwt\_Externals.h

<span id="page-132-0"></span>**8.6.3.3 <GetCfgDataRawDone>**

*Service ID [hex]* 0x43

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* EthSwt\_Externals.h

<span id="page-132-1"></span>**8.7 Service Interfaces**

*Service Name* <GetCfgDataRawDone>

*Syntax* void <GetCfgDataRawDone> (

)

uint8 SwitchIdx

c*[\(SRS\\_Eth\\_00119,](#page-20-4) [SRS\\_Eth\\_00087\)](#page-19-2)*

*Description* Is called, if a link which is configured goes up

EthSwt\_GetPortMacAddr(Std\_ReturnType, uint8, const uint8\*,

EthTrcv\_SetTransceiverMode or EthTrcv\_GetTransceiverMode

> EthTrcv\_GetDuplexMode, EthTrdv\_GetLinkState, EthTrcv\_GetBaudRate, EthTrcv\_StartAutoNegotiation

<span id="page-133-0"></span>**9 Sequence diagrams**

-

 

- 

-

-

 

 -

 

 - 

 -

- 

 

 

 

 

 -

 " ""

the EthTrcv for API calls to the EthIf:

 -

 

the EthTrcv for API calls which are initiated by the EthIf:

EthSwt\_GetDuplexMode, EthSwt\_GetLinkState, EthSwt\_GetBaudRate,

EthSwt\_StartSwitchPortAutoNegotiation

«module» EthIf

 

 

 

 

«module» EthIf

 

  !

the TCP/IP-module and the Ethernet Switch Driver:

EthIf\_GetPhysAddr(uint8, uint8\*\*)

DHCP-Server in TCPIP Module

The following sequence diagram shows the interaction between the DHCP-Server in

**Figure 9.1**

The following sequence diagram shows the interaction between the EthIf, EthSwt and

**Figure 9.2**

The following sequence diagram shows the interaction between the EthIf, EthSwt, and

**Figure 9.3**

134 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

«module» EthSwt

EthSwt\_SetSwitchPortMode or EthSwt\_GetSwitchPortMode

«module» EthSwt

«module» EthIf

uint8\*\*)

AUTOSAR CP R23-11

«module» EthSwt

«module» EthTrcv

«module» EthTrcv

-

 

«Module» :Eth

EthSwt\_EthTxAdaptBufferLength(uint16\*\*)

<span id="page-134-0"></span>**9.1 Switch Management support**

opt EthSt Tx Switch management info activation [EthSwtSwitchManagementSupport == ON]

> opt EthSwt Tx Switch management info processing [EthSwtSwitchManagementSupport == ON]

opt EthSwt Tx Switch management info processing [EthSwtSwitchManagementSupport == ON]

> opt EthSwt Tx Switch management info processing [EthSwtSwitchManagementSupport == ON]

> > EthSwt\_MainFunction()

TxMgmtObject.Ownership ==

Update Tx Managenment Info

[(TxMgmtObject.Ownership ==

(Management Info Available)]:

TxMgmtObject.Ownership =

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_<UPPER\_LAYER>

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

135 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

opt EthSwt Tx Switch management info preparation [EthSwtSwitchManagementSupport == ON]

«Module» :EthIf

Eth Rx frame()

«Module» :Eth

«Module» :EthIf

> -

opt EthSwt Rx Switch management info processing [EthSwtSwitchManagementSupport == ON]

EthIf\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*, const Eth\_DataType\*, uint16, TimeTupleType\*, Eth\_BufIdxType)

> EthSwt\_GetRxMgmtObject (Std\_ReturnType, uint8, Eth\_DataType\*, EthSwt\_MgmtObjectType\*\*\*)

«Module» :EthSwt

opt EthSwt Rx Switch management info processing [EthSwtSwitchManagementSupport == ON]

> opt EthSwt Rx Switch management info processing [EthSwtSwitchManagementSupport == ON]

> > EthSwt\_EthRxFinishedIndication (Std\_ReturnType, uint8, Eth\_BufIdxType)

RxMgmtObject.Ownership ==

EthSwt\_EthRxProcessFrame(Std\_ReturnType, uint8, Eth\_BufIdxType, uint8\*\*\*, uint16\*\*, boolean\*\*)

IsMgmtFrameOnly = TRUE / FALSE [IsMgmtFrameOnly == FALSE]:

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_ETHSWT

opt EthSwt Rx Switch management info processing [EthIfSwitchManagementSupport == ON]

**Figure 9.5: Management support for reception**

136 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Update Rx Managenment Info

[(RxMgmtObject.Ownership ==

(Management Info Available)]:

EthSwt\_MainFunction()

RxMgmtObject.Ownership =

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_<UPPER\_LAYER>

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_ETHSWT) &&

AUTOSAR CP R23-11

EthRxFrame

<span id="page-136-0"></span>**10 Configuration specification**

<span id="page-136-1"></span>**10.1 Containers and configuration parameters**

of the parameters describe [chapter](#page-22-0) [7](#page-22-0) and [chapter](#page-67-0) [8.](#page-67-0)

**SWS Item [ECUC\_EthSwt\_00046]**

**Container Name Multiplicity Scope / Dependency**

<span id="page-136-3"></span>**Module Name** EthSwt

**Post-Build Variant Support** true

EthSwt.

<span id="page-136-2"></span>**10.1.1 EthSwt**

**Included Containers**

[section](#page-233-0) [10.2](#page-233-0) specifies the structure (containers) and the parameters of the module

The following chapters summarize all configuration parameters. The detailed meanings

**[SWS\_EthSwt\_00414]** dThe Ethernet Switch Driver module shall reject configurations

with partition mappings which are not supported by the implementation.c*()*

**Description** Configuration of the EthSwt (Ethernet Switch Driver) module.

[EthSwtConfig](#page-157-3) 1..\* Configuration of one Ethernet Switch.

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[EthSwtGeneral](#page-138-4) 1 General configuration of Ethernet Switch Driver module.

137 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

EthSwtDropDoubleTagged: EcucBooleanParamDef defaultValue = false

EthCtrlConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPSCM: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtArlTableEntryTimeout: EcucFloatParamDef

EthSwtClockSynchronizationSupport: EcucBooleanParamDef defaultValue = false

+parameter

+destination

+subContainer

+parameter

+subContainer

+parameter

min = 1 max = 65535 defaultValue = 300 lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+destination

+destination

EthSwt: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtIdx: EcucIntegerParamDef

EthSwtManagementEthCtrlRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference +destination

EthSwtStreamIdentificationTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtAtsGroupInstanceTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+reference

+subContainer

+subContainer

+subContainer

+reference

+reference

+reference

+subContainer

+parameter

EthSwtSpi: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtMacForwardingTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtManagementPortRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtNvm: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtConfigEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> ETHSWT\_E\_ACCESS: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

> ETHSWT\_E\_SYNCPORT2PHY: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

**Figure 10.1: [EthSwt](#page-136-3)**

138 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

min = 0 max = 255 withAuto = true symbolicNameValue = true

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

EthSwtDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

<span id="page-138-0"></span>**10.1.2 EthSwtGeneral**

**Configuration Parameters**

**SWS Item [ECUC\_EthSwt\_00003]**

**SWS Item [ECUC\_EthSwt\_00136] Parameter Name** EthSwtCheckWakeupApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00133]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00002] Parameter Name** EthSwtDevErrorDetect **Parent Container** [EthSwtGeneral](#page-138-4)

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtDeletePortMirrorConfigurationApi

**Description** General configuration of Ethernet Switch Driver module.

**Description** Enables / Disables EthSwt\_CheckWakeup API.

<span id="page-138-4"></span><span id="page-138-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

<span id="page-138-3"></span>**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-138-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

139 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**Description** Enables / Disables EthSwt\_DeletePortMirrorConfiguration API

**Container Name** EthSwtGeneral **Parent Container** [EthSwt](#page-136-3)

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00135]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00055] Parameter Name** EthSwtEnableVlanApi **Parent Container** [EthSwtGeneral](#page-138-4)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00052] Parameter Name** EthSwtGetArlTableApi **Parent Container** [EthSwtGeneral](#page-138-4)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00121] Parameter Name** EthSwtGetBaudRateApi

**Type** EcucBooleanParamDef

**Description** Enables / Disables EthSwt\_EnableVLAN API.

**Description** Enables / Disables EthSwt\_GetArlTable API.

**Description** Enables / Disables EthSwt\_GetBaudRate API

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** –

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**Parameter Name** EthSwtEnableCableDiagnosticApi

**Description** Enable/disable the APIs for cable diagnostic: EthSwt\_RunPortCableDiagnostic, Eth Swt\_GetPortCableDiagnosticsResult

**Link time** –

<span id="page-139-2"></span>**Post-build time** –

**Link time** –

<span id="page-139-1"></span>**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-139-0"></span>5

140 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4

**Link time** –

**Post-build time** –

**Description** Defines the function name for <GetCfgDataRawDone>

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: The function GetCfgDataRawDone shall only be configured if parameter

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

141 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

EthSwtGetCfgRaw is set to TRUE.

**Description** Disable /Enable support of reading raw data from switch memory

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00123] Parameter Name** EthSwtGetCfgRaw **Parent Container** [EthSwtGeneral](#page-138-4)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00053] Parameter Name** EthSwtGetCounterValuesApi

**Type** EcucBooleanParamDef

**Description** Enables / Disables EthSwt\_GetCounterValues API

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00124] Parameter Name** EthSwtGetCfgDataRawDone

**Type** EcucFunctionNameDef

**Value Configuration Class**

<span id="page-141-1"></span>4

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-141-0"></span>**Post-build time** –

**Link time** –

<span id="page-141-2"></span>**Post-build time** –

**Link time** –

**Post-build time** –

142 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00122] Parameter Name** EthSwtGetDuplexModeApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00120] Parameter Name** EthSwtGetLinkStateApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00061]**

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtGetMacLearningModeApi

**Description** Enables / Disables EthSwt\_GetMacLearningMode API.

**Description** Enables / Disables EthSwt\_GetDuplexMode API

**Description** Enables / Disables EthSwt\_GetLinkState API

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**SWS Item [ECUC\_EthSwt\_00131]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00092]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00083] Parameter Name** EthSwtGetPortIdentifierApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00051] Parameter Name** EthSwtGetPortMacAddrApi

**Type** EcucBooleanParamDef

**Description** Enables / Disables EthSwt\_GetPortIdentifier API

**Description** Enables / Disables EthSwt\_GetPortMacAddr API.

**Parameter Name** EthSwtGetPortCableDiagnosticsResultApi

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**Parameter Name** EthSwtGetMaxFIFOBufferFillLevelApi

**Description** Enables / Disables EthSwt\_GetMaxFIFOBufferFillLevel API.

<span id="page-142-3"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

<span id="page-142-2"></span>**Post-build time** –

**Link time** –

<span id="page-142-1"></span>**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-142-0"></span>5

143 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Description** Enables / Disables EthSwt\_GetPortCableDiagnosticsResult API

<span id="page-143-3"></span>4

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-143-1"></span>**Post-build time** –

**Link time** –

<span id="page-143-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-143-2"></span>5

144 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Value Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00087] Parameter Name** EthSwtGetPortMirrorStateApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00082] Parameter Name** EthSwtGetPortSignalQualityApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00065] Parameter Name** EthSwtGetRxStatsApi **Parent Container** [EthSwtGeneral](#page-138-4)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00084] Parameter Name** EthSwtGetSwitchIdentifierApi

**Description** Enables / Disables EthSwt\_GetRxStats API.

**Description** Enables / Disables EthSwt\_GetPortMirrorState API

**Description** Enables / Disables EthSwt\_GetPortSignalQuality API

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

<span id="page-144-0"></span>**Post-build time** –

**Link time** –

<span id="page-144-1"></span>**Post-build time** –

**Link time** –

<span id="page-144-2"></span>**Post-build time** –

**Link time** –

**Post-build time** –

5

145 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Description** Enables / Disables EthSwt\_GetSwitchPortWakeupReason API.

**Description** Enables / Disables EthSwt\_GetSwitchIdentifier API

**Description** Enables / Disables EthSwt\_GetSwitchPortMode API

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Value Configuration Class**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00118] Parameter Name** EthSwtGetSwitchPortModeApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00137]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00066] Parameter Name** EthSwtGetSwitchRegApi

**Type** EcucBooleanParamDef

**Description** Enables / Disables EthSwt\_GetSwitchReg API.

**Parameter Name** EthSwtGetSwitchPortWakeupReasonApi

<span id="page-145-3"></span>4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

<span id="page-145-2"></span>**Post-build time** –

**Link time** –

<span id="page-145-1"></span>**Post-build time** –

**Description** Enables/Disables the Global Time APIs used amongst others by Global Time Synchronization over Ethernet.

**Link time** –

**Post-build time** –

**Description** Specifies the InstanceId of this module instance. If only one instance is present it shall

5

146 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Parameter Name** EthSwtIndex **Parent Container** [EthSwtGeneral](#page-138-4)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00100]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00099] Parameter Name** EthSwtGetTxStatsApi **Parent Container** [EthSwtGeneral](#page-138-4)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00107] Parameter Name** EthSwtGlobalTimeSupportApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00033]**

<span id="page-145-0"></span>have the Id 0.

**Description** Enables/Disables Eth\_GetTxStats API.

**Parameter Name** EthSwtGetTxErrorCounterValuesApi

**Description** Enables/Disables Eth\_GetTxErrorCounterValues API.

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

147 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Link time** –

**Post-build time** –

**Description** Defines the function name for the <EthSwtLinkDownCallout> callout.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Defines the function name for the <EthSwtLinkUpCallout> callout.

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00116] Parameter Name** EthSwtLinkUpCallout **Parent Container** [EthSwtGeneral](#page-138-4)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00115] Parameter Name** EthSwtLinkDownCallout

**Type** EcucFunctionNameDef

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_EthSwt\_00102] Parameter Name** EthSwtLowPowerModeSupport

**Type** EcucBooleanParamDef

**Description** Disable / Enable support of low power mode.

<span id="page-147-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** The cycle time of the periodic main function of EthSwt. Defined in seconds .

**Link time** –

**Post-build time** –

**Description** Enables/Disables the Switch management APIs to support a Switch-port specific

**Link time** –

**Post-build time** –

148 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-147-0"></span>communication attribute access.

**Parent Container** [EthSwtGeneral](#page-138-4)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Type** EcucFloatParamDef

**SWS Item [ECUC\_EthSwt\_00108] Parameter Name** EthSwtManagementSupportApi

**Type** EcucBooleanParamDef

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**SWS Item [ECUC\_EthSwt\_00071] Parameter Name** EthSwtMainFunctionPeriod

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00062]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00063]**

**Type** EcucFunctionNameDef

**Parameter Name** EthSwtPersistentConfigurationResultCallback

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Type** EcucStringParamDef

**Multiplicity** 0..\*

**Default value** – **Length** 1-32 **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_EthSwt\_00064] Parameter Name** EthSwtPublicCddHeaderFile

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parameter Name** EthSwtPersistentConfigurationResult

**Description** Enables / Disables the callback API <User>\_PersistentConfigurationResult.

**Link time** –

<span id="page-148-0"></span>**Post-build time** –

**Description** Defines the function name for <EthSwtPersistentConfigurationResultCallback>.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Defines header files for callback functions which shall be included in case of CDDs.

**Link time** –

**Post-build time** –

**Link time** –

5

149 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Value Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-149-3"></span>4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-build time** –

**Link time** –

<span id="page-149-0"></span>**Post-build time** –

**Link time** –

<span id="page-149-1"></span>**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-149-2"></span>5

150 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00086]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00069] Parameter Name** EthSwtReadTrcvRegisterApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00049] Parameter Name** EthSwtResetConfigurationApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00104] Parameter Name** EthSwtSetForwardingModeApi

**Parameter Name** EthSwtReadPortMirrorConfigurationApi

**Description** Enables / Disables EthSwt\_ReadPortMirrorConfiguration API

**Description** Enables / Disables EthSwt\_ReadTrcvRegister API.

**Description** Enables / Disables EthSwt\_ResetConfiguration API.

**Description** Enables /disables EthSwt\_SetForwardingMode API.

4

**Link time** –

<span id="page-150-0"></span>**Post-build time** –

**Link time** –

<span id="page-150-2"></span>**Post-build time** –

**Link time** –

<span id="page-150-1"></span>**Post-build time** –

**Link time** –

**Post-build time** –

151 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Description** Enables / Disables EthSwt\_SetMacLearningMode API.

**Description** Enables / Disables EthSwt\_SetPortLoopbackModeApi API

**Description** Enables / Disables EthSwt\_SetPortMirrorState API

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00060] Parameter Name** EthSwtSetMacLearningModeApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00090]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00088] Parameter Name** EthSwtSetPortMirrorStateApi

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtSetPortLoopbackModeApi

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00089] Parameter Name** EthSwtSetPortTestModeApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00091] Parameter Name** EthSwtSetPortTxModeApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00117] Parameter Name** EthSwtSetSwitchPortModeApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00067] Parameter Name** EthSwtSetSwitchRegApi

**Type** EcucBooleanParamDef

**Description** Enables / Disables EthSwt\_SetPortTestMode API

**Description** Enables / Disables EthSwt\_SetPortTxModeApi API

**Description** Enables / Disables EthSwt\_SetSwitchPortMode API

**Description** Enables / Disables EthSwt\_SetSwitchReg API.

<span id="page-151-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

<span id="page-151-3"></span>**Post-build time** –

**Link time** –

<span id="page-151-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-151-1"></span>5

152 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

<span id="page-152-1"></span>4

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-152-2"></span>**Post-build time** –

**Link time** –

<span id="page-152-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

153 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Description** Enables / Disables EthSwt\_StartSwitchPortAutoNegotiation API

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00119]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00050] Parameter Name** EthSwtStoreConfigurationApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00105] Parameter Name** EthSwtVerifyConfigApi **Parent Container** [EthSwtGeneral](#page-138-4)

**Type** EcucBooleanParamDef

**Description** Enables /disables EthSwt\_VerifyConfig API.

**Description** Enables / Disables EthSwt\_StoreConfiguration API.

**Parameter Name** EthSwtStartSwitchPortAutoNegotiationApi

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**SWS Item [ECUC\_EthSwt\_00031] Parameter Name** EthSwtVersionInfoApi **Parent Container** [EthSwtGeneral](#page-138-4)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00085]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00070] Parameter Name** EthSwtWriteTrcvRegisterApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00129] Parameter Name** EthSwtEcucPartitionRef **Parent Container** [EthSwtGeneral](#page-138-4)

**Type** Reference to EcucPartition

**Parameter Name** EthSwtWritePortMirrorConfigurationApi

**Description** Enables / Disables EthSwt\_WritePortMirrorConfiguration API

**Description** Enables / Disables EthSwt\_WriteTrcvRegister API.

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-138-4)

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

**Description** Enables / Disables version info API.

<span id="page-153-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-153-3"></span>modules API available in this partition. The Ethernet switch driver will operate as an

**Link time** –

<span id="page-153-2"></span>**Post-build time** –

**Link time** –

<span id="page-153-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Maps the Ethernet switch driver to zero or multiple ECUC partitions to make the

independent instance in each of the partitions.

5

154 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

155 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

EthSwtResetConfigurationApi: EcucBooleanParamDef

EthSwtStoreConfigurationApi: EcucBooleanParamDef

EthSwtGetPortMacAddrApi: EcucBooleanParamDef

EthSwtGetCounterValuesApi: EcucBooleanParamDef

> EthSwtEnableVlanApi: EcucBooleanParamDef

+parameter

+parameter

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

+parameter

EthSwtGetMacLearningModeApi: EcucBooleanParamDef

> EthSwtGetRxStatsApi: EcucBooleanParamDef

EthSwtSetSwitchRegApi: EcucBooleanParamDef

EthSwtWriteTrcvRegisterApi: EcucBooleanParamDef

EthSwtPersistentConfigurationResultCallback: EcucFunctionNameDef

EthSwtDeletePortMirrorConfigurationApi: EcucBooleanParamDef

> EthSwtPublicCddHeaderFile: EcucStringParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \* minLength = 1 maxLength = 32

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtGeneral: EcucParamConfContainerDef EthSwtIndex: EcucIntegerParamDef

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

lowerMultiplicity = 0 upperMultiplicity = 1

> EthSwtMainFunctionPeriod: EcucFloatParamDef

EthSwtEcucPartitionRef: EcucReferenceDef

**Figure 10.2: [EthSwtGeneral](#page-138-4) (1/2)**

156 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtLinkUpCallout: EcucFunctionNameDef

min = 0 max = INF

defaultValue = false

defaultValue = false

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

+reference

min = 0 max = 255

EthSwtGetPortIdentifierApi: EcucBooleanParamDef

EthSwtWritePortMirrorConfigurationApi: EcucBooleanParamDef

> EthSwtGetPortMirrorStateApi: EcucBooleanParamDef

EthSwtSetPortTestModeApi: EcucBooleanParamDef

EthSwtSetPortTxModeApi: EcucBooleanParamDef

EcucBooleanParamDef

EthSwtSetForwardingModeApi: EcucBooleanParamDef

EthSwtGlobalTimeSupportApi: EcucBooleanParamDef

EthSwtGetSwitchPortModeApi: EcucBooleanParamDef

> EthSwtGetLinkStateApi: EcucBooleanParamDef

EthSwtGetDuplexModeApi: EcucBooleanParamDef

EthSwtGetCfgDataRawDone: EcucFunctionNameDef

EcucPartition: EcucParamConfContainerDef

(from EcucPartition)

EthSwtCheckWakeupApi: EcucBooleanParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \*

defaultValue = false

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

+destination

+parameter

+parameter

+parameter

+parameter

EthSwtGetTxStatsApi: EcucBooleanParamDef defaultValue = false

EthSwtGetPortSignalQualityApi: EcucBooleanParamDef

EthSwtGeneral: EcucParamConfContainerDef

> EthSwtGetSwitchIdentifierApi: EcucBooleanParamDef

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

EthSwtGetSwitchPortWakeupReasonApi: EcucBooleanParamDef

**Figure 10.3: [EthSwtGeneral](#page-138-4) (2/2)**

157 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

+reference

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

+parameter

+parameter

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

defaultValue = false

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false

<span id="page-157-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-157-1"></span>from the ARL table of the Ethernet switch. If the parameter is not configured, entries

**Description** If present, this parameter specifies the timeout in seconds for removing unused entries

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-157-2"></span>another Ethernet switch to which it is connected via uplink port.

**Link time** X VARIANT-LINK-TIME

If this parameter is set to TRUE the clock synchronization between connected Ethernet switches is activated and the clocks of the Ethernet switches are synchronized. If this parameter is set to FALSE the clock synchronization between connected Ethernet

This parameter shall only be set to TRUE if the Ethernet switch hardware supports

are not removed automatically.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This parameter defines, if a Ethernet switch shall enable clock synchronization with

switches is deactivated.

clock synchronization.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

158 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-157-0"></span>**10.1.3 EthSwtConfig**

**SWS Item [ECUC\_EthSwt\_00001]**

**SWS Item [ECUC\_EthSwt\_00127] Parameter Name** EthSwtArlTableEntryTimeout

**Parent Container** [EthSwtConfig](#page-157-3)

**Type** EcucFloatParamDef

**Range** [1 .. 65535] **Default value** 300 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtConfig](#page-157-3)

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** true

**SWS Item [ECUC\_EthSwt\_00128]**

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtClockSynchronizationSupport

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Configuration of one Ethernet Switch.

**Container Name** EthSwtConfig **Parent Container** [EthSwt](#page-136-3)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

<span id="page-158-0"></span>4

**Description** This parameter defines if a switch shall drop double tagged (Q in Q) frames.

**Scope / Dependency** scope: local

**Parent Container** [EthSwtConfig](#page-157-3)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthSwtIdx **Parent Container** [EthSwtConfig](#page-157-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtConfig](#page-157-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**SWS Item [ECUC\_EthSwt\_00130] Parameter Name** EthSwtConfigEcucPartitionRef

**Type** Reference to EcucPartition

**SWS Item [ECUC\_EthSwt\_00073] Parameter Name** EthSwtDropDoubleTagged

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00004]**

**Description** Specifies the instance ID of the configured Ethernet Switch.

<span id="page-158-1"></span>withAuto = true

switch driver is mapped to.

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Maps the configuration of one single Ethernet switch to zero or one ECUC partitions.

5

159 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

The ECUC partition referenced is a subset of the ECUC partitions where the Ethernet

**Post-build time** X VARIANT-POST-BUILD

If this parameter is set to TRUE double tagged frames are dropped at all ports. If this parameter is set to FALSE, then double tagged frames are forwarded. If double

This parameter shall only be set to TRUE when Switch-HW supports the filtering of

tagging is used as a feature, this parameter must be set to FALSE.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

double tagged frames as filtering by SW is NOT possible!

**Pre-compile time** X All Variants

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to the Ethernet controller connected to the management port where the management frames will be transmitted/received.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

160 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Description** Reference to the port where the management CPU is connected to.

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtConfig](#page-157-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtConfig](#page-157-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00111] Parameter Name** EthSwtManagementPortRef

**Type** Reference to [EthSwtPort](#page-181-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00110] Parameter Name** EthSwtManagementEthCtrlRef

**Type** Symbolic name reference to EthCtrlConfig

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

module requires non volatile memory in the Ecu to store switch

<span id="page-160-1"></span>referenced ports to the virtual network, i.e. frames with this VID can be received and transmitted via the referenced ports.

can be extended by vendor-specific error references.

**Included Containers**

**Container Name Multiplicity Scope / Dependency**

[EthSwtAtsGroupInstanceTable](#page-160-1) 0..1 Collection of AtsGroupInstanceEntrys.

[EthSwtMacForwardingTable](#page-162-1) 0..\* Represents a MAC forwarding table.

[EthSwtPSCM](#page-165-3) 0..1 Per stream classification and metering.

[EthSwtPort](#page-181-1) 1..\* Configuration of one Ethernet Switch Port.

[EthSwtStreamIdentificationTable](#page-212-1) 0..1 Configuration of a stream identification table.

<span id="page-160-0"></span>**10.1.4 EthSwtAtsGroupInstanceTable**

**Parent Container** [EthSwtConfig](#page-157-3)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_EthSwt\_00229] Container Name** EthSwtAtsGroupInstanceTable

**Description** Collection of AtsGroupInstanceEntrys.

**Container Name Multiplicity Scope / Dependency** [EthSwtAtsGroupInstanceEntry](#page-161-3) 0..\* AtsGroupInstanceEntry.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

[EthSwtDemEventParameterRefs](#page-161-4) 0..1 Container for the references to DemEventParameter elements

[EthSwtNvm](#page-163-1) 0..1 Configuration of one Ethernet Switch Nvm usage in case the

[EthSwtSpi](#page-210-2) 0..1 Configuration of one Ethernet Switch SPI access (if SPI is used).

[EthSwtVlanMembership](#page-231-2) 0..4095 Determines the membership of this Ethernet switch and the

configuration.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

161 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-161-0"></span>**10.1.5 EthSwtAtsGroupInstanceEntry**

**SWS Item [ECUC\_EthSwt\_00230] Container Name** EthSwtAtsGroupInstanceEntry **Parent Container** [EthSwtAtsGroupInstanceTable](#page-160-1) **Description** AtsGroupInstanceEntry.

**SWS Item [ECUC\_EthSwt\_00195]**

**Type** EcucFloatParamDef

**Parent Container** [EthSwtAtsGroupInstanceEntry](#page-161-3)

**Parameter Name** EthSwtAtsGroupMaximumResidenceTime

<span id="page-161-2"></span>bridge in seconds. **Tags:** atp.Status=draft

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-161-1"></span>**10.1.6 EthSwtDemEventParameterRefs**

**SWS Item [ECUC\_EthSwt\_00016]**

**Parent Container** [EthSwtConfig](#page-157-3)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name** EthSwtDemEventParameterRefs

**Multiplicity Configuration Class**

**Configuration Parameters**

<span id="page-161-3"></span>**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-161-4"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

**Description** The parameter defines the maximum duration limit for which frames can reside in a

**Description** Container for the references to DemEventParameter elements which shall be invoked

**Pre-compile time** X All Variants

vendor-specific error references.

**Link time** –

**Post-build time** –

162 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**SWS Item [ECUC\_EthSwt\_00006] Parameter Name** ETHSWT\_E\_ACCESS

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-162-0"></span>**10.1.7 EthSwtMacForwardingTable**

**Parent Container** [EthSwtConfig](#page-157-3)

**Post-Build Variant Multiplicity** true

**SWS Item [ECUC\_EthSwt\_00205] Container Name** EthSwtMacForwardingTable

**Description** Represents a MAC forwarding table.

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-162-1"></span>5

163 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_EthSwt\_00125] Parameter Name** ETHSWT\_E\_SYNCPORT2PHY **Parent Container** [EthSwtDemEventParameterRefs](#page-161-4)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [EthSwtDemEventParameterRefs](#page-161-4)

**Type** Symbolic name reference to DemEventParameter

occurred.

**Type** Symbolic name reference to DemEventParameter

**Description** Reference to the DemEventParameter which shall be issued when the error "Ethernet

**Description** Reference to the DemEventParameter which shall be issued when the error "Ethernet

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

switch port and the referenced Ethernet transceiver are in contradicting modes" has

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Switch Access Failure" has occurred.

4

**Description** Specifies a 48-bit physical addresses (MAC addresses) network byte order, which can

further addresses can be learned during runtime.

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Length** 17-17

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 0..255

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_EthSwt\_00043]**

**Container Name** EthSwtNvm **Parent Container** [EthSwtConfig](#page-157-3)

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

<span id="page-163-0"></span>**10.1.8 EthSwtNvm**

**SWS Item [ECUC\_EthSwt\_00207]**

**Type** Reference to [EthSwtPort](#page-181-1)

**Parameter Name** EthSwtMacForwardingTablePortRef **Parent Container** [EthSwtMacForwardingTable](#page-162-1)

**Description** References the ports the MAC shall be assigned to.

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00206] Parameter Name** EthSwtPredefinedMacAddress **Parent Container** [EthSwtMacForwardingTable](#page-162-1)

**Type** EcucStringParamDef

**Regular Expression** ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

be reached via the referenced port and if available via the referenced VLAN . Note that

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-163-1"></span>5

164 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

4 **Description** Configuration of one Ethernet Switch Nvm usage in case the module requires non

**Link time** –

**Post-build time** –

**Description** Reference to the Nvm block description in the Nvm module configuration to store e.g.

**Link time** –

**Post-build time** –

**Description** Reference to the Nvm block description in the Nvm module configuration to store e.g.

**Link time** –

**Post-build time** –

EthSwtTableNvmBlockDescriptorRef: EcucReferenceDef requiresSymbolicNameValue = true

**Figure 10.4: [EthSwtNvm](#page-163-1)**

165 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

EthSwtConfigurationNvmBlockDescriptorRef: EcucReferenceDef requiresSymbolicNameValue = true

**Pre-compile time** X All Variants

the learned ARL table

**Type** Symbolic name reference to NvMBlockDescriptor

+reference

+reference

**Pre-compile time** X All Variants

the port mirror configurations

**Post-Build Variant Multiplicity** true

**SWS Item [ECUC\_EthSwt\_00134]**

**Parent Container** [EthSwtNvm](#page-163-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtNvm](#page-163-1)

**Scope / Dependency** scope: ECU

EthSwtNvm: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_EthSwt\_00044]**

**Parameter Name** EthSwtTableNvmBlockDescriptorRef

**Parameter Name** EthSwtConfigurationNvmBlockDescriptorRef

**Type** Symbolic name reference to NvMBlockDescriptor

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

volatile memory in the Ecu to store switch configuration.

**Pre-compile time** X All Variants

AUTOSAR CP R23-11

NvMNvramBlockIdentifier: EcucIntegerParamDef symbolicNameValue = true

NvMBlockDescriptor: EcucParamConfContainerDef upperMultiplicity = 65536 lowerMultiplicity = 1

min = 2 max = 65535

+parameter

+destination

+destination

EthSwtAtsInstanceEntry: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-165-0"></span>**10.1.9 EthSwtPSCM**

**SWS Item [ECUC\_EthSwt\_00218]**

**Description** Per stream classification and metering.

**Container Name Multiplicity Scope / Dependency** [EthSwtAtsInstanceTable](#page-165-2) 0..1 EthSwtAtsInstanceTable

+subContainer

<span id="page-165-3"></span>**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

[EthSwtPSFP](#page-168-1) 0..1 Configuration of Per-stream Filtering and Policing (PSFP).

EthSwtPSFP: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtAtsInstanceTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer +subContainer

**Figure 10.5: [EthSwtPSCM](#page-165-3)**

**Container Name** EthSwtPSCM **Parent Container** [EthSwtConfig](#page-157-3)

**Post-Build Variant Multiplicity** true

EthSwtPSCM: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-165-1"></span>**10.1.10 EthSwtAtsInstanceTable**

**Parent Container** [EthSwtPSCM](#page-165-3)

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_EthSwt\_00226] Container Name** EthSwtAtsInstanceTable

**Description** EthSwtAtsInstanceTable

**Tags:** atp.Status=draft

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Link time** –

<span id="page-165-2"></span>5

166 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

+subContainer

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

EthSwtAtsGroupMaximumResidenceTime: EcucFloatParamDef

EthSwtAtsGroupInstanceEntry: EcucParamConfContainerDef

EthSwtPortAtsSchedulerGroupRef: EcucReferenceDef

EthSwtPortATSCommitedBurstSize: EcucIntegerParamDef

EthSwtPortATSCommitedInformationRate: EcucIntegerParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF

4

configuration in the scope of the PSFP.

+parameter

+parameter

+reference

+subContainer

**Tags:** atp.Status=draft

**Post-build time** –

[EthSwtAtsInstanceEntry](#page-166-1) 0..\* Configuration of an Asynchronous Traffic Scheduler

EthSwtAtsInstanceEntry: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtAtsGroupInstanceTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.6: EthSwtPortEgressShaperATS**

**Description** Configuration of an Asynchronous Traffic Scheduler configuration in the scope of the

167 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Container Name Multiplicity Scope / Dependency**

+subContainer

+subContainer

**Configuration Parameters**

EthSwtAtsInstanceTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-166-0"></span>**10.1.11 EthSwtAtsInstanceEntry**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_EthSwt\_00228] Container Name** EthSwtAtsInstanceEntry **Parent Container** [EthSwtAtsInstanceTable](#page-165-2)

<span id="page-166-1"></span>PSFP.

**Tags:** atp.Status=draft

EthSwtPSCM: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

**Included Containers**

**SWS Item [ECUC\_EthSwt\_00197]**

**Parent Container** [EthSwtAtsInstanceEntry](#page-166-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00196]**

**Parent Container** [EthSwtAtsInstanceEntry](#page-166-1)

**Parameter Name** EthSwtPortAtsSchedulerGroupRef

**Type** Reference to [EthSwtAtsGroupInstanceEntry](#page-161-3)

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00198]**

**Parent Container** [EthSwtAtsInstanceEntry](#page-166-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parameter Name** EthSwtPortATSCommitedInformationRate

**Value Configuration Class**

**Parameter Name** EthSwtPortATSCommitedBurstSize

**Description** Maximum token capacity of the token bucket.

<span id="page-167-0"></span>**Tags:** atp.Status=draft

**Description** Defines the rate at which the token bucket is refilled with tokens. **Tags:** atp.Status=draft

**Description** Defines to which ATS scheduler group this ATS scheduler belongs to.

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-167-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

168 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

values, where each value (table entry) could be referenced by a

configurations, where each flowmeter configuration (table entry)

configurations, where each stream filter configuration (table entry) could reference a EthSwtFilterMaxSduSizeEntry, EthSwt

configurations, where each stream gate configuration (table entry) could be referenced by a EthSwtStreamFilterEntry.

could be referenced by a EthSwtStreamFilterEntry.

FlowMeteringEntry and EthSwtStreamGateEntry.

<span id="page-168-0"></span>**10.1.12 EthSwtPSFP**

**SWS Item [ECUC\_EthSwt\_00154]**

**Description** Configuration of Per-stream Filtering and Policing (PSFP). **Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

<span id="page-168-1"></span>**Pre-compile time** X All Variants

EthSwtStreamFilterEntry. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

[EthSwtFilterMaxSduSizeTable](#page-169-1) 0..1 EthSwtFilterMaxSduSizeTable represents a table of sdu size

[EthSwtFlowMeteringTable](#page-171-2) 0..1 EthSwtFlowMeteringTable represents a table of flowmeter

[EthSwtStreamFilterTable](#page-174-1) 0..1 EthSwtStreamFilterTable represents a table of stream filter

[EthSwtStreamGateTable](#page-180-4) 0..1 EthSwtStreamGateTable represents a table of stream gate

169 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Container Name** EthSwtPSFP **Parent Container** [EthSwtPSCM](#page-165-3)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

EthSwtStreamGateEntry: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtStreamFilterEntry: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

EthSwtStreamGateIPV: EcucIntegerParamDef

EthSwtFilterMaxSduSizeEntry: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtFilterMaxSduSize: EcucIntegerParamDef

min = 84 max = 2020

+parameter

min = 0 max = 7 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

EthSwtStreamGateTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer +subContainer

EthSwtStreamFilterTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

<span id="page-169-0"></span>**10.1.13 EthSwtFilterMaxSduSizeTable**

**SWS Item [ECUC\_EthSwt\_00222] Container Name** EthSwtFilterMaxSduSizeTable

**Parent Container** [EthSwtPSFP](#page-168-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

EthSwtFlowMeteringTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.7: [EthSwtPSFP](#page-168-1)**

**Description** EthSwtFilterMaxSduSizeTable represents a table of sdu size values, where each value

170 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Link time** –

**Post-build time** –

**Tags:** atp.Status=draft

<span id="page-169-1"></span>(table entry) could be referenced by a EthSwtStreamFilterEntry.

**Pre-compile time** X All Variants

EthSwtFilterMaxSduSizeTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer +subContainer

EthSwtPSFP: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

EthSwtPSCM: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

(size of an Ethernet packet) which is acceptable to be processed

The value of EthSwtFilterMaxSduSizeEntry consider the size of

• Ethernet frame (Dst MAC,Src MAC, VLAN-tag, TypeField,

• Minimum IPG (inter package gap) (12 byte times).

**Included Containers**

**Container Name Multiplicity Scope / Dependency**

<span id="page-170-0"></span>**10.1.14 EthSwtFilterMaxSduSizeEntry**

**SWS Item [ECUC\_EthSwt\_00224] Container Name** EthSwtFilterMaxSduSizeEntry **Parent Container** [EthSwtFilterMaxSduSizeTable](#page-169-1)

**SWS Item [ECUC\_EthSwt\_00225] Parameter Name** EthSwtFilterMaxSduSize **Parent Container** [EthSwtFilterMaxSduSizeEntry](#page-170-1)

**Type** EcucIntegerParamDef

**Description** Max Sdu size.

**Range** 84 .. 2020

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

[EthSwtFilterMaxSduSizeEntry](#page-170-1) 1..\* EthSwtFilterMaxSduSizeEntry defines the maximum SDU size

**Description** EthSwtFilterMaxSduSizeEntry defines the maximum SDU size (size of an Ethernet

• SFD (start of frame delimiter) (1 byte)

• Minimum IPG (inter package gap) (12 byte times).

an Ethernet packet: • Preamble (7 byte)

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

171 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

by the Ethernet switch.

• Preamble (7 byte)

<span id="page-170-1"></span>**Tags:** atp.Status=draft

packet) which is acceptable to be processed by the Ethernet switch.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

The value of EthSwtFilterMaxSduSizeEntry consider the size of the following parts of

• Ethernet frame (Dst MAC,Src MAC, VLAN-tag, TypeField, Payload, CRC Checksum)

the following parts of an Ethernet packet:

• SFD (start of frame delimiter) (1 byte)

Payload, CRC Checksum)

4

**Description** EthSwtFlowMeteringTable represents a table of flowmeter configurations, where each

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

<span id="page-171-3"></span>**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-171-4"></span>5

172 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

[EthSwtFlowMeteringEntry](#page-171-3) 1..\* Configuration of a flow metering.

**Tags:** atp.Status=draft

**Scope / Dependency** scope: local

<span id="page-171-0"></span>**10.1.15 EthSwtFlowMeteringTable**

**Parent Container** [EthSwtPSFP](#page-168-1)

<span id="page-171-1"></span>**10.1.16 EthSwtFlowMeteringEntry**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_EthSwt\_00157] Container Name** EthSwtFlowMeteringEntry **Parent Container** [EthSwtFlowMeteringTable](#page-171-2) **Description** Configuration of a flow metering.

**SWS Item [ECUC\_EthSwt\_00162] Parameter Name** EthSwtFlowMeterCF **Parent Container** [EthSwtFlowMeteringEntry](#page-171-3)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_EthSwt\_00219] Container Name** EthSwtFlowMeteringTable

**No Included Containers**

**Post-build time** X VARIANT-POST-BUILD

<span id="page-171-2"></span>flowmeter configuration (table entry) could be referenced by a EthSwtStreamFilterEntry.

4 **Description** Coupling Flag that defines if unused "green" tokens in the first bucket are transferred to

Note: this parameter maps to IEEE802.1Q parameter "ieee8021PSFPFlowMeterCF".

<span id="page-172-1"></span>Note: this parameter maps to IEEE802.1Q parameter "ieee8021PSFPFlowMeterCBS".

<span id="page-172-0"></span>Note: this parameter maps to IEEE802.1Q parameter "ieee8021PSFPFlowMeterCIR".

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Committed Information Rate (accepted rate in green token bucket) in bits per second.

173 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

the second bucket as "yellow" tokens.

**Tags:** atp.Status=draft

**Description** Committed Burst Size (accepted burst size in green token bucket).

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00158] Parameter Name** EthSwtFlowMeteringCIR **Parent Container** [EthSwtFlowMeteringEntry](#page-171-3)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Scope / Dependency** scope: local

**Value Configuration Class**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00159] Parameter Name** EthSwtFlowMeteringCBS **Parent Container** [EthSwtFlowMeteringEntry](#page-171-3)

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_EthSwt\_00163] Parameter Name** EthSwtFlowMeteringColorMode **Parent Container** [EthSwtFlowMeteringEntry](#page-171-3)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item [ECUC\_EthSwt\_00160] Parameter Name** EthSwtFlowMeteringEIR **Parent Container** [EthSwtFlowMeteringEntry](#page-171-3)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00161] Parameter Name** EthSwtFlowMeteringEBS **Parent Container** [EthSwtFlowMeteringEntry](#page-171-3)

**Type** EcucIntegerParamDef

**Value Configuration Class**

**Range**

**Description** Parameter that defines if color-aware or color-blind mode is used. The mode indicates

ETHSWT\_COLOR\_AWARE color aware color mode.

ETHSWT\_COLOR\_BLIND color blind color mode.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Excess Information Rate (accepted rate in yellow token bucket) in bits per second.

5

174 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-173-2"></span>Note: this parameter maps to IEEE802.1Q parameter "ieee8021PSFPFlowMeterEBS".

<span id="page-173-1"></span>Note: this parameter maps to IEEE802.1Q parameter "ieee8021PSFPFlowMeterEIR".

frames are treated like green frames.

**Tags:** atp.Status=draft

**Description** Excess burst size (accepted burst size in yellow token bucket).

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-173-0"></span>if a color that might be assigned at ingress is used to chose the bucket from which to take tokens; only green and yellow can be assigned; basically, in color-blind mode, all

Note: this parameter maps to IEEE802.1Q parameter "ieee8021PSFPFlowMeterCM".

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

EthSwtFlowMeteringCIR: EcucIntegerParamDef

EthSwtFlowMeteringCBS: EcucIntegerParamDef

EthSwtFlowMeteringEIR: EcucIntegerParamDef

EthSwtFlowMeteringEBS: EcucIntegerParamDef

EthSwtFlowMeterCF: EcucBooleanParamDef

ETHSWT\_COLOR\_BLIND: EcucEnumerationLiteralDef

EcucEnumerationLiteralDef

upperMultiplicity = 1 ETHSWT\_COLOR\_AWARE:

**Figure 10.8: [EthSwtFlowMeteringEntry](#page-171-3)**

<span id="page-174-1"></span>5

175 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

+literal

+literal

min = 0 max = 4294967295

min = 0 max = 255

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = 4294967295

min = 0 max = 255

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

EthSwtFlowMeteringEntry: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

EthSwtFlowMeteringTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtFlowMeteringColorMode: EcucEnumerationParamDef lowerMultiplicity = 1

+parameter

<span id="page-174-0"></span>**10.1.17 EthSwtStreamFilterTable**

**Parent Container** [EthSwtPSFP](#page-168-1)

**SWS Item [ECUC\_EthSwt\_00214] Container Name** EthSwtStreamFilterTable

**Value Configuration Class**

**No Included Containers**

4 **Description** EthSwtStreamFilterTable represents a table of stream filter configurations, where each

**Link time** –

**Post-build time** –

[EthSwtStreamFilterEntry](#page-175-1) 1..\* This container represents a stream filter, where EthSwtStream

**Description** This container represents a stream filter, where EthSwtStreamFilterPriority and EthSwt

**Description** Specifies the position as unique ID within an ordered list of EthSwtStreamFilterEntrys.

Entry with position 0 is processed first.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

176 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

**Post-Build Variant Multiplicity** false

<span id="page-175-0"></span>**10.1.18 EthSwtStreamFilterEntry**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Range** 0 .. 65535

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_EthSwt\_00217] Container Name** EthSwtStreamFilterEntry **Parent Container** [EthSwtStreamFilterTable](#page-174-1)

**SWS Item [ECUC\_EthSwt\_00216]**

**Type** EcucIntegerParamDef

**Parameter Name** EthSwtStreamFilterEntryPosition **Parent Container** [EthSwtStreamFilterEntry](#page-175-1)

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

Entry, EthSwtFlowMeteringEntry and EthSwtStreamGateEntry.

**Pre-compile time** X All Variants

stream filter configuration (table entry) could reference a EthSwtFilterMaxSduSize

detect a matching Ethernet frame.

**Tags:** atp.Status=draft

<span id="page-175-1"></span>AssignedStreamHandle are used to detect a matching Ethernet frame.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-175-2"></span>The ordered list shall start with 0 and continue as linear list with no gaps.

**Link time** X VARIANT-LINK-TIME

Note: The list is processed in ascending order. The instance of EthSwtStreamFilter

FilterPriority and EthSwtAssignedStreamHandle are used to

<span id="page-176-0"></span>4

**Description** This parameter represents an assigned priority of this stream filter, which is used to

**Description** Reference to an entry of an ATS table, where the entry represents a configuration for

**Description** Reference to an entry of a max-sdu-size table, where the entry represents a particular

5

177 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

asynchronous traffic shaping. **Tags:** atp.Status=draft

detect a matching Ethernet frame.

**Tags:** atp.Status=draft

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**SWS Item [ECUC\_EthSwt\_00223] Parameter Name** EthSwtFilterMaxSduSizeRef **Parent Container** [EthSwtStreamFilterEntry](#page-175-1)

<span id="page-176-1"></span>value.

**Type** Reference to [EthSwtFilterMaxSduSizeEntry](#page-170-1)

**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00227] Parameter Name** EthSwtAtsInstanceEntryRef **Parent Container** [EthSwtStreamFilterEntry](#page-175-1)

**Type** Reference to [EthSwtAtsInstanceEntry](#page-166-1)

**SWS Item [ECUC\_EthSwt\_00215] Parameter Name** EthSwtStreamFilterPriority **Parent Container** [EthSwtStreamFilterEntry](#page-175-1)

**Type** EcucIntegerParamDef

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

**Description** Reference to an entry of a flow metering table, where the entry represents a configuration for flow metering.

**Tags:** atp.Status=draft

**Type** Reference to [EthSwtFlowMeteringEntry](#page-171-3)

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00213] Parameter Name** EthSwtStreamGateEntryRef **Parent Container** [EthSwtStreamFilterEntry](#page-175-1)

<span id="page-177-1"></span>gate.

**Type** Reference to [EthSwtStreamGateEntry](#page-180-2)

**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00221] Parameter Name** EthSwtFlowMeteringEntryRef **Parent Container** [EthSwtStreamFilterEntry](#page-175-1)

**Value Configuration Class**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-177-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Reference to an entry of a gate table, where the entry represents a configuration for a

**Link time** –

**Post-build time** –

178 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

stream filter, which is used to detect a matching Ethernet frame. The EthSwtAssignedStreamHandle could represent a list of

Additionally it could set a wildcard flag (EthSwtStreamHandleId Wildcard), where any assigned stream handle id carried by an

> EthSwtStreamHandleId: EcucIntegerParamDef

EthSwtStreamHandleIdWildcard: EcucBooleanParamDef

EthSwtFilterMaxSduSizeEntry: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtAtsInstanceEntry: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtFlowMeteringEntry: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtStreamGateEntry: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = \*

Ethernet frame would match to this stream filter.

+parameter

+parameter

+destination

+destination

+destination

**Included Containers**

EthSwtStreamFilterEntry: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

EthSwtStreamFilterTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Container Name Multiplicity Scope / Dependency**

[EthSwtAssignedStreamHandle](#page-179-1) 1 This container represents an assigned stream handle id of this

EthSwtAssignedStreamHandle: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

EthSwtStreamFilterEntryPosition: EcucIntegerParamDef

EthSwtStreamFilterPriority: EcucIntegerParamDef

EthSwtFilterMaxSduSizeRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtAtsInstanceEntryRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtFlowMeteringEntryRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+reference

+parameter

+subContainer

+parameter

EthSwtStreamGateEntryRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference +destination

**Figure 10.9: [EthSwtStreamFilterEntry](#page-175-1)**

179 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

min = 0 max = 7

min = 0 max = 65535

assigned stream handle ids.

**Tags:** atp.Status=draft

<span id="page-179-0"></span>**10.1.19 EthSwtAssignedStreamHandle**

**SWS Item [ECUC\_EthSwt\_00231] Container Name** EthSwtAssignedStreamHandle **Parent Container** [EthSwtStreamFilterEntry](#page-175-1)

**SWS Item [ECUC\_EthSwt\_00210] Parameter Name** EthSwtStreamHandleId **Parent Container** [EthSwtAssignedStreamHandle](#page-179-1)

**Type** EcucIntegerParamDef

**Configuration Parameters**

**Multiplicity** 0..\*

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_EthSwt\_00209] Parameter Name** EthSwtStreamHandleIdWildcard **Parent Container** [EthSwtAssignedStreamHandle](#page-179-1)

**Type** EcucBooleanParamDef

filter.

**Tags:** atp.Status=draft

matching Ethernet frame. **Tags:** atp.Status=draft

**Description** This container represents an assigned stream handle id of this stream filter, which is

represent a list of assigned stream handle ids.

**Description** Assigned stream handle id of this stream filter, which is used for evaluation of a

**Description** Defines whether this EthSwtAssignedStreamHandle includes the wildcard.

**Tags:** atp.Status=draft

<span id="page-179-1"></span>used to detect a matching Ethernet frame. The EthSwtAssignedStreamHandle could

Additionally it could set a wildcard flag (EthSwtStreamHandleIdWildcard), where any assigned stream handle id carried by an Ethernet frame would match to this stream

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

180 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-180-0"></span>**10.1.20 EthSwtStreamGateTable**

**Parent Container** [EthSwtPSFP](#page-168-1)

<span id="page-180-1"></span>**10.1.21 EthSwtStreamGateEntry**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_EthSwt\_00155] Container Name** EthSwtStreamGateEntry **Parent Container** [EthSwtStreamGateTable](#page-180-4) **Description** Configuration of a stream gate.

**SWS Item [ECUC\_EthSwt\_00156] Parameter Name** EthSwtStreamGateIPV **Parent Container** [EthSwtStreamGateEntry](#page-180-2)

**Type** EcucIntegerParamDef

ignored.

**Tags:** atp.Status=draft

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_EthSwt\_00212] Container Name** EthSwtStreamGateTable

Entry.

**Container Name Multiplicity Scope / Dependency**

[EthSwtStreamGateEntry](#page-180-2) 1..\* Configuration of a stream gate.

<span id="page-180-2"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Description** EthSwtStreamGateTable represents a table of stream gate configurations, where each

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-180-3"></span>Note: Only the least 3 significant bits shall be configured. The remaining bits shall be

**Description** Internal Priority Value (IPV), a priority value that determines the assigned traffic class.

5

181 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-180-4"></span>stream gate configuration (table entry) could be referenced by a EthSwtStreamFilter

4

**Value Configuration Class**

**No Included Containers**

<span id="page-181-0"></span>**10.1.22 EthSwtPort**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00005]**

**SWS Item [ECUC\_EthSwt\_00013]**

**Parameter Name** EthSwtPortIdx **Parent Container** [EthSwtPort](#page-181-1)

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtPort](#page-181-1)

**Multiplicity** 0..1

**Range**

**SWS Item [ECUC\_EthSwt\_00114] Parameter Name** EthSwtPortMacLayerSpeed

**Type** EcucEnumerationParamDef

**Description** Defines the baud rate of the MAC layer.

**Description** Configuration of one Ethernet Switch Port.

**Description** Specifies the instance ID of the configured Ethernet Switch Port.

withAuto = true

ETH\_MAC\_LAYER\_ SPEED\_100M

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

ETH\_MAC\_LAYER\_SPEED\_10G –

ETH\_MAC\_LAYER\_SPEED\_10M –

5

182 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Container Name** EthSwtPort **Parent Container** [EthSwtConfig](#page-157-3)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-181-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

–

VARIANT-POST-BUILD

VARIANT-POST-BUILD

direct connection between two Ethernet MACs)

10b-coded media-independent interface

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

–

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

REDUCED Reduced media-independent interface

STANDARD standard media-independent interface

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

REVERSED reversed media-independent interface (to provide

SERIAL low-power and low pin-count serial 8b/10b-coded

UNIVERSAL\_SERIAL Universal low-power and low pin-count serial 8b/

media-independent interface

ETH\_MAC\_LAYER\_SPEED\_1G –

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

5

183 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

ETH\_MAC\_LAYER\_ SPEED\_2500M

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtPort](#page-181-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtPort](#page-181-1)

**Multiplicity** 0..1

**SWS Item [ECUC\_EthSwt\_00072] Parameter Name** EthSwtPortMacLayerType

**Type** EcucEnumerationParamDef

**Description** Defines the MAC layer type of this EthSwtPort.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_EthSwt\_00113] Parameter Name** EthSwtPortMacLayerSubType

**Type** EcucEnumerationParamDef

**Description** Defines the MAC layer subtype of this EthSwtPort.

**Multiplicity Configuration Class**

**Value Configuration Class**

MAC layer interface (data) bandwith class 1Gbit/ s (e.g. GMII, RGMII, SGMII, RvGMII, USGMII)

MAC layer interface (data) bandwith class 100Mbit/s (e.g. MII, RMII, RvMII, SMII, RvMII)

MAC layer interface (data) bandwith class

VARIANT-POST-BUILD

VARIANT-POST-BUILD

pairs). Used for consumer electronic.

2 pairs). Used for consumer electronic.

VARIANT-POST-BUILD

VARIANT-POST-BUILD

pair). Used for automotive.

1 pair). Used for automotive.

pair). Used for automotive.

10Gbit/s

ETHSWT\_PORT\_1000BASE\_T physical layer interface 1000BASE-T (1Gbit/s, 4

ETHSWT\_PORT\_1000BASE\_T1 physical layer interface 1000BASE-T1 (1Gbit/s, 1

ETHSWT\_PORT\_100BASE\_T1 physical layer interface 100BASE-T1 (100Mbit/s,

ETHSWT\_PORT\_100BASE\_TX physical layer interface 100BASE-TX (100Mbit/s,

ETHSWT\_PORT\_10BASE\_T1S physical layer interface 10BASE-T1S (10Mbit/s, 1

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: If a EthSwtPort has an EthSwtPortPhysicalLayerType then EthSwtPort

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

4

ETHSWT\_PORT\_MAC\_LAYER\_

ETHSWT\_PORT\_MAC\_LAYER\_

ETHSWT\_PORT\_MAC\_LAYER\_

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

184 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

shall reference an EthTrcv.

TYPE\_XGMII

**Range**

**Range**

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtPort](#page-181-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00054] Parameter Name** EthSwtPortPhysicalLayerType

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

TYPE\_XMII

**Description** Defines the physical layer type of this EthSwtPort.

TYPE\_XXGMII

The host ECU controls the connected Coupling

CouplingPort of a CouplingElement located on the same ECU (CouplingElement.ecuInstance) using the CouplingPortConnection. This is used

<span id="page-184-2"></span>Element (e.g. Ethernet switch).

to model a cascaded switch.

**SWS Item [ECUC\_EthSwt\_00101]**

**Type** EcucEnumerationParamDef

**Description** Set a special role of the Ethernet switch port. It is either a host port or a up link port. If

ETHSWT\_HOST\_PORT The hostPort is connected to an ECU (host ecu).

ETHSWT\_UP\_LINK\_PORT A CouplingPort can be connected to another

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

is TRUE) AND (EthSwtPortRole is NOT ETHSWT\_UP\_LINK\_PORT))

**Description** Reference to the Ethernet transceiver driver this EthSwtPort is connected with.

5

185 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

dependency: EthSwtPortTimeStampSupport can only be set to TRUE, \* if (EthSwt ClockSynchronizationSupport is FALSE) OR \* if ((EthSwtClockSynchronizationSupport

<span id="page-184-0"></span>shall be connected to a master switch by one up link port.

dependency: One Ethernet switch shall have either exactly one host port or at least one up link port. In case of having a host port also multiple up link port can exist. A master switch shall be connected by one host port with the host ecu. A slave switch

<span id="page-184-1"></span>not configured it is a standard port.

**Parameter Name** EthSwtPortRole **Parent Container** [EthSwtPort](#page-181-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [EthSwtPort](#page-181-1)

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00112] Parameter Name** EthSwtPortTimeStampSupport

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00041] Parameter Name** EthSwtPortTrcvRef **Parent Container** [EthSwtPort](#page-181-1)

**Description** Enables/Disables the Switch-port specific timestamping.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

VARIANT-POST-BUILD

EthTrcvConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

ETHSWT\_HOST\_PORT: EcucEnumerationLiteralDef ETHSWT\_UP\_LINK\_PORT: EcucEnumerationLiteralDef

> EthSwtManagementPortRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

EthSwtVlanMembershipPortRef: EcucReferenceDef

EthSwtMacForwardingTablePortRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 255

EthTrcvIdx: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

+parameter

4

**Post-build time** –

the reference to the corresponding EthTrcv.

[EthSwtPortEgress](#page-187-1) 1 Configuration of one Ethernet Switch Port Egress behavior. [EthSwtPortIngress](#page-199-3) 1 Configuration of one Ethernet Switch Port ingress behavior.

> EthSwtPortIdx: EcucIntegerParamDef

EthSwtPortIngress: EcucParamConfContainerDef

EthSwtPortRole: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtPortEgress: EcucParamConfContainerDef

EthSwtPortTimeStampSupport: EcucBooleanParamDef

**Figure 10.10: [EthSwtPort](#page-181-1) (1/2)**

186 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

min = 0 max = 255 withAuto = true symbolicNameValue = true EthSwtPortTrcvRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: If EthSwtPortPhysicalLayerType is defined, then EthSwtPortTrcvRef holds

+destination

+literal

+literal

**Type** Symbolic name reference to EthTrcvConfig

**Container Name Multiplicity Scope / Dependency**

+parameter

+reference

+destination

+destination

+destination

+subContainer

+subContainer

+parameter

+parameter

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

EcucEnumerationLiteralDef ETHSWT\_PORT\_1000BASE\_T: EcucEnumerationLiteralDef

ETHSWT\_PORT\_10BASE\_T1S: EcucEnumerationLiteralDef

ETHSWT\_PORT\_100BASE\_T1: EcucEnumerationLiteralDef

ETHSWT\_PORT\_1000BASE\_T1: EcucEnumerationLiteralDef

ETHSWT\_PORT\_MAC\_LAYER\_TYPE\_XXGMII: EcucEnumerationLiteralDef

STANDARD: EcucEnumerationLiteralDef

REDUCED: EcucEnumerationLiteralDef

REVERSED: EcucEnumerationLiteralDef

SERIAL: EcucEnumerationLiteralDef

UNIVERSAL\_SERIAL: EcucEnumerationLiteralDef

ETH\_MAC\_LAYER\_SPEED\_10M: EcucEnumerationLiteralDef ETH\_MAC\_LAYER\_SPEED\_100M: EcucEnumerationLiteralDef ETH\_MAC\_LAYER\_SPEED\_1G: EcucEnumerationLiteralDef ETH\_MAC\_LAYER\_SPEED\_10G: EcucEnumerationLiteralDef ETH\_MAC\_LAYER\_SPEED\_2500M: EcucEnumerationLiteralDef

ETHSWT\_PORT\_MAC\_LAYER\_TYPE\_XGMII: EcucEnumerationLiteralDef

ETHSWT\_PORT\_MAC\_LAYER\_TYPE\_XMII: EcucEnumerationLiteralDef

EthSwtPortPhysicalLayerType: EcucEnumerationParamDef lowerMultiplicity = 0

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+parameter

+parameter

+parameter

EthSwtPortMacLayerType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtPortMacLayerSubType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtPortMacLayerSpeed: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

related to the switch configuration.

upperMultiplicity = 1 ETHSWT\_PORT\_100BASE\_TX:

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

+literal

+literal

+literal

**Figure 10.11: [EthSwtPort](#page-181-1) (2/2)**

Please note that the functional behavior of the ingress and egress port of a switch is implemented in hardware in the switch devices (see [\[13\]](#page-12-14)). Thus, the configuration of EthSwtPort and described in the following has to be written to the switch device or is

187 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

+literal

<span id="page-187-0"></span>**10.1.23 EthSwtPortEgress**

**Configuration Parameters**

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_EthSwt\_00007] Container Name** EthSwtPortEgress **Parent Container** [EthSwtPort](#page-181-1)

**SWS Item [ECUC\_EthSwt\_00008]**

**Parent Container** [EthSwtPortEgress](#page-187-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthSwtPortEgressLastSchedulerRef

**Type** Reference to [EthSwtPortEgressScheduler](#page-190-1)

**Container Name Multiplicity Scope / Dependency**

[EthSwtPortEgressScheduler](#page-190-1) 1..\* Represents a Scheduler in the egress port. [EthSwtPortFifo](#page-192-2) 1..\* Represents a Fifo in the egress port.

[EthSwtPortQueue](#page-193-1) 1..8 Represents a Queue at the egress port.

[EthSwtPortShaper](#page-198-1) 0..\* Represents a Shaper in the egress port.

**Description** Configuration of one Ethernet Switch Port Egress behavior.

**Description** Reference to the port scheduler which is the last in the egress port structure.

<span id="page-187-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

**Tags:** atp.Status=draft

188 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

EthSwtPortEgressSchedulerPredecessor: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPortEgressPredecessorRef: EcucChoiceReferenceDef

+reference

EthSwtPortEgressQueueTransmissionSelection: EcucParamConfContainerDef

> EthSwtStreamIdentificationEntry: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 1 upperMultiplicity = 1

EthSwtPortEgress: EcucParamConfContainerDef

EthSwtPortEgressLastSchedulerRef: EcucReferenceDef

EthSwtPortEgressScheduler: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+subContainer

+reference

+subContainer

EthSwtPortQueue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 8

lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtPortEgressStreamIdentificationEgressPortRef: EcucReferenceDef

**Figure 10.12: [EthSwtPortEgress](#page-187-1) (1/3)**

189 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

+destination +reference

+subContainer

+destination +destination

+subContainer

ETHSWT\_SCHEDULER\_STRICT\_PRIORITY: EcucEnumerationLiteralDef

+literal

ETHSWT\_SCHEDULER\_DEFICIT\_ROUND\_ROBIN: EcucEnumerationLiteralDef

+literal

+parameter

+parameter

ETHSWT\_SCHEDULER\_WEIGHTED\_ROUND\_ROBIN: EcucEnumerationLiteralDef

> EthSwtPortSchedulerPredecessorOrder: EcucIntegerParamDef

> > EthSwtPortQueueMinimumLength: EcucIntegerParamDef

max = 18446744073709551615 lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtPortEgressQueueCreditBasedShaperLowerBoundary: EcucIntegerParamDef

ETHSWT\_TRANSMISSION\_SELECTION\_ALGORITHM\_UNSHAPED: EcucEnumerationLiteralDef

ETHSWT\_TRANSMISSION\_SELECTION\_ALGORITHM\_CBS: EcucEnumerationLiteralDef ETHSWT\_TRANSMISSION\_SELECTION\_ALGORITHM\_ETS: EcucEnumerationLiteralDef ETHSWT\_TRANSMISSION\_SELECTION\_ALGORITHM\_ATS: EcucEnumerationLiteralDef

EthSwtPortEgressQueueCreditBasedShaperUpperBoundary: EcucIntegerParamDef

EthSwtPortEgressQueueCreditBasedShaperIdleSlope: EcucIntegerParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

+literal

+literal

+literal

**Figure 10.13: [EthSwtPortEgress](#page-187-1) (2/3)**

190 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

+literal

+parameter

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0

EcucParamConfContainerDef EthSwtPortSchedulerAlgorithm: EcucEnumerationParamDef

+parameter

EthSwtPortEgressScheduler: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPortQueueTrafficClassAssignment: EcucIntegerParamDef

EthSwtPortEgressQueueIdx: EcucIntegerParamDef

EthSwtPortEgressSchedulerPredecessor: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = \*

min = 0 max = 7

EthSwtPortEgressQueueTransmissionSelectionCBSConfig: EcucParamConfContainerDef

EthSwtPortEgressQueueTransmissionSelectionAlgorithm: EcucEnumerationParamDef defaultValue = ETHSWT\_TRANSMISSION\_SELECTION\_ALGORITHM\_UNSHAPED

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+subContainer

min = 0 max = 7

+subContainer

EthSwtPortEgress:

EthSwtPortQueue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 8

+subContainer

EthSwtPortEgressQueueTransmissionSelection: EcucParamConfContainerDef

+subContainer

lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+parameter

AUTOSAR CP R23-11

+literal

EthSwtPortShaperIdleSlope: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtPortEgressPredecessorFifoRef: EcucReferenceDef

EthSwtPortFifoTrafficClassAssignment: EcucIntegerParamDef

EthSwtPortFifoMinimumLength: EcucIntegerParamDef

> EthSwtPortEgressFifoIdx: EcucIntegerParamDef

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 8

min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 lowerMultiplicity = 1 upperMultiplicity = 1

EthSwtPortEgress: EcucParamConfContainerDef

EthSwtPortShaper: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtPortFifo: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Figure 10.14: EthSwtPortEgressShaperFifo (3/3)**

+destination

+parameter

+parameter

+parameter

+reference

+parameter

<span id="page-190-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-190-2"></span>strict priority

+subContainer

<span id="page-190-0"></span>**10.1.24 EthSwtPortEgressScheduler**

**Parent Container** [EthSwtPortEgress](#page-187-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_EthSwt\_00017] Container Name** EthSwtPortEgressScheduler

**SWS Item [ECUC\_EthSwt\_00018] Parameter Name** EthSwtPortSchedulerAlgorithm **Parent Container** [EthSwtPortEgressScheduler](#page-190-1) **Description** Defines the scheduler algorithm.

**Type** EcucEnumerationParamDef

ETHSWT\_SCHEDULER\_ DEFICIT\_ROUND\_ROBIN **Range** deficit round robin

> ETHSWT\_SCHEDULER\_ STRICT\_PRIORITY

> > 5

191 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Description** Represents a Scheduler in the egress port.

+subContainer

weighted round robin

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

1..\* Defines an ordered list of predecessors for this scheduler.

<span id="page-191-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

This value has to be understood as a relative value, i.e. the value shows only the relative ordering of the elements. The highest value has the highest priority and gaps are allowed (not dense based). The values need to be unique within one EthSwtPort

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

192 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

4

ETHSWT\_SCHEDULER\_ WEIGHTED\_ROUND\_ROBIN

**Container Name Multiplicity Scope / Dependency**

<span id="page-191-0"></span>**10.1.25 EthSwtPortEgressSchedulerPredecessor**

**Container Name** EthSwtPortEgressSchedulerPredecessor

**Parameter Name** EthSwtPortSchedulerPredecessorOrder **Parent Container** [EthSwtPortEgressSchedulerPredecessor](#page-191-1) **Description** Defines the order of the scheduler predecessors.

Scheduler.

**Description** Defines an ordered list of predecessors for this scheduler.

**SWS Item [ECUC\_EthSwt\_00019]**

**SWS Item [ECUC\_EthSwt\_00020]**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Parent Container** [EthSwtPortEgressScheduler](#page-190-1)

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Included Containers**

[Predecessor](#page-191-1)

[EthSwtPortEgressScheduler](#page-191-1)

**SWS Item [ECUC\_EthSwt\_00010]**

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name** EthSwtPortFifo **Parent Container** [EthSwtPortEgress](#page-187-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

<span id="page-192-0"></span>**10.1.26 EthSwtPortFifo**

**Parameter Name** EthSwtPortEgressPredecessorRef **Parent Container** [EthSwtPortEgressSchedulerPredecessor](#page-191-1) **Description** Choice reference to the scheduler predecessor.

**SWS Item [ECUC\_EthSwt\_00011]** (Obsolete)

**Description** Represents a Fifo in the egress port.

**SWS Item [ECUC\_EthSwt\_00132]** (Obsolete)

**Parameter Name** EthSwtPortEgressFifoIdx

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parent Container** [EthSwtPortFifo](#page-192-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

<span id="page-192-2"></span>**Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

**Description** Specifies the instance ID of the fifo of the configured Ethernet switch egress port

**Link time** –

**Post-build time** –

193 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Pre-compile time** X All Variants

**Type** Choice reference to [ [EthSwtPortEgressScheduler,](#page-190-1) [EthSwtPortFifo,](#page-192-2) [EthSwtPortQueue,](#page-193-1)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-192-1"></span>[EthSwtPortShaper](#page-198-1) ]

**SWS Item [ECUC\_EthSwt\_00098]** (Obsolete) **Parameter Name** EthSwtPortFifoMinimumLength

**Description** FIFO minimum length in Byte. This assignment is used to configure a guaranteed size

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

of a configured FIFO. **Tags:** atp.Status=obsolete

**Parent Container** [EthSwtPortFifo](#page-192-2)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtPortFifo](#page-192-2)

**Type** EcucIntegerParamDef

**Multiplicity** 0..8

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_EthSwt\_00182] Container Name** EthSwtPortQueue **Parent Container** [EthSwtPortEgress](#page-187-1)

**Description** Represents a Queue at the egress port.

**Tags:** atp.Status=draft

<span id="page-193-1"></span>5

194 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-193-0"></span>**10.1.27 EthSwtPortQueue**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_EthSwt\_00012]** (Obsolete) **Parameter Name** EthSwtPortFifoTrafficClassAssignment

**Description** Defines which traffic classes are assigned to this Fifo.

**Tags:** atp.Status=obsolete

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Description** Specifies the instance ID of the queue of the configured Ethernet switch egress port.

**Description** Queue minimum length in Byte. This assignment is used to configure a guaranteed

<span id="page-194-1"></span>size of a configured Queue. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00184]**

**Parent Container** [EthSwtPortQueue](#page-193-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00185]**

**Parent Container** [EthSwtPortQueue](#page-193-1)

**Parameter Name** EthSwtPortQueueTrafficClassAssignment

**Description** Defines which traffic class is mapped to this queue.

**Tags:** atp.Status=draft

<span id="page-194-0"></span>5

195 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** EthSwtPortQueueMinimumLength

**SWS Item [ECUC\_EthSwt\_00183] Parameter Name** EthSwtPortEgressQueueIdx

**Parent Container** [EthSwtPortQueue](#page-193-1)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Configuration Parameters**

<span id="page-195-2"></span>Ethernet frames are selected from the egress queue for transmission according the asynchronous traffic shaping algorithm.

Ethernet frames are selected from the egress queue for transmission according the credit

Ethernet frames are selected from the egress queue for transmission according the enhanced

**Tags:** atp.Status=draft

based shaping algorithm. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

transmission selection algorithm.

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-195-1"></span>**Tags:** atp.Status=draft

1 Represents the transmission selection of an egress port queue.

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

[EthSwtPortEgressQueue](#page-195-1) [TransmissionSelection](#page-195-1)

**Configuration Parameters**

**Range**

**Multiplicity** 1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

<span id="page-195-0"></span>**10.1.28 EthSwtPortEgressQueueTransmissionSelection**

**Container Name** EthSwtPortEgressQueueTransmissionSelection

**Description** Represents the transmission selection of an egress port queue. **Tags:** atp.Status=draft

**Parameter Name** EthSwtPortEgressQueueTransmissionSelectionAlgorithm

**Tags:** atp.Status=draft

ETHSWT\_TRANSMISSION\_ SELECTION\_ALGORITHM\_ATS

ETHSWT\_TRANSMISSION\_ SELECTION\_ALGORITHM\_CBS

ETHSWT\_TRANSMISSION\_ SELECTION\_ALGORITHM\_ETS

5

196 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Description** Represents the transmission selection algorithm of an egress port queue.

**Parent Container** [EthSwtPortEgressQueueTransmissionSelection](#page-195-1)

**SWS Item [ECUC\_EthSwt\_00186]**

**SWS Item [ECUC\_EthSwt\_00191]**

**Type** EcucEnumerationParamDef

**Parent Container** [EthSwtPortQueue](#page-193-1)

**Type** EcucIntegerParamDef

Ethernet frames are selected from the egress queue for transmission in an unshaped manner. Please note: IEEE802.1Q uses the term "strict priority". Term "UNSHAPED" is used to avoid confusion with strict priority in context of EthSwt

PortEgressScheduler. **Tags:** atp.Status=draft

transmission selection algorithm of an egress port queue. This configuration is used if the EthSwtPortEgressQueue TransmissionSelectionAlgorithm is set to ETHSWT\_ TRANSMISSION\_SELECTION\_ALGORITHM\_CBS.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

0..1 Represents the configuration of a credit based shaper

This configuration is used if the EthSwtPortEgressQueueTransmissionSelection Algorithm is set to ETHSWT\_TRANSMISSION\_SELECTION\_ALGORITHM\_CBS.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-196-2"></span>**Tags:** atp.Status=draft

4

ETHSWT\_TRANSMISSION\_ SELECTION\_ALGORITHM\_

**Default value** [ETHSWT\\_TRANSMISSION\\_SELECTION\\_ALGORITHM\\_UNSHAPED](#page-196-1)

<span id="page-196-0"></span>**10.1.29 EthSwtPortEgressQueueTransmissionSelectionCBSConfig**

**Description** Represents the configuration of a credit based shaper transmission selection algorithm

5

197 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Container Name** EthSwtPortEgressQueueTransmissionSelectionCBSConfig

of an egress port queue.

**Tags:** atp.Status=draft

**Parameter Name** EthSwtPortEgressQueueCreditBasedShaperIdleSlope **Parent Container** [EthSwtPortEgressQueueTransmissionSelectionCBSConfig](#page-196-2)

**Parent Container** [EthSwtPortEgressQueueTransmissionSelection](#page-195-1)

<span id="page-196-1"></span>UNSHAPED

**Container Name Multiplicity Scope / Dependency**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00187]**

**SWS Item [ECUC\_EthSwt\_00188]**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**Included Containers**

[EthSwtPortEgressQueue](#page-196-2) [TransmissionSelectionCBSConfig](#page-196-2)

4

Ms" and "ieee8021FqtssAdminIdleSlopeLs".

Note: this parameter maps to IEEE802.1Q parameter "ieee8021FqtssAdminIdleSlope

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

**Parameter Name** EthSwtPortEgressQueueCreditBasedShaperUpperBoundary **Parent Container** [EthSwtPortEgressQueueTransmissionSelectionCBSConfig](#page-196-2) **Description** Defines the upper credit boundary for the Credit Based Shaper. **Tags:** atp.Status=draft

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Link time** –

5

198 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Description** Defines the increase of credit in bits per second for the AVB shaper.

**Tags:** atp.Status=draft

**Parameter Name** EthSwtPortEgressQueueCreditBasedShaperLowerBoundary **Parent Container** [EthSwtPortEgressQueueTransmissionSelectionCBSConfig](#page-196-2) **Description** Defines the lower credit boundary for the Credit Based Shaper. **Tags:** atp.Status=draft

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**SWS Item [ECUC\_EthSwt\_00189]**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00190]**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Value Configuration Class**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** –

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00021]** (Obsolete)

**Description** Represents a Shaper in the egress port.

**SWS Item [ECUC\_EthSwt\_00042]** (Obsolete) **Parameter Name** EthSwtPortShaperIdleSlope

**SWS Item [ECUC\_EthSwt\_00009]** (Obsolete) **Parameter Name** EthSwtPortEgressPredecessorFifoRef

<span id="page-198-1"></span>**Tags:** atp.Status=obsolete

**Description** Defines the increase of credit in bits per second for the AVB shaper. **Tags:** atp.Status=obsolete

**Description** Reference to the fifo which is the predecessor for this shaper. **Tags:** atp.Status=obsolete

5

199 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Container Name** EthSwtPortShaper **Parent Container** [EthSwtPortEgress](#page-187-1)

**Parent Container** [EthSwtPortShaper](#page-198-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

<span id="page-198-0"></span>**10.1.30 EthSwtPortShaper**

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Scope / Dependency** scope: local

**Parent Container** [EthSwtPortShaper](#page-198-1)

**Type** Reference to [EthSwtPortFifo](#page-192-2)

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-199-3"></span>**Post-build time** X VARIANT-POST-BUILD

<span id="page-199-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-199-1"></span>5

200 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

dependency: If EthSwtPortIngressDefaultPriority is configured (multiplicity set to 1) then EthSwtPortIngressDefaultVlan shall be configured. If EthSwtPortIngressDefault Vlan is configured EthSwtPortIngressDropUntagged shall be set to FALSE.

**Post-Build Variant Value** true

<span id="page-199-0"></span>**10.1.31 EthSwtPortIngress**

**SWS Item [ECUC\_EthSwt\_00014] Container Name** EthSwtPortIngress **Parent Container** [EthSwtPort](#page-181-1)

**SWS Item [ECUC\_EthSwt\_00096]**

**Parent Container** [EthSwtPortIngress](#page-199-3) **Description** Default priority for ingress.

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 .. 7 **Default value** 0 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00095] Parameter Name** EthSwtPortIngressDefaultVlan

**Parent Container** [EthSwtPortIngress](#page-199-3) **Description** Default VLAN for ingress.

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 .. 4094

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** EthSwtPortIngressDefaultPriority

**Description** Configuration of one Ethernet Switch Port ingress behavior.

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-200-0"></span>is configured EthSwtPortIngressDropUntagged shall be set to FALSE.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** If this parameter is defined all messages which arrive at this ingress port will be tagged

VLAN-ID, it will be overwritten by the defined one.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

201 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

dependency: If EthSwtPortIngressDropUntagged is set to TRUE then EthSwtPort IngressDefaultVlan and EthSwtPortIngressDefaultPriority parameters shall not be

with this VLAN-ID. This tagging happens also if the arriving message already has a

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

If this parameter is not defined no changes to the VLAN-ID shall happen at this ingress

dependency: If EthSwtPortIngressDefaultVlan is configured (multiplicity set to 1) then EthSwtPortIngressDefaultPriority shall be configured. If EthSwtPortIngressDefaultVlan

**Default value** 1 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00097]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00015]**

**Parent Container** [EthSwtPortIngress](#page-199-3)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Range** 0 .. 4095 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Parameter Name** EthSwtPortIngressVlanModification

port.

**Parent Container** [EthSwtPortIngress](#page-199-3)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthSwtPortIngressDropUntagged

**Description** Defines the ingress behavior for untagged frames.

<span id="page-200-1"></span>configured.

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-201-0"></span>4

**Description** If this parameter is defined all arriving messages at this ingress port shall be assigned

[EthSwtPortIngressScheduler](#page-203-1) 0..\* Represents a Scheduler configuration at an ingress port.

[EthSwtPortPriorityRegeneration](#page-208-1) 8 Defines a priority regeneration where the EthSwtPortPriority

5

202 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

[Assignment](#page-204-3)

[EthSwtPortOutboundVlanPriority](#page-204-3)

**SWS Item [ECUC\_EthSwt\_00023]**

**Parent Container** [EthSwtPortIngress](#page-199-3)

**Type** EcucIntegerParamDef

**Parameter Name** EthSwtPortTrafficClassAssignment

this traffic class.

**Container Name Multiplicity Scope / Dependency**

[EthSwtPortPolicer](#page-205-1) 0..32760 Definition of Rate Policing parameters.

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

If this parameter is not defined no general port based traffic class assignment is done.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

always be available.

priority regeneration.

**Tags:** atp.Status=obsolete

RegenerationRegeneratedPriority.

0..8 Defines a priority mapping from a regenerated VLAN priority (Eth

AssignmentRegeneratedPriority).

SwtPortOutboundVlanPriorityAssignmentOutboundVlanPriority) to an outbound VLAN priority (EthSwtPortOutboundVlanPriority

The EthSwtPortOutboundVlanPriorityAssignment is optional. The outbound priority mapping shall only be performed if EthSwt

RegenerationIngressPCP is replaced by EthSwtPortPriority

The EthSwtPortPriorityRegeneration is mandatory and shall

An EthSwtPortPriorityRegeneration shall have 8 mappings, one for each priority. Rational: an Ethernet switch always performs a

PortOutboundVlanPriorityAssignment is configured. In case an EthSwtPortOutboundVlanPriorityAssignment is defined it shall have 8 mappings, one for each priority.

with a specific priority (EthSwtPortPriorityTrafficClassAssignment RegeneratedPriority) arriving at this ingress port or, if enabled regenerated priorities (EthSwtPortPriorityRegeneration), shall be assigned to a traffic class (EthSwtPortPriorityTrafficClass

> min = 0 max = 4095 lowerMultiplicity = 0 upperMultiplicity = 1

> min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = 0 EthSwtPortIngressDropUntagged:

+parameter

+parameter

+parameter

+reference

EthSwtPortIngressVlanModification: EcucIntegerParamDef

EthSwtPortTrafficClassAssignment: EcucIntegerParamDef

EcucBooleanParamDef

EthSwtStreamIdentificationEntry: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

defaultValue = false

4

EthSwtPortPriorityRegeneration: EcucParamConfContainerDef lowerMultiplicity = 8 upperMultiplicity = 8

EthSwtPortIngressDefaultVlan: EcucIntegerParamDef

EthSwtPortIngressDefaultPriority: EcucIntegerParamDef

min = 0 max = 4094 lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 1

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtPortPriorityTrafficClassAssignment: EcucParamConfContainerDef

EthSwtPortOutboundVlanPriorityAssignment: EcucParamConfContainerDef

> EthSwtPortIngressScheduler: EcucParamConfContainerDef

EthSwtStreamIdentificationIngressPortRef: EcucReferenceDef

**Figure 10.15: [EthSwtPortIngress](#page-199-3) (1/2)**

203 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

lowerMultiplicity = 0 upperMultiplicity = 8

lowerMultiplicity = 0 upperMultiplicity = 8

+subContainer

+subContainer

+destination

+subContainer

+parameter

+parameter

+subContainer

lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = \*

0..8 Defines a priority based traffic class assignment. All messages

AssignmentTrafficClass).

**Container Name Multiplicity Scope / Dependency**

**Included Containers**

[Assignment](#page-209-1)

[EthSwtPortPriorityTrafficClass](#page-209-1)

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPortIngress: EcucParamConfContainerDef

+subContainer

EthSwtPortPriorityRegenerationIngressPCP: EcucIntegerParamDef

EthSwtPortPriorityRegenerationRegeneratedPriority: EcucIntegerParamDef

EthSwtPortPriorityTrafficClassAssignmentRegeneratedPriority: EcucIntegerParamDef

EthSwtPortPriorityTrafficClassAssignmentTrafficClass: EcucIntegerParamDef

EthSwtPortOutboundVlanPriorityAssignmentRegeneratedPriority: EcucIntegerParamDef

EthSwtPortOutboundVlanPriorityAssignmentOutboundVlanPriority: EcucIntegerParamDef

min = 0 max = 7

min = 0 max = 7

min = 0 max = 7

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

<span id="page-203-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

204 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Figure 10.16: [EthSwtPortIngress](#page-199-3) (2/2)**

min = 0 max = 7

min = 0 max = 7

min = 0 max = 7

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPortIngress: EcucParamConfContainerDef

+subContainer

EthSwtPortPriorityRegeneration: EcucParamConfContainerDef

EthSwtPortPriorityTrafficClassAssignment: EcucParamConfContainerDef

EthSwtPortOutboundVlanPriorityAssignment: EcucParamConfContainerDef

lowerMultiplicity = 8 upperMultiplicity = 8

lowerMultiplicity = 0 upperMultiplicity = 8

lowerMultiplicity = 0 upperMultiplicity = 8

**Description** Represents a Scheduler configuration at an ingress port. **Tags:** atp.Status=draft

+subContainer

<span id="page-203-0"></span>**10.1.32 EthSwtPortIngressScheduler**

**Parent Container** [EthSwtPortIngress](#page-199-3)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Containers**

**SWS Item [ECUC\_EthSwt\_00139] Container Name** EthSwtPortIngressScheduler

+subContainer

+subContainer

<span id="page-204-0"></span>**10.1.33 EthSwtPortOutboundVlanPriorityAssignment**

**Container Name** EthSwtPortOutboundVlanPriorityAssignment

configured.

**Parent Container** [EthSwtPortOutboundVlanPriorityAssignment](#page-204-3)

**Description** Defines a priority mapping from a regenerated VLAN priority (EthSwtPortOutbound

mappings, one for each priority.

**Parameter Name** EthSwtPortOutboundVlanPriorityAssignmentOutboundVlanPriority

**Parameter Name** EthSwtPortOutboundVlanPriorityAssignmentRegeneratedPriority

**Tags:** atp.Status=draft

<span id="page-204-1"></span>5

205 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Parent Container** [EthSwtPortOutboundVlanPriorityAssignment](#page-204-3) **Description** Regenerated priority of the message.

Priority"

**Description** Message priority the outgoing message will be tagged with.

AccessPriority". **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

PortOutboundVlanPriorityAssignmentRegeneratedPriority).

<span id="page-204-3"></span>VlanPriorityAssignmentOutboundVlanPriority) to an outbound VLAN priority (EthSwt

The EthSwtPortOutboundVlanPriorityAssignment is optional. The outbound priority mapping shall only be performed if EthSwtPortOutboundVlanPriorityAssignment is

In case an EthSwtPortOutboundVlanPriorityAssignment is defined it shall have 8

<span id="page-204-2"></span>Note: This parameter maps IEEE802.1Q parameter "ieee8021BridgePortOutbound

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Note: this parameter maps to IEEE802.1Q parameter "eee8021BridgeRegenUser

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**SWS Item [ECUC\_EthSwt\_00138]**

**SWS Item [ECUC\_EthSwt\_00193]**

**Type** EcucIntegerParamDef

**Parent Container** [EthSwtPortIngress](#page-199-3)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 0 .. 7 **Default value** –

**SWS Item [ECUC\_EthSwt\_00192]**

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Configuration Parameters**

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Value** true

<span id="page-205-0"></span>**10.1.34 EthSwtPortPolicer**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [EthSwtPortPolicer](#page-205-1)

**Multiplicity** 0..1

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00074]** (Obsolete)

**Description** Definition of Rate Policing parameters.

**SWS Item [ECUC\_EthSwt\_00075]** (Obsolete) **Parameter Name** EthSwtPortRatePolicedByteCount

**SWS Item [ECUC\_EthSwt\_00077]** (Obsolete) **Parameter Name** EthSwtPortRatePolicedPriority

<span id="page-205-1"></span>**Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

**Description** Amount of Byte Counts (excluding Header information) which can be received in a configured EthSwtPortRatePolicedTimeInterval.

**Description** Defines the priority which this rate policy shall be limited on. If no priority is given this

5

206 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

rate policy is not considering priority.

**Tags:** atp.Status=obsolete

**Container Name** EthSwtPortPolicer **Parent Container** [EthSwtPortIngress](#page-199-3)

**Parent Container** [EthSwtPortPolicer](#page-205-1)

**Type** EcucIntegerParamDef **Range** 1 .. 18446744073709551615

**Value Configuration Class**

**No Included Containers**

4

EthSwtRateVlanMembershipRef.

received without a rate limitation. **Tags:** atp.Status=obsolete

**Description** Time interval in seconds where a configured EthSwtPortRatePolicedByteCount can be

**Description** Action to be taken when the rate policy criteria defined for this EthSwtPortPolicer are

**Tags:** atp.Status=obsolete

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

207 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

BLOCK\_SOURCE All incoming traffic from the violating Source

DROP\_FRAME The received frame which led to the violation of

**Link time** X VARIANT-LINK-TIME

based on the MAC-Address is blocked.

**Tags:** atp.Status=obsolete

the rate policy is dropped. **Tags:** atp.Status=obsolete

dependency: If no priority is configured the rate policing only applies to the configured

**Type** EcucIntegerParamDef

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [EthSwtPortPolicer](#page-205-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Range**

**Parent Container** [EthSwtPortPolicer](#page-205-1)

**Type** EcucEnumerationParamDef

**SWS Item [ECUC\_EthSwt\_00076]** (Obsolete) **Parameter Name** EthSwtPortRatePolicedTimeInterval

**SWS Item [ECUC\_EthSwt\_00078]** (Obsolete) **Parameter Name** EthSwtPortRateViolationAction

met.

**Multiplicity Configuration Class**

**Value Configuration Class**

4

configured EthSwtPortRatePolicedPriority.

**Tags:** atp.Status=obsolete

EthSwtPortPolicer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 32760

**Scope / Dependency** scope: local

**Parent Container** [EthSwtPortPolicer](#page-205-1)

**Multiplicity** 0..4095

**Scope / Dependency** scope: local

+subContainer

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPortIngress: EcucParamConfContainerDef

+subContainer

**SWS Item [ECUC\_EthSwt\_00081]** (Obsolete) **Parameter Name** EthSwtRateVlanMembershipRef

**Type** Reference to [EthSwtVlanMembership](#page-231-2)

**Description** References the Vlans this rate policy shall apply to.

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

EthSwtPortRatePolicedByteCount: EcucIntegerParamDef

EthSwtPortRatePolicedTimeInterval: EcucFloatParamDef

+reference

EthSwtPortRatePolicedPriority: EcucIntegerParamDef

min = 1

min = 0 max = INF

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1 EthSwtPortRateViolationAction: EcucEnumerationParamDef

+parameter

**Figure 10.17: [EthSwtPortPolicer](#page-205-1)**

208 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

+parameter

+parameter

+parameter

If no EthSwtRateVlanMembershipRef is configured the rate policing applies only on the

AUTOSAR CP R23-11

BLOCK\_SOURCE: EcucEnumerationLiteralDef

DROP\_FRAME: EcucEnumerationLiteralDef

EthSwtRateVlanMembershipRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 4095

+destination

+literal

+literal

EthSwtVlanMembership: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 4095

<span id="page-208-0"></span>**10.1.35 EthSwtPortPriorityRegeneration**

**SWS Item [ECUC\_EthSwt\_00057] Container Name** EthSwtPortPriorityRegeneration

**SWS Item [ECUC\_EthSwt\_00058]**

**Type** EcucIntegerParamDef

**Parent Container** [EthSwtPortPriorityRegeneration](#page-208-1)

**Parameter Name** EthSwtPortPriorityRegenerationIngressPCP

**Description** PCP (VLAN-priority) in the incoming message.

**Parameter Name** EthSwtPortPriorityRegenerationRegeneratedPriority

**Description** Message priority the incoming message will be tagged with.

**Description** Defines a priority regeneration where the EthSwtPortPriorityRegenerationIngressPCP

**Link time** –

<span id="page-208-2"></span>**Post-build time** –

<span id="page-208-1"></span>is replaced by EthSwtPortPriorityRegenerationRegeneratedPriority.

Rational: an Ethernet switch always performs a priority regeneration.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-208-3"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

209 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Pre-compile time** X All Variants

The EthSwtPortPriorityRegeneration is mandatory and shall always be available. An EthSwtPortPriorityRegeneration shall have 8 mappings, one for each priority.

**Parent Container** [EthSwtPortIngress](#page-199-3)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_EthSwt\_00059]**

**Type** EcucIntegerParamDef

**Parent Container** [EthSwtPortPriorityRegeneration](#page-208-1)

**Configuration Parameters**

**Value Configuration Class**

<span id="page-209-0"></span>**10.1.36 EthSwtPortPriorityTrafficClassAssignment**

**Container Name** EthSwtPortPriorityTrafficClassAssignment

**Parent Container** [EthSwtPortPriorityTrafficClassAssignment](#page-209-1) **Description** Regenerated priority of the message.

**Description** Defines a priority based traffic class assignment. All messages with a specific priority

**Parameter Name** EthSwtPortPriorityTrafficClassAssignmentRegeneratedPriority

**Parameter Name** EthSwtPortPriorityTrafficClassAssignmentTrafficClass

**Parent Container** [EthSwtPortPriorityTrafficClassAssignment](#page-209-1)

<span id="page-209-1"></span>(EthSwtPortPriorityTrafficClassAssignmentRegeneratedPriority) arriving at this ingress port or, if enabled regenerated priorities (EthSwtPortPriorityRegeneration), shall be assigned to a traffic class (EthSwtPortPriorityTrafficClassAssignmentTrafficClass).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

210 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**SWS Item [ECUC\_EthSwt\_00027]**

**SWS Item [ECUC\_EthSwt\_00028]**

**Type** EcucIntegerParamDef

**Parent Container** [EthSwtPortIngress](#page-199-3)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_EthSwt\_00029]**

**Description** Traffic Class value.

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

sequence. One SPI sequence used by EthSwt driver is in exclusive use for it. No other driver is allowed to access this sequence. EthSwt driver may use one sequence to access n Eth Swt hardware chips of the same type or n sequences are used to access one single EthSwt hardware chip. If a EthSwt hardware has no SPI interface, there is no instance of this container.

+destination

SpiSequence: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

> SpiSequenceId: EcucIntegerParamDef symbolicNameValue = true

max = 255

+parameter

<span id="page-210-0"></span>**10.1.37 EthSwtSpi**

**SWS Item [ECUC\_EthSwt\_00030]**

**Description** Configuration of one Ethernet Switch SPI access (if SPI is used).

**Container Name Multiplicity Scope / Dependency**

+reference

+subContainer

+parameter

**Link time** –

**Post-build time** –

[EthSwtSpiSequence](#page-210-3) 1..\* Container gives EthSwt driver information about one SPI

EthSwtSpi: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtSpiSequenceName: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

requiresSymbolicNameValue = true EthSwtSpiAccessSynchronous: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.18: [EthSwtSpi](#page-210-2)**

<span id="page-210-3"></span>5

211 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-210-2"></span>**Pre-compile time** X All Variants

**Container Name** EthSwtSpi **Parent Container** [EthSwtConfig](#page-157-3)

> EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> EthSwtSpiSequence: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-210-1"></span>**10.1.38 EthSwtSpiSequence**

**Parent Container** [EthSwtSpi](#page-210-2)

**SWS Item [ECUC\_EthSwt\_00034] Container Name** EthSwtSpiSequence

+subContainer

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

4 **Description** Container gives EthSwt driver information about one SPI sequence. One SPI sequence

**Pre-compile time** X All Variants

true: SPI access is synchronous. false: SPI access is asynchronous.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This parameter is used to define whether the access to the Spi sequence is synchronous or asynchronous.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

212 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Description** Reference to a Spi sequence configuration container.

**Type** Symbolic name reference to SpiSequence

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_EthSwt\_00035] Parameter Name** EthSwtSpiSequenceName **Parent Container** [EthSwtSpiSequence](#page-210-3)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00036] Parameter Name** EthSwtSpiAccessSynchronous

**Parent Container** [EthSwtSpiSequence](#page-210-3)

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Configuration Parameters**

used by EthSwt driver is in exclusive use for it. No other driver is allowed to access this sequence. EthSwt driver may use one sequence to access n EthSwt hardware chips of the same type or n sequences are used to access one single EthSwt hardware chip. If a EthSwt hardware has no SPI interface, there is no instance of this container.

<span id="page-212-0"></span>**10.1.39 EthSwtStreamIdentificationTable**

**SWS Item [ECUC\_EthSwt\_00208] Container Name** EthSwtStreamIdentificationTable

**Description** Configuration of a stream identification table.

**Container Name Multiplicity Scope / Dependency**

<span id="page-212-1"></span>**Tags:** atp.Status=draft

[EthSwtStreamIdentificationEntry](#page-214-1) 0..\* Configuration of a stream identification.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

213 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Parent Container** [EthSwtConfig](#page-157-3)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

EthSwtStreamFilterRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

EthSwtStreamFilterActionDropFrame: EcucBooleanParamDef EthSwtStreamFilterActionBlockSource: EcucBooleanParamDef EthSwtStreamFilterActionVlanModification: EcucParamConfContainerDef

EthSwtStreamFilterActionVlanModificationVlanId: EcucIntegerParamDef

EthSwtStreamFilterActionDestinationPortModificationEgressPortRef: EcucReferenceDef

> EthSwtPortIngress: EcucParamConfContainerDef

EthSwtPortEgress: EcucParamConfContainerDef

+destination

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

min = 0 max = 4094

+subContainer

+parameter

+subContainer

+parameter

lowerMultiplicity = 1 upperMultiplicity = \*

+reference

+destination

+destination

EthSwtStreamIdentificationPosition: EcucIntegerParamDef

EthSwtStreamFilterAction: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535

+parameter

+subContainer

EthSwtStreamFilterActionDestinationPortModification: EcucParamConfContainerDef

+subContainer

EthSwtStreamFilterActionDestinationPortModificationType: EcucEnumerationParamDef

+parameter

+literal

ETHSWT\_STREAM\_EGRESS\_DESTINATION\_OVERWRITE: EcucEnumerationLiteralDef

ETHSWT\_STREAM\_EGRESS\_DESTINATION\_EXTEND: EcucEnumerationLiteralDef

+literal

ETHSWT\_STREAM\_EGRESS\_DESTINATION\_LIMIT: EcucEnumerationLiteralDef

EthSwtPortEgressStreamIdentificationEgressPortRef: EcucReferenceDef

**Figure 10.19: [EthSwtStreamIdentificationTable](#page-212-1)**

214 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

EthSwtStreamIdentificationIngressPortRef: EcucReferenceDef

EthSwtStreamHandleAssignment: EcucIntegerParamDef

lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65535

lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+parameter

+literal

EthSwtStreamIdentificationEntry: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

EthSwtStreamIdentificationTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-214-0"></span>**10.1.40 EthSwtStreamIdentificationEntry**

**SWS Item [ECUC\_EthSwt\_00140] Container Name** EthSwtStreamIdentificationEntry **Parent Container** [EthSwtStreamIdentificationTable](#page-212-1) **Description** Configuration of a stream identification.

**SWS Item [ECUC\_EthSwt\_00211]**

**Type** EcucIntegerParamDef

**Parameter Name** EthSwtStreamHandleAssignment **Parent Container** [EthSwtStreamIdentificationEntry](#page-214-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00142]**

**Type** EcucIntegerParamDef

**Parameter Name** EthSwtStreamIdentificationPosition **Parent Container** [EthSwtStreamIdentificationEntry](#page-214-1)

**Multiplicity Configuration Class**

**Configuration Parameters**

<span id="page-214-1"></span>**Tags:** atp.Status=draft

**Description** Assigment of this stream identification to an stream filter entry. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-214-3"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-214-2"></span>Entrys. The ordered list shall start with 0 and continue as linear list with no gaps. Note: The list is processed in ascending order. The instance of EthSwtStream

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Specifies the position as unique ID within an ordered list of EthSwtStreamIdentification

IdentificationEntry with position 0 is processed first.

215 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**SWS Item [ECUC\_EthSwt\_00153]**

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_EthSwt\_00152]**

**Parent Container** [EthSwtStreamIdentificationEntry](#page-214-1)

**Type** Reference to [EthSwtPortIngress](#page-199-3)

**Parameter Name** EthSwtStreamIdentificationIngressPortRef

**Container Name Multiplicity Scope / Dependency**

[EthSwtStreamFilterRule](#page-219-1) 1 Configuration of a filter rule.

[EthSwtStreamFilterAction](#page-216-1) 0..1 Configuration of a stream filter action.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [EthSwtStreamIdentificationEntry](#page-214-1)

**Type** Reference to [EthSwtPortEgress](#page-187-1)

**Parameter Name** EthSwtPortEgressStreamIdentificationEgressPortRef

**Description** Reference to the egress ports this stream identification applies to. **Tags:** atp.Status=draft

**Description** Reference to the ingress ports this stream identification applies to. **Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-215-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

216 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-216-0"></span>**10.1.41 EthSwtStreamFilterAction**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Included Containers**

[EthSwtStreamFilterAction](#page-217-1) [DestinationPortModification](#page-217-1)

**Scope / Dependency** scope: local

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_EthSwt\_00143] Container Name** EthSwtStreamFilterAction **Parent Container** [EthSwtStreamIdentificationEntry](#page-214-1) **Description** Configuration of a stream filter action.

**SWS Item [ECUC\_EthSwt\_00145]**

**Parent Container** [EthSwtStreamFilterAction](#page-216-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00144]**

**Parent Container** [EthSwtStreamFilterAction](#page-216-1) **Description** Enables Drop Frame action.

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtStreamFilterActionDropFrame

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** EthSwtStreamFilterActionBlockSource

**Description** Enables Blocking all frames from the MAC address.

<span id="page-216-3"></span>**Tags:** atp.Status=draft

<span id="page-216-2"></span>**Tags:** atp.Status=draft

<span id="page-216-1"></span>**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

overwritten.

5

217 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Tags:** atp.Status=draft

0..1 Defines the action to modify the destination port(s) determined

by the frame forwarding process for an particular Ethernet frame. Either the egress destination of an Ethernet frame is extended or

<span id="page-217-2"></span>extend the egress destination of an Ethernet

<span id="page-217-5"></span>limit the egress destination of an Ethernet frame.

<span id="page-217-3"></span>overwrite the egress destination of an Ethernet

4

**Description** Defines the action to modify the destination port(s) determined by the frame forwarding

**Description** Defines the method to modify the egress destination. Either overwrite or extend the

frame is extended or overwritten.

**Tags:** atp.Status=draft

**Parameter Name** EthSwtStreamFilterActionDestinationPortModificationType **Parent Container** [EthSwtStreamFilterActionDestinationPortModification](#page-217-1)

> egress destination. **Tags:** atp.Status=draft

ETHSWT\_STREAM\_EGRESS\_ DESTINATION\_EXTEND

ETHSWT\_STREAM\_EGRESS\_

ETHSWT\_STREAM\_EGRESS\_ DESTINATION\_OVERWRITE

DESTINATION\_LIMIT

<span id="page-217-1"></span>an Ethernet frame. **Tags:** atp.Status=draft

0..1 Defines the action to modify the VLAN-ID within a VLAN-tag of

process for an particular Ethernet frame. Either the egress destination of an Ethernet

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-217-4"></span>frame.

frame.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

218 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_EthSwt\_00148]**

**Parent Container** [EthSwtStreamFilterAction](#page-216-1)

**SWS Item [ECUC\_EthSwt\_00150]**

**Type** EcucEnumerationParamDef

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range**

**Multiplicity Configuration Class**

**Configuration Parameters**

<span id="page-217-0"></span>**10.1.42 EthSwtStreamFilterActionDestinationPortModification**

**Container Name** EthSwtStreamFilterActionDestinationPortModification

**Included Containers**

[Modification](#page-218-1)

[EthSwtStreamFilterActionVlan](#page-218-1)

**SWS Item [ECUC\_EthSwt\_00149]**

**Type** Reference to [EthSwtPortEgress](#page-187-1)

<span id="page-218-0"></span>**10.1.43 EthSwtStreamFilterActionVlanModification**

**Container Name** EthSwtStreamFilterActionVlanModification

**Parameter Name** EthSwtStreamFilterActionVlanModificationVlanId **Parent Container** [EthSwtStreamFilterActionVlanModification](#page-218-1)

> Ethernet frame. **Tags:** atp.Status=draft

> <span id="page-218-1"></span>**Tags:** atp.Status=draft

**SWS Item [ECUC\_EthSwt\_00146]**

**Parent Container** [EthSwtStreamFilterAction](#page-216-1)

**SWS Item [ECUC\_EthSwt\_00147]**

**Type** EcucIntegerParamDef

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Range** 0 .. 4094 **Default value** – **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Parameter Name** EthSwtStreamFilterActionDestinationPortModificationEgressPortRef

<span id="page-218-3"></span>destination of an Ethernet frame.

**Description** Defines a set of destination ports (egress ports) used for the modification of the egress

**Description** Defines the action to modify the VLAN-ID within a VLAN-tag of an Ethernet frame.

**Description** Defines the VLAN-ID to modify the existing VLAN-ID within the VLAN-tag of an

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-218-2"></span>5

219 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** [EthSwtStreamFilterActionDestinationPortModification](#page-217-1)

**Tags:** atp.Status=draft

4

**Scope / Dependency** scope: local

<span id="page-219-0"></span>**10.1.44 EthSwtStreamFilterRule**

**SWS Item [ECUC\_EthSwt\_00141] Container Name** EthSwtStreamFilterRule **Parent Container** [EthSwtStreamIdentificationEntry](#page-214-1) **Description** Configuration of a filter rule.

**SWS Item [ECUC\_EthSwt\_00170] Parameter Name** EthSwtStreamFilterEtherType **Parent Container** [EthSwtStreamFilterRule](#page-219-1) **Description** Definition of the filter Ether Type.

**Type** EcucIntegerParamDef

<span id="page-219-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Definition of the filter IEEE1722 Stream Id. Specifies a 64 bit Stream Id.

5

220 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Tags:** atp.Status=draft

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 0..\*

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_EthSwt\_00181]**

**Parent Container** [EthSwtStreamFilterRule](#page-219-1)

**Type** EcucStringParamDef

**Parameter Name** EthSwtStreamFilterIEEE1722StreamId

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

4

**Link time** –

**Post-build time** –

<span id="page-220-0"></span>**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

221 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 4094 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00169] Parameter Name** EthSwtStreamFilterVlanPriority **Parent Container** [EthSwtStreamFilterRule](#page-219-1)

**Type** EcucIntegerParamDef

**Description** Definition of the filter VLAN Priority.

**Tags:** atp.Status=draft

**SWS Item [ECUC\_EthSwt\_00168] Parameter Name** EthSwtStreamFilterVlanId **Parent Container** [EthSwtStreamFilterRule](#page-219-1) **Description** Definition of the filter VLAN-ID.

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

[EthSwtStreamFilterMACDest](#page-225-1)

[EthSwtStreamFilterMACSrc](#page-226-1)

[Address](#page-225-1)

[Address](#page-226-1)

**Container Name Multiplicity Scope / Dependency**

[EthSwtStreamFilterIPDestAddress](#page-223-1) 0..\* Configuration of one IP destination filter.

[EthSwtStreamFilterTcpDestPort](#page-227-1) 0..\* Configuration of a TCP destination port filter.

[EthSwtStreamFilterUdpDestPort](#page-229-1) 0..\* Configuration of a UDP destination port filter.

[EthSwtStreamFilterTcpSrcPort](#page-228-1) 0..\* Configuration of a TCP source port filter.

[EthSwtStreamFilterUdpSrcPort](#page-230-1) 0..\* Configuration of a UDP source port filter.

[EthSwtStreamFilterIPSrcAddress](#page-224-1) 0..\* Configuration of one IP source filter.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

0..\* Configuration of one MAC destination filter. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

222 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

0..\* Configuration of one MAC source filter. **Tags:** atp.Status=draft

EthSwtStreamFilterMACAddressKey: EcucStringParamDef regularExpression = ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

EthSwtStreamFilterMACAddressMask: EcucStringParamDef regularExpression = ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

minLength = 17 maxLength = 17

+parameter

+parameter

+parameter

+parameter

minLength = 17 maxLength = 17

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtStreamFilterVlanPriority: EcucIntegerParamDef

EthSwtStreamFilterIPAddressKey: EcucStringParamDef

EthSwtStreamFilterIPAddressMask: EcucStringParamDef

EthSwtStreamFilterPortLowerValue: EcucIntegerParamDef

EthSwtStreamFilterPortUpperValue: EcucIntegerParamDef

min = 0 max = 65535

min = 0 max = 65535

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

+parameter

EthSwtStreamFilterRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

EthSwtStreamFilterMACSrcAddress: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtStreamFilterMACDestAddress: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> EthSwtStreamFilterVlanId: EcucIntegerParamDef

EthSwtStreamFilterEtherType: EcucIntegerParamDef

EthSwtStreamFilterIPSrcAddress: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtStreamFilterIPDestAddress: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtStreamFilterUdpSrcPort: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* EthSwtStreamFilterTcpSrcPort: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtStreamFilterUdpDestPort: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* EthSwtStreamFilterTcpDestPort: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

+parameter

+subContainer

+subContainer

+subContainer

+parameter

+parameter

+subContainer

+subContainer

EthSwtStreamFilterIEEE1722StreamId: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.20: [EthSwtStreamFilterRule](#page-219-1)**

223 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

min = 0 max = 4094 lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtStreamIdentificationEntry: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-223-0"></span>**10.1.45 EthSwtStreamFilterIPDestAddress**

**Container Name** EthSwtStreamFilterIPDestAddress

**Description** Configuration of one IP destination filter.

<span id="page-223-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

224 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**SWS Item [ECUC\_EthSwt\_00172]**

**Parent Container** [EthSwtStreamFilterRule](#page-219-1)

**SWS Item [ECUC\_EthSwt\_00173]**

**Description** IP address key pattern.

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00174]**

**Description** IP address mask pattern.

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Parameter Name** EthSwtStreamFilterIPAddressMask **Parent Container** [EthSwtStreamFilterIPDestAddress](#page-223-1)

**Parameter Name** EthSwtStreamFilterIPAddressKey **Parent Container** [EthSwtStreamFilterIPDestAddress](#page-223-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

<span id="page-224-0"></span>**10.1.46 EthSwtStreamFilterIPSrcAddress**

**SWS Item [ECUC\_EthSwt\_00171]**

**Parent Container** [EthSwtStreamFilterRule](#page-219-1)

**SWS Item [ECUC\_EthSwt\_00173]**

**Description** IP address key pattern.

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00174]**

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Parameter Name** EthSwtStreamFilterIPAddressMask **Parent Container** [EthSwtStreamFilterIPSrcAddress](#page-224-1) **Description** IP address mask pattern.

**Parameter Name** EthSwtStreamFilterIPAddressKey **Parent Container** [EthSwtStreamFilterIPSrcAddress](#page-224-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name** EthSwtStreamFilterIPSrcAddress

**Description** Configuration of one IP source filter.

<span id="page-224-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

225 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-225-0"></span>**10.1.47 EthSwtStreamFilterMACDestAddress**

**Container Name** EthSwtStreamFilterMACDestAddress

**Description** Configuration of one MAC destination filter.

<span id="page-225-1"></span>**Tags:** atp.Status=draft

**Description** Specifies the 48-bit physical address (MAC address) key value. **Tags:** atp.Status=draft

**Description** Specifies the 48-bit physical address (MAC address) mask value. **Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

226 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**SWS Item [ECUC\_EthSwt\_00165]**

**Parent Container** [EthSwtStreamFilterRule](#page-219-1)

**SWS Item [ECUC\_EthSwt\_00166]**

**Type** EcucStringParamDef

**Parameter Name** EthSwtStreamFilterMACAddressKey **Parent Container** [EthSwtStreamFilterMACDestAddress](#page-225-1)

**Regular Expression** ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Length** 17-17

**Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Length** 17-17

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00167]**

**Type** EcucStringParamDef

**Parameter Name** EthSwtStreamFilterMACAddressMask **Parent Container** [EthSwtStreamFilterMACDestAddress](#page-225-1)

**Regular Expression** ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

<span id="page-226-0"></span>**10.1.48 EthSwtStreamFilterMACSrcAddress**

**Container Name** EthSwtStreamFilterMACSrcAddress

**Description** Configuration of one MAC source filter.

<span id="page-226-1"></span>**Tags:** atp.Status=draft

**Description** Specifies the 48-bit physical address (MAC address) key value. **Tags:** atp.Status=draft

**Description** Specifies the 48-bit physical address (MAC address) mask value. **Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

227 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**SWS Item [ECUC\_EthSwt\_00164]**

**Parent Container** [EthSwtStreamFilterRule](#page-219-1)

**SWS Item [ECUC\_EthSwt\_00166]**

**Type** EcucStringParamDef

**Parameter Name** EthSwtStreamFilterMACAddressKey **Parent Container** [EthSwtStreamFilterMACSrcAddress](#page-226-1)

**Regular Expression** ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Length** 17-17

**Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Length** 17-17

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00167]**

**Type** EcucStringParamDef

**Parameter Name** EthSwtStreamFilterMACAddressMask **Parent Container** [EthSwtStreamFilterMACSrcAddress](#page-226-1)

**Regular Expression** ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

<span id="page-227-0"></span>**10.1.49 EthSwtStreamFilterTcpDestPort**

**SWS Item [ECUC\_EthSwt\_00178] Container Name** EthSwtStreamFilterTcpDestPort **Parent Container** [EthSwtStreamFilterRule](#page-219-1)

**SWS Item [ECUC\_EthSwt\_00179]**

**Type** EcucIntegerParamDef

**Parameter Name** EthSwtStreamFilterPortLowerValue **Parent Container** [EthSwtStreamFilterTcpDestPort](#page-227-1) **Description** Definition of the filter port lower value.

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00180]**

**Type** EcucIntegerParamDef

**Parameter Name** EthSwtStreamFilterPortUpperValue **Parent Container** [EthSwtStreamFilterTcpDestPort](#page-227-1) **Description** Definition of the filter port upper value.

**Multiplicity Configuration Class**

**Configuration Parameters**

**Description** Configuration of a TCP destination port filter.

<span id="page-227-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

228 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Link time** –

**Post-build time** –

<span id="page-228-0"></span>**10.1.50 EthSwtStreamFilterTcpSrcPort**

**SWS Item [ECUC\_EthSwt\_00176] Container Name** EthSwtStreamFilterTcpSrcPort **Parent Container** [EthSwtStreamFilterRule](#page-219-1)

**SWS Item [ECUC\_EthSwt\_00179]**

**Type** EcucIntegerParamDef

**Parameter Name** EthSwtStreamFilterPortLowerValue **Parent Container** [EthSwtStreamFilterTcpSrcPort](#page-228-1) **Description** Definition of the filter port lower value.

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00180]**

**Type** EcucIntegerParamDef

**Parameter Name** EthSwtStreamFilterPortUpperValue **Parent Container** [EthSwtStreamFilterTcpSrcPort](#page-228-1) **Description** Definition of the filter port upper value.

**Multiplicity Configuration Class**

**Configuration Parameters**

**Description** Configuration of a TCP source port filter.

<span id="page-228-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

229 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Link time** –

**Post-build time** –

<span id="page-229-0"></span>**10.1.51 EthSwtStreamFilterUdpDestPort**

**SWS Item [ECUC\_EthSwt\_00177] Container Name** EthSwtStreamFilterUdpDestPort

**Parent Container** [EthSwtStreamFilterRule](#page-219-1)

**SWS Item [ECUC\_EthSwt\_00179]**

**Type** EcucIntegerParamDef

**Parameter Name** EthSwtStreamFilterPortLowerValue **Parent Container** [EthSwtStreamFilterUdpDestPort](#page-229-1) **Description** Definition of the filter port lower value.

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00180]**

**Type** EcucIntegerParamDef

**Parameter Name** EthSwtStreamFilterPortUpperValue **Parent Container** [EthSwtStreamFilterUdpDestPort](#page-229-1) **Description** Definition of the filter port upper value.

**Multiplicity Configuration Class**

**Configuration Parameters**

**Description** Configuration of a UDP destination port filter.

<span id="page-229-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

230 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Link time** –

**Post-build time** –

<span id="page-230-0"></span>**10.1.52 EthSwtStreamFilterUdpSrcPort**

**SWS Item [ECUC\_EthSwt\_00175] Container Name** EthSwtStreamFilterUdpSrcPort **Parent Container** [EthSwtStreamFilterRule](#page-219-1)

**SWS Item [ECUC\_EthSwt\_00179]**

**Type** EcucIntegerParamDef

**Parameter Name** EthSwtStreamFilterPortLowerValue **Parent Container** [EthSwtStreamFilterUdpSrcPort](#page-230-1) **Description** Definition of the filter port lower value.

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00180]**

**Type** EcucIntegerParamDef

**Parameter Name** EthSwtStreamFilterPortUpperValue **Parent Container** [EthSwtStreamFilterUdpSrcPort](#page-230-1) **Description** Definition of the filter port upper value.

**Multiplicity Configuration Class**

**Configuration Parameters**

**Description** Configuration of a UDP source port filter.

<span id="page-230-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

231 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Link time** –

**Post-build time** –

<span id="page-231-0"></span>**10.1.53 EthSwtVlanMembership**

**Parent Container** [EthSwtConfig](#page-157-3)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Range** 0 .. 4094 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**Included Containers**

[Entry](#page-231-3)

[EthSwtVlanMembershipPortRef](#page-231-3)

**SWS Item [ECUC\_EthSwt\_00199] Container Name** EthSwtVlanMembership

**SWS Item [ECUC\_EthSwt\_00202] Parameter Name** EthSwtVlanMembershipId **Parent Container** [EthSwtVlanMembership](#page-231-2)

**Type** EcucIntegerParamDef

**Description** Determines the membership of this Ethernet switch and the referenced ports to the

referenced ports.

**Description** Determines the VID of the virtual network this port belongs to.

**Container Name Multiplicity Scope / Dependency**

<span id="page-231-1"></span>**10.1.54 EthSwtVlanMembershipPortRefEntry**

**Container Name** EthSwtVlanMembershipPortRefEntry

**SWS Item [ECUC\_EthSwt\_00203]**

**Parent Container** [EthSwtVlanMembership](#page-231-2)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

<span id="page-231-2"></span>virtual network, i.e. frames with this VID can be received and transmitted via the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Determines the VLAN membership of one referenced ports to the virtual network and

232 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

0..255 Determines the VLAN membership of one referenced ports to

the according forwarding type (NOT\_SENT, SENT\_UNTAGGED, SENT\_TAGGED).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-231-3"></span>SENT, SENT\_UNTAGGED, SENT\_TAGGED).

the virtual network and the according forwarding type (NOT\_

**SWS Item [ECUC\_EthSwt\_00026] Parameter Name** EthSwtVlanForwardingType

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_EthSwt\_00204] Parameter Name** EthSwtVlanMembershipPortRef **Parent Container** [EthSwtVlanMembershipPortRefEntry](#page-231-3)

**Type** Reference to [EthSwtPort](#page-181-1)

**Value Configuration Class**

**Range**

**Parent Container** [EthSwtVlanMembershipPortRefEntry](#page-231-3)

handled.

**Description** Reference to one port the VLAN shall be assigned to.

**Description** Defines how the message with a specific VLAN-ID at the referenced port shall be

ETHSWT\_NOT\_SENT The message with the specific VLAN Id shall not

ETHSWT\_SENT\_TAGGED The message with the specific VLAN Id shall be

ETHSWT\_SENT\_UNTAGGED The message with the specific VLAN Id shall be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

233 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-232-3"></span><span id="page-232-1"></span><span id="page-232-0"></span>be sent at the referenced port.

<span id="page-232-2"></span>sent with its VLAN Id at the referenced port.

<span id="page-232-4"></span>sent untagged at the referenced port.

ETHSWT\_NOT\_SENT: EcucEnumerationLiteralDef ETHSWT\_SENT\_UNTAGGED: EcucEnumerationLiteralDef ETHSWT\_SENT\_TAGGED: EcucEnumerationLiteralDef

EthSwtVlanMembershipPortRef: EcucReferenceDef

EthSwtMacForwardingTablePortRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 255

+destination

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+reference

EthSwtManagementPortRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+subContainer

+subContainer

+parameter

API will only target the partition it is called in.c*()*

minLength = 17 maxLength = 17

+parameter

EthSwtMacForwardingTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+subContainer

EthSwtVlanForwardingType: EcucEnumerationParamDef

+parameter

EthSwtVlanMembershipPortRefEntry: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 255

EthSwtPredefinedMacAddress: EcucStringParamDef

regularExpression = ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

+literal

+literal

+literal

+reference

EthSwtVlanMembershipId: EcucIntegerParamDef

**Figure 10.21: [EthSwtVlanMembershipPortRefEntry](#page-231-3)**

**[SWS\_EthSwt\_CONSTR\_00413]** dThe module will operate as an independent instance in each of the partitions (see [EthSwtEcucPartitionRef](#page-153-3)), means the called

**[SWS\_EthSwt\_CONSTR\_00411]** dThe ECUC partitions referenced by [EthSwtCon](#page-158-1)[figEcucPartitionRef](#page-158-1) shall be a subset of the ECUC partitions referenced by [Eth-](#page-153-3)

**[SWS\_EthSwt\_CONSTR\_00412]** d[EthSwtConfig](#page-157-3), EthCtrlConfig and EthTrcvConfig of one communication channel shall all reference the same ECUC parti-

234 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

min = 0 max = 4094

EthSwt: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

EthSwtVlanMembership: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 4095

+subContainer

<span id="page-233-0"></span>**10.2 Constraints**

[SwtEcucPartitionRef](#page-153-3).c*()*

tion.c*()*

**[SWS\_EthSwt\_CONSTR\_00438]** dIf [EthSwtEcucPartitionRef](#page-153-3) references one or more ECUC partitions, [EthSwtConfigEcucPartitionRef](#page-158-1) shall have a multiplicity

235 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

of one and reference one of these ECUC partitions as well.c*()*

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-235-1"></span>**A.1 Traceable item history of this document according to**

5

236 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

specification items do not appear as hyperlinks in the document.

**AUTOSAR Release R22-11**

<span id="page-235-2"></span>**A.1.1 Added Specification Items in R22-11**

<span id="page-235-0"></span>**A Change History**

**Number Heading**

[\[SWS\\_EthSwt\\_00455\]](#page-44-0) [\[SWS\\_EthSwt\\_00460\]](#page-46-1) [\[SWS\\_EthSwt\\_00461\]](#page-46-2) [\[SWS\\_EthSwt\\_00462\]](#page-47-2) [\[SWS\\_EthSwt\\_00463\]](#page-47-3) [\[SWS\\_EthSwt\\_00465\]](#page-35-0) [SWS\_EthSwt\_00466] [\[SWS\\_EthSwt\\_00467\]](#page-35-1) [\[SWS\\_EthSwt\\_00469\]](#page-35-2) [\[SWS\\_EthSwt\\_00471\]](#page-35-3) [\[SWS\\_EthSwt\\_00472\]](#page-36-0) [\[SWS\\_EthSwt\\_00475\]](#page-36-1) [\[SWS\\_EthSwt\\_00476\]](#page-37-0) [\[SWS\\_EthSwt\\_00477\]](#page-37-1) [\[SWS\\_EthSwt\\_00478\]](#page-37-2) [\[SWS\\_EthSwt\\_00479\]](#page-37-3) [\[SWS\\_EthSwt\\_00480\]](#page-38-0) [\[SWS\\_EthSwt\\_00481\]](#page-38-1) [\[SWS\\_EthSwt\\_00482\]](#page-38-2) [\[SWS\\_EthSwt\\_00483\]](#page-38-3) [\[SWS\\_EthSwt\\_00484\]](#page-38-4) [\[SWS\\_EthSwt\\_00486\]](#page-38-5) [\[SWS\\_EthSwt\\_00487\]](#page-39-1) [SWS\_EthSwt\_00490] [\[SWS\\_EthSwt\\_00491\]](#page-51-0) [\[SWS\\_EthSwt\\_00492\]](#page-51-1) [\[SWS\\_EthSwt\\_00493\]](#page-51-2)

4

5

237 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Number Heading**

[\[SWS\\_EthSwt\\_00494\]](#page-51-3) [\[SWS\\_EthSwt\\_91124\]](#page-116-1) [\[SWS\\_EthSwt\\_91125\]](#page-117-2) [\[SWS\\_EthSwt\\_91126\]](#page-118-2) [\[SWS\\_EthSwt\\_91127\]](#page-118-3) [\[SWS\\_EthSwt\\_91128\]](#page-120-2) [\[SWS\\_EthSwt\\_91129\]](#page-120-3) [\[SWS\\_EthSwt\\_91130\]](#page-121-1) [\[SWS\\_EthSwt\\_91131\]](#page-122-2) [\[SWS\\_EthSwt\\_91132\]](#page-123-1) [\[SWS\\_EthSwt\\_91133\]](#page-124-2) [\[SWS\\_EthSwt\\_91134\]](#page-124-3) [\[SWS\\_EthSwt\\_91135\]](#page-117-3) [\[SWS\\_EthSwt\\_91136\]](#page-119-1) [\[SWS\\_EthSwt\\_91137\]](#page-122-3) [\[SWS\\_EthSwt\\_91138\]](#page-125-2) [\[SWS\\_EthSwt\\_91139\]](#page-125-3)

[SWS\_EthSwt\_- CONSTR\_00450] [SWS\_EthSwt\_- CONSTR\_00451] [\[SWS\\_EthSwt\\_-](#page-32-1) [CONSTR\\_00452\]](#page-32-1) [\[SWS\\_EthSwt\\_-](#page-32-2) [CONSTR\\_00453\]](#page-32-2) [\[SWS\\_EthSwt\\_-](#page-32-3) [CONSTR\\_00454\]](#page-32-3) [SWS\_EthSwt\_- CONSTR\_00456] [\[SWS\\_EthSwt\\_-](#page-45-1) [CONSTR\\_00457\]](#page-45-1) [SWS\_EthSwt\_- CONSTR\_00458] [SWS\_EthSwt\_- CONSTR\_00459] [\[SWS\\_EthSwt\\_-](#page-34-1) [CONSTR\\_00464\]](#page-34-1) [\[SWS\\_EthSwt\\_-](#page-35-4) [CONSTR\\_00468\]](#page-35-4) [\[SWS\\_EthSwt\\_-](#page-35-5) [CONSTR\\_00470\]](#page-35-5)

4

**Table A.1: Added Specification Items in R22-11**

5

238 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Number Heading**

<span id="page-237-0"></span>**A.1.2 Changed Specification Items in R22-11**

**Number Heading**

[\[SWS\\_EthSwt\\_00001\]](#page-63-5) [\[SWS\\_EthSwt\\_00002\]](#page-67-2) [\[SWS\\_EthSwt\\_00006\]](#page-73-3) [\[SWS\\_EthSwt\\_00009\]](#page-63-1) [\[SWS\\_EthSwt\\_00018\]](#page-75-1) [\[SWS\\_EthSwt\\_00019\]](#page-75-2) [\[SWS\\_EthSwt\\_00023\]](#page-76-2) [\[SWS\\_EthSwt\\_00025\]](#page-76-3) [\[SWS\\_EthSwt\\_00026\]](#page-76-4) [\[SWS\\_EthSwt\\_00031\]](#page-77-3) [\[SWS\\_EthSwt\\_00032\]](#page-77-4) [\[SWS\\_EthSwt\\_00037\]](#page-79-3) [\[SWS\\_EthSwt\\_00038\]](#page-80-2) [\[SWS\\_EthSwt\\_00044\]](#page-80-3) [\[SWS\\_EthSwt\\_00045\]](#page-81-2) [\[SWS\\_EthSwt\\_00051\]](#page-81-3) [\[SWS\\_EthSwt\\_00052\]](#page-82-4) [\[SWS\\_EthSwt\\_00058\]](#page-94-2) [\[SWS\\_EthSwt\\_00060\]](#page-82-3)

[SWS\_EthSwt\_- CONSTR\_00473] [SWS\_EthSwt\_- CONSTR\_00474] [\[SWS\\_EthSwt\\_-](#page-38-6) [CONSTR\\_00485\]](#page-38-6) [SWS\_EthSwt\_- CONSTR\_00488] [\[SWS\\_EthSwt\\_-](#page-50-2) [CONSTR\\_00489\]](#page-50-2) [\[SWS\\_EthSwt\\_-](#page-55-1) [CONSTR\\_00495\]](#page-55-1) [SWS\_EthSwt\_- CONSTR\_00496]

4

5

239 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Number Heading**

[\[SWS\\_EthSwt\\_00061\]](#page-29-1) [\[SWS\\_EthSwt\\_00086\]](#page-90-3) [\[SWS\\_EthSwt\\_00087\]](#page-28-0) [\[SWS\\_EthSwt\\_00091\]](#page-91-3) [\[SWS\\_EthSwt\\_00092\]](#page-28-1) [\[SWS\\_EthSwt\\_00098\]](#page-130-0) [\[SWS\\_EthSwt\\_00106\]](#page-84-2) [\[SWS\\_EthSwt\\_00111\]](#page-83-2) [\[SWS\\_EthSwt\\_00114\]](#page-128-4) [\[SWS\\_EthSwt\\_00117\]](#page-131-3) [\[SWS\\_EthSwt\\_00118\]](#page-131-4) [\[SWS\\_EthSwt\\_00123\]](#page-68-4) [\[SWS\\_EthSwt\\_00125\]](#page-93-3) [\[SWS\\_EthSwt\\_00126\]](#page-93-4) [\[SWS\\_EthSwt\\_00127\]](#page-93-5) [\[SWS\\_EthSwt\\_00128\]](#page-93-2) [\[SWS\\_EthSwt\\_00132\]](#page-58-2) [\[SWS\\_EthSwt\\_00133\]](#page-55-0) [\[SWS\\_EthSwt\\_00134\]](#page-41-0) [\[SWS\\_EthSwt\\_00135\]](#page-42-0) [SWS\_EthSwt\_00136] [\[SWS\\_EthSwt\\_00154\]](#page-64-0) [\[SWS\\_EthSwt\\_00156\]](#page-63-2) [\[SWS\\_EthSwt\\_00157\]](#page-63-3) [SWS\_EthSwt\_00162] [\[SWS\\_EthSwt\\_00164\]](#page-63-4) [\[SWS\\_EthSwt\\_00165\]](#page-68-3) [\[SWS\\_EthSwt\\_00172\]](#page-89-3) [\[SWS\\_EthSwt\\_00173\]](#page-90-4) [\[SWS\\_EthSwt\\_00178\]](#page-34-0) [\[SWS\\_EthSwt\\_00179\]](#page-45-0) [\[SWS\\_EthSwt\\_00180\]](#page-23-5) [SWS\_EthSwt\_00181] [\[SWS\\_EthSwt\\_00182\]](#page-91-4) [\[SWS\\_EthSwt\\_00183\]](#page-92-2) [\[SWS\\_EthSwt\\_00187\]](#page-92-3) [\[SWS\\_EthSwt\\_00188\]](#page-92-4) [\[SWS\\_EthSwt\\_00193\]](#page-128-6) [\[SWS\\_EthSwt\\_00194\]](#page-128-7)

4

5

240 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Number Heading**

[\[SWS\\_EthSwt\\_00196\]](#page-93-6) [\[SWS\\_EthSwt\\_00197\]](#page-83-3) [\[SWS\\_EthSwt\\_00198\]](#page-84-3) [\[SWS\\_EthSwt\\_00199\]](#page-85-3) [\[SWS\\_EthSwt\\_00203\]](#page-131-5) [\[SWS\\_EthSwt\\_00204\]](#page-132-2) [\[SWS\\_EthSwt\\_00206\]](#page-86-3) [\[SWS\\_EthSwt\\_00211\]](#page-87-3) [\[SWS\\_EthSwt\\_00212\]](#page-87-4) [\[SWS\\_EthSwt\\_00216\]](#page-88-4) [\[SWS\\_EthSwt\\_00217\]](#page-88-3) [\[SWS\\_EthSwt\\_00221\]](#page-89-5) [\[SWS\\_EthSwt\\_00222\]](#page-89-4) [\[SWS\\_EthSwt\\_00226\]](#page-25-3) [\[SWS\\_EthSwt\\_00227\]](#page-69-3) [\[SWS\\_EthSwt\\_00228\]](#page-83-4) [\[SWS\\_EthSwt\\_00231\]](#page-84-4) [\[SWS\\_EthSwt\\_00233\]](#page-33-1) [\[SWS\\_EthSwt\\_00234\]](#page-56-0) [\[SWS\\_EthSwt\\_00235\]](#page-83-5) [\[SWS\\_EthSwt\\_00240\]](#page-59-0) [\[SWS\\_EthSwt\\_00241\]](#page-59-1) [\[SWS\\_EthSwt\\_00242\]](#page-59-2) [\[SWS\\_EthSwt\\_00243\]](#page-60-2) [\[SWS\\_EthSwt\\_00245\]](#page-60-3) [\[SWS\\_EthSwt\\_00372\]](#page-85-4) [\[SWS\\_EthSwt\\_00373\]](#page-86-4) [\[SWS\\_EthSwt\\_00378\]](#page-60-4) [\[SWS\\_EthSwt\\_00398\]](#page-75-3) [\[SWS\\_EthSwt\\_00416\]](#page-24-1) [\[SWS\\_EthSwt\\_00417\]](#page-24-2) [\[SWS\\_EthSwt\\_00418\]](#page-24-3) [\[SWS\\_EthSwt\\_00419\]](#page-24-4) [\[SWS\\_EthSwt\\_00420\]](#page-24-5) [\[SWS\\_EthSwt\\_00430\]](#page-115-3) [\[SWS\\_EthSwt\\_00431\]](#page-115-4) [\[SWS\\_EthSwt\\_00434\]](#page-65-6) [\[SWS\\_EthSwt\\_00440\]](#page-78-4) [\[SWS\\_EthSwt\\_91000\]](#page-86-5)

4

5

241 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Number Heading**

[\[SWS\\_EthSwt\\_91001\]](#page-85-5) [\[SWS\\_EthSwt\\_91002\]](#page-69-5) [\[SWS\\_EthSwt\\_91003\]](#page-78-5) [\[SWS\\_EthSwt\\_91004\]](#page-94-5) [\[SWS\\_EthSwt\\_91005\]](#page-95-2) [\[SWS\\_EthSwt\\_91006\]](#page-96-3) [\[SWS\\_EthSwt\\_91007\]](#page-97-3) [\[SWS\\_EthSwt\\_91008\]](#page-97-4) [\[SWS\\_EthSwt\\_91009\]](#page-98-3) [\[SWS\\_EthSwt\\_91010\]](#page-99-3) [\[SWS\\_EthSwt\\_91011\]](#page-110-4) [\[SWS\\_EthSwt\\_91012\]](#page-100-3) [\[SWS\\_EthSwt\\_91013\]](#page-101-4) [\[SWS\\_EthSwt\\_91014\]](#page-101-3) [\[SWS\\_EthSwt\\_91015\]](#page-102-4) [\[SWS\\_EthSwt\\_91016\]](#page-103-4) [\[SWS\\_EthSwt\\_91017\]](#page-69-4) [\[SWS\\_EthSwt\\_91018\]](#page-104-4) [\[SWS\\_EthSwt\\_91019\]](#page-105-3) [\[SWS\\_EthSwt\\_91020\]](#page-71-2) [\[SWS\\_EthSwt\\_91021\]](#page-106-5) [\[SWS\\_EthSwt\\_91022\]](#page-107-3) [\[SWS\\_EthSwt\\_91023\]](#page-109-4) [\[SWS\\_EthSwt\\_91024\]](#page-109-5) [\[SWS\\_EthSwt\\_91025\]](#page-111-3) [\[SWS\\_EthSwt\\_91028\]](#page-99-4) [\[SWS\\_EthSwt\\_91029\]](#page-108-5) [\[SWS\\_EthSwt\\_91030\]](#page-112-3) [\[SWS\\_EthSwt\\_91031\]](#page-112-4) [\[SWS\\_EthSwt\\_91032\]](#page-132-3) [\[SWS\\_EthSwt\\_91033\]](#page-71-5) [\[SWS\\_EthSwt\\_91034\]](#page-106-8) [\[SWS\\_EthSwt\\_91035\]](#page-72-4) [\[SWS\\_EthSwt\\_91036\]](#page-73-7) [\[SWS\\_EthSwt\\_91037\]](#page-72-5) [\[SWS\\_EthSwt\\_91038\]](#page-115-5) [\[SWS\\_EthSwt\\_91039\]](#page-115-6) [\[SWS\\_EthSwt\\_91040\]](#page-78-3) [\[SWS\\_EthSwt\\_91050\]](#page-114-2)

4

**Table A.2: Changed Specification Items in R22-11**

<span id="page-241-4"></span>**A.2 Traceable item history of this document according to**

5

242 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Number Heading**

<span id="page-241-0"></span>**A.1.3 Deleted Specification Items in R22-11**

<span id="page-241-1"></span>**A.1.4 Added Constraints in R22-11**

<span id="page-241-2"></span>**A.1.5 Changed Constraints in R22-11**

<span id="page-241-3"></span>**A.1.6 Deleted Constraints in R22-11**

**AUTOSAR Release R23-11**

<span id="page-241-5"></span>**A.2.1 Added Specification Items in R23-11**

**Number Heading**

[\[SWS\\_EthSwt\\_00163\]](#page-29-2) [\[SWS\\_EthSwt\\_00450\]](#page-41-1) [\[SWS\\_EthSwt\\_00451\]](#page-42-1) [\[SWS\\_EthSwt\\_00456\]](#page-45-4) [\[SWS\\_EthSwt\\_00459\]](#page-46-3) [\[SWS\\_EthSwt\\_00500\]](#page-52-1) [\[SWS\\_EthSwt\\_00501\]](#page-53-2)

[\[SWS\\_EthSwt\\_91104\]](#page-129-5) [\[SWS\\_EthSwt\\_91123\]](#page-113-3)

none

none

none

none

4

[\[SWS\\_EthSwt\\_91041\]](#page-127-2) Definition of API function EthSwt\_SetStreamHandleIdxConfiguration [\[SWS\\_EthSwt\\_91042\]](#page-127-3) Definition of API function EthSwt\_GetStreamHandleIdxStatistics

**Table A.3: Added Specification Items in R23-11**

5

243 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[\[SWS\\_EthSwt\\_91043\]](#page-126-1) Definition of API function EthSwt\_ExtractStreamHandleIdx

[\[SWS\\_EthSwt\\_00002\]](#page-67-2) Definition of imported datatypes of module EthSwt

<span id="page-242-0"></span>**A.2.2 Changed Specification Items in R23-11**

**Number Heading**

[\[SWS\\_EthSwt\\_00016\]](#page-74-3) [\[SWS\\_EthSwt\\_00133\]](#page-55-0) [\[SWS\\_EthSwt\\_00179\]](#page-45-0) [\[SWS\\_EthSwt\\_00455\]](#page-44-0) [\[SWS\\_EthSwt\\_00465\]](#page-35-0) [\[SWS\\_EthSwt\\_00467\]](#page-35-1) [\[SWS\\_EthSwt\\_00469\]](#page-35-2) [\[SWS\\_EthSwt\\_00471\]](#page-35-3) [\[SWS\\_EthSwt\\_00472\]](#page-36-0) [\[SWS\\_EthSwt\\_00475\]](#page-36-1) [\[SWS\\_EthSwt\\_00476\]](#page-37-0)

**Number Heading**

[\[SWS\\_EthSwt\\_00502\]](#page-53-3) [\[SWS\\_EthSwt\\_00503\]](#page-53-1) [\[SWS\\_EthSwt\\_00504\]](#page-53-4) [\[SWS\\_EthSwt\\_00601\]](#page-40-0) [\[SWS\\_EthSwt\\_00602\]](#page-48-0) [\[SWS\\_EthSwt\\_00604\]](#page-48-1) [\[SWS\\_EthSwt\\_00605\]](#page-49-0) [\[SWS\\_EthSwt\\_00606\]](#page-49-1) [\[SWS\\_EthSwt\\_00607\]](#page-50-0) [\[SWS\\_EthSwt\\_00608\]](#page-50-1) [\[SWS\\_EthSwt\\_00609\]](#page-51-4) [\[SWS\\_EthSwt\\_00610\]](#page-39-2) [\[SWS\\_EthSwt\\_00611\]](#page-32-0) [\[SWS\\_EthSwt\\_00612\]](#page-33-2) [\[SWS\\_EthSwt\\_00613\]](#page-58-3) [\[SWS\\_EthSwt\\_00614\]](#page-34-2)

4

**Table A.4: Changed Specification Items in R23-11**

**Table A.5: Deleted Specification Items in R23-11**

**Table A.6: Added Constraints in R23-11**

5

244 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Number Heading**

**Number Heading**

<span id="page-243-1"></span>**A.2.4 Added Constraints in R23-11**

<span id="page-243-2"></span>**A.2.5 Changed Constraints in R23-11**

**Number Heading**

**Number Heading**

[\[SWS\\_-](#page-48-2) [EthSwt\\_-](#page-48-2) [CONSTR\\_-](#page-48-2) [00602\]](#page-48-2) [\[SWS\\_-](#page-49-2) [EthSwt\\_-](#page-49-2) [CONSTR\\_-](#page-49-2) [00603\]](#page-49-2)

[\[SWS\\_-](#page-32-2) [EthSwt\\_-](#page-32-2) [CONSTR\\_-](#page-32-2) [00453\]](#page-32-2)

<span id="page-243-0"></span>**A.2.3 Deleted Specification Items in R23-11**

[\[SWS\\_EthSwt\\_00478\]](#page-37-2) [\[SWS\\_EthSwt\\_00493\]](#page-51-2)

[SWS\_EthSwt\_00136] [SWS\_EthSwt\_00162] [SWS\_EthSwt\_00181] [SWS\_EthSwt\_00466] [SWS\_EthSwt\_00490]

4

**Table A.7: Changed Constraints in R23-11**

5

245 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Number Heading**

<span id="page-244-0"></span>**A.2.6 Deleted Constraints in R23-11**

**Number Heading**

[SWS\_- EthSwt\_- CONSTR\_- 00450] [SWS\_- EthSwt\_- CONSTR\_- 00451] [SWS\_- EthSwt\_- CONSTR\_- 00456] [SWS\_- EthSwt\_- CONSTR\_- 00458] [SWS\_- EthSwt\_- CONSTR\_- 00459] [SWS\_- EthSwt\_- CONSTR\_- 00473]

[\[SWS\\_-](#page-32-3) [EthSwt\\_-](#page-32-3) [CONSTR\\_-](#page-32-3) [00454\]](#page-32-3) [\[SWS\\_-](#page-34-1) [EthSwt\\_-](#page-34-1) [CONSTR\\_-](#page-34-1) [00464\]](#page-34-1) [\[SWS\\_-](#page-35-4) [EthSwt\\_-](#page-35-4) [CONSTR\\_-](#page-35-4) [00468\]](#page-35-4)

4

**Table A.8: Deleted Constraints in R23-11**

246 of 246 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Number Heading**

[SWS\_- EthSwt\_- CONSTR\_- 00474] [SWS\_- EthSwt\_- CONSTR\_- 00488] [SWS\_- EthSwt\_- CONSTR\_- 00496]