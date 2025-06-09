• Added shared and independent VLAN

• Added frame preemption support

• Added multi-gigabit interface support

• Interaction with the Firewall module

communication with TSN) incorporated

• Remodel EthSwtPort MAC address and

• Clarified return values and development

EthSwtMgmtInfoIndicationTimeout

learning modes

• Added MMD support

added

errors

5

1 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

• Removed

VLAN definition

• Implemented MACSec

related requirements

• Implemented Derterministic Communication with TSN

• Added 10BASE-T1S support

• Concept 710 (Deterministic

<span id="page-0-0"></span>**Document Title** Specification of Ethernet Switch Driver

**Document Change History**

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

2 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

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

3 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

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

4 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-10-0) 11

[2 Acronyms, abbreviations and definitons](#page-11-0) 12

[3 Related documentation](#page-13-0) 14

[4 Constraints and assumptions](#page-15-0) 16

[5 Dependencies to other modules](#page-18-0) 19

[6 Requirements Tracing](#page-19-0) 20

[7 Functional specification](#page-24-0) 25

[7.1 Ethernet BSW stack](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.1.1 Indexing scheme](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.1.2 Ethernet Switch Port Mirroring](#page-26-0) . . . . . . . . . . . . . . . . . 27 [7.1.3 State Handling](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.1.4 Handling of cable diagnostic](#page-28-0) . . . . . . . . . . . . . . . . . . 29 [7.1.5 Support of frame preemption](#page-28-1) . . . . . . . . . . . . . . . . . . 29 [7.1.6 Interaction with the Firewall module](#page-29-0) . . . . . . . . . . . . . . 30 [7.1.7 Functional Description](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . 33 [7.1.7.1 Learning Phase at Start-up](#page-32-1) . . . . . . . . . . . . . . 33 [7.1.7.2 Frame forwarding process](#page-38-0) . . . . . . . . . . . . . . . 39

> [7.1.7.2.1 Ensure VLAN-ID and priority availability](#page-40-0) . . . . 41 [7.1.7.2.2 Priority-Code-Point-Regeneration](#page-43-0) . . . . . . . 44 [7.1.7.2.3 Stream identification](#page-44-0) . . . . . . . . . . . . . . . 45 [7.1.7.2.4 Ingress filtering](#page-51-0) . . . . . . . . . . . . . . . . . 52 [7.1.7.2.5 Frame filtering](#page-56-0) . . . . . . . . . . . . . . . . . . 57 [7.1.7.2.6 Egress filtering](#page-57-0) . . . . . . . . . . . . . . . . . . 58 [7.1.7.2.7 Per-stream filtering and policing](#page-58-0) . . . . . . . . 59 [7.1.7.2.8 Queueing frames](#page-64-0) . . . . . . . . . . . . . . . . 65 [7.1.7.2.9 Shapers and transmission selection](#page-69-0) . . . . . . 70 [7.1.7.2.10 Transmission on the network](#page-80-0) . . . . . . . . . . 81

[7.1.7.3 Switch Management support](#page-80-1) . . . . . . . . . . . . . 81

5 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[3.1 Input documents & related standards and norms](#page-13-1) . . . . . . . . . . . . 14 [3.2 Related specification](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[4.1 Constraints](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.2 Assumptions](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.3 Applicability to car domains](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . 18

[2.1 Acronyms and abbreviations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2 Definitions](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2.1 Ethernet packet](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2.2 Ethernet frame](#page-11-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2.3 Stream](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.2.4 Stream identification](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . 13

**Contents**

[7.1.7.4 Global Time support](#page-82-0) . . . . . . . . . . . . . . . . . . 83

[7.1.7.6 Verification of Configuration](#page-83-0) . . . . . . . . . . . . . . 84 [7.1.7.7 Testing and Diagnostic of Switch Ports](#page-84-0) . . . . . . . . 85 [7.1.7.8 Low Power Mode Support](#page-84-1) . . . . . . . . . . . . . . . 85

[are connected via uplink ports](#page-82-1) . . . . . . . . . . . . . 83

[7.1.7.5 Counter synchronization of Ethernet switches which](#page-82-1)

[7.2 Error Classifications](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 86 [7.2.1 Development Errors](#page-85-1) . . . . . . . . . . . . . . . . . . . . . . . 86 [7.2.2 Runtime Errors](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [7.2.3 Transient Faults](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . . . . 89 [7.2.4 Production Errors](#page-88-2) . . . . . . . . . . . . . . . . . . . . . . . . 89 [7.2.5 Extended Production Errors](#page-88-3) . . . . . . . . . . . . . . . . . . . 89

[8 API specification](#page-90-0) 91

6 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[8.1 Imported types](#page-90-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [8.2 Type definitions](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [8.2.1 EthSwt\\_StateType](#page-91-1) . . . . . . . . . . . . . . . . . . . . . . . . 92 [8.2.2 EthSwt\\_ConfigType](#page-91-2) . . . . . . . . . . . . . . . . . . . . . . . 92 [8.2.3 EthSwt\\_MacLearningType](#page-92-0) . . . . . . . . . . . . . . . . . . . 93 [8.2.4 EthSwt\\_MgmtInfoType](#page-92-1) . . . . . . . . . . . . . . . . . . . . . 93 [8.2.5 EthSwt\\_PortMirrorCfgType](#page-93-0) . . . . . . . . . . . . . . . . . . . 94 [8.2.6 EthSwt\\_PortMirrorStateType](#page-95-0) . . . . . . . . . . . . . . . . . . 96 [8.2.7 EthSwt\\_ReturnType](#page-95-1) . . . . . . . . . . . . . . . . . . . . . . . 96 [8.2.8 EthSwt\\_MgmtOwner](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . 97 [8.2.9 EthSwt\\_Mgmt\\_ObjectType](#page-96-1) . . . . . . . . . . . . . . . . . . . 97 [8.2.10 EthSwt\\_MgmtObjectValidType](#page-97-0) . . . . . . . . . . . . . . . . . 98 [8.3 Function definitions](#page-97-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 98 [8.3.1 EthSwt\\_Init](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 99 [8.3.2 EthSwt\\_SetSwitchPortMode](#page-100-0) . . . . . . . . . . . . . . . . . . 101 [8.3.3 EthSwt\\_GetSwitchPortMode](#page-101-0) . . . . . . . . . . . . . . . . . . 102 [8.3.4 EthSwt\\_StartSwitchPortAutoNegotiation](#page-103-0) . . . . . . . . . . . . 104 [8.3.5 EthSwt\\_CheckWakeup](#page-104-0) . . . . . . . . . . . . . . . . . . . . . 105 [8.3.6 EthSwt\\_GetSwitchPortWakeupReason](#page-105-0) . . . . . . . . . . . . 106 [8.3.7 EthSwt\\_GetLinkState](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . 107 [8.3.8 EthSwt\\_GetBaudRate](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . 108 [8.3.9 EthSwt\\_GetDuplexMode](#page-108-0) . . . . . . . . . . . . . . . . . . . . 109 [8.3.10 EthSwt\\_GetPortMacAddr](#page-109-0) . . . . . . . . . . . . . . . . . . . . 110 [8.3.11 EthSwt\\_GetPortMacAddrVlan](#page-110-0) . . . . . . . . . . . . . . . . . 111 [8.3.12 EthSwt\\_GetArlTable](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . 114 [8.3.13 EthSwt\\_GetCounterValues](#page-114-0) . . . . . . . . . . . . . . . . . . . 115 [8.3.14 EthSwt\\_GetRxStats](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . 116 [8.3.15 EthSwt\\_GetTxStats](#page-116-0) . . . . . . . . . . . . . . . . . . . . . . . 117 [8.3.16 EthSwt\\_GetTxErrorCounterValues](#page-117-0) . . . . . . . . . . . . . . . 118 [8.3.17 EthSwt\\_GetSwitchReg](#page-118-0) . . . . . . . . . . . . . . . . . . . . . 119 [8.3.18 EthSwt\\_SetSwitchReg](#page-119-0) . . . . . . . . . . . . . . . . . . . . . 120 [8.3.19 EthSwt\\_ReadTrcvRegister](#page-120-0) . . . . . . . . . . . . . . . . . . . 121

[8.3.20 EthSwt\\_WriteTrcvRegister](#page-121-0) . . . . . . . . . . . . . . . . . . . 122 [8.3.21 EthSwt\\_ReadMmd](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . . 123 [8.3.22 EthSwt\\_WriteMmd](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . . . 124 [8.3.23 EthSwt\\_EnableVlan](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . 125 [8.3.24 EthSwt\\_StoreConfiguration](#page-125-0) . . . . . . . . . . . . . . . . . . . 126 [8.3.25 EthSwt\\_ResetConfiguration](#page-125-1) . . . . . . . . . . . . . . . . . . . 126 [8.3.26 EthSwt\\_SetMacLearningMode](#page-126-0) . . . . . . . . . . . . . . . . . 127 [8.3.27 EthSwt\\_GetMacLearningMode](#page-127-0) . . . . . . . . . . . . . . . . . 128 [8.3.28 EthSwt\\_NvmSingleBlockCallback](#page-128-0) . . . . . . . . . . . . . . . 129 [8.3.29 EthSwt\\_GetVersionInfo](#page-130-0) . . . . . . . . . . . . . . . . . . . . . 131 [8.3.30 EthSwt\\_EthRxProcessFrame](#page-130-1) . . . . . . . . . . . . . . . . . . 131 [8.3.31 EthSwt\\_EthRxFinishedIndication](#page-131-0) . . . . . . . . . . . . . . . . 132 [8.3.32 EthSwt\\_EthTxPrepareFrame](#page-132-0) . . . . . . . . . . . . . . . . . . 133 [8.3.33 EthSwt\\_EthTxAdaptBufferLength](#page-133-0) . . . . . . . . . . . . . . . 134 [8.3.34 EthSwt\\_SetMgmtInfo](#page-134-0) . . . . . . . . . . . . . . . . . . . . . . 135 [8.3.35 EthSwt\\_EthTxProcessFrame](#page-135-0) . . . . . . . . . . . . . . . . . . 136 [8.3.36 EthSwt\\_EthTxFinishedIndication](#page-136-0) . . . . . . . . . . . . . . . . 137 [8.3.37 EthSwt\\_PortEnableTimeStamp](#page-137-0) . . . . . . . . . . . . . . . . . 138 [8.3.38 EthSwt\\_VerifyConfig](#page-138-0) . . . . . . . . . . . . . . . . . . . . . . . 139 [8.3.39 EthSwt\\_SetForwardingMode](#page-138-1) . . . . . . . . . . . . . . . . . . 139 [8.3.40 EthSwt\\_GetPortSignalQuality](#page-139-0) . . . . . . . . . . . . . . . . . . 140 [8.3.41 EthSwt\\_GetPortIdentifier](#page-140-0) . . . . . . . . . . . . . . . . . . . . 141 [8.3.42 EthSwt\\_GetSwitchIdentifier](#page-141-0) . . . . . . . . . . . . . . . . . . . 142 [8.3.43 EthSwt\\_WritePortMirrorConfiguration](#page-142-0) . . . . . . . . . . . . . 143 [8.3.44 EthSwt\\_ReadPortMirrorConfiguration](#page-144-0) . . . . . . . . . . . . . 145 [8.3.45 EthSwt\\_DeletePortMirrorConfiguration](#page-145-0) . . . . . . . . . . . . 146 [8.3.46 EthSwt\\_GetPortMirrorState](#page-146-0) . . . . . . . . . . . . . . . . . . . 147 [8.3.47 EthSwt\\_SetPortMirrorState](#page-147-0) . . . . . . . . . . . . . . . . . . . 148 [8.3.48 EthSwt\\_SetPortTestMode](#page-148-0) . . . . . . . . . . . . . . . . . . . . 149 [8.3.49 EthSwt\\_SetPortLoopbackMode](#page-149-0) . . . . . . . . . . . . . . . . 150 [8.3.50 EthSwt\\_SetPortTxMode](#page-150-0) . . . . . . . . . . . . . . . . . . . . . 151 [8.3.51 EthSwt\\_RunPortCableDiagnostic](#page-151-0) . . . . . . . . . . . . . . . 152 [8.3.52 EthSwt\\_GetPortCableDiagnosticsResult](#page-151-1) . . . . . . . . . . . 152 [8.3.53 EthSwt\\_GetCfgDataRaw](#page-153-0) . . . . . . . . . . . . . . . . . . . . 154 [8.3.54 EthSwt\\_GetCfgDataInfo](#page-154-0) . . . . . . . . . . . . . . . . . . . . . 155 [8.3.55 EthSwt\\_PortLinkStateRequest](#page-155-0) . . . . . . . . . . . . . . . . . 156 [8.3.56 EthSwt\\_GetMaxQueueBufferFillLevel](#page-156-0) . . . . . . . . . . . . . 157 [8.3.57 EthSwt\\_GetRxMgmtObject](#page-157-0) . . . . . . . . . . . . . . . . . . . 158 [8.3.58 EthSwt\\_GetTxMgmtObject](#page-157-1) . . . . . . . . . . . . . . . . . . . 158 [8.3.59 EthSwt\\_MacSecUpdateSecY](#page-158-0) . . . . . . . . . . . . . . . . . . 159 [8.3.60 EthSwt\\_MacSecUpdateSecYNotification](#page-159-0) . . . . . . . . . . . 160 [8.3.61 EthSwt\\_MacSecInitRxSc](#page-159-1) . . . . . . . . . . . . . . . . . . . . 160 [8.3.62 EthSwt\\_MacSecResetRxSc](#page-160-0) . . . . . . . . . . . . . . . . . . 161 [8.3.63 EthSwt\\_MacSecAddTxSa](#page-161-0) . . . . . . . . . . . . . . . . . . . . 162 [8.3.64 EthSwt\\_MacSecAddTxSaNotification](#page-162-0) . . . . . . . . . . . . . 163 [8.3.65 EthSwt\\_MacSecUpdateTxSa](#page-162-1) . . . . . . . . . . . . . . . . . . 163

7 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[8.3.66 EthSwt\\_MacSecDeleteTxSa](#page-163-0) . . . . . . . . . . . . . . . . . . 164 [8.3.67 EthSwt\\_MacSecAddRxSa](#page-164-0) . . . . . . . . . . . . . . . . . . . 165 [8.3.68 EthSwt\\_MacSecAddRxSaNotification](#page-165-0) . . . . . . . . . . . . . 166 [8.3.69 EthSwt\\_MacSecUpdateRxSa](#page-165-1) . . . . . . . . . . . . . . . . . . 166 [8.3.70 EthSwt\\_MacSecDeleteRxSa](#page-166-0) . . . . . . . . . . . . . . . . . . 167 [8.3.71 EthSwt\\_MacSecGetTxSaNextPn](#page-167-0) . . . . . . . . . . . . . . . . 168 [8.3.72 EthSwt\\_MacSecGetMacSecStatistics](#page-168-0) . . . . . . . . . . . . . 169 [8.3.73 EthSwt\\_MacSecGetMacSecStatisticsNotification](#page-168-1) . . . . . . . 169 [8.3.74 EthSwt\\_MacSecSetControlledPortEnabled](#page-169-0) . . . . . . . . . . 170 [8.3.75 EthSwt\\_ExtractStreamHandleIdx](#page-170-0) . . . . . . . . . . . . . . . . 171 [8.3.76 EthSwt\\_GetStreamHandleIdxStatistics](#page-170-1) . . . . . . . . . . . . 171 [8.3.77 EthSwt\\_SetStreamState](#page-171-0) . . . . . . . . . . . . . . . . . . . . 172 [8.4 Callback notifications](#page-172-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 173 [8.4.1 EthSwtPersistentConfigurationResultCallback](#page-172-1) . . . . . . . . 173 [8.5 Scheduled functions](#page-173-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 174 [8.5.1 EthSwt\\_MainFunction](#page-173-1) . . . . . . . . . . . . . . . . . . . . . . 174 [8.5.2 EthSwt\\_BackgroundTask](#page-173-2) . . . . . . . . . . . . . . . . . . . . 174 [8.6 Expected interfaces](#page-174-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 175 [8.6.1 Mandatory Interfaces](#page-174-1) . . . . . . . . . . . . . . . . . . . . . . 175 [8.6.2 Optional Interfaces](#page-174-2) . . . . . . . . . . . . . . . . . . . . . . . . 175 [8.6.3 Configurable interfaces](#page-175-0) . . . . . . . . . . . . . . . . . . . . . 176 [8.6.3.1 <EthSwtLinkDownCallout>](#page-176-0) . . . . . . . . . . . . . . 177 [8.6.3.2 <EthSwtLinkUpCallout>](#page-176-1) . . . . . . . . . . . . . . . . 177 [8.6.3.3 <GetCfgDataRawDone>](#page-177-0) . . . . . . . . . . . . . . . . 178

[8.7 Service Interfaces](#page-178-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 179

[9.1 Switch Management support](#page-180-0) . . . . . . . . . . . . . . . . . . . . . . . . 181

[10.1 Containers and configuration parameters](#page-182-1) . . . . . . . . . . . . . . . . . 183 [10.1.1 EthSwt](#page-182-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 183 [10.1.2 EthSwtGeneral](#page-184-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 185 [10.1.3 EthSwtConfig](#page-210-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 211 [10.1.4 EthSwtAtsGroupInstanceTable](#page-216-0) . . . . . . . . . . . . . . . . . 217 [10.1.5 EthSwtAtsGroupInstanceEntry](#page-217-0) . . . . . . . . . . . . . . . . . 218 [10.1.6 EthSwtDemEventParameterRefs](#page-218-0) . . . . . . . . . . . . . . . . 219 [10.1.7 EthSwtMacForwardingTable](#page-219-0) . . . . . . . . . . . . . . . . . . 220 [10.1.8 EthSwtNvm](#page-221-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 222 [10.1.9 EthSwtPSCM](#page-223-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 224 [10.1.10 EthSwtAtsInstanceTable](#page-224-0) . . . . . . . . . . . . . . . . . . . . 225 [10.1.11 EthSwtAtsInstanceEntry](#page-225-0) . . . . . . . . . . . . . . . . . . . . 226 [10.1.12 EthSwtPSFP](#page-227-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 228 [10.1.13 EthSwtFilterMaxSduSizeTable](#page-229-0) . . . . . . . . . . . . . . . . . 230 [10.1.14 EthSwtFilterMaxSduSizeEntry](#page-229-1) . . . . . . . . . . . . . . . . . 230 [10.1.15 EthSwtFlowMeteringTable](#page-231-0) . . . . . . . . . . . . . . . . . . . 232 [10.1.16 EthSwtFlowMeteringEntry](#page-231-1) . . . . . . . . . . . . . . . . . . . 232

[9 Sequence diagrams](#page-179-0) 180

[10 Configuration specification](#page-182-0) 183

8 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[10.1.17 EthSwtStreamFilterTable](#page-236-0) . . . . . . . . . . . . . . . . . . . . 237 [10.1.18 EthSwtStreamFilterEntry](#page-236-1) . . . . . . . . . . . . . . . . . . . . 237 [10.1.19 EthSwtAssignedStreamHandle](#page-241-0) . . . . . . . . . . . . . . . . . 242 [10.1.20 EthSwtStreamGateTable](#page-243-0) . . . . . . . . . . . . . . . . . . . . 244 [10.1.21 EthSwtStreamGateEntry](#page-244-0) . . . . . . . . . . . . . . . . . . . . 245 [10.1.22 EthSwtPort](#page-245-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 246 [10.1.23 EthSwtPortEgress](#page-254-0) . . . . . . . . . . . . . . . . . . . . . . . . 255 [10.1.24 EthSwtPortPriorityToTrafficClassAssignment](#page-259-0) . . . . . . . . . 260 [10.1.25 EthSwtPortEgressScheduler](#page-261-0) . . . . . . . . . . . . . . . . . . 262 [10.1.26 EthSwtPortEgressSchedulerPredecessor](#page-262-0) . . . . . . . . . . . 263 [10.1.27 EthSwtPortFifo](#page-263-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 264 [10.1.28 EthSwtPortQueue](#page-266-0) . . . . . . . . . . . . . . . . . . . . . . . . 267 [10.1.29 EthSwtPortEgressQueueTransmissionSelection](#page-269-0) . . . . . . . 270 [10.1.30 EthSwtPortEgressQueueTransmissionSelectionCBSConfig](#page-270-0) . 271 [10.1.31 EthSwtPortEgressQueueTransmissionSelectionETSConfig](#page-273-0) . 274 [10.1.32 EthSwtPortShaper](#page-275-0) . . . . . . . . . . . . . . . . . . . . . . . . 276 [10.1.33 EthSwtPortIngress](#page-276-0) . . . . . . . . . . . . . . . . . . . . . . . . 277 [10.1.34 EthSwtPortIngressScheduler](#page-281-0) . . . . . . . . . . . . . . . . . . 282 [10.1.35 EthSwtPortIngressVlanTranslationTable](#page-281-1) . . . . . . . . . . . . 282 [10.1.36 EthSwtPortIngressVlanTranslationTableEntry](#page-282-0) . . . . . . . . . 283 [10.1.37 EthSwtPortPolicer](#page-284-0) . . . . . . . . . . . . . . . . . . . . . . . . 285 [10.1.38 EthSwtPortPriorityRegeneration](#page-288-0) . . . . . . . . . . . . . . . . 289 [10.1.39 EthSwtSpi](#page-289-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 290 [10.1.40 EthSwtSpiSequence](#page-290-0) . . . . . . . . . . . . . . . . . . . . . . . 291 [10.1.41 EthSwtStreamIdentificationTable](#page-292-0) . . . . . . . . . . . . . . . . 293 [10.1.42 EthSwtStreamIdentificationEntry](#page-294-0) . . . . . . . . . . . . . . . . 295 [10.1.43 EthSwtStreamFilterAction](#page-296-0) . . . . . . . . . . . . . . . . . . . . 297 [10.1.44 EthSwtStreamFilterActionDestinationPortModification](#page-298-0) . . . . 299 [10.1.45 EthSwtStreamFilterActionVlanModification](#page-300-0) . . . . . . . . . . 301 [10.1.46 EthSwtStreamFilterRule](#page-301-0) . . . . . . . . . . . . . . . . . . . . . 302 [10.1.47 EthSwtStreamFilterIPDestAddress](#page-306-0) . . . . . . . . . . . . . . . 307 [10.1.48 EthSwtStreamFilterIPSrcAddress](#page-307-0) . . . . . . . . . . . . . . . 308 [10.1.49 EthSwtStreamFilterMACDestAddress](#page-308-0) . . . . . . . . . . . . . 309 [10.1.50 EthSwtStreamFilterMACSrcAddress](#page-310-0) . . . . . . . . . . . . . . 311 [10.1.51 EthSwtStreamFilterTcpDestPort](#page-310-1) . . . . . . . . . . . . . . . . 311 [10.1.52 EthSwtStreamFilterTcpSrcPort](#page-312-0) . . . . . . . . . . . . . . . . . 313 [10.1.53 EthSwtStreamFilterUdpDestPort](#page-313-0) . . . . . . . . . . . . . . . . 314 [10.1.54 EthSwtStreamFilterUdpSrcPort](#page-314-0) . . . . . . . . . . . . . . . . . 315 [10.1.55 EthSwtStreamFilterIEEE1722StreamId](#page-314-1) . . . . . . . . . . . . 315 [10.1.56 EthSwtUnknownMacDestAddressConfig](#page-316-0) . . . . . . . . . . . 317 [10.1.57 EthSwtVlanMembership](#page-318-0) . . . . . . . . . . . . . . . . . . . . . 319 [10.1.58 EthSwtVlanMembershipPortRefEntry](#page-319-0) . . . . . . . . . . . . . 320 [10.2 Constraints](#page-322-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 323

[A Change History](#page-323-0) 324

9 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-323-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-329-4)

[A.3 Traceable item history of this document according to AUTOSAR Re-](#page-333-0)

10 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[lease R22-11](#page-323-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 324 [A.1.1 Added Specification Items in R22-11](#page-323-2) . . . . . . . . . . . . . . 324 [A.1.2 Changed Specification Items in R22-11](#page-325-0) . . . . . . . . . . . . 326 [A.1.3 Deleted Specification Items in R22-11](#page-329-0) . . . . . . . . . . . . . 330 [A.1.4 Added Constraints in R22-11](#page-329-1) . . . . . . . . . . . . . . . . . . 330 [A.1.5 Changed Constraints in R22-11](#page-329-2) . . . . . . . . . . . . . . . . 330 [A.1.6 Deleted Constraints in R22-11](#page-329-3) . . . . . . . . . . . . . . . . . 330

[lease R23-11](#page-329-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 330 [A.2.1 Added Specification Items in R23-11](#page-329-5) . . . . . . . . . . . . . . 330 [A.2.2 Changed Specification Items in R23-11](#page-330-0) . . . . . . . . . . . . 331 [A.2.3 Deleted Specification Items in R23-11](#page-331-0) . . . . . . . . . . . . . 332 [A.2.4 Added Constraints in R23-11](#page-331-1) . . . . . . . . . . . . . . . . . . 332 [A.2.5 Changed Constraints in R23-11](#page-331-2) . . . . . . . . . . . . . . . . 332 [A.2.6 Deleted Constraints in R23-11](#page-332-0) . . . . . . . . . . . . . . . . . 333

[lease R24-11](#page-333-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 334 [A.3.1 Added Specification Items in R24-11](#page-333-1) . . . . . . . . . . . . . . 334 [A.3.2 Changed Specification Items in R24-11](#page-336-0) . . . . . . . . . . . . 337 [A.3.3 Deleted Specification Items in R24-11](#page-337-0) . . . . . . . . . . . . . 338 [A.3.4 Added Constraints in R24-11](#page-338-0) . . . . . . . . . . . . . . . . . . 339 [A.3.5 Changed Constraints in R24-11](#page-339-0) . . . . . . . . . . . . . . . . 340 [A.3.6 Deleted Constraints in R24-11](#page-339-1) . . . . . . . . . . . . . . . . . 340

<span id="page-10-0"></span>**1 Introduction and functional overview**

This indicates the main task of the Ethernet Switch Driver:

a configuration parameter of the Ethernet Interface.

done via the Ethernet Driver [\[4\]](#page-13-5) or the SPI driver [\[5\]](#page-13-6).

to the Communication Hardware Abstraction.

technology in a uniform manner.

In the AUTOSAR Layered Software Architecture [\[1\]](#page-13-2), the Ethernet Switch Driver belongs

Provide to the upper layers (e.g. Ethernet Interface [\[2\]](#page-13-3)) a hardware independent interface comprising a switch with several ports. This interface shall be uniform for all Ethernet switches. Thus, the upper layers may access the underlying communication

A single Ethernet Switch Driver module supports only one type of switch hardware. The Ethernet physical layer ports are configured by the Ethernet Transceiver Driver[\[3\]](#page-13-4). The Ethernet Switch Driver's prefix generates a unique namespace. The Ethernet Interface can access different Ethernet controller types using different Ethernet Switch Drivers using this prefix. The decision which driver to use to access a particular transceiver is

[Figure](#page-10-1) [1.1](#page-10-1) depicts the lower part of the Ethernet stack. Accesses via an SPI- and MII/MDIO-Hardware-Interface for switch specific configuration or functions are directly

<span id="page-10-1"></span>**Figure 1.1: Ethernet Switch Driver in layer architecture**

11 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-11-0"></span>**2 Acronyms, abbreviations and definitons**

single ARL entry upon learning.

Eth Ethernet Controller Driver (AUTOSAR BSW module) EthIf Ethernet Interface (AUTOSAR BSW module)

EthTrcv Ethernet Transceiver Driver (AUTOSAR BSW module) IVL Independent VLAN learning defined by [\[7,](#page-13-8) IEEE802.1Q]

Ethernet transceivers)

SVL Shared VLAN learning defined by [\[7,](#page-13-8) IEEE802.1Q]

OA TC10 Open Alliance TC10 specification (see [\[8\]](#page-13-9))

iter, 1 byte), Ethernet frame (up to 2000 bytes))

<span id="page-11-1"></span>**2.1 Acronyms and abbreviations**

DEM Diagnostic Event Manager module EcuM ECU State Manager module

MDIO Management Data Input/Output

Acronym / Abbreviation: Description:

<span id="page-11-2"></span>**2.2 Definitions**

<span id="page-11-3"></span>**2.2.1 Ethernet packet**

<span id="page-11-4"></span>**2.2.2 Ethernet frame**

check sequence, 4 bytes)

The glossary below includes acronyms, abbreviations and definitions relevant to the Ethernet Switch Driver module that are not included in the [\[6,](#page-13-7) AUTOSAR glossary].

ARL Address resolution table. The table contains the (VLAN-specific) MAC address to Ethernet switch

MII Media Independent Interface (standardized interface provided by Ethernet controllers to access

**Definition:** An "Ethernet packet" is an on-wire format defined by [\[9,](#page-13-10) IEEE Std 802.3- 2022] which includes the following parts: Preamble (7 bytes), SFD (start frame delim-

**Definition:** An "Ethernet frame" is on-wire format defined [\[9,](#page-13-10) IEEE Std 802.3-2022] which includes the following parts: MAC destination address field (6 bytes), MAC source address field (6 bytes), Type field (2 bytes), MAC client data field (inlcude optional Q-Tag (4 bytes)) (up to 1982 bytes), optional PAD (padding bytes), FCS (frame

12 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

port mapping, i.e., for SVL the MAC address to port mapping is learnt and stored as an ARL entry in the ARL table, while for IVL the combination of MAC address and VLAN is associated with a

**Definition:** A "stream" represent multiple Ethernet frames which are grouped by

**Definition:** The term "Stream identification" is derived from [\[7,](#page-13-8) IEEE Std 802.1Q-2022] and represent the functionality to identify received Ethernet frames based on a particular set of frame attributes. Frames carrying different sets of frame attributes can

13 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

similar frame attributes (e.g. MAC source address)

<span id="page-12-0"></span>**2.2.3 Stream**

<span id="page-12-1"></span>**2.2.4 Stream identification**

only be identified with a single stream

<span id="page-13-0"></span>**3 Related documentation**

<span id="page-13-2"></span>[1] Layered Software Architecture

<span id="page-13-3"></span>[2] Specification of Ethernet Interface

<span id="page-13-5"></span>[4] Specification of Ethernet Driver

<span id="page-13-7"></span>[6] Glossary

<span id="page-13-10"></span>[9] IEEE 802.3-2022

<span id="page-13-15"></span>[14] System Template

<span id="page-13-6"></span>[5] Specification of SPI Handler/Driver

AUTOSAR\_FO\_TR\_Glossary

Bridges and Bridged Networks <https://ieeexplore.ieee.org/>

<https://www.ieee802.org/3/>

AUTOSAR\_CP\_RS\_Ethernet

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_CP\_TPS\_SystemTemplate

Frame Replication and Elimination for Reliability

Bridges and Bridged Networks <https://ieeexplore.ieee.org/>

<https://ieeexplore.ieee.org/>

AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-13-4"></span>[3] Specification of Ethernet Transceiver Driver

AUTOSAR\_CP\_SWS\_EthernetDriver

AUTOSAR\_CP\_SWS\_SPIHandlerDriver

<span id="page-13-11"></span>[10] General Specification of Basic Software Modules

<span id="page-13-12"></span>[11] Requirements on Ethernet Support in AUTOSAR

<span id="page-13-13"></span>[12] General Requirements on Basic Software Modules

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-13-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-13-8"></span>[7] IEEE 802.1Q-2022 - IEEE Standard for Local and Metropolitan Area Network -

<span id="page-13-14"></span>[13] IEEE 802.1Q-2018 - IEEE Standard for Local and Metropolitan Area Network -

<span id="page-13-16"></span>[15] IEEE 802.1CB-2017 - IEEE Standard for Local and Metropolitan Area Network -

14 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-13-9"></span>[8] OPEN Sleep/Wake-up Specification for Automotive Ethernet <http://www.opensig.org/Automotive-Ethernet-Specifications/>

<span id="page-14-1"></span>[16] Specification of Time Synchronization over Ethernet AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

SWS\_BSWGeneral] which is also valid for Ethernet Switch Driver.

ered as additional and required specification for Ethernet Switch Driver.

AUTOSAR provides a General Specification on Basic Software [\[10,](#page-13-11)

Thus, the specifications [SWS\_BSWGeneral] [\[10\]](#page-13-11), SRS\_Ethernet [\[11\]](#page-13-12) shall be consid-

15 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-14-2"></span>[17] Specification of NVRAM Manager

<span id="page-14-0"></span>**3.2 Related specification**

<span id="page-15-0"></span>**4 Constraints and assumptions**

The following constraints have to be considered:

Media Independent Interface (xMII).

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

filter mechanism)

classification ([Q]:6.12)

Function(s) ([CB]:9.1.1.5)

cution. The execution must not be pre-empted by itself.

forwarding processing steps are covered by AUTOSAR:

IEEE specified bridge execution order Coverage by AUTOSAR

Frame Type Acceptance filter ([Q]:6.9 f)) covered (see [Section](#page-40-0) [7.1.7.2.1\)](#page-40-0)

Priority Code Point Decoding ([Q]:6.9.3) "derivation of priority" covered (see

5

16 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Priority Regeneration ([Q]:6.9.4) covered (see [Section](#page-43-0) [7.1.7.2.2\)](#page-43-0)

• The Ethernet switch driver module is only able to handle a single thread of exe-

• The implementation is limited to 10Mbit/s, 100MBit/s, 1000Mbit/s, 2.5Gbit/s, 5Gbit/s and 10Gbit/s Ethernet bandwidth and to PHYs connected via (gigabit)

• External MACPHY connected with an Ethernet switch over SPI are not supported.

• The Ethernet switch driver support only passive stream identification. Active stream identification is not supported and therefore features like frame replica-

• Stream identification is considered in the out-facing. Thus, stream identification

• The Ethernet switch driver support only a subset of the IEEE specified forwarding process in an Ethernet switch. [Table](#page-0-0) [4.1](#page-0-0) give an overview which IEEE specfied

n/a

"Port-based VLAN Classification" covered

(see [Section](#page-40-0) [7.1.7.2.1\)](#page-40-0)

covered (see [Section](#page-40-0) [7.1.7.2.1\)](#page-40-0)

[Section](#page-40-0) [7.1.7.2.1\)](#page-40-0)

• The Ethernet switch driver do only support VLAN-aware Ethernet switches

<span id="page-15-1"></span>**4.1 Constraints**

covered (see [Section](#page-58-0) [7.1.7.2.7\)](#page-58-0)

covered (see [Section](#page-58-0) [7.1.7.2.7\)](#page-58-0)

covered (see [Section](#page-69-0) [7.1.7.2.9\)](#page-69-0)

untagged" (see [Section](#page-80-0) [7.1.7.2.10\)](#page-80-0)

n/a (note: only passive stream identification

4

Ingress filtering ([Q]:8.6.2) covered (see [Section](#page-51-0) [7.1.7.2.4\)](#page-51-0) Frame filtering ([Q]:8.6.3) covered (see [Section](#page-56-0) [7.1.7.2.5\)](#page-56-0) Egress filtering ([Q]:8.6.4) covered (see [Section](#page-57-0) [7.1.7.2.6\)](#page-57-0)

Maximum SDU Size Filtering ([Q]:8.6.5.3.1) covered (see [Section](#page-58-0) [7.1.7.2.7\)](#page-58-0) Stream Gating ([Q]:8.6.5.4) covered (see [Section](#page-58-0) [7.1.7.2.7\)](#page-58-0) Flow metering ([Q]:8.6.5.5) covered (see [Section](#page-58-0) [7.1.7.2.7\)](#page-58-0)

Queuing frames ([Q]:8.6.6) covered (see [Section](#page-64-0) [7.1.7.2.8\)](#page-64-0)

Priority Code Point Encoding ([Q]:6.9.3) covered (see [Section](#page-80-0) [7.1.7.2.10\)](#page-80-0)

support of the EISS ([Q]:6.9.2) covered "VLAN forwarding tagged or

n/a

**Table 4.1: AUTOSAR coverage of IEEE specified bridge execution order**

• Depending on the Ethernet hardware, it may become necessary that implementations deviate from API specifications in respect to the asynchronous/synchronous

17 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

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

<span id="page-16-0"></span>**4.2 Assumptions**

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

<span id="page-17-0"></span>**4.3 Applicability to car domains**

use cases, i.e. for low data rates.

The Ethernet BSW stack is intended to be used wherever high data rates are required but no hard real-time is required. Of course, it can also be used for less-demanding

18 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-18-0"></span>**5 Dependencies to other modules**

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

19 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

In case of an SPI interface access to SPI module is necessary.

[\[SWS\\_EthSwt\\_00500\]](#page-30-0) [\[SWS\\_EthSwt\\_00502\]](#page-31-0) [\[SWS\\_EthSwt\\_00503\]](#page-32-2) [\[SWS\\_EthSwt\\_00504\]](#page-32-3) [\[SWS\\_EthSwt\\_00524\]](#page-31-1) [\[SWS\\_EthSwt\\_00525\]](#page-31-2) [\[SWS\\_EthSwt\\_00526\]](#page-31-3) [\[SWS\\_EthSwt\\_91041\]](#page-171-1) [\[SWS\\_EthSwt\\_91042\]](#page-170-2) [\[SWS\\_EthSwt\\_91043\]](#page-170-3)

[\[SWS\\_EthSwt\\_00006\]](#page-98-1) [\[SWS\\_EthSwt\\_00007\]](#page-98-2) [\[SWS\\_EthSwt\\_00008\]](#page-98-3) [\[SWS\\_EthSwt\\_00011\]](#page-99-0)

[\[SWS\\_EthSwt\\_00099\]](#page-25-1) [\[SWS\\_EthSwt\\_00130\]](#page-25-2)

[\[SWS\\_EthSwt\\_00099\]](#page-25-1) [\[SWS\\_EthSwt\\_00130\]](#page-25-2)

[\[SWS\\_EthSwt\\_00022\]](#page-101-1) [\[SWS\\_EthSwt\\_00029\]](#page-102-0) [\[SWS\\_EthSwt\\_00035\]](#page-103-1) [\[SWS\\_EthSwt\\_00042\]](#page-107-1) [\[SWS\\_EthSwt\\_00049\]](#page-108-1) [\[SWS\\_EthSwt\\_00056\]](#page-109-1) [\[SWS\\_EthSwt\\_00058\]](#page-130-2) [\[SWS\\_EthSwt\\_00090\]](#page-125-2) [\[SWS\\_EthSwt\\_00095\]](#page-126-1) [\[SWS\\_EthSwt\\_00124\]](#page-130-3) [\[SWS\\_EthSwt\\_00129\]](#page-129-0) [\[SWS\\_EthSwt\\_00177\]](#page-124-1) [\[SWS\\_EthSwt\\_00186\]](#page-127-1) [\[SWS\\_EthSwt\\_00191\]](#page-128-1) [\[SWS\\_EthSwt\\_00202\]](#page-115-1) [\[SWS\\_EthSwt\\_00210\]](#page-118-1) [\[SWS\\_EthSwt\\_00215\]](#page-119-1) [\[SWS\\_EthSwt\\_00220\]](#page-120-1) [\[SWS\\_EthSwt\\_00225\]](#page-121-1) [\[SWS\\_EthSwt\\_00229\]](#page-114-1) [\[SWS\\_EthSwt\\_00230\]](#page-110-1) [\[SWS\\_EthSwt\\_00240\]](#page-81-0) [\[SWS\\_EthSwt\\_00243\]](#page-82-2) [\[SWS\\_EthSwt\\_00249\]](#page-131-1) [\[SWS\\_EthSwt\\_00253\]](#page-132-1) [\[SWS\\_EthSwt\\_00257\]](#page-133-1) [\[SWS\\_EthSwt\\_00261\]](#page-134-1) [\[SWS\\_EthSwt\\_00264\]](#page-134-2) [\[SWS\\_EthSwt\\_00268\]](#page-135-1) [\[SWS\\_EthSwt\\_00273\]](#page-136-1) [\[SWS\\_EthSwt\\_00287\]](#page-138-2) [\[SWS\\_EthSwt\\_00291\]](#page-139-1) [\[SWS\\_EthSwt\\_00297\]](#page-140-1) [\[SWS\\_EthSwt\\_00303\]](#page-141-1) [\[SWS\\_EthSwt\\_00308\]](#page-142-1) [\[SWS\\_EthSwt\\_00312\]](#page-143-0) [\[SWS\\_EthSwt\\_00317\]](#page-144-1) [\[SWS\\_EthSwt\\_00322\]](#page-146-1) [\[SWS\\_EthSwt\\_00327\]](#page-147-1) [\[SWS\\_EthSwt\\_00332\]](#page-148-1) [\[SWS\\_EthSwt\\_00338\]](#page-149-1) [\[SWS\\_EthSwt\\_00344\]](#page-150-1) [\[SWS\\_EthSwt\\_00350\]](#page-152-0) [\[SWS\\_EthSwt\\_00362\]](#page-116-1) [\[SWS\\_EthSwt\\_00370\]](#page-117-1) [\[SWS\\_EthSwt\\_00379\]](#page-137-1) [\[SWS\\_EthSwt\\_00403\]](#page-153-1) [\[SWS\\_EthSwt\\_00405\]](#page-154-1) [\[SWS\\_EthSwt\\_00427\]](#page-145-1) [\[SWS\\_EthSwt\\_00432\]](#page-157-2) [\[SWS\\_EthSwt\\_00441\]](#page-104-1) [\[SWS\\_EthSwt\\_00443\]](#page-105-1)

[\[SWS\\_EthSwt\\_00131\]](#page-26-1)

[\[SWS\\_EthSwt\\_00519\]](#page-112-0)

[\[SWS\\_EthSwt\\_00180\]](#page-25-3)

[\[SWS\\_EthSwt\\_00131\]](#page-26-1)

[\[SWS\\_EthSwt\\_00009\]](#page-85-2) [\[SWS\\_EthSwt\\_00154\]](#page-87-0) [\[SWS\\_EthSwt\\_00156\]](#page-86-0) [\[SWS\\_EthSwt\\_00157\]](#page-86-1)

<span id="page-19-0"></span>**6 Requirements Tracing**

<span id="page-19-6"></span>**[FO\_RS\_Fw\_00011]** Hardware-Accelerated Filtering Support

<span id="page-19-4"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-19-8"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-19-1"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software shall

<span id="page-19-2"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software shall

<span id="page-19-7"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-19-3"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-19-5"></span>**[SRS\_BSW\_00347]** A Naming seperation of different

place

Modules shall check passed API

instances of BSW drivers shall be in

5

20 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

parameters for validity

pre-compile-time

**Requirement Description Satisfied by**

version and identification information

provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

provide a hardware abstraction layer

component that is not required in the ECU shall be configurable at

able to initialize variables and hardware in a separate initialization

The following tables reference the requirements specified in [\[11\]](#page-13-12) as well as [\[12\]](#page-13-13) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document.

[\[SWS\\_EthSwt\\_00386\]](#page-86-2) [\[SWS\\_EthSwt\\_00387\]](#page-86-3) [\[SWS\\_EthSwt\\_00389\]](#page-87-1) [\[SWS\\_EthSwt\\_00390\]](#page-87-2) [\[SWS\\_EthSwt\\_00391\]](#page-87-3) [\[SWS\\_EthSwt\\_00392\]](#page-87-4)

[\[SWS\\_EthSwt\\_00009\]](#page-85-2) [\[SWS\\_EthSwt\\_00128\]](#page-129-1) [\[SWS\\_EthSwt\\_00154\]](#page-87-0) [\[SWS\\_EthSwt\\_00156\]](#page-86-0) [\[SWS\\_EthSwt\\_00157\]](#page-86-1) [\[SWS\\_EthSwt\\_00164\]](#page-85-3)

[\[SWS\\_EthSwt\\_00016\]](#page-99-1) [\[SWS\\_EthSwt\\_00164\]](#page-85-3)

[\[SWS\\_EthSwt\\_00120\]](#page-25-4) [\[SWS\\_EthSwt\\_00154\]](#page-87-0) [\[SWS\\_EthSwt\\_00156\]](#page-86-0) [\[SWS\\_EthSwt\\_00157\]](#page-86-1)

[\[SWS\\_EthSwt\\_00114\]](#page-173-3) [\[SWS\\_EthSwt\\_00115\]](#page-173-4)

[\[SWS\\_EthSwt\\_00060\]](#page-109-2) [\[SWS\\_EthSwt\\_00061\]](#page-38-1) [\[SWS\\_EthSwt\\_00086\]](#page-125-3) [\[SWS\\_EthSwt\\_00087\]](#page-37-0) [\[SWS\\_EthSwt\\_00091\]](#page-125-4) [\[SWS\\_EthSwt\\_00092\]](#page-37-1) [\[SWS\\_EthSwt\\_00098\]](#page-174-3) [\[SWS\\_EthSwt\\_00111\]](#page-113-1) [\[SWS\\_EthSwt\\_00117\]](#page-176-2) [\[SWS\\_EthSwt\\_00118\]](#page-176-3) [\[SWS\\_EthSwt\\_00125\]](#page-128-2) [\[SWS\\_EthSwt\\_00126\]](#page-129-2) [\[SWS\\_EthSwt\\_00127\]](#page-129-3) [\[SWS\\_EthSwt\\_00182\]](#page-126-2) [\[SWS\\_EthSwt\\_00183\]](#page-127-2) [\[SWS\\_EthSwt\\_00187\]](#page-127-3) [\[SWS\\_EthSwt\\_00188\]](#page-128-3) [\[SWS\\_EthSwt\\_00193\]](#page-172-2) [\[SWS\\_EthSwt\\_00194\]](#page-172-3) [\[SWS\\_EthSwt\\_00196\]](#page-129-4) [\[SWS\\_EthSwt\\_00197\]](#page-113-2) [\[SWS\\_EthSwt\\_00203\]](#page-176-4) [\[SWS\\_EthSwt\\_00204\]](#page-177-1) [\[SWS\\_EthSwt\\_00226\]](#page-32-4) [\[SWS\\_EthSwt\\_00227\]](#page-92-2) [\[SWS\\_EthSwt\\_00228\]](#page-113-3) [\[SWS\\_EthSwt\\_00235\]](#page-113-4) [\[SWS\\_EthSwt\\_00444\]](#page-34-0) [\[SWS\\_EthSwt\\_00445\]](#page-34-1) [\[SWS\\_EthSwt\\_00448\]](#page-109-3) [\[SWS\\_EthSwt\\_00449\]](#page-110-2) [\[SWS\\_EthSwt\\_00511\]](#page-110-3) [\[SWS\\_EthSwt\\_00512\]](#page-111-0) [\[SWS\\_EthSwt\\_00513\]](#page-111-1) [\[SWS\\_EthSwt\\_00514\]](#page-111-2) [\[SWS\\_EthSwt\\_00515\]](#page-112-1) [\[SWS\\_EthSwt\\_00516\]](#page-112-2) [\[SWS\\_EthSwt\\_00517\]](#page-112-3) [\[SWS\\_EthSwt\\_00518\]](#page-112-4) [\[SWS\\_EthSwt\\_91051\]](#page-110-4)

[\[SWS\\_EthSwt\\_00442\]](#page-105-2) [\[SWS\\_EthSwt\\_91040\]](#page-105-3)

[\[SWS\\_EthSwt\\_00173\]](#page-124-3) [\[SWS\\_EthSwt\\_00233\]](#page-43-1) [\[SWS\\_EthSwt\\_00491\]](#page-62-0) [\[SWS\\_EthSwt\\_00492\]](#page-63-0) [\[SWS\\_EthSwt\\_00493\]](#page-63-1) [\[SWS\\_EthSwt\\_00494\]](#page-63-2) [\[SWS\\_EthSwt\\_00601\]](#page-52-0) [\[SWS\\_EthSwt\\_00602\]](#page-59-0) [\[SWS\\_EthSwt\\_00604\]](#page-60-0) [\[SWS\\_EthSwt\\_00605\]](#page-60-1) [\[SWS\\_EthSwt\\_00606\]](#page-61-0) [\[SWS\\_EthSwt\\_00607\]](#page-61-1) [\[SWS\\_EthSwt\\_00608\]](#page-62-1) [\[SWS\\_EthSwt\\_00609\]](#page-64-1)

[\[SWS\\_EthSwt\\_00393\]](#page-87-5)

[\[SWS\\_EthSwt\\_00180\]](#page-25-3)

[\[SWS\\_EthSwt\\_00098\]](#page-174-3)

[\[SWS\\_EthSwt\\_00395\]](#page-89-0)

[\[SWS\\_EthSwt\\_00165\]](#page-91-3)

[\[SWS\\_EthSwt\\_00180\]](#page-25-3)

4

<span id="page-20-4"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_EthSwt\\_00001\]](#page-85-4) [\[SWS\\_EthSwt\\_00113\]](#page-88-4)

<span id="page-20-2"></span>**[SRS\_Eth\_00087]** Semi-Static Auto-Configuration [\[SWS\\_EthSwt\\_00031\]](#page-103-2) [\[SWS\\_EthSwt\\_00032\]](#page-103-3)

<span id="page-20-3"></span>**[SRS\_Eth\_00114]** Ethernet Switch Filtering and Policing [\[SWS\\_EthSwt\\_00134\]](#page-53-0) [\[SWS\\_EthSwt\\_00172\]](#page-124-2)

5

21 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Requirement Description Satisfied by**

development errors.

Modules shall allow the enabling/ disabling of detection and reporting of

Modules shall not return specific development error codes via the API

configuration and conditions for

<span id="page-20-7"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_EthSwt\\_00123\]](#page-91-4)

instances of BSW modules shall be

allowed to be called from task bodies provided by the BSW Scheduler

specifications shall list all configuration parameter dependencies

detecting an error

<span id="page-20-6"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-20-1"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-20-5"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-20-8"></span>**[SRS\_BSW\_00395]** The Basic Software Module

<span id="page-20-0"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

done

<span id="page-20-10"></span>**[SRS\_BSW\_00433]** Main processing functions are only

<span id="page-20-9"></span>**[SRS\_Eth\_00107]** The Ethernet Transceiver Driver shall

reason.

support access to the wake up

<span id="page-20-11"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall report wake-up reasons

[\[SWS\\_EthSwt\\_00018\]](#page-100-1) [\[SWS\\_EthSwt\\_00019\]](#page-100-2) [\[SWS\\_EthSwt\\_00023\]](#page-101-2) [\[SWS\\_EthSwt\\_00025\]](#page-101-3) [\[SWS\\_EthSwt\\_00026\]](#page-102-1) [\[SWS\\_EthSwt\\_00038\]](#page-106-1) [\[SWS\\_EthSwt\\_00044\]](#page-107-2) [\[SWS\\_EthSwt\\_00045\]](#page-107-3) [\[SWS\\_EthSwt\\_00051\]](#page-108-2) [\[SWS\\_EthSwt\\_00052\]](#page-108-3) [\[SWS\\_EthSwt\\_00098\]](#page-174-3) [\[SWS\\_EthSwt\\_00154\]](#page-87-0) [\[SWS\\_EthSwt\\_00156\]](#page-86-0) [\[SWS\\_EthSwt\\_00157\]](#page-86-1) [\[SWS\\_EthSwt\\_00164\]](#page-85-3) [\[SWS\\_EthSwt\\_00217\]](#page-120-2) [\[SWS\\_EthSwt\\_00222\]](#page-121-2) [\[SWS\\_EthSwt\\_00398\]](#page-101-4) [\[SWS\\_EthSwt\\_00440\]](#page-104-2) [\[SWS\\_EthSwt\\_91003\]](#page-104-3)

[\[SWS\\_EthSwt\\_00098\]](#page-174-3) [\[SWS\\_EthSwt\\_00117\]](#page-176-2) [\[SWS\\_EthSwt\\_00118\]](#page-176-3) [\[SWS\\_EthSwt\\_00154\]](#page-87-0) [\[SWS\\_EthSwt\\_00203\]](#page-176-4) [\[SWS\\_EthSwt\\_00204\]](#page-177-1) [\[SWS\\_EthSwt\\_00430\]](#page-156-1) [\[SWS\\_EthSwt\\_00431\]](#page-156-2)

[\[SWS\\_EthSwt\\_00207\]](#page-118-3) [\[SWS\\_EthSwt\\_00211\]](#page-119-2) [\[SWS\\_EthSwt\\_00212\]](#page-119-3) [\[SWS\\_EthSwt\\_00216\]](#page-120-3) [\[SWS\\_EthSwt\\_00217\]](#page-120-2) [\[SWS\\_EthSwt\\_00221\]](#page-121-3)

[\[SWS\\_EthSwt\\_00134\]](#page-53-0) [\[SWS\\_EthSwt\\_00135\]](#page-54-0) [\[SWS\\_EthSwt\\_00172\]](#page-124-2) [\[SWS\\_EthSwt\\_00173\]](#page-124-3) [\[SWS\\_EthSwt\\_00178\]](#page-43-2) [\[SWS\\_EthSwt\\_00234\]](#page-68-0) [\[SWS\\_EthSwt\\_00461\]](#page-56-1) [\[SWS\\_EthSwt\\_00462\]](#page-58-1) [\[SWS\\_EthSwt\\_00463\]](#page-58-2) [\[SWS\\_EthSwt\\_00520\]](#page-56-2) [\[SWS\\_EthSwt\\_00521\]](#page-56-3) [\[SWS\\_EthSwt\\_00522\]](#page-57-1) [\[SWS\\_EthSwt\\_00523\]](#page-57-2) [\[SWS\\_EthSwt\\_00531\]](#page-64-2) [\[SWS\\_EthSwt\\_00535\]](#page-67-1) [\[SWS\\_EthSwt\\_00537\]](#page-67-2) [\[SWS\\_EthSwt\\_00539\]](#page-72-0) [\[SWS\\_EthSwt\\_00540\]](#page-72-1) [\[SWS\\_EthSwt\\_00541\]](#page-72-2) [\[SWS\\_EthSwt\\_00542\]](#page-73-0) [\[SWS\\_EthSwt\\_00543\]](#page-74-0) [\[SWS\\_EthSwt\\_00547\]](#page-77-0) [\[SWS\\_EthSwt\\_00548\]](#page-77-1) [\[SWS\\_EthSwt\\_00549\]](#page-78-0) [\[SWS\\_EthSwt\\_00550\]](#page-78-1) [\[SWS\\_EthSwt\\_00551\]](#page-78-2) [\[SWS\\_EthSwt\\_00553\]](#page-79-0) [\[SWS\\_EthSwt\\_00554\]](#page-80-2) [\[SWS\\_EthSwt\\_00555\]](#page-54-1) [\[SWS\\_EthSwt\\_00556\]](#page-54-2) [\[SWS\\_EthSwt\\_00557\]](#page-54-3) [\[SWS\\_EthSwt\\_00558\]](#page-55-0) [\[SWS\\_EthSwt\\_00611\]](#page-42-0) [\[SWS\\_EthSwt\\_00612\]](#page-42-1)

[\[SWS\\_EthSwt\\_00091\]](#page-125-4) [\[SWS\\_EthSwt\\_00092\]](#page-37-1) [\[SWS\\_EthSwt\\_00098\]](#page-174-3) [\[SWS\\_EthSwt\\_00125\]](#page-128-2) [\[SWS\\_EthSwt\\_00126\]](#page-129-2) [\[SWS\\_EthSwt\\_00127\]](#page-129-3) [\[SWS\\_EthSwt\\_00182\]](#page-126-2) [\[SWS\\_EthSwt\\_00183\]](#page-127-2) [\[SWS\\_EthSwt\\_00192\]](#page-175-1) [\[SWS\\_EthSwt\\_00193\]](#page-172-2) [\[SWS\\_EthSwt\\_00194\]](#page-172-3) [\[SWS\\_EthSwt\\_00196\]](#page-129-4)

[\[SWS\\_EthSwt\\_00222\]](#page-121-2)

[\[SWS\\_EthSwt\\_00613\]](#page-71-0)

4

<span id="page-21-3"></span>**[SRS\_Eth\_00119]** Access to hardware status of ports [\[SWS\\_EthSwt\\_00037\]](#page-106-2) [\[SWS\\_EthSwt\\_00038\]](#page-106-1)

<span id="page-21-4"></span>**[SRS\_Eth\_00120]** Hardware access via MII and/or SPI [\[SWS\\_EthSwt\\_00098\]](#page-174-3) [\[SWS\\_EthSwt\\_00206\]](#page-118-2)

<span id="page-21-1"></span>**[SRS\_Eth\_00121]** Configuration of forwarding rules [\[SWS\\_EthSwt\\_00132\]](#page-70-0) [\[SWS\\_EthSwt\\_00133\]](#page-67-0)

<span id="page-21-0"></span>**[SRS\_Eth\_00122]** Persistent storage of configurations [\[SWS\\_EthSwt\\_00086\]](#page-125-3) [\[SWS\\_EthSwt\\_00087\]](#page-37-0)

5

22 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Requirement Description Satisfied by**

EthTrcv module(s)

<span id="page-21-2"></span>**[SRS\_Eth\_00118]** Transparent interface to underlying

[\[SWS\\_EthSwt\\_00305\]](#page-142-2) [\[SWS\\_EthSwt\\_00309\]](#page-143-1) [\[SWS\\_EthSwt\\_00313\]](#page-144-2) [\[SWS\\_EthSwt\\_00318\]](#page-146-2) [\[SWS\\_EthSwt\\_00323\]](#page-147-2) [\[SWS\\_EthSwt\\_00328\]](#page-148-2) [\[SWS\\_EthSwt\\_00334\]](#page-149-2) [\[SWS\\_EthSwt\\_00340\]](#page-150-2) [\[SWS\\_EthSwt\\_00346\]](#page-152-1) [\[SWS\\_EthSwt\\_00416\]](#page-26-2) [\[SWS\\_EthSwt\\_00417\]](#page-26-3) [\[SWS\\_EthSwt\\_00418\]](#page-27-1) [\[SWS\\_EthSwt\\_00419\]](#page-27-2) [\[SWS\\_EthSwt\\_00420\]](#page-27-3) [\[SWS\\_EthSwt\\_00421\]](#page-98-4) [\[SWS\\_EthSwt\\_00422\]](#page-98-5) [\[SWS\\_EthSwt\\_00424\]](#page-143-2) [\[SWS\\_EthSwt\\_00425\]](#page-145-2) [\[SWS\\_EthSwt\\_00426\]](#page-145-3) [\[SWS\\_EthSwt\\_91014\]](#page-139-2) [\[SWS\\_EthSwt\\_91015\]](#page-140-3) [\[SWS\\_EthSwt\\_91016\]](#page-141-3) [\[SWS\\_EthSwt\\_91017\]](#page-93-1) [\[SWS\\_EthSwt\\_91018\]](#page-142-3) [\[SWS\\_EthSwt\\_91019\]](#page-144-3) [\[SWS\\_EthSwt\\_91020\]](#page-95-2) [\[SWS\\_EthSwt\\_91021\]](#page-146-3) [\[SWS\\_EthSwt\\_91022\]](#page-147-3) [\[SWS\\_EthSwt\\_91023\]](#page-149-3) [\[SWS\\_EthSwt\\_91024\]](#page-150-3) [\[SWS\\_EthSwt\\_91025\]](#page-151-2) [\[SWS\\_EthSwt\\_91029\]](#page-148-3) [\[SWS\\_EthSwt\\_91030\]](#page-153-2) [\[SWS\\_EthSwt\\_91031\]](#page-154-2)

[\[SWS\\_EthSwt\\_00098\]](#page-174-3) [\[SWS\\_EthSwt\\_00240\]](#page-81-0) [\[SWS\\_EthSwt\\_00241\]](#page-81-1) [\[SWS\\_EthSwt\\_00242\]](#page-82-3) [\[SWS\\_EthSwt\\_00243\]](#page-82-2) [\[SWS\\_EthSwt\\_00378\]](#page-82-4) [\[SWS\\_EthSwt\\_91002\]](#page-92-3) [\[SWS\\_EthSwt\\_91004\]](#page-130-4) [\[SWS\\_EthSwt\\_91005\]](#page-131-2) [\[SWS\\_EthSwt\\_91006\]](#page-132-2) [\[SWS\\_EthSwt\\_91007\]](#page-133-2) [\[SWS\\_EthSwt\\_91008\]](#page-134-3) [\[SWS\\_EthSwt\\_91009\]](#page-135-2) [\[SWS\\_EthSwt\\_91010\]](#page-136-2)

[\[SWS\\_EthSwt\\_00292\]](#page-83-1) [\[SWS\\_EthSwt\\_91012\]](#page-138-3)

[\[SWS\\_EthSwt\\_00106\]](#page-114-2) [\[SWS\\_EthSwt\\_00198\]](#page-115-2) [\[SWS\\_EthSwt\\_00199\]](#page-115-3) [\[SWS\\_EthSwt\\_00231\]](#page-114-3) [\[SWS\\_EthSwt\\_00372\]](#page-116-2) [\[SWS\\_EthSwt\\_00373\]](#page-117-2) [\[SWS\\_EthSwt\\_91000\]](#page-117-3) [\[SWS\\_EthSwt\\_91001\]](#page-116-3)

[\[SWS\\_EthSwt\\_00469\]](#page-45-2) [\[SWS\\_EthSwt\\_00471\]](#page-46-0) [\[SWS\\_EthSwt\\_00472\]](#page-46-1) [\[SWS\\_EthSwt\\_00475\]](#page-46-2) [\[SWS\\_EthSwt\\_00476\]](#page-47-0) [\[SWS\\_EthSwt\\_00477\]](#page-48-0) [\[SWS\\_EthSwt\\_00478\]](#page-48-1) [\[SWS\\_EthSwt\\_00479\]](#page-48-2) [\[SWS\\_EthSwt\\_00480\]](#page-49-0) [\[SWS\\_EthSwt\\_00481\]](#page-49-1) [\[SWS\\_EthSwt\\_00482\]](#page-49-2) [\[SWS\\_EthSwt\\_00483\]](#page-49-3) [\[SWS\\_EthSwt\\_00484\]](#page-50-0) [\[SWS\\_EthSwt\\_00486\]](#page-50-1) [\[SWS\\_EthSwt\\_00487\]](#page-50-2) [\[SWS\\_EthSwt\\_00610\]](#page-51-1)

[\[SWS\\_EthSwt\\_00539\]](#page-72-0) [\[SWS\\_EthSwt\\_00540\]](#page-72-1) [\[SWS\\_EthSwt\\_00541\]](#page-72-2) [\[SWS\\_EthSwt\\_00542\]](#page-73-0) [\[SWS\\_EthSwt\\_00543\]](#page-74-0) [\[SWS\\_EthSwt\\_00547\]](#page-77-0) [\[SWS\\_EthSwt\\_00548\]](#page-77-1) [\[SWS\\_EthSwt\\_00549\]](#page-78-0) [\[SWS\\_EthSwt\\_00550\]](#page-78-1) [\[SWS\\_EthSwt\\_00551\]](#page-78-2) [\[SWS\\_EthSwt\\_00553\]](#page-79-0) [\[SWS\\_EthSwt\\_00613\]](#page-71-0)

[\[SWS\\_EthSwt\\_00539\]](#page-72-0) [\[SWS\\_EthSwt\\_00540\]](#page-72-1) [\[SWS\\_EthSwt\\_00541\]](#page-72-2) [\[SWS\\_EthSwt\\_00542\]](#page-73-0) [\[SWS\\_EthSwt\\_00543\]](#page-74-0) [\[SWS\\_EthSwt\\_00547\]](#page-77-0) [\[SWS\\_EthSwt\\_00548\]](#page-77-1) [\[SWS\\_EthSwt\\_00549\]](#page-78-0) [\[SWS\\_EthSwt\\_00550\]](#page-78-1) [\[SWS\\_EthSwt\\_00551\]](#page-78-2) [\[SWS\\_EthSwt\\_00553\]](#page-79-0) [\[SWS\\_EthSwt\\_00613\]](#page-71-0)

[\[SWS\\_EthSwt\\_00060\]](#page-109-2) [\[SWS\\_EthSwt\\_00061\]](#page-38-1) [\[SWS\\_EthSwt\\_00111\]](#page-113-1) [\[SWS\\_EthSwt\\_00187\]](#page-127-3) [\[SWS\\_EthSwt\\_00197\]](#page-113-2) [\[SWS\\_EthSwt\\_00228\]](#page-113-3)

[\[SWS\\_EthSwt\\_00614\]](#page-43-3)

[\[SWS\\_EthSwt\\_00235\]](#page-113-4)

[\[SWS\\_EthSwt\\_91032\]](#page-177-2)

[\[SWS\\_EthSwt\\_91028\]](#page-137-2)

[\[SWS\\_EthSwt\\_91013\]](#page-138-4)

4

<span id="page-22-0"></span>**[SRS\_Eth\_00123]** Testing and diagnostic of switch ports [\[SWS\\_EthSwt\\_00293\]](#page-140-2) [\[SWS\\_EthSwt\\_00299\]](#page-141-2)

**Requirement Description Satisfied by**

<span id="page-22-5"></span>**[SRS\_Eth\_00125]** The Ethernet Switch Driver shall

<span id="page-22-6"></span>**[SRS\_Eth\_00126]** Independent reset of host ECU and switch hardware

<span id="page-22-7"></span>**[SRS\_Eth\_00128]** The Ethernet Switch Driver shall

port

<span id="page-22-4"></span>**[SRS\_Eth\_00179]** Ethernet Switch Transmission

<span id="page-22-2"></span>**[SRS\_Eth\_00180]** Ethernet Switch port scheduling of egress queues

<span id="page-22-1"></span>**[SRS\_Eth\_00181]** Access to hardware internal

configuration

Selection Algorithm

support switch frame management

provide statistic counter values per

<span id="page-22-3"></span>**[SRS\_Eth\_00178]** Ethernet Switch Stream Identification [\[SWS\\_EthSwt\\_00465\]](#page-45-0) [\[SWS\\_EthSwt\\_00467\]](#page-45-1)

5

23 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[\[SWS\\_EthSwt\\_00376\]](#page-84-2) [\[SWS\\_EthSwt\\_00377\]](#page-84-3)

4

**Table 6.1: Requirements Tracing**

24 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Requirement Description Satisfied by**

energy consumption

<span id="page-23-0"></span>**[SRS\_Eth\_00183]** Support of Ethernet Switch reducing

<span id="page-24-0"></span>**7 Functional specification**

Ethernet BSW modules also form a layered software stack.

As part of the AUTOSAR Layered Software Architecture according to [Figure](#page-24-2) [7.1,](#page-24-2) the

[Figure](#page-24-2) [7.1](#page-24-2) depicts the basic Ethernet BSW stack. The EthIf module accesses several switches using one or more Ethernet Switch Driver modules. The role of the Ethernet transceiver driver is to configure and control the physical layer ports (PHY) integrated into or connected to a switch. Whereas, the role of the Ethernet switch driver is the configuration and control of the switch. In case the Ethernet interface wants to access a PHY, it has to use the APIs of the switch driver which forward the API call to the

By separating the transceiver driver from the switch driver, different hardware architectures will be supported. In HW-Variant 1, the PHYs are separate devices from different vendors. They are connected via MII and MDIO to a switch which is integrated into a microcontroller. In HW-Variant 2, the switch has integrated PHYs. In HW-Variant 3, the microcontroller can control the switch via MDIO or SPI and the switch has three external PHYs which can be controlled via MDIO. In this case, different Ethernet transceiver

Please note that the functional behavior of the ingress and egress port of a switch is implemented in hardware in the switch devices (see [\[13\]](#page-13-14)). Thus, the configuration from

<span id="page-24-2"></span>**Figure 7.1: Basic Structure of the Ethernet BSW stack.(Note: The different hardware**

25 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[Chapter](#page-182-0) [10](#page-182-0) in some parts has to be written to the switch device.

<span id="page-24-1"></span>**7.1 Ethernet BSW stack**

addressed transceiver driver.

**variants are alternative setups)**

drivers might occur.

Users of the Ethernet Switch Driver identify switch resources using an indexing scheme

<span id="page-25-5"></span>**Figure 7.2: Ethernet Switch Driver indexing scheme**

dThe Ethernet Switch Driver shall use a zero-based index to abstract the access for

dThe parameter EthSwtIdx within the configuration shall correspond to the argument

dThe parameter [EthSwtIndex](#page-196-0) shall be used to distinguish different instances of a switch driver module in case the API Det\_ReportError(uint16 ModuleId,

26 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Upstream requirements:* [SRS\\_BSW\\_00413,](#page-20-0) [SRS\\_BSW\\_00323,](#page-19-3) [SRS\\_BSW\\_00369](#page-20-1)

uint8 InstanceId, uint8 ApiId, uint8 ErrorId) is called.c

*Upstream requirements:* [SRS\\_BSW\\_00161,](#page-19-1) [SRS\\_BSW\\_00162](#page-19-2)

*Upstream requirements:* [SRS\\_BSW\\_00161,](#page-19-1) [SRS\\_BSW\\_00162](#page-19-2)

dThe SwitchPortIdx is an index for a port at the switch.c

<span id="page-25-0"></span>**7.1.1 Indexing scheme**

as depicted in [Figure](#page-25-5) [7.2.](#page-25-5)

<span id="page-25-1"></span>**[SWS\_EthSwt\_00099]**

upper software layers.c

<span id="page-25-2"></span>**[SWS\_EthSwt\_00130]**

<span id="page-25-4"></span>**[SWS\_EthSwt\_00120]**

<span id="page-25-3"></span>**[SWS\_EthSwt\_00180]**

used in the API.c

*Upstream requirements:* [SRS\\_BSW\\_00413](#page-20-0)

<span id="page-26-1"></span>**[SWS\_EthSwt\_00131]**

vendor ID or a type ID.c

<span id="page-26-2"></span>**[SWS\_EthSwt\_00416]**

<span id="page-26-3"></span>**[SWS\_EthSwt\_00417]**

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

[WritePortMirrorConfiguration](#page-142-4).c

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

<span id="page-26-0"></span>**7.1.2 Ethernet Switch Port Mirroring**

*Upstream requirements:* [SRS\\_BSW\\_00003,](#page-19-4) [SRS\\_BSW\\_00347](#page-19-5)

request and forward them to the Ethernet switch driver.

restore the port mirroring activities after an ECU reset.c

dIn case different Switch devices are used in one ECU, the function names of the different Ethernet Switch drivers must be modified such that no two functions with the same names are generated. It is the responsibility of the user to take care that no two functions with the same names are configured. The names may be extended with a

Ethernet switch port mirroring use the common established functionality of the Ethernet switch hardware to mirror traffic of one or more Ethernet switch ports (mirrored port) to a another Ethernet switch port (capture port). The mirroring configuration is given by the port mirror configuration (see [\[SWS\\_EthSwt\\_91017\]](#page-93-1)). The port mirror configuration is set up per Ethernet switch. The configuration is stored persistently by the Ethernet switch driver. Therefore a shadow buffer is used to store the port mirror configuration during runtime and stored persistently according to the NvM storing strategy (e.g. store the shadow buffer persistently upon ECU shutdown). The port mirror configuration could be activated and de-activated, respectively, explicitly via dedicated APIs. The port mirroring is controlled by a dedicated diagnostic CDD with receive diagnostic

dThe port mirror configuration (see [\[SWS\\_EthSwt\\_91017\]](#page-93-1) ) shall be written to a shadow buffer of the Ethernet switch driver per Ethernet Switch by calling [EthSwt\\_-](#page-142-4)

dThe port mirror configuration shall be enabled and disabled, respectively, per Ethernet Switch by calling [EthSwt\\_SetPortMirrorState](#page-147-4). The current state of the stored port mirror configuration shall be stored persistently, to outlast an ECU reset and to

27 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Note:** One port mirror configuration is maintained per Ethernet switch.

<span id="page-27-1"></span>**[SWS\_EthSwt\_00418]**

<span id="page-27-2"></span>**[SWS\_EthSwt\_00419]**

<span id="page-27-3"></span>**[SWS\_EthSwt\_00420]**

<span id="page-27-0"></span>**7.1.3 State Handling**

[ETHSWT\\_STATE\\_ACTIVE](#page-91-5).

[rorState](#page-146-4).c

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

[Swt\\_ReadPortMirrorConfiguration](#page-144-4).c

the runtime error ETHSWT\_INIT\_NOT\_COMPLETED.c

as soon as the port initialization has finished.c

delete the port mirror configuration shall be rejected.c

e.g. store the shadow buffer persistently upon ECU shutdown.

dThe stored port mirror configuration shall be marked as "to be deleted" by calling [EthSwt\\_DeletePortMirrorConfiguration](#page-145-4), if the port mirroring of the given Ethernet switch index is disabled (see [\[SWS\\_EthSwt\\_91022\]](#page-147-3). Otherwise the request to

**Note:** The shadow buffer is stored persistently according to the NvM storing strategy,

dThe current port mirroring state shall be returned by calling [EthSwt\\_GetPortMir-](#page-146-4)

dThe port mirror configuration per Ethernet switch shall be returned by calling [Eth-](#page-144-4)

**[SWS\_EthSwt\_00435]** dAll functions apart from [EthSwt\\_SetSwitchPortMode](#page-100-3), [EthSwt\\_GetSwitchPortMode](#page-101-5), [EthSwt\\_StartSwitchPortAutoNegotiation](#page-103-4), [EthSwt\\_GetLinkState](#page-106-3), [EthSwt\\_GetBaudRate](#page-107-4), [EthSwt\\_GetDuplexMode](#page-108-4), [EthSwt\\_ReadTrcvRegister](#page-120-4), [EthSwt\\_WriteTrcvRegister](#page-121-4), [EthSwt\\_Init](#page-98-6), [EthSwt\\_MainFunction](#page-173-5) and [EthSwt\\_BackgroundTask](#page-173-6) may only be called in state

If a function which can only run (succeed with E\_OK) in the states [ETHSWT\\_STATE\\_-](#page-91-6) [PORTINIT\\_COMPLETED](#page-91-6) and [ETHSWT\\_STATE\\_ACTIVE](#page-91-5) is called before state [ETH-](#page-91-6)[SWT\\_STATE\\_PORTINIT\\_COMPLETED](#page-91-6) is reached, the Ethernet switch driver shall raise

**[SWS\_EthSwt\_00436]** d[ETHSWT\\_STATE\\_PORTINIT\\_COMPLETED](#page-91-6) shall be reached

**Note:** [ETHSWT\\_STATE\\_PORTINIT\\_COMPLETED](#page-91-6) can be reached either by the function

28 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[EthSwt\\_Init](#page-98-6) or by a background task (see [\[SWS\\_EthSwt\\_91104\]](#page-173-7)).

**[SWS\_EthSwt\_00437]** d[ETHSWT\\_STATE\\_ACTIVE](#page-91-5) shall be reached, when the Ether-

**Note:** The initialization of the Ethernet switch takes longer than the initialization of the

Cable diagnostic measurement is triggered by calling [EthSwt\\_RunPortCableDiag](#page-151-3)[nostic](#page-151-3). The current state of the cable diagnostic measurement is polled by calling [EthSwt\\_GetPortCableDiagnosticsResult](#page-151-4). If [EthSwt\\_GetPortCableDiag](#page-151-4)[nosticsResult](#page-151-4) return with other value then ETHTRCV\_CABLEDIAG\_PENDING, then

Its up to the caller to re-trigger cable diagnostic again, if the measurement failed by

**[SWS\_EthSwt\_00428]** dThe cable diagnostic APIs ([EthSwt\\_RunPortCableDiag](#page-151-3)[nostic](#page-151-3), [EthSwt\\_GetPortCableDiagnosticsResult](#page-151-4)) shall only be called for Ethernet switch ports of a Ethernet switch, where the Ethernet switch ports reference an

**Note:** The upper layer is a CDD that triggers the cable diagnostic measurement and maintains the cable diagnostic result. The EthSwt forwards the API calls to the EthTrcv

The EthSwt driver module supports the configuration of frame preemption per [Eth-](#page-245-1)[SwtPort](#page-245-1) (see [\[7,](#page-13-8) IEEE Std 802.1Q-2022]), if the Ethernet switch hardware support the functionality. By default it is assumed that Ethernet switch hardware is not supposed to perform or not even capable of frame preemption, thus [EthSwtFramePreemptio-](#page-246-0)

<span id="page-28-2"></span>**[SWS\_EthSwt\_CONSTR\_00527] Ethernet switch hardware support for frame pre-**

dIf and only if an Ethernet switch hardware supports frame preemption, then it shall be

29 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

allowed to set [EthSwtFramePreemptionEnable](#page-246-0) to TRUE per [EthSwtPort](#page-245-1).c

net switch initialization has finished.c

<span id="page-28-0"></span>**7.1.4 Handling of cable diagnostic**

the cable diagnostic has finished.

returning ETHTRCV\_CABLEDIAG\_ERROR.

<span id="page-28-1"></span>**7.1.5 Support of frame preemption**

[nEnable](#page-246-0) is set to FALSE on all [EthSwtPort](#page-245-1)s.

(see [\[SWS\\_EthSwt\\_00429\]](#page-151-5) and [\[SWS\\_EthSwt\\_00346\]](#page-152-1)).

Ethernet switch ports.

Ethernet transceiver.c

**emption**

*Status:* DRAFT

<span id="page-29-1"></span>**[SWS\_EthSwt\_CONSTR\_00528] Frame preemption enabling per [EthSwtPort](#page-245-1)**

dIf [EthSwtFramePreemptionEnable](#page-246-0) is set to TRUE for an [EthSwtPort](#page-245-1), then frame preemption handling shall be enabled on ingress and on egress, for this [Eth-](#page-245-1)[SwtPort](#page-245-1). Otherwise frame preemption handling shall be disabled for this [EthSwt-](#page-245-1)

Note: On a [EthSwtPort](#page-245-1) that has frame preemption handling enabled, preemptable Ethernet frames can be preempted on egress by interspersing express Ethernet

<span id="page-29-2"></span>**[SWS\_EthSwt\_CONSTR\_00529] Frame preemption status classification of pre-**

dIf [EthSwtFramePreemptionEnable](#page-246-0) is set to TRUE for an [EthSwtPort](#page-245-1), then all Ethernet frames in the [EthSwtPortQueue](#page-266-1)s of the corresponding [EthSwt-](#page-254-1)[PortEgress](#page-254-1) are classified as preemptable Ethernet frames, where the [EthSwt-](#page-268-0)[TrafficClassToPreemptionStatusAssignment](#page-268-0) is set to [ETHSWT\\_TRAFFIC\\_-](#page-268-1)

<span id="page-29-3"></span>**[SWS\_EthSwt\_CONSTR\_00530] Frame preemption status classification of ex-**

dIf [EthSwtFramePreemptionEnable](#page-246-0) is set to TRUE for an [EthSwtPort](#page-245-1), then all Ethernet frames in the [EthSwtPortQueue](#page-266-1)s of the corresponding [EthSwt-](#page-254-1)[PortEgress](#page-254-1) are classified as express Ethernet frames, where the [EthSwtTraffic-](#page-268-0)[ClassToPreemptionStatusAssignment](#page-268-0) is set to [ETHSWT\\_TRAFFIC\\_CLASS\\_-](#page-268-2)

Frame preemption is working on a per link basis. Thus, both ends of the link need to support the frame preemption, otherwise it does not work properly. In dynamic networks the frame preemption capability between peers is negotiated via dedicated layer 2 protocols (e.g. LLDP). However, such protocols are not supported by AUTOSAR. Automotive networks are in addition rather statically designed, rendering those protocols unnecessary, as a proper communication network design is ensured by the system description (see [\[14\]](#page-13-15)), such that a system-wide consistent support of frame preemption

The Ethernet frame inspection with per-stream filtering can be supported by the AUTOSAR firewall module to perform more advanced inspection techniques like state-

30 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**emptable Ethernet frames on egress per traffic class**

**press Ethernet frames on egress per traffic class**

can be ensured by the configuration and the data model.

<span id="page-29-0"></span>**7.1.6 Interaction with the Firewall module**

*Status:* DRAFT

[Port](#page-245-1).c

frames.

*Status:* DRAFT

*Status:* DRAFT

[EXPRESS](#page-268-2).c

[CLASS\\_PREEMPTABLE](#page-268-1).c

ful packet inspection and deep packet inspection. This chapter describes the functionality required by the Firewall module in the EthSwt driver to perform efficient Ethernet frame inspection and filtering supported by per-stream filtering. More details about the interaction between the firewall module and per-stream filtering can be found in

When an Ethernet frame is passed to the firewall for inspection, it has already passed the inspection by per-stream filtering. The firewall needs to know the perstream filtering filter rule that allows the Ethernet frame to pass. This filter rule is modeled by the StreamHandleIdentifier in the EthSwt driver. The value of the StreamHandleIdentifier can be added by the switch core to the Ethernet frame by modifying the Ethernet frame header and adding Ethernet frame meta information to the network packet. This meta information is however not standardized and depends

dWhen [EthSwt\\_ExtractStreamHandleIdx](#page-170-4) is called, the EthSwt driver shall extract the StreamHandleIdentifier from the passed Ethernet frame, write the value to

Many switches support counting statistics of the per-stream filtering filter rules, i.e., they count how often the filter rules provided matches to Ethernet frame. The firewall module requires this statistics information to raise Security Events (SEvs) to the IdsM. The counting statistics is typically implemented in terms of buckets, where

<span id="page-30-1"></span>**Figure 7.3: Example configuration of buckets counting matches of per-stream filtering**

31 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

a bucket counts the number of matches for multiple filter rules (see [Figure](#page-30-1) [7.3\)](#page-30-1)

**Extraction of StreamHandleIdentifier from Ethernet frame**

CP\_SWS\_Firewall.

on the switch vendor.

<span id="page-30-0"></span>**[SWS\_EthSwt\_00500]**

**filter rules**

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00011](#page-19-6)

the [StreamHandleIdxPtr](#page-170-5) and return E\_OK.c

**Read out of StreamHandleIdentifier counting statistics**

<span id="page-31-1"></span>**[SWS\_EthSwt\_00524] Triggering stream statistics readout**

configured streams) from the Ethernet switch given with SwitchIdx.c

<span id="page-31-2"></span>**[SWS\_EthSwt\_00525] Concatenating stream statistics for buckets**

stream statistics of each available bucket as EthStreamStatisticCounter.c

<span id="page-31-3"></span>**[SWS\_EthSwt\_00526] Indicating the availability of stream statistics**

dWhen [EthSwt\\_GetStreamStatistics](#page-170-6) is called, the EthSwt driver shall trigger to read out the stream statistics (i.e. count values for the buckets which refer to the

dWhen [EthSwt\\_GetStreamStatistics](#page-170-6) has been called and the EthSwt driver performs the reading of the stream statistics, then the EthSwt driver shall concatenate the

dWhen [EthSwt\\_GetStreamStatistics](#page-170-6) has been called and the EthSwt driver finalized the reading of the stream statistics, then the EthSwt driver shall call EthIf\_- StreamStatisticsIndication with NumberOfBuckets set to the number of buckets and ListOfBucketsPtr set to the start address where the concatenated stream statis-

Depending on the switch type, the bucket values are either reset upon read-out or keeping their count values. The EthSwt driver shall provide a uniform handling of the count values independent of the switch type to ensure correct handling of the count

dThe EthSwt driver shall provide monotonically increasing count values via EthIf\_- StreamStatisticsIndication starting with 0 upon boot up. If the count values are reset by the Ethernet switch upon read-out, the EthSwt driver shall return the sum of accumulated count values since boot up and the current count values with each call

The firewall module can be switched by the BswM into different states, i.e., it can be switched to enable a different set of firewall rules to be active. This use-case also extends to the per-stream filtering filter rules, which should follow the state of the

32 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

tics result is stored.c

values in the firewall module

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00011](#page-19-6)

of EthIf\_StreamStatisticsIndication.c

firewall module to ensure coherent packet filtering.

**Runtime management of per-stream filtering filter rules**

<span id="page-31-0"></span>**[SWS\_EthSwt\_00502]**

*Upstream requirements:* [FO\\_RS\\_Fw\\_00011](#page-19-6)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00011](#page-19-6)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00011](#page-19-6)

<span id="page-32-2"></span>**[SWS\_EthSwt\_00503]**

<span id="page-32-3"></span>**[SWS\_EthSwt\_00504]**

*Status:* DRAFT

<span id="page-32-0"></span>**7.1.7 Functional Description**

<span id="page-32-4"></span>**[SWS\_EthSwt\_00226]**

part of this specification.

sequential steps.c

<span id="page-32-1"></span>**7.1.7.1 Learning Phase at Start-up**

*Upstream requirements:* [SRS\\_Eth\\_00087](#page-20-2)

*Upstream requirements:* [FO\\_RS\\_Fw\\_00011](#page-19-6)

to the current activity status of this filter rule.c

c

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_Fw\\_00011](#page-19-6)

dWhen [EthSwt\\_SetStreamState](#page-171-2) is called, the EthSwt driver shall set the filter rule

dAfter successfully setting the filter rule active/passive according to [\[SWS\\_EthSwt\\_00503\]](#page-32-2), the EthSwt driver shall call EthIf\_StreamStateIndication for this [StreamHandleIdx](#page-171-3) with StreamHandleIdxActivityStatus set

dThe switch driver shall support a learning phase which can be divided into several

Note: After assembly and initial power-up of the network, three learning phases follow which include MAC-Learning and IP-Address Assignment. Afterwards the learned parameters are stored to one or several non-volatile memories to make them available for subsequent start-ups. This process is shown in [Figure](#page-33-0) [7.4.](#page-33-0) As an example for triggering this process, the DCM receives a diagnostic request via a bus system or a broadcast message in the Ethernet network. This diagnostic request can be forwarded to an SWC which triggers the auto-configuration process. However, the trigger is not

33 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

of the StreamHandleIdentifier identified by the [StreamHandleIdx](#page-171-3) to

• Passive, if StreamHandleIdxActivityStatus is set to FALSE

• Active, if StreamHandleIdxActivityStatus is set to TRUE

<span id="page-33-0"></span>**Figure 7.4: Learning Process**

MAC-Learning (Optional Step): In this phase, messages need to be sent through the network and the switch will learn new MAC addresses (cf. [Figure](#page-35-0) [7.5](#page-35-0) or [Figure](#page-36-0) [7.6\)](#page-36-0). These MAC-addresses will be stored in addition to predefined addresses, e.g. multicast MAC addresses which are configured during the vehicle network design. If static learning is executed, i.e. MAC address will be persistently stored, it might be possible

If software MAC learning is supported by switch hardware and the switch hardware expects an external microcontroller (see Variant 2 and 3 in [Figure](#page-24-2) [7.1\)](#page-24-2), packets with unknown MAC Source Address will be routed to this microcontroller. The MAC learning is done by integration code. It is intentionally not defined where this algorithm is located

• SVL (shared VLAN learning): the Ethernet switch considers the source MAC address from a received Ethernet frame and the ingress port from where the

• IVL (independent VLAN learning): the Ethernet switch considers the source MAC address and the VLAN-ID from a received Ethernet frame and the ingress port from where the Etherent frame was received to create an entry for the ARL table

Ethernet switched network topologies where it is granted, that a MAC source address appears exlusively at the same Ethernet switch port only, would most likely use the SVL as MAC address learning mode. Otherwise IVL needs to be used as MAC ad-

34 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

within the AUTOSAR stack as this might need a very time-optimized solution.

[\[7,](#page-13-8) IEEE802.1Q] define 2 different modes for MAC address learning phase:

Etherent frame was received to create an entry for the ARL table

to add dynamically learned entries in the tables.

dress learning mode in order to have an unambiguous assignment of the MAC source

dThe Ethernet switch shall consider the MAC source address of the received Ethernet frame and the ingress port from where the Ethernet frame was received for the creation

• the address learning phase has been activated (see [EthSwt\\_SetMacLearn-](#page-126-3)

dThe Ethernet switch shall consider the MAC source address of the received Ethernet frame and the VLAN-ID of the received Ethernet frame and the ingress port from where the Ethernet frame was received for the creation of an entry in the ARL table, if all

• the address learning phase has been activated (see [EthSwt\\_SetMacLearn-](#page-126-3)

As stated before the EthSwt configuration could contain predefined MAC address, which are statically added to the Ethernet switch ARL table. The configuration of those predefined MAC address is constrained by the used [EthSwtMacAddressLearn](#page-213-0)[ingMode](#page-213-0): either having VLAN membership relation if using [IVL](#page-213-2) as [EthSwtMacAd](#page-213-0)[dressLearningMode](#page-213-0), or having no VLAN membership relation if using [SVL](#page-213-1) as [Eth-](#page-213-0)

<span id="page-34-2"></span>**[SWS\_EthSwt\_CONSTR\_00446] SVL predefined MAC address configuration** dif [EthSwtMacAddressLearningMode](#page-213-0) is set to [SVL](#page-213-1), then all configured [EthSwtMac-](#page-219-1)[ForwardingTable](#page-219-1) shall have no [EthSwtVlanMembershipRef](#page-221-1) configured at the

<span id="page-34-3"></span>**[SWS\_EthSwt\_CONSTR\_00447] IVL predefined MAC address configuration** dif [EthSwtMacAddressLearningMode](#page-213-0) is set to [IVL](#page-213-2), then all configured [EthSwtMac-](#page-219-1)[ForwardingTable](#page-219-1) shall have a [EthSwtVlanMembershipRef](#page-221-1) configured at the af-

35 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

address to an Ethernet switch port by considering additionally the VLAN-ID.

<span id="page-34-0"></span>**[SWS\_EthSwt\_00444] SVL MAC address learning mode**

of an entry in ARL table, if all following conditions are valid:

• [EthSwtMacAddressLearningMode](#page-213-0) is set to [SVL](#page-213-1)

<span id="page-34-1"></span>**[SWS\_EthSwt\_00445] IVL MAC address learning mode**

• [EthSwtMacAddressLearningMode](#page-213-0) is set to [IVL](#page-213-2)

*Upstream requirements:* [SRS\\_Eth\\_00087](#page-20-2)

*Upstream requirements:* [SRS\\_Eth\\_00087](#page-20-2)

following conditions are valid:

[SwtMacAddressLearningMode](#page-213-0).

affected [EthSwtConfig](#page-210-1)c

fected [EthSwtConfig](#page-210-1)c

[ingMode](#page-126-3))

[ingMode](#page-126-3))

c

c

[Figure](#page-35-0) [7.5](#page-35-0) depict an example for a MAC address learning within the Ethernet switch where [EthSwtMacAddressLearningMode](#page-213-0) is set to [SVL](#page-213-1). Please note, the figure depict only a logic view on the Ethernet switch behavoiur for the MAC address learning

<span id="page-35-0"></span>**Figure 7.5: Example for a MAC address learning within the Ethernet switch with [Eth-](#page-213-0)**

[Figure](#page-36-0) [7.6](#page-36-0) depict an example for a MAC address learning within the Ethernet switch where [EthSwtMacAddressLearningMode](#page-213-0) is set to [IVL](#page-213-2). Please note, the figure depict only a logic view on the Ethernet switch behavoiur for the MAC address learning

36 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

phase and not an implementation.

**[SwtMacAddressLearningMode](#page-213-0) is set to [SVL](#page-213-1)**

phase and not an implementation.

<span id="page-36-0"></span>**Figure 7.6: Example for a MAC address learning within the Ethernet switch with [Eth-](#page-213-0)**

Note: Ingress filtering is always activated, therefore only known VLANs can be learnt

IP-Address Assignment: In this phase, ECUs without a predefined IP-address will start to acquire an IP-address via DHCP (cf. [Figure](#page-37-2) [7.7\)](#page-37-2). Thus, these ECUs will run a DHCP-client while the ECU with the switch will run a DHCP server. In order to be able to assign always the same IP-address to a certain node, the DHCP server needs the information at which port the MAC address has been received. This port information can be interpreted as a "domain name" in the internet which is resolved to an IP address using a domain name server (DNS). With this port information the DHCPserver will assign the IP-address according to the IP-Assignment Table to the node. As mentioned above, this allows the assignment of MAC addresses by the Tier 1 and assignment of IP addresses by the OEM. With this mechanism it is also possible to assign different IP addresses to several VLANs at the same port. For this purpose, the IP-Assignment Table needs to be extended with a VLAN-column. Please note that the

37 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**[SwtMacAddressLearningMode](#page-213-0) is set to [IVL](#page-213-2)**

MAC-Learning-Phase can be combined with this phase.

<span id="page-37-2"></span>**Figure 7.7: IP-address assignment via DHCP**

dThe function [EthSwt\\_StoreConfiguration](#page-125-5) shall request to store the configuration of the learned MAC/Port tables of a switch in a persistent manner. This can be done in two ways: 1.) Reading out the parameters and storing them in the NV-RAM of the host CPU using the NV-RAM manager. 2.) Advising the switch to store the

In both alternatives [<EthSwtPersistentConfigurationResultCallback>](#page-172-4) shall be invoked if [EthSwtPersistentConfigurationResultCallback](#page-199-0) is configured. In case of storage to switch local NV-RAM, JobResult shall be set to NVM\_REQ\_OK

dThe function [EthSwt\\_ResetConfiguration](#page-125-6) shall request to reset the configuration of the learned MAC/Port tables of a switch in a persistent manner. This can be done in two ways: 1.) Overwriting the learned parameters in the NV-RAM of the host CPU with preconfigured default values. 2.) Advising the switch to reset the learned

38 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-37-0"></span>**[SWS\_EthSwt\_00087]**

<span id="page-37-1"></span>**[SWS\_EthSwt\_00092]**

*Upstream requirements:* [SRS\\_Eth\\_00087,](#page-20-2) [SRS\\_Eth\\_00122](#page-21-0)

to indicate success or to NVM\_REQ\_NOT\_OK to indicate failure.c

*Upstream requirements:* [SRS\\_Eth\\_00122,](#page-21-0) [SRS\\_Eth\\_00087](#page-20-2)

configuration data in its local NV-RAM.

configuration data in its local NV-RAM.

In both alternatives [<EthSwtPersistentConfigurationResultCallback>](#page-172-4) shall be invoked if [EthSwtPersistentConfigurationResultCallback](#page-199-0) is configured. In case of storage to switch local NV-RAM, JobResult shall be set to NVM\_REQ\_OK

dThe function [EthSwt\\_GetPortMacAddr](#page-109-4) shall return the port index over which the given MAC-address is reachable within the indexed switch. If for the PortIdxPtr the maximal possible value (255) is returned the given MAC address cannot be reached via a port of this switch. If multiple ports were found the API returns E\_NOT\_OK.c

<span id="page-38-2"></span>**[SWS\_EthSwt\_00163]** dThe Ethernet Switch driver shall support an API which allows to reset learned parameters like address resolution tables by using the API [EthSwt\\_-](#page-125-6)

**[SWS\_EthSwt\_00407]** dUnused ARL table entries shall be removed from the ARL table after the timeout configured via [EthSwtArlTableEntryTimeout](#page-211-0), if this pa-

As shown in [Figure](#page-39-0) [7.8,](#page-39-0) the Ethernet switch consists of a certain number of Ethernet switch ports. A single physical Ethernet port is logically divided in an ingress port and an egress port. A frame is received by an Ethernet switch port in the role of an ingress port. This frame is processed within the Ethernet switch and most likely forwarded to one or more Ethernet switch ports in the role of an egress port. This process is called the "frame forwarding process". A frame forwarding process considers among others

• An Ethernet frame is typically not forwarded to the Ethernet switch port where it

• A unicast Ethernet frame could be forwarded to exactly one egress port. (Please note, for some reasons (e.g. mirroring or unkown unicast Ethernet frame) a uni-

• A multicast Ethernet frame (e.g. SOME/IP-SD offer frame) could be forwarded to

• A broadcast Ethernet frame (e.g. ARP frame) is forwarded to all egress ports

except the Ethernet switch port from where the frame has been received.

Please note: The route of the frame within an Ethernet switch from an ingress port to

39 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

cast Ethernet frame may forwarded to multiple egress ports)

one or multipe egress ports is called "internal frame route".

to indicate success or to NVM\_REQ\_NOT\_OK to indicate failure.c

*Upstream requirements:* [SRS\\_Eth\\_00087,](#page-20-2) [SRS\\_Eth\\_00181](#page-22-1)

<span id="page-38-1"></span>**[SWS\_EthSwt\_00061]**

[ResetConfiguration](#page-125-6).c

the follwoing points:

has been received.

one or more egress ports.

rameters is present in the configuration.c

<span id="page-38-0"></span>**7.1.7.2 Frame forwarding process**

P6 P7 P8 P9 P…

Ethernet switch

Frame forwarding process

<span id="page-39-0"></span>P1 P2 P3 P4 P5 P6 P7 P8 P9 P…

**Figure 7.8: Simplified frame forwarding process within an Ethernt switch**

The forwarding process consists of multiple frame processing stages. Some frame processing stages are always performed (e.g. check of VLAN membership ) and some frame processing stages are performed if they are configured (e.g. flow metering). A frame processing stage may qualify a received frame as invalid. Such a frame is discarded and therefore not forwarded to the subsequential frame processing stage. [\[7,](#page-13-8) IEEE Std 802.1Q] specifies the frame forwarding process and particular frame processing stages. [Figure](#page-40-1) [7.9](#page-40-1) shows an overview of the processing stages which are

40 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

P4 P5

VLAN Membership

Rx

Tx

Egress

supported by AUTOSAR (please refer to [Section](#page-15-1) [4.1\)](#page-15-1)

Ingress P1

P2 P3

Ethernet switch

Ingress filtering

Stream Identification (optional) Priority-code-point regeneration

Ensure VLAN-ID and priority availability

Egress filtering Frame filtering

Per-stream filtering and policing (optional)

Shapers and Transmission selection

Queueing frames

Priority-code-point encoding and VLAN forwarding (tagged or untagged)

P1 P2 P3 P4 P5 P6 P7 P8 P9 P…

**Figure 7.9: Overview of frame processing stages within an Ethernet switch supported**

Most likely Ethernet frames are not modified in an Ethernet switch. Important information which impact the Ethernet frame attributes (e.g. VLAN-ID, priority) are kept in a separate memory section for each Ethernet frame while traveling through the processing stages. In this specification such a section is called "Ethernet frame meta information". If an Ethernet frame arrive at an ingress port, a Ethernet frame meta information is assigned to this Ethernet frame. The Ethernet frame meta information contain important state values (e.g. stream handle id). Available entries in the Ethernet frame meta information could be updated (e.g. destination port vector, priority). The Ethernet frame meta information is available along the internal frame route. At the very last processing stage all relevant entries of the Ethernet frame meta information which

impact the Ethernet frame attributes are written to the Ethernet frame.

<span id="page-40-0"></span>**7.1.7.2.1 Ensure VLAN-ID and priority availability**

The following chapters describe the behaviour of the supported processing stages.

AUTOSAR Ethernet switches are exclusively VLAN-aware (refer to chapter [Section](#page-15-1) [4.1\)](#page-15-1). If an Ethernet frame is received, then an AUTOSAR Ethernet switch ensures the availability of a VLAN-ID and a priority for this Ethernet frame before forwarding to the next processing stage. Therefore the so-called "frame type acceptance filter", "port-based VLAN classification" and "priority-code-point decoding" is performed by an

41 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

P4 P5 P6 P7 P8 P9 P…

VLAN Membership

Rx

Tx

**by AUTOSAR**

<span id="page-40-1"></span>Egress

Ingress P1

Ingress processing stages

Egress processing stages

P2 P3

Ethernet switch. The following chapters describe how to ensure VLAN-ID and priority

Ethernet frames carrying a TPID set to 0x8100 are considered as tagged Ethernet frames, i.e. they carry a VLAN-tag. For Ethernet frames which are received without an VLAN-tag, a specific Ethernet switch handling could be configured via the AUTOSAR

• Drop all untagged Ethernet frames at ingress side of the Ethernet port where the

• Tag all untagged Ethernet frames at ingress side with a default VLAN and default

Note: The handling of untagged Ethernet frames by the Ethernet switch is expected to be performed before all other modifications of the VLAN (e.g. VLAN modification). This applies also for the VLAN priority handling, which is expected to be performed before

Basically, an Ethernet switch tag all Ethernet frames internally for its internal processing with hardware specific default value for a VLAN-tag. This hardware specific default value can be overwritten via [EthSwtPortIngressDefaultVlan](#page-278-0) and [EthSwtPort-](#page-277-0)

dIf [EthSwtPortIngressDefaultVlan](#page-278-0) and [EthSwtPortIngressDefaultPri](#page-277-0)[ority](#page-277-0) for a particular Ethernet port is available, then the default VLAN and the default priority of this hardware Ethernet switch port shall be configured with the available

dA configuration of an ingress port shall be rejected as invalid, where [EthSwtPort-](#page-278-1)[IngressDropUntagged](#page-278-1) is set to TRUE, and the parameters [EthSwtPortIngress-](#page-278-0)[DefaultVlan](#page-278-0) and [EthSwtPortIngressDefaultPriority](#page-277-0) are configured (multi-

42 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Implementation Hint:** A VLAN-tag consist of a VLAN-ID and the VLAN priority.

There are two ways to handle untagged Ethernet frames at ingress side:

a Traffic Class assignement (see subsequential chapters) is done.

[IngressDefaultPriority](#page-277-0) per Ethernet switch port

**7.1.7.2.1.1 Handling of untagged Ethernet frames**

availability.

Ethernet switch driver.

VLAN priority.

Ethernet frame was received

<span id="page-41-0"></span>**[SWS\_EthSwt\_CONSTR\_00452]**

<span id="page-41-1"></span>**[SWS\_EthSwt\_CONSTR\_00453]**

plicity of both parameters are 0).c

*Status:* DRAFT

*Status:* DRAFT

values.c

<span id="page-42-0"></span>**[SWS\_EthSwt\_00611]**

*Status:* DRAFT

ured or none of them.c

<span id="page-42-1"></span>**[SWS\_EthSwt\_00612]**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00121](#page-21-1)

processing by the Ethernet switch.c

[TAGGED](#page-320-0) (see [Section](#page-51-2) [7.1.7.2.4.1\)](#page-51-2)

ernet frames.

**7.1.7.2.1.2 Handling of double tagged Ethernet frames**

*Status:* DRAFT

<span id="page-42-2"></span>**[SWS\_EthSwt\_CONSTR\_00454]**

*Upstream requirements:* [SRS\\_Eth\\_00121](#page-21-1)

dIf parameter [EthSwtPortIngressDropUntagged](#page-278-1) of an specific ingress port is set to TRUE and a Ethernet frame without a VLAN-tag (untagged Ethernet frame) is re-

dA configuration of an specific ingress port shall either have both parameters [EthSwt-](#page-278-0)[PortIngressDefaultVlan](#page-278-0) and [EthSwtPortIngressDefaultPriority](#page-277-0) config-

dIf parameter [EthSwtPortIngressDropUntagged](#page-278-1) of an specific ingress port is set to FALSE, the parameters [EthSwtPortIngressDefaultVlan](#page-278-0) and [EthSwtPort-](#page-277-0)[IngressDefaultPriority](#page-277-0) are configured and a Ethernet frame without a VLANtag (untagged Ethernet frame) is received at this specific ingress port, then the default vlan and default priority shall be assigend to this Ethernet frame and handled for further

Note: If a Ethernet frame shall be sent without a VLAN-tag (untagged Ethernet frame) of a specific VLAN-ID and on a particular egress port, then [EthSwtVlanForward](#page-319-1)[ingType](#page-319-1) of this VLAN-ID at this Ethernet port need to be set to [ETHSWT\\_SENT\\_UN-](#page-320-0)

AUTOSAR support to configure the handling for so-called "double tagged" Ethernet frames per Ethernet switch. Double tagged Ethernet frames contain two VLAN-tags. The first tag is called "S-TAG" (service provider tag) and the second tag is called "C-TAG" (customer tag). Per default the forwarding of double tagged frames is supported. In the forwarding process the S-TAG is considered. For some use cases it is necessary to avoid handdling of such Ethernet frames. Therefore a boolean parameter [EthSwt-](#page-212-0)[DropDoubleTagged](#page-212-0) is available. The Ethernet Switch Driver supports a configuration of dropping double tagged frames via the configuration parameter [EthSwtDropDou](#page-212-0)[bleTagged](#page-212-0), if the Ethernet switch hardware supports dropping of double tagged Eth-

43 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

ceived at this specific ingress port, then this Ethernet frame shall be dropped.c

<span id="page-43-1"></span>**[SWS\_EthSwt\_00233]**

has been received.c

**Priority Regeneration Table**

<span id="page-43-2"></span>**[SWS\_EthSwt\_00178]**

[atedPriority](#page-289-1).c

<span id="page-43-3"></span>**[SWS\_EthSwt\_00614]**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00180](#page-22-2)

*Status:* OBSOLETE *Upstream requirements:* [SRS\\_Eth\\_00121](#page-21-1)

**Ingress PCP**

Regenerated PCP

TPID for the outer VLAN-tag.

*Upstream requirements:* [SRS\\_Eth\\_00114](#page-20-3)

<span id="page-43-0"></span>**7.1.7.2.2 Priority-Code-Point-Regeneration**

dIf parameter [EthSwtDropDoubleTagged](#page-212-0) is set to TRUE, double tagged Ethernet frames shall be dropped independent on which Ethernet switch port this Ethernet frame

Note: Dropping of double tagged Ethernet frames depend on the configuration of the

If an Ethernet frame pass the processing stage to ensure VLAN-ID and priority availability, then the co-called "priority regeneration" is performed. This processing step is mandatory and will always be executed. The PCP-field (priority code point) within an VLAN-tag of an received Ethernet frame can be modified at an ingress port of an Ethernet switch. For this purpose a so-called priority regeneration table has to be defined:

**0 1 2 3 4 5 6 7**

0 1 2 3 4 5 6 7

**Table 7.1: In this table, the "Ingress PCP" is mapped to the "Regenerated PCP".**

dReplaced by [\[SWS\\_EthSwt\\_00614\]](#page-43-3). The switch configuration shall support the configuration how the PCP field of incoming Ethernet frames will be modified before they are forwarded to the egress port, i.e. a priority regeneration table can be configured (Please refer to [EthSwtPortPriorityRegeneration](#page-288-1),[EthSwtPortPriorityRe](#page-288-2)[generationIngressPCP](#page-288-2) and [EthSwtPortPriorityRegenerationRegener-](#page-289-1)

dIf an Ethernet frame is forwarded within an Ethernet switch, then the Ethernet switch shall perform a PCP regeneration for the PCP of this Ethernet frame by considering the configured priority regeneration table (see [EthSwtPortPriorityRegen](#page-288-1)[eration](#page-288-1),[EthSwtPortPriorityRegenerationIngressPCP](#page-288-2) and [EthSwtPort-](#page-289-1)

44 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[PriorityRegenerationRegeneratedPriority](#page-289-1)) available at the [EthSwtPort-](#page-277-1)

Please note: If no modification is required, than the PCP ingress and PCP regenerated

If an Ethernet frame pass the "priority-code-point regeneration" than a so-called "stream identification" could be performed by an Ethernet switch, if this processing stage is configured. Otherwise the Ethernet switch forward the Ethernet frame to the

[\[15,](#page-13-16) IEEE Std 802.1CB] defines stream identification. A stream identification is the mandatory pre-condition to perform "per-stream filtering and policing" in a later processing stage. The stream identification function is used to identify a Ethernet frame according particular Ethernet frame attributes. If the Ethernet frame match, then a so-called "stream handle id" is assigned to the Ethernet frame. Therefore the stream handle id is added to Ethernet frame meta information. If the Ethernet frame reaches the processing stage "per-stream filtering and policing", then this stream handle id is used to find a corresponding [EthSwtStreamFilterEntry](#page-236-2) to perform e.g. a flow

If the Ethernet switch HW supports this feature, then it can be configured by using the sub container [EthSwtStreamIdentificationTable](#page-292-1). [EthSwtStreamIden](#page-292-1)[tificationTable](#page-292-1) represents a table, where multipe [EthSwtStreamIdentifica](#page-294-1)[tionEntry](#page-294-1)s form an ordered list. Each entry represents an stream identification definition. The stream identification definition applies to streams within an Ethernet switch. Ethernet frames (i.e. streams) are received by an ingress port. A stream identification could be defined in dependency of ingress ports or independent of ingress ports. Therefore a stream identification could reference 0...n ingress ports ([EthSwtPort-](#page-277-1)

dIf an [EthSwtStreamIdentificationEntry](#page-294-1) is configured, then it shall be possible that this [EthSwtStreamIdentificationEntry](#page-294-1) could reference none, one or

45 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

multiple ingress via [EthSwtStreamIdentificationIngressPortRef](#page-296-1).c

[Ingress](#page-277-1), where this Ethernet frame was received.c

should have the same value.

metering.

[Ingress](#page-277-1)).

*Status:* DRAFT

<span id="page-44-1"></span>**[SWS\_EthSwt\_CONSTR\_00464]**

<span id="page-44-0"></span>**7.1.7.2.3 Stream identification**

next processing stage "ingress filtering".

<span id="page-45-0"></span>**[SWS\_EthSwt\_00465]**

<span id="page-45-1"></span>**[SWS\_EthSwt\_00467]**

*Status:* DRAFT

<span id="page-45-2"></span>**[SWS\_EthSwt\_00469]**

*Status:* DRAFT

internal stream route match.c

*Upstream requirements:* [SRS\\_Eth\\_00178](#page-22-3)

will be forwarded to the next frame processing stage.

*Status:* DRAFT

the referencing ingress ports.c

*Status:* DRAFT

<span id="page-45-3"></span>**[SWS\_EthSwt\_CONSTR\_00468]**

[SwtPortIngress](#page-277-1) exclusively one time.c

*Upstream requirements:* [SRS\\_Eth\\_00178](#page-22-3)

*Upstream requirements:* [SRS\\_Eth\\_00178](#page-22-3)

dIf an [EthSwtStreamIdentificationEntry](#page-294-1) references one or multiple ingress ports, then the stream identification shall be processed for streams received via any of

dIf an [EthSwtStreamIdentificationEntry](#page-294-1) references no ingress ports, then the stream identification shall be processed for all streams received via any ingress port.c

dIf a configured [EthSwtStreamIdentificationEntry](#page-294-1) references an [EthSwt-](#page-277-1)[PortIngress](#page-277-1), then this stream identification definition shall reference the same [Eth-](#page-277-1)

The configuration of an [EthSwtStreamIdentificationEntry](#page-294-1) which references ingress ports define the dependency between an [EthSwtStreamIdentificatio](#page-294-1)[nEntry](#page-294-1) and the stream route of a received Ethernet frame (i.e. stream) within an

dIf an Ethernet frame (i.e stream) has been received, then the stream identification shall be processed by configured [EthSwtStreamIdentificationEntry](#page-294-1) where the

Multiple [EthSwtStreamIdentificationEntry](#page-294-1)s are configured as an ordered list of an [EthSwtStreamIdentificationTable](#page-292-1). The position within the ordered list is defined with the configured value of [EthSwtStreamIdentificationPosition](#page-295-0). The list is processed in ascending order by the Ethernet switch. As soon as the first [EthSwtStreamIdentificationEntry](#page-294-1) matches, the Ethernet switch will threat this Ethernet frame according to the configuration that is associated with this [EthSwt-](#page-294-1)[StreamIdentificationEntry](#page-294-1). Subsequential [EthSwtStreamIdentificatio](#page-294-1)[nEntry](#page-294-1)s of the odered list will not be applied. In case a received Ethernet frame does not match any of the [EthSwtStreamIdentificationEntry](#page-294-1)s, the Ethernet frame

46 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Ethernet switch. Therefore this stream route is called the "internal stream route".

dEvery [EthSwtStreamIdentificationEntry](#page-294-1) shall have a unique position value configured via [EthSwtStreamIdentificationPosition](#page-295-0). The value shall start with 0 and continue in ascending order with no gaps for each subsequential [Eth-](#page-294-1)

Note: The position value forms a ordered list of [EthSwtStreamIdentificatio-](#page-294-1)

dIf a Ethernet frame (i.e stream) has been received, then the Ethernet switch shall check for a matching [EthSwtStreamIdentificationEntry](#page-294-1) in ascending order according the [EthSwtStreamIdentificationPosition](#page-295-0), starting with [EthSwt-](#page-295-0)

dIf a received Ethernet frame (i.e stream) does not match any [EthSwtStreamIden](#page-294-1)[tificationEntry](#page-294-1)s, the Ethernet frame shall be forwarded to the next frame pro-

An [EthSwtStreamIdentificationEntry](#page-294-1) consist of the [EthSwtStreamFilter-](#page-301-1)[Rule](#page-301-1) (multiplicity 1) a [EthSwtStreamHandleAssignment](#page-294-2) (multiplicity 1) and addi-

The elements of an [EthSwtStreamIdentificationEntry](#page-294-1) define the filter rules and filter actions. The order to perform the stream identification (apply filter rules,

dIf a Ethernet frame (i.e. stream) has been received and the internal stream route match to a configured [EthSwtStreamIdentificationEntry](#page-294-1), then this stream

2. If the [EthSwtStreamFilterRule](#page-301-1) identifies a match, the configured stream handle id (see [EthSwtStreamHandleAssignment](#page-294-2)) shall be added to the Eth-

47 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

cessing stage without applying any further stream identification handling.c

[StreamIdentificationPosition](#page-295-0) configured with value 0.c

tionally of the optional element [EthSwtStreamFilterAction](#page-297-0).

perform filter actions and further stream handling) is statically defined.

<span id="page-46-3"></span>**[SWS\_EthSwt\_CONSTR\_00470]**

[SwtStreamIdentificationEntry](#page-294-1).c

*Status:* DRAFT

[nEntry](#page-294-1)s

<span id="page-46-0"></span>**[SWS\_EthSwt\_00471]**

<span id="page-46-1"></span>**[SWS\_EthSwt\_00472]**

<span id="page-46-2"></span>**[SWS\_EthSwt\_00475]**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00178](#page-22-3)

identification shall be processed in the following order:

1. Apply the [EthSwtStreamFilterRule](#page-301-1)

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00178](#page-22-3)

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00178](#page-22-3)

ernet frame meta information and, if [EthSwtStreamFilterAction](#page-297-0) is config-

• It is implementation specific in which processing stage a configured [EthSwt-](#page-297-0)[StreamFilterAction](#page-297-0) is performed. For example, if the filter action [EthSwt-](#page-298-1)[StreamFilterActionDropFrame](#page-298-1) set to TRUE and a stream is identified, then it makes sense to immediatly drop the Ethernet frame and abort the forwarding process. But if the filter action is configured to [EthSwtStreamFilterAction-](#page-298-2)[DestinationPortModification](#page-298-2), then the action should be considered after

• If a filter rule is empty (no filter rule primitves configured (see [Section](#page-47-1) [7.1.7.2.3.1\)](#page-47-1)), then the Ethernet frame (i.e. stream) pass this filter per default. Thus, the configured stream handle id (see [EthSwtStreamHandleAssign](#page-294-2)[ment](#page-294-2)) is added to the Ethernet frame meta information. The stream processing

An [EthSwtStreamIdentificationEntry](#page-294-1) is considered as an empty stream identification definition, where none of the optional elements are defined. Thus, incoming Ethernet frames which match the internal stream route of an empty stream identification definition, always idenfied as match of this [EthSwtStreamIdentificationEn-](#page-294-1)

dA configured [EthSwtStreamIdentificationEntry](#page-294-1) where no optional elements are configured, shall be considered as empty stream identification, where incoming

An [EthSwtStreamIdentificationEntry](#page-294-1) has always a filter rule configured ([Eth-](#page-301-1)[SwtStreamFilterRule](#page-301-1)). [EthSwtStreamFilterRule](#page-301-1) defines which parts of a received Ethernet frame are considered for the filtering (e.g. MAC source address, IP destination address a.s.o). The [EthSwtStreamFilterRule](#page-301-1) could contain multiple filter rules. One particular filter rule (e.g. [EthSwtStreamFilterMACDestAddress](#page-308-1))

48 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

ured, consider the filter action to be performed

egress filtering is finalized.

proceed with the "ingress filtering"

c

Note:

[try](#page-294-1) per default.

<span id="page-47-0"></span>**[SWS\_EthSwt\_00476]**

*Status:* DRAFT

Ethernet frames always pass.c

is called a "filter rule primitive".

*Upstream requirements:* [SRS\\_Eth\\_00178](#page-22-3)

<span id="page-47-1"></span>**7.1.7.2.3.1 Stream identification and filter rules**

<span id="page-48-0"></span>**[SWS\_EthSwt\_00477]**

matching Ethernet frame.

<span id="page-48-1"></span>**[SWS\_EthSwt\_00478]**

<span id="page-48-2"></span>**[SWS\_EthSwt\_00479]**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00178](#page-22-3)

stream.c

primitive.c

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00178](#page-22-3)

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00178](#page-22-3)

dIf an [EthSwtStreamFilterRule](#page-301-1) have multiple filter rule primitives configured (e.g. [EthSwtStreamFilterMACSrcAddress](#page-310-2) and [EthSwtStreamFilterVlanId](#page-303-0)), then

Note: A received Ethernet frame (i.e. stream) matches the filter, if all configured filter rule primitives are matches. E.g. if [EthSwtStreamFilterMACSrcAddress](#page-310-2) and [EthSwtStreamFilterVlanId](#page-303-0) is configured, then a stream matches, if the source MAC address AND the VLAN-ID match the defined values. A stream where for example only the [EthSwtStreamFilterMACSrcAddress](#page-310-2) matches is considered as NOT

dIf a Ethernet frame (i.e. stream) has been received, the internal stream route for this Ethernet frame matches to an configured [EthSwtStreamIdentificationEn](#page-294-1)[try](#page-294-1), the [EthSwtStreamFilterRule](#page-301-1) of this [EthSwtStreamIdentificationEn](#page-294-1)[try](#page-294-1) have filter rule primitives configured (e.g. [EthSwtStreamFilterMACSrcAd](#page-310-2)[dress](#page-310-2) and [EthSwtStreamFilterVlanId](#page-303-0)) and the Ethernet frame matches all configured filter rule primitives, then this Ethernet frame shall be qualified as matching

dIf an Ethernet frame (i.e. stream) has been received, the internal stream route for this Ethernet frame matches to an configured [EthSwtStreamIdentificationEntry](#page-294-1) and a particular filter rule primitive in the [EthSwtStreamFilterRule](#page-301-1) of this entry is not configured, then this filter rule primitive shall be considered as matching filter rule

Note: Not configured filter rule primitives within an existing [EthSwtStreamFilter-](#page-301-1)[Rule](#page-301-1) are called "wildcard filter rule primitives". In order to qualify an Ethernet frame (i.e. stream) as matching stream, an Ethernet frame must match all filter rule primitives, as all filter rule primitives are AND-linked. Therefore, an empty [EthSwtStreamFil](#page-301-1)[terRule](#page-301-1), i.e. without any filter rule primitives configured, will match every received Ethernet frame where the internal frame route of Ethernet frame match to configura-

49 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

tion of the according [EthSwtStreamIdentificationEntry](#page-294-1).

the filter rule primitives shall be considered as AND-linked filter rules.c

**7.1.7.2.3.2 Stream identification and filter action**

[EthSwtStreamIdentificationEntry](#page-294-1).

*Upstream requirements:* [SRS\\_Eth\\_00178](#page-22-3)

*Upstream requirements:* [SRS\\_Eth\\_00178](#page-22-3)

*Upstream requirements:* [SRS\\_Eth\\_00178](#page-22-3)

to TRUE, then this Ethernet frame shall be dropped.c

frames with the same source MAC address shall be blocked.c

<span id="page-49-0"></span>**[SWS\_EthSwt\_00480]**

on this Ethernet frame.c

<span id="page-49-1"></span>**[SWS\_EthSwt\_00481]**

<span id="page-49-2"></span>**[SWS\_EthSwt\_00482]**

<span id="page-49-3"></span>**[SWS\_EthSwt\_00483]**

[tionVlanId](#page-301-2).c

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00178](#page-22-3)

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

An [EthSwtStreamIdentificationEntry](#page-294-1) could define a filter action ([EthSwt-](#page-297-0)[StreamFilterAction](#page-297-0)). The filter action describe the expected behaviour, if a matching stream has been detected. A filter action always refer to the filter rule of the same

dIf a Ethernet frame (i.e. stream) has been qualified as matching stream and an [EthSwtStreamFilterAction](#page-297-0) is configured, then this filter action shall be applied

dIf a filter action is applied on a Ethernet frame (i.e. stream) and the corresponding [EthSwtStreamFilterAction](#page-297-0) has [EthSwtStreamFilterActionDropFrame](#page-298-1) set

dIf a filter action is applied on a Ethernet frame (i.e. stream) and the corresponding [EthSwtStreamFilterAction](#page-297-0) [EthSwtStreamFilterActionBlockSource](#page-297-1) set to TRUE, then this Ethernet frame and all sub sequential receptions of Ethernet

dIf a filter action is applied on a Ethernet frame (i.e. stream) and the corresponding [EthSwtStreamFilterAction](#page-297-0) has an [EthSwtStreamFilterActionVlanModi](#page-300-1)[fication](#page-300-1) configured, then the VLAN-ID of this Ethernet frame shall be modified with the configured VLAN-ID given by [EthSwtStreamFilterActionVlanModifica-](#page-301-2)

An Ethernet switch determine the egress destination of an Ethernet frame within the forwarding process. An egress destination for an Ethernet frame could include one or multiple destination ports (egress ports). This egress destination could be modified if [EthSwtStreamFilterActionDestinationPortModification](#page-298-2) is configured.

50 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

The egress destination which is used for the modification is configured as reference to

dIf a filter action [EthSwtStreamFilterActionDestinationPortModification](#page-298-2) is configured, then the egress destination which is used for the modification shall be determined according the configured references to egress ports via [EthSwtStream-](#page-299-0)

dIf a filter action [EthSwtStreamFilterActionDestinationPortModification](#page-298-2) is configured, then this [EthSwtStreamFilterActionDestinationPortModifi](#page-298-2)[cation](#page-298-2) shall reference the same [EthSwtPortEgress](#page-254-1) via [EthSwtStreamFilter-](#page-299-0)[ActionDestinationPortModificationEgressPortRef](#page-299-0) exclusively one time.c

dIf a filter action is applied on a Ethernet frame (i.e. stream), the corresponding [EthSwtStreamFilterAction](#page-297-0) has an [EthSwtStreamFilterActionDesti](#page-298-2)[nationPortModification](#page-298-2) configured and the [EthSwtStreamFilterAction-](#page-299-1)[DestinationPortModificationType](#page-299-1) is set to [ETHSWT\\_STREAM\\_EGRESS\\_DES-](#page-299-2)[TINATION\\_OVERWRITE](#page-299-2), then the egress destination of this Ethernet frame shall be overwritten with the configured egress destination (see [EthSwtStreamFilterAc-](#page-299-0)

dIf a filter action is applied on a Ethernet frame (i.e. stream), the corresponding [EthSwtStreamFilterAction](#page-297-0) has an [EthSwtStreamFilterActionDesti](#page-298-2)[nationPortModification](#page-298-2) configured and the [EthSwtStreamFilterAction-](#page-299-1)[DestinationPortModificationType](#page-299-1) is set to [ETHSWT\\_STREAM\\_EGRESS\\_DES-](#page-299-3)[TINATION\\_EXTEND](#page-299-3), then the egress destination of this Ethernet frame shall be extended with the configured egress destination (see [EthSwtStreamFilterAction-](#page-299-0)

51 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[tionDestinationPortModificationEgressPortRef](#page-299-0)).c

[DestinationPortModificationEgressPortRef](#page-299-0)).c

[FilterActionDestinationPortModificationEgressPortRef](#page-299-0).c

the according egress port(s).

*Status:* DRAFT

<span id="page-50-3"></span>**[SWS\_EthSwt\_CONSTR\_00485]**

*Upstream requirements:* [SRS\\_Eth\\_00178](#page-22-3)

<span id="page-50-0"></span>**[SWS\_EthSwt\_00484]**

*Status:* DRAFT

<span id="page-50-1"></span>**[SWS\_EthSwt\_00486]**

<span id="page-50-2"></span>**[SWS\_EthSwt\_00487]**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00178](#page-22-3)

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00178](#page-22-3)

<span id="page-51-1"></span>**[SWS\_EthSwt\_00610]**

*Status:* DRAFT

<span id="page-51-0"></span>**7.1.7.2.4 Ingress filtering**

<span id="page-51-2"></span>**7.1.7.2.4.1 Vlan-Membership**

filtering, tagging or untagging.

**Vlan-Membership - ingress implications**

processing.

*Upstream requirements:* [SRS\\_Eth\\_00178](#page-22-3)

packet are allowed to egress the Ethernet switch.

dIf a filter action is applied on a Ethernet frame (i.e. stream), the corresponding [EthSwtStreamFilterAction](#page-297-0) has an [EthSwtStreamFilterActionDesti](#page-298-2)[nationPortModification](#page-298-2) configured and the [EthSwtStreamFilterAction-](#page-299-1)[DestinationPortModificationType](#page-299-1) is set to [ETHSWT\\_STREAM\\_EGRESS\\_DES-](#page-299-4)[TINATION\\_LIMIT](#page-299-4), then the egress destination of this Ethernet frame shall be extended with the configured egress destination (see [EthSwtStreamFilterAction-](#page-299-0)[DestinationPortModificationEgressPortRef](#page-299-0), but limited to those referenced egress ports where this Ethernet frame is allowed to be transmitted according to the

Note: use case for [\[SWS\\_EthSwt\\_00610\]](#page-51-1) is to limit/restrict the egress ports on which

If an Ethernet frame pass the "priority-code-point regeneration" and the optional "stream identification" frame processing stage, then a so-called ingress filtering is performed by an Ethernet switch. The following sub chapters describe the details of the

For each Ethernet switch port a VLAN membership could be defined. An Ethernet switch port could be member of 0..\* VLANs. The VLAN membership impacts the frame processing. A VLAN Membership describes ingress and egress behavior in terms of

If an Ethernet frame has been received, then the Ethernet switch inspect the frame regarding a VLAN-tag. If an VLAN-tag within the received Ethernet frame exist, the Ethernet switch evaluates the received VLAN identifier (VLAN-ID). If the Ethernet switch port from where the Ethernet frame has been received is member of the VLAN which is associated with the received VLAN-ID, then the frame processing will continue, otherwise the frame is discarded and no further frame processing will be performed. Thus,

52 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

all supported VLAN-IDs are configured in [EthSwtVlanMembership](#page-318-1).

egress port state (e.g. VLAN membership, assigned MAC address)).c

<span id="page-52-0"></span>**[SWS\_EthSwt\_00601]**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00114](#page-20-3)

**Vlan-Membership - egress implications**

VLAN-membership handling.

**VLAN Forwarding Table VLAN-ID Port Number**

be discarded.

Examples of communication scenarios:

. . . 4094

frame shall be discarded and frame processing aborted.c

frame shall not be sent on the affected port ([ETHSWT\\_NOT\\_SENT](#page-320-2)).

tagging, U for untagging, N for not sent and "-" not member of this VLAN:

dIf an Ethernet switch port, from where the Ethernet frame has been received, is member of the VLAN according to the configuration of [EthSwtVlanMembership](#page-318-1) and the VLAN-ID of the received Ethernet match to the configured VLAN membership of this Ethernet switch port, then the frame processing shall continue, otherwise the Ethernet

Please note: VLAN-membership egress handling is performed in processing stage "egress filtering", but it is described in this section, since this gives an overview of the

If a received Ethernet frame with an particular VLAN-ID passed all processing stages, the Ethernet switch has to add the frame to an egress queue according to the internal frame route. Thereby, the VLAN membership defines with [EthSwtVlanForwarding-](#page-319-1)[Type](#page-319-1), if an Ethernet frame with a particular VLAN-ID shall be sent on the affected port with a VLAN-tag ([ETHSWT\\_SENT\\_TAGGED](#page-320-1), or if this Ethernet frame shall be sent on the affected port without the VLAN-tag ([ETHSWT\\_SENT\\_UNTAGGED](#page-320-0)), or if this Ethernet

For each VLAN-ID a table is necessary which stores at which egress port an Ethernet frame with the corresponding VLAN-ID is sent tagged, sent untagged or not sent. For an 8-port switch, this table could look like the following example where T stands for

**1 2 3 4 5 6 7 8**

• Incoming Ethernet frames which contain a VLAN-ID of e.g. 1 can be forwarded to the ports 1, 2, 4, and 8. At ports 1, 2, and 8 these Ethernet frames will be transmitted with the VLAN-tag and at port 4 the VLAN-tag will be removed. Ethernet frames which contain a VLAN-ID e.g. 1 received on ports 3,5,6 and 7 will

• If a broadcast message with e.g. VLAN-ID 2 will be received at port 2, it will be forwarded to port 1,4 and 8. At ports 1 and 4 these Ethernet frames will

53 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

1 T T - U - - - T 2 T U - T - - - N

be transmitted with the VLAN-tag and on port 8 it will not be send, since the forwarding type is configured with N ([ETHSWT\\_NOT\\_SENT](#page-320-2)). The other ports 3, 5, 6, and 7 are not in the same VLAN. Thus, the Ethernet frame will not be forwarded

• If a broadcast message with e.g. VLAN-ID 2 will be received at port 8, it will be forwarded to port 1,2 and 4. At ports 1 and 4 these Ethernet frames will be transmitted with the VLAN-tag and on port 2 the VLAN-tag will be removed. The other ports 3, 5, 6, and 7 are not in the same VLAN. Thus, the Ethernet frame will

The table considers only messages, which contain a VLAN-ID within the Ethernet

dReplaced by [\[SWS\\_EthSwt\\_00450\]](#page-53-1). The switch configuration shall support the configuration how packets will be forwarded with respect to configured VLANs by using the

<span id="page-53-1"></span>**[SWS\_EthSwt\_00450]** dIf an Ethernet frame has been received and the Ethernet frame passes the Egress filtering, then the Ethernet frame shall be forwarded to the

• If egress port is configured to [ETHSWT\\_SENT\\_TAGGED](#page-320-1), then the Ethernet frame

• else If egress port is configured to [ETHSWT\\_SENT\\_UNTAGGED](#page-320-0), then the Ethernet

• else if egress port is configured to [ETHSWT\\_NOT\\_SENT](#page-320-2), then the Ethernet frame

Note: VLAN-Memberships of a port are modeled with the container [EthSwtVlanMem](#page-318-1)[bership](#page-318-1) where the associated ports are referenced via [EthSwtVlanMembership-](#page-320-3)

It is possible to define a port-based modification of the VLAN-ID or an insertion of a VLAN-ID into a received Ethernet frame. (Please note, as described in [Section](#page-38-0) [7.1.7.2,](#page-38-0) the Ethernet frame itself will not be modified, but the change is stored in the Ethernet

54 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[PortRef](#page-320-3) and the according [EthSwtVlanForwardingType](#page-319-1) is configured.

configuration parameters of the subcontainer [EthSwtVlanMembership](#page-318-1).c

Egress port according the [EthSwtVlanForwardingType](#page-319-1) configuration:

to these egress ports.

switch.

<span id="page-53-0"></span>**[SWS\_EthSwt\_00134]**

shall be dropped

c

*Status:* OBSOLETE

not be forwarded to these egress ports.

*Upstream requirements:* [SRS\\_Eth\\_00121,](#page-21-1) [SRS\\_Eth\\_00114](#page-20-3)

shall be transmitted with a VLAN tag,

**7.1.7.2.4.2 VLAN-modification at ingress side**

frame shall be transmitted without a VLAN tag,

frame meta information to be considered in the subsequential forwarding process) This

**1 2 3 4 5 6 7 8**

In this example, all incoming Ethernet frames at port 1 will get the VLAN-ID 2 if they already had one before. At port 4, all incoming VLAN-tagged Ethernet frames will get 6 as their VLAN-ID. At the remaining ports, no VLAN-IDs will be inserted and an existing

dReplaced by [\[SWS\\_EthSwt\\_00555\]](#page-54-1), [\[SWS\\_EthSwt\\_00556\]](#page-54-2) [\[SWS\\_EthSwt\\_00557\]](#page-54-3) and [\[SWS\\_EthSwt\\_00558\]](#page-55-0). The switch configuration shall support the configuration how VLANs will be inserted into Ethernet frames or existing VLANs will be modified by

dIf an [EthSwtPortIngressVlanTranslationTable](#page-282-1) is configured at an ingress port, all VLAN IDs matching a configured [EthSwtIngressVlanId](#page-283-0) shall be mapped to the corresponding [EthSwtTranslatedVlanId](#page-283-1). The EthSwtTranslatedVlanId replaces the VLAN ID of a frame internally for all stages of the forwarding process after

Note: If the [EthSwtTranslatedVlanId](#page-283-1) is set to 0 in any entry of that table, then the [EthSwtIngressVlanId](#page-283-0) value configured in this entry is mapped to the DefaultVlanID

dIf an [EthSwtPortIngressVlanTranslationTable](#page-282-1) is configured at an ingress port, but the [EthSwtIngressVlanId](#page-283-0) is not configured in an entry of that table, then

dAn [EthSwtPortIngressVlanTranslationTable](#page-282-1) shall not contain more than

55 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

VLAN-ID 2 - - 6 - - - -

VLAN-ID in the Ethernet frame will remain without modification.

the configuration EthSwtPortIngressVlanModification.c

<span id="page-54-2"></span>**[SWS\_EthSwt\_00556] Wildcard for VLAN ID translation**

<span id="page-54-3"></span>**[SWS\_EthSwt\_00557] Only one wildcard entry allowed**

<span id="page-54-1"></span>**[SWS\_EthSwt\_00555] Translating VLAN IDs**

*Upstream requirements:* [SRS\\_Eth\\_00121](#page-21-1)

upon port-based VLAN classification.

*Upstream requirements:* [SRS\\_Eth\\_00121](#page-21-1)

this entry is considered a wildcard entry.c

*Upstream requirements:* [SRS\\_Eth\\_00121](#page-21-1)

one wildcard entry.c

the ingress filtering stage.c

is specified with another table, e.g.:

**Ingress VLAN Modification/Insertion Table**

<span id="page-54-0"></span>**[SWS\_EthSwt\_00135]**

*Status:* OBSOLETE *Upstream requirements:* [SRS\\_Eth\\_00121](#page-21-1)

**Port Number**

<span id="page-55-0"></span>**[SWS\_EthSwt\_00558] Wildcard match operation**

received Ethernet frame for the internal frame processing:

[PortPriorityRegeneration](#page-288-1)))

filtering is used (see [Section](#page-58-0) [7.1.7.2.7\)](#page-58-0)

dIf a wildcard entry is configured in an [EthSwtPortIngressVlanTransla](#page-282-1)[tionTable](#page-282-1) at an ingress port, then all VLAN IDs not matching any configured [Eth-](#page-283-0)[SwtIngressVlanId](#page-283-0) value shall be mapped to the [EthSwtTranslatedVlanId](#page-283-1) of

A VLAN-tag of an Ethernet frame consist of a VLAN-ID and the VLAN priority. The VLAN priority within a VLAN-tag is called the PCP-field (priority code point). The PCP defines the priority with which this Ethernet frame shall be handled in an Ethernet network. The PCP is a 3bit value and defines the lowest priority with 0 and highest priority with 7. The prioritisation of Ethernet traffic supports the quality of service technique on a switched Ethernet network. From the Ethernet switch perspective the priority received with an Ethernet frame could be re-defined for the internal frame processing. AUTOSAR supports the following methodes to re-define the internal priority of a

• priority regeneration based on ingress PCP (regenerated priority (see [EthSwt-](#page-288-1)

• definition of an internal priority value (IPV) which could be configured if stream

• the regenerated priority is used for the traffic class assignment of an Ethernet

• the IPV is used for the traffic class assignment of an Ethernet frame, if an IPV is

• the regenerated priority is always used as PCP (VLAN-priority) for an outgoing

56 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

A priority regeneration based on the PCP (VLAN-priority) of the Ethernet frame is mandatory and will always be performed. After the priority regeneration has been finalized, the regenerated priority is available in the Ethernet frame meta information. Further internal priority value (IPV) could be added to the Ethernet frame meta information in a subsequential processing stage of the Ethernet frame if stream identification is used. If an IPV is available, then this value is used for the traffic class assignment of an Ethernet frame. Otherwise the regenerated priority. However, as soon as the Ethernet frame is enqueued in a egress queue and the Ethernet frame is transmitted with a VLAN-tag, the regenerated priority value is used as PCP (VLAN-priority) of the outgoing Ethernet frame, independent of the availability and value of an IPV. The usage

*Upstream requirements:* [SRS\\_Eth\\_00121](#page-21-1)

the wildcard entry.c

<span id="page-55-1"></span>**7.1.7.2.4.3 Priority handling**

of a priorities differs partly:

available.

frame, if an IPV is not available.

Ethernet frame transmitted with a VLAN-tag.

An internal priority value could be defined by configuring an [EthSwtPSFP](#page-227-1) (per-stream filtering and policing) in combination with an [EthSwtStreamFilterTable](#page-236-3), where an [EthSwtStreamFilterEntry](#page-236-2) references an [EthSwtStreamGateEntry](#page-244-1) which has an [EthSwtStreamGateIPV](#page-244-2). As described before, the internal priority value is used to assign a traffic class to an Ethernet frame. Please refer to [Section](#page-58-0) [7.1.7.2.7](#page-58-0) for further

If an Ethernet frame passes the "ingress filtering", then a so-called "frame filtering" is performed by an Ethernet switch. In this processing stage, the Ethernet switch determines the egress ports to which the Ethernet frame is forwarded, based on the destination MAC address of the frame and the internal address resolution lookup (ARL) table. Please refer to chapter [Section](#page-32-1) [7.1.7.1](#page-32-1) for further information regarding the process to

dIf the destination MAC address of a received Ethernet frame is a MAC unicast/multicast address and this MAC address is available in the ARL table, then the Ethernet frame shall be considered to be forwarded to the corresponding egress port(s) accord-

dIf the destination MAC address of a received Ethernet frame is the MAC broadcast address (FF:FF:FF:FF:FF:FF), then this Ethernet frame shall be considered to be for-

Note: If the destination MAC address of a received Ethernet frame is qualified as a MAC broadcast address, then this Ethernet frame is forwarded for further processing.

dIf the destination MAC address is a unicast address which is not available in the ARL table, then the Ethernet frame shall be considered to be forwarded to all egress ports

57 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Internal priority value**

<span id="page-56-0"></span>**7.1.7.2.5 Frame filtering**

setup the ARL table.

<span id="page-56-1"></span>**[SWS\_EthSwt\_00461]**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00121](#page-21-1)

ing to the matching ARL table entry.c

*Upstream requirements:* [SRS\\_Eth\\_00121](#page-21-1)

warded to all available egress ports.c

No check in ARL table is performed.

*Upstream requirements:* [SRS\\_Eth\\_00121](#page-21-1)

*Status:* DRAFT

<span id="page-56-3"></span>**[SWS\_EthSwt\_00521] Unicast destination**

*Status:* DRAFT

<span id="page-56-2"></span>**[SWS\_EthSwt\_00520] Broadcast destination**

description regarding the configuration.

referenced via EthSwtDestPortsForUnknownUnicastMacDestAddressRef. If all egress ports are referenced (flooding) the Ethernet frame is forwarded to all ports that are member in the respective VLAN except the incoming port to support the learning process. If the reference EthSwtDestVlanForUnknownMacDestAddressRef is defined in the context of that EthSwtUnknownMacDestAddressConfig, then only Ethernet frames addressed to that VLANs shall be considered, i.e. frame handling is VLAN-specific in

dIf the destination MAC address is a multicast address and it is not available in the ARL table, then the Ethernet frame shall be considered to be forwarded to all egress ports referenced via EthSwtDestPortsForUnknownMulticastMacDestAddressRef. If all egress ports are referenced (flooding) the Ethernet frame is forwarded to all ports that are member in the respective VLAN except the incoming port. If the reference EthSwt-DestVlanForUnknownMacDestAddressRef is defined in the context of that EthSwtUnknownMacDestAddressConfig, then only Ethernet frames addressed to that VLANs

dIf after frame filtering an Ethernet Frame needs to be forwarded on at least one egress port or the meta information of this Ethernet frames contains a stream handle id (see [EthSwtStreamHandleAssignment](#page-294-2)), the frame shall be further processed. Otherwise, the Ethernet frame shall be dropped, and the forwarding process shall be

Note: An Ethernet frame which was identified by a stream identification (i.e. the meta data of the Ethernet frame contains a stream handle id), but has no egress port assigned upon frame filtering, is still subject to "pre-stream filtering and policing". So, even Ethernet frames that are dropped upon frame filtering because of an unknown destination MAC address, e.g., can be mirrored to a specific egress port using a stream

Note: If the Ethernet frame is considered to be forwarded to a least one egress port and MAC address learning is enabled, then the source MAC address is added into the

If an Ethernet frame pass the "frame filtering" than a so-called "egress filtering" is performed by an Ethernet switch. This processing stage has the focus on the VLAN

58 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

shall be considered, i.e. frame handling is VLAN-specific in this case.c

this case.c

aborted.c

identification.

ARL table.

<span id="page-57-0"></span>**7.1.7.2.6 Egress filtering**

<span id="page-57-1"></span>**[SWS\_EthSwt\_00522] Multicast destination**

<span id="page-57-2"></span>**[SWS\_EthSwt\_00523] Processing or dropping**

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00121](#page-21-1)

*Upstream requirements:* [SRS\\_Eth\\_00121](#page-21-1)

membership. The previous processing stage "frame filtering" assigned this Ethernet to one or multiple egress ports. The egress filtering inspect the VLAN membership of the egress ports where the received Ethernet frame has been assigned to and the VLAN-ID of the received Ethernet frame. The egress filtering process keep the Ethernet frame assignment to those egress ports where the VLAN-ID of the received Ethernet frame and the VLAN membership of the egress port match. Otherwise the assignment of the

dIf the VLAN membership of a egress port match to the VLAN-ID of a received Ethernet frame and this Ethernet frame has been assigned to this egress port, then the assignment of this Ethernet frame to this egress port shall be kept. Otherwise the assignment

dIf after the egress filtering an Ethernet frame is still assigned to a least one egress port or the Ethernet frame meta information of this Ethernet frames contains a stream handle id (see [EthSwtStreamHandleAssignment](#page-294-2)), the frame shall be further processed. Otherwise, the Ethernet frame shall be dropped, and the forwarding process

If an Ethernet frame pass the "egress filtering" than a so-called "per stream filtering and policing" could be performed by an Ethernet switch, if this processing stage is configured. Otherwise the Ethernet switch forward the Ethernet frame to the next processing

[\[7,](#page-13-8) IEEE Std 802.1Q] defines per-stream filtering and policing. Per stream filtering and policing could be configured with [EthSwtPSFP](#page-227-1). The neighboring configuration container [EthSwtAtsInstanceTable](#page-224-1) represent a table of so-called "aynchronous traffic shapers", which could be used by [EthSwtPSFP](#page-227-1). Both [EthSwtPSFP](#page-227-1) and [Eth-](#page-224-1)[SwtAtsInstanceTable](#page-224-1) reside below the superordinated [EthSwtPSCM](#page-223-1) (per stream

• [EthSwtFilterMaxSduSizeTable](#page-229-2), if configured at least one [EthSwtFilter-](#page-230-0)

59 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

of this Ethernet frame to the affected egress port shall be removed.c

Ethernet frame to a egress port is removed.

<span id="page-58-1"></span>**[SWS\_EthSwt\_00462]**

<span id="page-58-2"></span>**[SWS\_EthSwt\_00463]**

shall be aborted.c

stage "queueing frames".

classification and metering).

[MaxSduSizeEntry](#page-230-0) exists

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00121](#page-21-1)

<span id="page-58-0"></span>**7.1.7.2.7 Per-stream filtering and policing**

The [EthSwtPSFP](#page-227-1) container include the following tables:

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00121](#page-21-1)

• [EthSwtFlowMeteringTable](#page-231-2), if configured at least one [EthSwtFlowMe-](#page-231-3)

• [EthSwtStreamFilterTable](#page-236-3), if configured at least one [EthSwtStreamFil-](#page-236-2)

• [EthSwtStreamGateTable](#page-243-1), if configured at least one [EthSwtStreamGateEn-](#page-244-1)

If the Ethernet switch HW supports this feature, then it can be configured by using the

The [EthSwtStreamFilterTable](#page-236-3) represents the core table, because an entry of the [EthSwtStreamFilterTable](#page-236-3) could reference one entry from the [EthSwt-](#page-229-2)[FilterMaxSduSizeTable](#page-229-2), [EthSwtFlowMeteringTable](#page-231-2) and [EthSwtStream-](#page-243-1)

The [EthSwtStreamFilterTable](#page-236-3) could have multiple [EthSwtStreamFilterEn](#page-236-2)[try](#page-236-2)s, where each entry represents a stream filter. [EthSwtStreamFilterEntry](#page-236-2)s are configured as an ordered list. The position within the ordered list is defined with the configured value of [EthSwtStreamFilterEntryPosition](#page-237-0). The list is processed in ascending order by the Ethernet switch. As soon as the first [EthSwtStreamFilter-](#page-236-2)[Entry](#page-236-2) matches, the Ethernet switch will threat this Ethernet frame according to the configuration that is associated with this [EthSwtStreamFilterEntry](#page-236-2). Subsequential [EthSwtStreamFilterEntry](#page-236-2)s of the odered list will not be applied. In case a received Ethernet frame does not match any of the [EthSwtStreamFilterEntry](#page-236-2)s,

dEvery [EthSwtStreamFilterEntry](#page-236-2) shall have a unique position value configured via [EthSwtStreamFilterEntryPosition](#page-237-0). The value shall start with 0 and continue in ascending order with no gaps for each subsequential [EthSwtStreamFil-](#page-236-2)

Note: The position value forms a ordered list of [EthSwtStreamFilterEntry](#page-236-2)s

dIf a Ethernet frame (i.e stream) arrives at processing stage per-stream filtering and policing, then the Ethernet switch shall check for a matching [EthSwtStreamFilter-](#page-236-2)[Entry](#page-236-2) that is active (see [\[SWS\\_EthSwt\\_00503\]](#page-32-2)) in ascending order according the [EthSwtStreamFilterEntryPosition](#page-237-0), starting with [EthSwtStreamFilterEn-](#page-237-0)

60 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

the Ethernet frame will be forwarded to the next frame processing stage.

tables of [EthSwtPSFP](#page-227-1) and [EthSwtAtsInstanceTable](#page-224-1).

[teringEntry](#page-231-3) exists

<span id="page-59-1"></span>**[SWS\_EthSwt\_CONSTR\_00602]**

*Status:* DRAFT

[terEntry](#page-236-2).c

<span id="page-59-0"></span>**[SWS\_EthSwt\_00602]**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00114](#page-20-3)

[tryPosition](#page-237-0) configured with value 0.c

[terEntry](#page-236-2) exists

[try](#page-244-1) exists

[GateTable](#page-243-1).

<span id="page-60-0"></span>**[SWS\_EthSwt\_00604]**

<span id="page-60-1"></span>**[SWS\_EthSwt\_00605]**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00114](#page-20-3)

shall be forwarded to the next processing stage.c

[terEntry](#page-236-2) via [EthSwtFilterMaxSduSizeRef](#page-239-0).

via [EthSwtFilterMaxSduSizeRef](#page-239-0) configured.c

Preamble, SFD and minimum IPG (see [Section](#page-229-0) [10.1.13\)](#page-229-0)

<span id="page-60-2"></span>**[SWS\_EthSwt\_CONSTR\_00603]**

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00114](#page-20-3)

dIf an arrived Ethernet frame (i.e stream) does not match any [EthSwtStream-](#page-236-2)[FilterEntry](#page-236-2)s or the matching [EthSwtStreamFilterEntry](#page-236-2) is deactived (see [\[SWS\\_EthSwt\\_00503\]](#page-32-2)), the Ethernet frame shall be forwarded to the next frame pro-

An [EthSwtStreamFilterEntry](#page-236-2) consist of [EthSwtAssignedStreamHandle](#page-242-0) , [EthSwtStreamFilterPriority](#page-238-0), [EthSwtFilterMaxSduSizeRef](#page-239-0) and additionally the optional references to the neighboring tables: [EthSwtAssignedStreamHan-](#page-242-0)

A match of Ethernet frame to an stream filter is identified by considering [EthSwtAs-](#page-242-0)

dIf an Ethernet frame (i.e. stream) arrives at processing stage per-stream-filtering-andpolicing, and this Ethernet Frame carries an Ethernet frame meta information which contains a stream handle id (see [EthSwtStreamHandleAssignment](#page-294-2)) assigned by the stream-identification processing stage, then the Ethernet switch shall scan the [EthSwtStreamFilterTable](#page-236-3) (with respect to [\[SWS\\_EthSwt\\_00602\]](#page-59-0)) for an [Eth-](#page-236-2)[SwtStreamFilterEntry](#page-236-2) where its [EthSwtAssignedStreamHandle](#page-242-0) and [Eth-](#page-238-0)[SwtStreamFilterPriority](#page-238-0) match to the stream handle id and priority of the arrived Ethernet frame (see [EthSwtStreamHandleAssignment](#page-294-2) and [EthSwtPortPri](#page-289-1)[orityRegenerationRegeneratedPriority](#page-289-1)). Ohterwise the per-stream-filteringand-policing process shall be aborted for this Ethernet frame and the Ethernet frame

If an Ethernet switch detect an Ethernet frame which match to an [EthSwtStream-](#page-236-2)[FilterEntry](#page-236-2), then the size of the Ethernet frame will be evaluated by considering the maximal acceptable Ethernet frame size referenced by the [EthSwtStreamFil-](#page-236-2)

dAll [EthSwtStreamFilterEntry](#page-236-2)s shall have a reference to a value of max-sdu-size

Note: The definition of [EthSwtFilterMaxSduSizeEntry](#page-230-0) includes the size of

61 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[dle](#page-242-0), [EthSwtFlowMeteringEntryRef](#page-239-1) and [EthSwtStreamGateEntryRef](#page-240-0)

cessing stage without applying any further stream filter handlings.c

[signedStreamHandle](#page-242-0) and [EthSwtStreamFilterPriority](#page-238-0)

Implementation hint: An Ethernet switch hardware does not need (and probably does not) consider the length of Preamble, SFD and minimum IPG in its native filtering mechanism. In general, these three elements can be considered as known constants in an engineered Ethernet network by the Ethernet switch engine, such that an Ethernet switch can easily be configured to behave according to the definition of [EthSwtFil-](#page-230-0)

dIf an Ethernet switch detect a match of an Ethernet frame to an [EthSwtStreamFil](#page-236-2)[terEntry](#page-236-2) according to [\[SWS\\_EthSwt\\_00605\]](#page-60-1), then the Ethernet switch shall evaluate, if the frame size of this Ethernet frame (i.e. stream) exceeds the value of the [Eth-](#page-230-0)[SwtFilterMaxSduSizeEntry](#page-230-0) referenced by the [EthSwtStreamFilterEntry](#page-236-2) via

• If the frame size of the Ethernet frame exceeds the referenced max-sdu-size and then the per-stream-filtering-and-policing process shall be aborted for this

• If the frame size of the Ethernet frame is equal or smaller than the referenced max-sdu-size, then the per-stream-filtering-and-policing processing shall con-

dIf the evaluation of the Ethernet frame size result to continue with the per-streamfiltering-and-policing processing according to [\[SWS\\_EthSwt\\_00606\]](#page-61-0) and the [Eth-](#page-236-2)[SwtStreamFilterEntry](#page-236-2) reference a [EthSwtStreamGateEntry](#page-244-1), then the Ethernet switch shall assign the configured internal priority value (see [EthSwtStream-](#page-244-2)[GateIPV](#page-244-2)) by updating the Ethernet frame meta information of this Ethernet framec

Note: The internal priority value is used for the traffic class assignment (see [7.1.7.2.8](#page-64-0) ["](#page-64-0) [Queueing frames"](#page-64-0)). The internal prioity value is modeled as a 32bit value, but the value is limited by the configured internal priority upper value of the Ethernet switch

The state of a gate could be open or close. If a gate is open, then Ethernet frames could pass through for further processing. Otherwise a gate is closed and Ethernet frames are not permitted to pass through. Please note, AUTOSAR supports only open

62 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Ethernet frame and the Ethernet frame shall be dropped.

[terMaxSduSizeEntry](#page-230-0)

<span id="page-61-0"></span>**[SWS\_EthSwt\_00606]**

tinue.

<span id="page-61-1"></span>**[SWS\_EthSwt\_00607]**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00114](#page-20-3)

(see [EthSwtUsedInternalPriorityUpperValue](#page-214-0)).

c

gates.

*Status:* DRAFT

[EthSwtFilterMaxSduSizeRef](#page-239-0):

*Upstream requirements:* [SRS\\_Eth\\_00114](#page-20-3)

dIf a [EthSwtPSFP](#page-227-1) is configured, then the corresponding Ethernet switch hardware shall be configured such that Ethernet frames (i.e. streams) could always pass through

dIf the evaluation of the Ethernet frame size result to continue with the per-streamfiltering-and-policing processing according to [\[SWS\\_EthSwt\\_00606\]](#page-61-0), then the Ethernet switch shall perform the actions in dependency of the affected [EthSwtStreamFil-](#page-236-2)

1. If the [EthSwtStreamFilterEntry](#page-236-2) reference a [EthSwtStreamGateEntry](#page-244-1), then the Ethernet switch shall assign the conifgured internal priority value (see [EthSwtStreamGateIPV](#page-244-2)) to the Ethernet frame by updating its Ethernet frame

2. If the [EthSwtStreamFilterEntry](#page-236-2) reference a [EthSwtFlowMeteringEn](#page-231-3)[try](#page-231-3), then the Ethernet switch shall apply the flow metering configuration on the

3. If the [EthSwtStreamFilterEntry](#page-236-2) reference a [EthSwtAtsInstanceEntry](#page-225-1), then the Ethernet switch shall apply the asynchronous traffic shaper configuration

A [EthSwtPSFP](#page-227-1) has the possibility to define a flow metering by configuring a ([EthSwt-](#page-231-2)[FlowMeteringTable](#page-231-2)). The table contain one or multiple [EthSwtFlowMeterin](#page-231-3)[gEntry](#page-231-3)s. Each [EthSwtFlowMeteringEntry](#page-231-3) represents a configuration of one flow metering. One [EthSwtStreamFilterEntry](#page-236-2) could reference excatly one [EthSwt-](#page-231-3)[FlowMeteringEntry](#page-231-3). The configuration of the flow metering support to limit the rate

dIf an Ethernet frame match to [EthSwtStreamIdentificationEntry](#page-294-1), this Ethernet frame pass the filtering and a [EthSwtFlowMeteringEntry](#page-231-3) is available, then this

63 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Ethernet frame shall be handled by this [EthSwtFlowMeteringEntry](#page-231-3).c

<span id="page-62-2"></span>**[SWS\_EthSwt\_CONSTR\_00489]**

*Status:* DRAFT

(open gate).c

<span id="page-62-1"></span>**[SWS\_EthSwt\_00608]**

*Status:* DRAFT

meta information.

Ethernet frame.

c

on the Ethernet frame.

of Ethernet frames (i.e. streams).

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00114](#page-20-3)

<span id="page-62-0"></span>**[SWS\_EthSwt\_00491]**

*Upstream requirements:* [SRS\\_Eth\\_00114](#page-20-3)

[terEntry](#page-236-2) configuration in the following order:

<span id="page-63-0"></span>**[SWS\_EthSwt\_00492]**

bility time .

<span id="page-63-1"></span>**[SWS\_EthSwt\_00493]**

<span id="page-63-2"></span>**[SWS\_EthSwt\_00494]**

[denceTime](#page-217-1).c

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00114](#page-20-3)

*Upstream requirements:* [SRS\\_Eth\\_00114](#page-20-3)

frame by updating its Ethernet frame meta information.c

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00114](#page-20-3)

[teringEBS](#page-234-1) and [EthSwtFlowMeterCF](#page-232-0)c

dA configured [EthSwtFlowMeteringEntry](#page-231-3) shall perform the metering according to the configuration: [EthSwtFlowMeteringColorMode](#page-234-0), [EthSwtFlowMetering-](#page-233-0)[CIR](#page-233-0), [EthSwtFlowMeteringCBS](#page-233-1), [EthSwtFlowMeteringEIR](#page-235-0), [EthSwtFlowMe-](#page-234-1)

A [EthSwtPSCM](#page-223-1) has the possibility to define asynchronous traffic shaping by configuring a ([EthSwtAtsInstanceTable](#page-224-1)). The table contain one or multiple [Eth-](#page-225-1)[SwtAtsInstanceEntry](#page-225-1)s. Each [EthSwtAtsInstanceEntry](#page-225-1) represents a configuration of one asynchronous traffic shaper. One [EthSwtStreamFilterEntry](#page-236-2) could reference excatly one [EthSwtAtsInstanceEntry](#page-225-1). The configuration of an asynchronous traffic shapping support to shape Ethernet traffic according a so-called elgi-

dIf asynchronous traffic shaping is configured [EthSwtAtsInstanceEntry](#page-225-1) and applied on an Ethernet frame, then a elegibility time shall be assigned to this Ethernet

dA configured [EthSwtAtsInstanceEntry](#page-225-1) shall perform the scheduling according to the following configuration: [EthSwtPortATSCommitedBurstSize](#page-226-0) , [Eth-](#page-226-1)[SwtPortATSCommitedInformationRate](#page-226-1) and [EthSwtAtsGroupMaximumResi-](#page-217-1)

Note: [EthSwtAtsGroupMaximumResidenceTime](#page-217-1) is available by the referenced [EthSwtAtsGroupInstanceEntry](#page-217-2) (referenced via [EthSwtPortAtsScheduler-](#page-227-2)

An [EthSwtAtsGroupInstanceEntry](#page-217-2) represents one so-called "ATS Scheduler Group". All ATS instances ([EthSwtAtsInstanceEntry](#page-225-1)s) which belonging to the same ATS Scheduler Group (referencing the same [EthSwtAtsGroupInstanceEn](#page-217-2)[try](#page-217-2)) use the same [EthSwtAtsGroupMaximumResidenceTime](#page-217-1). For an ATS Scheduler Group the eligibility assignment algorithm ensures, that Ethernet frames which have been received in a specific order will also be transmitted in that same order if they have been processed by any ATS instance belonging to that ATS scheduler group.

64 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[GroupRef](#page-227-2)) which is part of the [EthSwtAtsGroupInstanceTable](#page-216-1).

<span id="page-64-1"></span>**[SWS\_EthSwt\_00609]**

*Status:* DRAFT

arrived at the Ethernet switchc

<span id="page-64-0"></span>**7.1.7.2.8 Queueing frames**

this Ethernet frame.

<span id="page-64-2"></span>**[SWS\_EthSwt\_00531] IPV as priority**

*Upstream requirements:* [SRS\\_Eth\\_00121](#page-21-1)

*Status:* DRAFT

[generation](#page-288-1)) as priority.c

*Upstream requirements:* [SRS\\_Eth\\_00114](#page-20-3)

dIf multiple [EthSwtAtsInstanceEntry](#page-225-1)s reference the same [EthSwtAtsGroupIn](#page-217-2)[stanceEntry](#page-217-2) and Ethernet frames are processed by those [EthSwtAtsIn](#page-225-1)[stanceEntry](#page-225-1), then the Ethernet switch elegibility assignment algorithm shall ensure, that processed Ethernet frames are transmitted in the same order as they have been

If an Ethernet frame pass all previous processing stages of the forwarding process, then the Ethernet frames enters the egress side of the Ethernet switch and a queueing of Ethernet frames is performed. As first step a so-called "priority to traffic class assignment" is executed, i.e. the Ethernet frame will be assigned to a traffic class based on the avialable priority. The used priority for the assignment is determined from the meta information of this Ethernet frame. As stated in [7.1.7.2.4.3](#page-55-1) ["Priority handling"](#page-55-1), the regenerated priority value (see [EthSwtPortPriorityRegeneration](#page-288-1) is used if no IPV is present, otherwise the IPV value is used (added by a stream identification process (see ([EthSwtStreamGateIPV](#page-244-2)), which is present in the meta information of

dIf an Ethernet switch has to perform a priority to traffic class assignment for an Ethernet frame and an IPV is available in the meta information of this Ethernet frame, then the Ethernet switch shall consider the IPV value as priority. Otherwise the Ethernet switch shall consider the regenerated priority value (see [EthSwtPortPriorityRe-](#page-288-1)

The mapping of the priority to traffic class assignment need to be configured to assign a dedicacted traffic class to an Ethernet frame based on the determined priority (see [\[SWS\\_EthSwt\\_00531\]](#page-64-2)). The used internal priority values are configured per Ethernet switch and have a value range from 0 to [EthSwtUsedInternalPriorityUp](#page-214-0)[perValue](#page-214-0). Also the used traffic classes values are configured per Ethernet switch and have a value range from 0 to [EthSwtUsedTrafficClassUpperValue](#page-214-1). The priority to traffic class mapping is configured per [EthSwtPortEgress](#page-254-1). Each [Eth-](#page-254-1)[SwtPortEgress](#page-254-1) could have multiple [EthSwtPortPriorityToTrafficClassAs](#page-259-1)[signment](#page-259-1)s configured. One [EthSwtPortPriorityToTrafficClassAssign](#page-259-1)[ment](#page-259-1) represents excatly one priorty to traffic class mapping, where [EthSwtPortPri](#page-260-0)[orityToTrafficClassAssignmentPriority](#page-260-0) represents the priority and [Eth-](#page-260-1)[SwtPortPriorityToTrafficClassAssignmentTrafficClass](#page-260-1) the traffic class.

65 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

For each possible priority (range from 0 to [EthSwtUsedTrafficClassUpperValue](#page-214-1)) only one [EthSwtPortPriorityToTrafficClassAssignment](#page-259-1) could exist at the same [EthSwtPortEgress](#page-254-1). All Ethernet frames which arrive at an egress port are assgined to a default traffic class, where the associated priority of this Ethernet frame is not considered by an [EthSwtPortPriorityToTrafficClassAssignment](#page-259-1) at this egress port. Therefore, a mandatory [EthSwtPortDefaultTrafficClass](#page-255-0) is config-

<span id="page-65-0"></span>**[SWS\_EthSwt\_CONSTR\_00532] Value of priority to traffic class assignment**

dThe value of [EthSwtPortPriorityToTrafficClassAssignmentPriority](#page-260-0) within an [EthSwtPortPriorityToTrafficClassAssignment](#page-259-1) shall not exceed the configured value range from 0 to [EthSwtUsedInternalPriorityUpperValue](#page-214-0)

<span id="page-65-1"></span>**[SWS\_EthSwt\_CONSTR\_00533] Value of traffic class assignment should respect**

dThe value of [EthSwtPortPriorityToTrafficClassAssignmentTraffic-](#page-260-1)[Class](#page-260-1) within an [EthSwtPortPriorityToTrafficClassAssignment](#page-259-1) shall not exceed the configured value range from 0 to [EthSwtUsedTrafficClassUpper-](#page-214-1)

<span id="page-65-2"></span>**[SWS\_EthSwt\_CONSTR\_00534] Availability of a default traffic class per [EthSwt-](#page-254-1)**

dEach [EthSwtPortEgress](#page-254-1) shall have a [EthSwtPortDefaultTrafficClass](#page-255-0) configured. The value of [EthSwtPortDefaultTrafficClass](#page-255-0) shall not exceed [EthSw](#page-214-0)[tUsedInternalPriorityUpperValue](#page-214-0) configured at the corresponding [EthSwt-](#page-210-1)

For example: An Ethernet switch has configured [EthSwtUsedInternalPri](#page-214-0)[orityUpperValue](#page-214-0) to 10 and [EthSwtUsedTrafficClassUpperValue](#page-214-1)[EthSwt-](#page-254-1)[PortEgress](#page-254-1) to 4. Port\_B of this Ethernet switch has the following [EthSwtPort-](#page-259-1)

• [EthSwtPortPriorityToTrafficClassAssignment](#page-259-1) one at port\_B has pri-

• [EthSwtPortPriorityToTrafficClassAssignment](#page-259-1) two at port\_B has pri-

66 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[PriorityToTrafficClassAssignment](#page-259-1)s configured:

ority 0 to traffic class 0 assigned.

ority 1 to traffic class 1 assigned.

ured per [EthSwtPortEgress](#page-254-1) of an Ethernet switch.

**should respect configured limitations**

*Status:* DRAFT

at the same Ethernet switchc

[Value](#page-214-1) at the same Ethernet switch.c

**configured limitations**

*Status:* DRAFT

**[PortEgress](#page-254-1)**

[Config](#page-210-1).c

*Status:* DRAFT

• [EthSwtPortPriorityToTrafficClassAssignment](#page-259-1) three at port\_B has pri-

• [EthSwtPortPriorityToTrafficClassAssignment](#page-259-1) four at port\_B has pri-

• [EthSwtPortPriorityToTrafficClassAssignment](#page-259-1) five at port\_B has pri-

• [EthSwtPortDefaultTrafficClass](#page-255-0) is configured to traffic class 2.

This priority to traffic class assignments are interpreted as depicted in [Table](#page-0-0) [7.2.](#page-0-0)

**Table 7.2: This table shows the "Priorities" to "Traffic class" mapping according the**

The previous example shows, that multiple priorities could be mapped to one traffic class. And further, only a subset of the possible priority range is configured. According the example, for Ethernet frames which are forwarded to port\_B where the determined priority is in the range from 4 to 9 are assigned to the [EthSwtPortDefault-](#page-255-0)[TrafficClass](#page-255-0) 2, since no [EthSwtPortPriorityToTrafficClassAssignment](#page-259-1) is available which cover priorities in the range from 4 to 9. Additionally, the possible traffic class 4 is not considered by the [EthSwtPortPriorityToTrafficClassAs](#page-259-1)[signment](#page-259-1). This flexibility comes along with potential missconfiguration, therefore the

communication network design has to ensure proper egress port configuration.

Most likely eight priorities are mapped to the eight traffic classes, since this would

[Table](#page-0-0) [7.3](#page-0-0) shows an example for priority to traffic class mapping with 8 priorities, which reflect the recommended configuration described in [\[7,](#page-13-8) IEEE Std 802.1Q-2022] (see chapter "8.6.6. Queueing frames" Table 8-5 "Recommended priority to traffic class

**Table 7.3: In this table, "Priorities" are mapped to a particular "Traffic class"**

67 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

ority 2 to traffic class 1 assigned.

ority 3 to traffic class 1 assigned.

ority 10 to traffic class 3 assigned.

Prio 0 0 Prio 1-3 1

Prio 10 3

match to the eight VLAN-priorities of a VLAN-tag.

**Priority Traffic Class**

Prio 7 7 Prio 6 6 Prio 5 5 Prio 4 4 Prio 3 3 Prio 2 2 Prio 1 0 Prio 0 1

**configuration example**

mappings").

**Priority Traffic Class**

Prio 4-9 2 (default traffic class)

<span id="page-67-1"></span>**[SWS\_EthSwt\_00535] Determine traffic class for an Ethernet frame**

dIf an Ethernet switch has determined the priority (according to [\[SWS\\_EthSwt\\_00531\]](#page-64-2)) of an Ethernet frame and an [EthSwtPortPriorityToTrafficClassAssignment](#page-259-1) is available where the [EthSwtPortPriorityToTrafficClassAssignmentPri](#page-260-0)[ority](#page-260-0) matches to the determined priority of this Ethernet frame, then the Ethernet switch shall consider the value of the [EthSwtPortPriorityToTrafficClassAs](#page-260-1)[signmentTrafficClass](#page-260-1) as assigned traffic class for this Ethernet frame. Otherwise the Ethernet frame shall be assigned to the configured [EthSwtPortDefaultTraf-](#page-255-0)

If an Ethernet frame has been succesfully assigned to an traffic class, then the Ethernet switch will try to enqueue the Ethernet frame to a [EthSwtPortQueue](#page-266-1) at each [EthSwtPortEgress](#page-254-1), which is determined as destination Ethernet switch port. Each [EthSwtPortQueue](#page-266-1) has one traffic class configured via [EthSwtPortQueueTraf-](#page-268-3)

<span id="page-67-3"></span>**[SWS\_EthSwt\_CONSTR\_00536] Traffic class to egress port queue assignment**

dFor each traffic class configured via [EthSwtPortPriorityToTrafficClassAs](#page-259-1)[signment](#page-259-1) and [EthSwtPortDefaultTrafficClass](#page-255-0) at an [EthSwtPortEgress](#page-254-1), one [EthSwtPortQueue](#page-266-1) shall be configured where the value of the [EthSwt-](#page-268-3)[PortQueueTrafficClassAssignment](#page-268-3) is set the value of the corresponding [Eth-](#page-260-1)[SwtPortPriorityToTrafficClassAssignmentTrafficClass](#page-260-1) and [EthSwt-](#page-255-0)

<span id="page-67-2"></span>**[SWS\_EthSwt\_00537] Enqueue Ethernet frames to the matching egress port**

dIf the assigned traffic class of an Ethernet frame match to the value of the [EthSwt-](#page-268-3)[PortQueueTrafficClassAssignment](#page-268-3) at an [EthSwtPortQueue](#page-266-1) of an [EthSwt-](#page-254-1)[PortEgress](#page-254-1) where this Ethernet frame is considered to be forwarded and the [Eth-](#page-266-1)[SwtPortQueue](#page-266-1) has free space to enqueue this transmission request, then the Ethernet switch shall enqueue this Ethernet frame in the matching [EthSwtPortQueue](#page-266-1).

dReplaced by [\[SWS\\_EthSwt\\_00531\]](#page-64-2). The Ethernet switch configuration shall support to configure the linkage between the priority of an received Ethernet frame and

68 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Status:* DRAFT

[ficClass](#page-255-0).c

[ficClassAssignment](#page-268-3).

[PortDefaultTrafficClass](#page-255-0), respectively.c

Otherwise the Ethernet frame shall be discarded.c

*Status:* DRAFT

<span id="page-67-0"></span>**[SWS\_EthSwt\_00133]**

*Status:* OBSOLETE *Upstream requirements:* [SRS\\_Eth\\_00121](#page-21-1)

*Upstream requirements:* [SRS\\_Eth\\_00121](#page-21-1)

*Status:* DRAFT

**queue**

*Upstream requirements:* [SRS\\_Eth\\_00121](#page-21-1)

the according queue of an egress port via the traffic class assignment. Therefore the priority to traffic class assignment at an ingress port (exclusively either via EthSwtPortTrafficClassAssignment or EthSwtPortPriorityTraffic-ClassAssignment) and the traffic class to a queue assignment at the egress port (

dThe Parameter [EthSwtPortQueueMinimumLength](#page-267-0) shall define the minimum

**Note:** The actual queue length can be longer. The decision on the queue length is most likely to be taken by the Ethernet switch hardware or fixed by the Ethernet switch design. The definition of the minimum queue length in the configuration is supposed to

The [Figure](#page-68-1) [7.10](#page-68-1) shows the priniciple how a traffic class assignment and enqueueing of

Ethernet frame

Meta information - ingress port [3] - regenerated priority[5] - destination ports [2] - traffic class TC\_7

**Figure 7.10: Example for an assignment to a traffic class and enqueueing of an Ethernet**

69 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

…

Enqueue frame

Egress Port 3

Egress Port 2

Egress Port 1

TC\_0 maps to Queue\_0

TC\_0 maps to Queue\_0

TC\_7 maps to Queue\_7 TC\_... maps to Queue\_…

TC\_7 maps to Queue\_7 TC\_... maps to Queue\_…

TC\_0 maps to Queue\_0

TC\_7 maps to Queue\_7 TC\_... maps to Queue\_…

> \_\_\_\_ == additional information added == reference to meta informatin

via [EthSwtPortQueueTrafficClassAssignment](#page-268-3)) shall be configured.c

<span id="page-68-0"></span>**[SWS\_EthSwt\_00234]**

Ethernet frame

Ingress processing stages

<span id="page-68-1"></span>…

Meta information - ingress port [3] - regenerated priority[5] - destination ports [2]

Ethernet frame

Meta information - ingress port [3] …

**frame**

*Upstream requirements:* [SRS\\_Eth\\_00121](#page-21-1)

length for one queue of an dedicated egress port.c

guarantee that some priorities have enough egress buffer.

Assign traffic class at egress port 2

Configured Priority / Traffic class assignment

an Ethernet frame is handled in an Ethernet switch.

Prio 0 / TC\_0 … Prio 5 / TC\_7 …

Port Scheduler

Port Scheduler

(Strict Prio, ET

S)

(Strict Prio, ET

S)

Port

Scheduler

(Strict Prio,

ETS)

<span id="page-69-0"></span>**7.1.7.2.9 Shapers and transmission selection**

examples for an egress port structure.

Queue 1

Queue 2

Queue 3

Queue 1

Queue 2

Queue 3

on the configured transmission selection algorithm:

**…** Queue n

**…** Queue n

Ethernet frames are enqueued in egress queues according to their traffic class assignment. A Ethernet frame stay in the egress queue as long as the so-called [Eth-](#page-261-1)[SwtPortEgressScheduler](#page-261-1) select an Ethernet frame for transmission. Each egress queue (see [EthSwtPortQueue](#page-266-1)) has to configure the algorithm to select the Ethernet frames for transmission. Therefore each egress queue has an mandatory sub containter [EthSwtPortEgressQueueTransmissionSelection](#page-269-1). [EthSwtPortE](#page-269-1)[gressQueueTransmissionSelection](#page-269-1) defines the selection algorithm via [Eth-](#page-270-1)[SwtPortEgressQueueTransmissionSelectionAlgorithm](#page-270-1) (e.g. credit based shaper, asynchronous traffic shaper ... a.s.o.). Each [EthSwtPortQueue](#page-266-1) is connected to an port scheduler. The port scheduler has to schedule all connected egress queues. Each port scheduler has an mandatory sub container [EthSwtPortEgressSched](#page-261-1)[uler](#page-261-1) which defines the scheduler algorithm via [EthSwtPortSchedulerAlgorithm](#page-261-2) (e.g. strict priority). Multiple egress schedulers at the same egress port could be configured and connected in an cascaded manner. Thus, the output of an egress scheduler is used as an input for the sub sequential egress port scheduler. [Figure](#page-69-1) [7.11](#page-69-1) shows

Transmission selection

Traffic class assignment

Transmission selection Traffic class assignment

Transmission selection Traffic class assignment

Transmission selection Traffic class assignment

Transmission selection

Traffic class assignment

Transmission selection Traffic class assignment

Transmission selection Traffic class assignment

<span id="page-69-1"></span>Transmission selection Traffic class assignment

**Figure 7.11: Examples for an egress port structure**

The port scheduler algorithm schedule its input (either an egress queue or an egress port scheduler) by considering the according properties (e.g. traffic class assignment). Once the port scheduler algorithm has decided which of its input should be handled, the port scheduler select an Ethernet frame from the according egress queue based

70 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

• If the transmission selection alogrithm is configured as credit based shaper, then the according egress queue is handled as FIFO. The egress queue has an budget of credits, which is increased in the idle phase and decreased for each transmis-

• If the transmission selection alogrithm is configured as asynchronous traffic shaper, then the according egress queue is handled as queue. Each Ethernet frame of the queue has an assigned eligibility time. According the eligibility time a Ethernet frame is selected from this egress queue. The Ethernet frames are not handled according the arrival in this egress queue, but according the assigned

• If the transmission selection alogrithm is configured as unshaped, then the ac-

• If the transmission selection alogrithm is configured as enhanced traffic shaping,

Note: The parameterization of the egress port influences the latency of Ethernet frames

The configuration of the egress port schedulers is done with the container [EthSwt-](#page-261-1)[PortEgressScheduler](#page-261-1) and its sub-container [EthSwtPortEgressScheduler-](#page-262-1)[Predecessor](#page-262-1) with multiplicity 1 to \*. Egress port scheduler connect its predecessors with the predecessor references [EthSwtPortEgressPredecessorRef](#page-263-1). An egress port scheduler could either have an further egress port scheduler or a egress port

Egress port queues are considered as neighboring egress port queues if they are referenced by the same [EthSwtPortEgressScheduler](#page-261-1) via [EthSwtPortEgressPre](#page-263-1)[decessorRef](#page-263-1). The composition of an egress port queue(s) and its direct connected [EthSwtPortEgressScheduler](#page-261-1) form an Ethernet frame processing unit, where its output is used as input to the connected successor. The very last successor at an [EthSwtPortEgress](#page-254-1) is always an [EthSwtPortEgressScheduler](#page-261-1) referenced via

Please note, the configured egress port structure is an configuration model and does

dReplaced by[\[SWS\\_EthSwt\\_00613\]](#page-71-0). The configuration of the Ethernet switch driver shall support different egress port structures by the configuration [EthSwtPortE-](#page-261-1)

71 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

not reflect the hardware implementation at an egress port of an Ethernet switch.

then the according egress queue is handled is handled as queue

sion of Ethernet frame from this egress queue.

cording egress queue is handled as FIFO

within the network.

queue as predecessor.

<span id="page-70-0"></span>**[SWS\_EthSwt\_00132]**

[gressScheduler](#page-261-1).c

*Status:* OBSOLETE *Upstream requirements:* [SRS\\_Eth\\_00121](#page-21-1)

[EthSwtPortEgressLastSchedulerRef](#page-255-1).

eligibility time which has been added at the ingress side

<span id="page-71-1"></span>**[SWS\_EthSwt\_CONSTR\_00538] Definition of neighboring egress port queues**

*Upstream requirements:* [SRS\\_Eth\\_00121,](#page-21-1) [SRS\\_Eth\\_00179,](#page-22-4) [SRS\\_Eth\\_00180](#page-22-2)

dEgress port queues shall be considered as neighboring egress port queues if they are referenced by the same [EthSwtPortEgressScheduler](#page-261-1) via [EthSwtPortE-](#page-263-1)

dIf an Ethernet frame is added to an [EthSwtPortQueue](#page-266-1), then the Ethernet switch shall handle this Ethernet frame according the configured transmission selection algorithm ([EthSwtPortEgressQueueTransmissionSelection](#page-269-1)) of this [EthSwt-](#page-266-1)[PortQueue](#page-266-1) and with respect to the configured egress port structure ([EthSwtPortE](#page-261-1)[gressScheduler](#page-261-1), [EthSwtPortEgressSchedulerPredecessor](#page-262-1)) of the corre-

As mentioned before [EthSwtPortEgressScheduler](#page-261-1) select Ethernet frames which are offered to be transmitted by the [EthSwtPortQueue](#page-266-1) based on the configured [EthSwtPortEgressQueueTransmissionSelectionAlgorithm](#page-270-1). The [EthSwt-](#page-261-1)[PortEgressScheduler](#page-261-1) examine each of its incomming predecessor [EthSwt-](#page-266-1)[PortQueue](#page-266-1), starting with the [EthSwtPortQueue](#page-266-1) where the highest traffic class is assigned and proceed in descending order. This scheduling process highly depends on the configuration of the [EthSwtPortSchedulerAlgorithm](#page-261-2), the [EthSwt-](#page-270-1)[PortEgressQueueTransmissionSelectionAlgorithm](#page-270-1) of each relevant egress

The configuration supports the follwing [EthSwtPortSchedulerAlgorithm](#page-261-2)s:

scheduling the next egress port queue in descending order.

• [ETHSWT\\_SCHEDULER\\_STRICT\\_PRIORITY](#page-262-2): The egress port scheduler always selects a relevant egress port queue with the highest assigned traffic class, that offers an emission opportunity to dequeue an Ethernet frame. After each dequeued Etherent frame the scheduling algorithm checks for current available offers of an egress port queue with a higher assigned traffic class before proceeding. If no other egress port queue with a higher assigned traffic class offers an emission opportunity the scheduling alogrithm proceeds by either dequeueing further Ethernet frames of the current processed egress port queue or by

• [ETHSWT\\_SCHEDULER\\_ENHANCED\\_TRAFFIC\\_SHAPER](#page-262-3): The egress port scheduler starts with the [EthSwtPortQueue](#page-266-1) where the highest traffic class is assigned and proceed in descending order. If reaching the last relevant egress port queue, the scheduling algorithm continues with the egress port queue where the highest

72 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Status:* DRAFT

[gressPredecessorRef](#page-263-1).c

*Status:* DRAFT

sponding egress port ([EthSwtPortEgress](#page-254-1))c

**7.1.7.2.9.1 Details on egress port scheduler**

port queue and the egress port structure.

<span id="page-71-0"></span>**[SWS\_EthSwt\_00613]**

traffic class is assigned. This round robin scheduling strictly keeps the order of

dIf an [EthSwtPortSchedulerAlgorithm](#page-261-2) is configured with [ETHSWT\\_SCHED-](#page-262-2)[ULER\\_STRICT\\_PRIORITY](#page-262-2), then the egress port scheduler shall always select a relevant egress port queue with the highest assigned traffic class, that offers an emission

dIf an [EthSwtPortSchedulerAlgorithm](#page-261-2) is configured with [ETHSWT\\_SCHED-](#page-262-3)[ULER\\_ENHANCED\\_TRAFFIC\\_SHAPER](#page-262-3), then the egress port scheduler shall start with the egress port queue where the highest traffic class is assigned and proceed in descending order. If reaching the last relevant egress port queue, the scheduling algorithm shall continue with the egress port queue where the highest traffic class is

The [EthSwtPortEgressQueueTransmissionSelectionAlgorithm](#page-270-1) and the according configuration defines the amount of Etherne frames which are dequeued, if the

<span id="page-72-2"></span>**[SWS\_EthSwt\_00541] Dequeueing Ethernet frames with strict priority scheduling**

dIf an [EthSwtPortSchedulerAlgorithm](#page-261-2) is configured with [ETHSWT\\_SCHED-](#page-262-2)[ULER\\_STRICT\\_PRIORITY](#page-262-2) and a relevant egress port queue is selected that offers an emission opportunity, then the egress port scheduler shall dequeue Ethernet frames

• an egress port queue with a higher traffic class offers an emission opportunity

73 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

the scheduled relevant egress port queues.

<span id="page-72-0"></span>**[SWS\_EthSwt\_00539] Scheduling with strict priority**

*Upstream requirements:* [SRS\\_Eth\\_00121,](#page-21-1) [SRS\\_Eth\\_00179,](#page-22-4) [SRS\\_Eth\\_00180](#page-22-2)

<span id="page-72-1"></span>**[SWS\_EthSwt\_00540] Scheduling with enhandced traffic shaping**

*Upstream requirements:* [SRS\\_Eth\\_00121,](#page-21-1) [SRS\\_Eth\\_00179,](#page-22-4) [SRS\\_Eth\\_00180](#page-22-2)

egress port scheduler select an relevant egress port queue.

*Upstream requirements:* [SRS\\_Eth\\_00121,](#page-21-1) [SRS\\_Eth\\_00179,](#page-22-4) [SRS\\_Eth\\_00180](#page-22-2)

from this egress port queue until either of the following conditions is valid:

• the emission offer opportunity of this egress port queue is suspended

• no further Ethernet frames are available in this egress port queue

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

assigned.c

c

opportunity to dequeue an Ethernet frame.c

<span id="page-73-0"></span>**[SWS\_EthSwt\_00542] Emission opportunity suspension with strict priority**

dIf an [EthSwtPortSchedulerAlgorithm](#page-261-2) is configured with [ETHSWT\\_SCHED-](#page-262-2)[ULER\\_STRICT\\_PRIORITY](#page-262-2) and the connected egress port queue is dequeued by the [EthSwtPortEgressScheduler](#page-261-1), then a connected egress port queue shall suspend its emission opportunity in dependency to the configured [EthSwtPortE](#page-270-1)[gressQueueTransmissionSelectionAlgorithm](#page-270-1) according the following condi-

• If set to [ETHSWT\\_TRANSMISSION\\_SELECTION\\_ALGORITHM\\_UNSHAPED](#page-270-2), then the emission opportunity is suspended if no Ethernet frame resides in the egress

• If set to [ETHSWT\\_TRANSMISSION\\_SELECTION\\_ALGORITHM\\_CBS](#page-270-3), then the emission opportunity is suspended if the credit of this egress port queue is equal

• If set to [ETHSWT\\_TRANSMISSION\\_SELECTION\\_ALGORITHM\\_ATS](#page-270-4), then the emission opportunity is suspended if all Ethernet frames are dequeued which

• If set to [ETHSWT\\_TRANSMISSION\\_SELECTION\\_ALGORITHM\\_ETS](#page-270-5), then the

**–** if the configured limit (either in weight or in percent of the available bandwidth see ([EthSwtPortEgressQueueTransmissionSelec](#page-273-1)[tionETSConfig](#page-273-1))) exceeds and at least one neighboring egress port queue configured to [ETHSWT\\_TRANSMISSION\\_SELECTION\\_ALGORITHM\\_ETS](#page-270-5) re-

emission opportunity is suspended under either the following conditions:

**–** no further Ethernet frames resides in this egress port queue

Please note: It is recommended to use [ETHSWT\\_TRANSMISSION\\_SELECTION\\_AL-](#page-270-2)[GORITHM\\_UNSHAPED](#page-270-2) for egress port queues, where it is ensured by the network communication design, that the amount of network traffic is limited to a minium. Otherwise Ethernet frames in egress port queues assigned to lower traffic classes may be con-

74 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Upstream requirements:* [SRS\\_Eth\\_00121,](#page-21-1) [SRS\\_Eth\\_00179,](#page-22-4) [SRS\\_Eth\\_00180](#page-22-2)

**scheduling**

tions:

c

port queue

or lower than 0

are eligible for transmission

sume its emission opportunity

fronted with high delay in network traffic burst scenarios.

*Status:* DRAFT

<span id="page-74-0"></span>**[SWS\_EthSwt\_00543] Emission opportunity suspension with enhanced traffic**

dIf an [EthSwtPortSchedulerAlgorithm](#page-261-2) is configured with [ETHSWT\\_SCHED-](#page-262-3)[ULER\\_ENHANCED\\_TRAFFIC\\_SHAPER](#page-262-3) and the connected egress port queue is dequeued by the [EthSwtPortEgressScheduler](#page-261-1), then a connected egress port queue shall suspend its emission opportunity in dependency to the configured [EthSwt-](#page-270-1)[PortEgressQueueTransmissionSelectionAlgorithm](#page-270-1) according the following

• If set to [ETHSWT\\_TRANSMISSION\\_SELECTION\\_ALGORITHM\\_ETS](#page-270-5), then the

**–** if the configured limit (either in weight or in percent of the available bandwidth see ([EthSwtPortEgressQueueTransmissionSelec](#page-273-1)[tionETSConfig](#page-273-1))) exceeds and at least one neighboring egress port queue configured to [ETHSWT\\_TRANSMISSION\\_SELECTION\\_ALGORITHM\\_ETS](#page-270-5) re-

emission opportunity is suspended under either the following conditions:

**–** no further Ethernet frames resides in this egress port queue

An [EthSwtPortEgressScheduler](#page-261-1) where the [EthSwtPortSchedulerAlgo](#page-261-2)[rithm](#page-261-2) is configured to [ETHSWT\\_SCHEDULER\\_ENHANCED\\_TRAFFIC\\_SHAPER](#page-262-3) could only handle egress port queues where the [EthSwtPortEgressQueueTrans](#page-270-1)[missionSelectionAlgorithm](#page-270-1) are configured to [ETHSWT\\_TRANSMISSION\\_SE-](#page-270-5)[LECTION\\_ALGORITHM\\_ETS](#page-270-5). An egress port queue configured with [ETHSWT\\_-](#page-262-3) [SCHEDULER\\_ENHANCED\\_TRAFFIC\\_SHAPER](#page-262-3) as its [EthSwtPortSchedulerAlgo](#page-261-2)[rithm](#page-261-2) need to have at least one neighboring egress port queue with the same [EthSwtPortSchedulerAlgorithm](#page-261-2). An [EthSwtPortEgressScheduler](#page-261-1) where the [EthSwtPortSchedulerAlgorithm](#page-261-2) is configured to [ETHSWT\\_SCHEDULER\\_-](#page-262-3) [ENHANCED\\_TRAFFIC\\_SHAPER](#page-262-3) shape the traffic of all direct connected egress port queues to get an fair bandwidth distribution in traffic contesgtion scenarios where at

75 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Upstream requirements:* [SRS\\_Eth\\_00121,](#page-21-1) [SRS\\_Eth\\_00179,](#page-22-4) [SRS\\_Eth\\_00180](#page-22-2)

sume its emission opportunity

least two egress port queues resume the emission opportunity.

**shaping**

conditions:

c

*Status:* DRAFT

<span id="page-75-0"></span>**[SWS\_EthSwt\_CONSTR\_00544] Egress configuration constraint for scheduling**

dA configuration where an [EthSwtPortEgressScheduler](#page-261-1) has set the [Eth-](#page-261-2)[SwtPortSchedulerAlgorithm](#page-261-2) to [ETHSWT\\_SCHEDULER\\_ENHANCED\\_TRAFFIC\\_-](#page-262-3) [SHAPER](#page-262-3) shall support to have egress port queues with [EthSwtPortEgressQueue-](#page-270-1)[TransmissionSelectionAlgorithm](#page-270-1) set to [ETHSWT\\_TRANSMISSION\\_SELEC-](#page-270-5)[TION\\_ALGORITHM\\_ETS](#page-270-5). All other [EthSwtPortEgressQueueTransmissionSe](#page-270-1)[lectionAlgorithm](#page-270-1)s are not supported in combination with [EthSwtPortEgressS-](#page-261-1)

<span id="page-75-1"></span>**[SWS\_EthSwt\_CONSTR\_00545] Enhanded traffic shaping require at least two**

dA configuration where an [EthSwtPortEgressScheduler](#page-261-1) has set the [Eth-](#page-261-2)[SwtPortSchedulerAlgorithm](#page-261-2) to [ETHSWT\\_SCHEDULER\\_ENHANCED\\_TRAFFIC\\_-](#page-262-3) [SHAPER](#page-262-3) shall have at least two egress port queues with [EthSwtPortEgressQueue-](#page-270-1)[TransmissionSelectionAlgorithm](#page-270-1) set to [ETHSWT\\_TRANSMISSION\\_SELEC-](#page-270-5)

The combination of [EthSwtPortEgressScheduler](#page-261-1) with [EthSwtPortSched](#page-261-2)[ulerAlgorithm](#page-261-2) set to [ETHSWT\\_SCHEDULER\\_ENHANCED\\_TRAFFIC\\_SHAPER](#page-262-3) and egress port queues with [EthSwtPortEgressQueueTransmissionSelection-](#page-270-1)[Algorithm](#page-270-1) set to [ETHSWT\\_TRANSMISSION\\_SELECTION\\_ALGORITHM\\_ETS](#page-270-5) realize round-robin network traffic handling. The available bandwidth for transmission of enqueued Ethernet frames of the configured egress port queues, are configured per egress port queue via [EthSwtPortEgressQueueTransmissionSelec-](#page-273-1)

• configuration of available bandwidth as weights of Ethernet frames via [Eth-](#page-274-0)

• configuration of available bandwidth in percent via [EthSwtETSConfigAvail-](#page-274-1)

Independent which configuration variant for [EthSwtPortEgressQueueTransmis](#page-273-1)[sionSelectionETSConfig](#page-273-1) is used, all egress port queues that are scheduled by the same [EthSwtPortEgressScheduler](#page-261-1) with [EthSwtPortEgressQueueTrans](#page-270-1)[missionSelectionAlgorithm](#page-270-1) set to [ETHSWT\\_TRANSMISSION\\_SELECTION\\_AL-](#page-270-5)[GORITHM\\_ETS](#page-270-5) should use the same variant of [EthSwtPortEgressQueueTrans-](#page-273-1)

76 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[cheduler](#page-261-1) set to [ETHSWT\\_SCHEDULER\\_ENHANCED\\_TRAFFIC\\_SHAPER](#page-262-3).c

[TION\\_ALGORITHM\\_ETS](#page-270-5) as direct connected predecessors.c

[tionETSConfig](#page-273-1). The configuration supports the following options:

[SwtETSConfigAvailableBandwidthInWeightValue](#page-274-0)

[ableBandwidthInPercent](#page-274-1)

[missionSelectionETSConfig](#page-273-1)

**with enhanced traffic shaping**

*Status:* DRAFT

**egress port queues**

*Status:* DRAFT

<span id="page-76-0"></span>**[SWS\_EthSwt\_CONSTR\_00546] Neighboring egress port queues need the same**

dIf an [EthSwtPortEgressScheduler](#page-261-1) is configured with [EthSwtPortScheduler-](#page-261-2)[Algorithm](#page-261-2) set to [ETHSWT\\_SCHEDULER\\_ENHANCED\\_TRAFFIC\\_SHAPER](#page-262-3), then all egress port queues which are configured for this [EthSwtPortEgressScheduler](#page-261-1) shall exclusively use the same confiugration of [EthSwtPortEgressQueueTrans-](#page-273-1)

• [EthSwtETSConfigAvailableBandwidthInWeightValue](#page-274-0): the available bandwidth is configured in weights, where the weights represents the amount

• [EthSwtETSConfigAvailableBandwidthInPercent](#page-274-1): the available band-

Both configuration variants are based on congestion scenario where all neighboring

The configuration of the available bandwidth in weights as Ethernet frames need to be considered in relation to the emission of all neighboring egress port queues. The sum of all configured weights as Ethernet frames across all neighboring egress port queues reflect one emission portion of Ethernet frames. If an emission portion of Ethernet frames were processed by an [EthSwtPortEgressScheduler](#page-261-1), then the amount of configured weights as Ethernet frames per neighboring egress port queue should be enclosed in the emission portion of processed Ethernet frames. Or in other words, the configured available bandwidth in weights as Ethernet frames of each neighboring egress port queue should be processed, if an emission portion of Ethernet frames were

The configuration of the available bandwidth in percent need to be considered in relation to a measurement interval. This interval defines the time slot which is used to calculated the expected emission of each egress port at the same [EthSwtPortE-](#page-261-1)

Note: For both configuration variants count, the order of Ethernet frames, either within one emission portion or within the measurement interval, depends on the implemented scheduler algorithm (e.g. weighted round robin, deficit round robin) and is not defined

77 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

• [EthSwtETSConfigAvailableBandwidthInWeightValue](#page-274-0) XOR

The configuration for the ETS traffic shaping allows the following variants:

• [EthSwtETSConfigAvailableBandwidthInPercent](#page-274-1)

width per egress port queue is configured in percent

egress port queues consume their bandwidth.

processed by the [EthSwtPortEgressScheduler](#page-261-1).

/ configurable by the EthSwt driver module.

**variant of availability bandwidth configuration**

[missionSelectionETSConfig](#page-273-1):

of Ethernet frames

[gressScheduler](#page-261-1).

*Status:* DRAFT

c

emqueue n(n)[Ethernetframes] (7.2)

<span id="page-77-0"></span>**[SWS\_EthSwt\_00547] Determination of egress port queue emission with avail-**

dIf the available bandwidth of neighboring egress port queues configured with [Eth-](#page-274-0)[SwtETSConfigAvailableBandwidthInWeightValue](#page-274-0) and all egress port queues consume their available bandwidth, then the expected emission of all neighboring

*weightqueue n:* [EthSwtETSConfigAvailableBandwidthInWeightValue](#page-274-0) *config-*

One emission portion is equal to the configured emission of all neighboring egress port

N

n=1

*emneighboring queues: emission in unit of Ethernet frames of all neighboring egress port*

<span id="page-77-1"></span>**[SWS\_EthSwt\_00548] Amount of Ethernet frames within one emission portion if**

dIf an [EthSwtPortSchedulerAlgorithm](#page-261-2) is configured with [ETHSWT\\_SCHED-](#page-262-3)[ULER\\_ENHANCED\\_TRAFFIC\\_SHAPER](#page-262-3) and the [EthSwtPortEgressQueueTrans](#page-273-1)[missionSelectionETSConfig](#page-273-1) is set to [EthSwtETSConfigAvailableBand](#page-274-0)[widthInWeightValue](#page-274-0) and all neighboring egress port queues offers an emission opportunity during the procession of one emission portion, then the emission portion shall enclose the amount of Ethernet frames of each neighboring egress port queue

78 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**available bandwidth is configured in weights as amount of Ethernet frames**

configured via [EthSwtETSConfigAvailableBandwidthInWeightValue](#page-274-0).c

emqueue n[Ethernetframes] = weightqueue n[Ethernetframes] (7.1)

**able bandwidth configured in weights as amount of Ethernet frames**

egress port queues shall be determined with the following considerations:

*emqueue n: emission of egress port queue n in unit of Ethernet frames*

*emqueue n: emission of egress port queue n in unit of Ethernet frames*

*Upstream requirements:* [SRS\\_Eth\\_00121,](#page-21-1) [SRS\\_Eth\\_00179,](#page-22-4) [SRS\\_Eth\\_00180](#page-22-2)

The emission of one egress queue in Ethernet frames:

*ured for queue n in unit of Ethernet frames*

*N: count of neighboring egress port queues*

emneighboring queues[Ethernetframes] = X

queues in Ethernet frames:

*queues (one emission portion)*

*Status:* DRAFT

c

*Upstream requirements:* [SRS\\_Eth\\_00121,](#page-21-1) [SRS\\_Eth\\_00179,](#page-22-4) [SRS\\_Eth\\_00180](#page-22-2)

*Status:* DRAFT

<span id="page-78-0"></span>**[SWS\_EthSwt\_00549] Tolerance of egress port queue emission within the defined measurement interval if available bandwidth is configured in percent is**

dIf an [EthSwtPortSchedulerAlgorithm](#page-261-2) is configured with [ETHSWT\\_SCHED-](#page-262-3)[ULER\\_ENHANCED\\_TRAFFIC\\_SHAPER](#page-262-3) and the [EthSwtPortEgressQueueTrans](#page-273-1)[missionSelectionETSConfig](#page-273-1) of all neighboring egress port queues is set to [Eth-](#page-274-1)[SwtETSConfigAvailableBandwidthInPercent](#page-274-1) and all neighboring egress port queues offers an emission opportunity during a defined measurement interval, then the emission of all egress port queues during this defined measurement interval shall reflect the configured bandwidth limitation of neighboring egress port queue in percent of the available bandwidth with a tolerance of 10 % (see [\[7,](#page-13-8) IEEE Std 802.1Q] chapter

The definition of a measurement interval need to consider the line rate ([EthSwtPort-](#page-249-0)[PhysicalLayerType](#page-249-0)) of the according [EthSwtPort](#page-245-1). The [EthSwtPortPhysi](#page-249-0)[calLayerType](#page-249-0) defines the bit time. The measurement interval divided by bit time defines the amount of bits which is expected for the emission of all neighboring egress

dThe time consumed to transmit a bit (bit time) shall be calculated according the fol-

bit] = <sup>1</sup>

<span id="page-78-2"></span>**[SWS\_EthSwt\_00551] Determination of egress port queue emission with avail-**

dIf the available bandwidth of neighboring egress port queues are configured with [EthSwtETSConfigAvailableBandwidthInPercent](#page-274-1) and all egress port queues consume their available bandwidth, then the emission per egress port queue within the defined measurement interval of the according [EthSwtPortEgressScheduler](#page-261-1) shall

emneighboring queues(T) = <sup>T</sup>[s]

79 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

linerate[

Bit s ]

bittime[

s bit]

*Upstream requirements:* [SRS\\_Eth\\_00121,](#page-21-1) [SRS\\_Eth\\_00179,](#page-22-4) [SRS\\_Eth\\_00180](#page-22-2)

*Upstream requirements:* [SRS\\_Eth\\_00121,](#page-21-1) [SRS\\_Eth\\_00179,](#page-22-4) [SRS\\_Eth\\_00180](#page-22-2)

bittime[

*Upstream requirements:* [SRS\\_Eth\\_00121,](#page-21-1) [SRS\\_Eth\\_00179,](#page-22-4) [SRS\\_Eth\\_00180](#page-22-2)

s

**used**

*Status:* DRAFT

<span id="page-78-1"></span>**[SWS\_EthSwt\_00550] Definition of bit time**

*linerate[Bit/s]:* [EthSwtPortPhysicalLayerType](#page-249-0)c

**able bandwidth configured in percent**

be determined by the following calculations:

The emission of all neighboring egress port queues in bits:

*Status:* DRAFT

*Status:* DRAFT

"ETS algorithm").c

port queues.

lowing equation:

AUTOSAR CP R24-11

(7.3)

(7.4)

bwqueue n 100

*T: measurement interval in seconds*

[ableBandwidthInPercent](#page-274-1)c

and minimum inter-packet gap (IPG).

**width in percent** *Status:* DRAFT

able bandwidth.

should result

**resumed emission opportunity** *Status:* DRAFT

The emission of one egress queue in bits:

*measurement interval*

*terval*

*emneighboring queues: emission in bits of all neighboring egress port queues per defined*

*emqueue n: emission of egress port queue n in bits during the defined measurement in-*

*bwqueue n: bandwith of queue n in percent configured via* [EthSwtETSConfigAvail-](#page-274-1)

Note: If the available bandwidth of neighboring egress port queues is configured with [EthSwtETSConfigAvailableBandwidthInPercent](#page-274-1), then the total number of bits that are consumed on the medium by the transmission of the according Ethernet frames need to be considered for determining an emission, i.e. including all required framing bits like preamble, start frame delimiter (SFD), frame check sequence (FCS)

<span id="page-79-1"></span>**[SWS\_EthSwt\_CONSTR\_00552] Constraint for configuration of available band-**

dIf the available bandwidth of neighboring egress port queues configured with [Eth-](#page-274-1)[SwtETSConfigAvailableBandwidthInPercent](#page-274-1), then the sum of the configured

The available bandwidth of the neighboring egress port queues need to be shared on runtime, if egress port queues have bandwidth left over and their emission opertunity was resumed. A round-robin traffic shaping configured with [EthSwtPortE](#page-261-1)[gressScheduler](#page-261-1) set the [EthSwtPortSchedulerAlgorithm](#page-261-2) to [ETHSWT\\_SCHED-](#page-262-3)[ULER\\_ENHANCED\\_TRAFFIC\\_SHAPER](#page-262-3) should always try to utilize the complete avail-

<span id="page-79-0"></span>**[SWS\_EthSwt\_00553] Utilization of all neighboring egress port queues with a**

dNeighboring egress port queues with [EthSwtPortEgressQueueTransmissionS](#page-270-1)[electionAlgorithm](#page-270-1) set to [ETHSWT\\_TRANSMISSION\\_SELECTION\\_ALGORITHM\\_-](#page-270-5) [ETS](#page-270-5) shall equally share remaining available bandwidth on runtime. The sum of utilized bandwidth of all neighboring egress port queues with a resumed emission opportunity

80 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Upstream requirements:* [SRS\\_Eth\\_00121,](#page-21-1) [SRS\\_Eth\\_00179,](#page-22-4) [SRS\\_Eth\\_00180](#page-22-2)

available bandwidth of all neigboring egress port queues shall result in 100 %.c

emqueue n(T)[bit] = emneighboring queues(T)[bit] ∗

AUTOSAR CP R24-11

(7.5)

• in the amount of Ethernet frames covered by one emission portion if available

The available bandwidth per neighboring egress port queues could deviate on runtime from the configured available bandwidth (either in weights or in percent of the available bandwidth see ([EthSwtPortEgressQueueTransmissionSelec](#page-273-1)[tionETSConfig](#page-273-1))). The configured bandwidth represent the expected utilized bandwidth if all neighboring egress port queues consume their configured bandwidth within the defined measurement interval, i.e. all neighboring egress port queues resume the

An Ethernet frame which is selected by the very last [EthSwtPortEgressScheduler](#page-261-1), will be transfered from the egress queue to the Ethernet network. As preparation for the transmission a so-called "Priority Code Point Encoding" and "VLAN forwarding" is performed. This is the last procession stage in the frame forwarding process. This processing stage ensure that all information of the Ethernet frame meta information are written in the Ethernet frame before the frame is forwared to an PHY. The Ethernet frame meta information contain the latest state of the Ethernet frame from the path through the Ethernet switch. An Example for the content of an Ethernet frame meta

• [EthSwtPortPriorityRegenerationRegeneratedPriority](#page-289-1): the Ethernet frame will be transmitted with this priority as VLAN-prioity in the VLAN-tag

• [EthSwtVlanForwardingType](#page-319-1) set to [ETHSWT\\_SENT\\_TAGGED](#page-320-1): the Etherent

dIf an Ethernet frame is selected to be transmitted on the Ethernet network, then the Ethernet switch shall use the regenerated priority value of its meta information

Switch Management enables the possibility to control an Ethernet frame regarding a Switch-Port specific ingress and egress handling as well as providing a Switch-Port

81 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-80-2"></span>**[SWS\_EthSwt\_00554] Use regenerated priority value as VLAN-priority**

as VLAN-priority, if this Ethernet frame is transmitted with a VLAN-tag.c

bandwidth is configured in weights as amount of Ethernet frames

c

emission opportunity.

information:

<span id="page-80-0"></span>**7.1.7.2.10 Transmission on the network**

frame will be transmitted with a VLAN-tag

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00121](#page-21-1)

<span id="page-80-1"></span>**7.1.7.3 Switch Management support**

• in approximately 100 % if available bandwidth is configured in percent

specific timestamp. This functionality is essential for other BSW modules, in particular for EthTSyn, which requires Port specific information associated to a time synchroniza-

For an introduction of the basic HW architecture and interaction, please refer to [\[4,](#page-13-5)

Note: Switch management APIs support the EthIf to gather / modify Switch-Port spe-

shall support the Ethernet Driver to gather the Switch specific management information out of an Ethernet frame for reception or to prepare an Ethernet frame for management

82 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

mode conformant frame transmission, e.g. the egress route of a frame.c

tion or path-delay measurement frame.

• [EthSwt\\_EthRxProcessFrame](#page-130-5)

• [EthSwt\\_EthTxPrepareFrame](#page-132-3)

• [EthSwt\\_SetMgmtInfo](#page-134-4)

cific communication attributes.

*Upstream requirements:* [SRS\\_Eth\\_00125](#page-22-5) dThe Switch Driver management APIs

• [EthSwt\\_EthRxProcessFrame](#page-130-5)

• [EthSwt\\_EthTxPrepareFrame](#page-132-3)

• [EthSwt\\_SetMgmtInfo](#page-134-4)

• [EthSwt\\_EthRxFinishedIndication](#page-131-3)

• [EthSwt\\_EthTxAdaptBufferLength](#page-133-3)

• [EthSwt\\_EthTxProcessFrame](#page-135-3) and

• [EthSwt\\_EthTxFinishedIndication](#page-136-3)

<span id="page-81-1"></span>**[SWS\_EthSwt\_00241]**

• [EthSwt\\_EthRxFinishedIndication](#page-131-3)

• [EthSwt\\_EthTxAdaptBufferLength](#page-133-3)

• [EthSwt\\_EthTxProcessFrame](#page-135-3) and

• [EthSwt\\_EthTxFinishedIndication](#page-136-3)

if [EthSwtManagementSupportApi](#page-198-0) is set to TRUE.c

*Upstream requirements:* [SRS\\_BSW\\_00171,](#page-19-7) [SRS\\_Eth\\_00125](#page-22-5) dThe Switch driver shall offer Switch management APIs

SWS\_EthernetDriver].

<span id="page-81-0"></span>**[SWS\_EthSwt\_00240]**

<span id="page-82-3"></span>**[SWS\_EthSwt\_00242]**

*Upstream requirements:* [SRS\\_Eth\\_00125](#page-22-5)

<span id="page-82-0"></span>**7.1.7.4 Global Time support**

SWS\_TimeSyncOverEthernet].

*Upstream requirements:* [SRS\\_BSW\\_00171,](#page-19-7) [SRS\\_Eth\\_00125](#page-22-5)

TimeStampSupport of the port is set to TRUE.c

*Upstream requirements:* [SRS\\_Eth\\_00125](#page-22-5)

**uplink ports**

[chronizationSupport](#page-212-1) is set to TRUE.c

<span id="page-82-2"></span>**[SWS\_EthSwt\_00243]**

<span id="page-82-4"></span>**[SWS\_EthSwt\_00378]**

TRUE for this port.c

dThe Switch Driver management APIs [EthSwt\\_EthTxProcessFrame](#page-135-3) and [Eth-](#page-136-3)[Swt\\_EthTxFinishedIndication](#page-136-3) shall return immediately, if [EthSwt\\_SetMgmt-](#page-134-4)

For more details regarding time measurement with Switches, please refer to [\[16,](#page-14-1)

dThe Switch driver shall access the port specific hardware time stamps if EthSwtPort-

dIf [EthSwt\\_PortEnableTimeStamp](#page-137-3) is called for a PortIdx, the switch driver shall enable the time-stamping for this port if [EthSwtPortTimeStampSupport](#page-250-0) is set to

<span id="page-82-1"></span>**7.1.7.5 Counter synchronization of Ethernet switches which are connected via**

Some Ethernet Switches provide the possibility to synchronize their internal clock. For Ethernet switches which are connected via uplink ports it is not necessary to measure the delay between the connected uplink ports, if the clock synchronization clock is

**[SWS\_EthSwt\_00408]** dThe Switch driver shall enable clock synchronization with another Ethernet switch to which it is connected via uplink port, if [EthSwtClockSyn-](#page-212-1)

**[SWS\_EthSwt\_CONSTR\_00409]** dThe port specific timestamping (EthSwtPortTimeStampSupport) can be set to TRUE, if clock synchronization for connected Ethernet switches is deactivated ([EthSwtClockSynchronizationSupport](#page-212-1) set to FALSE).c

83 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

activated ([EthSwtClockSynchronizationSupport](#page-212-1) set to TRUE).

[Info](#page-134-4) has not been called before a call of [EthSwt\\_EthTxProcessFrame](#page-135-3).c

**[SWS\_EthSwt\_CONSTR\_00410]** dThe port specific timestamping ([EthSwtPort-](#page-250-0)[TimeStampSupport](#page-250-0)) can be set to TRUE, if [EthSwtClockSynchronization-](#page-212-1)[Support](#page-212-1) is activated and [EthSwtPortRole](#page-250-1) is not [ETHSWT\\_UP\\_LINK\\_PORT](#page-250-2). Eth-SwtPorts with [EthSwtPortRole](#page-250-1) [ETHSWT\\_UP\\_LINK\\_PORT](#page-250-2) are connected to another Ethernet switch and not considered for the time delay compensation, if [EthSwt-](#page-212-1)

There are some situations where the Host controller needs to verify the Switch config-

dIf the parameter [EthSwtVerifyConfigApi](#page-205-0) is set to TRUE the function [EthSwt\\_-](#page-138-5)

**Implementation hint:** As Switch configuration is highly HW-Architecture dependent

In some use cases, it is necessary to stop frame forwarding during the verification

The function [EthSwt\\_VerifyConfig](#page-138-5) could for example do the following steps:

• Stop frame forwarding by calling [EthSwt\\_SetForwardingMode\(](#page-138-6)FALSE).

by calling [EthSwt\\_SetForwardingMode\(](#page-138-6)TRUE)(if disabled in step 1).

• In case the switch configuration is valid then frame forwarding shall be enabled

• In case the switch configuration is not valid then the switch shall be reset and

**Note:** Please note that a reset of the Host Controller does not necessarily need a reset of the connected Switch HW. This needs to be evaluated individually very carefully as a reset raises the risk of uncontrolled communication during reset phase of the host

**Note:** The Verification of the Switch Configuration as described above is just an example how and when this Verification may be done. It is very dependent on the used switch HW as well as the individual HW-Architecture and even Power supply and Reset strategy of the Switch of the ECU how the Configuration is verified or even how it can be verified. The only thing what this Module specifies is the interface to the upper layer

84 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[ClockSynchronizationSupport](#page-212-1) is activated.c

<span id="page-83-0"></span>**7.1.7.6 Verification of Configuration**

*Upstream requirements:* [SRS\\_Eth\\_00126](#page-22-6)

• Verify the switch configuration

reconfigured.

controller.

[VerifyConfig](#page-138-5) shall be used to verify switch configuration.c

the steps inside the function are implementation specific.

to apply some verification on the switch configuration.

using the optional function [EthSwt\\_SetForwardingMode](#page-138-6)

uration.

<span id="page-83-1"></span>**[SWS\_EthSwt\_00292]**

<span id="page-84-0"></span>**7.1.7.7 Testing and Diagnostic of Switch Ports**

• [EthSwt\\_GetPortSignalQuality](#page-139-3)

• [EthSwt\\_GetPortIdentifier](#page-140-4)

• [EthSwt\\_GetSwitchIdentifier](#page-141-4)

• [EthSwt\\_GetPortMirrorState](#page-146-4)

• [EthSwt\\_SetPortMirrorState](#page-147-4)

• [EthSwt\\_SetPortLoopbackMode](#page-149-4)

• [EthSwt\\_SetPortTestMode](#page-148-4)

• [EthSwt\\_SetPortTxMode](#page-150-4)

• [EthSwt\\_GetCfgDataRaw](#page-153-3)

• [EthSwt\\_GetCfgDataInfo](#page-154-3)

<span id="page-84-1"></span>**7.1.7.8 Low Power Mode Support**

*Upstream requirements:* [SRS\\_Eth\\_00183](#page-23-0)

forwarding of Ethernet frames is possible.c

*Upstream requirements:* [SRS\\_Eth\\_00183](#page-23-0)

Transceiver-(Phy)-HW.

<span id="page-84-2"></span>**[SWS\_EthSwt\_00376]**

<span id="page-84-3"></span>**[SWS\_EthSwt\_00377]**

inactive or low power mode.c

• [EthSwt\\_WritePortMirrorConfiguration](#page-142-4)

• [EthSwt\\_ReadPortMirrorConfiguration](#page-144-4)

• [EthSwt\\_GetPortCableDiagnosticsResult](#page-151-4)

and diagnostic functionalities

If configured, the Ethernet Switch Driver provides following interfaces to apply Testing

The Availabiliy of these functions is strongly depending on the possibilities of the used

dIf [EthSwtLowPowerModeSupport](#page-197-0) is set to TRUE and at least one EthSwtPort of a Ethernet switch is enabled and the corresponding Ethernet switch HW is in an inactive or low power mode the Ethernet switch HW shall be set to an active mode in which

dIf [EthSwtLowPowerModeSupport](#page-197-0) is set to TRUE and no EthSwtPort for a certain Ethernet switch is enabled, the corresponding Ethernet switch HW shall be set to an

85 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Section 7.2 "Error Handling" of the document [\[10,](#page-13-11) SWS\_BSW General] describes the error handling of the Basic Software in detail. Above all, it constitutes a classification

Based on this foundation, the following section specifies particular errors arranged in

scheme consisting of five error types which may occur in BSW modules.

<span id="page-85-4"></span>**[SWS\_EthSwt\_00001] Definiton of development errors in module EthSwt**

*Type of error Related error code Error value* Invalid switch index ETHSWT\_E\_INV\_SWITCH\_IDX 0x01 EthSwt module was not initialized ETHSWT\_E\_UNINIT 0x02 Invalid pointer in parameter list ETHSWT\_E\_PARAM\_POINTER 0x03

Invalid switch port index ETHSWT\_E\_INV\_SWITCHPORT\_IDX 0x06 Invalid Controller Index ETHSWT\_E\_INV\_CTRL\_IDX 0x07 Invalid input parameter ETHSWT\_E\_INV\_PARAM 0x08 Invalid configuration ETHSWT\_E\_INIT\_FAILED 0x09

dIf development error detection is enabled, the function [EthSwt\\_Init](#page-98-6) shall check the parameter [CfgPtr](#page-98-7) for being valid. If the check fails, [EthSwt\\_Init](#page-98-6) shall raise the

dThe switch driver shall check whether the lower layer driver, i.e. the EthTrcv provides the APIs which can be called by an upper layer module (EthIf) of the switch driver and will be forwarded to the lower layer. In case of missing APIs, the switch driver shall raise the development error [ETHSWT\\_E\\_INV\\_API](#page-85-6) if APIs are missing in the lower layer

86 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Note:** Please note that in case of variant pre-compile NULL\_PTR is allowed.

*Upstream requirements:* [SRS\\_BSW\\_00369,](#page-20-1) [SRS\\_BSW\\_00386,](#page-20-5) [SRS\\_Eth\\_00118](#page-21-2)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-19-3) [SRS\\_BSW\\_00369](#page-20-1)

development error [ETHSWT\\_E\\_INIT\\_FAILED](#page-85-5).c

<span id="page-85-11"></span><span id="page-85-10"></span><span id="page-85-9"></span><span id="page-85-8"></span><span id="page-85-7"></span><span id="page-85-6"></span><span id="page-85-5"></span>ETHSWT\_E\_INV\_API 0x05

<span id="page-85-0"></span>**7.2 Error Classifications**

the respective subsections below

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-20-4)

<span id="page-85-1"></span>**7.2.1 Development Errors**

Invalid API which is not available by another

<span id="page-85-2"></span>**[SWS\_EthSwt\_00009]**

<span id="page-85-3"></span>**[SWS\_EthSwt\_00164]**

module.c

d

module

c

**Note:** This check will be performed upon calling a certain API. For this check the input parameter SwitchPortIdx and a configuration table which needs to be derived from the configuration of the Ethernet transceiver drivers which are attached to the Ethernet switch driver are necessary. This functionality is necessary if development error tracing is activated. This check is necessary because an Ethernet switch driver API can be called by an upper layer module with the argument SwitchPortIdx. This value of this SwitchPortIdx can be in a valid range, but some Ethernet transceiver driver which are used by the switch driver support the API and some do not support this API.

*Upstream requirements:* [SRS\\_BSW\\_00413,](#page-20-0) [SRS\\_BSW\\_00323,](#page-19-3) [SRS\\_BSW\\_00369,](#page-20-1) [SRS\\_Eth\\_-](#page-21-2)

dThe function [EthSwt\\_SetSwitchPortMode](#page-100-3) shall check whether the EthTrcv\_- SetTransceiverMode API of the indexed transceiver driver is available by checking whether for this SwitchPortIdx the corresponding EthTrcv API is available. If this is not the case, the function shall raise the development error [ETHSWT\\_E\\_INV\\_API](#page-85-6).c

*Upstream requirements:* [SRS\\_BSW\\_00413,](#page-20-0) [SRS\\_BSW\\_00323,](#page-19-3) [SRS\\_BSW\\_00369,](#page-20-1) [SRS\\_Eth\\_-](#page-21-2)

dThe function [EthSwt\\_GetSwitchPortMode](#page-101-5) shall check whether the EthTrcv\_- GetTransceiverMode API of the indexed transceiver driver is available by checking whether for this SwitchPortIdx the corresponding EthTrcv API is available. If this is not the case, the function shall raise the development error [ETHSWT\\_E\\_INV\\_API](#page-85-6).c

dIf development error detection is activated by EthSwtDevErrorDetect, all functions except [EthSwt\\_Init](#page-98-6) shall check that the service [EthSwt\\_Init](#page-98-6) was previously called. If the check fails, the function shall raise the development error [ETHSWT\\_E\\_-](#page-85-7)

dIf development error detection is activated by EthSwtDevErrorDetect, all functions with input parameter SwitchIdx shall check the parameter for being valid. If the check fails, the functions shall raise the development error [ETHSWT\\_E\\_INV\\_SWITCH\\_IDX](#page-85-8).c

87 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

In order to resolve this conflict, this check has been implemented.

[00118](#page-21-2)

[00118](#page-21-2)

<span id="page-86-0"></span>**[SWS\_EthSwt\_00156]**

<span id="page-86-1"></span>**[SWS\_EthSwt\_00157]**

<span id="page-86-2"></span>**[SWS\_EthSwt\_00386]**

<span id="page-86-3"></span>**[SWS\_EthSwt\_00387]**

[UNINIT](#page-85-7).c

*Upstream requirements:* [SRS\\_BSW\\_00350](#page-20-6)

*Upstream requirements:* [SRS\\_BSW\\_00350](#page-20-6)

<span id="page-87-1"></span>**[SWS\_EthSwt\_00389]**

<span id="page-87-2"></span>**[SWS\_EthSwt\_00390]**

<span id="page-87-3"></span>**[SWS\_EthSwt\_00391]**

<span id="page-87-4"></span>**[SWS\_EthSwt\_00392]**

<span id="page-87-5"></span>**[SWS\_EthSwt\_00393]**

[ETHSWT\\_E\\_INV\\_API](#page-85-6).c

<span id="page-87-0"></span>**[SWS\_EthSwt\_00154]**

*Upstream requirements:* [SRS\\_BSW\\_00350](#page-20-6)

*Upstream requirements:* [SRS\\_BSW\\_00350](#page-20-6)

*Upstream requirements:* [SRS\\_BSW\\_00350](#page-20-6)

*Upstream requirements:* [SRS\\_BSW\\_00350](#page-20-6)

*Upstream requirements:* [SRS\\_BSW\\_00350](#page-20-6)

development error [ETHSWT\\_E\\_INV\\_PARAM](#page-85-10).c

development error [ETHSWT\\_E\\_INV\\_CTRL\\_IDX](#page-85-9).c

dIf development error detection is enabled, all functions with input parameter Switch-PortIdx or PortIdx shall check the parameter for being valid. If the check fails, the

dIf development error detection is enabled, all functions with input parameter CtrlIdx shall check the parameter for being valid. If the check fails, the functions shall raise the

dIf development error detection is enabled, all functions with input parameter BufIdx shall check the parameter for being valid. If the check fails, the functions shall raise the

dIf development error detection is enabled, all functions with inout or output pointer parameter shall check the parameter for being valid. If the check fails, the functions

dIf development error tracing is activated by [EthSwtDevErrorDetect](#page-186-0), the functions which call an Ethernet Transceiver API and do not obtain the functionality directly from the switch port interface shall check whether the API of the indexed transceiver driver is available. If this is not the case, the functions shall raise the development error

*Upstream requirements:* [SRS\\_Eth\\_00118,](#page-21-2) [SRS\\_Eth\\_00119,](#page-21-3) [SRS\\_BSW\\_00413,](#page-20-0) [SRS\\_BSW\\_-](#page-19-3)

dIf development error detection is activated by EthSwtDevErrorDetect, the function [EthSwt\\_GetLinkState](#page-106-3) shall check whether the EthTrcv\_GetLinkState API of the indexed transceiver driver is available by checking whether for this SwitchPortIdx the corresponding EthTrcv API is available. If this is not the case, the function

88 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

shall raise the development error [ETHSWT\\_E\\_PARAM\\_POINTER](#page-85-11).c

[00323,](#page-19-3) [SRS\\_BSW\\_00369](#page-20-1)

shall raise the development error [ETHSWT\\_E\\_INV\\_API](#page-85-6).c

functions shall raise the development error [ETHSWT\\_E\\_INV\\_SWITCH\\_IDX](#page-85-8).c

<span id="page-88-0"></span>**7.2.2 Runtime Errors**

<span id="page-88-1"></span>**7.2.3 Transient Faults**

There are no transient faults.

<span id="page-88-2"></span>**7.2.4 Production Errors**

There are no production errors.

<span id="page-88-3"></span>**7.2.5 Extended Production Errors**

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-20-4)

Recommended DTC: N/A

Secondary Parameters: N/A Time Required: N/A Monitor Frequency N/A MIL illumination: N/A

<span id="page-88-4"></span>**[SWS\_EthSwt\_00113] ETHSWT\_E\_ACCESS**

Error Name: ETHSWT\_E\_ACCESS Short Description: Ethernet Switch Access Failure

c

d

c

Detection Criteria:

<span id="page-88-6"></span>**[SWS\_EthSwt\_00434] Definiton of runtime errors in module EthSwt** d

*Type of error Related error code Error value* Initialization of ports is not finished ETHSWT\_INIT\_NOT\_COMPLETED 0x01

Long Description: This production error shall be issued when the switch is not accessible.

89 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-88-5"></span>Fail When access to the Ethernet Switch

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

<span id="page-89-0"></span>**[SWS\_EthSwt\_00395] ETHSWT\_E\_SYNCPORT2PHY**

Error Name: ETHSWT\_E\_SYNCPORT2PHY

<span id="page-89-1"></span>modes.

transceiver Mode.

Short Description: Ethernet switch port and the referenced Ethernet transceiver are in contradicting

Long Description: While getting the Ethernet switch port mode, the Ethernet switch driver detected

90 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

an inconsistent state between Ethernet switch port and the referenced Ethernet

Fail When getting the Ethernet switch port

Pass When getting the Ethernet switch port

status

to DEM.

status

to DEM.

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-20-4)

Recommended DTC: N/A

Secondary Parameters: N/A Time Required: N/A Monitor Frequency N/A MIL illumination: N/A

Detection Criteria:

d

c

<span id="page-90-0"></span>**8 API specification**

This chapter lists all types included from the following files:

*Module Header File Imported Type* Comtype ComStackTypes.h TimeStampType (draft) Dem Rte\_Dem\_Type.h Dem\_EventIdType

<span id="page-90-2"></span>**[SWS\_EthSwt\_00002] Definition of imported datatypes of module EthSwt** d

Rte\_Dem\_Type.h Dem\_EventStatusType Eth\_GeneralTypes.h Eth\_BufIdxType Eth\_GeneralTypes.h Eth\_CounterType Eth\_GeneralTypes.h Eth\_DataType Eth\_GeneralTypes.h Eth\_MacVlanType Eth\_GeneralTypes.h Eth\_ModeType Eth\_GeneralTypes.h Eth\_RxStatsType

Eth\_GeneralTypes.h Eth\_StreamStatisticCounterType Eth\_GeneralTypes.h Eth\_TxErrorCounterValuesType

Eth\_GeneralTypes.h EthTrcv\_PhyLoopbackModeType Eth\_GeneralTypes.h EthTrcv\_PhyTestModeType Eth\_GeneralTypes.h EthTrcv\_PhyTxModeType

Eth\_GeneralTypes.h EthTrcv\_WakeupReasonType Mka.h Mka\_ConfidentialityOffsetType (draft) Mka.h Mka\_MacSecConfigType (draft) Mka.h Mka\_SakKeyPtrType (draft) Mka.h Mka\_Stats\_Rx\_ScType (draft) Mka.h Mka\_Stats\_Rx\_SecYType (draft) Mka.h Mka\_Stats\_SecYType (draft) Mka.h Mka\_Stats\_Tx\_ScType (draft) Mka.h Mka\_Stats\_Tx\_SecYType (draft)

Mka.h Mka\_ValidateFramesType (draft)

5

91 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Rte\_NvM\_Type.h NvM\_BlockIdType Rte\_NvM\_Type.h NvM\_BlockRequestType

Spi.h Spi\_DataBufferType

Rte\_NvM\_Type.h NvM\_RequestResultType Spi.h Spi\_AsyncModeType Spi.h Spi\_ChannelType

Eth\_GeneralTypes.h Eth\_TxStatsType Eth\_GeneralTypes.h EthTrcv\_BaudRateType Eth\_GeneralTypes.h EthTrcv\_CableDiagResultType Eth\_GeneralTypes.h EthTrcv\_DuplexModeType Eth\_GeneralTypes.h EthTrcv\_LinkStateType

<span id="page-90-1"></span>**8.1 Imported types**

Eth

EthTrcv

Mka

NvM

Spi

4

ETHSWT\_STATE\_UNINIT 0x00 Switch is not yet configured ETHSWT\_STATE\_INIT 0x01 Switch driver is initialized

ETHSWT\_STATE\_ACTIVE 0x03 Switch is active *Description* Status supervision used for Development Error Detection. The state shall be available for

<span id="page-91-7"></span>5

92 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-91-9"></span><span id="page-91-8"></span><span id="page-91-6"></span><span id="page-91-5"></span>0x02 Port initialization is completed

Spi.h Spi\_NumberOfDataType Spi.h Spi\_SequenceType

Std\_Types.h Std\_VersionInfoType

<span id="page-91-4"></span>**[SWS\_EthSwt\_00123] Definition of datatype EthSwt\_StateType**

<span id="page-91-3"></span>**[SWS\_EthSwt\_00165] Definition of datatype EthSwt\_ConfigType**

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

c

d

c

d

*Range*

<span id="page-91-0"></span>**8.2 Type definitions**

<span id="page-91-1"></span>**8.2.1 EthSwt\_StateType**

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-20-7)

ETHSWT\_STATE\_ PORTINIT\_COMPLETED

debugging.

*Name* EthSwt\_StateType *Kind* Enumeration

*Available via* Eth\_GeneralTypes.h

<span id="page-91-2"></span>**8.2.2 EthSwt\_ConfigType**

*Upstream requirements:* [SRS\\_BSW\\_00395](#page-20-8)

*Name* EthSwt\_ConfigType

*Elements* implementation specific

*Kind* Structure

<span id="page-92-5"></span>– If hardware learning disabled, the switch must not learn new MAC addresses

– If hardware learning enabled, the switch learns new MAC addresses

– If software learning enabled, the hardware

host CPU

learning is disabled and the switch forwards packets with an unknown source address to a

4

<span id="page-92-2"></span>**[SWS\_EthSwt\_00227] Definition of datatype EthSwt\_MacLearningType**

<span id="page-92-3"></span>**[SWS\_EthSwt\_91002] Definition of datatype EthSwt\_MgmtInfoType**

*Type* – *Comment* – *Description* Implementation specific structure of the post build configuration.

*Available via* EthSwt.h

<span id="page-92-0"></span>**8.2.3 EthSwt\_MacLearningType**

*Upstream requirements:* [SRS\\_Eth\\_00087](#page-20-2)

*Name* EthSwt\_MacLearningType

ETHSWT\_ MACLEARNING\_ HWDISABLED

ETHSWT\_ MACLEARNING\_ HWENABLED

ETHSWT\_ MACLEARNING\_ SWENABLED

*Description* The interpretation of this value

*Available via* Eth\_GeneralTypes.h

<span id="page-92-1"></span>**8.2.4 EthSwt\_MgmtInfoType**

*Upstream requirements:* [SRS\\_Eth\\_00125](#page-22-5)

*Name* EthSwt\_MgmtInfoType

SwitchIdx

*Type* uint8

*Comment* Switch index

<span id="page-92-4"></span>5

93 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Kind* Structure

*Kind* Enumeration

c

d

c

d

*Elements*

*Range*

4

SwitchPortIdx

*Available via* Eth\_GeneralTypes.h

<span id="page-93-0"></span>**8.2.5 EthSwt\_PortMirrorCfgType**

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Name* EthSwt\_PortMirrorCfgType

srcMacAddrFilter

dstMacAddrFilter

VlanIdFilter

*Type* Array of uint8

*Type* Array of uint8

*Size* 6

*Size* 6

*Type* uint16

*Type* uint8

*Type* uint8

TrafficDirectionIngressBitMask

*Type* uint32

MirroringPacketDivider

MirroringMode

*Kind* Structure

c

d

*Elements*

*Type* uint8

*Comment* Port index of the switch

*Description* Type for holding the management information received/transmitted on Switches (ports).

<span id="page-93-1"></span>**[SWS\_EthSwt\_91017] Definition of datatype EthSwt\_PortMirrorCfgType**

*Comment* Specifies the source MAC address

*Comment* Specifies the destination MAC address

tagging

5

94 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-93-2"></span>[0..255,0..255,0..255,0..255,0..255,0..255] that should be mirrored. If set to 0,0,0,0,0,0, no source MAC address filtering shall take place.

[0..255,0..255,0..255,0..255,0..255,0..255] that should be mirrored. If set to 0,0,0,0,0,0, no destination MAC address filtering shall take place.

MirroringPacketDivider = 2 means every second frames is mirrored

No VLAN retagging; 0x01 == VLAN retagging; 0x02 == VLAN Double

*Comment* Specifies the VLAN address 0..4094 that should be mirrored. If set to 65535, no VLAN filtering shall take place.

*Comment* Divider if only a subset of received frames should be mirrored. E.g.

*Comment* specifies the mode how the mirrored traffic should be tagged : 0x00 ==

be mirrored. The bit mask is calculated depending of the values of Eth SwtPortIdx. (e.g. set EthSwtPortIdx == 2 => TrafficDirectionIngressBit Mask = 0b0000 0000 0000 0000 0000 0000 0000 0100). 0b0 == enable ingress port mirroring 0b1 == disable ingress port mirroring Example: TrafficDirectionIngressBitMask = 0b0000 0000 0000 0000 0000 0000 0000 0100 => Ingress traffic mirroring is enabled of

be mirrored. The bit mask is calculated depending of the values of Eth SwtPortIdx. (e.g. set EthSwtPortIdx == 2 => TrafficDirectionEgressBit Mask = 0b0000 0000 0000 0000 0000 0000 0000 0100). 0b0 == enable egress port mirroring 0b1 == disable egress port mirroring Example: TrafficDirectionEgressBitMask = 0b0000 0000 0000 0000 0000 0000 0000 0001 => Egress traffic mirroring is enabled of

if MirroringMode is set to 0x01 (VLAN re-tagging). If the value is set to 65535, the value shall be ignored, because the VLAN address for re-tagging is provided by the Ethernet switch configuration

double-tagging if MirroringMode is set to 0x02 (VLAN double tagging). If the value is set to 65535, the value shall be ignored, because the VLAN address for double tagging is provided by the Ethernet switch

4

TrafficDirectionEgressBitMask *Type* uint32

*Type* uint8

*Type* uint16

*Type* uint16

CapturePortIdx

ReTaggingVlanId

DoubleTaggingVlanId

*Available via* Eth\_GeneralTypes.h

c

*Comment* Specifies the bit mask of Ethernet switch ingress port traffic direction to

Ethernet switch port with EthSwtPortIdx=2

*Comment* Specifies the bit mask of Ethernet switch egress port traffic direction to

Ethernet switch port with EthSwtPortIdx=0

*Comment* Specifies the Ethernet switch port which capture the mirrored traffic

*Comment* Specifies the VLAN address 0..4094 which shall be used for re-tagging

switch. The configuration is written to the Ethernet switch driver by calling EthSwt\_WritePortMirror

*Comment* Specifies the VLAN address 0..4094 which shall be used for

configuration *Description* The EthSwt\_PortMirrorCfgType specify the port mirror configuration which is set up per Ethernet

95 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Configuration. One port mirror configuration is maintained per Ethernet Switch.

<span id="page-95-0"></span>**8.2.6 EthSwt\_PortMirrorStateType**

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Name* EthSwt\_PortMirrorStateType

PORT\_MIRRORING\_

PORT\_MIRRORING\_

configuration per Ethernet switch.

DISABLED

ENABLED

*Kind* Enumeration

*Available via* Eth\_GeneralTypes.h

<span id="page-95-1"></span>**8.2.7 EthSwt\_ReturnType**

*Range* ETHSWT\_PORT\_

*Available via* Eth\_GeneralTypes.h

MIRRORING\_

SUPPORTED

<span id="page-95-3"></span>CONFIGURATION\_NOT\_

d

c

d

c

<span id="page-95-2"></span>**[SWS\_EthSwt\_91020] Definition of datatype EthSwt\_PortMirrorStateType**

*Description* Type to request or obtain the port mirroring state (enable/disable) for a particular port mirror

<span id="page-95-5"></span>**[SWS\_EthSwt\_91033] Definition of Std\_ReturnType-extension for module EthSwt**

*Description* Overlayed return value of Std\_ReturnType for Ethernet switch driver API EthSwt\_WritePortMirror

96 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

configuration are not accessible by the Ethernet switch driver)

Configuration, if the port mirroring configuration is not supported by Ethernet switch driver or by the Ethernet switch hardware (e.g. the configured mirrored traffic direction (see SWS\_EthSwt\_91017 "TrafficDirectionIngressBitMask" and "TrafficDirectionEgressBitMask") for ingress and egress traffic of the same port is not supported, or the addressed Ethernet switch ports within the port mirror

<span id="page-95-4"></span>0x01 port mirroring enabled

0x02 port mirroring configuration is not

hardware

supported by Ethernet switch driver or by the Ethernet switch

*Range* 0x00 port mirroring disabled

0x01 Object used and EthSwt collects needed data

0x02 Object used and the upper layer does calculations

<span id="page-96-0"></span>**8.2.8 EthSwt\_MgmtOwner**

*Name* EthSwt\_MgmtOwner *Kind* Enumeration

*Available via* Eth\_GeneralTypes.h

<span id="page-96-1"></span>**8.2.9 EthSwt\_Mgmt\_ObjectType**

*Name* EthSwt\_MgmtObjectType

<span id="page-96-3"></span>Validation

IngressTimestamp

EgressTimestamp

MgmtInfo

Ownership

*Available via* Eth\_GeneralTypes.h

*Kind* Structure

*Elements*

c

*Range*

c

<span id="page-96-4"></span>**[SWS\_EthSwt\_91035] Definition of datatype EthSwt\_MgmtOwner** d

<span id="page-96-2"></span>0x00 Object unused

ETHSWT\_MGMT\_OBJ\_

ETHSWT\_MGMT\_OBJ\_ OWNED\_BY\_ETHSWT

ETHSWT\_MGMT\_OBJ\_ OWNED\_BY\_UPPER\_

*Description* Holds information if upper layer or EthSwt is owner of mgmt\_obj.

<span id="page-96-5"></span>**[SWS\_EthSwt\_91037] Definition of datatype EthSwt\_MgmtObjectType** d

*Type* [EthSwt\\_MgmtObjectValidType](#page-97-2)

*Type* TimeStampType

*Type* TimeStampType

*Type* [EthSwt\\_MgmtInfoType](#page-92-4)

*Type* [EthSwt\\_MgmtOwner](#page-96-2)

*Comment* The ownership of MgmtObj.

*Comment* The validation information for the mgmt\_obj.

*Comment* The ingress timestamp value out of the switch.

*Comment* The egress timestamp value out of the switch.

*Description* Provides information about all struct member elements. The ownership gives information whether EthSwt has finished its activities in providing all struct member elements.

97 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Comment* Received/Transmitted Management information of the switches.

UNUSED

LAYER

**[SWS\_EthSwt\_00433]** dA MgmtObject is just allowed to be owned between EthSwt and only one <UPPER\_LAYER>. The structure element can be identified unambiguously using the DataPtr in Rx- and BufIdx in Tx-context, because both elements are

<span id="page-97-3"></span>**[SWS\_EthSwt\_91036] Definition of datatype EthSwt\_MgmtObjectValidType** d

*Comment* IngressTimestampValid shall be set to E\_NOT\_OK if ingress timestamp is not available

*Comment* EgressTimestampValid shall be set to E\_NOT\_OK if ingress timestamp is not available.

available(e.g. timeout). *Description* Will be set from EthSwt and marks EthSwt\_MgmtObject as valid or not. So the upper layer will be

98 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Comment* MgmtInfoValid shall be set to E\_NOT\_OK if ingress timestamp is not

definitively unique within the RxIndication() / TxConfirmation() context.c

<span id="page-97-0"></span>**8.2.10 EthSwt\_MgmtObjectValidType**

*Name* EthSwt\_MgmtObjectValidType

<span id="page-97-2"></span>IngressTimestampValid

EgressTimestampValid

MgmtInfoValid

*Available via* Eth\_GeneralTypes.h

<span id="page-97-1"></span>**8.3 Function definitions**

*Type* Std\_ReturnType

*Type* Std\_ReturnType

*Type* Std\_ReturnType

able to detect inconsistencies.

This is a list of functions provided for upper layer modules.

*Kind* Structure

*Elements*

c

<span id="page-98-0"></span>**8.3.1 EthSwt\_Init**

d

c

<span id="page-98-1"></span>**[SWS\_EthSwt\_00006] Definition of API function EthSwt\_Init**

<span id="page-98-6"></span>[const EthSwt\\_ConfigType\\*](#page-91-7) CfgPtr

*Parameters (in)* CfgPtr Points to the implementation specific structure

dThe function [EthSwt\\_Init](#page-98-6) shall store the access to the configuration structure for

dThe function [EthSwt\\_Init](#page-98-6) shall change the state of all switches controlled by this

dThe EthSwt shall check for enabled port mirror configuration. The enabled port mirror configuration shall be activated by reconfiguring the Ethernet switch hardware accord-

dIf the PortMirrorState is set to 0x01 (port mirroring enabled), then the stored port mirror configuration for the given Ethernet switch shall be written to hardware registers

99 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

ing to the port mirror configuration, before frame forwarding is being enabled.c

Switch Driver from [ETHSWT\\_STATE\\_UNINIT](#page-91-8) to [ETHSWT\\_STATE\\_INIT](#page-91-9).c

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-19-8)

*Syntax* void EthSwt\_Init (

<span id="page-98-7"></span>)

*Description* Initializes the Ethernet Switch Driver

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-19-8)

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-19-8)

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

of the given Ethernet switch and enable port mirroring.c

*Service Name* EthSwt\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthSwt.h

<span id="page-98-2"></span>**[SWS\_EthSwt\_00007]**

subsequent API calls.c

<span id="page-98-3"></span>**[SWS\_EthSwt\_00008]**

<span id="page-98-4"></span>**[SWS\_EthSwt\_00421]**

<span id="page-98-5"></span>**[SWS\_EthSwt\_00422]**

**[SWS\_EthSwt\_00423]** dIf the PortMirrorState is set to 0x00 (port mirroring disabled) the corresponding hardware registers of the given Ethernet switch shall be reset (to the

dAfter initialization of the Ethernet switch within the [EthSwt\\_BackgroundTask](#page-173-6), the Ethernet switch shall enter an inactive or low power mode if [EthSwtLowPowerMod](#page-197-0)[eSupport](#page-197-0) is set to TRUE. If [EthSwtLowPowerModeSupport](#page-197-0) is not defined or set to

Note: The execution of this function may take a long time (e.g. port structure, VLAN configuration, internal Ethernet switch engine ... a.s.o.) and therefore cannot be called by EcuM or BswM. Instead it should be called e.g. by a background task (see [Eth-](#page-173-6)

**[SWS\_EthSwt\_00374]** dAll Ethernet switch HW ports which are not configured as a EthSwtPort shall be switched off during initialization. This Ethernet switch HW ports

**[SWS\_EthSwt\_00375]** dAll EthSwtPorts shall be set to ETH\_MODE\_DOWN during ini-

dThe function [EthSwt\\_Init](#page-98-6) shall check the access to the Ethernet Switch hardware, i.e. by trying to read or write registers during the configuration of the switch. If the access to the registers fails, the function shall raise the extended production error

**Note:** Access to the Ethernet Switch hardware is device dependent, e.g. access

100 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

HW's default values) and the port mirroring shall be disabled.c

FALSE the Ethernet switch shall enter an active state.c

<span id="page-99-0"></span>**[SWS\_EthSwt\_00011]**

[Swt\\_BackgroundTask](#page-173-6)).

<span id="page-99-1"></span>**[SWS\_EthSwt\_00016]**

tialization.c

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-19-8)

shall never be switched on during runtimec

*Upstream requirements:* [SRS\\_BSW\\_00386](#page-20-5)

[ETHSWT\\_E\\_ACCESS](#page-88-5) and return E\_NOT\_OK.c

through the Ethernet Controller Mii, access through SPI, ... etc.

<span id="page-100-0"></span>**8.3.2 EthSwt\_SetSwitchPortMode**

*Upstream requirements:* [SRS\\_Eth\\_00118](#page-21-2)

*Service Name* EthSwt\_SetSwitchPortMode

<span id="page-100-3"></span>)

*Return value* Std\_ReturnType E\_OK: success

*Description* Enables/disables the indexed switch port

ally be called with the corresponding transceiver mode.c

for reduction of power consumption, if it is possible.c

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_Eth\\_00118](#page-21-2)

<span id="page-100-2"></span>**[SWS\_EthSwt\_00019]**

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_SetSwitchPortMode ( uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_ModeType PortMode

d

c

<span id="page-100-1"></span>**[SWS\_EthSwt\_00018] Definition of API function EthSwt\_SetSwitchPortMode**

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

PortMode ETH\_MODE\_DOWN: Disable the addressed Ethernet switch port at the given Ethernet switch

port at the given Ethernet switch

or ETHSWT\_STATE\_INIT.

dThe function [EthSwt\\_SetSwitchPortMode](#page-100-3) shall put the indexed port of the switch into the specified mode. If EthSwtPort references an EthTrcv then the function EthTrcv\_SetTransceiverMode of the Ethernet Transceiver Driver shall addition-

**[SWS\_EthSwt\_00396]** dWhen calling the function [EthSwt\\_SetSwitchPortMode](#page-100-3) with mode ETH\_MODE\_DOWN, the EthSwt shall disable the Ethernet switch port directly

**[SWS\_EthSwt\_00397]** dWhen calling the function [EthSwt\\_SetSwitchPortMode](#page-100-3), the function shall check the access to the Ethernet switch driver. If the check fails,

101 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

ETH\_MODE\_ACTIVE: Enable the addressed Ethernet switch

E\_NOT\_OK: The indexed switch port could not be set to Port Mode, or the function is called in state ETHSWT\_STATE\_UNINIT

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST: Enable the addressed Ethernet switch port at the given Ethernet switch and request to trigger a wake-up on the network. (This could be used e.g. for Ethernet hardware which is compatible with the OA TC10)

SwitchPortIdx Index of the port at the addressed switch

the function shall raise the extended production error [ETHSWT\\_E\\_ACCESS](#page-88-5) and return E\_NOT\_OK, otherwise pass the extended production error [ETHSWT\\_E\\_ACCESS](#page-88-5) and

dIf EthSwtPort does not references an EthTrcv, EthSwt shall indicate a mode of the port by the API EthIf\_SwitchPortModeIndication latest during the next [EthSwt\\_-](#page-173-5)

dThe function [EthSwt\\_SetSwitchPortMode](#page-100-3) shall be pre compile time configurable

dIf the switch is already in the requested mode E\_OK shall be returned and no devel-

<span id="page-101-3"></span>**[SWS\_EthSwt\_00025] Definition of API function EthSwt\_GetSwitchPortMode**

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

5

102 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Ethernet switch is disabled ETH\_MODE\_ACTIVE: The Ethernet

switch port of the given Ethernet switch is enabled

*Parameters (out)* SwitchModePtr ETH\_MODE\_DOWN: The Ethernet switch port of the given

On/Off by the configuration parameter: [EthSwtSetSwitchPortModeApi](#page-204-0).c

return E\_OK.c

<span id="page-101-4"></span>**[SWS\_EthSwt\_00398]**

<span id="page-101-1"></span>**[SWS\_EthSwt\_00022]**

<span id="page-101-2"></span>**[SWS\_EthSwt\_00023]**

d

opment error shall be raised.c

[MainFunction](#page-173-5).c

*Upstream requirements:* [SRS\\_Eth\\_00118](#page-21-2)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

*Upstream requirements:* [SRS\\_Eth\\_00118](#page-21-2)

<span id="page-101-0"></span>**8.3.3 EthSwt\_GetSwitchPortMode**

*Upstream requirements:* [SRS\\_Eth\\_00118](#page-21-2)

*Service Name* EthSwt\_GetSwitchPortMode

<span id="page-101-5"></span>)

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_GetSwitchPortMode ( uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_ModeType\* SwitchModePtr

E\_NOT\_OK: The mode of the indexed switch port could not be

ETHSWT\_STATE\_UNINIT or ETHSWT\_STATE\_INIT.

obtained, or the function is called in state

4

dThe function [EthSwt\\_GetSwitchPortMode](#page-101-5) shall read the mode of the indexed port of the switch. If EthSwtPort references an EthTrcv then the function shall additionally call the corresponding function EthTrcv\_GetTransceiverMode of the Ethernet

**[SWS\_EthSwt\_00439]** dThe function shall report the active mode always as ETH\_MODE\_ACTIVE, even though the previous requested (via [EthSwt\\_SetSwitch-](#page-100-3)

**[SWS\_EthSwt\_00399]** dIf the obtained modes of the EthSwtPort and the EthTrcv are not aligned, the function [EthSwt\\_GetSwitchPortMode](#page-101-5) shall raise the extended pro-

If EthTrcv\_GetTransceiverMode returns E\_NOT\_OK, the [EthSwt\\_GetSwitch-](#page-101-5)

**[SWS\_EthSwt\_00400]** dIf the function [EthSwt\\_GetSwitchPortMode](#page-101-5) is called, the function shall check the access to the Ethernet Switch Driver. If the check fails, the function shall raise the extended production error [ETHSWT\\_E\\_ACCESS](#page-88-5) and return E\_NOT\_OK, otherwise pass the production error [ETHSWT\\_E\\_ACCESS](#page-88-5) and return

dThe function [EthSwt\\_GetSwitchPortMode](#page-101-5) shall be pre compile time configurable

103 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

On/Off by the configuration parameter: [EthSwtGetSwitchPortModeApi](#page-194-0).c

[PortMode](#page-100-3)) mode was ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST.c

duction error [ETHSWT\\_E\\_SYNCPORT2PHY](#page-89-1) and return E\_NOT\_OK.

[PortMode](#page-101-5) shall also return E\_NOT\_OK without raising an error.c

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the mode of the indexed switch port

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_Eth\\_00118](#page-21-2)

<span id="page-102-1"></span>**[SWS\_EthSwt\_00026]**

Transceiver Driver.c

E\_OK.c

<span id="page-102-0"></span>**[SWS\_EthSwt\_00029]**

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

c

E\_NOT\_OK: Automatic negotiation could not be started for the indexed switch port, or the function is called in state ETHSWT\_STATE\_UNINIT or ETHSWT\_STATE\_INIT.

<span id="page-103-0"></span>**8.3.4 EthSwt\_StartSwitchPortAutoNegotiation**

*Service Name* EthSwt\_StartSwitchPortAutoNegotiation

*Return value* Std\_ReturnType E\_OK: success

*Description* Starts the auto-negotiation of the indexed switch port

)

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_Eth\\_00087](#page-20-2)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-103-3"></span>**[SWS\_EthSwt\_00032]**

<span id="page-103-1"></span>**[SWS\_EthSwt\_00035]**

[tAutoNegotiationApi](#page-204-1).c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Upstream requirements:* [SRS\\_Eth\\_00087](#page-20-2)

**gotiation**

d

c

<span id="page-103-2"></span>**[SWS\_EthSwt\_00031] Definition of API function EthSwt\_StartSwitchPortAutoNe-**

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

dThe function [EthSwt\\_StartSwitchPortAutoNegotiation](#page-103-4) shall restart the automatic negotiation of the used transmission parameters of the referenced Ethernet

dThe function [EthSwt\\_StartSwitchPortAutoNegotiation](#page-103-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtStartSwitchPor-](#page-204-1)

104 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

transceiver driver by calling the function EthTrcv\_StartAutoNegotiation.c

*Syntax* Std\_ReturnType EthSwt\_StartSwitchPortAutoNegotiation (

<span id="page-103-4"></span>uint8 SwitchIdx, uint8 SwitchPortIdx

E\_NOT\_OK: request to check for a wake-up is not accepted

switch ports which reference an EthTrcv. For those Ethernet switch ports the call is forwarded to the referenced EthTrcv. The function could be called in context of an interrupt service routine or

Note: Interrupt service routine consuming time has to be considered, since all EthSwtPorts of the maintained Ethernet switches has to be checked. Therefore the call is forwarded to the referred EthTrcv where the request to check for wake-up is stored. The check of the Ethernet

hardware is done asynchronously in the context of the EthTrcv\_MainFunction.

<span id="page-104-0"></span>**8.3.5 EthSwt\_CheckWakeup**

d

c

*Upstream requirements:* [SRS\\_Eth\\_00118](#page-21-2)

*Service Name* EthSwt\_CheckWakeup

*Service ID [hex]* 0x4c

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_Eth\\_00118](#page-21-2)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-104-2"></span>**[SWS\_EthSwt\_00440]**

<span id="page-104-1"></span>**[SWS\_EthSwt\_00441]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-104-4"></span>)

*Syntax* Std\_ReturnType EthSwt\_CheckWakeup ( uint8 SwitchIdx

on task level

Ethernet switch ports, which reference an EthTrcv.c

by the configuration parameter: [EthSwtCheckWakeupApi](#page-185-0)c

<span id="page-104-3"></span>**[SWS\_EthSwt\_91003] Definition of API function EthSwt\_CheckWakeup**

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

*Description* API is called by EthIf. The Ethernet switch driver request to check for a wake-up at all Ethernet

dThe function [EthSwt\\_CheckWakeup](#page-104-4) shall iterate over the Ethernet switch ports of the indexed Ethernet switch and forward the call to EthTrcv\_CheckWakeup for those

dThe function [EthSwt\\_CheckWakeup](#page-104-4) shall be pre compile time configurable On/Off

105 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Return value* Std\_ReturnType E\_OK: request to check for a wake-up is accepted

<span id="page-105-0"></span>**8.3.6 EthSwt\_GetSwitchPortWakeupReason**

*Service Name* EthSwt\_GetSwitchPortWakeupReason

)

*Service ID [hex]* 0x4b

*Parameters (inout)* None

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_Eth\\_00107](#page-20-9)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-105-2"></span>**[SWS\_EthSwt\_00442]**

<span id="page-105-1"></span>**[SWS\_EthSwt\_00443]**

[upReasonApi](#page-194-1)c

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType EthSwt\_GetSwitchPortWakeupReason ( uint8 SwitchIdx, uint8 SwitchPortIdx,

EthTrcv\_WakeupReasonType\* Reason

*Upstream requirements:* [SRS\\_Eth\\_00107](#page-20-9)

**Reason**

d

c

<span id="page-105-3"></span>**[SWS\_EthSwt\_91040] Definition of API function EthSwt\_GetSwitchPortWakeup**

SwitchIdx Index of the Ethernet switch within the context of the Ethernet

detected by the Ethernet switch port

E\_NOT\_OK: Ethernet switch port wake up reason request has not

SwitchPortIdx Index of the Ethernet switch port index in the context of the Ethernet switch driver

<span id="page-105-4"></span>Switch driver

been accepted.

been accepted.

*Description* This function obtains the wake up reasons of the the indexed Ethernet switch port by calling Eth

dThe function [EthSwt\\_GetSwitchPortWakeupReason](#page-105-4) shall read the current wakeup reason of the indexed Ethernet switch port by forwarding the call to EthTrcv\_- GetBusWuReason of the referenced EthTrcv. If the indexed Ethernet switch port has

dThe function [EthSwt\\_GetSwitchPortWakeupReason](#page-105-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetSwitchPortWake-](#page-194-1)

106 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

no reference to an EthTrcv, the function shall return E\_NOT\_OK.c

*Parameters (out)* Reason Pointer to structure of least recent wakeup event, which was

*Return value* Std\_ReturnType E\_OK: Ethernet switch port wake up reason request has

Trcv\_GetBusWuReason(...) of the referenced EthTrcv

ETHTRCV\_LINK\_STATE\_ACTIVE: Switch port is connected

E\_NOT\_OK: Link state of the indexed switch port could not be

ETHSWT\_STATE\_UNINIT or ETHSWT\_STATE\_INIT.

obtained, or the function is called in state

<span id="page-106-0"></span>**8.3.7 EthSwt\_GetLinkState**

d

c

c

*Upstream requirements:* [SRS\\_Eth\\_00119](#page-21-3)

*Service Name* EthSwt\_GetLinkState

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Available via* EthSwt.h

<span id="page-106-1"></span>**[SWS\_EthSwt\_00038]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType EthSwt\_GetLinkState ( uint8 SwitchIdx, uint8 SwitchPortIdx,

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the link state of the indexed switch port

*Upstream requirements:* [SRS\\_Eth\\_00118,](#page-21-2) [SRS\\_Eth\\_00119](#page-21-3)

state which is derived from the current mode:

ETHTRCV\_LINK\_STATE\_ACTIVE shall be returned

ETHTRCV\_LINK\_STATE\_DOWN shall be returned

<span id="page-106-2"></span>**[SWS\_EthSwt\_00037] Definition of API function EthSwt\_GetLinkState**

<span id="page-106-3"></span>EthTrcv\_LinkStateType\* LinkStatePtr

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

*Parameters (out)* LinkStatePtr ETHTRCV\_LINK\_STATE\_DOWN: Switch port is disconnected

dThe function [EthSwt\\_GetLinkState](#page-106-3) shall read the current (link) state of the indexed switch port. If the indexed Ethernet port references an Ethernet transceiver, the link state shall be obtained by calling the function EthTrcv\_GetLinkState of the Ethernet Transceiver Driver. If the indexed Ethernet Switch port does not reference an Ethernet transceiver, the state shall be obtained from the MAC interface of the Switch port. If the MAC interface is not able to provide a link state (e.g. Ethernet hardware does not support a link state of the MAC interface), the API shall return the following

• If the current mode of the indexed switch port is ETH\_MODE\_ACTIVE, then

• If the current mode of the indexed switch port is ETH\_MODE\_DOWN, then

107 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-107-1"></span>**[SWS\_EthSwt\_00042]**

<span id="page-107-0"></span>**8.3.8 EthSwt\_GetBaudRate**

d

c

*Upstream requirements:* [SRS\\_Eth\\_00118](#page-21-2)

*Service Name* EthSwt\_GetBaudRate

*Service ID [hex]* 0x07

*Parameters (inout)* None

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_Eth\\_00118](#page-21-2)

<span id="page-107-3"></span>**[SWS\_EthSwt\_00045]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType EthSwt\_GetBaudRate ( uint8 SwitchIdx, uint8 SwitchPortIdx,

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the baud rate of the indexed switch port

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

by the configuration parameter: [EthSwtGetLinkStateApi](#page-190-0).c

dThe function [EthSwt\\_GetLinkState](#page-106-3) shall be pre compile time configurable On/Off

<span id="page-107-2"></span>**[SWS\_EthSwt\_00044] Definition of API function EthSwt\_GetBaudRate**

<span id="page-107-4"></span>EthTrcv\_BaudRateType\* BaudRatePtr

*Parameters (out)* BaudRatePtr ETHTRCV\_BAUD\_RATE\_10MBIT: 10MBit connection

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

dThe function [EthSwt\\_GetBaudRate](#page-107-4) shall read the current baud rate of the indexed switch port. If the indexed Ethernet port reference an Ethernet transceiver, the baud rate shall be obtained by the function EthTrcv\_GetBaudRate of the Ethernet Transceiver Driver. If the indexed Ethernet Switch port does not reference an Ethernet transceiver, the baud rate shall be obtained from the MAC interface of the Switch port.c

108 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

ETHTRCV\_BAUD\_RATE\_100MBIT: 100MBit connection ETHTRCV\_BAUD\_RATE\_1000MBIT: 1000MBit connection ETHTRCV\_BAUD\_RATE\_2500MBIT: 2500MBit connection

E\_NOT\_OK: Baud rate of the indexed switch port could not be

ETHSWT\_STATE\_UNINIT or ETHSWT\_STATE\_INIT.

obtained, or the function is called in state

<span id="page-108-1"></span>**[SWS\_EthSwt\_00049]**

d

c

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-108-0"></span>**8.3.9 EthSwt\_GetDuplexMode**

*Upstream requirements:* [SRS\\_Eth\\_00118](#page-21-2)

*Service Name* EthSwt\_GetDuplexMode

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_Eth\\_00118](#page-21-2)

<span id="page-108-3"></span>**[SWS\_EthSwt\_00052]**

the Switch port.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType EthSwt\_GetDuplexMode ( uint8 SwitchIdx, uint8 SwitchPortIdx,

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the duplex mode of the indexed switch port

by the configuration parameter: [EthSwtGetBaudRateApi](#page-188-0).c

dThe function [EthSwt\\_GetBaudRate](#page-107-4) shall be pre compile time configurable On/Off

<span id="page-108-2"></span>**[SWS\_EthSwt\_00051] Definition of API function EthSwt\_GetDuplexMode**

<span id="page-108-4"></span>EthTrcv\_DuplexModeType\* DuplexModePtr

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

dThe function [EthSwt\\_GetDuplexMode](#page-108-4) shall read the current duplex mode of the indexed switch port. If the indexed Ethernet port reference an Ethernet transceiver, the duplex mode shall be obtained by calling the function EthTrcv\_GetDuplexMode of the Ethernet Transceiver Driver. If the indexed Ethernet Switch port does not reference an Ethernet transceiver, the duplex mode shall be obtained from the MAC interface of

109 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

ETHTRCV\_DUPLEXMODE\_FULL: full duplex connection

ETHSWT\_STATE\_UNINIT or ETHSWT\_STATE\_INIT.

obtained, or the function is called in state

E\_NOT\_OK: duplex mode of the indexed switch port could not be

*Parameters (out)* DuplexModePtr ETHTRCV\_DUPLEX\_MODE\_HALF: half duplex connections

<span id="page-109-1"></span>**[SWS\_EthSwt\_00056]**

d

c

**[IVL](#page-213-2)**

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-109-0"></span>**8.3.10 EthSwt\_GetPortMacAddr**

*Service Name* EthSwt\_GetPortMacAddr

*Service ID [hex]* 0x09

*Parameters (inout)* None

*Available via* EthSwt.h

return with E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_Eth\\_00087](#page-20-2)

[IVL](#page-213-2) the presence of an VLAN-ID is needed.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Upstream requirements:* [SRS\\_Eth\\_00087,](#page-20-2) [SRS\\_Eth\\_00181](#page-22-1)

*Syntax* Std\_ReturnType EthSwt\_GetPortMacAddr ( uint8 SwitchIdx,

*Parameters (out)* PortIdxPtr Pointer to the port index

*Return value* Std\_ReturnType E\_OK: success

<span id="page-109-4"></span>const uint8\* MacAddrPtr, uint8\* PortIdxPtr

dThe function [EthSwt\\_GetDuplexMode](#page-108-4) shall be pre compile time configurable

On/Off by the configuration parameter: [EthSwtGetDuplexModeApi](#page-189-0).c

<span id="page-109-2"></span>**[SWS\_EthSwt\_00060] Definition of API function EthSwt\_GetPortMacAddr**

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

*Description* Obtains the port over which this MAC-address at the indexed switch can be reached. The result

<span id="page-109-3"></span>**[SWS\_EthSwt\_00448] Behaviour if [EthSwtMacAddressLearningMode](#page-213-0) is set to**

dif [EthSwtMacAddressLearningMode](#page-213-0) is set to [IVL](#page-213-2) then the EthSwt driver shall

Note: If [EthSwtMacAddressLearningMode](#page-213-0) is set to [IVL](#page-213-2), then the MAC-address to Ethernet switch port assignment is learned with respect to the according VLAN. With

110 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

port of this switch. If multiple ports were found the API returns E\_NOT\_OK.

MacAddrPtr MAC-address for which a switch port is searched over which the

E\_NOT\_OK: multiple ports were found

might be used for a DHCP-server which will need the port/MAC-resolution. If for the PortIdxPtr the maximal possible value (255) is returned the given MAC address cannot be reached via a

node with this MAC-address can be reached.

<span id="page-110-2"></span>**[SWS\_EthSwt\_00449] Behaviour if given MAC-address is available at exactly one**

dIf the given MAC-address is available at exact one Ethernet switch port, then the

<span id="page-110-3"></span>**[SWS\_EthSwt\_00511] Behaviour if given MAC-address is available at multiple**

dIf the given MAC-address is available at multiple Ethernet switch ports, then the Eth-

Note: If [EthSwtMacAddressLearningMode](#page-213-0) is set to [SVL](#page-213-1) and the MAC-address given with MacAddrPtr is a MAC multicast address, then the given MAC-address could be available at serveral Ethernet switch ports of the Ethernet switch addressed with

dThe function [EthSwt\\_GetPortMacAddr](#page-109-4) shall be pre compile time configurable

<span id="page-110-4"></span>**[SWS\_EthSwt\_91051] Definition of API function EthSwt\_GetPortMacAddrVlan**

*Parameters (in)* SwitchIdx Index of the Ethernet switch within the context of the Ethernet

111 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Switch Driver 5

On/Off by the configuration parameter: [EthSwtGetPortMacAddrApi](#page-191-0).c

EthSwt driver shall return the port index via PortIdxPtr and report E\_OK.c

**Ethernet port**

**Ethernet ports**

SwitchIdx.

d

<span id="page-110-1"></span>**[SWS\_EthSwt\_00230]**

*Upstream requirements:* [SRS\\_Eth\\_00087](#page-20-2)

*Upstream requirements:* [SRS\\_Eth\\_00087](#page-20-2)

Swt driver shall return with E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-110-0"></span>**8.3.11 EthSwt\_GetPortMacAddrVlan**

*Upstream requirements:* [SRS\\_Eth\\_00087](#page-20-2)

*Service Name* EthSwt\_GetPortMacAddrVlan

)

*Service ID [hex]* 0x60

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_GetPortMacAddrVlan ( uint8 SwitchIdx,

> <span id="page-110-5"></span>const uint8\* MacAddrPtr, const uint16\* VlanIdPtr, uint32\* PortBitMapPtr

requested MAC-address with respect to the given VLAN-ID is

E\_NOT\_OK: request could not be successfully finalized, due to several possible reasons (e.g. requested Ethernet switch addressed with switchIdx is not valid or inactive)

4

*Parameters (out)* PortBitMapPtr Returns a pointer to an Ethernet switch port bit map, where the

*Description* Obtains an Ethernet switch port bit map, where the given MAC-address with respect to the

PortIdx 0 is set; 0x8005 == EthSwitchPortIdx 0, 2 and 31 are set).

<span id="page-111-0"></span>**[SWS\_EthSwt\_00512] Behaviour if [EthSwtMacAddressLearningMode](#page-213-0) is set to**

dIf [EthSwtMacAddressLearningMode](#page-213-0) is set to [SVL](#page-213-1), then the EthSwt driver shall consider the given the MAC-address and ignore the given VLAN-ID to determine the

Note: If [EthSwtMacAddressLearningMode](#page-213-0) is set to [SVL](#page-213-1), the MAC-address to port

<span id="page-111-1"></span>**[SWS\_EthSwt\_00513] Behaviour if [EthSwtMacAddressLearningMode](#page-213-0) is set to**

dIf [EthSwtMacAddressLearningMode](#page-213-0) is set to [IVL](#page-213-2) and given VLAN-ID is set to a value in a range from 1 to 4095, then the EthSwt driver shall consider the given the MAC-address and the given VLAN-ID to determine the MAC-address to Ethernet port

<span id="page-111-2"></span>**[SWS\_EthSwt\_00514] Behaviour if [EthSwtMacAddressLearningMode](#page-213-0) is set to**

dIf [EthSwtMacAddressLearningMode](#page-213-0) is set to [IVL](#page-213-2) and given VLAN-ID is set to 0, then the EthSwt driver shall consider the given the MAC-address to determine the

112 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

MAC-address to Ethernet port assignment irrespective of the VLAN.c

assignment is shared across all VLANs and therefore the given VLAN is ignored.

**[IVL](#page-213-2) and VLAN-ID is set to value in a range from 1 to 4095**

available

*Parameters (inout)* None

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_Eth\\_00087](#page-20-2)

*Upstream requirements:* [SRS\\_Eth\\_00087](#page-20-2)

*Upstream requirements:* [SRS\\_Eth\\_00087](#page-20-2)

**[IVL](#page-213-2) and VLAN-ID is set to 0**

MAC-address to Ethernet port assignment.c

c

**[SVL](#page-213-1)**

assignment.c

*Return value* Std\_ReturnType E\_OK: success

MacAddrPtr MAC-address which is requested to look-up the assignment to an

given VLAN-ID is assigned to. The return argument PortBitMapPtr points to uint32 value which shall be handled as Ethernet switch port bit map. Each bit of the Ethernet switch port bit map represents an EthSwtPortIdx, where the least significant bit (bit 0) represents EthSwitchPortIdx 0 and most significant bit (bit 32) represents EthSwitchPortIdx 31 (e.g. 0x0001 == EthSwitch

Ethernet switch port

VlanIdPtr VlanId which is requested to look-up the assignment to an Ethernet switch port

<span id="page-112-1"></span>**[SWS\_EthSwt\_00515] Behaviour if [EthSwtMacAddressLearningMode](#page-213-0) is set to**

dIf [EthSwtMacAddressLearningMode](#page-213-0) is set to [IVL](#page-213-2) and given VLAN-ID is set to a

dThe function shall create a Ethernet switch port bit map addressed by PortBitMapPtr with respect to [\[SWS\\_EthSwt\\_00512\]](#page-111-0), [\[SWS\\_EthSwt\\_00513\]](#page-111-1) and [\[SWS\\_EthSwt\\_00514\]](#page-111-2), where the index of the affected EthSwtPorts are encoded in a 32bit data type. The least significant bit shall represent EthSwtPortIdx 0 and the

<span id="page-112-3"></span>**[SWS\_EthSwt\_00517] Behaviour for creation of Ethernet switch port bit map**

dIf the creation of the Ethernet switch port bit map was successful finalized and transfered to the location addressed with PortBitMapPtr, then the EthSwt driver shall return

<span id="page-112-4"></span>**[SWS\_EthSwt\_00518] Behaviour if Ethernet switch port bit map exceeds uint32**

dIf the resulting Ethernet switch port bit map exceeds the unit32 data type, then the

dThe function [EthSwt\\_GetPortMacAddrVlan](#page-110-5) shall be pre compile time configurable

113 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

On/Off by the configuration parameter: [EthSwtGetPortMacAddrVlanApi](#page-192-0).c

value greater that 4095, then the EthSwt driver shall return with E\_NOT\_OK.c

<span id="page-112-2"></span>**[SWS\_EthSwt\_00516] Creation of Ethernet switch port bit map**

**[IVL](#page-213-2) and VLAN-ID is set to a value greater than 4095**

most signification bit shall represent EthSwtPortIdx 31.c

*Upstream requirements:* [SRS\\_Eth\\_00087](#page-20-2)

*Upstream requirements:* [SRS\\_Eth\\_00087](#page-20-2)

*Upstream requirements:* [SRS\\_Eth\\_00087](#page-20-2)

*Upstream requirements:* [SRS\\_Eth\\_00087](#page-20-2)

EthSwt driver shall return with E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-112-0"></span>**[SWS\_EthSwt\_00519] compile configuration for API**

with E\_OK.c

**data type**

arlTable Out: Number of elements which are currently available in

switch consisting of a list of structs with MAC-address, VLAN-ID

E\_NOT\_OK: requested switchIdx is not valid or inactive

<span id="page-113-0"></span>**8.3.12 EthSwt\_GetArlTable**

*Service Name* EthSwt\_GetArlTable

*Service ID [hex]* 0x0a

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EthSwt.h

<span id="page-113-3"></span>**[SWS\_EthSwt\_00228]**

<span id="page-113-2"></span>**[SWS\_EthSwt\_00197]**

<span id="page-113-4"></span>**[SWS\_EthSwt\_00235]**

be used for the arlTableListPointer.c

elements.c

)

d

c

<span id="page-113-1"></span>**[SWS\_EthSwt\_00111] Definition of API function EthSwt\_GetArlTable**

<span id="page-113-5"></span>uint16\* numberOfElements,

Eth\_MacVlanType\* arlTableListPointer

*Parameters (in)* switchIdx Index of the switch within the context of the Ethernet Switch Driver *Parameters (inout)* numberOfElements In: Maximum number of elements which can be written into the

*Parameters (out)* arlTableListPointer Returns a pointer to the memory where the ARL table of the

*Description* Obtains the address resolution table of a switch and copies the list into a user provided buffer.

the cache. arlTableListPointer may be NULL\_PTR in this case.

dThe function [EthSwt\\_GetArlTable](#page-113-5) shall provide a list of structs with MAC-address,

dIf the numberOfElements is greater 0x00, the arlTableListPointer shall be filled with up to numberOfElements elements. numberOfElements shall return the number of copied

dThe [EthSwt\\_GetArlTable](#page-113-5) API shall return only the numberOfElements if the numberOfElements is set to 0x00. In this case no data will be copied and a NULLPTR can

114 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

the EthSwitch module.

and port shall be stored.

The function will copy all or numberOfElements into the output list. If input value of numberOf Elements is 0 the function will not copy any data but only return the number of valid entries in

*Upstream requirements:* [SRS\\_Eth\\_00087,](#page-20-2) [SRS\\_Eth\\_00181](#page-22-1)

*Syntax* Std\_ReturnType EthSwt\_GetArlTable ( uint8 switchIdx,

*Return value* Std\_ReturnType E\_OK: success

*Upstream requirements:* [SRS\\_Eth\\_00087,](#page-20-2) [SRS\\_Eth\\_00181](#page-22-1)

*Upstream requirements:* [SRS\\_Eth\\_00087,](#page-20-2) [SRS\\_Eth\\_00181](#page-22-1)

*Upstream requirements:* [SRS\\_Eth\\_00087,](#page-20-2) [SRS\\_Eth\\_00181](#page-22-1)

VLAN-ID and port for the indexed switch.c

<span id="page-114-1"></span>**[SWS\_EthSwt\_00229]**

d

c

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-114-0"></span>**8.3.13 EthSwt\_GetCounterValues**

*Upstream requirements:* [SRS\\_Eth\\_00128](#page-22-7)

*Service Name* EthSwt\_GetCounterValues

<span id="page-114-4"></span>)

*Return value* Std\_ReturnType E\_OK: success

*Service ID [hex]* 0x0c

*Parameters (inout)* None

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_Eth\\_00128](#page-22-7)

<span id="page-114-2"></span>**[SWS\_EthSwt\_00106]**

terType.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

by the configuration parameter: [EthSwtGetArlTableApi](#page-187-0).c

*Syntax* Std\_ReturnType EthSwt\_GetCounterValues ( uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_CounterType\* CounterPtr

dThe function [EthSwt\\_GetArlTable](#page-113-5) shall be pre compile time configurable On/Off

<span id="page-114-3"></span>**[SWS\_EthSwt\_00231] Definition of API function EthSwt\_GetCounterValues**

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

*Parameters (out)* CounterPtr counter values according to IETF RFC 1757, RFC 1643 and RFC 2233.

*Description* Reads a list with drop counter values of the corresponding port of the switch. The meaning of

d [EthSwt\\_GetCounterValues](#page-114-4) shall read a list with drop counter values of the corresponding port of the switch. The meaning of these values is described at Eth\_Coun-

115 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

these values is described at Eth\_CounterType.

E\_NOT\_OK: counter values read failure

<span id="page-115-0"></span>**8.3.14 EthSwt\_GetRxStats**

d

c

*Upstream requirements:* [SRS\\_Eth\\_00128](#page-22-7)

*Service Name* EthSwt\_GetRxStats

*Service ID [hex]* 0x0d

*Parameters (inout)* None

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_Eth\\_00128](#page-22-7)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

the configuration parameter: [EthSwtGetRxStatsApi](#page-193-0).c

<span id="page-115-3"></span>**[SWS\_EthSwt\_00199]**

<span id="page-115-1"></span>**[SWS\_EthSwt\_00202]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType EthSwt\_GetRxStats (

*Return value* Std\_ReturnType E\_OK: success

are derived from the IETF RFC2819.

<span id="page-115-4"></span>uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_RxStatsType\* RxStats

<span id="page-115-2"></span>**[SWS\_EthSwt\_00198] Definition of API function EthSwt\_GetRxStats**

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

Monitoring Management Information Base)

E\_NOT\_OK: drop counter could not be obtained

*Parameters (out)* RxStats List of values according to IETF RFC 2819 (Remote Network

*Description* Returns a list of statistic counters defined with Eth\_RxTatsType. The majority of these Counters

d[EthSwt\\_GetRxStats](#page-115-4) shall return a list of statistic counters defined with Eth\_RxStatsType. The majority of these Counters are derived from the IETF RFC2819.c

dThe function [EthSwt\\_GetRxStats](#page-115-4) shall be pre compile time configurable On/Off by

116 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-116-0"></span>**8.3.15 EthSwt\_GetTxStats**

d

c

*Upstream requirements:* [SRS\\_Eth\\_00128](#page-22-7)

)

*Syntax* Std\_ReturnType EthSwt\_GetTxStats (

*Return value* Std\_ReturnType E\_OK: success

denote an invalid value, e.g. this counter is not available.c

the configuration parameter: [EthSwtGetTxStatsApi](#page-195-0).c

<span id="page-116-4"></span>uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_TxStatsType\* TxStats

*Service Name* EthSwt\_GetTxStats

*Service ID [hex]* 0x20

*Parameters (inout)* None

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_Eth\\_00128](#page-22-7)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-116-2"></span>**[SWS\_EthSwt\_00372]**

<span id="page-116-1"></span>**[SWS\_EthSwt\_00362]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-116-3"></span>**[SWS\_EthSwt\_91001] Definition of API function EthSwt\_GetTxStats**

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

*Description* Returns the list of Transmission Statistics out of IETF RFC1213 defined with Eth\_TxStatsType,

d[EthSwt\\_GetTxStats](#page-116-4) shall return the list of Transmission Statistics out of IETF RFC1213 defined with Eth\_TxStatsType, where the maximal possible value shall

dThe function [EthSwt\\_GetTxStats](#page-116-4) shall be pre compile time configurable On/Off by

117 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

E\_NOTOK: Tx-statistics could not be obtained

where the maximal possible value shall denote an invalid value, e.g. this counter is not available.

*Parameters (out)* TxStats List of values to read statistic values for transmission.

<span id="page-117-0"></span>**8.3.16 EthSwt\_GetTxErrorCounterValues**

*Service Name* EthSwt\_GetTxErrorCounterValues

)

*Return value* Std\_ReturnType E\_OK: success,

*Service ID [hex]* 0x21

*Parameters (inout)* None

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_Eth\\_00128](#page-22-7)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-117-2"></span>**[SWS\_EthSwt\_00373]**

counter is not available.c

<span id="page-117-1"></span>**[SWS\_EthSwt\_00370]**

[uesApi](#page-195-1).c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_GetTxErrorCounterValues ( uint8 SwitchIdx, uint8 SwitchPortIdx,

*Upstream requirements:* [SRS\\_Eth\\_00128](#page-22-7)

**ues**

d

c

<span id="page-117-3"></span>**[SWS\_EthSwt\_91000] Definition of API function EthSwt\_GetTxErrorCounterVal-**

<span id="page-117-4"></span>Eth\_TxErrorCounterValuesType\* TxStats

*Parameters (out)* TxStats List of values to read statistic error counter values for

value, e.g. this counter is not available.

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Drive SwitchPortIdx Index of the port at the addressed switch

*Description* Returns the list of Transmission Error Counters out of IETF RFC1213 and RFC1643 defined

d[EthSwt\\_GetTxErrorCounterValues](#page-117-4) returns the list of Transmission Error Counters out of IETF RFC1213 and RFC1643 defined with Eth\_TxErrorCounterValuesType, where the maximal possible value shall denote an invalid value, e.g. this

dThe function [EthSwt\\_GetTxErrorCounterValues](#page-117-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetTxErrorCounterVal-](#page-195-1)

118 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

transmission.

E\_NOTOK: Tx-statistics could not be obtained

with Eth\_TxErrorCounterValuesType, where the maximal possible value shall denote an invalid

<span id="page-118-0"></span>**8.3.17 EthSwt\_GetSwitchReg**

d

c

*Upstream requirements:* [SRS\\_Eth\\_00120](#page-21-4)

*Service Name* EthSwt\_GetSwitchReg

*Service ID [hex]* 0x0e

*Parameters (inout)* None

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_Eth\\_00120](#page-21-4)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-118-3"></span>**[SWS\_EthSwt\_00207]**

<span id="page-118-1"></span>**[SWS\_EthSwt\_00210]**

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-118-4"></span>)

*Syntax* Std\_ReturnType EthSwt\_GetSwitchReg ( uint8 SwitchIdx, uint32 page, uint32 register, uint32\* registerContent

<span id="page-118-2"></span>**[SWS\_EthSwt\_00206] Definition of API function EthSwt\_GetSwitchReg**

page Address of a register page

dThe function [EthSwt\\_GetSwitchReg](#page-118-4) shall read the content of a switch register.c

dThe function [EthSwt\\_GetSwitchReg](#page-118-4) shall be pre compile time configurable On/Off

119 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

register Address of a register

*Parameters (out)* registerContent Content of the addresses register

*Description* Generic API for reading the content of a switch register

by the configuration parameter: [EthSwtGetSwitchRegApi](#page-194-2).c

*Return value* Std\_ReturnType E\_OK: success

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

E\_NOT\_OK: drop counter could not be obtained

<span id="page-119-0"></span>**8.3.18 EthSwt\_SetSwitchReg**

d

c

*Upstream requirements:* [SRS\\_Eth\\_00120](#page-21-4)

*Service Name* EthSwt\_SetSwitchReg

*Service ID [hex]* 0x0f

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_Eth\\_00120](#page-21-4)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-119-3"></span>**[SWS\_EthSwt\_00212]**

<span id="page-119-1"></span>**[SWS\_EthSwt\_00215]**

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-119-4"></span>)

*Syntax* Std\_ReturnType EthSwt\_SetSwitchReg ( uint8 SwitchIdx, uint32 page, uint32 register, uint32 registerContent

*Return value* Std\_ReturnType E\_OK: success

*Description* Generic API for writing the content of a switch register

by the configuration parameter: [EthSwtSetSwitchRegApi](#page-204-2).c

<span id="page-119-2"></span>**[SWS\_EthSwt\_00211] Definition of API function EthSwt\_SetSwitchReg**

page Address of a register page register Address of a register

registerContent Content of the addresses register

dThe function [EthSwt\\_SetSwitchReg](#page-119-4) shall write the content to the switch register.c

dThe function [EthSwt\\_SetSwitchReg](#page-119-4) shall be pre compile time configurable On/Off

120 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

E\_NOT\_OK: drop counter could not be obtained

<span id="page-120-0"></span>**8.3.19 EthSwt\_ReadTrcvRegister**

*Upstream requirements:* [SRS\\_Eth\\_00120](#page-21-4)

*Service Name* EthSwt\_ReadTrcvRegister

<span id="page-120-4"></span>)

*Service ID [hex]* 0x10

*Parameters (inout)* None

*Available via* EthSwt.h

<span id="page-120-2"></span>**[SWS\_EthSwt\_00217]**

<span id="page-120-1"></span>**[SWS\_EthSwt\_00220]**

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_ReadTrcvRegister ( uint8 SwitchIdx, uint8 SwitchPortIdx, uint8 RegIdx, uint16\* RegValPtr

*Parameters (out)* RegValPtr Pointer to the register content

*Description* Generic API for reading the content of a transceiver register

*Return value* Std\_ReturnType E\_OK: success

*Upstream requirements:* [SRS\\_Eth\\_00118,](#page-21-2) [SRS\\_Eth\\_00120](#page-21-4)

ister through the MII or SPI of the indexed switch port.c

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

d

c

<span id="page-120-3"></span>**[SWS\_EthSwt\_00216] Definition of API function EthSwt\_ReadTrcvRegister**

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

E\_NOT\_OK: Content of the transceiver could not be obtained, or the function is called in state ETHSWT\_STATE\_UNINIT or

SwitchPortIdx Index of the port at the addressed switch

dThe function [EthSwt\\_ReadTrcvRegister](#page-120-4) shall read the specified transceiver reg-

dThe function [EthSwt\\_ReadTrcvRegister](#page-120-4) shall be pre compile time configurable

121 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

On/Off by the configuration parameter: [EthSwtReadTrcvRegisterApi](#page-201-0).c

ETHSWT\_STATE\_INIT.

RegIdx Index of the register

<span id="page-121-0"></span>**8.3.20 EthSwt\_WriteTrcvRegister**

*Upstream requirements:* [SRS\\_Eth\\_00120](#page-21-4)

*Service Name* EthSwt\_WriteTrcvRegister

<span id="page-121-4"></span>)

*Return value* Std\_ReturnType E\_OK: success

*Upstream requirements:* [SRS\\_Eth\\_00118,](#page-21-2) [SRS\\_Eth\\_00120](#page-21-4)

register through the MII or SPI of the indexed switch port.c

*Description* Generic API for writing the content of a transceiver register

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

<span id="page-121-2"></span>**[SWS\_EthSwt\_00222]**

<span id="page-121-1"></span>**[SWS\_EthSwt\_00225]**

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_WriteTrcvRegister ( uint8 SwitchIdx, uint8 SwitchPortIdx, uint8 RegIdx, uint16 RegVal

d

c

<span id="page-121-3"></span>**[SWS\_EthSwt\_00221] Definition of API function EthSwt\_WriteTrcvRegister**

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

E\_NOT\_OK: Content given by RegVal could not be written to the given register (RegIdx) of the transceiver, or the function is called in state ETHSWT\_STATE\_UNINIT or ETHSWT\_STATE\_INIT.

SwitchPortIdx Index of the port at the addressed switch

RegVal Content for the indexed register

dThe function [EthSwt\\_WriteTrcvRegister](#page-121-4) shall write the specified transceiver

dThe function [EthSwt\\_WriteTrcvRegister](#page-121-4) shall be pre compile time configurable

122 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

On/Off by the configuration parameter: [EthSwtWriteTrcvRegisterApi](#page-207-0).c

RegIdx Index of the register

<span id="page-122-0"></span>**8.3.21 EthSwt\_ReadMmd**

*Service ID [hex]* 0x61

*Parameters (inout)* None

*Available via* Eth.h

indexed switch port.c

parameter: [EthSwtReadMmdApi](#page-200-0).c

*Parameters (in)*

c

*Sync/Async* Synchronous

*Service Name* EthSwt\_ReadMmd

*Syntax* Std\_ReturnType EthSwt\_ReadMmd (

)

uint8 Mmd, uint16 RegIdx, uint16\* RegValPtr

<span id="page-122-1"></span>uint8 SwitchIdx, uint8 SwitchPortIdx,

*Reentrancy* Reentrant for different SwitchIdx, non reentrant for same SwitchIdx

*Return value* Std\_ReturnType E\_OK: Service accepted

*Description* Generic API for reading the content of a transceiver register

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

E\_NOT\_OK: Service denied

SwitchPortIdx Index of the port at the addressed switch

RegIdx Index of the transceiver register on the MII

<span id="page-122-2"></span>**[SWS\_EthSwt\_00560] EthSwt\_ReadMmd functionality** dThe function [EthSwt\\_-](#page-122-1) [ReadMmd](#page-122-1) shall read the specified transceiver register through the MII or SPI of the

<span id="page-122-3"></span>**[SWS\_EthSwt\_00561] Configuring EthSwt\_ReadMmd availability** dThe function [EthSwt\\_ReadMmd](#page-122-1) shall be precompile time configurable On/Off by the configuration

123 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Mmd MDIO Manageable Device

*Parameters (out)* RegValPtr Filled with the register content of the indexed register

<span id="page-122-4"></span>**[SWS\_EthSwt\_91052] Definition of API function EthSwt\_ReadMmd** d

<span id="page-123-0"></span>**8.3.22 EthSwt\_WriteMmd**

*Service ID [hex]* 0x62

*Parameters (inout)* None *Parameters (out)* None

*Available via* Eth.h

the indexed switch port.c

parameter: [EthSwtWriteMmdApi](#page-206-0).c

*Parameters (in)*

c

*Sync/Async* Synchronous

*Service Name* EthSwt\_WriteMmd

*Syntax* Std\_ReturnType EthSwt\_WriteMmd (

)

uint8 Mmd, uint16 RegIdx, uint16 RegVal

<span id="page-123-1"></span>uint8 SwitchIdx, uint8 SwitchPortIdx,

*Reentrancy* Reentrant for different SwitchIdx, non reentrant for same SwitchIdx

*Return value* Std\_ReturnType E\_OK: Service accepted

*Description* Generic API for writing the content of a transceiver register

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

E\_NOT\_OK: Service denied

SwitchPortIdx Index of the port at the addressed switch

RegIdx Index of the transceiver register on the MII

RegVal Value to be written to the given address

<span id="page-123-2"></span>**[SWS\_EthSwt\_00562] EthSwt\_WriteMmd functionality** dThe function [EthSwt\\_-](#page-123-1) [WriteMmd](#page-123-1) shall write a value to the specified transceiver register through the MII of

<span id="page-123-3"></span>**[SWS\_EthSwt\_00563] Configuring EthSwt\_WriteMmd availability** dThe function [EthSwt\\_WriteMmd](#page-123-1) shall be precompile time configurable On/Off by the configuration

124 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Mmd MDIO Manageable Device

<span id="page-123-4"></span>**[SWS\_EthSwt\_91053] Definition of API function EthSwt\_WriteMmd** d

<span id="page-124-0"></span>**8.3.23 EthSwt\_EnableVlan**

*Service Name* EthSwt\_EnableVlan

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

<span id="page-124-3"></span>**[SWS\_EthSwt\_00173]**

a certain port of a switch.c

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-124-1"></span>**[SWS\_EthSwt\_00177]**

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

d

c

<span id="page-124-2"></span>**[SWS\_EthSwt\_00172] Definition of API function EthSwt\_EnableVlan**

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

VlanId VLAN-ID to a preconfigured configuration on the given ingress

Enable 1 = VLAN-configuration enabled 0 = VLAN-configuration disabled (frames with given VLAN-ID will be dropped)

E\_NOT\_OK: buffer level could not be obtained

SwitchPortIdx Index of the port at the addressed switch

port

dThe function [EthSwt\\_EnableVlan](#page-124-4) shall enable or disable a pre-configured VLAN at

dThe function [EthSwt\\_EnableVlan](#page-124-4) shall be pre compile time configurable On/Off by

125 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Upstream requirements:* [SRS\\_Eth\\_00121,](#page-21-1) [SRS\\_Eth\\_00114](#page-20-3)

*Syntax* Std\_ReturnType EthSwt\_EnableVlan (

*Return value* Std\_ReturnType E\_OK: success

*Upstream requirements:* [SRS\\_Eth\\_00121,](#page-21-1) [SRS\\_Eth\\_00114](#page-20-3)

the configuration parameter: [EthSwtEnableVlanApi](#page-187-1).c

*Description* Enables or disables a pre-configured VLAN at a certain port of a switch.

<span id="page-124-4"></span>uint8 SwitchIdx, uint8 SwitchPortIdx, uint16 VlanId, boolean Enable

E\_NOT\_OK: Request to persistently store the MAC/Port table was

<span id="page-125-0"></span>**8.3.24 EthSwt\_StoreConfiguration**

*Service Name* EthSwt\_StoreConfiguration

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-125-1"></span>**8.3.25 EthSwt\_ResetConfiguration**

*Service Name* EthSwt\_ResetConfiguration

)

*Service ID [hex]* 0x14

*Sync/Async* Synchronous

*Upstream requirements:* [SRS\\_Eth\\_00087,](#page-20-2) [SRS\\_Eth\\_00122](#page-21-0)

*Syntax* Std\_ReturnType EthSwt\_ResetConfiguration ( uint8 SwitchIdx

<span id="page-125-2"></span>**[SWS\_EthSwt\_00090]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-125-5"></span>)

d

c

d

*Upstream requirements:* [SRS\\_Eth\\_00087,](#page-20-2) [SRS\\_Eth\\_00122](#page-21-0)

*Syntax* Std\_ReturnType EthSwt\_StoreConfiguration ( uint8 SwitchIdx

<span id="page-125-3"></span>**[SWS\_EthSwt\_00086] Definition of API function EthSwt\_StoreConfiguration**

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

not accepted

*Return value* Std\_ReturnType E\_OK: Request to persistently store the MAC/Port table was accepted

*Description* Trigger the storage/reset of the configuration of the learned MAC/Port tables of a switch in a

dThe function [EthSwt\\_StoreConfiguration](#page-125-5) shall be pre compile time configurable

On/Off by the configuration parameter: [EthSwtStoreConfigurationApi](#page-205-1).c

<span id="page-125-4"></span>**[SWS\_EthSwt\_00091] Definition of API function EthSwt\_ResetConfiguration**

<span id="page-125-6"></span>5

126 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

persistent manner and will be used by e.g. CDD.

E\_NOT\_OK: Request to persistently reset the MAC/Port table was

4

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

not accepted *Description* The function shall request to reset and store the configuration of the learned MAC/Port tables of

dThe function [EthSwt\\_ResetConfiguration](#page-125-6) shall be pre compile time configurable

<span id="page-126-2"></span>**[SWS\_EthSwt\_00182] Definition of API function EthSwt\_SetMacLearningMode**

<span id="page-126-3"></span>[EthSwt\\_MacLearningType](#page-92-5) MacLearningMode

SwitchPortIdx Index of the port at the addressed switch

5

127 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

E\_NOT\_OK: configuration could be persistently reset

MacLearningMode Defines whether MAC addresses shall be learned and if they shall be learned in software or hardware.

On/Off by the configuration parameter: [EthSwtResetConfigurationApi](#page-201-1).c

a Ethernet switch in a persistent manner. This could be used by e.g. a CDD.

*Return value* Std\_ReturnType E\_OK: Request to persistently reset the MAC/Port table was accepted

*Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-126-0"></span>**8.3.26 EthSwt\_SetMacLearningMode**

*Service Name* EthSwt\_SetMacLearningMode

)

*Return value* Std\_ReturnType E\_OK: success

*Service ID [hex]* 0x15

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Upstream requirements:* [SRS\\_Eth\\_00087,](#page-20-2) [SRS\\_Eth\\_00122](#page-21-0)

*Syntax* Std\_ReturnType EthSwt\_SetMacLearningMode ( uint8 SwitchIdx, uint8 SwitchPortIdx,

<span id="page-126-1"></span>**[SWS\_EthSwt\_00095]**

c

d

4 *Description* Sets the MAC learning mode in one of the tree modes: 1.) HW learning enabled, 2.) Hardware

the switch hardware needs to support the different learning modes.

dThe function [EthSwt\\_SetMacLearningMode](#page-126-3) shall set the MAC learning mode ac-

**Note:** This feature is hardware dependent, i.e. the switch hardware needs to support

dThe function [EthSwt\\_SetMacLearningMode](#page-126-3) shall be pre compile time configurable

<span id="page-127-3"></span>**[SWS\_EthSwt\_00187] Definition of API function EthSwt\_GetMacLearningMode**

<span id="page-127-4"></span>[EthSwt\\_MacLearningType\\*](#page-92-5) MacLearningMode

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

5

128 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

shall be learned in software or hardware.

E\_NOT\_OK: configuration could be persistently reset

*Parameters (out)* MacLearningMode Defines whether MAC addresses shall be learned and if they

On/Off by the configuration parameter: [EthSwtSetMacLearningModeApi](#page-202-0).c

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_Eth\\_00122,](#page-21-0) [SRS\\_Eth\\_00087](#page-20-2)

cording to [EthSwt\\_MacLearningType](#page-92-5).c

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-127-0"></span>**8.3.27 EthSwt\_GetMacLearningMode**

*Service Name* EthSwt\_GetMacLearningMode

)

*Return value* Std\_ReturnType E\_OK: success

*Service ID [hex]* 0x16

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Upstream requirements:* [SRS\\_Eth\\_00087,](#page-20-2) [SRS\\_Eth\\_00181](#page-22-1)

*Syntax* Std\_ReturnType EthSwt\_GetMacLearningMode ( uint8 SwitchIdx, uint8 SwitchPortIdx,

<span id="page-127-2"></span>**[SWS\_EthSwt\_00183]**

the different modes.

<span id="page-127-1"></span>**[SWS\_EthSwt\_00186]**

c

d

learning disabled, 3.) Software learning enabled. Note: This feature is hardware dependent, i.e.

4 *Description* Returns the MAC learning mode, i.e. 1.) HW learning enabled, 2.) Hardware learning disabled,

dThe function [EthSwt\\_GetMacLearningMode](#page-127-4) shall return the MAC learning mode

**Note:** This feature is hardware dependent, i.e. the switch hardware needs to support

dThe function [EthSwt\\_GetMacLearningMode](#page-127-4) shall be pre compile time configurable

<span id="page-128-2"></span>**[SWS\_EthSwt\_00125] Definition of callback function EthSwt\_NvmSingleBlock**

block job

5

129 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

BlockRequest The request type (read, write, ... etc.) of the previous processed

JobResult Covers the job result of the previous processed single block job.

On/Off by the configuration parameter: [EthSwtGetMacLearningModeApi](#page-190-1).c

hardware needs to support the different learning modes

*Available via* EthSwt.h

the different learning modes.

<span id="page-128-1"></span>**[SWS\_EthSwt\_00191]**

**Callback**

d

*Upstream requirements:* [SRS\\_Eth\\_00087](#page-20-2)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-128-0"></span>**8.3.28 EthSwt\_NvmSingleBlockCallback**

*Service Name* EthSwt\_NvmSingleBlockCallback

)

*Service ID [hex]* 0x17

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Upstream requirements:* [SRS\\_Eth\\_00087,](#page-20-2) [SRS\\_Eth\\_00122](#page-21-0)

*Syntax* Std\_ReturnType EthSwt\_NvmSingleBlockCallback (

<span id="page-128-4"></span>NvM\_BlockRequestType BlockRequest, NvM\_RequestResultType JobResult

according to [EthSwt\\_MacLearningType](#page-92-5).c

<span id="page-128-3"></span>**[SWS\_EthSwt\_00188]**

c

3.) Software learning enabled. Note: This feature is hardware dependent, i.e. the switch

E\_NOT\_OK: Callback function has not been processed

4

dThe function [EthSwt\\_NvmSingleBlockCallback](#page-128-4) shall be called by the NVRAM-Manager [\[17\]](#page-14-2) after the switch configuration has been stored or reset in the the NV

dThe function [EthSwt\\_NvmSingleBlockCallback](#page-128-4) shall call the function <user>\_PersistentConfigurationResult to provide the JobResult to the caller of

dThe function [EthSwt\\_NvmSingleBlockCallback](#page-128-4) shall always return E\_OK ac-

dThe function [EthSwt\\_NvmSingleBlockCallback](#page-128-4) shall raise a development error if the JobResult equals NVM\_REQ\_NOT\_OK, i.e. the write request has been finished

**Note:** Please note that a production error at this point is not necessary because the

dThe function [EthSwt\\_NvmSingleBlockCallback](#page-128-4) shall be pre compile time con-

130 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

NvM will raise also a production error if the write to NV RAM was not successful.

figurable On/Off by the existence of the container [EthSwtNvm](#page-221-2).c

[EthSwt\\_StoreConfiguration](#page-125-5) or [EthSwt\\_ResetConfiguration](#page-125-6).c

successfully *Description* Function will be called by the NVRAMManager after the switch configuration has been stored or

*Return value* Std\_ReturnType E\_OK: success

*Upstream requirements:* [SRS\\_Eth\\_00122,](#page-21-0) [SRS\\_Eth\\_00087](#page-20-2)

*Upstream requirements:* [SRS\\_Eth\\_00122,](#page-21-0) [SRS\\_Eth\\_00087](#page-20-2)

*Upstream requirements:* [SRS\\_Eth\\_00122,](#page-21-0) [SRS\\_Eth\\_00087](#page-20-2)

resetted.

*Available via* EthSwt\_NvM.h

<span id="page-129-2"></span>**[SWS\_EthSwt\_00126]**

<span id="page-129-4"></span>**[SWS\_EthSwt\_00196]**

<span id="page-129-3"></span>**[SWS\_EthSwt\_00127]**

<span id="page-129-1"></span>**[SWS\_EthSwt\_00128]**

<span id="page-129-0"></span>**[SWS\_EthSwt\_00129]**

unsuccessfully.c

cording to SWS\_NvM\_00368.c

*Upstream requirements:* [SRS\\_BSW\\_00369](#page-20-1)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

c

RAM.c

<span id="page-130-0"></span>**8.3.29 EthSwt\_GetVersionInfo**

d

c

d

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

*Service Name* EthSwt\_GetVersionInfo

*Service ID [hex]* 0x18

*Return value* None

<span id="page-130-3"></span>**[SWS\_EthSwt\_00124]**

*Available via* EthSwt.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void EthSwt\_GetVersionInfo (

*Description* Returns the version information of this module.

)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-130-1"></span>**8.3.30 EthSwt\_EthRxProcessFrame**

*Upstream requirements:* [SRS\\_Eth\\_00125](#page-22-5)

*Service Name* EthSwt\_EthRxProcessFrame

)

*Service ID [hex]* 0x23

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType EthSwt\_EthRxProcessFrame ( uint8 CtrlIdx,

> <span id="page-130-5"></span>Eth\_BufIdxType BufIdx, uint8\*\* DataPtr, uint16\* LengthPtr,

boolean\* IsMgmtFrameOnlyPtr

<span id="page-130-2"></span>**[SWS\_EthSwt\_00058] Definition of API function EthSwt\_GetVersionInfo**

<span id="page-130-6"></span>Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out)* VersionInfoPtr Pointer to where to store the version information of this module.

dThe function [EthSwt\\_GetVersionInfo](#page-130-6) shall be pre compile time configurable

<span id="page-130-4"></span>**[SWS\_EthSwt\_91004] Definition of API function EthSwt\_EthRxProcessFrame**

5

131 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

On/Off by the configuration parameter: [EthSwtVersionInfoApi](#page-206-1).c

OUT: Pointer to the position of the EtherType in the management

FALSE: Frame is not only for management purpose, but also for

TRUE: Frame is only for management purpose and must not be

OUT: Pointer to the length decreased by the management

4

frame

frame

*Description* Function inspects the Ethernet frame passed by the data pointer for management information and stores it for later use in EthSwt\_EthRxFinishedIndication().

dThe function [EthSwt\\_EthRxProcessFrame](#page-130-5) shall be pre compile time configurable

<span id="page-131-2"></span>**[SWS\_EthSwt\_91005] Definition of API function EthSwt\_EthRxFinishedIndica-**

<span id="page-131-3"></span>5

132 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

ON/OFF by the configuration parameter: [EthSwtManagementSupportApi](#page-198-0) .c

LengthPtr IN: Pointer to the length of the frame received

information length.

normal communication.

processed in common receive process

E\_NOT\_OK: Frame processing failed

DataPtr IN: Pointer to the position of the EtherType of a common Ethernet

BufIdx Ethernet Rx Buffer index

*Reentrancy* Non Reentrant

*Available via* EthSwt\_Eth.h

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-131-0"></span>**8.3.31 EthSwt\_EthRxFinishedIndication**

*Upstream requirements:* [SRS\\_Eth\\_00125](#page-22-5)

*Service Name* EthSwt\_EthRxFinishedIndication

)

*Service ID [hex]* 0x24

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_EthRxFinishedIndication ( uint8 CtrlIdx, Eth\_BufIdxType BufIdx

*Parameters (in)* CtrlIdx Ethernet Controller index

<span id="page-131-1"></span>**[SWS\_EthSwt\_00249]**

*Parameters (inout)*

c

**tion**

d

*Parameters (in)* CtrlIdx Ethernet Controller index

*Parameters (out)* IsMgmtFrameOnlyPtr Information about the kind of frame

*Return value* Std\_ReturnType E\_OK: Frame successfully processed

4

*Description* Indication for a finished receive process for a specific Ethernet frame, which results in providing

dThe function [EthSwt\\_EthRxFinishedIndication](#page-131-3) shall be pre compile time configurable ON/OFF by the configuration parameter: [EthSwtManagementSupportApi](#page-198-0)

<span id="page-132-2"></span>**[SWS\_EthSwt\_91006] Definition of API function EthSwt\_EthTxPrepareFrame**

BufIdx Ethernet Rx Buffer index

frame

frame

5

133 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

information

DataPtr IN: Pointer to the position of the EtherType of a common Ethernet

LengthPtr IN: Pointer to the length of the buffer without management

management information

OUT: Pointer to the position of the EtherType in the management

OUT: Pointer to the modified length needed for buffer and

the management information retrieved during EthSwt\_EthRxProcessFrame().

E\_NOT\_OK: Frame processing failed

BufIdx Ethernet Rx Buffer index

*Return value* Std\_ReturnType E\_OK: Frame successfully processed

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt\_Eth.h

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-132-0"></span>**8.3.32 EthSwt\_EthTxPrepareFrame**

*Upstream requirements:* [SRS\\_Eth\\_00125](#page-22-5)

*Service Name* EthSwt\_EthTxPrepareFrame

)

*Service ID [hex]* 0x25

*Parameters (out)* None

*Parameters (inout)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_EthTxPrepareFrame ( uint8 CtrlIdx,

*Parameters (in)* CtrlIdx Ethernet Controller index

<span id="page-132-3"></span>Eth\_BufIdxType BufIdx, uint8\*\* DataPtr, uint16\* LengthPtr

<span id="page-132-1"></span>**[SWS\_EthSwt\_00253]**

c

.c

d

4

*Description* Prepares the Ethernet frame for common Ethernet communication (frame shall be handled by

dThe function [EthSwt\\_EthTxPrepareFrame](#page-132-3) shall be pre compile time configurable

<span id="page-133-2"></span>**[SWS\_EthSwt\_91007] Definition of API function EthSwt\_EthTxAdaptBuffer**

*Parameters (inout)* LengthPtr IN: Pointer to the length of the buffer without management

*Description* Modifies the buffer length to be able to insert management information.

<span id="page-133-3"></span>information.

134 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

management information.

OUT: Pointer to the modified length needed for buffer and

ON/OFF by the configuration parameter: [EthSwtManagementSupportApi](#page-198-0) .c

processing of EthSwt\_EthTxFinishedIndication().

E\_NOT\_OK: Frame preparation failed

switch according to the common address resolution behavior) and stores the information for

*Return value* Std\_ReturnType E\_OK: Frame successfully prepared

*Available via* EthSwt\_Eth.h

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-133-0"></span>**8.3.33 EthSwt\_EthTxAdaptBufferLength**

*Upstream requirements:* [SRS\\_Eth\\_00125](#page-22-5)

*Service Name* EthSwt\_EthTxAdaptBufferLength

)

*Service ID [hex]* 0x26

*Parameters (in)* None

*Parameters (out)* None *Return value* None

*Available via* EthSwt\_Eth.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void EthSwt\_EthTxAdaptBufferLength ( uint16\* LengthPtr

<span id="page-133-1"></span>**[SWS\_EthSwt\_00257]**

c

**Length**

d

c

<span id="page-134-1"></span>**[SWS\_EthSwt\_00261]**

.c

d

c

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-134-0"></span>**8.3.34 EthSwt\_SetMgmtInfo**

*Upstream requirements:* [SRS\\_Eth\\_00125](#page-22-5)

*Service Name* EthSwt\_SetMgmtInfo

*Service ID [hex]* 0x27

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-134-2"></span>**[SWS\_EthSwt\_00264]**

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType EthSwt\_SetMgmtInfo ( uint8 CtrlIdx,

<span id="page-134-4"></span>Eth\_BufIdxType BufIdx,

dThe function [EthSwt\\_EthTxAdaptBufferLength](#page-133-3) shall be pre compile time configurable ON/OFF by the configuration parameter: [EthSwtManagementSupportApi](#page-198-0)

<span id="page-134-3"></span>**[SWS\_EthSwt\_91008] Definition of API function EthSwt\_SetMgmtInfo**

[const EthSwt\\_MgmtInfoType\\*](#page-92-4) MgmtInfoPtr

CtrlIdx Ethernet Controller index BufIdx Ethernet Rx Buffer index

*Return value* Std\_ReturnType E\_OK: Management infos successfully set

by the configuration parameter: [EthSwtManagementSupportApi](#page-198-0) .c

MgmtInfoPtr Pointer to the management information

management information to achieve transmission only on specific ports.

*Description* Extends the Ethernet frame prepared previously by EthSwt\_EthTxPrepareFrame() with the

dThe function [EthSwt\\_SetMgmtInfo](#page-134-4) shall be pre compile time configurable ON/OFF

135 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

E\_NOT\_OK: Setting of management infos failed

<span id="page-135-0"></span>**8.3.35 EthSwt\_EthTxProcessFrame**

*Upstream requirements:* [SRS\\_Eth\\_00125](#page-22-5)

*Service Name* EthSwt\_EthTxProcessFrame

)

*Service ID [hex]* 0x28

*Parameters (out)* None

<span id="page-135-1"></span>**[SWS\_EthSwt\_00268]**

*Available via* EthSwt\_Eth.h

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

*Parameters (inout)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_EthTxProcessFrame ( uint8 CtrlIdx,

*Parameters (in)* CtrlIdx Ethernet Controller index

<span id="page-135-3"></span>Eth\_BufIdxType BufIdx, uint8\*\* DataPtr, uint16\* LengthPtr

*Return value* Std\_ReturnType E\_OK: Frame successfully processed

*Description* Function inserts management information into the Ethernet frame.

d

c

<span id="page-135-2"></span>**[SWS\_EthSwt\_91009] Definition of API function EthSwt\_EthTxProcessFrame**

BufIdx Ethernet Rx Buffer index

frame

frame

dThe function [EthSwt\\_EthTxProcessFrame](#page-135-3) shall be pre compile time configurable

136 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

ON/OFF by the configuration parameter: [EthSwtManagementSupportApi](#page-198-0) .c

LengthPtr IN: Pointer to the length of the received frame

information length

DataPtr IN: Pointer to the position of the EtherType of a common Ethernet

E\_NOT\_OK: Frame processing failed

OUT: Pointer to the position of the EtherType in the management

OUT: Pointer to the length decreased by the management

<span id="page-136-0"></span>**8.3.36 EthSwt\_EthTxFinishedIndication**

*Service Name* EthSwt\_EthTxFinishedIndication

<span id="page-136-3"></span>)

*Service ID [hex]* 0x29

*Parameters (inout)* None *Parameters (out)* None

<span id="page-136-1"></span>**[SWS\_EthSwt\_00273]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EthSwt\_Eth.h

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

*Syntax* Std\_ReturnType EthSwt\_EthTxFinishedIndication ( uint8 CtrlIdx, Eth\_BufIdxType BufIdx

*Parameters (in)* CtrlIdx Ethernet Controller index

*Return value* Std\_ReturnType E\_OK: Frame successfully processed

*Description* Indication for a finished transmit process for a specific Ethernet frame.

*Upstream requirements:* [SRS\\_Eth\\_00125](#page-22-5)

d

c

.c

<span id="page-136-2"></span>**[SWS\_EthSwt\_91010] Definition of API function EthSwt\_EthTxFinishedIndication**

BufIdx Ethernet Rx Buffer index

dThe function [EthSwt\\_EthTxFinishedIndication](#page-136-3) shall be pre compile time configurable ON/OFF by the configuration parameter: [EthSwtManagementSupportApi](#page-198-0)

137 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

E\_NOT\_OK: Frame processing failed

<span id="page-137-0"></span>**8.3.37 EthSwt\_PortEnableTimeStamp**

*Upstream requirements:* [SRS\\_Eth\\_00125](#page-22-5)

*Service Name* EthSwt\_PortEnableTimeStamp

)

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-137-1"></span>**[SWS\_EthSwt\_00379]**

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_PortEnableTimeStamp ( uint8 CtrlIdx,

<span id="page-137-3"></span>Eth\_BufIdxType BufIdx,

[EthSwt\\_MgmtInfoType\\*](#page-92-4) MgmtInfoPtr

CtrlIdx Ethernet Controller index BufIdx Ethernet Rx Buffer index

*Return value* Std\_ReturnType E\_OK: Time stamping on egress successfully enabled

*Description* Activates egress time stamping on a dedicated message object on a dedicated port of a Switch

the message type is always "time stamped" by network design.

dThe function [EthSwt\\_PortEnableTimeStamp](#page-137-3) shall be pre compile time configurable ON/OFF by the configuration parameter: [EthSwtGlobalTimeSupportApi](#page-196-1)

138 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

MgmtInfoPtr Management information including SwitchIdx and SwitchPortIdx

if EthSwtPortTimeStampSupport is set to TRUE for this port. The selective activation of dedicated message objects for time stamping reduces the number of notification calls only to the required calls. Some HW does store once the egress time stamp marker and some HW needs it always before transmission. There will be no disabled functionality, due to the fact, that

E\_NOT\_OK: Enabling of time stamping on egress has been failed

d

c

.c

<span id="page-137-2"></span>**[SWS\_EthSwt\_91028] Definition of API function EthSwt\_PortEnableTimeStamp**

<span id="page-138-0"></span>**8.3.38 EthSwt\_VerifyConfig**

d

c

d

*Upstream requirements:* [SRS\\_Eth\\_00126](#page-22-6)

*Service Name* EthSwt\_VerifyConfig

*Service ID [hex]* 0x31

*Parameters (inout)* None

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-138-1"></span>**8.3.39 EthSwt\_SetForwardingMode**

*Upstream requirements:* [SRS\\_Eth\\_00126](#page-22-6)

*Service Name* EthSwt\_SetForwardingMode

)

*Service ID [hex]* 0x32

<span id="page-138-2"></span>**[SWS\_EthSwt\_00287]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-138-5"></span>)

*Syntax* Std\_ReturnType EthSwt\_VerifyConfig ( uint8 SwitchIdx, boolean\* Result

<span id="page-138-3"></span>**[SWS\_EthSwt\_91012] Definition of API function EthSwt\_VerifyConfig**

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

*Parameters (out)* Result Result of verification, TRUE: configureation verified ok, FALSE:

*Description* Verifies the Switch Configuration depending on the HW-Architecture, HW-capability and the

dThe function [EthSwt\\_VerifyConfig](#page-138-5) shall be compile time configurable On/Off by

<span id="page-138-4"></span>**[SWS\_EthSwt\_91013] Definition of API function EthSwt\_SetForwardingMode**

<span id="page-138-6"></span>5

139 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Return value* Std\_ReturnType E\_OK: Configuration verificaton succeeded,

intended accuracy of this verification.

the configuration parameter: [EthSwtVerifyConfigApi](#page-205-0).c

*Syntax* Std\_ReturnType EthSwt\_SetForwardingMode ( uint8 SwitchIdx, boolean mode

configuraton values found corrupted

E\_NOT\_OK: Configuration verification not succeeded.

E\_NOT\_OK: stopping of frame forwarding not succeeded.

E\_NOT\_OK: signal quality could not be read (i.e. no Ethernet transceiver is available for this Ethernet switch port)

4

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

*Description* Configures switch to start or stop forwarding for all ports. This API call may be used during

dThe function [EthSwt\\_SetForwardingMode](#page-138-6) shall be compile time configurable

<span id="page-139-2"></span>**[SWS\_EthSwt\_91014] Definition of API function EthSwt\_GetPortSignalQuality**

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

*Parameters (out)* SignalQualityPtr Pointer to the memory where the signal quality shall be stored.

*Description* The function retrieves the signal quality of the link of the indexed Ethernet switch port. If no

transceiver is referenced the signal quality shall be set to 0xFFFFFFFF. 5

140 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

On/Off by the configuration parameter: [EthSwtSetForwardingModeApi](#page-201-2).c

*Return value* Std\_ReturnType E\_OK: stopping of frame forwarding succeeded,

switch configuration verification.

mode True Forewarding enabled, False Forwarding disabled

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-139-0"></span>**8.3.40 EthSwt\_GetPortSignalQuality**

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Service Name* EthSwt\_GetPortSignalQuality

)

*Service ID [hex]* 0x33

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_GetPortSignalQuality ( uint8 SwitchIdx, uint8 PortIdx,

<span id="page-139-3"></span>uint32\* SignalQualityPtr

*Return value* Std\_ReturnType E\_OK: signal quality could be read.

<span id="page-139-1"></span>**[SWS\_EthSwt\_00291]**

c

d

4

dThe function [EthSwt\\_GetPortSignalQuality](#page-139-3) shall obtain the signal quality by calling the function EthTrcv\_GetPhySignalQuality of the referenced Ethernet Transceiver Driver. If the current signal quality is not available, the signal quality shall

dThe function [EthSwt\\_GetPortSignalQuality](#page-139-3) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetPortSignalQual-](#page-193-1)

<span id="page-140-3"></span>**[SWS\_EthSwt\_91015] Definition of API function EthSwt\_GetPortIdentifier**

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

141 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

OrgUniqueIdPtr Pointer to the memory where the Organizationally Unique Identifier (OUI) shall be stored.

> shall be stored. 5

ModelNrPtr Pointer to the memory where the Manufacturer's Model Number

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-140-0"></span>**8.3.41 EthSwt\_GetPortIdentifier**

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Service Name* EthSwt\_GetPortIdentifier

)

*Service ID [hex]* 0x34

*Parameters (inout)* None

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_GetPortIdentifier ( uint8 SwitchIdx, uint8 PortIdx,

> <span id="page-140-4"></span>uint32\* OrgUniqueIdPtr, uint8\* ModelNrPtr, uint8\* RevisionNrPtr

<span id="page-140-2"></span>**[SWS\_EthSwt\_00293]**

be set to 0xFFFFFFFF.c

<span id="page-140-1"></span>**[SWS\_EthSwt\_00297]**

[ityApi](#page-193-1).c

d

c

E\_NOT\_OK: organizationally unique identifier of the Ethernet transceiver could not be obtained (i.e. OUI is not available).

4

stored.

dThe function [EthSwt\\_GetPortIdentifier](#page-140-4) shall return the value of the organizationally unique identifier (OUI 24 bit) of the indexed Ethernet switch port that is connected to the indexed Ethernet switch. It shall set the 8 most significant bits of the OUI to 0xFFxxxxxx. If the Ethernet switch port references an Ethernet transceiver, the function shall obtain the OUI by calling the function EthTrcv\_GetPhyIdentifier

**[SWS\_EthSwt\_00394]** dIf neither the Ethernet switch port nor the Ethernet Transceiver Driver can provide an OUI the function [EthSwt\\_GetPortIdentifier](#page-140-4) shall return

dThe function [EthSwt\\_GetPortIdentifier](#page-140-4) shall be pre compile time configurable

On/Off by the configuration parameter: [EthSwtGetPortIdentifierApi](#page-191-1).c

<span id="page-141-3"></span>**[SWS\_EthSwt\_91016] Definition of API function EthSwt\_GetSwitchIdentifier**

<span id="page-141-4"></span>5

142 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Return value* Std\_ReturnType E\_OK: organizationally unique identifier of the Ethernet

*Description* This function retrieves the OUI (24 bit) of the indexed Ethernet switch port.

and set the 8 most significant bits of the OUI to 0x00xxxxxx.c

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-141-0"></span>**8.3.42 EthSwt\_GetSwitchIdentifier**

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Service Name* EthSwt\_GetSwitchIdentifier

)

*Service ID [hex]* 0x35

*Syntax* Std\_ReturnType EthSwt\_GetSwitchIdentifier ( uint8 SwitchIdx, uint32\* OrgUniqueIdPtr

<span id="page-141-2"></span>**[SWS\_EthSwt\_00299]**

E\_NOT\_OK.c

d

<span id="page-141-1"></span>**[SWS\_EthSwt\_00303]**

c

RevisionNrPtr Pointer to the memory where the Revision Number shall be

transceiver could be read.

E\_NOT\_OK: organizationally unique identifier of the Ethernet switch could not be read (i.e. no OUI is available for this Ethernet

4

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

Identifier shall be stored.

switch. This function shall provide the OUI of Ethernet switch. The OUI has a size of 24 bit. If a ethernet switch can provide the OUI the 8 most significant bits of the OUI shall be set to 0x00xxxxxx. If a Ethernet switch can not provide the OUI the 8 most significant bits of the OUI

could be read.

*Parameters (out)* OrgUniqueIdPtr Pointer to the memory where the Organizationally Unique

shall be set to 0xFFxxxxxx.

zationally unique identifier of the indexed Ethernet switch.c

*Return value* Std\_ReturnType E\_OK: organizationally unique identifier of the Ethernet switch

switch) *Description* Obtain the Organizationally Unique Identifier that is given by the IEEE of the indexed Ethernet

dThe function [EthSwt\\_GetSwitchIdentifier](#page-141-4) shall return the value of the organi-

dThe function [EthSwt\\_GetSwitchIdentifier](#page-141-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetSwitchIdentifierApi](#page-193-2).c

<span id="page-142-3"></span>**[SWS\_EthSwt\_91018] Definition of API function EthSwt\_WritePortMirrorConfig-**

<span id="page-142-4"></span>5

143 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[const EthSwt\\_PortMirrorCfgType\\*](#page-93-2) PortMirrorConfigurationPtr

*Syntax* Std\_ReturnType EthSwt\_WritePortMirrorConfiguration ( uint8 MirroredSwitchIdx,

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

<span id="page-142-0"></span>**8.3.43 EthSwt\_WritePortMirrorConfiguration**

*Service Name* EthSwt\_WritePortMirrorConfiguration

)

*Service ID [hex]* 0x36

<span id="page-142-2"></span>**[SWS\_EthSwt\_00305]**

<span id="page-142-1"></span>**[SWS\_EthSwt\_00308]**

**uration**

d

c

<span id="page-143-3"></span>Driver, where the Ethernet switch port is located, that has to be

E\_NOT\_OK: the port mirror configuration for the indexed Ethernet switch port was not written. (i.e. indexed ethernet switch is not

[ETHSWT\\_PORT\\_MIRRORING\\_CONFIGURATION\\_NOT\\_-](#page-95-3) [SUPPORTED](#page-95-3): port mirroring configuration is not supported by Ethernet switch driver or by the Ethernet switch hardware

Pointer of the port configuration, which shall be stored in a

shadow buffer in the Ethernet switch driver

4

mirrored

available)

*Description* Store the given port mirror configuration in a shadow buffer in the Ethernet switch driver for the

dThe function [EthSwt\\_WritePortMirrorConfiguration](#page-142-4) shall store the port mirror configuration of the given [MirroredSwitchIdx](#page-143-3) in a shadow buffer. The [Mir](#page-143-3)[roredSwitchIdx](#page-143-3) shall be used to identify the port mirror configuration within the

dThe function [EthSwt\\_WritePortMirrorConfiguration](#page-142-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtWritePortMir-](#page-206-2)

if the port mirroring configuration is not supported by the Ethernet switch driver or by

• the configured mirrored traffic direction (see [\[SWS\\_EthSwt\\_91017\]](#page-93-1) "TrafficDirectionIngressBitMask" and "TrafficDirectionEgressBitMask") for ingress and egress

• mirrored ports and capture ports, respectively, are not available within the Ether-

144 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

dThe function shall return with ETHSWT\_PORT\_MIRRORING\_CONFIGURATION\_NOT\_SUPPORTED,

*Return value* Std\_ReturnType E\_OK: the port mirror configuration for the indexed Ethernet

PortMirrorConfiguration

given MirroredSwitchIdx.

Ptr

MirroredSwitchIdx Index of the switch within the context of the Ethernet Switch

switch port was written.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

traffic of the same port is not supported

the Ethernet switch hardware, e.g.:

net switch driver

<span id="page-143-1"></span>**[SWS\_EthSwt\_00309]**

Ethernet switch driver.c

<span id="page-143-0"></span>**[SWS\_EthSwt\_00312]**

[rorConfigurationApi](#page-206-2).c

<span id="page-143-2"></span>**[SWS\_EthSwt\_00424]**

*Parameters (in)*

c

<span id="page-144-4"></span>Switch Driver, where the Ethernet switch ports are located, that

Pointer to the memory where the port configuration shall be

E\_NOT\_OK: the port mirror configuration for the indexed Ethernet switch was not read successfully. (i.e. indexed Ethernet switch is

c

**uration**

d

c

<span id="page-144-0"></span>**8.3.44 EthSwt\_ReadPortMirrorConfiguration**

*Service Name* EthSwt\_ReadPortMirrorConfiguration

)

*Service ID [hex]* 0x37

*Parameters (inout)* None

*Available via* EthSwt.h

<span id="page-144-2"></span>**[SWS\_EthSwt\_00313]**

<span id="page-144-1"></span>**[SWS\_EthSwt\_00317]**

[figurationApi](#page-200-1).c

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Parameters (out)* PortMirrorConfiguration Ptr

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

*Syntax* Std\_ReturnType EthSwt\_ReadPortMirrorConfiguration ( uint8 MirroredSwitchIdx,

*Description* Obtain the port mirror configuration of the given Ethernet switch.

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

<span id="page-144-3"></span>**[SWS\_EthSwt\_91019] Definition of API function EthSwt\_ReadPortMirrorConfig-**

[EthSwt\\_PortMirrorCfgType\\*](#page-93-2) PortMirrorConfigurationPtr

have to be mirrored

switch port was red successfully.

*Parameters (in)* MirroredSwitchIdx Index of the Ethernet switch within the context of the Ethernet

stored. *Return value* Std\_ReturnType E\_OK: the port mirror configuration for the indexed Ethernet

dThe function [EthSwt\\_ReadPortMirrorConfiguration](#page-144-4) shall return the port mirror configuration identified by the given MirroredSwitchIdx. If no port mirror configura-

dThe function [EthSwt\\_ReadPortMirrorConfiguration](#page-144-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtReadPortMirrorCon-](#page-200-1)

145 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

tion is found for the MirroredSwitchIdx, the function shall return E\_NOT\_OK.c

not available)

E\_NOT\_OK: Port mirror configuration was not deleted successfully. (e.g. the port mirroring is enabled)

configuration was found for the given MirroredSwitchIdx, the return value shall be E\_OK.

<span id="page-145-0"></span>**8.3.45 EthSwt\_DeletePortMirrorConfiguration**

*Service Name* EthSwt\_DeletePortMirrorConfiguration

<span id="page-145-4"></span>)

*Service ID [hex]* 0x4a

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-145-2"></span>**[SWS\_EthSwt\_00425]**

<span id="page-145-3"></span>**[SWS\_EthSwt\_00426]**

<span id="page-145-1"></span>**[SWS\_EthSwt\_00427]**

[rorConfigurationApi](#page-186-1).c

*Sync/Async* Synchronous

**uration** d

c

deleted".c

disabled.c

<span id="page-145-5"></span>**[SWS\_EthSwt\_91034] Definition of API function EthSwt\_DeletePortMirrorConfig-**

*Syntax* Std\_ReturnType EthSwt\_DeletePortMirrorConfiguration ( uint8 MirroredSwitchIdx

*Reentrancy* Reentrant for different MirroredSwitchIdx. Non reentrant for the same SwitchIdx.

*Parameters (in)* MirroredSwitchIdx Index of the switch within the context of the Ethernet Switch Driver.

*Return value* Std\_ReturnType E\_OK: Port mirror configuration was deleted successfully

*Description* Delete the stored port mirror configuration of the given MirroredSwitchIdx. If no port mirror

dThe function [EthSwt\\_DeletePortMirrorConfiguration](#page-145-4) shall mark the stored port mirror configuration in the shadow buffer of the given MirroredSwitchIdx as "to be

dIf a port mirroring for the given MirroredSwitchIdx is enabled, the request to delete the configuration shall be rejected by returning E\_NOT\_OK. Only those port configurations are allowed to be deleted, where the port mirroring of the given MirroredSwitchIdx is

dThe function [EthSwt\\_DeletePortMirrorConfiguration](#page-145-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtDeletePortMir-](#page-186-1)

146 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

PORT\_MIRRORING\_ENABLED or PORT\_MIRRORING\_ DISABLED)of the given Ethernet switch port shall be stored.

E\_NOT\_OK: the port mirror configuration for the indexed Ethernet switch returned not successfully. (i.e. indexed ethernet switch port

<span id="page-146-0"></span>**8.3.46 EthSwt\_GetPortMirrorState**

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Service Name* EthSwt\_GetPortMirrorState

)

*Service ID [hex]* 0x38

*Parameters (inout)* None

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

the indexed ethernet switch port.c

<span id="page-146-2"></span>**[SWS\_EthSwt\_00318]**

<span id="page-146-1"></span>**[SWS\_EthSwt\_00322]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_GetPortMirrorState ( uint8 SwitchIdx, uint8 PortIdx,

d

c

<span id="page-146-3"></span>**[SWS\_EthSwt\_91021] Definition of API function EthSwt\_GetPortMirrorState**

<span id="page-146-4"></span>[EthSwt\\_PortMirrorStateType\\*](#page-95-4) PortMirrorStatePtr

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

*Return value* Std\_ReturnType E\_OK: the port mirroring state for the indexed Ethernet switch port

dThe function [EthSwt\\_GetPortMirrorState](#page-146-4) shall return the port mirroring state of

dThe function [EthSwt\\_GetPortMirrorState](#page-146-4) shall be pre compile time configurable

147 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

On/Off by the configuration parameter: [EthSwtGetPortMirrorStateApi](#page-192-1).c

returned successfully.

is not available)

*Parameters (out)* PortMirrorStatePtr Pointer to the memory where the port mirroring state (either

*Description* Obtain the current status of the port mirroring for the indexed Ethernet switch port

<span id="page-147-0"></span>**8.3.47 EthSwt\_SetPortMirrorState**

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Service Name* EthSwt\_SetPortMirrorState

)

*Service ID [hex]* 0x39

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

requested port mirror state in a shadow buffer.c

<span id="page-147-2"></span>**[SWS\_EthSwt\_00323]**

<span id="page-147-1"></span>**[SWS\_EthSwt\_00327]**

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_SetPortMirrorState (

Ethernet switch.

<span id="page-147-4"></span>uint8 MirroredSwitchIdx,

d

c

<span id="page-147-3"></span>**[SWS\_EthSwt\_91022] Definition of API function EthSwt\_SetPortMirrorState**

[EthSwt\\_PortMirrorStateType](#page-95-4) PortMirrorState

*Return value* Std\_ReturnType E\_OK: the requested port mirroring state for the indexed Ethernet

dThe function [EthSwt\\_SetPortMirrorState](#page-147-4) shall request the given port mirroring state for the port mirroring configuration of the indexed Ethernet switch, and store the

dThe function [EthSwt\\_SetPortMirrorState](#page-147-4) shall be pre compile time configurable

148 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

On/Off by the configuration parameter: [EthSwtSetPortMirrorStateApi](#page-203-0).c

*Description* Request to set the given port mirroring state of the port mirror configuration for the given

MirroredSwitchIdx Index of the Ethernet switch within the context of the Ethernet

switch port was set successfully.

PortMirrorState Contain the requested port mirroring state either PORT\_

Switch Driver, where the port mirroring configuration is located

MIRRORING\_ENABLED or PORT\_MIRRORING\_DISABLED

E\_NOT\_OK: the requested port mirroring state for the indexed Ethernet switch was not set successfully. (i.e. indexed Ethernet switch is not available, no port mirrior configuration is available)

that has to be enabled and disabled, repectively.

<span id="page-148-0"></span>**8.3.48 EthSwt\_SetPortTestMode**

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Service Name* EthSwt\_SetPortTestMode

)

*Service ID [hex]* 0x3a

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-148-2"></span>**[SWS\_EthSwt\_00328]**

Transceiver Driver.c

<span id="page-148-1"></span>**[SWS\_EthSwt\_00332]**

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_SetPortTestMode ( uint8 SwitchIdx, uint8 PortIdx,

d

c

<span id="page-148-3"></span>**[SWS\_EthSwt\_91029] Definition of API function EthSwt\_SetPortTestMode**

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

E\_NOT\_OK: the port test mode for the indexed Ethernet switch was not set successfully. (i.e. indexed Ethernet switch port is not

PortIdx Index of the port at the addressed switch

*Return value* Std\_ReturnType E\_OK: the port test mode for the indexed Ethernet switch port was

available)

dThe function [EthSwt\\_SetPortTestMode](#page-148-4) shall forward the call with the given test mode by calling the function EthTrcv\_SetPhyTestMode of the referenced Ethernet

dThe function [EthSwt\\_SetPortTestMode](#page-148-4) shall be pre compile time configurable

149 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

On/Off by the configuration parameter: [EthSwtSetPortTestModeApi](#page-203-1).c

set successfully.

Mode Test mode to be activated

<span id="page-148-4"></span>EthTrcv\_PhyTestModeType Mode

*Description* Activates a given test mode of the indexed Ethernet switch port.

<span id="page-149-0"></span>**8.3.49 EthSwt\_SetPortLoopbackMode**

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Service Name* EthSwt\_SetPortLoopbackMode

)

*Service ID [hex]* 0x3b

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

erenced Ethernet Transceiver Driver.c

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-149-2"></span>**[SWS\_EthSwt\_00334]**

<span id="page-149-1"></span>**[SWS\_EthSwt\_00338]**

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_SetPortLoopbackMode ( uint8 SwitchIdx, uint8 PortIdx,

<span id="page-149-4"></span>EthTrcv\_PhyLoopbackModeType Mode

d

c

<span id="page-149-3"></span>**[SWS\_EthSwt\_91023] Definition of API function EthSwt\_SetPortLoopbackMode**

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

Ethernet switch port is not available)

Ethernet switch port was activated successfully.

E\_NOT\_OK: the port mirroring loop-back mode for the indexed Ethernet switch port was not activated successfully. (i.e. indexed

PortIdx Index of the port at the addressed switch

Mode Loop-back mode to be activated

*Return value* Std\_ReturnType E\_OK: the port mirroring loop-back back mode for the indexed

dThe function [EthSwt\\_SetPortLoopbackMode](#page-149-4) shall forward the call with the given loop-back mode by calling the function EthTrcv\_SetPhyLoopbackMode of the ref-

dThe function [EthSwt\\_SetPortLoopbackMode](#page-149-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtSetPortLoopbackModeApi](#page-202-1).c

150 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Description* Activates a given test loop-back mode of the indexed Ethernet switch port.

<span id="page-150-0"></span>**8.3.50 EthSwt\_SetPortTxMode**

d

c

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Service Name* EthSwt\_SetPortTxMode

*Service ID [hex]* 0x3c

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-150-2"></span>**[SWS\_EthSwt\_00340]**

net Transceiver Driver.c

<span id="page-150-1"></span>**[SWS\_EthSwt\_00344]**

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType EthSwt\_SetPortTxMode ( uint8 SwitchIdx, uint8 PortIdx,

<span id="page-150-3"></span>**[SWS\_EthSwt\_91024] Definition of API function EthSwt\_SetPortTxMode**

<span id="page-150-4"></span>EthTrcv\_PhyTxModeType Mode

*Description* Activates a given transmission mode of the indexed Ethernet switch port.

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

E\_NOT\_OK: the port Tx mode for the indexed Ethernet switch port was not activated successfully. (i.e. indexed Ethernet switch port

PortIdx Index of the port at the addressed switch

Mode Transmission mode to be activated

*Return value* Std\_ReturnType E\_OK: the port Tx mode for the indexed Ethernet switch port was

dThe function [EthSwt\\_SetPortTxMode](#page-150-4) shall forward the call with the given transmission mode by calling the function EthTrcv\_SetPhyTxMode of the referenced Ether-

dThe function [EthSwt\\_SetPortTxMode](#page-150-4) shall be pre compile time configurable

151 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

On/Off by the configuration parameter: [EthSwtSetPortTxModeApi](#page-203-2).c

activated successfully.

is not available)

<span id="page-151-0"></span>**8.3.51 EthSwt\_RunPortCableDiagnostic**

*Service Name* EthSwt\_RunPortCableDiagnostic

)

Idx.

<span id="page-151-1"></span>**8.3.52 EthSwt\_GetPortCableDiagnosticsResult**

*Service Name* EthSwt\_GetPortCableDiagnosticsResult

)

*Syntax* Std\_ReturnType EthSwt\_GetPortCableDiagnosticsResult (

EthTrcv\_CableDiagResultType\* ResultPtr

<span id="page-151-4"></span>5

152 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

uint8 SwitchIdx, uint8 PortIdx,

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Service ID [hex]* 0x45

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

ernet Transceiver Driver.c

*Parameters (in)*

c

**ticsResult**

d

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType EthSwt\_RunPortCableDiagnostic ( uint8 SwitchIdxIdx, uint8 PortIdx

**tic** d

<span id="page-151-6"></span>**[SWS\_EthSwt\_91011] Definition of API function EthSwt\_RunPortCableDiagnos-**

*Reentrancy* Reentrant for different SwitchIdx and PortIdx. Non reentrant for the same SwitchIdx and Port

<span id="page-151-3"></span>Driver.

*Return value* Std\_ReturnType E\_OK: The trigger to run the cable diagnostic has been accepted

accepted *Description* Trigger the cable diagnostics of the given Ethernet Switch port (PortIdx) by calling EthTrcv\_Run CableDiagnostic of the referenced Ethernet transceiver.

<span id="page-151-5"></span>**[SWS\_EthSwt\_00429]** dThe function [EthSwt\\_RunPortCableDiagnostic](#page-151-3) shall forward the call by calling EthTrcv\_RunCableDiagnostic of the referenced Eth-

<span id="page-151-2"></span>**[SWS\_EthSwt\_91025] Definition of API function EthSwt\_GetPortCableDiagnos-**

PortIdx Index of the port at the addressed switch.

SwitchIdxIdx Index of the switch within the context of the Ethernet Switch

E\_NOT\_OK: The trigger to run the cable diagnostic has not been

4

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

*Parameters (out)* ResultPtr Pointer to the location where the cable diagnostics result shall be stored *Return value* Std\_ReturnType E\_OK:the port cable diagnostic result for the indexed Ethernet

*Description* Retrieves the cable diagnostics result of the indexed Ethernet switch port respectively the

dThe function [EthSwt\\_GetPortCableDiagnosticsResult](#page-151-4) shall obtain the cable diagnostics result by calling the function EthTrcv\_GetCableDiagnosticsResult

dThe function [EthSwt\\_GetPortCableDiagnosticsResult](#page-151-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetPortCableDi-](#page-191-2)

153 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

referenced Ethernet Transceiver Driver.

switch port was obtained successfully.

Ethernet switch port is not available)

E\_NOT\_OK: the port cable diagnostic result for the indexed Ethernet switch port was not obtained successfully. (i.e. indexed

*Service ID [hex]* 0x3f

*Parameters (inout)* None

*Available via* EthSwt.h

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

of the referenced Ethernet Transceiver Driver.c

<span id="page-152-1"></span>**[SWS\_EthSwt\_00346]**

<span id="page-152-0"></span>**[SWS\_EthSwt\_00350]**

[agnosticsResultApi](#page-191-2).c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-153-0"></span>**8.3.53 EthSwt\_GetCfgDataRaw**

d

c

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Service Name* EthSwt\_GetCfgDataRaw

<span id="page-153-3"></span>)

*Service ID [hex]* 0x41

*Parameters (inout)* None

*Available via* EthSwt.h

GetCfgRaw is set to TRUE.c

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-153-1"></span>**[SWS\_EthSwt\_00403]**

turn E\_OK.c

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthSwt\_GetCfgDataRaw ( uint8 SwitchIdx, uint32 Offset, uint16 Length, uint8\* BufferPtr

<span id="page-153-2"></span>**[SWS\_EthSwt\_91030] Definition of API function EthSwt\_GetCfgDataRaw**

SwitchIdx Index of the Ethernet switch within the context of the Ethernet

Offset Offset of the Ethernet switch memory from where the reading

indexed Ethernet switch is not available)

E\_NOT\_OK: the data read was not triggered successfully (i.e.

Switch Driver

Length Length of data in bytes that shall be copied

starts

dThe function [EthSwt\\_GetCfgDataRaw](#page-153-3) shall only be available if parameter EthSwt-

**[SWS\_EthSwt\_00404]** dWhen calling the function [EthSwt\\_GetCfgDataRaw](#page-153-3), the function shall check the access to the Ethernet switch driver. If the check fails, the function shall raise the extended production error [ETHSWT\\_E\\_ACCESS](#page-88-5) and return E\_NOT\_OK, otherwise pass the extended production error [ETHSWT\\_E\\_ACCESS](#page-88-5) and re-

154 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Parameters (out)* BufferPtr Pointer to the location where the data shall be copied *Return value* Std\_ReturnType E\_OK: the data read was triggered successfully

*Description* Retrieves the data in memory of the indexed Ethernet switch in variable length

<span id="page-154-0"></span>**8.3.54 EthSwt\_GetCfgDataInfo**

d

c

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Service Name* EthSwt\_GetCfgDataInfo

*Service ID [hex]* 0x42

*Parameters (inout)* None

*Available via* EthSwt.h

GetCfgRaw is set to TRUE.c

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-154-1"></span>**[SWS\_EthSwt\_00405]**

turn E\_OK.c

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-154-3"></span>)

*Syntax* Std\_ReturnType EthSwt\_GetCfgDataInfo ( uint8 SwitchIdx, uint32\* DataSizePtr, uint32\* DataAdressPtr

<span id="page-154-2"></span>**[SWS\_EthSwt\_91031] Definition of API function EthSwt\_GetCfgDataInfo**

*Parameters (in)* SwitchIdx Index of the Ethernet switch within the context of the Ethernet

*Description* Retrieves the total size of data and the memory start address of the indexed Ethernet Switch.

dThe function [EthSwt\\_GetCfgDataInfo](#page-154-3) shall only be available if parameter EthSwt-

**[SWS\_EthSwt\_00406]** dWhen calling the function [EthSwt\\_GetCfgDataInfo](#page-154-3), the function shall check the access to the Ethernet switch driver. If the check fails, the function shall raise the extended production error [ETHSWT\\_E\\_ACCESS](#page-88-5) and return E\_NOT\_OK, otherwise pass the extended production error [ETHSWT\\_E\\_ACCESS](#page-88-5) and re-

155 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Return value* Std\_ReturnType E\_OK: the data was obtained successfully

Switch Driver

data shall be copied

DataAdressPtr Pointer to the location where the start address of the

DataSizePtr Pointer to the location where the total size of the configuration

Ethernet switch is not available)

configuration registers shall be copied

E\_NOT\_OK: the data was not obtained successfully. (i.e. indexed

<span id="page-155-0"></span>**8.3.55 EthSwt\_PortLinkStateRequest**

*Service Name* EthSwt\_PortLinkStateRequest

)

Idx.

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

shall return E\_NOT\_OK.c

*Parameters (in)*

c

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType EthSwt\_PortLinkStateRequest ( uint8 SwitchIdx, uint8 PortIdx,

<span id="page-155-2"></span>**[SWS\_EthSwt\_91123] Definition of API function EthSwt\_PortLinkStateRequest** d

<span id="page-155-1"></span>EthTrcv\_LinkStateType PortLinkState

*Reentrancy* Reentrant for different SwitchIdx and PortIdx. Non reentrant for the same SwitchIdx and Port

Driver. PortIdx Index of the port at the addressed switch.

*Return value* Std\_ReturnType E\_OK: Request has been accepted and if the function call is in

*Description* Request a link state by calling EthTrcv\_TransceiverLinkStateRequest with the TrcvIdx of the

**[SWS\_EthSwt\_00415]** dThe function [EthSwt\\_PortLinkStateRequest](#page-155-1) shall request the given link state for the indexed Ethernet switch port of the switch by calling the EthTrcv\_TransceiverLinkStateRequest with the given EthTrcv\_- LinkStateType. If the EthSwtPort does not reference an EthTrcv, then the function

156 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

SwitchIdx Index of the switch within the context of the Ethernet Switch

PortLinkState The Ethernet link state of a physical Ethernet connection.

ETHSWT\_STATE\_ACTIVE

Ethernet transceiver which is referenced by the Ethernet Switch port (PortIdx).

state ETHSWT\_STATE\_PORTINIT\_COMPLETED or

Ethernet switch port does not reference an EthTrcv)

E\_NOT\_OK: Request has not been accepted. (e.g. the indexed

<span id="page-156-0"></span>**8.3.56 EthSwt\_GetMaxQueueBufferFillLevel**

*Service Name* EthSwt\_GetMaxQueueBufferFillLevel

)

Idx.

Idx

*Parameters (out)* SwitchPortEgressMax

*Upstream requirements:* [SRS\\_Eth\\_00119](#page-21-3)

*Upstream requirements:* [SRS\\_Eth\\_00119](#page-21-3)

*Service ID [hex]* 0x48

*Parameters (inout)* None

*Available via* EthSwt.h

<span id="page-156-1"></span>**[SWS\_EthSwt\_00430]**

<span id="page-156-2"></span>**[SWS\_EthSwt\_00431]**

*Parameters (in)*

c

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType EthSwt\_GetMaxQueueBufferFillLevel (

uint8 SwitchPortEgressQueueIdx,

<span id="page-156-3"></span>uint8 SwitchIdx, uint8 SwitchPortIdx,

SwitchPortEgressQueue

QueueBufferFillLevelPtr

mum amount of allocated queue buffer since the last read out.c

reset to 0x00000000 explicitly, if it is not done by the hardware.c

**Level** d

<span id="page-156-4"></span>**[SWS\_EthSwt\_91050] Definition of API function EthSwt\_GetMaxQueueBufferFill**

uint32\* SwitchPortEgressMaxQueueBufferFillLevelPtr

Switch Driver.

Ethernet switch.

SwitchIdx Index of the Ethernet switch within the context of the Ethernet

Index of the egress queue of the addressed Ethernet switch port

Pointer to a memory location, where the maximum amount of allocated queue buffer (in bytes) since the last read out shall be

pointed to by SwitchPortEgressMaxQueueBufferFillLevelPtr. E\_NOT\_OK: The maximal queue buffer level could not be obtained

SwitchPortIdx Index of the Ethernet switch egress port at the addressed

switch egress port. If the Ethernet switch hardware does not support Ethernet switch port based maximal queue buffer level, the content of SwitchPortEgressMaxQueueBufferFillLevelPtr

*Reentrancy* Reentrant for different SwitchIdx and PortIdx. Non reentrant for the same SwitchIdx and Port

stored *Return value* Std\_ReturnType E\_OK: The queue buffer fill level was written to the address

*Description* The function retrieves the maximum amount of allocated queue buffer of the indexed Ethernet

shall be set to 0xFFFFFFFF. This API may be called by e.g. a CDD.

dThe function [EthSwt\\_GetMaxQueueBufferFillLevel](#page-156-3) shall read out the maxi-

dWhen the maximum amount of allocated queue buffer is read out, the value shall be

157 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-157-2"></span>**[SWS\_EthSwt\_00432]**

[FillLevelApi](#page-190-2).c

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-19-7)

<span id="page-157-0"></span>**8.3.57 EthSwt\_GetRxMgmtObject**

*Service Name* EthSwt\_GetRxMgmtObject

)

*Service ID [hex]* 0x47

*Parameters (inout)* None

*Available via* EthSwt.h

<span id="page-157-1"></span>**8.3.58 EthSwt\_GetTxMgmtObject**

*Service Name* EthSwt\_GetTxMgmtObject

)

*Service ID [hex]* 0x44

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType EthSwt\_GetTxMgmtObject ( uint8 CtrlIdx,

Eth\_BufIdxType BufIdx,

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType EthSwt\_GetRxMgmtObject ( uint8 CtrlIdx,

Eth\_DataType\* DataPtr,

*Parameters (in)* CtrlIdx Index of an Ethernet Interface controller

*Parameters (out)* MgmtObjectPtr Pointer to the management object.

*Description* Obtains the MgmtObject of the (in this context) unique DataPtr.

*Return value* Std\_ReturnType E\_OK: success

DataPtr Ethernet data pointer

<span id="page-157-4"></span>**[SWS\_EthSwt\_91039] Definition of API function EthSwt\_GetTxMgmtObject** d

[EthSwt\\_MgmtObjectType\\*\\*](#page-96-3) MgmtObjectPtr

5

158 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

E\_NOT\_OK: management object could not be obtained

dThe function [EthSwt\\_GetMaxQueueBufferFillLevel](#page-156-3) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetMaxQueueBuffer-](#page-190-2)

<span id="page-157-3"></span>**[SWS\_EthSwt\_91038] Definition of API function EthSwt\_GetRxMgmtObject** d

[EthSwt\\_MgmtObjectType\\*\\*](#page-96-3) MgmtObjectPtr

E\_NOT\_OK: management object could not be obtained

4

BufIdx Ethernet Rx Buffer index

<span id="page-158-1"></span>**[SWS\_EthSwt\_91124] Definition of API function EthSwt\_MacSecUpdateSecY**

[const EthSwt\\_MgmtInfoType\\*](#page-92-4) MgmtInfoPtr, const Mka\_MacSecConfigType\* MACsecCfgPtr,

MgmtInfoPtr Pointer to the management information within the context of an

MACsecCfgPtr Pointer to the structure to configure a MACsec Entity (SecY)

has not been accepted

TxSci Secure Channel Identifier for the MACsec's Transmission Secure

parameters. A Transmission Secure Channel with the provided SCI shall be configured during the first call. A pointer to a MACsec Basic Parameters Configuration file shall be provided to

SwtPortIdx).

channel

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

159 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Description* Requests the Ethernet Switch to update the SecY/PAC of the PHY with the provided

create the Secure Channel. **Tags:** atp.Status=draft

Ethernet Switch Driver. SwitchIdx in context of EthSwt (EthSwt Config/EthSwtIdx), PortIdx in context of EthSwt (EthSwtPort/Eth

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

*Parameters (in)* CtrlIdx Index of an Ethernet Interface controller

*Parameters (out)* MgmtObjectPtr Pointer to the management object.

*Description* Obtains the MgmtObject of the (in this context) unique BufIdx.

*Return value* Std\_ReturnType E\_OK: success

*Reentrancy* Reentrant

*Parameters (inout)* None

*Available via* EthSwt.h

*Status:* DRAFT

*Parameters (in)*

*Service ID [hex]* 0x4d

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Sync/Async* Asynchronous

<span id="page-158-0"></span>**8.3.59 EthSwt\_MacSecUpdateSecY**

*Service Name* EthSwt\_MacSecUpdateSecY (draft)

)

*Syntax* Std\_ReturnType EthSwt\_MacSecUpdateSecY (

uint64 TxSci

c

d

c

<span id="page-159-0"></span>**8.3.60 EthSwt\_MacSecUpdateSecYNotification**

*Service Name* EthSwt\_MacSecUpdateSecYNotification (draft)

)

*Syntax* void EthSwt\_MacSecUpdateSecYNotification (

Std\_ReturnType Result

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

*Description* Callback to notify that EthTrcv\_EthSwitchMacSecUpdateSecY has finished.

<span id="page-159-2"></span>**[SWS\_EthSwt\_91125] Definition of API function EthSwt\_MacSecInitRxSc**

[const EthSwt\\_MgmtInfoType\\*](#page-92-4) MgmtInfoPtr,

5

160 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Tags:** atp.Status=draft

**YNotification**

*Parameters (in)*

d

c

d

*Status:* DRAFT

*Service ID [hex]* 0x58

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthSwt.h

*Status:* DRAFT

*Service ID [hex]* 0x4e

<span id="page-159-1"></span>**8.3.61 EthSwt\_MacSecInitRxSc**

*Service Name* EthSwt\_MacSecInitRxSc (draft)

)

*Syntax* Std\_ReturnType EthSwt\_MacSecInitRxSc (

uint64 Sci

*Sync/Async* Synchronous

<span id="page-159-3"></span>**[SWS\_EthSwt\_91135] Definition of callback function EthSwt\_MacSecUpdateSec**

[const EthSwt\\_MgmtInfoType\\*](#page-92-4) MgmtInfoPtr,

MgmtInfoPtr Pointer to the management information within the context of an

Result E\_OK: EthTrcv\_EthSwitchMacSecUpdateSecY has finished and

SwitchMacSecUpdateSecY

SwtPortIdx).

Ethernet Switch Driver. SwitchIdx in context of EthSwt (EthSwt Config/EthSwtIdx), PortIdx in context of EthSwt (EthSwtPort/Eth

SecY is updated with the provided parameters of EthTrcv\_Eth

E\_NOT\_OK: SecY has not been updated with the provided parameters of EthTrcv\_EthSwitchMacSecUpdateSecY.

Ethernet Switch Driver. SwitchIdx in context of EthSwt (EthSwt Config/EthSwtIdx), PortIdx in context of EthSwt (EthSwtPort/Eth

4

SwtPortIdx).

channel

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Requests the Ethernet Switch Driver to configure a Reception Secure Channel for the given

<span id="page-160-1"></span>**[SWS\_EthSwt\_91126] Definition of API function EthSwt\_MacSecResetRxSc**

[const EthSwt\\_MgmtInfoType\\*](#page-92-4) MgmtInfoPtr,

MgmtInfoPtr Pointer to the management information within the context of an

Sci Secure Channel Identifier for the MACsec's Reception Secure

has not been accepted

SwtPortIdx).

channel

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Requests the Ethernet Switch Driver to reset to default the MACsec values of the Reception Secure Channel for the given Secure Channel Identifier.

161 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Ethernet Switch Driver. SwitchIdx in context of EthSwt (EthSwt Config/EthSwtIdx), PortIdx in context of EthSwt (EthSwtPort/Eth

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

MgmtInfoPtr Pointer to the management information within the context of an

Sci Secure Channel Identifier for the MACsec's Reception Secure

has not been accepted

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

Secure Channel Identifier. **Tags:** atp.Status=draft

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Status:* DRAFT

*Parameters (in)*

*Service ID [hex]* 0x4f

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Sync/Async* Synchronous

<span id="page-160-0"></span>**8.3.62 EthSwt\_MacSecResetRxSc**

*Service Name* EthSwt\_MacSecResetRxSc (draft)

)

*Syntax* Std\_ReturnType EthSwt\_MacSecResetRxSc (

**Tags:** atp.Status=draft

uint64 Sci

*Parameters (in)*

c

d

c

<span id="page-161-0"></span>**8.3.63 EthSwt\_MacSecAddTxSa**

*Service Name* EthSwt\_MacSecAddTxSa (draft)

)

*Service ID [hex]* 0x50

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

c

*Parameters (in)*

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType EthSwt\_MacSecAddTxSa (

boolean Active

**Tags:** atp.Status=draft

uint8 An, uint64 NextPn, uint32 Ssci,

*Status:* DRAFT

d

<span id="page-161-1"></span>**[SWS\_EthSwt\_91127] Definition of API function EthSwt\_MacSecAddTxSa**

[const EthSwt\\_MgmtInfoType\\*](#page-92-4) MgmtInfoPtr,

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's transmission secure

the MACsec's transmission secure association

NextPn Next accepted Packet Number in the MACsec's transmission

Active Boolean to enable/disable the MACsec's transmission secure

Transceiver. The Short Secure Channel Identifier is included to support XPN configurations.

has not been accepted

SwtPortIdx).

association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

162 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Description* Requests the Ethernet Switch Driver to create a Transmission Secure Association in the

secure association Ssci Short Secure Channel Identifiert used in the MACsec's transmission secure association KeysPtr Pointer to the SAKs Key (and needed Key information) to use in

Ethernet Switch Driver. SwitchIdx in context of EthSwt (EthSwt Config/EthSwtIdx), PortIdx in context of EthSwt (EthSwtPort/Eth

const Mka\_SakKeyPtrType\* KeysPtr,

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

<span id="page-162-0"></span>**8.3.64 EthSwt\_MacSecAddTxSaNotification**

*Service Name* EthSwt\_MacSecAddTxSaNotification (draft)

)

*Syntax* void EthSwt\_MacSecAddTxSaNotification (

Std\_ReturnType Result

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

*Description* Callback to notify that EthTrcv\_EthSwitchMacSecAddTxSa has finished.

<span id="page-162-2"></span>**[SWS\_EthSwt\_91128] Definition of API function EthSwt\_MacSecUpdateTxSa**

[const EthSwt\\_MgmtInfoType\\*](#page-92-4) MgmtInfoPtr,

5

163 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Tags:** atp.Status=draft

**Notification**

*Parameters (in)*

d

c

d

*Status:* DRAFT

*Service ID [hex]* 0x59

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthSwt.h

*Status:* DRAFT

*Service ID [hex]* 0x51

<span id="page-162-1"></span>**8.3.65 EthSwt\_MacSecUpdateTxSa**

*Service Name* EthSwt\_MacSecUpdateTxSa (draft)

)

*Syntax* Std\_ReturnType EthSwt\_MacSecUpdateTxSa (

uint8 An, uint64 NextPn, boolean Active

*Sync/Async* Synchronous

<span id="page-162-3"></span>**[SWS\_EthSwt\_91136] Definition of callback function EthSwt\_MacSecAddTxSa**

[const EthSwt\\_MgmtInfoType\\*](#page-92-4) MgmtInfoPtr,

MgmtInfoPtr Pointer to the management information within the context of an

Result E\_OK: EthTrcv\_EthSwitchMacSecAddTxSa has finished and

Transmission Secure Association is created

through EthTrcv\_EthSwitchMacSecAddTxSa.

SwtPortIdx).

Ethernet Switch Driver. SwitchIdx in context of EthSwt (EthSwt Config/EthSwtIdx), PortIdx in context of EthSwt (EthSwtPort/Eth

E\_NOT\_OK: The Transmission Secure Association is not created

Ethernet Switch Driver. SwitchIdx in context of EthSwt (EthSwt Config/EthSwtIdx), PortIdx in context of EthSwt (EthSwtPort/Eth

4

SwtPortIdx).

association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Requests the Ethernet Switch Driver to update the Transmission Secure Association with the

<span id="page-163-1"></span>**[SWS\_EthSwt\_91129] Definition of API function EthSwt\_MacSecDeleteTxSa**

[const EthSwt\\_MgmtInfoType\\*](#page-92-4) MgmtInfoPtr,

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

**Tags:** atp.Status=draft

secure association

has not been accepted

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's transmission secure

NextPn Next accepted Packet Number in the MACsec's transmission

Active Boolean to enable/disable the MACsec's transmission secure

given Packet Number. The Active parameter is included to change the specified AN status.

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's transmission secure

SwtPortIdx).

association

has not been accepted

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

5

164 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Ethernet Switch Driver. SwitchIdx in context of EthSwt (EthSwt Config/EthSwtIdx), PortIdx in context of EthSwt (EthSwtPort/Eth

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Status:* DRAFT

*Parameters (in)*

*Service ID [hex]* 0x52

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

<span id="page-163-0"></span>**8.3.66 EthSwt\_MacSecDeleteTxSa**

*Service Name* EthSwt\_MacSecDeleteTxSa (draft)

)

*Syntax* Std\_ReturnType EthSwt\_MacSecDeleteTxSa (

uint8 An

*Parameters (in)*

c

d

4 *Description* Request the Ethernet Switch Driver to remove the Transmission Secure Association identified

<span id="page-164-1"></span>**[SWS\_EthSwt\_91130] Definition of API function EthSwt\_MacSecAddRxSa**

[const EthSwt\\_MgmtInfoType\\*](#page-92-4) MgmtInfoPtr,

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's reception secure

LowestPn Lowest accepted Packet Number in the MACsec's reception

Ssci Short Secure Channel Identifiert used in the MACsec's reception

KeysPtr Pointer to the SAKs Key (and needed Key information) to use in the MACsec's reception secure association

Active Boolean to enable/disable the MACsec's reception secure

has not been accepted

Transceiver. The Short Secure Channel Identifier is included to support XPN configurations.

SwtPortIdx).

association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

165 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Description* Request the Ethernet Switch Driver to create a Reception Secure Association in the

**Tags:** atp.Status=draft

secure association

secure association

Ethernet Switch Driver. SwitchIdx in context of EthSwt (EthSwt Config/EthSwtIdx), PortIdx in context of EthSwt (EthSwtPort/Eth

const Mka\_SakKeyPtrType\* KeysPtr,

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

by the provided Association Number.

**Tags:** atp.Status=draft

*Available via* EthSwt.h

*Status:* DRAFT

<span id="page-164-0"></span>**8.3.67 EthSwt\_MacSecAddRxSa**

*Service Name* EthSwt\_MacSecAddRxSa (draft)

)

*Service ID [hex]* 0x53

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

c

*Parameters (in)*

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType EthSwt\_MacSecAddRxSa (

boolean Active

uint8 An, uint64 LowestPn, uint32 Ssci,

c

d

<span id="page-165-0"></span>**8.3.68 EthSwt\_MacSecAddRxSaNotification**

*Service Name* EthSwt\_MacSecAddRxSaNotification (draft)

)

*Syntax* void EthSwt\_MacSecAddRxSaNotification (

Std\_ReturnType Result

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

*Description* Callback to notify that EthTrcv\_SwitchMacSecAddRxSa has finished.

<span id="page-165-2"></span>**[SWS\_EthSwt\_91131] Definition of API function EthSwt\_MacSecUpdateRxSa**

[const EthSwt\\_MgmtInfoType\\*](#page-92-4) MgmtInfoPtr,

5

166 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Tags:** atp.Status=draft

**Notification**

*Parameters (in)*

d

c

d

*Status:* DRAFT

*Service ID [hex]* 0x5a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthSwt.h

*Status:* DRAFT

*Service ID [hex]* 0x54

<span id="page-165-1"></span>**8.3.69 EthSwt\_MacSecUpdateRxSa**

*Service Name* EthSwt\_MacSecUpdateRxSa (draft)

)

*Syntax* Std\_ReturnType EthSwt\_MacSecUpdateRxSa (

uint8 An, uint64 LowestPn, boolean Active

*Sync/Async* Synchronous

<span id="page-165-3"></span>**[SWS\_EthSwt\_91137] Definition of callback function EthSwt\_MacSecAddRxSa**

[const EthSwt\\_MgmtInfoType\\*](#page-92-4) MgmtInfoPtr,

MgmtInfoPtr Pointer to the management information within the context of an

Reception Secure Association is created

through EthTrcv\_SwitchMacSecAddRxSa.

Result E\_OK: EthTrcv\_SwitchMacSecAddRxSa has finished and

SwtPortIdx).

Ethernet Switch Driver. SwitchIdx in context of EthSwt (EthSwt Config/EthSwtIdx), PortIdx in context of EthSwt (EthSwtPort/Eth

E\_NOT\_OK: The Reception Secure Association is not created

Ethernet Switch Driver. SwitchIdx in context of EthSwt (EthSwt Config/EthSwtIdx), PortIdx in context of EthSwt (EthSwtPort/Eth

4

SwtPortIdx).

association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Switch Driver to update the Reception Secure Association with the given

<span id="page-166-1"></span>**[SWS\_EthSwt\_91132] Definition of API function EthSwt\_MacSecDeleteRxSa**

[const EthSwt\\_MgmtInfoType\\*](#page-92-4) MgmtInfoPtr,

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's reception secure

has not been accepted

SwtPortIdx).

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

5

167 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Ethernet Switch Driver. SwitchIdx in context of EthSwt (EthSwt Config/EthSwtIdx), PortIdx in context of EthSwt (EthSwtPort/Eth

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

**Tags:** atp.Status=draft

secure association

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's reception secure

LowestPn Lowest accepted Packet Number in the MACsec's reception

Active Boolean to enable/disable the MACsec's reception secure

has not been accepted

Packet Number. The Active parameter is included to change the specified AN status.

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Status:* DRAFT

*Parameters (in)*

*Service ID [hex]* 0x55

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

<span id="page-166-0"></span>**8.3.70 EthSwt\_MacSecDeleteRxSa**

*Service Name* EthSwt\_MacSecDeleteRxSa (draft)

)

*Syntax* Std\_ReturnType EthSwt\_MacSecDeleteRxSa (

uint8 An

*Parameters (in)*

c

d

4 *Description* Request the Ethernet Switch Driver to remove the Reception Secure Association identified by

<span id="page-167-1"></span>**[SWS\_EthSwt\_91133] Definition of API function EthSwt\_MacSecGetTxSaNextPn**

[const EthSwt\\_MgmtInfoType\\*](#page-92-4) MgmtInfoPtr,

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's reception secure

SwtPortIdx).

association

Entity (SecY)

has not been accepted

*Parameters (out)* NextPnPtr Pointer to the Next Packet Number read out from the MACsec

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Switch Driver to return the Packet Number that is used for the next packet

168 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Ethernet Switch Driver. SwitchIdx in context of EthSwt (EthSwt Config/EthSwtIdx), PortIdx in context of EthSwt (EthSwtPort/Eth

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

in the given Transmission Secure Association.

**Tags:** atp.Status=draft

the provided Association Number.

**Tags:** atp.Status=draft

*Available via* EthSwt.h

*Status:* DRAFT

*Parameters (in)*

*Service ID [hex]* 0x56

*Parameters (inout)* None

*Available via* EthSwt.h

*Sync/Async* Synchronous

<span id="page-167-0"></span>**8.3.71 EthSwt\_MacSecGetTxSaNextPn**

*Service Name* EthSwt\_MacSecGetTxSaNextPn (draft)

)

uint8 An,

*Syntax* Std\_ReturnType EthSwt\_MacSecGetTxSaNextPn (

uint64\* NextPnPtr

c

d

c

Ethernet Switch Driver. SwitchIdx in context of EthSwt (EthSwt Config/EthSwtIdx), PortIdx in context of EthSwt (EthSwtPort/Eth

<span id="page-168-0"></span>**8.3.72 EthSwt\_MacSecGetMacSecStatistics**

*Service Name* EthSwt\_MacSecGetMacSecStatistics (draft)

)

*Syntax* Std\_ReturnType EthSwt\_MacSecGetMacSecStatistics (

*Description* Request the Ethernet Switch Driver to provide MACsec statistics.

**Tags:** atp.Status=draft

<span id="page-168-1"></span>**8.3.73 EthSwt\_MacSecGetMacSecStatisticsNotification**

*Service Name* EthSwt\_MacSecGetMacSecStatisticsNotification (draft)

)

*Syntax* void EthSwt\_MacSecGetMacSecStatisticsNotification (

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

Std\_ReturnType Result

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

**Statistics**

d

c

d

*Status:* DRAFT

*Service ID [hex]* 0x57

*Parameters (inout)* None

*Available via* EthSwt.h

**StatisticsNotification**

*Service ID [hex]* 0x5b

*Sync/Async* Synchronous

*Status:* DRAFT

*Sync/Async* Asynchronous

<span id="page-168-2"></span>**[SWS\_EthSwt\_91134] Definition of API function EthSwt\_MacSecGetMacSec**

[const EthSwt\\_MgmtInfoType\\*](#page-92-4) MgmtInfoPtr, Mka\_Stats\_SecYType\* MacSecStatsPtr

*Parameters (in)* MgmtInfoPtr Pointer to the management information within the context of an

*Parameters (out)* MacSecStatsPtr Pointer to a structure including the MACsec statistics of an MKA participant *Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

<span id="page-168-3"></span>**[SWS\_EthSwt\_91138] Definition of callback function EthSwt\_MacSecGetMacSec**

[const EthSwt\\_MgmtInfoType\\*](#page-92-4) MgmtInfoPtr,

5

169 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

SwtPortIdx).

has not been accepted

Ethernet Switch Driver. SwitchIdx in context of EthSwt (EthSwt Config/EthSwtIdx), PortIdx in context of EthSwt (EthSwtPort/Eth

E\_NOT\_OK: MacSecStatistics have not been received.

4

*Description* Callback to notify that EthTrcv\_SwitchMacSecGetMacSecStatistics has finished and provide

<span id="page-169-1"></span>**[SWS\_EthSwt\_91139] Definition of API function EthSwt\_MacSecSetControlled**

the requested statistics. **Tags:** atp.Status=draft

<span id="page-169-0"></span>**8.3.74 EthSwt\_MacSecSetControlledPortEnabled**

*Service Name* EthSwt\_MacSecSetControlledPortEnabled (draft)

)

*Syntax* Std\_ReturnType EthSwt\_MacSecSetControlledPortEnabled (

boolean ControlledPortEnabled

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

*Description* Requests to set the Controlled Port enabled parameter of a PAE.

**Tags:** atp.Status=draft

[const EthSwt\\_MgmtInfoType\\*](#page-92-4) MgmtInfoPtr,

MgmtInfoPtr Pointer to the management information within the context of an

SwtPortIdx).

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

170 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

ControlledPortEnabled Boolean to activate the Controlled Port of the PAE

has not been accepted

Ethernet Switch Driver. SwitchIdx in context of EthSwt (EthSwt Config/EthSwtIdx), PortIdx in context of EthSwt (EthSwtPort/Eth

*Parameters (in)*

c

d

c

**PortEnabled**

*Parameters (in)*

*Status:* DRAFT

*Service ID [hex]* 0x5c

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthSwt.h

SwtPortIdx).

Result E\_OK: MacSecStatistics have been received

MgmtInfoPtr Pointer to the management information within the context of an

<span id="page-170-0"></span>**8.3.75 EthSwt\_ExtractStreamHandleIdx**

*Upstream requirements:* [FO\\_RS\\_Fw\\_00011](#page-19-6)

)

*Service Name* EthSwt\_ExtractStreamHandleIdx (draft)

*Syntax* Std\_ReturnType EthSwt\_ExtractStreamHandleIdx (

uint16 LenByte,

**Tags:** atp.Status=draft

<span id="page-170-1"></span>**8.3.76 EthSwt\_GetStreamHandleIdxStatistics**

<span id="page-170-4"></span>const Eth\_DataType\* DataPtr,

*Parameters (in)* DataPtr Pointer to payload of received Ethernet frame.

*Parameters (out)* StreamHandleIdxPtr Pointer to the StreamHandleIdx extracted from the network packet

*Description* Extracts the StreamHandleIdx from the switch vendor specific part of the network packet header

<span id="page-170-2"></span>**[SWS\_EthSwt\_91042] Definition of API function EthSwt\_GetStreamStatistics**

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver 5

171 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Return value* Std\_ReturnType E\_OK: The operation was carried out successfully

LenByte Length (bytes) of the payload in received frame.

<span id="page-170-5"></span>E\_NOT\_OK: The operation failed to execute

uint16\* StreamHandleIdxPtr

*Status:* DRAFT

*Service ID [hex]* 0x5d

*Parameters (inout)* None

*Available via* EthSwt.h

*Status:* DRAFT

*Service ID [hex]* 0x5e

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Upstream requirements:* [FO\\_RS\\_Fw\\_00011](#page-19-6)

*Service Name* EthSwt\_GetStreamStatistics (draft)

)

*Syntax* void EthSwt\_GetStreamStatistics (

<span id="page-170-6"></span>uint8 SwitchIdx

*Sync/Async* Synchronous *Reentrancy* Reentrant

d

c

d

<span id="page-170-3"></span>**[SWS\_EthSwt\_91043] Definition of API function EthSwt\_ExtractStreamHandleIdx**

4

*Description* Requests the statistics (bucket counter values) of an Ethernet switch of all configured streams.

<span id="page-171-1"></span>**[SWS\_EthSwt\_91041] Definition of API function EthSwt\_SetStreamState**

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver StreamHandleIdx Pointer to the StreamHandleIdx for which the status shall be set

module to control the activity status of a configured stream (given with StreamHandleIdx) within

StreamActivityStatus Activity status of the StreamHandleIdx (True = active, False =

<span id="page-171-3"></span>inactive) to be set

*Description* This function is called by an upper layer application (e.g. diagnostic application) via the EthIf

172 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

an dedicated Ethernet switch (given with SwitchIdx).

**Tags:** atp.Status=draft

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthSwt.h

<span id="page-171-0"></span>**8.3.77 EthSwt\_SetStreamState**

*Status:* DRAFT

*Service ID [hex]* 0x5f

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthSwt.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Upstream requirements:* [FO\\_RS\\_Fw\\_00011](#page-19-6)

*Service Name* EthSwt\_SetStreamState (draft) *Syntax* void EthSwt\_SetStreamState (

)

<span id="page-171-2"></span>uint8 SwitchIdx, uint8 StreamHandleIdx, boolean StreamActivityStatus

**Tags:** atp.Status=draft

c

d

c

<span id="page-172-0"></span>**8.4 Callback notifications**

**rationResultCallback>**

*Service ID [hex]* 0x1b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-172-3"></span>**[SWS\_EthSwt\_00194]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* EthSwtExternals.h

d

c

calls.c

<span id="page-172-1"></span>**8.4.1 EthSwtPersistentConfigurationResultCallback**

*Upstream requirements:* [SRS\\_Eth\\_00122,](#page-21-0) [SRS\\_Eth\\_00087](#page-20-2)

*Service Name* <EthSwtPersistentConfigurationResultCallback>

*Upstream requirements:* [SRS\\_Eth\\_00122,](#page-21-0) [SRS\\_Eth\\_00087](#page-20-2)

<span id="page-172-4"></span>)

*Syntax* void <EthSwtPersistentConfigurationResultCallback> ( NvM\_RequestResultType JobResult

<span id="page-172-2"></span>**[SWS\_EthSwt\_00193] Definition of callback function <EthSwtPersistentConfigu-**

*Parameters (in)* JobResult Covers the job result of the previous processed single block job.

dThe callback function <EthSwtPersistentConfigurationResultCallback> shall be called by the [EthSwt\\_NvmSingleBlockCallback](#page-128-4) to inform the caller of [EthSwt\\_Store-](#page-125-5)[Configuration](#page-125-5) or [EthSwt\\_ResetConfiguration](#page-125-6) about the state of the past

173 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Description* Job end notification of EthSwt\_StoreConfiguration or EthSwt\_ResetConfiguration

<span id="page-173-0"></span>**8.5 Scheduled functions**

<span id="page-173-1"></span>**8.5.1 EthSwt\_MainFunction**

d

c

*Upstream requirements:* [SRS\\_BSW\\_00433](#page-20-10)

*Syntax* void EthSwt\_MainFunction ( void )

*Description* Service to support asynchronous behavior of API calls

<span id="page-173-5"></span>*Service Name* EthSwt\_MainFunction

*Available via* EthSwt\_SchM.h

*Upstream requirements:* [SRS\\_BSW\\_00433](#page-20-10)

<span id="page-173-2"></span>**8.5.2 EthSwt\_BackgroundTask**

*Service Name* EthSwt\_BackgroundTask

*Service ID [hex]* 0x46

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthSwt.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void EthSwt\_BackgroundTask ( void )

tion is directly called by Basic Software Scheduler.c

*Service ID [hex]* 0x1c

<span id="page-173-4"></span>**[SWS\_EthSwt\_00115]**

<span id="page-173-3"></span>**[SWS\_EthSwt\_00114] Definition of scheduled function EthSwt\_MainFunction**

dThe [EthSwt\\_MainFunction](#page-173-5) support asynchronous behavior of API calls. This func-

<span id="page-173-7"></span>**[SWS\_EthSwt\_91104] Definition of API function EthSwt\_BackgroundTask** d

*Description* The background task should be scheduled as often as possible when no other task runs. It may

174 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-173-6"></span>be used for switch and port initialization in case the EthSwt\_Init function needs too much time.

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

if supported by hardware or implements a Clause45

access or implements a Clause45 access using

once it has successfully set the streams activity status in the Ethernet switch given with SwitchIdx, triggered by a previous call of EthIf\_SetStreamState.

access using Clause 22 operations

function offered by the receiver

Clause 22 operations

**Tags:** atp.Status=draft

<span id="page-174-0"></span>**8.6 Expected interfaces**

<span id="page-174-1"></span>**8.6.1 Mandatory Interfaces**

No mandatory Interfaces defined.

<span id="page-174-2"></span>**8.6.2 Optional Interfaces**

tionality of the module.

**Swt**

d

tionality of the module.

In this chapter all external interfaces required from other modules are listed.

This chapter defines all external interfaces which are required to fulfill the core func-

This chapter defines all external interfaces which are required to fulfill an optional func-

<span id="page-174-3"></span>**[SWS\_EthSwt\_00098] Definition of optional interfaces requested by module Eth**

*Upstream requirements:* [SRS\\_Eth\\_00122,](#page-21-0) [SRS\\_Eth\\_00118,](#page-21-2) [SRS\\_Eth\\_00119,](#page-21-3) [SRS\\_Eth\\_00120,](#page-21-4) [SRS\\_Eth\\_00087,](#page-20-2) [SRS\\_Eth\\_00125,](#page-22-5) [SRS\\_BSW\\_00375](#page-20-11)

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

Eth\_ReadMmd Eth.h Reads a transceiver register using Clause45 access

Eth\_WriteMii Eth.h Configures a transceiver register or triggers a

Eth\_WriteMmd Eth.h Writes a transceiver register using Clause 45

EthIf\_StreamStateIndication (draft) EthIf\_Cbk.h The function is called by the EthSwt driver module

5

175 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Det\_ReportError Det.h Service to report development errors.

Eth\_ReadMii Eth.h Reads a transceiver register

*API Function Header File Description*

successfully retrieved the stream statistics (i.e. bucket counter values) from the EthSwt driver given

parameters used by the indexed transceiver

from an IB SPI Handler/Driver Channel specified by

for the EB SPI Handler/Driver Channel specified.

Handler/Driver Channel specified by parameter.

for SPI busses handled asynchronously.

with SwitchIdx. **Tags:** atp.Status=draft

information.

transmission.

parameter.

corresponding RAM block.

corresponding NV block.

4

EthIf\_StreamStatisticsIndication (draft) EthIf\_Cbk.h The function is called by the lower layer once it has

EthTrcv\_GetBaudRate EthTrcv.h Obtains the baud rate of the indexed transceiver EthTrcv\_GetDuplexMode EthTrcv.h Obtains the duplex mode of the indexed transceiver EthTrcv\_GetLinkState EthTrcv.h Obtains the link state of the indexed transceiver EthTrcv\_GetTransceiverMode EthTrcv.h Obtains the state of the indexed transceiver EthTrcv\_SetTransceiverMode EthTrcv.h Enables / disables the indexed transceiver EthTrcv\_StartAutoNegotiation EthTrcv.h Restarts the negotiation of the transmission

NvM\_GetErrorStatus NvM.h Service to read the block dependent error/status

NvM\_ReadBlock NvM.h Service to copy the data of the NV block to its

NvM\_WriteBlock NvM.h Service to copy the data of the RAM block to its

Spi\_Cancel Spi.h Service cancels the specified on-going sequence

Spi\_ReadIB Spi.h Service for reading synchronously one or more data

Spi\_SetAsyncMode Spi.h Service to set the asynchronous mechanism mode

Spi\_SetupEB Spi.h Service to setup the buffers and the length of data

Spi\_WriteIB Spi.h Service for writing one or more data to an IB SPI

dThe NvM APIs will only be used if the respective block is not configured for

In this chapter all interfaces are listed where the target function could be configured.

176 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

The names of these kind of interfaces are not fixed because they are configurable.

Spi\_SyncTransmit Spi.h Service to transmit data on the SPI bus

c

<span id="page-175-1"></span>**[SWS\_EthSwt\_00192]**

*Upstream requirements:* [SRS\\_Eth\\_00122](#page-21-0)

NvM\_ReadAll and NvM\_WriteAll.c

<span id="page-175-0"></span>**8.6.3 Configurable interfaces**

Spi\_AsyncTransmit Spi.h Service to transmit data on the SPI bus.

*API Function Header File Description*

<span id="page-176-0"></span>**8.6.3.1 <EthSwtLinkDownCallout>**

*Service Name* <EthSwtLinkDownCallout>

)

*Service ID [hex]* 0x19

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-176-3"></span>**[SWS\_EthSwt\_00118]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EthSwt\_Externals.h

<span id="page-176-1"></span>**8.6.3.2 <EthSwtLinkUpCallout>**

*Service Name* <EthSwtLinkUpCallout>

*Service ID [hex]* 0x1a

*Syntax* void <EthSwtLinkUpCallout> (

)

d

c

d

*Upstream requirements:* [SRS\\_Eth\\_00119,](#page-21-3) [SRS\\_Eth\\_00087](#page-20-2)

<span id="page-176-5"></span>uint8 SwitchIdx, uint8 PortIdx

*Description* Is called, if a link which is configured goes down.

*Upstream requirements:* [SRS\\_Eth\\_00119,](#page-21-3) [SRS\\_Eth\\_00087](#page-20-2)

such that the port which went down can be identified.c

*Upstream requirements:* [SRS\\_Eth\\_00119,](#page-21-3) [SRS\\_Eth\\_00087](#page-20-2)

uint8 SwitchIdx, uint8 PortIdx

*Syntax* void <EthSwtLinkDownCallout> (

<span id="page-176-2"></span>**[SWS\_EthSwt\_00117] Definition of callback function <EthSwtLinkDownCallout>**

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

dThe function [<EthSwtLinkDownCallout>](#page-176-5) shall be called if a link, which is configured, goes down (link loss). The function provides the Switch index and the Port index,

<span id="page-176-4"></span>**[SWS\_EthSwt\_00203] Definition of callback function <EthSwtLinkUpCallout>**

<span id="page-176-6"></span>5

177 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

4

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

dThe function [<EthSwtLinkUpCallout>](#page-176-6) shall be called if a link, which is configured, goes up. The function provides the Switch index and the Port index, such that the port

**Note:** If the hardware cannot signal a link up with an interrupt, the status of the link

<span id="page-177-2"></span>**[SWS\_EthSwt\_91032] Definition of callback function <GetCfgDataRawDone>**

*Parameters (in)* SwitchIdx Index of the Ethernet switch where the Configuration is read.

*Description* The call of the function EthSwt\_GetCfgDataRaw() triggers a asynchrony read of a certain

178 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<GetCfgDataRawDone> shall be called]

memory section of the Ethernet switch driver. If the read is done, the configured callout function

has to be determined in polling mode by checking the state of the link.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EthSwt\_Externals.h

which went up can be identified.c

<span id="page-177-0"></span>**8.6.3.3 <GetCfgDataRawDone>**

*Upstream requirements:* [SRS\\_Eth\\_00123](#page-22-0)

*Service Name* <GetCfgDataRawDone>

*Service ID [hex]* 0x43

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* EthSwt\_Externals.h

*Syntax* void <GetCfgDataRawDone> (

)

uint8 SwitchIdx

*Description* Is called, if a link which is configured goes up

*Upstream requirements:* [SRS\\_Eth\\_00119,](#page-21-3) [SRS\\_Eth\\_00087](#page-20-2)

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-177-1"></span>**[SWS\_EthSwt\_00204]**

c

d

c

<span id="page-178-0"></span>**8.7 Service Interfaces**

No direct access is necessary from the application layer.

179 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

EthSwt\_GetPortMacAddr(Std\_ReturnType, uint8, const uint8\*,

EthTrcv\_SetTransceiverMode or EthTrcv\_GetTransceiverMode

> EthTrcv\_GetDuplexMode, EthTrdv\_GetLinkState, EthTrcv\_GetBaudRate, EthTrcv\_StartAutoNegotiation

<span id="page-179-0"></span>**9 Sequence diagrams**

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

180 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

«module» EthSwt

EthSwt\_SetSwitchPortMode or EthSwt\_GetSwitchPortMode

«module» EthSwt

«module» EthIf

uint8\*\*)

AUTOSAR CP R24-11

«module» EthSwt

«module» EthTrcv

«module» EthTrcv

-

 

«Module» :Eth

EthSwt\_EthTxAdaptBufferLength(uint16\*\*)

<span id="page-180-0"></span>**9.1 Switch Management support**

opt EthSt Tx Switch management info activation [EthSwtSwitchManagementSupport == ON]

> opt EthSwt Tx Switch management info processing [EthSwtSwitchManagementSupport == ON]

EthSwt\_EthTxProcessFrame(Std\_ReturnType, uint8, Eth\_BufIdxType, uint8\*\*\*, uint16\*\*)

EthSwt\_SetMgmtInfo(Std\_ReturnType, uint8, Eth\_BufIdxType, const EthSwt\_MgmtInfoType\*)

EthSwt\_EthTxFinishedIndication(Std\_ReturnType, uint8, Eth\_BufIdxType)

Eth\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType , boolean, uint16, const uint8\*)

EthSwt\_GetTxMgmtObject(Std\_ReturnType, uint8, Eth\_BufIdxType, EthSwt\_MgmtObjectType\*\*\*)

**Figure 9.4: Switch Management support for transmission**

181 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

EthIf\_TxConfirmation(uint8, Eth\_BufIdxType, Std\_ReturnType)

opt EthSwt Tx Switch management info processing [EthSwtSwitchManagementSupport == ON]

> opt EthSwt Tx Switch management info processing [EthSwtSwitchManagementSupport == ON]

TxMgmtObject.Ownership ==

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_ETHSWT

EthSwt\_MainFunction()

TxMgmtObject.Ownership =

Update Tx Managenment Info

[(TxMgmtObject.Ownership ==

(Management Info Available)]:

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_<UPPER\_LAYER>

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_ETHSWT) &&

«Module» :EthSwt

Eth\_ProvideTxBuffer(BufReq\_ReturnType, uint8, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*, uint16\*\*)

EthSwt\_EthTxPrepareFrame(Std\_ReturnType, uint8, Eth\_BufIdxType, uint8\*\*\*, uint16\*\*)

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

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_ETHSWT

[IsMgmtFrameOnly == FALSE]:

IsMgmtFrameOnly = TRUE / FALSE

EthSwt\_EthRxProcessFrame(Std\_ReturnType, uint8, Eth\_BufIdxType, uint8\*\*\*, uint16\*\*, boolean\*\*)

opt EthSwt Rx Switch management info processing [EthIfSwitchManagementSupport == ON]

**Figure 9.5: Management support for reception**

182 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[(RxMgmtObject.Ownership ==

EthSwt\_MainFunction()

(Management Info Available)]:

Update Rx Managenment Info

RxMgmtObject.Ownership =

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_ETHSWT) &&

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_<UPPER\_LAYER>

AUTOSAR CP R24-11

EthRxFrame

<span id="page-182-0"></span>**10 Configuration specification**

<span id="page-182-1"></span>**10.1 Containers and configuration parameters**

of the parameters describe [Chapter](#page-24-0) [7](#page-24-0) and [Chapter](#page-90-0) [8.](#page-90-0)

EthSwt.

<span id="page-182-2"></span>**10.1.1 EthSwt**

**Included Containers**

c

<span id="page-182-3"></span>**Module Name** EthSwt

**Post-Build Variant Support** true

[Section](#page-322-0) [10.2](#page-322-0) specifies the structure (containers) and the parameters of the module

The following chapters summarize all configuration parameters. The detailed meanings

**[SWS\_EthSwt\_00414]** dThe Ethernet Switch Driver module shall reject configurations

with partition mappings which are not supported by the implementation.c

**[ECUC\_EthSwt\_00046] Definition of EcucModuleDef EthSwt** d

[EthSwtConfig](#page-210-1) 1..\* Configuration of one Ethernet Switch.

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of the EthSwt (Ethernet Switch Driver) module.

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[EthSwtGeneral](#page-184-1) 1 General configuration of Ethernet Switch Driver module.

183 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

EthSwtDropDoubleTagged: EcucBooleanParamDef defaultValue = false

EthCtrlConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+subContainer

+parameter

+parameter

+parameter

+destination

+subContainer

EthSwtPSCM: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtArlTableEntryTimeout: EcucFloatParamDef

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtClockSynchronizationSupport: EcucBooleanParamDef defaultValue = false

> min = 1 max = 65535 defaultValue = 300 lowerMultiplicity = 0 upperMultiplicity = 1

SVL: EcucEnumerationLiteralDef

IVL: EcucEnumerationLiteralDef

+destination

+destination

+literal

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

EthSwt: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtIdx: EcucIntegerParamDef

EthSwtManagementEthCtrlRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

EthSwtStreamIdentificationTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtSpi: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtMacForwardingTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtManagementPortRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference +destination

EthSwtAtsGroupInstanceTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtNvm: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtConfigEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtMacAddressLearningMode: EcucEnumerationParamDef defaultValue = SVL

+literal +parameter

+reference

+reference

+reference

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

ETHSWT\_E\_ACCESS: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

ETHSWT\_E\_SYNCPORT2PHY: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

**Figure 10.1: [EthSwt](#page-182-3)**

184 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

min = 0 max = 255 withAuto = true symbolicNameValue = true

+parameter

+reference

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

EthSwtDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

<span id="page-184-2"></span>**[ECUC\_EthSwt\_00003] Definition of EcucParamConfContainerDef EthSwtGen-**

5

185 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Description** General configuration of Ethernet Switch Driver module.

**Parameter Name Multiplicity ECUC ID**

[EthSwtCheckWakeupApi](#page-185-0) 1 [\[ECUC\\_EthSwt\\_00136\]](#page-185-1) [EthSwtDeletePortMirrorConfigurationApi](#page-186-1) 1 [\[ECUC\\_EthSwt\\_00133\]](#page-186-2) [EthSwtDevErrorDetect](#page-186-0) 1 [\[ECUC\\_EthSwt\\_00002\]](#page-186-3) [EthSwtEnableCableDiagnosticApi](#page-186-4) 1 [\[ECUC\\_EthSwt\\_00135\]](#page-186-5) [EthSwtEnableVlanApi](#page-187-1) 1 [\[ECUC\\_EthSwt\\_00055\]](#page-187-2) [EthSwtGetArlTableApi](#page-187-0) 1 [\[ECUC\\_EthSwt\\_00052\]](#page-187-3) [EthSwtGetBaudRateApi](#page-188-0) 1 [\[ECUC\\_EthSwt\\_00121\]](#page-188-1) [EthSwtGetCfgDataRawDone](#page-188-2) 0..1 [\[ECUC\\_EthSwt\\_00124\]](#page-188-3) [EthSwtGetCfgRaw](#page-188-4) 1 [\[ECUC\\_EthSwt\\_00123\]](#page-188-5) [EthSwtGetCounterValuesApi](#page-189-1) 1 [\[ECUC\\_EthSwt\\_00053\]](#page-189-2) [EthSwtGetDuplexModeApi](#page-189-0) 1 [\[ECUC\\_EthSwt\\_00122\]](#page-189-3) [EthSwtGetLinkStateApi](#page-190-0) 1 [\[ECUC\\_EthSwt\\_00120\]](#page-190-3) [EthSwtGetMacLearningModeApi](#page-190-1) 1 [\[ECUC\\_EthSwt\\_00061\]](#page-190-4) [EthSwtGetMaxQueueBufferFillLevelApi](#page-190-2) 1 [\[ECUC\\_EthSwt\\_00131\]](#page-190-5) [EthSwtGetPortCableDiagnosticsResultApi](#page-191-2) 1 [\[ECUC\\_EthSwt\\_00092\]](#page-191-3) [EthSwtGetPortIdentifierApi](#page-191-1) 1 [\[ECUC\\_EthSwt\\_00083\]](#page-191-4) [EthSwtGetPortMacAddrApi](#page-191-0) 1 [\[ECUC\\_EthSwt\\_00051\]](#page-191-5) [EthSwtGetPortMacAddrVlanApi](#page-192-0) 0..1 [\[ECUC\\_EthSwt\\_00235\]](#page-192-2) [EthSwtGetPortMirrorStateApi](#page-192-1) 1 [\[ECUC\\_EthSwt\\_00087\]](#page-192-3) [EthSwtGetPortSignalQualityApi](#page-193-1) 1 [\[ECUC\\_EthSwt\\_00082\]](#page-193-3) [EthSwtGetRxStatsApi](#page-193-0) 1 [\[ECUC\\_EthSwt\\_00065\]](#page-193-4) [EthSwtGetSwitchIdentifierApi](#page-193-2) 1 [\[ECUC\\_EthSwt\\_00084\]](#page-193-5) [EthSwtGetSwitchPortModeApi](#page-194-0) 1 [\[ECUC\\_EthSwt\\_00118\]](#page-194-3) [EthSwtGetSwitchPortWakeupReasonApi](#page-194-1) 1 [\[ECUC\\_EthSwt\\_00137\]](#page-194-4) [EthSwtGetSwitchRegApi](#page-194-2) 1 [\[ECUC\\_EthSwt\\_00066\]](#page-194-5) [EthSwtGetTxErrorCounterValuesApi](#page-195-1) 1 [\[ECUC\\_EthSwt\\_00100\]](#page-195-2) [EthSwtGetTxStatsApi](#page-195-0) 1 [\[ECUC\\_EthSwt\\_00099\]](#page-195-3) [EthSwtGlobalTimeSupportApi](#page-196-1) 1 [\[ECUC\\_EthSwt\\_00107\]](#page-196-2) [EthSwtIndex](#page-196-0) 1 [\[ECUC\\_EthSwt\\_00033\]](#page-196-3) [EthSwtLinkDownCallout](#page-196-4) 0..1 [\[ECUC\\_EthSwt\\_00115\]](#page-196-5) [EthSwtLinkUpCallout](#page-197-1) 0..1 [\[ECUC\\_EthSwt\\_00116\]](#page-197-2) [EthSwtLowPowerModeSupport](#page-197-0) 0..1 [\[ECUC\\_EthSwt\\_00102\]](#page-197-3) [EthSwtMainFunctionPeriod](#page-198-1) 1 [\[ECUC\\_EthSwt\\_00071\]](#page-198-2) [EthSwtManagementSupportApi](#page-198-0) 1 [\[ECUC\\_EthSwt\\_00108\]](#page-198-3)

<span id="page-184-0"></span>**10.1.2 EthSwtGeneral**

**Configuration Parameters**

**Included Parameters**

<span id="page-184-1"></span>**Container Name** EthSwtGeneral **Parent Container** [EthSwt](#page-182-3)

**eral** d

4

<span id="page-185-1"></span>**[ECUC\_EthSwt\_00136] Definition of EcucBooleanParamDef EthSwtCheck**

<span id="page-185-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

186 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Parameter Name Multiplicity ECUC ID**

[EthSwtPersistentConfigurationResult](#page-199-1) 1 [\[ECUC\\_EthSwt\\_00062\]](#page-199-2) [EthSwtPersistentConfigurationResultCallback](#page-199-0) 0..1 [\[ECUC\\_EthSwt\\_00063\]](#page-199-3) [EthSwtPublicCddHeaderFile](#page-199-4) 0..\* [\[ECUC\\_EthSwt\\_00064\]](#page-199-5) [EthSwtReadMmdApi](#page-200-0) 1 [\[ECUC\\_EthSwt\\_00243\]](#page-200-2) [EthSwtReadPortMirrorConfigurationApi](#page-200-1) 1 [\[ECUC\\_EthSwt\\_00086\]](#page-200-3) [EthSwtReadTrcvRegisterApi](#page-201-0) 1 [\[ECUC\\_EthSwt\\_00069\]](#page-201-3) [EthSwtResetConfigurationApi](#page-201-1) 1 [\[ECUC\\_EthSwt\\_00049\]](#page-201-4) [EthSwtSetForwardingModeApi](#page-201-2) 1 [\[ECUC\\_EthSwt\\_00104\]](#page-201-5) [EthSwtSetMacLearningModeApi](#page-202-0) 1 [\[ECUC\\_EthSwt\\_00060\]](#page-202-2) [EthSwtSetPortLoopbackModeApi](#page-202-1) 1 [\[ECUC\\_EthSwt\\_00090\]](#page-202-3) [EthSwtSetPortMirrorStateApi](#page-203-0) 1 [\[ECUC\\_EthSwt\\_00088\]](#page-203-3) [EthSwtSetPortTestModeApi](#page-203-1) 1 [\[ECUC\\_EthSwt\\_00089\]](#page-203-4) [EthSwtSetPortTxModeApi](#page-203-2) 1 [\[ECUC\\_EthSwt\\_00091\]](#page-203-5) [EthSwtSetSwitchPortModeApi](#page-204-0) 1 [\[ECUC\\_EthSwt\\_00117\]](#page-204-3) [EthSwtSetSwitchRegApi](#page-204-2) 1 [\[ECUC\\_EthSwt\\_00067\]](#page-204-4) [EthSwtStartSwitchPortAutoNegotiationApi](#page-204-1) 1 [\[ECUC\\_EthSwt\\_00119\]](#page-204-5) [EthSwtStoreConfigurationApi](#page-205-1) 1 [\[ECUC\\_EthSwt\\_00050\]](#page-205-2) [EthSwtVerifyConfigApi](#page-205-0) 1 [\[ECUC\\_EthSwt\\_00105\]](#page-205-3) [EthSwtVersionInfoApi](#page-206-1) 1 [\[ECUC\\_EthSwt\\_00031\]](#page-206-3) [EthSwtWriteMmdApi](#page-206-0) 1 [\[ECUC\\_EthSwt\\_00244\]](#page-206-4) [EthSwtWritePortMirrorConfigurationApi](#page-206-2) 1 [\[ECUC\\_EthSwt\\_00085\]](#page-206-5) [EthSwtWriteTrcvRegisterApi](#page-207-0) 1 [\[ECUC\\_EthSwt\\_00070\]](#page-207-1) [EthSwtEcucPartitionRef](#page-207-2) 0..\* [\[ECUC\\_EthSwt\\_00129\]](#page-207-3)

**Included Parameters**

**No Included Containers**

**WakeupApi** d

**Parameter Name** EthSwtCheckWakeupApi

**Type** EcucBooleanParamDef

**Description** Enables / Disables EthSwt\_CheckWakeup API.

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

<span id="page-186-2"></span>**[ECUC\_EthSwt\_00133] Definition of EcucBooleanParamDef EthSwtDeletePort**

<span id="page-186-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Switches the development error detection and notification on or off.

<span id="page-186-3"></span>**[ECUC\_EthSwt\_00002] Definition of EcucBooleanParamDef EthSwtDevErrorDe-**

<span id="page-186-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-186-5"></span>**[ECUC\_EthSwt\_00135] Definition of EcucBooleanParamDef EthSwtEnableCable**

**Description** Enable/disable the APIs for cable diagnostic: EthSwt\_RunPortCableDiagnostic, Eth Swt\_GetPortCableDiagnosticsResult

<span id="page-186-4"></span>5

187 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Pre-compile time** X All Variants

**MirrorConfigurationApi** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**DiagnosticApi** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-184-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

**tect** d

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtDevErrorDetect **Parent Container** [EthSwtGeneral](#page-184-1)

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtEnableCableDiagnosticApi

**Parameter Name** EthSwtDeletePortMirrorConfigurationApi

**Description** Enables / Disables EthSwt\_DeletePortMirrorConfiguration API

4

<span id="page-187-2"></span>**[ECUC\_EthSwt\_00055] Definition of EcucBooleanParamDef EthSwtEnableVlan**

<span id="page-187-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-187-3"></span>**[ECUC\_EthSwt\_00052] Definition of EcucBooleanParamDef EthSwtGetArlTable**

<span id="page-187-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

188 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Link time** –

**Post-build time** –

**Value Configuration Class**

c

c

c

**Api** d

**Api** d

**Scope / Dependency** scope: local

**Parameter Name** EthSwtEnableVlanApi **Parent Container** [EthSwtGeneral](#page-184-1)

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtGetArlTableApi **Parent Container** [EthSwtGeneral](#page-184-1)

**Type** EcucBooleanParamDef

**Description** Enables / Disables EthSwt\_GetArlTable API.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Description** Enables / Disables EthSwt\_EnableVLAN API.

**Pre-compile time** X All Variants

<span id="page-188-1"></span>**[ECUC\_EthSwt\_00121] Definition of EcucBooleanParamDef EthSwtGetBaudRate**

<span id="page-188-0"></span>**Pre-compile time** X All Variants

**Link time** –

<span id="page-188-2"></span>**Post-build time** –

<span id="page-188-3"></span>**[ECUC\_EthSwt\_00124] Definition of EcucFunctionNameDef EthSwtGetCfgData**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: The function GetCfgDataRawDone shall only be configured if parameter

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-188-5"></span>**[ECUC\_EthSwt\_00123] Definition of EcucBooleanParamDef EthSwtGetCfgRaw** d

<span id="page-188-4"></span>5

189 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

EthSwtGetCfgRaw is set to TRUE.

**Description** Disable /Enable support of reading raw data from switch memory

**Api** d

c

c

**RawDone** d

**Parameter Name** EthSwtGetBaudRateApi

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtGetCfgDataRawDone

**Type** EcucFunctionNameDef

**Description** Defines the function name for <GetCfgDataRawDone>

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**Parameter Name** EthSwtGetCfgRaw **Parent Container** [EthSwtGeneral](#page-184-1)

**Multiplicity** 1

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Enables / Disables EthSwt\_GetBaudRate API

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

4

<span id="page-189-2"></span>**[ECUC\_EthSwt\_00053] Definition of EcucBooleanParamDef EthSwtGetCounter**

<span id="page-189-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-189-3"></span>**[ECUC\_EthSwt\_00122] Definition of EcucBooleanParamDef EthSwtGetDuplex**

<span id="page-189-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

190 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtGetCounterValuesApi

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtGetDuplexModeApi

**Type** EcucBooleanParamDef

**Description** Enables / Disables EthSwt\_GetDuplexMode API

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Description** Enables / Disables EthSwt\_GetCounterValues API

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

c

**ModeApi** d

**ValuesApi** d

<span id="page-190-3"></span>**[ECUC\_EthSwt\_00120] Definition of EcucBooleanParamDef EthSwtGetLinkState**

<span id="page-190-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-190-4"></span>**[ECUC\_EthSwt\_00061] Definition of EcucBooleanParamDef EthSwtGetMac**

<span id="page-190-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-190-5"></span>**[ECUC\_EthSwt\_00131] Definition of EcucBooleanParamDef EthSwtGetMax**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-190-2"></span>5

191 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Api** d

c

c

**Parameter Name** EthSwtGetLinkStateApi

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtGetMacLearningModeApi

**Parameter Name** EthSwtGetMaxQueueBufferFillLevelApi

**Description** Enables / Disables EthSwt\_GetMaxQueueBufferFillLevel API.

**Description** Enables / Disables EthSwt\_GetMacLearningMode API.

**Description** Enables / Disables EthSwt\_GetLinkState API

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-184-1)

**Type** EcucBooleanParamDef

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**QueueBufferFillLevelApi** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**LearningModeApi** d

**Value Configuration Class**

<span id="page-191-2"></span>4

<span id="page-191-3"></span>**[ECUC\_EthSwt\_00092] Definition of EcucBooleanParamDef EthSwtGetPortCable**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-191-4"></span>**[ECUC\_EthSwt\_00083] Definition of EcucBooleanParamDef EthSwtGetPortIden-**

<span id="page-191-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-191-5"></span>**[ECUC\_EthSwt\_00051] Definition of EcucBooleanParamDef EthSwtGetPortMac**

<span id="page-191-0"></span>5

192 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtGetPortIdentifierApi

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtGetPortMacAddrApi

**Description** Enables / Disables EthSwt\_GetPortMacAddr API.

**Parent Container** [EthSwtGeneral](#page-184-1)

**Multiplicity** 1

**Description** Enables / Disables EthSwt\_GetPortIdentifier API

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parameter Name** EthSwtGetPortCableDiagnosticsResultApi

**Description** Enables / Disables EthSwt\_GetPortCableDiagnosticsResult API

**DiagnosticsResultApi** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

c

**AddrApi** d

**tifierApi** d

4

<span id="page-192-2"></span>**[ECUC\_EthSwt\_00235] Definition of EcucBooleanParamDef EthSwtGetPortMac**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-192-3"></span>**[ECUC\_EthSwt\_00087] Definition of EcucBooleanParamDef EthSwtGetPortMir-**

<span id="page-192-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

193 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Link time** –

<span id="page-192-0"></span>**Post-build time** –

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtGetPortMacAddrVlanApi

**Description** Enables / Disables EthSwt\_GetPortMacAddrVlan API.

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**Parameter Name** EthSwtGetPortMirrorStateApi

**Type** EcucBooleanParamDef

**Description** Enables / Disables EthSwt\_GetPortMirrorState API

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**rorStateApi** d

**Value Configuration Class**

**AddrVlanApi** d

c

c

c

<span id="page-193-3"></span>**[ECUC\_EthSwt\_00082] Definition of EcucBooleanParamDef EthSwtGetPortSig-**

<span id="page-193-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-193-4"></span>**[ECUC\_EthSwt\_00065] Definition of EcucBooleanParamDef EthSwtGetRxStats**

<span id="page-193-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-193-5"></span>**[ECUC\_EthSwt\_00084] Definition of EcucBooleanParamDef EthSwtGetSwitch**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-193-2"></span>5

194 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**nalQualityApi** d

**Parameter Name** EthSwtGetPortSignalQualityApi

**Description** Enables / Disables EthSwt\_GetPortSignalQuality API

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**Parameter Name** EthSwtGetRxStatsApi **Parent Container** [EthSwtGeneral](#page-184-1)

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtGetSwitchIdentifierApi

**Type** EcucBooleanParamDef

**Description** Enables / Disables EthSwt\_GetSwitchIdentifier API

**Parent Container** [EthSwtGeneral](#page-184-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Description** Enables / Disables EthSwt\_GetRxStats API.

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**IdentifierApi** d

**Value Configuration Class**

c

c

**Api** d

<span id="page-194-0"></span>4

<span id="page-194-3"></span>**[ECUC\_EthSwt\_00118] Definition of EcucBooleanParamDef EthSwtGetSwitch**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-194-4"></span>**[ECUC\_EthSwt\_00137] Definition of EcucBooleanParamDef EthSwtGetSwitch**

<span id="page-194-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-194-5"></span>**[ECUC\_EthSwt\_00066] Definition of EcucBooleanParamDef EthSwtGetSwitch**

<span id="page-194-2"></span>5

195 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtGetSwitchRegApi

**Description** Enables / Disables EthSwt\_GetSwitchReg API.

**Parent Container** [EthSwtGeneral](#page-184-1)

**Multiplicity** 1

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**PortWakeupReasonApi** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

**Parameter Name** EthSwtGetSwitchPortModeApi

**Description** Enables / Disables EthSwt\_GetSwitchPortMode API

**Parameter Name** EthSwtGetSwitchPortWakeupReasonApi

**Description** Enables / Disables EthSwt\_GetSwitchPortWakeupReason API.

c

c

c

**RegApi** d

**PortModeApi** d

4

<span id="page-195-2"></span>**[ECUC\_EthSwt\_00100] Definition of EcucBooleanParamDef EthSwtGetTxError**

<span id="page-195-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-195-3"></span>**[ECUC\_EthSwt\_00099] Definition of EcucBooleanParamDef EthSwtGetTxStats**

<span id="page-195-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

196 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtGetTxErrorCounterValuesApi

**Description** Enables/Disables Eth\_GetTxErrorCounterValues API.

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-184-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthSwtGetTxStatsApi **Parent Container** [EthSwtGeneral](#page-184-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Description** Enables/Disables Eth\_GetTxStats API.

**Value Configuration Class**

**CounterValuesApi** d

**Value Configuration Class**

c

c

c

**Api** d

<span id="page-196-2"></span>**[ECUC\_EthSwt\_00107] Definition of EcucBooleanParamDef EthSwtGlobalTime**

<span id="page-196-1"></span>**Pre-compile time** X All Variants

**Description** Enables/Disables the Global Time APIs used amongst others by Global Time Synchronization over Ethernet.

**Link time** –

**Post-build time** –

<span id="page-196-3"></span>**[ECUC\_EthSwt\_00033] Definition of EcucIntegerParamDef EthSwtIndex** d

**Link time** –

**Post-build time** –

**Description** Defines the function name for the <EthSwtLinkDownCallout> callout.

<span id="page-196-5"></span>**[ECUC\_EthSwt\_00115] Definition of EcucFunctionNameDef EthSwtLinkDown**

<span id="page-196-4"></span>5

197 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-196-0"></span>have the Id 0.

**Description** Specifies the InstanceId of this module instance. If only one instance is present it shall

**Pre-compile time** X All Variants

**SupportApi** d

**Parameter Name** EthSwtGlobalTimeSupportApi

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**Parameter Name** EthSwtIndex **Parent Container** [EthSwtGeneral](#page-184-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthSwtLinkDownCallout

**Type** EcucFunctionNameDef

**Parent Container** [EthSwtGeneral](#page-184-1)

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

**Callout** d

4

<span id="page-197-2"></span>**[ECUC\_EthSwt\_00116] Definition of EcucFunctionNameDef EthSwtLinkUpCall-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-197-3"></span>**[ECUC\_EthSwt\_00102] Definition of EcucBooleanParamDef EthSwtLowPower**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-197-0"></span>5

198 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-197-1"></span>**Post-build time** –

**Description** Defines the function name for the <EthSwtLinkUpCallout> callout.

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** EthSwtLinkUpCallout **Parent Container** [EthSwtGeneral](#page-184-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-184-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Parameter Name** EthSwtLowPowerModeSupport

**Description** Disable / Enable support of low power mode.

**Value Configuration Class**

**ModeSupport** d

**Value Configuration Class**

c

c

**out** d

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4

<span id="page-198-2"></span>**[ECUC\_EthSwt\_00071] Definition of EcucFloatParamDef EthSwtMainFunctionPe-**

**Pre-compile time** X All Variants

**Link time** –

<span id="page-198-1"></span>**Post-build time** –

**Description** The cycle time of the periodic main function of EthSwt. Defined in seconds .

**Link time** –

**Post-build time** –

<span id="page-198-3"></span>**[ECUC\_EthSwt\_00108] Definition of EcucBooleanParamDef EthSwtManagement**

**Description** Enables/Disables the Switch management APIs to support a Switch-port specific

**Link time** –

**Post-build time** –

199 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Pre-compile time** X All Variants

<span id="page-198-0"></span>communication attribute access.

**Value Configuration Class**

c

**riod** d

**Scope / Dependency** scope: local

**Parameter Name** EthSwtMainFunctionPeriod

**Parameter Name** EthSwtManagementSupportApi

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parent Container** [EthSwtGeneral](#page-184-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency**

**SupportApi** d

c

c

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Pre-compile time** X All Variants

<span id="page-199-2"></span>**[ECUC\_EthSwt\_00062] Definition of EcucBooleanParamDef EthSwtPersistent**

<span id="page-199-1"></span>**Pre-compile time** X All Variants

**Description** Enables / Disables the callback API <User>\_PersistentConfigurationResult.

**Link time** –

<span id="page-199-0"></span>**Post-build time** –

<span id="page-199-3"></span>**[ECUC\_EthSwt\_00063] Definition of EcucFunctionNameDef EthSwtPersistent**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Defines the function name for <EthSwtPersistentConfigurationResultCallback>.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-199-5"></span>**[ECUC\_EthSwt\_00064] Definition of EcucStringParamDef EthSwtPublicCdd**

**Description** Defines header files for callback functions which shall be included in case of CDDs.

<span id="page-199-4"></span>5

200 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**ConfigurationResult** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

**HeaderFile** d

**Parameter Name** EthSwtPersistentConfigurationResult

**Parameter Name** EthSwtPersistentConfigurationResultCallback

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**ConfigurationResultCallback** d

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**Parameter Name** EthSwtPublicCddHeaderFile

**Parent Container** [EthSwtGeneral](#page-184-1)

**Type** EcucStringParamDef

**Multiplicity** 0..\*

**Type** EcucFunctionNameDef

**Type** EcucBooleanParamDef

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-200-2"></span>**[ECUC\_EthSwt\_00243] Definition of EcucBooleanParamDef EthSwtReadMmdApi**

<span id="page-200-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-200-3"></span>**[ECUC\_EthSwt\_00086] Definition of EcucBooleanParamDef EthSwtReadPortMir-**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-200-1"></span>5

201 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Default value** – **Length** 1-32 **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** EthSwtReadMmdApi **Parent Container** [EthSwtGeneral](#page-184-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**rorConfigurationApi** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-184-1)

**Type** EcucBooleanParamDef

**Description** Enables/Disables EthSwt\_ReadMmd

**Parameter Name** EthSwtReadPortMirrorConfigurationApi

**Description** Enables / Disables EthSwt\_ReadPortMirrorConfiguration API

**Value Configuration Class**

c

d

c

<span id="page-201-0"></span>4

<span id="page-201-3"></span>**[ECUC\_EthSwt\_00069] Definition of EcucBooleanParamDef EthSwtReadTrcv**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-201-4"></span>**[ECUC\_EthSwt\_00049] Definition of EcucBooleanParamDef EthSwtResetConfig-**

<span id="page-201-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-201-5"></span>**[ECUC\_EthSwt\_00104] Definition of EcucBooleanParamDef EthSwtSetForward-**

<span id="page-201-2"></span>5

202 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Scope / Dependency** scope: local

**Parameter Name** EthSwtReadTrcvRegisterApi

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtResetConfigurationApi

**Parameter Name** EthSwtSetForwardingModeApi

**Description** Enables /disables EthSwt\_SetForwardingMode API.

**Type** EcucBooleanParamDef

**Description** Enables / Disables EthSwt\_ResetConfiguration API.

**Description** Enables / Disables EthSwt\_ReadTrcvRegister API.

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-184-1)

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**ingModeApi** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

c

**urationApi** d

**RegisterApi** d

4

<span id="page-202-2"></span>**[ECUC\_EthSwt\_00060] Definition of EcucBooleanParamDef EthSwtSetMac**

<span id="page-202-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-202-3"></span>**[ECUC\_EthSwt\_00090] Definition of EcucBooleanParamDef EthSwtSetPortLoop-**

<span id="page-202-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

203 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtSetMacLearningModeApi

**Parameter Name** EthSwtSetPortLoopbackModeApi

**Description** Enables / Disables EthSwt\_SetPortLoopbackModeApi API

**Description** Enables / Disables EthSwt\_SetMacLearningMode API.

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**LearningModeApi** d

**Value Configuration Class**

**backModeApi** d

c

c

c

<span id="page-203-3"></span>**[ECUC\_EthSwt\_00088] Definition of EcucBooleanParamDef EthSwtSetPortMirror**

<span id="page-203-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-203-4"></span>**[ECUC\_EthSwt\_00089] Definition of EcucBooleanParamDef EthSwtSetPortTest**

<span id="page-203-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-203-5"></span>**[ECUC\_EthSwt\_00091] Definition of EcucBooleanParamDef EthSwtSetPortTx**

<span id="page-203-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

204 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**StateApi** d

c

c

**ModeApi** d

**ModeApi** d

**Parameter Name** EthSwtSetPortMirrorStateApi

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtSetPortTestModeApi

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtSetPortTxModeApi

**Type** EcucBooleanParamDef

**Description** Enables / Disables EthSwt\_SetPortTxModeApi API

**Parent Container** [EthSwtGeneral](#page-184-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Description** Enables / Disables EthSwt\_SetPortTestMode API

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Description** Enables / Disables EthSwt\_SetPortMirrorState API

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

<span id="page-204-0"></span>4

<span id="page-204-3"></span>**[ECUC\_EthSwt\_00117] Definition of EcucBooleanParamDef EthSwtSetSwitch**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-204-4"></span>**[ECUC\_EthSwt\_00067] Definition of EcucBooleanParamDef EthSwtSetSwitch**

<span id="page-204-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-204-5"></span>**[ECUC\_EthSwt\_00119] Definition of EcucBooleanParamDef EthSwtStartSwitch**

<span id="page-204-1"></span>5

205 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtSetSwitchRegApi

**Type** EcucBooleanParamDef

**Description** Enables / Disables EthSwt\_SetSwitchReg API.

**Parameter Name** EthSwtStartSwitchPortAutoNegotiationApi

**Description** Enables / Disables EthSwt\_StartSwitchPortAutoNegotiation API

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-184-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**PortAutoNegotiationApi** d

**Multiplicity** 1

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parameter Name** EthSwtSetSwitchPortModeApi

**Description** Enables / Disables EthSwt\_SetSwitchPortMode API

c

c

c

**RegApi** d

**PortModeApi** d

4

<span id="page-205-2"></span>**[ECUC\_EthSwt\_00050] Definition of EcucBooleanParamDef EthSwtStoreConfig-**

<span id="page-205-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-205-3"></span>**[ECUC\_EthSwt\_00105] Definition of EcucBooleanParamDef EthSwtVerifyConfig**

<span id="page-205-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

206 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtStoreConfigurationApi

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtVerifyConfigApi **Parent Container** [EthSwtGeneral](#page-184-1)

**Type** EcucBooleanParamDef

**Description** Enables /disables EthSwt\_VerifyConfig API.

**Description** Enables / Disables EthSwt\_StoreConfiguration API.

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

c

**Api** d

**urationApi** d

<span id="page-206-3"></span>**[ECUC\_EthSwt\_00031] Definition of EcucBooleanParamDef EthSwtVersionInfo**

<span id="page-206-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-206-4"></span>**[ECUC\_EthSwt\_00244] Definition of EcucBooleanParamDef EthSwtWriteMmdApi**

<span id="page-206-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-206-5"></span>**[ECUC\_EthSwt\_00085] Definition of EcucBooleanParamDef EthSwtWritePortMir-**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-206-2"></span>5

207 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Api** d

c

d

c

**Parameter Name** EthSwtVersionInfoApi **Parent Container** [EthSwtGeneral](#page-184-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthSwtWriteMmdApi **Parent Container** [EthSwtGeneral](#page-184-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**rorConfigurationApi** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-184-1)

**Type** EcucBooleanParamDef

**Description** Enables/Disables EthSwt\_WriteMmd

**Parameter Name** EthSwtWritePortMirrorConfigurationApi

**Description** Enables / Disables EthSwt\_WritePortMirrorConfiguration API

**Description** Enables / Disables version info API.

<span id="page-207-0"></span>4

<span id="page-207-1"></span>**[ECUC\_EthSwt\_00070] Definition of EcucBooleanParamDef EthSwtWriteTrcv**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-207-3"></span>**[ECUC\_EthSwt\_00129] Definition of EcucReferenceDef EthSwtEcucPartitionRef**

<span id="page-207-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Maps the Ethernet switch driver to zero or multiple ECUC partitions to make the modules API available in this partition.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

208 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Scope / Dependency** scope: local

**Parameter Name** EthSwtWriteTrcvRegisterApi

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtEcucPartitionRef **Parent Container** [EthSwtGeneral](#page-184-1)

**Type** Reference to EcucPartition

**Description** Enables / Disables EthSwt\_WriteTrcvRegister API.

**Parent Container** [EthSwtGeneral](#page-184-1)

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

d

c

**RegisterApi** d

EthSwtResetConfigurationApi: EcucBooleanParamDef

EthSwtStoreConfigurationApi: EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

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

+parameter

+parameter

+destination

+parameter

+parameter

+parameter

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = \* minLength = 1 maxLength = 32

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> EthSwtWriteMmdApi: EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

EthSwtGeneral: EcucParamConfContainerDef EthSwtIndex: EcucIntegerParamDef

EthSwtDevErrorDetect: EcucBooleanParamDef

EthSwtVersionInfoApi: EcucBooleanParamDef

EthSwtGetMaxQueueBufferFillLevelApi: EcucBooleanParamDef

> EthSwtGetArlTableApi: EcucBooleanParamDef

EthSwtSetMacLearningModeApi: EcucBooleanParamDef

EthSwtPersistentConfigurationResult: EcucBooleanParamDef

> EthSwtGetSwitchRegApi: EcucBooleanParamDef

EthSwtReadTrcvRegisterApi: EcucBooleanParamDef

EthSwtLinkDownCallout: EcucFunctionNameDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \*

defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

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

EthSwtMainFunctionPeriod: EcucFloatParamDef

EthSwtEcucPartitionRef: EcucReferenceDef

EthSwtReadMmdApi: EcucBooleanParamDef

**Figure 10.2: [EthSwtGeneral](#page-184-1) (1/2)**

209 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

EthSwtLinkUpCallout: EcucFunctionNameDef

min = 0 max = INF

defaultValue = false

defaultValue = false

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

EthSwtGetPortMacAddrVlanApi: EcucBooleanParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = 1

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

+parameter

EthSwtGetTxStatsApi: defaultValue = false

EthSwtGetPortSignalQualityApi: EcucBooleanParamDef

EthSwtGeneral: EcucParamConfContainerDef

> EthSwtGetSwitchIdentifierApi: EcucBooleanParamDef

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

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

EthSwtReadPortMirrorConfigurationApi: EcucBooleanParamDef

> EthSwtSetPortMirrorStateApi: EcucBooleanParamDef

EthSwtSetPortLoopbackModeApi: EcucBooleanParamDef

EthSwtGetPortCableDiagnosticsResultApi:

EcucBooleanParamDef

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

**Figure 10.3: [EthSwtGeneral](#page-184-1) (2/2)**

210 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 1 upperMultiplicity = 1

defaultValue = false

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false

<span id="page-210-2"></span>**[ECUC\_EthSwt\_00001] Definition of EcucParamConfContainerDef EthSwtConfig**

<span id="page-210-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

module requires non volatile memory in the Ecu to store switch

can be extended by vendor-specific error references.

[EthSwtDemEventParameterRefs](#page-218-1) 0..1 Container for the references to DemEventParameter elements

[EthSwtNvm](#page-221-2) 0..1 Configuration of one Ethernet Switch Nvm usage in case the

[EthSwtSpi](#page-289-2) 0..1 Configuration of one Ethernet Switch SPI access (if SPI is used).

5

211 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

configuration.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-210-0"></span>**10.1.3 EthSwtConfig**

**Container Name** EthSwtConfig **Parent Container** [EthSwt](#page-182-3)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**Description** Configuration of one Ethernet Switch.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[EthSwtAtsGroupInstanceTable](#page-216-1) 0..1 Collection of AtsGroupInstanceEntrys.

[EthSwtMacForwardingTable](#page-219-1) 0..\* Represents a MAC forwarding table.

[EthSwtPSCM](#page-223-1) 0..1 Per stream classification and metering.

[EthSwtPort](#page-245-1) 1..\* Configuration of one Ethernet Switch Port.

[EthSwtStreamIdentificationTable](#page-292-1) 0..1 Configuration of a stream identification table.

[EthSwtArlTableEntryTimeout](#page-211-0) 0..1 [\[ECUC\\_EthSwt\\_00127\]](#page-211-1) [EthSwtClockSynchronizationSupport](#page-212-1) 1 [\[ECUC\\_EthSwt\\_00128\]](#page-212-2) [EthSwtDropDoubleTagged](#page-212-0) 1 [\[ECUC\\_EthSwt\\_00073\]](#page-212-3) [EthSwtIdx](#page-213-3) 1 [\[ECUC\\_EthSwt\\_00004\]](#page-213-4) [EthSwtMacAddressLearningMode](#page-213-0) 1 [\[ECUC\\_EthSwt\\_00236\]](#page-213-5) [EthSwtUsedInternalPriorityUpperValue](#page-214-0) 1 [\[ECUC\\_EthSwt\\_00245\]](#page-214-2) [EthSwtUsedTrafficClassUpperValue](#page-214-1) 1 [\[ECUC\\_EthSwt\\_00246\]](#page-214-3) [EthSwtConfigEcucPartitionRef](#page-215-0) 0..1 [\[ECUC\\_EthSwt\\_00130\]](#page-215-1) [EthSwtManagementEthCtrlRef](#page-215-2) 0..1 [\[ECUC\\_EthSwt\\_00110\]](#page-215-3) [EthSwtManagementPortRef](#page-216-2) 0..1 [\[ECUC\\_EthSwt\\_00111\]](#page-216-3)

d

4

[EthSwtVlanMembership](#page-318-1) 0..4095 Determines the membership of this Ethernet switch and the

<span id="page-211-1"></span>**[ECUC\_EthSwt\_00127] Definition of EcucFloatParamDef EthSwtArlTableEntry**

**Description** If present, this parameter specifies the timeout in seconds for removing unused entries

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

are not removed automatically.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

212 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

1..\* Definition to which EthSwtPorts an Ethernet frame shall be

address resolution lookup (ARL) table.

<span id="page-211-0"></span>from the ARL table of the Ethernet switch. If the parameter is not configured, entries

forwarded if the destination MAC address is not present in the

referenced ports to the virtual network, i.e. frames with this VID can be received and transmitted via the referenced ports.

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** EthSwtArlTableEntryTimeout

**Parent Container** [EthSwtConfig](#page-210-1)

**Type** EcucFloatParamDef

**Range** [1 .. 65535] **Default value** 300 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

[Config](#page-316-1)

**Timeout** d

c

c

[EthSwtUnknownMacDestAddress](#page-316-1)

<span id="page-212-2"></span>**[ECUC\_EthSwt\_00128] Definition of EcucBooleanParamDef EthSwtClockSyn-**

**Description** This parameter defines, if a Ethernet switch shall enable clock synchronization with

switches is deactivated.

clock synchronization.

<span id="page-212-1"></span>another Ethernet switch to which it is connected via uplink port.

If this parameter is set to TRUE the clock synchronization between connected Ethernet switches is activated and the clocks of the Ethernet switches are synchronized. If this parameter is set to FALSE the clock synchronization between connected Ethernet

This parameter shall only be set to TRUE if the Ethernet switch hardware supports

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-212-0"></span>If this parameter is set to TRUE double tagged frames are dropped at all ports. If this parameter is set to FALSE, then double tagged frames are forwarded. If double

This parameter shall only be set to TRUE when Switch-HW supports the filtering of

tagging is used as a feature, this parameter must be set to FALSE.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

double tagged frames as filtering by SW is NOT possible!

213 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-212-3"></span>**[ECUC\_EthSwt\_00073] Definition of EcucBooleanParamDef EthSwtDropDouble**

**Description** This parameter defines if a switch shall drop double tagged (Q in Q) frames.

**chronizationSupport** d

**Multiplicity** 1

**Value Configuration Class**

c

c

**Tagged** d

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [EthSwtConfig](#page-210-1)

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtDropDoubleTagged

**Type** EcucBooleanParamDef

**Parent Container** [EthSwtConfig](#page-210-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthSwtClockSynchronizationSupport

<span id="page-213-4"></span>**[ECUC\_EthSwt\_00004] Definition of EcucIntegerParamDef EthSwtIdx** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-213-5"></span>**[ECUC\_EthSwt\_00236] Definition of EcucEnumerationParamDef EthSwtMacAd-**

**Description** Defines the MAC address learning mode specified by [7, IEEE802.1Q] either shared

VLAN learning (SVL) or independent VLAN learning (IVL).

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

214 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-213-2"></span>IVL The Ethernet switch updates the ARL table

<span id="page-213-1"></span>SVL The Ethernet switch updates the ARL table

frame was received.

<span id="page-213-0"></span>(address resolution table) with an entry consiting of source MAC address and VLAN-ID of the received Ethernet frame and the ingress port from on which the Ethernet frame was received.

(address resolution table) with an entry consiting of source MAC address of the received Ethernet frame and the ingress port on which the Ethernet

<span id="page-213-3"></span>**Pre-compile time** X All Variants

**Description** Specifies the instance ID of the configured Ethernet Switch.

withAuto = true

**Parameter Name** EthSwtMacAddressLearningMode

**Type** EcucEnumerationParamDef

**Parameter Name** EthSwtIdx **Parent Container** [EthSwtConfig](#page-210-1)

**Multiplicity** 1

**Value Configuration Class**

**dressLearningMode** d

**Multiplicity** 1

**Default value** [SVL](#page-213-1) **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

**Range**

c

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtConfig](#page-210-1)

<span id="page-214-2"></span>**[ECUC\_EthSwt\_00245] Definition of EcucIntegerParamDef EthSwtUsedInternal**

**Description** Configure the upper value of the used internal priority range in the Ethernet switch.

Each priority is mapped to at least one traffic class.

**Pre-compile time** X All Variants

Value the highest internal priority value.

**Link time** –

**Post-build time** –

<span id="page-214-3"></span>**[ECUC\_EthSwt\_00246] Definition of EcucIntegerParamDef EthSwtUsedTraffic**

**Description** Configure the upper value of the used traffic class range in the Ethernet switch.

**Link time** –

**Post-build time** –

215 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Tags:** atp.Status=draft

<span id="page-214-0"></span>The range of used internal priority values is defined from 0 to EthSwtUsedInternal PriorityUpperValue, where zero is the lowest and EthSwtUsedInternalPriorityUpper

<span id="page-214-1"></span>The range of used traffic classes is defined from 0 to EthSwtUsedTrafficClassUpper

A traffic class is associated with exactly one egress queue at an egress port.

**Pre-compile time** X All Variants

**Parameter Name** EthSwtUsedInternalPriorityUpperValue

**Parent Container** [EthSwtConfig](#page-210-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** 7 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtConfig](#page-210-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** 7 **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** EthSwtUsedTrafficClassUpperValue

Value.

**Tags:** atp.Status=draft

**Value Configuration Class**

**ClassUpperValue** *Status:* DRAFT

**PriorityUpperValue**

*Status:* DRAFT

d

c

d

c

<span id="page-215-1"></span>**[ECUC\_EthSwt\_00130] Definition of EcucReferenceDef EthSwtConfigEcucParti-**

**Description** Maps the configuration of one single Ethernet switch to zero or one ECUC partitions.

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-215-2"></span>**Post-build time** –

<span id="page-215-3"></span>**[ECUC\_EthSwt\_00110] Definition of EcucReferenceDef EthSwtManagementEth**

**Description** Reference to the Ethernet controller connected to the management port where the management frames will be transmitted/received.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

216 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

switch driver is mapped to.

<span id="page-215-0"></span>The ECUC partition referenced is a subset of the ECUC partitions where the Ethernet

**tionRef** d

**Parameter Name** EthSwtConfigEcucPartitionRef

**Type** Reference to EcucPartition

**Parameter Name** EthSwtManagementEthCtrlRef

**Type** Symbolic name reference to EthCtrlConfig

**Parent Container** [EthSwtConfig](#page-210-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtConfig](#page-210-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**CtrlRef** d

<span id="page-216-3"></span>**[ECUC\_EthSwt\_00111] Definition of EcucReferenceDef EthSwtManagementPort**

<span id="page-216-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Reference to the port where the management CPU is connected to.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_EthSwt\_00229] Definition of EcucParamConfContainerDef EthSwtAts**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

217 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Parameter Name** EthSwtManagementPortRef

**Type** Reference to [EthSwtPort](#page-245-1)

**Parent Container** [EthSwtConfig](#page-210-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-216-0"></span>**10.1.4 EthSwtAtsGroupInstanceTable**

**Container Name** EthSwtAtsGroupInstanceTable

**Description** Collection of AtsGroupInstanceEntrys.

**Container Name Multiplicity Scope / Dependency** [EthSwtAtsGroupInstanceEntry](#page-217-2) 0..\* AtsGroupInstanceEntry.

<span id="page-216-1"></span>**Tags:** atp.Status=draft

**Parent Container** [EthSwtConfig](#page-210-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**Multiplicity Configuration Class**

**Value Configuration Class**

**GroupInstanceTable**

*Status:* DRAFT

**Ref** d

c

d

c

<span id="page-217-0"></span>**10.1.5 EthSwtAtsGroupInstanceEntry**

**Container Name** EthSwtAtsGroupInstanceEntry **Parent Container** [EthSwtAtsGroupInstanceTable](#page-216-1) **Description** AtsGroupInstanceEntry.

<span id="page-217-2"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** EthSwtAtsGroupMaximumResidenceTime

<span id="page-217-1"></span>bridge in seconds. **Tags:** atp.Status=draft

**Parent Container** [EthSwtAtsGroupInstanceEntry](#page-217-2)

**Type** EcucFloatParamDef

[EthSwtAtsGroupMaximumResidenceTime](#page-217-1) 1 [\[ECUC\\_EthSwt\\_00195\]](#page-217-3)

<span id="page-217-3"></span>**[ECUC\_EthSwt\_00195] Definition of EcucFloatParamDef EthSwtAtsGroupMaxi-**

**Description** The parameter defines the maximum duration limit for which frames can reside in a

218 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**GroupInstanceEntry**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**mumResidenceTime**

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

*Status:* DRAFT

*Status:* DRAFT

d

c

d

c

**[ECUC\_EthSwt\_00230] Definition of EcucParamConfContainerDef EthSwtAts**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-218-0"></span>**10.1.6 EthSwtDemEventParameterRefs**

**Parent Container** [EthSwtConfig](#page-210-1)

**Parameter Name** ETHSWT\_E\_ACCESS

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [EthSwtDemEventParameterRefs](#page-218-1)

**Type** Symbolic name reference to DemEventParameter

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Container Name** EthSwtDemEventParameterRefs

**EventParameterRefs** d

**[ECUC\_EthSwt\_00016] Definition of EcucParamConfContainerDef EthSwtDem**

**Description** Container for the references to DemEventParameter elements which shall be invoked

**Pre-compile time** X All Variants

vendor-specific error references.

**Parameter Name Multiplicity ECUC ID**

**Link time** –

**Post-build time** –

[ETHSWT\\_E\\_ACCESS](#page-218-2) 0..1 [\[ECUC\\_EthSwt\\_00006\]](#page-218-3) [ETHSWT\\_E\\_SYNCPORT2PHY](#page-219-2) 0..1 [\[ECUC\\_EthSwt\\_00125\]](#page-219-3)

<span id="page-218-3"></span>**[ECUC\_EthSwt\_00006] Definition of EcucReferenceDef ETHSWT\_E\_ACCESS** d

**Description** Reference to the DemEventParameter which shall be issued when the error "Ethernet

219 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-218-2"></span>Switch Access Failure" has occurred.

<span id="page-218-1"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

<span id="page-219-3"></span>**[ECUC\_EthSwt\_00125] Definition of EcucReferenceDef ETHSWT\_E\_SYNC-**

**Description** Reference to the DemEventParameter which shall be issued when the error "Ethernet

<span id="page-219-4"></span>**[ECUC\_EthSwt\_00205] Definition of EcucParamConfContainerDef EthSwtMac**

<span id="page-219-2"></span>switch port and the referenced Ethernet transceiver are in contradicting modes" has

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-219-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**PORT2PHY** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-219-0"></span>**10.1.7 EthSwtMacForwardingTable**

**Parent Container** [EthSwtConfig](#page-210-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** EthSwtMacForwardingTable

**Description** Represents a MAC forwarding table.

**Parameter Name Multiplicity ECUC ID**

[EthSwtPredefinedMacAddress](#page-220-0) 1 [\[ECUC\\_EthSwt\\_00206\]](#page-220-1) [EthSwtMacForwardingTablePortRef](#page-220-2) 1..255 [\[ECUC\\_EthSwt\\_00207\]](#page-220-3) [EthSwtVlanMembershipRef](#page-221-1) 0..4095 [\[ECUC\\_EthSwt\\_00237\]](#page-221-3)

220 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Multiplicity Configuration Class**

**Value Configuration Class**

**ForwardingTable** d

c

**Parameter Name** ETHSWT\_E\_SYNCPORT2PHY **Parent Container** [EthSwtDemEventParameterRefs](#page-218-1)

occurred.

**Type** Symbolic name reference to DemEventParameter

<span id="page-220-1"></span>**[ECUC\_EthSwt\_00206] Definition of EcucStringParamDef EthSwtPredefinedMac**

**Description** Specifies a 48-bit physical addresses (MAC addresses) network byte order, which can

further addresses can be learned during runtime.

<span id="page-220-3"></span>**[ECUC\_EthSwt\_00207] Definition of EcucReferenceDef EthSwtMacForwarding**

<span id="page-220-0"></span>be reached via the referenced port and if available via the referenced VLAN . Note that

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-220-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

221 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Address** d

**Multiplicity** 1

**Default value** – **Length** 17-17

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 1..255

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**TablePortRef** d

c

c

**Parameter Name** EthSwtPredefinedMacAddress **Parent Container** [EthSwtMacForwardingTable](#page-219-1)

**Regular Expression** ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

**Parameter Name** EthSwtMacForwardingTablePortRef **Parent Container** [EthSwtMacForwardingTable](#page-219-1)

**Type** Reference to [EthSwtPort](#page-245-1)

**Description** References the ports the MAC shall be assigned to.

**Type** EcucStringParamDef

<span id="page-221-3"></span>**[ECUC\_EthSwt\_00237] Definition of EcucReferenceDef EthSwtVlanMembership**

**Description** References the VLAN-IDs the MAC address shall be assigned to. Please note, this

Ref, is member of the referenced VLAN.

**[ECUC\_EthSwt\_00043] Definition of EcucParamConfContainerDef EthSwtNvm** d

**Description** Configuration of one Ethernet Switch Nvm usage in case the module requires non

**Link time** –

**Post-build time** –

[EthSwtConfigurationNvmBlockDescriptorRef](#page-222-0) 1 [\[ECUC\\_EthSwt\\_00134\]](#page-222-1) [EthSwtTableNvmBlockDescriptorRef](#page-222-2) 1 [\[ECUC\\_EthSwt\\_00044\]](#page-222-3)

222 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Parameter Name Multiplicity ECUC ID**

<span id="page-221-2"></span>volatile memory in the Ecu to store switch configuration.

**Pre-compile time** X All Variants

<span id="page-221-1"></span>reference is used if EthSwtMacAddressLearningMode is set to IVL (independent VLAN

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: Those references are only valid if EthSwtMacAddressLearningMode is set to IVL and the EthSwtPort, which is referenced via EthSwtMacForwardingTablePort

**Ref** d

c

**Parameter Name** EthSwtVlanMembershipRef **Parent Container** [EthSwtMacForwardingTable](#page-219-1)

**Multiplicity** 0..4095

**Scope / Dependency** scope: local

**Container Name** EthSwtNvm **Parent Container** [EthSwtConfig](#page-210-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-221-0"></span>**10.1.8 EthSwtNvm**

learning).

**Type** Reference to [EthSwtVlanMembership](#page-318-1)

<span id="page-222-1"></span>**[ECUC\_EthSwt\_00134] Definition of EcucReferenceDef EthSwtConfiguration**

**Description** Reference to the Nvm block description in the Nvm module configuration to store e.g.

**Link time** –

**Post-build time** –

<span id="page-222-3"></span>**[ECUC\_EthSwt\_00044] Definition of EcucReferenceDef EthSwtTableNvmBlock**

**Description** Reference to the Nvm block description in the Nvm module configuration to store e.g.

**Link time** –

**Post-build time** –

EthSwtTableNvmBlockDescriptorRef: EcucReferenceDef requiresSymbolicNameValue = true

**Figure 10.4: [EthSwtNvm](#page-221-2)**

223 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

EthSwtConfigurationNvmBlockDescriptorRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference +destination

**Pre-compile time** X All Variants

<span id="page-222-2"></span>the learned ARL table

**Type** Symbolic name reference to NvMBlockDescriptor

+reference

**Pre-compile time** X All Variants

the port mirror configurations

**Parameter Name** EthSwtConfigurationNvmBlockDescriptorRef

**Type** Symbolic name reference to NvMBlockDescriptor

**Parameter Name** EthSwtTableNvmBlockDescriptorRef

**NvmBlockDescriptorRef** d

**Multiplicity** 1

**Value Configuration Class**

**DescriptorRef** d

c

c

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtNvm](#page-221-2)

**Scope / Dependency** scope: ECU

EthSwtNvm: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Parent Container** [EthSwtNvm](#page-221-2)

<span id="page-222-0"></span>AUTOSAR CP R24-11

NvMNvramBlockIdentifier: EcucIntegerParamDef symbolicNameValue = true

NvMBlockDescriptor: EcucParamConfContainerDef upperMultiplicity = 65536 lowerMultiplicity = 1

min = 2 max = 65535

+parameter

+destination

EthSwtAtsInstanceEntry: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**[ECUC\_EthSwt\_00218] Definition of EcucParamConfContainerDef EthSwtPSCM**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

[EthSwtPSFP](#page-227-1) 0..1 Configuration of Per-stream Filtering and Policing (PSFP).

EthSwtPSFP: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtAtsInstanceTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer +subContainer

**Figure 10.5: [EthSwtPSCM](#page-223-1)**

224 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-223-0"></span>**10.1.9 EthSwtPSCM**

**Container Name** EthSwtPSCM **Parent Container** [EthSwtConfig](#page-210-1)

**Post-Build Variant Multiplicity** true

EthSwtPSCM: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**Description** Per stream classification and metering.

**Container Name Multiplicity Scope / Dependency** [EthSwtAtsInstanceTable](#page-224-1) 0..1 EthSwtAtsInstanceTable

+subContainer

<span id="page-223-1"></span>**Tags:** atp.Status=draft

*Status:* DRAFT

d

c

<span id="page-224-0"></span>**10.1.10 EthSwtAtsInstanceTable**

**Container Name** EthSwtAtsInstanceTable

**Description** EthSwtAtsInstanceTable

<span id="page-224-1"></span>**Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [EthSwtPSCM](#page-223-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**stanceTable**

d

c

*Status:* DRAFT

**[ECUC\_EthSwt\_00226] Definition of EcucParamConfContainerDef EthSwtAtsIn-**

**Pre-compile time** X All Variants

configuration in the scope of the PSFP.

**Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

[EthSwtAtsInstanceEntry](#page-225-1) 0..\* Configuration of an Asynchronous Traffic Scheduler

225 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

EthSwtAtsInstanceEntry: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

EthSwtAtsGroupInstanceTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.6: [EthSwtAtsInstanceTable](#page-224-1)**

**[ECUC\_EthSwt\_00228] Definition of EcucParamConfContainerDef EthSwtAtsIn-**

**Description** Configuration of an Asynchronous Traffic Scheduler configuration in the scope of the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

EthSwtAtsInstanceTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-225-0"></span>**10.1.11 EthSwtAtsInstanceEntry**

**Container Name** EthSwtAtsInstanceEntry **Parent Container** [EthSwtAtsInstanceTable](#page-224-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

<span id="page-225-1"></span>PSFP.

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[EthSwtPortATSCommitedBurstSize](#page-226-0) 1 [\[ECUC\\_EthSwt\\_00197\]](#page-226-2) [EthSwtPortATSCommitedInformationRate](#page-226-1) 1 [\[ECUC\\_EthSwt\\_00198\]](#page-226-3) [EthSwtPortAtsSchedulerGroupRef](#page-227-2) 1 [\[ECUC\\_EthSwt\\_00196\]](#page-227-3)

226 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

EthSwtPSCM: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

**stanceEntry**

d

*Status:* DRAFT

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

+parameter

+parameter

+reference

+subContainer

min = 0 max = INF

<span id="page-226-2"></span>**[ECUC\_EthSwt\_00197] Definition of EcucIntegerParamDef EthSwtPortATSCom-**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-226-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

227 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-226-3"></span>**[ECUC\_EthSwt\_00198] Definition of EcucIntegerParamDef EthSwtPortATSCom-**

**No Included Containers**

**mitedBurstSize** *Status:* DRAFT

**Parameter Name** EthSwtPortATSCommitedBurstSize

**Description** Maximum token capacity of the token bucket.

**Parameter Name** EthSwtPortATSCommitedInformationRate

**Description** Defines the rate at which the token bucket is refilled with tokens. **Tags:** atp.Status=draft

**Parent Container** [EthSwtAtsInstanceEntry](#page-225-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

<span id="page-226-0"></span>**Tags:** atp.Status=draft

**Parent Container** [EthSwtAtsInstanceEntry](#page-225-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**mitedInformationRate**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

*Status:* DRAFT

c

d

c

d

c

<span id="page-227-3"></span>**[ECUC\_EthSwt\_00196] Definition of EcucReferenceDef EthSwtPortAtsScheduler**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_EthSwt\_00154] Definition of EcucParamConfContainerDef EthSwtPSFP**

<span id="page-227-1"></span>**Pre-compile time** X All Variants

EthSwtStreamFilterEntry. **Tags:** atp.Status=draft

values, where each value (table entry) could be referenced by a

**Link time** –

**Post-build time** –

[EthSwtFilterMaxSduSizeTable](#page-229-2) 0..1 EthSwtFilterMaxSduSizeTable represents a table of sdu size

5

228 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Description** Defines to which ATS scheduler group this ATS scheduler belongs to.

<span id="page-227-2"></span>**Tags:** atp.Status=draft

**Description** Configuration of Per-stream Filtering and Policing (PSFP). **Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

**GroupRef**

d

c

d

*Status:* DRAFT

**Parameter Name** EthSwtPortAtsSchedulerGroupRef

**Type** Reference to [EthSwtAtsGroupInstanceEntry](#page-217-2)

**Parent Container** [EthSwtAtsInstanceEntry](#page-225-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name** EthSwtPSFP **Parent Container** [EthSwtPSCM](#page-223-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**Value Configuration Class**

<span id="page-227-0"></span>**10.1.12 EthSwtPSFP**

*Status:* DRAFT

configurations, where each flowmeter configuration (table entry)

configurations, where each stream filter configuration (table entry) could reference a EthSwtFilterMaxSduSizeEntry, EthSwt

configurations, where each stream gate configuration (table entry) could be referenced by a EthSwtStreamFilterEntry.

> EthSwtStreamGateEntry: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> EthSwtStreamFilterEntry: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> > EthSwtStreamGateIPV: EcucIntegerParamDef

EthSwtFilterMaxSduSizeEntry: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtFilterMaxSduSize: EcucIntegerParamDef

min = 84 max = 2020

+parameter

min = 0 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

could be referenced by a EthSwtStreamFilterEntry.

FlowMeteringEntry and EthSwtStreamGateEntry.

+subContainer

+subContainer

4

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

[EthSwtFlowMeteringTable](#page-231-2) 0..1 EthSwtFlowMeteringTable represents a table of flowmeter

[EthSwtStreamFilterTable](#page-236-3) 0..1 EthSwtStreamFilterTable represents a table of stream filter

[EthSwtStreamGateTable](#page-243-1) 0..1 EthSwtStreamGateTable represents a table of stream gate

EthSwtStreamGateTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer +subContainer

EthSwtStreamFilterTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtFlowMeteringTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.7: [EthSwtPSFP](#page-227-1)**

229 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

EthSwtFilterMaxSduSizeTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+subContainer

**Container Name Multiplicity Scope / Dependency**

**Included Containers**

EthSwtPSFP: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

EthSwtPSCM: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

c

(size of an Ethernet packet) which is acceptable to be processed

The value of EthSwtFilterMaxSduSizeEntry consider the size of

• Ethernet frame (Dst MAC,Src MAC, VLAN-tag, TypeField,

• Minimum IPG (inter package gap) (12 byte times).

<span id="page-229-0"></span>**10.1.13 EthSwtFilterMaxSduSizeTable**

**Container Name** EthSwtFilterMaxSduSizeTable

**Parent Container** [EthSwtPSFP](#page-227-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**MaxSduSizeEntry** *Status:* DRAFT

**MaxSduSizeTable** *Status:* DRAFT

d

c

d

**[ECUC\_EthSwt\_00222] Definition of EcucParamConfContainerDef EthSwtFilter**

**Description** EthSwtFilterMaxSduSizeTable represents a table of sdu size values, where each value

**Link time** –

**Post-build time** –

[EthSwtFilterMaxSduSizeEntry](#page-230-0) 1..\* EthSwtFilterMaxSduSizeEntry defines the maximum SDU size

**[ECUC\_EthSwt\_00224] Definition of EcucParamConfContainerDef EthSwtFilter**

230 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

by the Ethernet switch.

• Preamble (7 byte)

**Tags:** atp.Status=draft

the following parts of an Ethernet packet:

• SFD (start of frame delimiter) (1 byte)

Payload, CRC Checksum)

**Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

<span id="page-229-1"></span>**10.1.14 EthSwtFilterMaxSduSizeEntry**

<span id="page-229-2"></span>(table entry) could be referenced by a EthSwtStreamFilterEntry.

**Pre-compile time** X All Variants

**Container Name** EthSwtFilterMaxSduSizeEntry **Parent Container** [EthSwtFilterMaxSduSizeTable](#page-229-2)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Parameter Name** EthSwtFilterMaxSduSize **Parent Container** [EthSwtFilterMaxSduSizeEntry](#page-230-0)

**Type** EcucIntegerParamDef

**Description** Max Sdu size.

**Range** 84 .. 2020

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

c

**Size**

d

c

**Description** EthSwtFilterMaxSduSizeEntry defines the maximum SDU size (size of an Ethernet

• SFD (start of frame delimiter) (1 byte)

• Minimum IPG (inter package gap) (12 byte times).

an Ethernet packet: • Preamble (7 byte)

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

<span id="page-230-1"></span>**Tags:** atp.Status=draft

[EthSwtFilterMaxSduSize](#page-230-1) 1 [\[ECUC\\_EthSwt\\_00225\]](#page-230-2)

<span id="page-230-2"></span>**[ECUC\_EthSwt\_00225] Definition of EcucIntegerParamDef EthSwtFilterMaxSdu**

<span id="page-230-0"></span>packet) which is acceptable to be processed by the Ethernet switch.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

231 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

The value of EthSwtFilterMaxSduSizeEntry consider the size of the following parts of

• Ethernet frame (Dst MAC,Src MAC, VLAN-tag, TypeField, Payload, CRC Checksum)

<span id="page-231-0"></span>**10.1.15 EthSwtFlowMeteringTable**

**Container Name** EthSwtFlowMeteringTable

**Parent Container** [EthSwtPSFP](#page-227-1)

<span id="page-231-1"></span>**10.1.16 EthSwtFlowMeteringEntry**

**Container Name** EthSwtFlowMeteringEntry **Parent Container** [EthSwtFlowMeteringTable](#page-231-2) **Description** Configuration of a flow metering.

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**MeteringEntry** *Status:* DRAFT

**MeteringTable** *Status:* DRAFT

d

c

d

**[ECUC\_EthSwt\_00219] Definition of EcucParamConfContainerDef EthSwtFlow**

**Description** EthSwtFlowMeteringTable represents a table of flowmeter configurations, where each

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_EthSwt\_00157] Definition of EcucParamConfContainerDef EthSwtFlow**

5

232 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

[EthSwtFlowMeteringEntry](#page-231-3) 1..\* Configuration of a flow metering.

<span id="page-231-3"></span>**Tags:** atp.Status=draft

<span id="page-231-2"></span>flowmeter configuration (table entry) could be referenced by a EthSwtStreamFilterEntry.

4

<span id="page-232-1"></span>**[ECUC\_EthSwt\_00162] Definition of EcucBooleanParamDef EthSwtFlowMeterCF**

**Description** Coupling Flag that defines if unused "green" tokens in the first bucket are transferred to

233 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Note: this parameter maps to IEEE802.1Q parameter "ieee8021PSFPFlowMeterCF".

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-232-0"></span>the second bucket as "yellow" tokens.

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[EthSwtFlowMeterCF](#page-232-0) 1 [\[ECUC\\_EthSwt\\_00162\]](#page-232-1) [EthSwtFlowMeteringCBS](#page-233-1) 1 [\[ECUC\\_EthSwt\\_00159\]](#page-233-2) [EthSwtFlowMeteringCIR](#page-233-0) 1 [\[ECUC\\_EthSwt\\_00158\]](#page-233-3) [EthSwtFlowMeteringColorMode](#page-234-0) 1 [\[ECUC\\_EthSwt\\_00163\]](#page-234-2) [EthSwtFlowMeteringEBS](#page-234-1) 1 [\[ECUC\\_EthSwt\\_00161\]](#page-234-3) [EthSwtFlowMeteringEIR](#page-235-0) 1 [\[ECUC\\_EthSwt\\_00160\]](#page-235-1)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Parameter Name** EthSwtFlowMeterCF **Parent Container** [EthSwtFlowMeteringEntry](#page-231-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

c

d

c

<span id="page-233-2"></span>**[ECUC\_EthSwt\_00159] Definition of EcucIntegerParamDef EthSwtFlowMetering**

<span id="page-233-1"></span>Note: this parameter maps to IEEE802.1Q parameter "ieee8021PSFPFlowMeterCBS".

<span id="page-233-0"></span>Note: this parameter maps to IEEE802.1Q parameter "ieee8021PSFPFlowMeterCIR".

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-233-3"></span>**[ECUC\_EthSwt\_00158] Definition of EcucIntegerParamDef EthSwtFlowMetering**

**Description** Committed Information Rate (accepted rate in green token bucket) in bits per second.

234 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Tags:** atp.Status=draft

**Description** Committed Burst Size (accepted burst size in green token bucket).

**Tags:** atp.Status=draft

**CBS**

d

c

**CIR**

d

c

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

*Status:* DRAFT

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthSwtFlowMeteringCIR **Parent Container** [EthSwtFlowMeteringEntry](#page-231-3)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parameter Name** EthSwtFlowMeteringCBS **Parent Container** [EthSwtFlowMeteringEntry](#page-231-3)

**Type** EcucIntegerParamDef

<span id="page-234-2"></span>**[ECUC\_EthSwt\_00163] Definition of EcucEnumerationParamDef EthSwtFlowMe-**

**Description** Parameter that defines if color-aware or color-blind mode is used. The mode indicates

ETHSWT\_COLOR\_AWARE color aware color mode.

ETHSWT\_COLOR\_BLIND color blind color mode.

<span id="page-234-3"></span>**[ECUC\_EthSwt\_00161] Definition of EcucIntegerParamDef EthSwtFlowMetering**

**Description** Excess burst size (accepted burst size in yellow token bucket).

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-234-1"></span>Note: this parameter maps to IEEE802.1Q parameter "ieee8021PSFPFlowMeterEBS".

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

235 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

frames are treated like green frames.

**Tags:** atp.Status=draft

<span id="page-234-0"></span>if a color that might be assigned at ingress is used to chose the bucket from which to take tokens; only green and yellow can be assigned; basically, in color-blind mode, all

Note: this parameter maps to IEEE802.1Q parameter "ieee8021PSFPFlowMeterCM".

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**teringColorMode** *Status:* DRAFT

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthSwtFlowMeteringEBS **Parent Container** [EthSwtFlowMeteringEntry](#page-231-3)

**Type** EcucIntegerParamDef

**Value Configuration Class**

**Parameter Name** EthSwtFlowMeteringColorMode **Parent Container** [EthSwtFlowMeteringEntry](#page-231-3)

**Type** EcucEnumerationParamDef

d

**Range**

c

**EBS**

d

c

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-235-1"></span>**[ECUC\_EthSwt\_00160] Definition of EcucIntegerParamDef EthSwtFlowMetering**

**Description** Excess Information Rate (accepted rate in yellow token bucket) in bits per second.

**Tags:** atp.Status=draft

EthSwtFlowMeteringEntry: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

EthSwtFlowMeteringTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtFlowMeteringColorMode: EcucEnumerationParamDef lowerMultiplicity = 1

+parameter

<span id="page-235-0"></span>Note: this parameter maps to IEEE802.1Q parameter "ieee8021PSFPFlowMeterEIR".

EthSwtFlowMeteringCIR: EcucIntegerParamDef

EthSwtFlowMeteringCBS: EcucIntegerParamDef

EthSwtFlowMeteringEIR: EcucIntegerParamDef

EthSwtFlowMeteringEBS: EcucIntegerParamDef

EthSwtFlowMeterCF: EcucBooleanParamDef

ETHSWT\_COLOR\_BLIND: EcucEnumerationLiteralDef

EcucEnumerationLiteralDef

upperMultiplicity = 1 ETHSWT\_COLOR\_AWARE:

+literal

**Figure 10.8: [EthSwtFlowMeteringEntry](#page-231-3)**

236 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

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

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**EIR**

d

c

*Status:* DRAFT

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** EthSwtFlowMeteringEIR **Parent Container** [EthSwtFlowMeteringEntry](#page-231-3)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

<span id="page-236-0"></span>**10.1.17 EthSwtStreamFilterTable**

**Container Name** EthSwtStreamFilterTable

**Parent Container** [EthSwtPSFP](#page-227-1)

<span id="page-236-1"></span>**10.1.18 EthSwtStreamFilterEntry**

**Container Name** EthSwtStreamFilterEntry **Parent Container** [EthSwtStreamFilterTable](#page-236-3)

**Post-Build Variant Multiplicity** true

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**FilterTable**

d

c

d

**FilterEntry**

*Status:* DRAFT

*Status:* DRAFT

**[ECUC\_EthSwt\_00214] Definition of EcucParamConfContainerDef EthSwtStream**

**Description** EthSwtStreamFilterTable represents a table of stream filter configurations, where each

**Link time** –

**Post-build time** –

[EthSwtStreamFilterEntry](#page-236-2) 1..\* This container represents a stream filter, where EthSwtStream

**[ECUC\_EthSwt\_00217] Definition of EcucParamConfContainerDef EthSwtStream**

**Description** This container represents a stream filter, where EthSwtStreamFilterPriority and EthSwt

<span id="page-236-2"></span>5

237 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Tags:** atp.Status=draft

AssignedStreamHandle are used to detect a matching Ethernet frame.

**Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

Entry, EthSwtFlowMeteringEntry and EthSwtStreamGateEntry.

**Pre-compile time** X All Variants

<span id="page-236-3"></span>stream filter configuration (table entry) could reference a EthSwtFilterMaxSduSize

detect a matching Ethernet frame.

**Tags:** atp.Status=draft

FilterPriority and EthSwtAssignedStreamHandle are used to

stream filter, which is used to detect a matching Ethernet frame. The EthSwtAssignedStreamHandle could represent a list of

Additionally it could set a wildcard flag (EthSwtStreamHandleId Wildcard), where any assigned stream handle id carried by an

Ethernet frame would match to this stream filter.

4

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** EthSwtStreamFilterEntryPosition **Parent Container** [EthSwtStreamFilterEntry](#page-236-2)

**Type** EcucIntegerParamDef

[EthSwtStreamFilterEntryPosition](#page-237-0) 1 [\[ECUC\\_EthSwt\\_00216\]](#page-237-1) [EthSwtStreamFilterPriority](#page-238-0) 1 [\[ECUC\\_EthSwt\\_00215\]](#page-238-1) [EthSwtAtsInstanceEntryRef](#page-238-2) 0..1 [\[ECUC\\_EthSwt\\_00227\]](#page-238-3) [EthSwtFilterMaxSduSizeRef](#page-239-0) 0..1 [\[ECUC\\_EthSwt\\_00223\]](#page-239-2) [EthSwtFlowMeteringEntryRef](#page-239-1) 0..1 [\[ECUC\\_EthSwt\\_00221\]](#page-239-3) [EthSwtStreamGateEntryRef](#page-240-0) 0..1 [\[ECUC\\_EthSwt\\_00213\]](#page-240-1)

[EthSwtAssignedStreamHandle](#page-242-0) 1 This container represents an assigned stream handle id of this

<span id="page-237-1"></span>**[ECUC\_EthSwt\_00216] Definition of EcucIntegerParamDef EthSwtStreamFilter**

**Description** Specifies the position as unique ID within an ordered list of EthSwtStreamFilterEntrys.

5

238 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Entry with position 0 is processed first.

**Tags:** atp.Status=draft

<span id="page-237-0"></span>The ordered list shall start with 0 and continue as linear list with no gaps.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Note: The list is processed in ascending order. The instance of EthSwtStreamFilter

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**EntryPosition** *Status:* DRAFT

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

c

d

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

assigned stream handle ids.

**Tags:** atp.Status=draft

4

<span id="page-238-1"></span>**[ECUC\_EthSwt\_00215] Definition of EcucIntegerParamDef EthSwtStreamFilter**

**Description** This parameter represents an assigned priority of this stream filter, which is used to

<span id="page-238-3"></span>**[ECUC\_EthSwt\_00227] Definition of EcucReferenceDef EthSwtAtsInstanceEntry**

**Description** Reference to an entry of an ATS table, where the entry represents a configuration for

<span id="page-238-2"></span>asynchronous traffic shaping. **Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

239 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-238-0"></span>detect a matching Ethernet frame.

**Tags:** atp.Status=draft

**Scope / Dependency** scope: ECU

**Parameter Name** EthSwtStreamFilterPriority **Parent Container** [EthSwtStreamFilterEntry](#page-236-2)

**Type** EcucIntegerParamDef

c

d

c

**Ref**

d

**Priority**

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Parameter Name** EthSwtAtsInstanceEntryRef **Parent Container** [EthSwtStreamFilterEntry](#page-236-2)

**Type** Reference to [EthSwtAtsInstanceEntry](#page-225-1)

4

<span id="page-239-2"></span>**[ECUC\_EthSwt\_00223] Definition of EcucReferenceDef EthSwtFilterMaxSduSize**

**Description** Reference to an entry of a max-sdu-size table, where the entry represents a particular

<span id="page-239-3"></span>**[ECUC\_EthSwt\_00221] Definition of EcucReferenceDef EthSwtFlowMeteringEn-**

**Description** Reference to an entry of a flow metering table, where the entry represents a configuration for flow metering.

5

240 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-239-1"></span>**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Parameter Name** EthSwtFlowMeteringEntryRef **Parent Container** [EthSwtStreamFilterEntry](#page-236-2)

**Type** Reference to [EthSwtFlowMeteringEntry](#page-231-3)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** EthSwtFilterMaxSduSizeRef **Parent Container** [EthSwtStreamFilterEntry](#page-236-2)

<span id="page-239-0"></span>value.

**Type** Reference to [EthSwtFilterMaxSduSizeEntry](#page-230-0)

**Tags:** atp.Status=draft

c

**Ref**

d

c

d

**tryRef**

*Status:* DRAFT

*Status:* DRAFT

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

4

<span id="page-240-1"></span>**[ECUC\_EthSwt\_00213] Definition of EcucReferenceDef EthSwtStreamGateEntry**

**Description** Reference to an entry of a gate table, where the entry represents a configuration for a

**Link time** –

**Post-build time** –

241 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** EthSwtStreamGateEntryRef **Parent Container** [EthSwtStreamFilterEntry](#page-236-2)

<span id="page-240-0"></span>gate.

**Type** Reference to [EthSwtStreamGateEntry](#page-244-1)

**Tags:** atp.Status=draft

**Value Configuration Class**

*Status:* DRAFT

c

**Ref**

d

c

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

EthSwtStreamHandleId: EcucIntegerParamDef

EthSwtStreamHandleIdWildcard: EcucBooleanParamDef

EthSwtFilterMaxSduSizeEntry: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtAtsInstanceEntry: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtFlowMeteringEntry: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtStreamGateEntry: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

+destination

+parameter

+parameter

EthSwtStreamFilterEntry: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

EthSwtAssignedStreamHandle: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

EthSwtStreamFilterEntryPosition: EcucIntegerParamDef

EthSwtStreamFilterPriority: EcucIntegerParamDef

EthSwtFilterMaxSduSizeRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtAtsInstanceEntryRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtFlowMeteringEntryRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtStreamGateEntryRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.9: [EthSwtStreamFilterEntry](#page-236-2)**

**[ECUC\_EthSwt\_00231] Definition of EcucParamConfContainerDef EthSwtAs-**

242 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

min = 0 max = 7

+parameter

+parameter

+subContainer

+reference

+reference

<span id="page-241-0"></span>**10.1.19 EthSwtAssignedStreamHandle**

**signedStreamHandle**

*Status:* DRAFT

d

+reference

+reference

min = 0 max = 65535

EthSwtStreamFilterTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Container Name** EthSwtAssignedStreamHandle **Parent Container** [EthSwtStreamFilterEntry](#page-236-2)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Parameter Name** EthSwtStreamHandleId **Parent Container** [EthSwtAssignedStreamHandle](#page-242-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..\*

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

c

**Id**

d

c

filter.

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[EthSwtStreamHandleId](#page-242-1) 0..\* [\[ECUC\\_EthSwt\\_00210\]](#page-242-2) [EthSwtStreamHandleIdWildcard](#page-243-2) 1 [\[ECUC\\_EthSwt\\_00209\]](#page-243-3)

<span id="page-242-2"></span>**[ECUC\_EthSwt\_00210] Definition of EcucIntegerParamDef EthSwtStreamHandle**

**Description** Assigned stream handle id of this stream filter, which is used for evaluation of a

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

243 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-242-1"></span>matching Ethernet frame. **Tags:** atp.Status=draft

**Description** This container represents an assigned stream handle id of this stream filter, which is

represent a list of assigned stream handle ids.

<span id="page-242-0"></span>used to detect a matching Ethernet frame. The EthSwtAssignedStreamHandle could

Additionally it could set a wildcard flag (EthSwtStreamHandleIdWildcard), where any assigned stream handle id carried by an Ethernet frame would match to this stream

<span id="page-243-3"></span>**[ECUC\_EthSwt\_00209] Definition of EcucBooleanParamDef EthSwtStreamHan-**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_EthSwt\_00212] Definition of EcucParamConfContainerDef EthSwtStream**

**Description** EthSwtStreamGateTable represents a table of stream gate configurations, where each

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

244 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-243-1"></span>stream gate configuration (table entry) could be referenced by a EthSwtStreamFilter

**Description** Defines whether this EthSwtAssignedStreamHandle includes the wildcard.

<span id="page-243-2"></span>**Tags:** atp.Status=draft

**dleIdWildcard** *Status:* DRAFT

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-243-0"></span>**10.1.20 EthSwtStreamGateTable**

**Container Name** EthSwtStreamGateTable

Entry.

**Container Name Multiplicity Scope / Dependency**

[EthSwtStreamGateEntry](#page-244-1) 1..\* Configuration of a stream gate.

**Tags:** atp.Status=draft

**Parent Container** [EthSwtPSFP](#page-227-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**Value Configuration Class**

**Parameter Name** EthSwtStreamHandleIdWildcard **Parent Container** [EthSwtAssignedStreamHandle](#page-242-0)

**Type** EcucBooleanParamDef

d

c

d

**GateTable**

*Status:* DRAFT

c

d

c

**IPV**

d

**GateEntry**

*Status:* DRAFT

<span id="page-244-0"></span>**10.1.21 EthSwtStreamGateEntry**

**Container Name** EthSwtStreamGateEntry **Parent Container** [EthSwtStreamGateTable](#page-243-1) **Description** Configuration of a stream gate.

**Parameter Name** EthSwtStreamGateIPV **Parent Container** [EthSwtStreamGateEntry](#page-244-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**[ECUC\_EthSwt\_00155] Definition of EcucParamConfContainerDef EthSwtStream**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-244-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

shall be ignored. **Tags:** atp.Status=draft

[EthSwtStreamGateIPV](#page-244-2) 1 [\[ECUC\\_EthSwt\\_00156\]](#page-244-3)

<span id="page-244-3"></span>**[ECUC\_EthSwt\_00156] Definition of EcucIntegerParamDef EthSwtStreamGate**

**Description** Internal Priority Value (IPV), a priority value that determines the assigned traffic class.

5

245 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-244-2"></span>Note: The upper value is limited by the configured used internal priority value of the this Ethernet switch (EthSwtUsedInternalPriorityUpperValue). The remaining value range

4

<span id="page-245-2"></span>**[ECUC\_EthSwt\_00005] Definition of EcucParamConfContainerDef EthSwtPort** d

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-245-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name** EthSwtPort **Parent Container** [EthSwtConfig](#page-210-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Description** Configuration of one Ethernet Switch Port.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[EthSwtFramePreemptionEnable](#page-246-0) 1 [\[ECUC\\_EthSwt\\_00254\]](#page-246-1) [EthSwtPortIdx](#page-246-2) 1 [\[ECUC\\_EthSwt\\_00013\]](#page-246-3) [EthSwtPortInterPacketGap](#page-247-0) 0..1 [\[ECUC\\_EthSwt\\_00238\]](#page-247-1) [EthSwtPortMacLayerSpeed](#page-247-2) 0..1 [\[ECUC\\_EthSwt\\_00114\]](#page-247-3) [EthSwtPortMacLayerSubType](#page-248-0) 0..1 [\[ECUC\\_EthSwt\\_00113\]](#page-248-1) [EthSwtPortMacLayerType](#page-248-2) 0..1 [\[ECUC\\_EthSwt\\_00072\]](#page-248-3) [EthSwtPortPhysicalLayerType](#page-249-0) 0..1 [\[ECUC\\_EthSwt\\_00054\]](#page-249-1) [EthSwtPortRole](#page-250-1) 0..1 [\[ECUC\\_EthSwt\\_00101\]](#page-250-3) [EthSwtPortTimeStampSupport](#page-250-0) 1 [\[ECUC\\_EthSwt\\_00112\]](#page-250-4) [EthSwtPortTrcvRef](#page-251-0) 0..1 [\[ECUC\\_EthSwt\\_00041\]](#page-251-1)

[EthSwtPortEgress](#page-254-1) 1 Configuration of one Ethernet Switch Port Egress behavior. [EthSwtPortIngress](#page-277-1) 1 Configuration of one Ethernet Switch Port ingress behavior.

246 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Value Configuration Class**

<span id="page-245-0"></span>**10.1.22 EthSwtPort**

c

<span id="page-246-1"></span>**[ECUC\_EthSwt\_00254] Definition of EcucBooleanParamDef EthSwtFramePre-**

<span id="page-246-0"></span>If the Ethernet switch hardware supports frame preemption and this parameter is set TRUE, then frame preemption for the corresponding EthSwtPort is enabled. If for some traffic class(es) EthSwtTrafficClassToPreemptionStatusAssignment at the egress port queue is additionally configured to ETHSWT\_TRAFFIC\_CLASS\_PREEMPTABLE, then frame preemption for the respective traffic class(es) at the correponding EthSwtEgress

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: If an Ethernet switch hardware does not support frame preemption, then

**Description** Configures whether frame preemption for this EthSwtPort is enabled.

<span id="page-246-2"></span>this parameter shall be set to false.

<span id="page-246-3"></span>**[ECUC\_EthSwt\_00013] Definition of EcucIntegerParamDef EthSwtPortIdx** d

**Pre-compile time** X All Variants

**Description** Specifies the instance ID of the configured Ethernet Switch Port.

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

247 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Port is possible. **Tags:** atp.Status=draft

**emptionEnable** *Status:* DRAFT

**Parameter Name** EthSwtFramePreemptionEnable

**Type** EcucBooleanParamDef

**Parent Container** [EthSwtPort](#page-245-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthSwtPortIdx **Parent Container** [EthSwtPort](#page-245-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

d

c

c

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-247-1"></span>**[ECUC\_EthSwt\_00238] Definition of EcucIntegerParamDef EthSwtPortInter**

**Description** This parameter defines the transmit Inter-Packet Gap (IPG) (also called interframe gap

**Post-build time** –

**Post-build time** –

<span id="page-247-3"></span>**[ECUC\_EthSwt\_00114] Definition of EcucEnumerationParamDef EthSwtPortMac**

exist if the hardware and driver support setting the IPG.

<span id="page-247-0"></span>(IFG)) between transmitted Ethernet packets in "byte times". This parameter can only

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-247-2"></span>–

–

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**PacketGap** d

**Parameter Name** EthSwtPortInterPacketGap

**Type** EcucIntegerParamDef

**Parent Container** [EthSwtPort](#page-245-1)

**Range** 0 .. 10000 **Default value** 12 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtPort](#page-245-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Parameter Name** EthSwtPortMacLayerSpeed

**Type** EcucEnumerationParamDef

**Description** Defines the baud rate of the MAC layer.

ETH\_MAC\_LAYER\_ SPEED\_100M

ETH\_MAC\_LAYER\_ SPEED\_2500M

ETH\_MAC\_LAYER\_SPEED\_10G – ETH\_MAC\_LAYER\_SPEED\_10M – ETH\_MAC\_LAYER\_SPEED\_1G –

ETH\_MAC\_LAYER\_SPEED\_5G –

**Post-build time** – **Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

248 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**LayerSpeed** d

**Range**

c

VARIANT-POST-BUILD

<span id="page-248-0"></span>direct connection between two Ethernet MACs)

10b-coded media-independent interface

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-248-2"></span>MAC layer interface (data) bandwith class 1Gbit/ s (e.g. GMII, RGMII, SGMII, RvGMII, USGMII)

4

<span id="page-248-1"></span>**[ECUC\_EthSwt\_00113] Definition of EcucEnumerationParamDef EthSwtPortMac**

**Post-build time** –

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtPort](#page-245-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtPort](#page-245-1)

**Multiplicity** 0..1

**Parameter Name** EthSwtPortMacLayerType

**Type** EcucEnumerationParamDef **Range** ETHSWT\_PORT\_MAC\_LAYER\_

**Description** Defines the MAC layer type of this EthSwtPort.

TYPE\_XGMII

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** EthSwtPortMacLayerSubType

**Type** EcucEnumerationParamDef

**Description** Defines the MAC layer subtype of this EthSwtPort.

c

**Range**

c

**LayerType** d

**LayerSubType** d

**Link time** X VARIANT-LINK-TIME,

REDUCED Reduced media-independent interface

STANDARD standard media-independent interface

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Post-build time** –

<span id="page-248-3"></span>**[ECUC\_EthSwt\_00072] Definition of EcucEnumerationParamDef EthSwtPortMac**

5

249 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

REVERSED reversed media-independent interface (to provide

SERIAL low-power and low pin-count serial 8b/10b-coded

UNIVERSAL\_SERIAL Universal low-power and low pin-count serial 8b/

media-independent interface

MAC layer interface (data) bandwith class 100Mbit/s (e.g. MII, RMII, RvMII, SMII, RvMII)

MAC layer interface (data) bandwith class

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-249-0"></span>physical layer interface 10GBASE-T1 (10Gbit/s,

1pair). Used for automotive.

pair). Used for automotive.

1 pair). Used for automotive.

pair). Used for automotive.

1pair). Used for automotive.

1pair). Used for automotive.

pairs). Used for consumer electronic.

2 pairs). Used for consumer electronic.

VARIANT-POST-BUILD

ETHSWT\_PORT\_1000BASE\_T physical layer interface 1000BASE-T (1Gbit/s, 4

ETHSWT\_PORT\_1000BASE\_T1 physical layer interface 1000BASE-T1 (1Gbit/s, 1

ETHSWT\_PORT\_100BASE\_T1 physical layer interface 100BASE-T1 (100Mbit/s,

ETHSWT\_PORT\_100BASE\_TX physical layer interface 100BASE-TX (100Mbit/s,

ETHSWT\_PORT\_10BASE\_T1S physical layer interface 10BASE-T1S (10Mbit/s, 1

ETHSWT\_PORT\_2500BASE\_T1 physical layer interface 2.5GBASE-T1 (2.5Gbit/s,

ETHSWT\_PORT\_5000BASE\_T1 physical layer interface 5GBASE-T1 (5Gbit/s,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

10Gbit/s

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

4

ETHSWT\_PORT\_MAC\_LAYER\_

ETHSWT\_PORT\_MAC\_LAYER\_

**Post-build time** –

**Post-build time** –

<span id="page-249-1"></span>**[ECUC\_EthSwt\_00054] Definition of EcucEnumerationParamDef EthSwtPort**

TYPE\_XMII

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtPort](#page-245-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Parameter Name** EthSwtPortPhysicalLayerType

**Type** EcucEnumerationParamDef

**Description** Defines the physical layer type of this EthSwtPort.

T1

ETHSWT\_PORT\_10000BASE\_

**Post-build time** – **Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

250 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Multiplicity Configuration Class**

**Value Configuration Class**

**PhysicalLayerType** d

c

**Range**

TYPE\_XXGMII

VARIANT-POST-BUILD

The host ECU controls the connected Coupling

CouplingPort of a CouplingElement located on the same ECU (CouplingElement.ecuInstance) using the CouplingPortConnection. This is used

<span id="page-250-2"></span>Element (e.g. Ethernet switch).

to model a cascaded switch.

4

<span id="page-250-3"></span>**[ECUC\_EthSwt\_00101] Definition of EcucEnumerationParamDef EthSwtPortRole**

**Description** Set a special role of the Ethernet switch port. It is either a host port or a up link port. If

<span id="page-250-1"></span>not configured it is a standard port.

**Post-build time** –

shall reference an EthTrcv.

**Scope / Dependency** scope: ECU

**Parameter Name** EthSwtPortRole **Parent Container** [EthSwtPort](#page-245-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [EthSwtPort](#page-245-1)

**Multiplicity** 1

**Parameter Name** EthSwtPortTimeStampSupport

**Description** Enables/Disables the Switch-port specific timestamping.

**Multiplicity Configuration Class**

**Value Configuration Class**

**StampSupport** d

c

d

**Range**

c

**Link time** X VARIANT-LINK-TIME,

dependency: If a EthSwtPort has an EthSwtPortPhysicalLayerType then EthSwtPort

ETHSWT\_HOST\_PORT The hostPort is connected to an ECU (host ecu).

ETHSWT\_UP\_LINK\_PORT A CouplingPort can be connected to another

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

shall be connected to a master switch by one up link port.

<span id="page-250-4"></span>**[ECUC\_EthSwt\_00112] Definition of EcucBooleanParamDef EthSwtPortTime**

<span id="page-250-0"></span>5

251 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

dependency: One Ethernet switch shall have either exactly one host port or at least one up link port. In case of having a host port also multiple up link port can exist. A master switch shall be connected by one host port with the host ecu. A slave switch

VARIANT-POST-BUILD

4

<span id="page-251-1"></span>**[ECUC\_EthSwt\_00041] Definition of EcucReferenceDef EthSwtPortTrcvRef** d

**Description** Reference to the Ethernet transceiver driver this EthSwtPort is connected with.

**Post-build time** –

the reference to the corresponding EthTrcv.

252 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-251-0"></span>is TRUE) AND (EthSwtPortRole is NOT ETHSWT\_UP\_LINK\_PORT))

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: If EthSwtPortPhysicalLayerType is defined, then EthSwtPortTrcvRef holds

dependency: EthSwtPortTimeStampSupport can only be set to TRUE, \* if (EthSwt ClockSynchronizationSupport is FALSE) OR \* if ((EthSwtClockSynchronizationSupport

**Type** EcucBooleanParamDef

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthSwtPortTrcvRef **Parent Container** [EthSwtPort](#page-245-1)

**Type** Symbolic name reference to EthTrcvConfig

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

EthTrcvConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

ETHSWT\_HOST\_PORT: EcucEnumerationLiteralDef ETHSWT\_UP\_LINK\_PORT: EcucEnumerationLiteralDef

EthSwtFramePreemptionEnable: EcucBooleanParamDef defaultValue = false

+parameter

+literal

+literal

+destination

EthSwtManagementPortRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

EthSwtVlanMembershipPortRef: EcucReferenceDef

EthSwtMacForwardingTablePortRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 255

EthTrcvIdx: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

+parameter

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPortIdx: EcucIntegerParamDef

EthSwtPortIngress: EcucParamConfContainerDef

EthSwtPortRole: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtPortEgress: EcucParamConfContainerDef

EthSwtPortTimeStampSupport: EcucBooleanParamDef

> EthSwtPortInterPacketGap: EcucIntegerParamDef

**Figure 10.10: [EthSwtPort](#page-245-1) (1/2)**

253 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

min = 0 max = 10000 defaultValue = 12 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

min = 0 max = 255 withAuto = true symbolicNameValue = true EthSwtPortTrcvRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+parameter

+parameter

+subContainer

+subContainer

+parameter

+destination

+destination

+destination

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

EcucEnumerationLiteralDef ETHSWT\_PORT\_1000BASE\_T: EcucEnumerationLiteralDef

ETHSWT\_PORT\_10BASE\_T1S: EcucEnumerationLiteralDef

ETHSWT\_PORT\_100BASE\_T1: EcucEnumerationLiteralDef

ETHSWT\_PORT\_1000BASE\_T1: EcucEnumerationLiteralDef

ETHSWT\_PORT\_2500BASE\_T1: EcucEnumerationLiteralDef

ETHSWT\_PORT\_5000BASE\_T1: EcucEnumerationLiteralDef

ETHSWT\_PORT\_10000BASE\_T1: EcucEnumerationLiteralDef

ETHSWT\_PORT\_MAC\_LAYER\_TYPE\_XXGMII: EcucEnumerationLiteralDef

STANDARD: EcucEnumerationLiteralDef

REDUCED: EcucEnumerationLiteralDef

REVERSED: EcucEnumerationLiteralDef

SERIAL: EcucEnumerationLiteralDef

UNIVERSAL\_SERIAL: EcucEnumerationLiteralDef

ETH\_MAC\_LAYER\_SPEED\_10M: EcucEnumerationLiteralDef ETH\_MAC\_LAYER\_SPEED\_100M: EcucEnumerationLiteralDef ETH\_MAC\_LAYER\_SPEED\_1G: EcucEnumerationLiteralDef

ETH\_MAC\_LAYER\_SPEED\_10G: EcucEnumerationLiteralDef

ETH\_MAC\_LAYER\_SPEED\_5G: EcucEnumerationLiteralDef

ETH\_MAC\_LAYER\_SPEED\_2500M: EcucEnumerationLiteralDef

ETHSWT\_PORT\_MAC\_LAYER\_TYPE\_XGMII: EcucEnumerationLiteralDef

ETHSWT\_PORT\_MAC\_LAYER\_TYPE\_XMII: EcucEnumerationLiteralDef

EthSwtPortPhysicalLayerType: EcucEnumerationParamDef lowerMultiplicity = 0

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

EthSwtPortMacLayerType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtPortMacLayerSubType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtPortMacLayerSpeed: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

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

+literal

+literal

+literal

**Figure 10.11: [EthSwtPort](#page-245-1) (2/2)**

Please note that the functional behavior of the ingress and egress port of a switch is implemented in hardware in the switch devices (see [\[13\]](#page-13-14)). Thus, the configuration of

254 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

+literal

+literal

EthSwtPort and described in the following has to be written to the switch device or is

<span id="page-254-2"></span>**[ECUC\_EthSwt\_00007] Definition of EcucParamConfContainerDef EthSwtPort**

**Description** Configuration of one Ethernet Switch Port Egress behavior.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[EthSwtPortDefaultTrafficClass](#page-255-0) 1 [\[ECUC\\_EthSwt\\_00247\]](#page-255-2) [EthSwtPortEgressLastSchedulerRef](#page-255-1) 1 [\[ECUC\\_EthSwt\\_00008\]](#page-255-3)

[EthSwtPortEgressScheduler](#page-261-1) 1..\* Represents a Scheduler in the egress port. [EthSwtPortFifo](#page-264-0) 1..\* Represents a Fifo in the egress port.

[EthSwtPortQueue](#page-266-1) 1..65535 Represents a Queue at the egress port.

[EthSwtPortShaper](#page-275-1) 0..\* Represents a Shaper in the egress port.

<span id="page-254-1"></span>**Tags:** atp.Status=obsolete

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

255 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Tags:** atp.Status=obsolete

1..65535 Defines a priority based traffic class assignment. All Ethernet

frames with a specific priority (EthSwtPortPriorityToTrafficClass AssignmentPriority) arriving at the egress side within the forwarding process, shall be assigned to the corresponding traffic class (EthSwtPortPriorityToTrafficClassAssignmentTrafficClass).

related to the switch configuration.

**Container Name** EthSwtPortEgress **Parent Container** [EthSwtPort](#page-245-1)

<span id="page-254-0"></span>**10.1.23 EthSwtPortEgress**

**Egress** d

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[Assignment](#page-259-1)

c

[EthSwtPortPriorityToTrafficClass](#page-259-1)

<span id="page-255-2"></span>**[ECUC\_EthSwt\_00247] Definition of EcucIntegerParamDef EthSwtPortDefault**

**Description** Represents the default traffic class assignment. All Ethernet frames, where the priority

<span id="page-255-3"></span>**[ECUC\_EthSwt\_00008] Definition of EcucReferenceDef EthSwtPortEgressLast**

256 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Description** Reference to the port scheduler which is the last in the egress port structure.

**Tags:** atp.Status=draft

<span id="page-255-0"></span>associated with this Ethernet frame is not available in a EthSwtPortTrafficClass Assignment of this egress port, are assigned to the default traffic class.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-255-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**TrafficClass**

d

c

c

*Status:* DRAFT

**Parameter Name** EthSwtPortDefaultTrafficClass

**Parent Container** [EthSwtPortEgress](#page-254-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** 1 **Post-Build Variant Value** true

**Value Configuration Class**

**SchedulerRef** d

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [EthSwtPortEgress](#page-254-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** EthSwtPortEgressLastSchedulerRef

**Type** Reference to [EthSwtPortEgressScheduler](#page-261-1)

EthSwtPortEgressSchedulerPredecessor: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPortEgressPredecessorRef: EcucChoiceReferenceDef

+reference

EthSwtPortQueueTrafficClassAssignment: EcucIntegerParamDef

min = 0 max = 65535

+parameter

+destination

min = 0 max = 4294967295

min = 0 max = 65535

+reference

+parameter

+parameter

EthSwtStreamIdentificationEntry: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtPortPriorityToTrafficClassAssignmentPriority: EcucIntegerParamDef

EthSwtPortPriorityToTrafficClassAssignmentTrafficClass: EcucIntegerParamDef

EthSwtPortEgress: EcucParamConfContainerDef EthSwtPortEgressLastSchedulerRef: EcucReferenceDef

EthSwtPortEgressScheduler: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+reference

+subContainer

+subContainer

lowerMultiplicity = 1 upperMultiplicity = 65535

+subContainer

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 65535 defaultValue = 1

EthSwtPortEgressQueueTransmissionSelection: EcucParamConfContainerDef

> EthSwtPortDefaultTrafficClass: EcucIntegerParamDef

EthSwtPortPriorityToTrafficClassAssignment: EcucParamConfContainerDef

EthSwtPortEgressStreamIdentificationEgressPortRef: EcucReferenceDef

**Figure 10.12: [EthSwtPortEgress](#page-254-1) (1/3)**

257 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+subContainer

+parameter

lowerMultiplicity = 1 upperMultiplicity = 65535

EthSwtPortQueue: EcucParamConfContainerDef

+destination

+subContainer

EthSwtPortQueueMinimumLength: EcucIntegerParamDef

max = 18446744073709551615 lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtPortEgressQueueCreditBasedShaperLowerBoundary: EcucIntegerParamDef

> ETHSWT\_TRANSMISSION\_SELECTION\_ALGORITHM\_UNSHAPED: EcucEnumerationLiteralDef ETHSWT\_TRANSMISSION\_SELECTION\_ALGORITHM\_CBS: EcucEnumerationLiteralDef

ETHSWT\_TRANSMISSION\_SELECTION\_ALGORITHM\_ETS: EcucEnumerationLiteralDef ETHSWT\_TRANSMISSION\_SELECTION\_ALGORITHM\_ATS: EcucEnumerationLiteralDef

EthSwtPortEgressQueueCreditBasedShaperUpperBoundary: EcucIntegerParamDef

EthSwtPortEgressQueueCreditBasedShaperIdleSlope: EcucIntegerParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 100 defaultValue = 30 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 255 defaultValue = 1 lowerMultiplicity = 0 upperMultiplicity = 1

+literal

+literal

+literal

**Figure 10.13: [EthSwtPortEgress](#page-254-1) (2/3)**

258 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

+literal

+parameter

+parameter

+parameter

+parameter

+parameter

EthSwtETSConfigAvailableBandwidthInPercent: EcucIntegerParamDef

EthSwtETSConfigAvailableBandwidthInWeightValue: EcucIntegerParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

+literal

min = 0

EthSwtPortEgress: EcucParamConfContainerDef

EthSwtPortQueue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+subContainer

EthSwtPortEgressQueueTransmissionSelection: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

EthSwtPortQueueTrafficClassAssignment: EcucIntegerParamDef

EthSwtTrafficClassToPreemptionStatusAssignment: EcucEnumerationParamDef defaultValue = ETHSWT\_TRAFFIC\_CLASS\_EXPRESS

> ETHSWT\_TRAFFIC\_CLASS\_EXPRESS: EcucEnumerationLiteralDef

> > ETHSWT\_TRAFFIC\_CLASS\_PREEMPTABLE: EcucEnumerationLiteralDef

+literal

+parameter

EthSwtPortEgressQueueIdx: EcucIntegerParamDef

min = 0 max = 65535

EthSwtPortEgressQueueTransmissionSelectionCBSConfig: EcucParamConfContainerDef

+parameter

+parameter

+parameter

EthSwtPortEgressQueueTransmissionSelectionAlgorithm: EcucEnumerationParamDef defaultValue = ETHSWT\_TRANSMISSION\_SELECTION\_ALGORITHM\_UNSHAPED

EthSwtPortEgressQueueTransmissionSelectionETSConfig: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

min = 0 max = 7

ETHSWT\_SCHEDULER\_STRICT\_PRIORITY: EcucEnumerationLiteralDef

+literal

EthSwtETSConfigAvailableBandwidthInWeightValue: EcucIntegerParamDef

ETHSWT\_SCHEDULER\_ENHANCED\_TRAFFIC\_SHAPER: EcucEnumerationLiteralDef

> EthSwtPortSchedulerPredecessorOrder: EcucIntegerParamDef

> > min = 1 max = 255 defaultValue = 1 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

EthSwtPortEgressQueueTransmissionSelectionETSConfig: EcucParamConfContainerDef

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtETSConfigAvailableBandwidthInPercent: EcucIntegerParamDef

+parameter

**Figure 10.14: [EthSwtPortEgress](#page-254-1) (3/3)**

259 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

EcucParamConfContainerDef EthSwtPortSchedulerAlgorithm: EcucEnumerationParamDef

+parameter

EthSwtPortEgressScheduler: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

EthSwtPortEgressSchedulerPredecessor: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

EthSwtPortEgress:

EthSwtPortQueue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+subContainer

+subContainer

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

EthSwtPortEgressQueueTransmissionSelection: EcucParamConfContainerDef

> EthSwtPortEgressQueueTransmissionSelectionCBSConfig: EcucParamConfContainerDef

min = 0 max = 100 defaultValue = 30 lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtPortEgressQueueTransmissionSelectionAlgorithm: EcucEnumerationParamDef defaultValue = ETHSWT\_TRANSMISSION\_SELECTION\_ALGORITHM\_UNSHAPED

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

AUTOSAR CP R24-11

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

+subContainer

+subContainer

<span id="page-259-0"></span>**10.1.24 EthSwtPortPriorityToTrafficClassAssignment**

**Container Name** EthSwtPortPriorityToTrafficClassAssignment

**Tags:** atp.Status=draft

**PriorityToTrafficClassAssignment**

**Parent Container** [EthSwtPortEgress](#page-254-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

*Status:* DRAFT

d

EthSwtPortFifo: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Figure 10.15: EthSwtPortEgressShaperFifo**

<span id="page-259-2"></span>**[ECUC\_EthSwt\_00248] Definition of EcucParamConfContainerDef EthSwtPort**

**Description** Defines a priority based traffic class assignment. All Ethernet frames with a specific

**Link time** –

**Post-build time** –

260 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

SwtPortPriorityToTrafficClassAssignmentTrafficClass).

**Pre-compile time** X All Variants

+destination

+parameter

+parameter

+parameter

<span id="page-259-1"></span>priority (EthSwtPortPriorityToTrafficClassAssignmentPriority) arriving at the egress side within the forwarding process, shall be assigned to the corresponding traffic class (Eth

+reference

+parameter

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**TrafficClassAssignmentPriority**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**TrafficClassAssignmentTrafficClass**

**Multiplicity** 1

**Type** EcucIntegerParamDef

**Value Configuration Class**

*Status:* DRAFT

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

c

d

c

d

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** EthSwtPortPriorityToTrafficClassAssignmentPriority **Parent Container** [EthSwtPortPriorityToTrafficClassAssignment](#page-259-1)

**Tags:** atp.Status=draft

**Parameter Name** EthSwtPortPriorityToTrafficClassAssignmentTrafficClass

UsedTrafficClassUpperValue. **Tags:** atp.Status=draft

**Parent Container** [EthSwtPortPriorityToTrafficClassAssignment](#page-259-1)

Value.

[EthSwtPortPriorityToTrafficClassAssignmentPriority](#page-260-0) 1 [\[ECUC\\_EthSwt\\_00249\]](#page-260-2) [EthSwtPortPriorityToTrafficClassAssignmentTrafficClass](#page-260-1) 1 [\[ECUC\\_EthSwt\\_00250\]](#page-260-3)

<span id="page-260-2"></span>**[ECUC\_EthSwt\_00249] Definition of EcucIntegerParamDef EthSwtPortPriorityTo**

**Description** Defines the priority derived from the Ethernet frame, which is used to determine the

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-260-3"></span>**[ECUC\_EthSwt\_00250] Definition of EcucIntegerParamDef EthSwtPortPriorityTo**

**Description** Defines the traffic class value where an Ethernet frame, with the corresponding priority,

<span id="page-260-1"></span>5

261 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

is assigned to. The upper value range is restricted to the configured value of EthSwt

<span id="page-260-0"></span>corresponding traffic class, where this Ethernet frame shall be assigned to. The upper value range is restricted to the configured value of EthSwtUsedInternalPriorityUpper

4

**[ECUC\_EthSwt\_00017] Definition of EcucParamConfContainerDef EthSwtPort**

<span id="page-261-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

1..\* Defines an ordered list of predecessors for this scheduler.

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Range** 0 .. 65535

**Scope / Dependency** scope: local

<span id="page-261-0"></span>**10.1.25 EthSwtPortEgressScheduler**

**Parent Container** [EthSwtPortEgress](#page-254-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[Predecessor](#page-262-1)

c

[EthSwtPortEgressScheduler](#page-262-1)

**SchedulerAlgorithm** d

**Multiplicity** 1

**Container Name** EthSwtPortEgressScheduler

**Description** Represents a Scheduler in the egress port.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** EthSwtPortSchedulerAlgorithm **Parent Container** [EthSwtPortEgressScheduler](#page-261-1) **Description** Defines the scheduler algorithm.

[EthSwtPortSchedulerAlgorithm](#page-261-2) 1 [\[ECUC\\_EthSwt\\_00018\]](#page-261-3)

<span id="page-261-3"></span>**[ECUC\_EthSwt\_00018] Definition of EcucEnumerationParamDef EthSwtPort**

<span id="page-261-2"></span>5

262 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**EgressScheduler** d

c

Represents a scheduler used for enhanced traffic

<span id="page-262-3"></span>shaping (e.g. weighted round robin).

Represents a strict priority scheduler.

<span id="page-262-2"></span>4

**[ECUC\_EthSwt\_00019] Definition of EcucParamConfContainerDef EthSwtPort**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-262-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

ETHSWT\_SCHEDULER\_ ENHANCED\_TRAFFIC\_SHAPER

ETHSWT\_SCHEDULER\_ STRICT\_PRIORITY

**Type** EcucEnumerationParamDef

<span id="page-262-0"></span>**10.1.26 EthSwtPortEgressSchedulerPredecessor**

**Container Name** EthSwtPortEgressSchedulerPredecessor

**Description** Defines an ordered list of predecessors for this scheduler.

**Parameter Name Multiplicity ECUC ID**

[EthSwtPortSchedulerPredecessorOrder](#page-263-2) 1 [\[ECUC\\_EthSwt\\_00020\]](#page-263-3) [EthSwtPortEgressPredecessorRef](#page-263-1) 1 [\[ECUC\\_EthSwt\\_00010\]](#page-263-4)

263 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Parent Container** [EthSwtPortEgressScheduler](#page-261-1)

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**EgressSchedulerPredecessor** d

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Value Configuration Class**

**Range**

c

<span id="page-263-3"></span>**[ECUC\_EthSwt\_00020] Definition of EcucIntegerParamDef EthSwtPortScheduler**

<span id="page-263-2"></span>This value has to be understood as a relative value, i.e. the value shows only the relative ordering of the elements. The highest value has the highest priority and gaps are allowed (not dense based). The values need to be unique within one EthSwtPort

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-263-4"></span>**[ECUC\_EthSwt\_00010] Definition of EcucChoiceReferenceDef EthSwtPort**

**Type** Choice reference to [ [EthSwtPortEgressScheduler,](#page-261-1) [EthSwtPortFifo,](#page-264-0) [EthSwtPortQueue,](#page-266-1)

**[ECUC\_EthSwt\_00011] Definition of EcucParamConfContainerDef EthSwtPort**

264 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-263-1"></span>[EthSwtPortShaper](#page-275-1) ]

**Parameter Name** EthSwtPortSchedulerPredecessorOrder **Parent Container** [EthSwtPortEgressSchedulerPredecessor](#page-262-1) **Description** Defines the order of the scheduler predecessors.

Scheduler.

**PredecessorOrder** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**EgressPredecessorRef** d

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-263-0"></span>**10.1.27 EthSwtPortFifo**

*Status:* OBSOLETE

**Scope / Dependency** scope: ECU

**Parameter Name** EthSwtPortEgressPredecessorRef **Parent Container** [EthSwtPortEgressSchedulerPredecessor](#page-262-1) **Description** Choice reference to the scheduler predecessor.

**Value Configuration Class**

c

c

**Fifo**

d

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Container Name** EthSwtPortFifo **Parent Container** [EthSwtPortEgress](#page-254-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* OBSOLETE

**Parameter Name** EthSwtPortEgressFifoIdx

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parent Container** [EthSwtPortFifo](#page-264-0)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

c

d

c

**FifoIdx**

**Description** Represents a Fifo in the egress port.

<span id="page-264-0"></span>**Tags:** atp.Status=obsolete

**Parameter Name Multiplicity ECUC ID**

[EthSwtPortEgressFifoIdx](#page-264-1) 1 [\[ECUC\\_EthSwt\\_00132\]](#page-264-2) [EthSwtPortFifoMinimumLength](#page-265-0) 0..1 [\[ECUC\\_EthSwt\\_00098\]](#page-265-1) [EthSwtPortFifoTrafficClassAssignment](#page-265-2) 0..8 [\[ECUC\\_EthSwt\\_00012\]](#page-265-3)

<span id="page-264-2"></span>**[ECUC\_EthSwt\_00132] Definition of EcucIntegerParamDef EthSwtPortEgress**

**Description** Specifies the instance ID of the fifo of the configured Ethernet switch egress port

**Link time** –

**Post-build time** –

265 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Pre-compile time** X All Variants

<span id="page-264-1"></span>**Tags:** atp.Status=obsolete

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-265-1"></span>**[ECUC\_EthSwt\_00098] Definition of EcucIntegerParamDef EthSwtPortFifoMini-**

**Description** FIFO minimum length in Byte. This assignment is used to configure a guaranteed size

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

266 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-265-3"></span>**[ECUC\_EthSwt\_00012] Definition of EcucIntegerParamDef EthSwtPortFifoTraffic**

<span id="page-265-0"></span>of a configured FIFO. **Tags:** atp.Status=obsolete

**mumLength**

d

c

d

c

*Status:* OBSOLETE

**Parameter Name** EthSwtPortFifoMinimumLength

**Parent Container** [EthSwtPortFifo](#page-264-0)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtPortFifo](#page-264-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..8

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Parameter Name** EthSwtPortFifoTrafficClassAssignment

**Description** Defines which traffic classes are assigned to this Fifo.

<span id="page-265-2"></span>**Tags:** atp.Status=obsolete

**Multiplicity Configuration Class**

**Value Configuration Class**

**ClassAssignment** *Status:* OBSOLETE

<span id="page-266-4"></span>**[ECUC\_EthSwt\_00182] Definition of EcucParamConfContainerDef EthSwtPort**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

1 Represents the transmission selection of an egress port queue.

**Tags:** atp.Status=draft

<span id="page-266-3"></span>**[ECUC\_EthSwt\_00183] Definition of EcucIntegerParamDef EthSwtPortEgress**

**Description** Specifies the instance ID of the queue of the configured Ethernet switch egress port.

5

267 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-266-2"></span>**Tags:** atp.Status=draft

<span id="page-266-0"></span>**10.1.28 EthSwtPortQueue**

**Container Name** EthSwtPortQueue **Parent Container** [EthSwtPortEgress](#page-254-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

d

**QueueIdx**

*Status:* DRAFT

[EthSwtPortEgressQueue](#page-269-1) [TransmissionSelection](#page-269-1)

**Description** Represents a Queue at the egress port.

<span id="page-266-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** EthSwtPortEgressQueueIdx

**Parent Container** [EthSwtPortQueue](#page-266-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Range** 0 .. 7 **Default value** –

[EthSwtPortEgressQueueIdx](#page-266-2) 1 [\[ECUC\\_EthSwt\\_00183\]](#page-266-3) [EthSwtPortQueueMinimumLength](#page-267-0) 0..1 [\[ECUC\\_EthSwt\\_00184\]](#page-267-1) [EthSwtPortQueueTrafficClassAssignment](#page-268-3) 1 [\[ECUC\\_EthSwt\\_00185\]](#page-268-4) [EthSwtTrafficClassToPreemptionStatusAssignment](#page-268-0) 1 [\[ECUC\\_EthSwt\\_00255\]](#page-268-5)

**Queue**

d

*Status:* DRAFT

4

<span id="page-267-1"></span>**[ECUC\_EthSwt\_00184] Definition of EcucIntegerParamDef EthSwtPortQueue**

**Description** Queue minimum length in Byte. This assignment is used to configure a guaranteed

<span id="page-267-0"></span>size of a configured Queue. **Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

268 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthSwtPortQueueMinimumLength

**Parent Container** [EthSwtPortQueue](#page-266-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**MinimumLength** *Status:* DRAFT

c

d

c

<span id="page-268-4"></span>**[ECUC\_EthSwt\_00185] Definition of EcucIntegerParamDef EthSwtPortQueue**

**Description** Defines the traffic class where this egress port queue is assigned to. All Ethernet

**Tags:** atp.Status=draft

the assigned traffic class of this egress port queue.

<span id="page-268-5"></span>**[ECUC\_EthSwt\_00255] Definition of EcucEnumerationParamDef EthSwtTraffic**

**Description** Defines the preemption status for the traffic class which is derived from the priority via EthSwtPortPriorityToTrafficClassAssignment.

to the corresponding traffic class will never be preempted.

<span id="page-268-1"></span>5

269 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-268-3"></span>frames which arrive at the corresponding egress port are considered to be enqueued in this egress port queue, where the assigned traffic class of the Ethernet frame match to

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

If this parameter is set to ETHSWT\_TRAFFIC\_CLASS\_PREEMPTABLE, then the Ethernet frames assigned to the corresponding traffic class could be preempted within

If set to ETHSWT\_TRAFFIC\_CLASS\_EXPRESS, then the Ethernet frames assigned

<span id="page-268-0"></span>Traffic class will never be preempted.

Traffic class can/may be preempted.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**TrafficClassAssignment**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**ClassToPreemptionStatusAssignment**

**Parent Container** [EthSwtPortQueue](#page-266-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Parameter Name** EthSwtTrafficClassToPreemptionStatusAssignment

the transmission process.

**Tags:** atp.Status=draft

<span id="page-268-2"></span>EXPRESS

**Default value** [ETHSWT\\_TRAFFIC\\_CLASS\\_EXPRESS](#page-268-2)

PREEMPTABLE

ETHSWT\_TRAFFIC\_CLASS\_

ETHSWT\_TRAFFIC\_CLASS\_

**Parameter Name** EthSwtPortQueueTrafficClassAssignment

**Parent Container** [EthSwtPortQueue](#page-266-1)

**Type** EcucIntegerParamDef

*Status:* DRAFT

d

c

d

**Range**

4

shall be set to ETHSWT\_TRAFFIC\_CLASS\_EXPRESS.

<span id="page-269-2"></span>**[ECUC\_EthSwt\_00186] Definition of EcucParamConfContainerDef EthSwtPort**

**Value Configuration Class**

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[EthSwtPortEgressQueue](#page-271-0) [TransmissionSelectionCBSConfig](#page-271-0)

[EthSwtPortEgressQueue](#page-273-1) [TransmissionSelectionETSConfig](#page-273-1)

c

c

d

**Scope / Dependency** scope: local

**EgressQueueTransmissionSelection**

**Parent Container** [EthSwtPortQueue](#page-266-1)

<span id="page-269-0"></span>**10.1.29 EthSwtPortEgressQueueTransmissionSelection**

**Container Name** EthSwtPortEgressQueueTransmissionSelection

**Description** Represents the transmission selection of an egress port queue. **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[EthSwtPortEgressQueueTransmissionSelectionAlgorithm](#page-270-1) 1 [\[ECUC\\_EthSwt\\_00191\]](#page-270-6)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: If EthSwtFramePreemptionEnable is set to false, then this parameter

0..1 Represents the configuration of a credit based shaper

0..1 Represents the configuration of an enhanced transmission

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

robin).

270 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-269-1"></span>transmission selection algorithm of an egress port queue. This configuration is used if the EthSwtPortEgressQueue TransmissionSelectionAlgorithm is set to ETHSWT\_ TRANSMISSION\_SELECTION\_ALGORITHM\_CBS.

selection algorithm of an egress port queue. This configuration is used if the EthSwtPortEgressQueueTransmissionSelection Algorithm is set to ETHSWT\_SCHEDULER\_ENHANCED\_ TRAFFIC\_SHAPER. The subordinated configuration parameters allow to configure the ETS in different variants to support commonly used scheduler algorithms (e.g. weighted round

<span id="page-270-4"></span><span id="page-270-1"></span>Ethernet frames are selected from the egress queue for transmission according the asynchronous traffic shaping algorithm.

<span id="page-270-3"></span>Ethernet frames are selected from the egress queue for transmission according the credit

<span id="page-270-5"></span>Ethernet frames are selected from the egress queue for transmission according the enhanced

Ethernet frames are selected from the egress queue for transmission in an unshaped manner. Please note: IEEE802.1Q uses the term "strict priority". Term "UNSHAPED" is used to avoid confusion with strict priority in context of EthSwt

**Tags:** atp.Status=draft

based shaping algorithm. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

PortEgressScheduler. **Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

transmission selection algorithm.

<span id="page-270-6"></span>**[ECUC\_EthSwt\_00191] Definition of EcucEnumerationParamDef EthSwtPort**

**EgressQueueTransmissionSelectionAlgorithm**

**Type** EcucEnumerationParamDef

**Parameter Name** EthSwtPortEgressQueueTransmissionSelectionAlgorithm

**Tags:** atp.Status=draft

ETHSWT\_TRANSMISSION\_ SELECTION\_ALGORITHM\_ATS

ETHSWT\_TRANSMISSION\_ SELECTION\_ALGORITHM\_CBS

ETHSWT\_TRANSMISSION\_ SELECTION\_ALGORITHM\_ETS

ETHSWT\_TRANSMISSION\_ SELECTION\_ALGORITHM\_

**Default value** [ETHSWT\\_TRANSMISSION\\_SELECTION\\_ALGORITHM\\_UNSHAPED](#page-270-2)

<span id="page-270-0"></span>**10.1.30 EthSwtPortEgressQueueTransmissionSelectionCBSConfig**

**[ECUC\_EthSwt\_00187] Definition of EcucParamConfContainerDef EthSwtPort**

271 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-270-2"></span>UNSHAPED

**Description** Represents the transmission selection algorithm of an egress port queue.

**Parent Container** [EthSwtPortEgressQueueTransmissionSelection](#page-269-1)

*Status:* DRAFT

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**EgressQueueTransmissionSelectionCBSConfig**

**Value Configuration Class**

*Status:* DRAFT

c

d

d

**Range**

**Container Name** EthSwtPortEgressQueueTransmissionSelectionCBSConfig

<span id="page-271-0"></span>of an egress port queue.

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** EthSwtPortEgressQueueCreditBasedShaperIdleSlope **Parent Container** [EthSwtPortEgressQueueTransmissionSelectionCBSConfig](#page-271-0)

**Description** Defines the increase of credit in bits per second for the AVB shaper.

**Tags:** atp.Status=draft

Ms" and "ieee8021FqtssAdminIdleSlopeLs".

PortPhysicalLayerType, the CBS becomes ineffective.

5

272 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[EthSwtPortEgressQueueCreditBasedShaperIdleSlope](#page-271-1) 1 [\[ECUC\\_EthSwt\\_00188\]](#page-271-2)

<span id="page-271-2"></span>**[ECUC\_EthSwt\_00188] Definition of EcucIntegerParamDef EthSwtPortEgress**

**Description** Represents the configuration of a credit based shaper transmission selection algorithm

This configuration is used if the EthSwtPortEgressQueueTransmissionSelection Algorithm is set to ETHSWT\_TRANSMISSION\_SELECTION\_ALGORITHM\_CBS.

0..1 [\[ECUC\\_EthSwt\\_00190\]](#page-272-1)

0..1 [\[ECUC\\_EthSwt\\_00189\]](#page-272-3)

<span id="page-271-1"></span>Note: this parameter maps to IEEE802.1Q parameter "ieee8021FqtssAdminIdleSlope

Note: If the value exceeds the available bandwidth according the configured EthSwt

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** [EthSwtPortEgressQueueTransmissionSelection](#page-269-1)

**Post-Build Variant Multiplicity** true

[EthSwtPortEgressQueueCreditBasedShaperLower](#page-272-0)

[EthSwtPortEgressQueueCreditBasedShaperUpper](#page-272-2)

**QueueCreditBasedShaperIdleSlope**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

[Boundary](#page-272-0)

[Boundary](#page-272-2)

c

d

<span id="page-272-0"></span>4

<span id="page-272-1"></span>**[ECUC\_EthSwt\_00190] Definition of EcucIntegerParamDef EthSwtPortEgress**

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

<span id="page-272-3"></span>**[ECUC\_EthSwt\_00189] Definition of EcucIntegerParamDef EthSwtPortEgress**

<span id="page-272-2"></span>5

273 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Parameter Name** EthSwtPortEgressQueueCreditBasedShaperUpperBoundary **Parent Container** [EthSwtPortEgressQueueTransmissionSelectionCBSConfig](#page-271-0) **Description** Defines the upper credit boundary for the Credit Based Shaper. **Tags:** atp.Status=draft

**Parameter Name** EthSwtPortEgressQueueCreditBasedShaperLowerBoundary **Parent Container** [EthSwtPortEgressQueueTransmissionSelectionCBSConfig](#page-271-0) **Description** Defines the lower credit boundary for the Credit Based Shaper. **Tags:** atp.Status=draft

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false

**QueueCreditBasedShaperUpperBoundary**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**QueueCreditBasedShaperLowerBoundary**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

c

d

c

d

*Status:* DRAFT

4

**Link time** –

**Post-build time** –

<span id="page-273-0"></span>**10.1.31 EthSwtPortEgressQueueTransmissionSelectionETSConfig**

**Container Name** EthSwtPortEgressQueueTransmissionSelectionETSConfig

weighted round robin). **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Parent Container** [EthSwtPortEgressQueueTransmissionSelection](#page-269-1)

<span id="page-273-2"></span>**[ECUC\_EthSwt\_00251] Definition of EcucParamConfContainerDef EthSwtPort**

**Description** Represents the configuration of an enhanced transmission selection algorithm of an

**Link time** –

**Post-build time** –

[EthSwtETSConfigAvailableBandwidthInPercent](#page-274-1) 0..1 [\[ECUC\\_EthSwt\\_00252\]](#page-274-2) [EthSwtETSConfigAvailableBandwidthInWeightValue](#page-274-0) 0..1 [\[ECUC\\_EthSwt\\_00253\]](#page-274-3)

274 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Pre-compile time** X All Variants

<span id="page-273-1"></span>egress port queue. This configuration is used if the EthSwtPortEgressQueue TransmissionSelectionAlgorithm is set to ETHSWT\_SCHEDULER\_ENHANCED\_ TRAFFIC\_SHAPER. The subordinated configuration parameters allow to configure the ETS in different variants to support commonly used scheduler algorithms (e.g.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**EgressQueueTransmissionSelectionETSConfig**

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

d

<span id="page-274-2"></span>**[ECUC\_EthSwt\_00252] Definition of EcucIntegerParamDef EthSwtETSConfig**

**Description** Represents the configuration of an enhanced transmission selection algorithm for one

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Ethernet frames calculated in bits.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Parameter Name** EthSwtETSConfigAvailableBandwidthInWeightValue **Parent Container** [EthSwtPortEgressQueueTransmissionSelectionETSConfig](#page-273-1)

**Tags:** atp.Status=draft

frames.

<span id="page-274-3"></span>**[ECUC\_EthSwt\_00253] Definition of EcucIntegerParamDef EthSwtETSConfig**

**Description** Represents the configuration of an enhanced transmission selection algorithm of an

5

275 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-274-0"></span>egress port queue, where the available bandwidth is configured as weight value. The weight value represents the number of emission opportunities to transmit Ethernet

<span id="page-274-1"></span>egress port queue, where the available bandwidth is configured in percent. The percent value represents the available bandwidth for emission opportunities to transmit

**AvailableBandwidthInPercent**

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 100 **Default value** 30 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**AvailableBandwidthInWeightValue**

**Multiplicity** 0..1

**Range** 1 .. 255 **Default value** 1 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Type** EcucIntegerParamDef

**Type** EcucIntegerParamDef

**Parameter Name** EthSwtETSConfigAvailableBandwidthInPercent

**Parent Container** [EthSwtPortEgressQueueTransmissionSelectionETSConfig](#page-273-1)

The resolution is 1%. **Tags:** atp.Status=draft

*Status:* DRAFT

d

c

d

4

**[ECUC\_EthSwt\_00021] Definition of EcucParamConfContainerDef EthSwtPort**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

<span id="page-275-0"></span>**10.1.32 EthSwtPortShaper**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Container Name** EthSwtPortShaper **Parent Container** [EthSwtPortEgress](#page-254-1)

**Description** Represents a Shaper in the egress port.

<span id="page-275-1"></span>**Tags:** atp.Status=obsolete

**Parameter Name Multiplicity ECUC ID**

[EthSwtPortShaperIdleSlope](#page-276-1) 0..1 [\[ECUC\\_EthSwt\\_00042\]](#page-276-2) [EthSwtPortEgressPredecessorFifoRef](#page-276-3) 1 [\[ECUC\\_EthSwt\\_00009\]](#page-276-4)

276 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

*Status:* OBSOLETE

**Value Configuration Class**

c

**Shaper**

d

c

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-276-2"></span>**[ECUC\_EthSwt\_00042] Definition of EcucIntegerParamDef EthSwtPortShaper**

<span id="page-276-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-276-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-276-5"></span>**[ECUC\_EthSwt\_00014] Definition of EcucParamConfContainerDef EthSwtPort**

277 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-276-4"></span>**[ECUC\_EthSwt\_00009] Definition of EcucReferenceDef EthSwtPortEgressPrede-**

**Description** Defines the increase of credit in bits per second for the AVB shaper. **Tags:** atp.Status=obsolete

**IdleSlope**

d

c

d

c

**Ingress** d

*Status:* OBSOLETE

**Parameter Name** EthSwtPortShaperIdleSlope

**Parent Container** [EthSwtPortShaper](#page-275-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthSwtPortEgressPredecessorFifoRef

**Description** Reference to the fifo which is the predecessor for this shaper. **Tags:** atp.Status=obsolete

**Parent Container** [EthSwtPortShaper](#page-275-1)

**Type** Reference to [EthSwtPortFifo](#page-264-0)

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-276-0"></span>**10.1.33 EthSwtPortIngress**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**cessorFifoRef**

*Status:* OBSOLETE

**Container Name** EthSwtPortIngress **Parent Container** [EthSwtPort](#page-245-1)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[Table](#page-282-1)

c

**DefaultPriority** d

[EthSwtPortIngressVlanTranslation](#page-282-1)

**Description** Configuration of one Ethernet Switch Port ingress behavior.

**Parameter Name Multiplicity ECUC ID**

[EthSwtPortPolicer](#page-284-1) 0..32760 Definition of Rate Policing parameters.

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** EthSwtPortIngressDefaultPriority

**Parent Container** [EthSwtPortIngress](#page-277-1) **Description** Default priority for ingress.

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 .. 7 **Default value** 0 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

[EthSwtPortIngressDefaultPriority](#page-277-0) 0..1 [\[ECUC\\_EthSwt\\_00096\]](#page-277-2) [EthSwtPortIngressDefaultVlan](#page-278-0) 0..1 [\[ECUC\\_EthSwt\\_00095\]](#page-278-2) [EthSwtPortIngressDropUntagged](#page-278-1) 1 [\[ECUC\\_EthSwt\\_00097\]](#page-278-3)

[EthSwtPortIngressScheduler](#page-281-2) 0..\* Represents a Scheduler configuration at an ingress port.

[EthSwtPortPriorityRegeneration](#page-288-1) 8 Defines a priority regeneration where the EthSwtPortPriority

<span id="page-277-2"></span>**[ECUC\_EthSwt\_00096] Definition of EcucIntegerParamDef EthSwtPortIngress**

<span id="page-277-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=obsolete

always be available.

<span id="page-277-0"></span>priority regeneration.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

278 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

RegenerationRegeneratedPriority.

1 This container defines 0..\* entries of the form (IngressVlanID,

TranslatedVlanID upon ingress Vlan translation.

TranslatedVlanID) that define the ingress Vlan translation. The IngressVlanID is the VlanID read from the incoming frame upon reception (ingress), which is replaced by the corresponding

RegenerationIngressPCP is replaced by EthSwtPortPriority

The EthSwtPortPriorityRegeneration is mandatory and shall

An EthSwtPortPriorityRegeneration shall have 8 mappings, one for each priority. Rational: an Ethernet switch always performs a

4

<span id="page-278-2"></span>**[ECUC\_EthSwt\_00095] Definition of EcucIntegerParamDef EthSwtPortIngress**

**Value Configuration Class**

c

c

**DefaultVlan** d

**Scope / Dependency** scope: local

**Parameter Name** EthSwtPortIngressDefaultVlan

**Parent Container** [EthSwtPortIngress](#page-277-1) **Description** Default VLAN for ingress.

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**DropUntagged** d

**Range** 0 .. 4094 **Default value** 1 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthSwtPortIngressDropUntagged

**Description** Defines the ingress behavior for untagged frames.

**Parent Container** [EthSwtPortIngress](#page-277-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** true

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

is configured EthSwtPortIngressDropUntagged shall be set to FALSE.

<span id="page-278-3"></span>**[ECUC\_EthSwt\_00097] Definition of EcucBooleanParamDef EthSwtPortIngress**

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-278-1"></span>5

279 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

dependency: If EthSwtPortIngressDefaultVlan is configured (multiplicity set to 1) then EthSwtPortIngressDefaultPriority shall be configured. If EthSwtPortIngressDefaultVlan

<span id="page-278-0"></span>dependency: If EthSwtPortIngressDefaultPriority is configured (multiplicity set to 1) then EthSwtPortIngressDefaultVlan shall be configured. If EthSwtPortIngressDefault Vlan is configured EthSwtPortIngressDropUntagged shall be set to FALSE.

4

280 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Scope / Dependency** scope: local

c

configured.

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

dependency: If EthSwtPortIngressDropUntagged is set to TRUE then EthSwtPort IngressDefaultVlan and EthSwtPortIngressDefaultPriority parameters shall not be

EthSwtPortIngressScheduler: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtStreamIdentificationEntry: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 7

+parameter

+parameter

+reference

+subContainer

min = 0 max = 7

> min = 0 max = 4095 lowerMultiplicity = 0 upperMultiplicity = 1

> min = 0 max = 4095 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

EthSwtPortPriorityRegenerationIngressPCP: EcucIntegerParamDef

EthSwtPortPriorityRegenerationRegeneratedPriority: EcucIntegerParamDef

EthSwtIngressVlanId: EcucIntegerParamDef

EthSwtTranslatedVlanId: EcucIntegerParamDef

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPortIngress: EcucParamConfContainerDef

+subContainer

EthSwtPortPriorityRegeneration: EcucParamConfContainerDef lowerMultiplicity = 8 upperMultiplicity = 8

EthSwtPortIngressVlanTranslationTable: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

EthSwtPortIngressVlanTranslationTableEntry: EcucParamConfContainerDef

**Figure 10.16: [EthSwtPortIngress](#page-277-1) (1/2)**

281 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

EthSwtStreamIdentificationIngressPortRef: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

+destination

+parameter

EthSwtPortIngressDefaultVlan: EcucIntegerParamDef

EthSwtPortIngressDropUntagged: EcucBooleanParamDef defaultValue = false

EthSwtPortIngressDefaultPriority: EcucIntegerParamDef

min = 0 max = 4094 lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 1

+parameter

+parameter

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 0

EthSwtPortPriorityRegenerationIngressPCP: EcucIntegerParamDef

EthSwtPortPriorityRegenerationRegeneratedPriority: EcucIntegerParamDef

min = 0 max = 7

+parameter

+parameter

<span id="page-281-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

min = 0 max = 7

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPortIngress: EcucParamConfContainerDef

+subContainer

**IngressScheduler** *Status:* DRAFT

d

c

EthSwtPortPriorityRegeneration: EcucParamConfContainerDef

**Figure 10.17: [EthSwtPortIngress](#page-277-1) (2/2)**

**[ECUC\_EthSwt\_00139] Definition of EcucParamConfContainerDef EthSwtPort**

<span id="page-281-3"></span>**[ECUC\_EthSwt\_00256] Definition of EcucParamConfContainerDef EthSwtPort**

282 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

lowerMultiplicity = 8 upperMultiplicity = 8

+subContainer

<span id="page-281-0"></span>**10.1.34 EthSwtPortIngressScheduler**

**Container Name** EthSwtPortIngressScheduler

<span id="page-281-1"></span>**10.1.35 EthSwtPortIngressVlanTranslationTable**

**Description** Represents a Scheduler configuration at an ingress port. **Tags:** atp.Status=draft

**Parent Container** [EthSwtPortIngress](#page-277-1)

**Post-Build Variant Multiplicity** true

**IngressVlanTranslationTable** d

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**No Included Containers**

**Container Name** EthSwtPortIngressVlanTranslationTable

**Container Name Multiplicity Scope / Dependency**

<span id="page-282-0"></span>**10.1.36 EthSwtPortIngressVlanTranslationTableEntry**

**Container Name** EthSwtPortIngressVlanTranslationTableEntry **Parent Container** [EthSwtPortIngressVlanTranslationTable](#page-282-1)

Vlan translation.

**Parameter Name Multiplicity ECUC ID**

[EthSwtIngressVlanId](#page-283-0) 0..1 [\[ECUC\\_EthSwt\\_00258\]](#page-283-2) [EthSwtTranslatedVlanId](#page-283-1) 0..1 [\[ECUC\\_EthSwt\\_00259\]](#page-283-3)

283 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**IngressVlanTranslationTableEntry** d

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Description** This container defines 0..\* entries of the form (IngressVlanID, TranslatedVlanID) that

TranslatedVlanID upon ingress Vlan translation.

<span id="page-282-3"></span>**[ECUC\_EthSwt\_00257] Definition of EcucParamConfContainerDef EthSwtPort**

**Description** This container defines the mapping between the IngressVlanID (VlanID read from the

<span id="page-282-1"></span>define the ingress Vlan translation. The IngressVlanID is the VlanID read from the incoming frame upon reception (ingress), which is replaced by the corresponding

0..\* This container defines the mapping between the IngressVlanID

<span id="page-282-2"></span>received frame upon ingress) and the corresponding TranslatedVlanID upon ingress

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

(VlanID read from the received frame upon ingress) and the corresponding TranslatedVlanID upon ingress Vlan translation.

**Parent Container** [EthSwtPortIngress](#page-277-1)

**Configuration Parameters**

**No Included Parameters**

[EthSwtPortIngressVlanTranslation](#page-282-2)

**Included Containers**

[TableEntry](#page-282-2)

c

<span id="page-283-2"></span>**[ECUC\_EthSwt\_00258] Definition of EcucIntegerParamDef EthSwtIngressVlanId**

<span id="page-283-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-283-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

284 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-283-3"></span>**[ECUC\_EthSwt\_00259] Definition of EcucIntegerParamDef EthSwtTranslated**

d

c

c

**VlanId** d

**Parameter Name** EthSwtIngressVlanId

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 4095 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 4095 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** EthSwtTranslatedVlanId

**Type** EcucIntegerParamDef

**Parent Container** [EthSwtPortIngressVlanTranslationTableEntry](#page-282-2) **Description** Mapped VlanID after ingress Vlan translation.

**Parent Container** [EthSwtPortIngressVlanTranslationTableEntry](#page-282-2) **Description** Incoming VlanID from received frame.

**[ECUC\_EthSwt\_00074] Definition of EcucParamConfContainerDef EthSwtPort**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-284-0"></span>**10.1.37 EthSwtPortPolicer**

**Container Name** EthSwtPortPolicer **Parent Container** [EthSwtPortIngress](#page-277-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**licedByteCount**

*Status:* OBSOLETE

c

d

**Description** Definition of Rate Policing parameters.

**Parameter Name** EthSwtPortRatePolicedByteCount

**Parent Container** [EthSwtPortPolicer](#page-284-1)

**Type** EcucIntegerParamDef **Range** 1 .. 18446744073709551615

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

<span id="page-284-1"></span>**Tags:** atp.Status=obsolete

**Parameter Name Multiplicity ECUC ID**

[EthSwtPortRatePolicedByteCount](#page-284-2) 1 [\[ECUC\\_EthSwt\\_00075\]](#page-284-3) [EthSwtPortRatePolicedPriority](#page-285-0) 0..1 [\[ECUC\\_EthSwt\\_00077\]](#page-285-1) [EthSwtPortRatePolicedTimeInterval](#page-286-0) 1 [\[ECUC\\_EthSwt\\_00076\]](#page-286-1) [EthSwtPortRateViolationAction](#page-286-2) 1 [\[ECUC\\_EthSwt\\_00078\]](#page-286-3) [EthSwtRateVlanMembershipRef](#page-287-0) 0..4095 [\[ECUC\\_EthSwt\\_00081\]](#page-287-1)

<span id="page-284-3"></span>**[ECUC\_EthSwt\_00075] Definition of EcucIntegerParamDef EthSwtPortRatePo-**

**Description** Amount of Byte Counts (excluding Header information) which can be received in a configured EthSwtPortRatePolicedTimeInterval.

5

285 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-284-2"></span>**Tags:** atp.Status=obsolete

*Status:* OBSOLETE

**Policer**

d

4

<span id="page-285-1"></span>**[ECUC\_EthSwt\_00077] Definition of EcucIntegerParamDef EthSwtPortRatePo-**

**Description** Defines the priority which this rate policy shall be limited on. If no priority is given this

<span id="page-285-0"></span>rate policy is not considering priority.

EthSwtRateVlanMembershipRef.

286 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Tags:** atp.Status=obsolete

**Value Configuration Class**

c

d

c

**licedPriority**

*Status:* OBSOLETE

**Scope / Dependency** scope: local

**Parameter Name** EthSwtPortRatePolicedPriority

**Parent Container** [EthSwtPortPolicer](#page-284-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: If no priority is configured the rate policing only applies to the configured

<span id="page-286-1"></span>**[ECUC\_EthSwt\_00076] Definition of EcucFloatParamDef EthSwtPortRatePoliced**

**Description** Time interval in seconds where a configured EthSwtPortRatePolicedByteCount can be

<span id="page-286-3"></span>**[ECUC\_EthSwt\_00078] Definition of EcucEnumerationParamDef EthSwtPortRate**

**Description** Action to be taken when the rate policy criteria defined for this EthSwtPortPolicer are

**Tags:** atp.Status=obsolete

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

BLOCK\_SOURCE All incoming traffic from the violating Source

DROP\_FRAME The received frame which led to the violation of

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

287 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-286-2"></span>based on the MAC-Address is blocked.

**Tags:** atp.Status=obsolete

the rate policy is dropped. **Tags:** atp.Status=obsolete

<span id="page-286-0"></span>received without a rate limitation. **Tags:** atp.Status=obsolete

**TimeInterval**

d

c

d

**Range**

c

*Status:* OBSOLETE

**Parameter Name** EthSwtPortRatePolicedTimeInterval

**Parent Container** [EthSwtPortPolicer](#page-284-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**ViolationAction**

*Status:* OBSOLETE

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthSwtPortRateViolationAction

**Type** EcucEnumerationParamDef

met.

**Parent Container** [EthSwtPortPolicer](#page-284-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-287-1"></span>**[ECUC\_EthSwt\_00081] Definition of EcucReferenceDef EthSwtRateVlanMember-**

configured EthSwtPortRatePolicedPriority.

**Tags:** atp.Status=obsolete

EthSwtPortPolicer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 32760

<span id="page-287-0"></span>If no EthSwtRateVlanMembershipRef is configured the rate policing applies only on the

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

**Figure 10.18: [EthSwtPortPolicer](#page-284-1)**

288 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

+parameter

+parameter

+parameter

**shipRef**

d

c

*Status:* OBSOLETE

**Parameter Name** EthSwtRateVlanMembershipRef

**Type** Reference to [EthSwtVlanMembership](#page-318-1)

**Description** References the Vlans this rate policy shall apply to.

**Parent Container** [EthSwtPortPolicer](#page-284-1)

**Multiplicity** 0..4095

**Scope / Dependency** scope: local

+subContainer

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPortIngress: EcucParamConfContainerDef

+subContainer

AUTOSAR CP R24-11

BLOCK\_SOURCE: EcucEnumerationLiteralDef

DROP\_FRAME: EcucEnumerationLiteralDef

EthSwtRateVlanMembershipRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 4095

+destination

+literal

+literal

EthSwtVlanMembership: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 4095

<span id="page-288-0"></span>**10.1.38 EthSwtPortPriorityRegeneration**

**Container Name** EthSwtPortPriorityRegeneration

**Parent Container** [EthSwtPortIngress](#page-277-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**RegenerationIngressPCP** d

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

c

c

**PriorityRegeneration** d

**[ECUC\_EthSwt\_00057] Definition of EcucParamConfContainerDef EthSwtPort**

**Description** Defines a priority regeneration where the EthSwtPortPriorityRegenerationIngressPCP

**Link time** –

**Post-build time** –

[EthSwtPortPriorityRegenerationIngressPCP](#page-288-2) 1 [\[ECUC\\_EthSwt\\_00058\]](#page-288-3) [EthSwtPortPriorityRegenerationRegeneratedPriority](#page-289-1) 1 [\[ECUC\\_EthSwt\\_00059\]](#page-289-3)

<span id="page-288-3"></span>**[ECUC\_EthSwt\_00058] Definition of EcucIntegerParamDef EthSwtPortPriority**

289 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-288-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** EthSwtPortPriorityRegenerationIngressPCP

**Description** PCP (VLAN-priority) in the incoming message.

**Parent Container** [EthSwtPortPriorityRegeneration](#page-288-1)

**Type** EcucIntegerParamDef

<span id="page-288-1"></span>is replaced by EthSwtPortPriorityRegenerationRegeneratedPriority.

Rational: an Ethernet switch always performs a priority regeneration.

**Pre-compile time** X All Variants

The EthSwtPortPriorityRegeneration is mandatory and shall always be available. An EthSwtPortPriorityRegeneration shall have 8 mappings, one for each priority.

<span id="page-289-3"></span>**[ECUC\_EthSwt\_00059] Definition of EcucIntegerParamDef EthSwtPortPriority**

**[ECUC\_EthSwt\_00030] Definition of EcucParamConfContainerDef EthSwtSpi** d

<span id="page-289-2"></span>**Pre-compile time** X All Variants

sequence. One SPI sequence used by EthSwt driver is in exclusive use for it. No other driver is allowed to access this sequence. EthSwt driver may use one sequence to access n Eth Swt hardware chips of the same type or n sequences are used to access one single EthSwt hardware chip. If a EthSwt hardware has no SPI interface, there is no instance of this container.

**Description** Configuration of one Ethernet Switch SPI access (if SPI is used).

**Container Name Multiplicity Scope / Dependency**

**Link time** –

**Post-build time** –

[EthSwtSpiSequence](#page-290-1) 1..\* Container gives EthSwt driver information about one SPI

290 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-289-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** EthSwtPortPriorityRegenerationRegeneratedPriority

**Description** Message priority the incoming message will be tagged with.

**RegenerationRegeneratedPriority** d

**Multiplicity** 1

**Value Configuration Class**

<span id="page-289-0"></span>**10.1.39 EthSwtSpi**

c

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Container Name** EthSwtSpi **Parent Container** [EthSwtConfig](#page-210-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**Parent Container** [EthSwtPortPriorityRegeneration](#page-288-1)

**Type** EcucIntegerParamDef

SpiSequence: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+destination

<span id="page-290-1"></span>used by EthSwt driver is in exclusive use for it. No other driver is allowed to access this sequence. EthSwt driver may use one sequence to access n EthSwt hardware chips of the same type or n sequences are used to access one single EthSwt hardware chip. If a EthSwt hardware has no SPI interface, there is no instance of this container.

SpiSequenceId: EcucIntegerParamDef symbolicNameValue = true

max = 255

+parameter

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtSpiSequence: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-290-0"></span>**10.1.40 EthSwtSpiSequence**

**Container Name** EthSwtSpiSequence

**Parent Container** [EthSwtSpi](#page-289-2)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**quence** d

+subContainer

+parameter

+reference

+subContainer

EthSwtSpi: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtSpiSequenceName: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

requiresSymbolicNameValue = true EthSwtSpiAccessSynchronous: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.19: [EthSwtSpi](#page-289-2)**

**[ECUC\_EthSwt\_00034] Definition of EcucParamConfContainerDef EthSwtSpiSe-**

**Description** Container gives EthSwt driver information about one SPI sequence. One SPI sequence

**Link time** –

**Post-build time** –

[EthSwtSpiAccessSynchronous](#page-291-0) 0..1 [\[ECUC\\_EthSwt\\_00036\]](#page-291-1) [EthSwtSpiSequenceName](#page-291-2) 0..\* [\[ECUC\\_EthSwt\\_00035\]](#page-291-3)

291 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Parameter Name Multiplicity ECUC ID**

**Pre-compile time** X All Variants

<span id="page-291-1"></span>**[ECUC\_EthSwt\_00036] Definition of EcucBooleanParamDef EthSwtSpiAccess**

<span id="page-291-0"></span>true: SPI access is synchronous. false: SPI access is asynchronous.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** This parameter is used to define whether the access to the Spi sequence is synchronous or asynchronous.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-291-3"></span>**[ECUC\_EthSwt\_00035] Definition of EcucReferenceDef EthSwtSpiSequence**

<span id="page-291-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

292 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Synchronous** d

**Parameter Name** EthSwtSpiAccessSynchronous

**Parent Container** [EthSwtSpiSequence](#page-290-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** EthSwtSpiSequenceName **Parent Container** [EthSwtSpiSequence](#page-290-1)

**Description** Reference to a Spi sequence configuration container.

**Type** Symbolic name reference to SpiSequence

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Name** d

<span id="page-292-0"></span>**10.1.41 EthSwtStreamIdentificationTable**

**Container Name** EthSwtStreamIdentificationTable

**Description** Configuration of a stream identification table.

**Container Name Multiplicity Scope / Dependency**

<span id="page-292-1"></span>**Tags:** atp.Status=draft

[EthSwtStreamIdentificationEntry](#page-294-1) 0..\* Configuration of a stream identification.

**Parent Container** [EthSwtConfig](#page-210-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**IdentificationTable**

*Status:* DRAFT

d

c

**[ECUC\_EthSwt\_00208] Definition of EcucParamConfContainerDef EthSwtStream**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

293 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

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

+parameter

+subContainer

+parameter

+subContainer

lowerMultiplicity = 1 upperMultiplicity = \*

+reference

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

+destination +reference

**Figure 10.20: [EthSwtStreamIdentificationTable](#page-292-1)**

294 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

EthSwtStreamIdentificationIngressPortRef: EcucReferenceDef

EthSwtStreamHandleAssignment: EcucIntegerParamDef

lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65535

lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = 1

+literal

+parameter

+reference

EthSwtStreamIdentificationEntry: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

EthSwtStreamIdentificationTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-294-0"></span>**10.1.42 EthSwtStreamIdentificationEntry**

**Container Name** EthSwtStreamIdentificationEntry **Parent Container** [EthSwtStreamIdentificationTable](#page-292-1) **Description** Configuration of a stream identification.

<span id="page-294-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[EthSwtStreamFilterAction](#page-297-0) 0..1 Configuration of a stream filter action.

**Description** Assigment of this stream identification to an stream filter entry. **Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** EthSwtStreamHandleAssignment **Parent Container** [EthSwtStreamIdentificationEntry](#page-294-1)

[EthSwtStreamFilterRule](#page-301-1) 1 Configuration of a filter rule.

[EthSwtStreamHandleAssignment](#page-294-2) 1 [\[ECUC\\_EthSwt\\_00211\]](#page-294-3) [EthSwtStreamIdentificationPosition](#page-295-0) 1 [\[ECUC\\_EthSwt\\_00142\]](#page-295-1) [EthSwtPortEgressStreamIdentificationEgressPortRef](#page-295-2) 0..\* [\[ECUC\\_EthSwt\\_00153\]](#page-295-3) [EthSwtStreamIdentificationIngressPortRef](#page-296-1) 0..\* [\[ECUC\\_EthSwt\\_00152\]](#page-296-2)

**IdentificationEntry**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**Assignment**

*Status:* DRAFT

**Multiplicity** 1

c

d

*Status:* DRAFT

d

**[ECUC\_EthSwt\_00140] Definition of EcucParamConfContainerDef EthSwtStream**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-294-3"></span>**[ECUC\_EthSwt\_00211] Definition of EcucIntegerParamDef EthSwtStreamHandle**

<span id="page-294-2"></span>5

295 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

4

<span id="page-295-1"></span>**[ECUC\_EthSwt\_00142] Definition of EcucIntegerParamDef EthSwtStreamIdenti-**

**Description** Specifies the position as unique ID within an ordered list of EthSwtStreamIdentification

IdentificationEntry with position 0 is processed first.

<span id="page-295-3"></span>**[ECUC\_EthSwt\_00153] Definition of EcucReferenceDef EthSwtPortEgress**

<span id="page-295-2"></span>5

296 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Tags:** atp.Status=draft

**Parameter Name** EthSwtPortEgressStreamIdentificationEgressPortRef

**Description** Reference to the egress ports this stream identification applies to. **Tags:** atp.Status=draft

**Parent Container** [EthSwtStreamIdentificationEntry](#page-294-1)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-295-0"></span>Entrys. The ordered list shall start with 0 and continue as linear list with no gaps. Note: The list is processed in ascending order. The instance of EthSwtStream

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Type** EcucIntegerParamDef

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** EthSwtStreamIdentificationPosition **Parent Container** [EthSwtStreamIdentificationEntry](#page-294-1)

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**StreamIdentificationEgressPortRef**

**Type** EcucIntegerParamDef

**Value Configuration Class**

**ficationPosition** *Status:* DRAFT

c

d

c

d

4

<span id="page-296-2"></span>**[ECUC\_EthSwt\_00152] Definition of EcucReferenceDef EthSwtStreamIdentifica-**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-296-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_EthSwt\_00143] Definition of EcucParamConfContainerDef EthSwtStream**

297 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**tionIngressPortRef**

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-296-0"></span>**10.1.43 EthSwtStreamFilterAction**

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

c

d

c

d

**FilterAction**

*Status:* DRAFT

**Type** Reference to [EthSwtPortEgress](#page-254-1)

**Parameter Name** EthSwtStreamIdentificationIngressPortRef

**Description** Reference to the ingress ports this stream identification applies to. **Tags:** atp.Status=draft

**Parent Container** [EthSwtStreamIdentificationEntry](#page-294-1)

**Type** Reference to [EthSwtPortIngress](#page-277-1)

**Container Name** EthSwtStreamFilterAction **Parent Container** [EthSwtStreamIdentificationEntry](#page-294-1) **Description** Configuration of a stream filter action.

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[EthSwtStreamFilterAction](#page-298-2) [DestinationPortModification](#page-298-2)

[EthSwtStreamFilterActionVlan](#page-300-1)

**ActionBlockSource**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

*Status:* DRAFT

[Modification](#page-300-1)

c

d

c

<span id="page-297-0"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** EthSwtStreamFilterActionBlockSource

**Description** Enables Blocking all frames from the MAC address.

<span id="page-297-1"></span>**Tags:** atp.Status=draft

**Parent Container** [EthSwtStreamFilterAction](#page-297-0)

**Type** EcucBooleanParamDef

[EthSwtStreamFilterActionBlockSource](#page-297-1) 1 [\[ECUC\\_EthSwt\\_00145\]](#page-297-2) [EthSwtStreamFilterActionDropFrame](#page-298-1) 1 [\[ECUC\\_EthSwt\\_00144\]](#page-298-3)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

overwritten.

<span id="page-297-2"></span>**[ECUC\_EthSwt\_00145] Definition of EcucBooleanParamDef EthSwtStreamFilter**

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

298 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

an Ethernet frame. **Tags:** atp.Status=draft

0..1 Defines the action to modify the destination port(s) determined

0..1 Defines the action to modify the VLAN-ID within a VLAN-tag of

by the frame forwarding process for an particular Ethernet frame. Either the egress destination of an Ethernet frame is extended or

<span id="page-298-3"></span>**[ECUC\_EthSwt\_00144] Definition of EcucBooleanParamDef EthSwtStreamFilter**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**ActionDropFrame** *Status:* DRAFT

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

*Status:* DRAFT

**Parameter Name** EthSwtStreamFilterActionDropFrame

<span id="page-298-1"></span>**Tags:** atp.Status=draft

<span id="page-298-0"></span>**10.1.44 EthSwtStreamFilterActionDestinationPortModification**

**Container Name** EthSwtStreamFilterActionDestinationPortModification

**[ECUC\_EthSwt\_00148] Definition of EcucParamConfContainerDef EthSwtStream**

**Description** Defines the action to modify the destination port(s) determined by the frame forwarding

frame is extended or overwritten.

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[EthSwtStreamFilterActionDestinationPortModificationType](#page-299-1) 1 [\[ECUC\\_EthSwt\\_00150\]](#page-299-5)

299 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-298-2"></span>process for an particular Ethernet frame. Either the egress destination of an Ethernet

1..\* [\[ECUC\\_EthSwt\\_00149\]](#page-299-6)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** [EthSwtStreamFilterAction](#page-297-0) **Description** Enables Drop Frame action.

**Type** EcucBooleanParamDef

**FilterActionDestinationPortModification**

**Parent Container** [EthSwtStreamFilterAction](#page-297-0)

**Post-Build Variant Multiplicity** true

[EthSwtStreamFilterActionDestinationPortModification](#page-299-0)

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

[EgressPortRef](#page-299-0)

d

c

d

<span id="page-299-1"></span>extend the egress destination of an Ethernet

<span id="page-299-4"></span>limit the egress destination of an Ethernet frame.

overwrite the egress destination of an Ethernet

<span id="page-299-3"></span>frame.

<span id="page-299-2"></span>frame.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-299-6"></span>**[ECUC\_EthSwt\_00149] Definition of EcucReferenceDef EthSwtStreamFilterAc-**

**Description** Defines a set of destination ports (egress ports) used for the modification of the egress

<span id="page-299-0"></span>5

300 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Link time** X VARIANT-LINK-TIME

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-299-5"></span>**[ECUC\_EthSwt\_00150] Definition of EcucEnumerationParamDef EthSwtStream**

**Description** Defines the method to modify the egress destination. Either overwrite or extend the

**FilterActionDestinationPortModificationType**

**Type** EcucEnumerationParamDef

**Parameter Name** EthSwtStreamFilterActionDestinationPortModificationType **Parent Container** [EthSwtStreamFilterActionDestinationPortModification](#page-298-2)

> egress destination. **Tags:** atp.Status=draft

ETHSWT\_STREAM\_EGRESS\_ DESTINATION\_EXTEND

ETHSWT\_STREAM\_EGRESS\_

ETHSWT\_STREAM\_EGRESS\_ DESTINATION\_OVERWRITE

**Parameter Name** EthSwtStreamFilterActionDestinationPortModificationEgressPortRef

destination of an Ethernet frame.

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**Parent Container** [EthSwtStreamFilterActionDestinationPortModification](#page-298-2)

**Tags:** atp.Status=draft

DESTINATION\_LIMIT

c

d

**Range**

c

d

*Status:* DRAFT

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**tionDestinationPortModificationEgressPortRef**

**Type** Reference to [EthSwtPortEgress](#page-254-1)

**Value Configuration Class**

*Status:* DRAFT

4

**[ECUC\_EthSwt\_00146] Definition of EcucParamConfContainerDef EthSwtStream**

**Description** Defines the action to modify the VLAN-ID within a VLAN-tag of an Ethernet frame.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Value Configuration Class**

c

d

c

**Scope / Dependency** scope: local

**FilterActionVlanModification**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

<span id="page-300-0"></span>**10.1.45 EthSwtStreamFilterActionVlanModification**

**Container Name** EthSwtStreamFilterActionVlanModification

<span id="page-300-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[EthSwtStreamFilterActionVlanModificationVlanId](#page-301-2) 1 [\[ECUC\\_EthSwt\\_00147\]](#page-301-3)

301 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Parent Container** [EthSwtStreamFilterAction](#page-297-0)

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-301-3"></span>**[ECUC\_EthSwt\_00147] Definition of EcucIntegerParamDef EthSwtStreamFilter**

**Description** Defines the VLAN-ID to modify the existing VLAN-ID within the VLAN-tag of an

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-301-4"></span>**[ECUC\_EthSwt\_00141] Definition of EcucParamConfContainerDef EthSwtStream**

<span id="page-301-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[EthSwtStreamFilterEtherType](#page-302-0) 0..\* [\[ECUC\\_EthSwt\\_00170\]](#page-302-1) [EthSwtStreamFilterVlanId](#page-303-0) 0..\* [\[ECUC\\_EthSwt\\_00168\]](#page-303-1) [EthSwtStreamFilterVlanPriority](#page-303-2) 0..\* [\[ECUC\\_EthSwt\\_00169\]](#page-303-3)

302 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Parameter Name** EthSwtStreamFilterActionVlanModificationVlanId **Parent Container** [EthSwtStreamFilterActionVlanModification](#page-300-1)

> <span id="page-301-2"></span>Ethernet frame. **Tags:** atp.Status=draft

**ActionVlanModificationVlanId**

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 4094 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-301-0"></span>**10.1.46 EthSwtStreamFilterRule**

**Container Name** EthSwtStreamFilterRule **Parent Container** [EthSwtStreamIdentificationEntry](#page-294-1) **Description** Configuration of a filter rule.

**Type** EcucIntegerParamDef

*Status:* DRAFT

d

c

d

**FilterRule**

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

Stream Id. Please note: According to IEEE802.1Q specification, the 48 most significant bits represents a source MAC address and the 16 least significant bits a unique id. AUTOSAR deviates from this definition and allow to have any kind of MAC address (e.g. source or destination or MAC multicast address)

0..1 Definition of the filter IEEE1722 Stream Id. Specifies a 64 bit

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

0..\* Configuration of one MAC destination filter. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-302-1"></span>**[ECUC\_EthSwt\_00170] Definition of EcucIntegerParamDef EthSwtStreamFilter**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

5

303 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

0..\* Configuration of one MAC source filter. **Tags:** atp.Status=draft

**Included Containers**

[StreamId](#page-314-2)

[Address](#page-308-1)

[Address](#page-310-2)

c

d

**EtherType**

*Status:* DRAFT

**Multiplicity** 0..\*

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Range** 0 .. 65535

**Parameter Name** EthSwtStreamFilterEtherType **Parent Container** [EthSwtStreamFilterRule](#page-301-1) **Description** Definition of the filter Ether Type.

**Type** EcucIntegerParamDef

[EthSwtStreamFilterIEEE1722](#page-314-2)

[EthSwtStreamFilterMACDest](#page-308-1)

[EthSwtStreamFilterMACSrc](#page-310-2)

**Container Name Multiplicity Scope / Dependency**

[EthSwtStreamFilterIPDestAddress](#page-306-1) 0..\* Configuration of one IP destination filter.

[EthSwtStreamFilterTcpDestPort](#page-311-0) 0..\* Configuration of a TCP destination port filter.

[EthSwtStreamFilterUdpDestPort](#page-313-1) 0..\* Configuration of a UDP destination port filter.

[EthSwtStreamFilterTcpSrcPort](#page-312-1) 0..\* Configuration of a TCP source port filter.

[EthSwtStreamFilterUdpSrcPort](#page-314-3) 0..\* Configuration of a UDP source port filter.

<span id="page-302-0"></span>**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

[EthSwtStreamFilterIPSrcAddress](#page-307-1) 0..\* Configuration of one IP source filter.

4

<span id="page-303-1"></span>**[ECUC\_EthSwt\_00168] Definition of EcucIntegerParamDef EthSwtStreamFilter**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-303-3"></span>**[ECUC\_EthSwt\_00169] Definition of EcucIntegerParamDef EthSwtStreamFilter**

5

304 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Post-build time** –

<span id="page-303-0"></span>**Tags:** atp.Status=draft

**Scope / Dependency** scope: local

**Parameter Name** EthSwtStreamFilterVlanId **Parent Container** [EthSwtStreamFilterRule](#page-301-1) **Description** Definition of the filter VLAN-ID.

**Type** EcucIntegerParamDef

**Multiplicity** 0..\*

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 4094 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** false

**Parameter Name** EthSwtStreamFilterVlanPriority **Parent Container** [EthSwtStreamFilterRule](#page-301-1)

**Type** EcucIntegerParamDef

**Description** Definition of the filter VLAN Priority.

<span id="page-303-2"></span>**Tags:** atp.Status=draft

c

d

c

d

**VlanPriority**

*Status:* DRAFT

**VlanId**

*Status:* DRAFT

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

305 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

EthSwtStreamFilterMACAddressKey: EcucStringParamDef regularExpression = ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

EthSwtStreamFilterMACAddressMask: EcucStringParamDef regularExpression = ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

minLength = 17 maxLength = 17

minLength = 17 maxLength = 17

+parameter

+parameter

+parameter

+parameter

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

EthSwtStreamFilterUdpSrcPort: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtStreamFilterTcpSrcPort: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtStreamFilterUdpDestPort: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* EthSwtStreamFilterTcpDestPort: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtStreamFilterIEEE1722StreamId: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.21: [EthSwtStreamFilterRule](#page-301-1)**

306 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

min = 0 max = 4094 lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+parameter

+parameter

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtStreamIdentificationEntry: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-306-0"></span>**10.1.47 EthSwtStreamFilterIPDestAddress**

**Container Name** EthSwtStreamFilterIPDestAddress

**Parameter Name** EthSwtStreamFilterIPAddressKey

**Description** IP address key pattern.

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Value Configuration Class**

**Description** Configuration of one IP destination filter.

<span id="page-306-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[EthSwtStreamFilterIPAddressKey](#page-306-2) 1 [\[ECUC\\_EthSwt\\_00173\]](#page-306-3) [EthSwtStreamFilterIPAddressMask](#page-307-2) 1 [\[ECUC\\_EthSwt\\_00174\]](#page-307-3)

**Parent Container** [EthSwtStreamFilterIPDestAddress,](#page-306-1) [EthSwtStreamFilterIPSrcAddress](#page-307-1)

<span id="page-306-2"></span>**Tags:** atp.Status=draft

<span id="page-306-3"></span>**[ECUC\_EthSwt\_00173] Definition of EcucStringParamDef EthSwtStreamFilter**

**Parent Container** [EthSwtStreamFilterRule](#page-301-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**IPAddressKey** *Status:* DRAFT

**FilterIPDestAddress**

*Status:* DRAFT

d

c

d

c

**[ECUC\_EthSwt\_00172] Definition of EcucParamConfContainerDef EthSwtStream**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

307 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-307-3"></span>**[ECUC\_EthSwt\_00174] Definition of EcucStringParamDef EthSwtStreamFilter**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_EthSwt\_00171] Definition of EcucParamConfContainerDef EthSwtStream**

**Parent Container** [EthSwtStreamFilterIPDestAddress,](#page-306-1) [EthSwtStreamFilterIPSrcAddress](#page-307-1)

<span id="page-307-2"></span>**Tags:** atp.Status=draft

**IPAddressMask** *Status:* DRAFT

**Parameter Name** EthSwtStreamFilterIPAddressMask

**Description** IP address mask pattern.

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

<span id="page-307-0"></span>**10.1.48 EthSwtStreamFilterIPSrcAddress**

**Container Name** EthSwtStreamFilterIPSrcAddress

**Description** Configuration of one IP source filter.

<span id="page-307-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[EthSwtStreamFilterIPAddressKey](#page-308-2) 1 [\[ECUC\\_EthSwt\\_00173\]](#page-306-3) [EthSwtStreamFilterIPAddressMask](#page-308-3) 1 [\[ECUC\\_EthSwt\\_00174\]](#page-307-3)

308 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Parent Container** [EthSwtStreamFilterRule](#page-301-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Value Configuration Class**

**FilterIPSrcAddress**

*Status:* DRAFT

d

c

d

<span id="page-308-2"></span>For parameter table [\[ECUC\\_EthSwt\\_00173\]](#page-306-3) [EthSwtStreamFilterIPAddressKey,](#page-306-2) see

<span id="page-308-3"></span>For parameter table [\[ECUC\\_EthSwt\\_00174\]](#page-307-3) [EthSwtStreamFilterIPAddressMask,](#page-307-2) see

**[ECUC\_EthSwt\_00165] Definition of EcucParamConfContainerDef EthSwtStream**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

definition below container [EthSwtStreamFilterIPDestAddress.](#page-306-1)

definition below container [EthSwtStreamFilterIPDestAddress.](#page-306-1)

<span id="page-308-0"></span>**10.1.49 EthSwtStreamFilterMACDestAddress**

**Container Name** EthSwtStreamFilterMACDestAddress

**Description** Configuration of one MAC destination filter.

<span id="page-308-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[EthSwtStreamFilterMACAddressKey](#page-309-0) 1 [\[ECUC\\_EthSwt\\_00166\]](#page-309-1) [EthSwtStreamFilterMACAddressMask](#page-309-2) 1 [\[ECUC\\_EthSwt\\_00167\]](#page-309-3)

309 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Parent Container** [EthSwtStreamFilterRule](#page-301-1)

**FilterMACDestAddress**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

c

d

c

<span id="page-309-1"></span>**[ECUC\_EthSwt\_00166] Definition of EcucStringParamDef EthSwtStreamFilter**

<span id="page-309-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-309-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

310 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-309-3"></span>**[ECUC\_EthSwt\_00167] Definition of EcucStringParamDef EthSwtStreamFilter**

**Parent Container** [EthSwtStreamFilterMACDestAddress,](#page-308-1) [EthSwtStreamFilterMACSrcAddress](#page-310-2)

**Description** Specifies the 48-bit physical address (MAC address) mask value. **Tags:** atp.Status=draft

**Parent Container** [EthSwtStreamFilterMACDestAddress,](#page-308-1) [EthSwtStreamFilterMACSrcAddress](#page-310-2)

**Description** Specifies the 48-bit physical address (MAC address) key value. **Tags:** atp.Status=draft

**MACAddressKey** *Status:* DRAFT

**Multiplicity** 1

**Default value** – **Length** 17-17

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**MACAddressMask**

**Multiplicity** 1

**Default value** – **Length** 17-17

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Type** EcucStringParamDef

*Status:* DRAFT

**Type** EcucStringParamDef

**Parameter Name** EthSwtStreamFilterMACAddressKey

**Regular Expression** ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

**Parameter Name** EthSwtStreamFilterMACAddressMask

**Regular Expression** ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

d

c

d

c

<span id="page-310-0"></span>**10.1.50 EthSwtStreamFilterMACSrcAddress**

**Container Name** EthSwtStreamFilterMACSrcAddress

**Description** Configuration of one MAC source filter.

<span id="page-310-2"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

definition below container [EthSwtStreamFilterMACDestAddress.](#page-308-1)

<span id="page-310-1"></span>**10.1.51 EthSwtStreamFilterTcpDestPort**

see definition below container [EthSwtStreamFilterMACDestAddress.](#page-308-1)

[EthSwtStreamFilterMACAddressKey](#page-310-3) 1 [\[ECUC\\_EthSwt\\_00166\]](#page-309-1) [EthSwtStreamFilterMACAddressMask](#page-310-4) 1 [\[ECUC\\_EthSwt\\_00167\]](#page-309-3)

<span id="page-310-3"></span>For parameter table [\[ECUC\\_EthSwt\\_00166\]](#page-309-1) [EthSwtStreamFilterMACAddressKey,](#page-309-0) see

<span id="page-310-4"></span>For parameter table [\[ECUC\\_EthSwt\\_00167\]](#page-309-3) [EthSwtStreamFilterMACAddressMask,](#page-309-2)

**[ECUC\_EthSwt\_00178] Definition of EcucParamConfContainerDef EthSwtStream**

311 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Parent Container** [EthSwtStreamFilterRule](#page-301-1)

**FilterMACSrcAddress**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**FilterTcpDestPort** *Status:* DRAFT

*Status:* DRAFT

d

c

d

**[ECUC\_EthSwt\_00164] Definition of EcucParamConfContainerDef EthSwtStream**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Container Name** EthSwtStreamFilterTcpDestPort **Parent Container** [EthSwtStreamFilterRule](#page-301-1)

**Parameter Name** EthSwtStreamFilterPortLowerValue

**Description** Definition of the filter port lower value.

**Type** EcucIntegerParamDef

<span id="page-311-1"></span>**Tags:** atp.Status=draft

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**PortLowerValue** *Status:* DRAFT

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

c

d

c

**Description** Configuration of a TCP destination port filter.

<span id="page-311-0"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[EthSwtStreamFilterPortLowerValue](#page-311-1) 1 [\[ECUC\\_EthSwt\\_00179\]](#page-311-2) [EthSwtStreamFilterPortUpperValue](#page-312-2) 1 [\[ECUC\\_EthSwt\\_00180\]](#page-312-3)

<span id="page-311-2"></span>**[ECUC\_EthSwt\_00179] Definition of EcucIntegerParamDef EthSwtStreamFilter**

**Parent Container** [EthSwtStreamFilterTcpDestPort,](#page-311-0) [EthSwtStreamFilterTcpSrcPort,](#page-312-1) [EthSwtStreamFilter](#page-313-1) [UdpDestPort,](#page-313-1) [EthSwtStreamFilterUdpSrcPort](#page-314-3)

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

312 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-312-3"></span>**[ECUC\_EthSwt\_00180] Definition of EcucIntegerParamDef EthSwtStreamFilter**

**Parent Container** [EthSwtStreamFilterTcpDestPort,](#page-311-0) [EthSwtStreamFilterTcpSrcPort,](#page-312-1) [EthSwtStreamFilter](#page-313-1) [UdpDestPort,](#page-313-1) [EthSwtStreamFilterUdpSrcPort](#page-314-3)

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**[ECUC\_EthSwt\_00176] Definition of EcucParamConfContainerDef EthSwtStream**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**PortUpperValue** *Status:* DRAFT

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**FilterTcpSrcPort** *Status:* DRAFT

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

<span id="page-312-0"></span>**10.1.52 EthSwtStreamFilterTcpSrcPort**

**Container Name** EthSwtStreamFilterTcpSrcPort **Parent Container** [EthSwtStreamFilterRule](#page-301-1)

**Description** Configuration of a TCP source port filter.

<span id="page-312-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[EthSwtStreamFilterPortLowerValue](#page-313-2) 1 [\[ECUC\\_EthSwt\\_00179\]](#page-311-2) [EthSwtStreamFilterPortUpperValue](#page-313-3) 1 [\[ECUC\\_EthSwt\\_00180\]](#page-312-3)

313 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Parameter Name** EthSwtStreamFilterPortUpperValue

**Description** Definition of the filter port upper value.

**Type** EcucIntegerParamDef

<span id="page-312-2"></span>**Tags:** atp.Status=draft

d

c

d

<span id="page-313-2"></span>For parameter table [\[ECUC\\_EthSwt\\_00179\]](#page-311-2) [EthSwtStreamFilterPortLowerValue,](#page-311-1) see

<span id="page-313-3"></span>For parameter table [\[ECUC\\_EthSwt\\_00180\]](#page-312-3) [EthSwtStreamFilterPortUpperValue,](#page-312-2) see

**[ECUC\_EthSwt\_00177] Definition of EcucParamConfContainerDef EthSwtStream**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

definition below container [EthSwtStreamFilterTcpDestPort.](#page-311-0)

definition below container [EthSwtStreamFilterTcpDestPort.](#page-311-0)

<span id="page-313-0"></span>**10.1.53 EthSwtStreamFilterUdpDestPort**

**Container Name** EthSwtStreamFilterUdpDestPort

**Description** Configuration of a UDP destination port filter.

<span id="page-313-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

definition below container [EthSwtStreamFilterTcpDestPort.](#page-311-0)

definition below container [EthSwtStreamFilterTcpDestPort.](#page-311-0)

[EthSwtStreamFilterPortLowerValue](#page-313-4) 1 [\[ECUC\\_EthSwt\\_00179\]](#page-311-2) [EthSwtStreamFilterPortUpperValue](#page-313-5) 1 [\[ECUC\\_EthSwt\\_00180\]](#page-312-3)

<span id="page-313-4"></span>For parameter table [\[ECUC\\_EthSwt\\_00179\]](#page-311-2) [EthSwtStreamFilterPortLowerValue,](#page-311-1) see

<span id="page-313-5"></span>For parameter table [\[ECUC\\_EthSwt\\_00180\]](#page-312-3) [EthSwtStreamFilterPortUpperValue,](#page-312-2) see

314 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Parent Container** [EthSwtStreamFilterRule](#page-301-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**FilterUdpDestPort** *Status:* DRAFT

c

d

c

<span id="page-314-0"></span>**10.1.54 EthSwtStreamFilterUdpSrcPort**

**Container Name** EthSwtStreamFilterUdpSrcPort **Parent Container** [EthSwtStreamFilterRule](#page-301-1)

**Description** Configuration of a UDP source port filter.

<span id="page-314-3"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

definition below container [EthSwtStreamFilterTcpDestPort.](#page-311-0)

definition below container [EthSwtStreamFilterTcpDestPort.](#page-311-0)

<span id="page-314-1"></span>**10.1.55 EthSwtStreamFilterIEEE1722StreamId**

**Container Name** EthSwtStreamFilterIEEE1722StreamId

**Parent Container** [EthSwtStreamFilterRule](#page-301-1)

[EthSwtStreamFilterPortLowerValue](#page-314-4) 1 [\[ECUC\\_EthSwt\\_00179\]](#page-311-2) [EthSwtStreamFilterPortUpperValue](#page-314-5) 1 [\[ECUC\\_EthSwt\\_00180\]](#page-312-3)

<span id="page-314-4"></span>For parameter table [\[ECUC\\_EthSwt\\_00179\]](#page-311-2) [EthSwtStreamFilterPortLowerValue,](#page-311-1) see

<span id="page-314-5"></span>For parameter table [\[ECUC\\_EthSwt\\_00180\]](#page-312-3) [EthSwtStreamFilterPortUpperValue,](#page-312-2) see

<span id="page-314-6"></span>**[ECUC\_EthSwt\_00232] Definition of EcucParamConfContainerDef EthSwtStream**

**Description** Definition of the filter IEEE1722 Stream Id. Specifies a 64 bit Stream Id. Please note:

315 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

MAC multicast address)

<span id="page-314-2"></span>According to IEEE802.1Q specification, the 48 most significant bits represents a source MAC address and the 16 least significant bits a unique id. AUTOSAR deviates from this definition and allow to have any kind of MAC address (e.g. source or destination or

**FilterUdpSrcPort** *Status:* DRAFT

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**FilterIEEE1722StreamId** d

**Post-Build Variant Multiplicity** true

**Configuration Parameters**

d

c

**[ECUC\_EthSwt\_00175] Definition of EcucParamConfContainerDef EthSwtStream**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Included Parameters**

**No Included Containers**

**StreamMacId** d

**Multiplicity** 1

**Default value** – **Length** 17-17

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**StreamUniqueId** d

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

c

c

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** EthSwtStreamFilterStreamMacId **Parent Container** [EthSwtStreamFilterIEEE1722StreamId](#page-314-2)

**Regular Expression** ([0-9a-fA-F]{2}:){5}[0-9a-fA-F]{2}

**Parameter Name** EthSwtStreamFilterStreamUniqueId **Parent Container** [EthSwtStreamFilterIEEE1722StreamId](#page-314-2)

**Type** EcucIntegerParamDef

**Description** Specifies the 16-bit unique part of the IEEE1722 Stream Id.

**Type** EcucStringParamDef

[EthSwtStreamFilterStreamMacId](#page-315-0) 1 [\[ECUC\\_EthSwt\\_00233\]](#page-315-1) [EthSwtStreamFilterStreamUniqueId](#page-315-2) 1 [\[ECUC\\_EthSwt\\_00234\]](#page-315-3)

<span id="page-315-1"></span>**[ECUC\_EthSwt\_00233] Definition of EcucStringParamDef EthSwtStreamFilter**

**Description** Specifies the 48-bit physical address (MAC address) part of the IEEE1722 Stream Id.

<span id="page-315-3"></span>**[ECUC\_EthSwt\_00234] Definition of EcucIntegerParamDef EthSwtStreamFilter**

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

5

316 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-315-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-315-2"></span>**Post-build time** X VARIANT-POST-BUILD

4

<span id="page-316-4"></span>**[ECUC\_EthSwt\_00239] Definition of EcucParamConfContainerDef EthSwtUn-**

**Description** Definition to which EthSwtPorts an Ethernet frame shall be forwarded if the destination

<span id="page-316-1"></span>MAC address is not present in the address resolution lookup (ARL) table.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

0..255 [\[ECUC\\_EthSwt\\_00241\]](#page-316-3)

**Scope / Dependency** scope: local

**knownMacDestAddressConfig** d

**Parent Container** [EthSwtConfig](#page-210-1)

[EthSwtDestPortsForUnknownMulticastMacDestAddress](#page-316-2)

**knownMulticastMacDestAddressRef** d

**Type** Reference to [EthSwtPort](#page-245-1)

**Multiplicity** 0..255

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

[Ref](#page-316-2)

c

<span id="page-316-0"></span>**10.1.56 EthSwtUnknownMacDestAddressConfig**

**Container Name** EthSwtUnknownMacDestAddressConfig

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** EthSwtDestPortsForUnknownMulticastMacDestAddressRef

**Parent Container** [EthSwtUnknownMacDestAddressConfig](#page-316-1)

EthSwtPort.

[EthSwtDestPortsForUnknownUnicastMacDestAddressRef](#page-317-0) 0..255 [\[ECUC\\_EthSwt\\_00240\]](#page-317-1) [EthSwtDestVlanForUnknownMacDestAddressRef](#page-317-2) 0..4095 [\[ECUC\\_EthSwt\\_00242\]](#page-317-3)

<span id="page-316-3"></span>**[ECUC\_EthSwt\_00241] Definition of EcucReferenceDef EthSwtDestPortsForUn-**

<span id="page-316-2"></span>5

317 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

destination addresses (without a matching ARL entry) are forwarded on.

Note that "Drop Unknown Multicast" behavior can be achieved by not referencing any

**Description** This parameter specifies the egress ports frames with unknown multicast MAC

c

4

<span id="page-317-1"></span>**[ECUC\_EthSwt\_00240] Definition of EcucReferenceDef EthSwtDestPortsForUn-**

**Description** This parameter specifies the egress ports frames with unknown unicast MAC

**Parameter Name** EthSwtDestPortsForUnknownUnicastMacDestAddressRef

**Parent Container** [EthSwtUnknownMacDestAddressConfig](#page-316-1)

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**knownUnicastMacDestAddressRef** d

**Type** Reference to [EthSwtPort](#page-245-1)

**Multiplicity** 0..255

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**knownMacDestAddressRef** d

**Multiplicity** 0..4095

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-317-0"></span>destination addresses (without a matching ARL entry) are forwarded on. Note that "Flooding" can be achieved by referencing all EthSwtPorts.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-317-3"></span>**[ECUC\_EthSwt\_00242] Definition of EcucReferenceDef EthSwtDestVlanForUn-**

**Description** Optional reference to a set of VLANs to define that the owning EthSwtUnknownMac DestAddressConfig is applicable for these VLANs only.

<span id="page-317-2"></span>5

318 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Parameter Name** EthSwtDestVlanForUnknownMacDestAddressRef

**Parent Container** [EthSwtUnknownMacDestAddressConfig](#page-316-1)

**Type** Reference to [EthSwtVlanMembership](#page-318-1)

4

**[ECUC\_EthSwt\_00199] Definition of EcucParamConfContainerDef EthSwtVlan**

**Description** Determines the membership of this Ethernet switch and the referenced ports to the

referenced ports.

**Parameter Name Multiplicity ECUC ID**

**Description** Determines the VID of the virtual network this port belongs to.

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** EthSwtVlanMembershipId **Parent Container** [EthSwtVlanMembership](#page-318-1)

**Type** EcucIntegerParamDef

[EthSwtVlanMembershipId](#page-318-2) 1 [\[ECUC\\_EthSwt\\_00202\]](#page-318-3)

<span id="page-318-3"></span>**[ECUC\_EthSwt\_00202] Definition of EcucIntegerParamDef EthSwtVlanMember-**

<span id="page-318-2"></span>5

319 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Value Configuration Class**

**Membership** d

c

**Scope / Dependency** scope: ECU

<span id="page-318-0"></span>**10.1.57 EthSwtVlanMembership**

**Container Name** EthSwtVlanMembership

**Parent Container** [EthSwtConfig](#page-210-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[Entry](#page-319-2)

**shipId** d

c

[EthSwtVlanMembershipPortRef](#page-319-2)

**Multiplicity** 1

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-318-1"></span>virtual network, i.e. frames with this VID can be received and transmitted via the

0..255 Determines the VLAN membership of one referenced ports to

SENT, SENT\_UNTAGGED, SENT\_TAGGED).

the virtual network and the according forwarding type (NOT\_

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

**[ECUC\_EthSwt\_00203] Definition of EcucParamConfContainerDef EthSwtVlan**

**Description** Determines the VLAN membership of one referenced ports to the virtual network and

<span id="page-319-2"></span>the according forwarding type (NOT\_SENT, SENT\_UNTAGGED, SENT\_TAGGED).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Range** 0 .. 4094 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**MembershipPortRefEntry** d

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**wardingType** d

**Multiplicity** 1

c

<span id="page-319-0"></span>**10.1.58 EthSwtVlanMembershipPortRefEntry**

**Container Name** EthSwtVlanMembershipPortRefEntry

**Parameter Name Multiplicity ECUC ID**

[EthSwtVlanForwardingType](#page-319-1) 1 [\[ECUC\\_EthSwt\\_00026\]](#page-319-3) [EthSwtVlanMembershipPortRef](#page-320-3) 1 [\[ECUC\\_EthSwt\\_00204\]](#page-320-4)

<span id="page-319-3"></span>**[ECUC\_EthSwt\_00026] Definition of EcucEnumerationParamDef EthSwtVlanFor-**

**Description** Defines how the message with a specific VLAN-ID at the referenced port shall be

<span id="page-319-1"></span>5

320 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Parent Container** [EthSwtVlanMembership](#page-318-1)

**Parameter Name** EthSwtVlanForwardingType

**Type** EcucEnumerationParamDef

**Parent Container** [EthSwtVlanMembershipPortRefEntry](#page-319-2)

handled.

**Value Configuration Class**

c

<span id="page-320-0"></span>sent with its VLAN Id at the referenced port.

sent untagged at the referenced port.

<span id="page-320-2"></span>4

<span id="page-320-4"></span>**[ECUC\_EthSwt\_00204] Definition of EcucReferenceDef EthSwtVlanMembership**

321 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Range**

c

c

**PortRef** d

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Parameter Name** EthSwtVlanMembershipPortRef **Parent Container** [EthSwtVlanMembershipPortRefEntry](#page-319-2)

**Type** Reference to [EthSwtPort](#page-245-1)

**Description** Reference to one port the VLAN shall be assigned to.

**Value Configuration Class**

ETHSWT\_NOT\_SENT The message with the specific VLAN Id shall not

ETHSWT\_SENT\_TAGGED The message with the specific VLAN Id shall be

ETHSWT\_SENT\_UNTAGGED The message with the specific VLAN Id shall be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-320-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-320-1"></span>be sent at the referenced port.

EthSwtPort: EcucParamConfContainerDef

+destination +destination

ETHSWT\_NOT\_SENT: EcucEnumerationLiteralDef ETHSWT\_SENT\_UNTAGGED: EcucEnumerationLiteralDef ETHSWT\_SENT\_TAGGED: EcucEnumerationLiteralDef

+reference

EthSwtVlanMembershipPortRef: EcucReferenceDef

EthSwtMacForwardingTablePortRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 255

lowerMultiplicity = 1 upperMultiplicity = \*

+destination

EthSwtDestPortsForUnknownUnicastMacDestAddressRef: EcucReferenceDef

EthSwtDestPortsForUnknownMulticastMacDestAddressRef: EcucReferenceDef

EthSwtPredefinedMacAddress: EcucStringParamDef

+reference

regularExpression = ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

+literal

+literal

+literal

EthSwt: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

EthSwtVlanMembership: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 4095

+subContainer

+destination

+destination

+parameter

EthSwtManagementPortRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> lowerMultiplicity = 1 upperMultiplicity = \*

> > +reference

+subContainer

+reference

EthSwtDestVlanForUnknownMacDestAddressRef: EcucReferenceDef

EthSwtUnknownMacDestAddressConfig: EcucParamConfContainerDef

> EthSwtVlanForwardingType: EcucEnumerationParamDef

**Figure 10.22: [EthSwtVlanMembershipPortRefEntry](#page-319-2)**

322 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

+parameter

EthSwtVlanMembershipPortRefEntry: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 255

minLength = 17 maxLength = 17

EthSwtMacForwardingTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

lowerMultiplicity = 0 upperMultiplicity = 255

lowerMultiplicity = 0 upperMultiplicity = 255

+reference

+subContainer

+destination

EthSwtVlanMembershipId: EcucIntegerParamDef

min = 0 max = 4094

EthSwtVlanMembershipRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 4095

+reference

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 4095

+subContainer

+reference

AUTOSAR CP R24-11

+destination

**[SWS\_EthSwt\_CONSTR\_00411]** dThe ECUC partitions referenced by [EthSwtCon](#page-215-0)[figEcucPartitionRef](#page-215-0) shall be a subset of the ECUC partitions referenced by [Eth-](#page-207-2)

**[SWS\_EthSwt\_CONSTR\_00412]** d[EthSwtConfig](#page-210-1), EthCtrlConfig and EthTrcvConfig of one communication channel shall all reference the same ECUC parti-

**[SWS\_EthSwt\_CONSTR\_00438]** dIf [EthSwtEcucPartitionRef](#page-207-2) references one or more ECUC partitions, [EthSwtConfigEcucPartitionRef](#page-215-0) shall have a multiplicity

323 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

of one and reference one of these ECUC partitions as well.c

<span id="page-322-0"></span>**10.2 Constraints**

[SwtEcucPartitionRef](#page-207-2).c

tion.c

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-323-1"></span>**A.1 Traceable item history of this document according to**

5

324 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

specification items do not appear as hyperlinks in the document.

**AUTOSAR Release R22-11**

<span id="page-323-2"></span>**A.1.1 Added Specification Items in R22-11**

<span id="page-323-0"></span>**A Change History**

**Number Heading**

[SWS\_EthSwt\_00455] [SWS\_EthSwt\_00460] [\[SWS\\_EthSwt\\_00461\]](#page-56-1) [\[SWS\\_EthSwt\\_00462\]](#page-58-1) [\[SWS\\_EthSwt\\_00463\]](#page-58-2) [\[SWS\\_EthSwt\\_00465\]](#page-45-0) [SWS\_EthSwt\_00466] [\[SWS\\_EthSwt\\_00467\]](#page-45-1) [\[SWS\\_EthSwt\\_00469\]](#page-45-2) [\[SWS\\_EthSwt\\_00471\]](#page-46-0) [\[SWS\\_EthSwt\\_00472\]](#page-46-1) [\[SWS\\_EthSwt\\_00475\]](#page-46-2) [\[SWS\\_EthSwt\\_00476\]](#page-47-0) [\[SWS\\_EthSwt\\_00477\]](#page-48-0) [\[SWS\\_EthSwt\\_00478\]](#page-48-1) [\[SWS\\_EthSwt\\_00479\]](#page-48-2) [\[SWS\\_EthSwt\\_00480\]](#page-49-0) [\[SWS\\_EthSwt\\_00481\]](#page-49-1) [\[SWS\\_EthSwt\\_00482\]](#page-49-2) [\[SWS\\_EthSwt\\_00483\]](#page-49-3) [\[SWS\\_EthSwt\\_00484\]](#page-50-0) [\[SWS\\_EthSwt\\_00486\]](#page-50-1) [\[SWS\\_EthSwt\\_00487\]](#page-50-2) [SWS\_EthSwt\_00490] [\[SWS\\_EthSwt\\_00491\]](#page-62-0) [\[SWS\\_EthSwt\\_00492\]](#page-63-0) [\[SWS\\_EthSwt\\_00493\]](#page-63-1)

4

5

325 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Number Heading**

[\[SWS\\_EthSwt\\_00494\]](#page-63-2) [\[SWS\\_EthSwt\\_91124\]](#page-158-1) [\[SWS\\_EthSwt\\_91125\]](#page-159-2) [\[SWS\\_EthSwt\\_91126\]](#page-160-1) [\[SWS\\_EthSwt\\_91127\]](#page-161-1) [\[SWS\\_EthSwt\\_91128\]](#page-162-2) [\[SWS\\_EthSwt\\_91129\]](#page-163-1) [\[SWS\\_EthSwt\\_91130\]](#page-164-1) [\[SWS\\_EthSwt\\_91131\]](#page-165-2) [\[SWS\\_EthSwt\\_91132\]](#page-166-1) [\[SWS\\_EthSwt\\_91133\]](#page-167-1) [\[SWS\\_EthSwt\\_91134\]](#page-168-2) [\[SWS\\_EthSwt\\_91135\]](#page-159-3) [\[SWS\\_EthSwt\\_91136\]](#page-162-3) [\[SWS\\_EthSwt\\_91137\]](#page-165-3) [\[SWS\\_EthSwt\\_91138\]](#page-168-3) [\[SWS\\_EthSwt\\_91139\]](#page-169-1)

[SWS\_EthSwt\_- CONSTR\_00450] [SWS\_EthSwt\_- CONSTR\_00451] [\[SWS\\_EthSwt\\_-](#page-41-0) [CONSTR\\_00452\]](#page-41-0) [\[SWS\\_EthSwt\\_-](#page-41-1) [CONSTR\\_00453\]](#page-41-1) [\[SWS\\_EthSwt\\_-](#page-42-2) [CONSTR\\_00454\]](#page-42-2) [SWS\_EthSwt\_- CONSTR\_00456] [SWS\_EthSwt\_- CONSTR\_00457] [SWS\_EthSwt\_- CONSTR\_00458] [SWS\_EthSwt\_- CONSTR\_00459] [\[SWS\\_EthSwt\\_-](#page-44-1) [CONSTR\\_00464\]](#page-44-1) [\[SWS\\_EthSwt\\_-](#page-45-3) [CONSTR\\_00468\]](#page-45-3) [\[SWS\\_EthSwt\\_-](#page-46-3) [CONSTR\\_00470\]](#page-46-3)

4

**Table A.1: Added Specification Items in R22-11**

5

326 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Number Heading**

<span id="page-325-0"></span>**A.1.2 Changed Specification Items in R22-11**

**Number Heading**

[\[SWS\\_EthSwt\\_00001\]](#page-85-4) [\[SWS\\_EthSwt\\_00002\]](#page-90-2) [\[SWS\\_EthSwt\\_00006\]](#page-98-1) [\[SWS\\_EthSwt\\_00009\]](#page-85-2) [\[SWS\\_EthSwt\\_00018\]](#page-100-1) [\[SWS\\_EthSwt\\_00019\]](#page-100-2) [\[SWS\\_EthSwt\\_00023\]](#page-101-2) [\[SWS\\_EthSwt\\_00025\]](#page-101-3) [\[SWS\\_EthSwt\\_00026\]](#page-102-1) [\[SWS\\_EthSwt\\_00031\]](#page-103-2) [\[SWS\\_EthSwt\\_00032\]](#page-103-3) [\[SWS\\_EthSwt\\_00037\]](#page-106-2) [\[SWS\\_EthSwt\\_00038\]](#page-106-1) [\[SWS\\_EthSwt\\_00044\]](#page-107-2) [\[SWS\\_EthSwt\\_00045\]](#page-107-3) [\[SWS\\_EthSwt\\_00051\]](#page-108-2) [\[SWS\\_EthSwt\\_00052\]](#page-108-3) [\[SWS\\_EthSwt\\_00058\]](#page-130-2) [\[SWS\\_EthSwt\\_00060\]](#page-109-2)

[SWS\_EthSwt\_- CONSTR\_00473] [SWS\_EthSwt\_- CONSTR\_00474] [\[SWS\\_EthSwt\\_-](#page-50-3) [CONSTR\\_00485\]](#page-50-3) [SWS\_EthSwt\_- CONSTR\_00488] [\[SWS\\_EthSwt\\_-](#page-62-2) [CONSTR\\_00489\]](#page-62-2) [SWS\_EthSwt\_- CONSTR\_00495] [SWS\_EthSwt\_- CONSTR\_00496]

4

5

327 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Number Heading**

[\[SWS\\_EthSwt\\_00061\]](#page-38-1) [\[SWS\\_EthSwt\\_00086\]](#page-125-3) [\[SWS\\_EthSwt\\_00087\]](#page-37-0) [\[SWS\\_EthSwt\\_00091\]](#page-125-4) [\[SWS\\_EthSwt\\_00092\]](#page-37-1) [\[SWS\\_EthSwt\\_00098\]](#page-174-3) [\[SWS\\_EthSwt\\_00106\]](#page-114-2) [\[SWS\\_EthSwt\\_00111\]](#page-113-1) [\[SWS\\_EthSwt\\_00114\]](#page-173-3) [\[SWS\\_EthSwt\\_00117\]](#page-176-2) [\[SWS\\_EthSwt\\_00118\]](#page-176-3) [\[SWS\\_EthSwt\\_00123\]](#page-91-4) [\[SWS\\_EthSwt\\_00125\]](#page-128-2) [\[SWS\\_EthSwt\\_00126\]](#page-129-2) [\[SWS\\_EthSwt\\_00127\]](#page-129-3) [\[SWS\\_EthSwt\\_00128\]](#page-129-1) [\[SWS\\_EthSwt\\_00132\]](#page-70-0) [\[SWS\\_EthSwt\\_00133\]](#page-67-0) [\[SWS\\_EthSwt\\_00134\]](#page-53-0) [\[SWS\\_EthSwt\\_00135\]](#page-54-0) [SWS\_EthSwt\_00136] [\[SWS\\_EthSwt\\_00154\]](#page-87-0) [\[SWS\\_EthSwt\\_00156\]](#page-86-0) [\[SWS\\_EthSwt\\_00157\]](#page-86-1) [SWS\_EthSwt\_00162] [\[SWS\\_EthSwt\\_00164\]](#page-85-3) [\[SWS\\_EthSwt\\_00165\]](#page-91-3) [\[SWS\\_EthSwt\\_00172\]](#page-124-2) [\[SWS\\_EthSwt\\_00173\]](#page-124-3) [\[SWS\\_EthSwt\\_00178\]](#page-43-2) [SWS\_EthSwt\_00179] [\[SWS\\_EthSwt\\_00180\]](#page-25-3) [SWS\_EthSwt\_00181] [\[SWS\\_EthSwt\\_00182\]](#page-126-2) [\[SWS\\_EthSwt\\_00183\]](#page-127-2) [\[SWS\\_EthSwt\\_00187\]](#page-127-3) [\[SWS\\_EthSwt\\_00188\]](#page-128-3) [\[SWS\\_EthSwt\\_00193\]](#page-172-2) [\[SWS\\_EthSwt\\_00194\]](#page-172-3)

4

5

328 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Number Heading**

[\[SWS\\_EthSwt\\_00196\]](#page-129-4) [\[SWS\\_EthSwt\\_00197\]](#page-113-2) [\[SWS\\_EthSwt\\_00198\]](#page-115-2) [\[SWS\\_EthSwt\\_00199\]](#page-115-3) [\[SWS\\_EthSwt\\_00203\]](#page-176-4) [\[SWS\\_EthSwt\\_00204\]](#page-177-1) [\[SWS\\_EthSwt\\_00206\]](#page-118-2) [\[SWS\\_EthSwt\\_00211\]](#page-119-2) [\[SWS\\_EthSwt\\_00212\]](#page-119-3) [\[SWS\\_EthSwt\\_00216\]](#page-120-3) [\[SWS\\_EthSwt\\_00217\]](#page-120-2) [\[SWS\\_EthSwt\\_00221\]](#page-121-3) [\[SWS\\_EthSwt\\_00222\]](#page-121-2) [\[SWS\\_EthSwt\\_00226\]](#page-32-4) [\[SWS\\_EthSwt\\_00227\]](#page-92-2) [\[SWS\\_EthSwt\\_00228\]](#page-113-3) [\[SWS\\_EthSwt\\_00231\]](#page-114-3) [\[SWS\\_EthSwt\\_00233\]](#page-43-1) [\[SWS\\_EthSwt\\_00234\]](#page-68-0) [\[SWS\\_EthSwt\\_00235\]](#page-113-4) [\[SWS\\_EthSwt\\_00240\]](#page-81-0) [\[SWS\\_EthSwt\\_00241\]](#page-81-1) [\[SWS\\_EthSwt\\_00242\]](#page-82-3) [\[SWS\\_EthSwt\\_00243\]](#page-82-2) [SWS\_EthSwt\_00245] [\[SWS\\_EthSwt\\_00372\]](#page-116-2) [\[SWS\\_EthSwt\\_00373\]](#page-117-2) [\[SWS\\_EthSwt\\_00378\]](#page-82-4) [\[SWS\\_EthSwt\\_00398\]](#page-101-4) [\[SWS\\_EthSwt\\_00416\]](#page-26-2) [\[SWS\\_EthSwt\\_00417\]](#page-26-3) [\[SWS\\_EthSwt\\_00418\]](#page-27-1) [\[SWS\\_EthSwt\\_00419\]](#page-27-2) [\[SWS\\_EthSwt\\_00420\]](#page-27-3) [\[SWS\\_EthSwt\\_00430\]](#page-156-1) [\[SWS\\_EthSwt\\_00431\]](#page-156-2) [\[SWS\\_EthSwt\\_00434\]](#page-88-6) [\[SWS\\_EthSwt\\_00440\]](#page-104-2) [\[SWS\\_EthSwt\\_91000\]](#page-117-3)

4

5

329 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Number Heading**

[\[SWS\\_EthSwt\\_91001\]](#page-116-3) [\[SWS\\_EthSwt\\_91002\]](#page-92-3) [\[SWS\\_EthSwt\\_91003\]](#page-104-3) [\[SWS\\_EthSwt\\_91004\]](#page-130-4) [\[SWS\\_EthSwt\\_91005\]](#page-131-2) [\[SWS\\_EthSwt\\_91006\]](#page-132-2) [\[SWS\\_EthSwt\\_91007\]](#page-133-2) [\[SWS\\_EthSwt\\_91008\]](#page-134-3) [\[SWS\\_EthSwt\\_91009\]](#page-135-2) [\[SWS\\_EthSwt\\_91010\]](#page-136-2) [\[SWS\\_EthSwt\\_91011\]](#page-151-6) [\[SWS\\_EthSwt\\_91012\]](#page-138-3) [\[SWS\\_EthSwt\\_91013\]](#page-138-4) [\[SWS\\_EthSwt\\_91014\]](#page-139-2) [\[SWS\\_EthSwt\\_91015\]](#page-140-3) [\[SWS\\_EthSwt\\_91016\]](#page-141-3) [\[SWS\\_EthSwt\\_91017\]](#page-93-1) [\[SWS\\_EthSwt\\_91018\]](#page-142-3) [\[SWS\\_EthSwt\\_91019\]](#page-144-3) [\[SWS\\_EthSwt\\_91020\]](#page-95-2) [\[SWS\\_EthSwt\\_91021\]](#page-146-3) [\[SWS\\_EthSwt\\_91022\]](#page-147-3) [\[SWS\\_EthSwt\\_91023\]](#page-149-3) [\[SWS\\_EthSwt\\_91024\]](#page-150-3) [\[SWS\\_EthSwt\\_91025\]](#page-151-2) [\[SWS\\_EthSwt\\_91028\]](#page-137-2) [\[SWS\\_EthSwt\\_91029\]](#page-148-3) [\[SWS\\_EthSwt\\_91030\]](#page-153-2) [\[SWS\\_EthSwt\\_91031\]](#page-154-2) [\[SWS\\_EthSwt\\_91032\]](#page-177-2) [\[SWS\\_EthSwt\\_91033\]](#page-95-5) [\[SWS\\_EthSwt\\_91034\]](#page-145-5) [\[SWS\\_EthSwt\\_91035\]](#page-96-4) [\[SWS\\_EthSwt\\_91036\]](#page-97-3) [\[SWS\\_EthSwt\\_91037\]](#page-96-5) [\[SWS\\_EthSwt\\_91038\]](#page-157-3) [\[SWS\\_EthSwt\\_91039\]](#page-157-4) [\[SWS\\_EthSwt\\_91040\]](#page-105-3) [\[SWS\\_EthSwt\\_91050\]](#page-156-4)

4

**Table A.2: Changed Specification Items in R22-11**

<span id="page-329-4"></span>**A.2 Traceable item history of this document according to**

5

330 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Number Heading**

<span id="page-329-0"></span>**A.1.3 Deleted Specification Items in R22-11**

<span id="page-329-1"></span>**A.1.4 Added Constraints in R22-11**

<span id="page-329-2"></span>**A.1.5 Changed Constraints in R22-11**

<span id="page-329-3"></span>**A.1.6 Deleted Constraints in R22-11**

**AUTOSAR Release R23-11**

<span id="page-329-5"></span>**A.2.1 Added Specification Items in R23-11**

**Number Heading**

[\[SWS\\_EthSwt\\_00163\]](#page-38-2) [\[SWS\\_EthSwt\\_00450\]](#page-53-1) [SWS\_EthSwt\_00451] [SWS\_EthSwt\_00456] [SWS\_EthSwt\_00459] [\[SWS\\_EthSwt\\_00500\]](#page-30-0) [SWS\_EthSwt\_00501]

[\[SWS\\_EthSwt\\_91104\]](#page-173-7) [\[SWS\\_EthSwt\\_91123\]](#page-155-2)

none

none

none

none

4

[\[SWS\\_EthSwt\\_91041\]](#page-171-1) Definition of API function EthSwt\_SetStreamHandleIdxConfiguration [\[SWS\\_EthSwt\\_91042\]](#page-170-2) Definition of API function EthSwt\_GetStreamHandleIdxStatistics

**Table A.3: Added Specification Items in R23-11**

5

331 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

[\[SWS\\_EthSwt\\_91043\]](#page-170-3) Definition of API function EthSwt\_ExtractStreamHandleIdx

[\[SWS\\_EthSwt\\_00002\]](#page-90-2) Definition of imported datatypes of module EthSwt

<span id="page-330-0"></span>**A.2.2 Changed Specification Items in R23-11**

**Number Heading**

[\[SWS\\_EthSwt\\_00016\]](#page-99-1) [\[SWS\\_EthSwt\\_00133\]](#page-67-0) [SWS\_EthSwt\_00179] [SWS\_EthSwt\_00455] [\[SWS\\_EthSwt\\_00465\]](#page-45-0) [\[SWS\\_EthSwt\\_00467\]](#page-45-1) [\[SWS\\_EthSwt\\_00469\]](#page-45-2) [\[SWS\\_EthSwt\\_00471\]](#page-46-0) [\[SWS\\_EthSwt\\_00472\]](#page-46-1) [\[SWS\\_EthSwt\\_00475\]](#page-46-2) [\[SWS\\_EthSwt\\_00476\]](#page-47-0)

**Number Heading**

[\[SWS\\_EthSwt\\_00502\]](#page-31-0) [\[SWS\\_EthSwt\\_00503\]](#page-32-2) [\[SWS\\_EthSwt\\_00504\]](#page-32-3) [\[SWS\\_EthSwt\\_00601\]](#page-52-0) [\[SWS\\_EthSwt\\_00602\]](#page-59-0) [\[SWS\\_EthSwt\\_00604\]](#page-60-0) [\[SWS\\_EthSwt\\_00605\]](#page-60-1) [\[SWS\\_EthSwt\\_00606\]](#page-61-0) [\[SWS\\_EthSwt\\_00607\]](#page-61-1) [\[SWS\\_EthSwt\\_00608\]](#page-62-1) [\[SWS\\_EthSwt\\_00609\]](#page-64-1) [\[SWS\\_EthSwt\\_00610\]](#page-51-1) [\[SWS\\_EthSwt\\_00611\]](#page-42-0) [\[SWS\\_EthSwt\\_00612\]](#page-42-1) [\[SWS\\_EthSwt\\_00613\]](#page-71-0) [\[SWS\\_EthSwt\\_00614\]](#page-43-3)

4

**Table A.4: Changed Specification Items in R23-11**

**Table A.5: Deleted Specification Items in R23-11**

**Table A.6: Added Constraints in R23-11**

5

332 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Number Heading**

**Number Heading**

<span id="page-331-1"></span>**A.2.4 Added Constraints in R23-11**

<span id="page-331-2"></span>**A.2.5 Changed Constraints in R23-11**

**Number Heading**

**Number Heading**

[\[SWS\\_-](#page-59-1) [EthSwt\\_-](#page-59-1) [CONSTR\\_-](#page-59-1) [00602\]](#page-59-1) [\[SWS\\_-](#page-60-2) [EthSwt\\_-](#page-60-2) [CONSTR\\_-](#page-60-2) [00603\]](#page-60-2)

[\[SWS\\_-](#page-41-1) [EthSwt\\_-](#page-41-1) [CONSTR\\_-](#page-41-1) [00453\]](#page-41-1)

<span id="page-331-0"></span>**A.2.3 Deleted Specification Items in R23-11**

[\[SWS\\_EthSwt\\_00478\]](#page-48-1) [\[SWS\\_EthSwt\\_00493\]](#page-63-1)

[SWS\_EthSwt\_00136] [SWS\_EthSwt\_00162] [SWS\_EthSwt\_00181] [SWS\_EthSwt\_00466] [SWS\_EthSwt\_00490]

4

**Table A.7: Changed Constraints in R23-11**

5

333 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Number Heading**

<span id="page-332-0"></span>**A.2.6 Deleted Constraints in R23-11**

**Number Heading**

[SWS\_- EthSwt\_- CONSTR\_- 00450] [SWS\_- EthSwt\_- CONSTR\_- 00451] [SWS\_- EthSwt\_- CONSTR\_- 00456] [SWS\_- EthSwt\_- CONSTR\_- 00458] [SWS\_- EthSwt\_- CONSTR\_- 00459] [SWS\_- EthSwt\_- CONSTR\_- 00473]

[\[SWS\\_-](#page-42-2) [EthSwt\\_-](#page-42-2) [CONSTR\\_-](#page-42-2) [00454\]](#page-42-2) [\[SWS\\_-](#page-44-1) [EthSwt\\_-](#page-44-1) [CONSTR\\_-](#page-44-1) [00464\]](#page-44-1) [\[SWS\\_-](#page-45-3) [EthSwt\\_-](#page-45-3) [CONSTR\\_-](#page-45-3) [00468\]](#page-45-3)

4

**Table A.8: Deleted Constraints in R23-11**

<span id="page-333-0"></span>**A.3 Traceable item history of this document according to**

Definition of EcucParamConfContainerDef EthSwtStreamFilter

Definition of EcucStringParamDef EthSwtStreamFilterStreamMacId

Definition of EcucIntegerParamDef EthSwtStreamFilterStreamUniqueId

Definition of EcucEnumerationParamDef EthSwtMacAddressLearningMode

Definition of EcucBooleanParamDef EthSwtGetPortMacAddrVlanApi

Definition of EcucReferenceDef EthSwtVlanMembershipRef

Definition of EcucIntegerParamDef EthSwtPortInterPacketGap

5

334 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Definition of EcucParamConfContainerDef EthSwtUnknownMacDest

Definition of EcucReferenceDef EthSwtDestPortsForUnknownUnicastMac

Definition of EcucReferenceDef EthSwtDestPortsForUnknownMulticastMac

**AUTOSAR Release R24-11**

<span id="page-333-1"></span>**A.3.1 Added Specification Items in R24-11**

IEEE1722StreamId

AddressConfig

DestAddressRef

DestAddressRef

**Number Heading**

[\[ECUC\\_EthSwt\\_-](#page-314-6)

[\[ECUC\\_EthSwt\\_-](#page-315-1)

[\[ECUC\\_EthSwt\\_-](#page-315-3)

[\[ECUC\\_EthSwt\\_-](#page-192-2)

[\[ECUC\\_EthSwt\\_-](#page-213-5)

[\[ECUC\\_EthSwt\\_-](#page-221-3)

[\[ECUC\\_EthSwt\\_-](#page-247-1)

[\[ECUC\\_EthSwt\\_-](#page-316-4)

[\[ECUC\\_EthSwt\\_-](#page-317-1)

[\[ECUC\\_EthSwt\\_-](#page-316-3)

[00232\]](#page-314-6)

[00233\]](#page-315-1)

[00234\]](#page-315-3)

[00235\]](#page-192-2)

[00236\]](#page-213-5)

[00237\]](#page-221-3)

[00238\]](#page-247-1)

[00239\]](#page-316-4)

[00240\]](#page-317-1)

[00241\]](#page-316-3)

**Number Heading**

[SWS\_- EthSwt\_- CONSTR\_- 00474] [SWS\_- EthSwt\_- CONSTR\_- 00488] [SWS\_- EthSwt\_- CONSTR\_- 00496]

4

Definition of EcucBooleanParamDef EthSwtReadMmdApi

Definition of EcucBooleanParamDef EthSwtWriteMmdApi

Definition of EcucReferenceDef EthSwtDestVlanForUnknownMacDest

Definition of EcucIntegerParamDef EthSwtUsedInternalPriorityUpperValue

Definition of EcucParamConfContainerDef EthSwtPortPriorityToTrafficClass

Definition of EcucIntegerParamDef EthSwtUsedTrafficClassUpperValue

Definition of EcucIntegerParamDef EthSwtPortDefaultTrafficClass

Definition of EcucIntegerParamDef EthSwtPortPriorityToTrafficClass

Definition of EcucIntegerParamDef EthSwtPortPriorityToTrafficClass

Definition of EcucParamConfContainerDef EthSwtPortEgressQueue

Definition of EcucBooleanParamDef EthSwtFramePreemptionEnable

Definition of EcucParamConfContainerDef EthSwtPortIngressVlan

Definition of EcucParamConfContainerDef EthSwtPortIngressVlan

Definition of EcucIntegerParamDef EthSwtIngressVlanId

[\[SWS\\_EthSwt\\_00448\]](#page-109-3) Behaviour if [EthSwtMacAddressLearningMode](#page-213-0) is set to [IVL](#page-213-2)

[\[SWS\\_EthSwt\\_00512\]](#page-111-0) Behaviour if [EthSwtMacAddressLearningMode](#page-213-0) is set to [SVL](#page-213-1)

[\[SWS\\_EthSwt\\_00449\]](#page-110-2) Behaviour if given MAC-address is available at exactly one Ethernet port [\[SWS\\_EthSwt\\_00511\]](#page-110-3) Behaviour if given MAC-address is available at multiple Ethernet ports

5

335 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Definition of EcucIntegerParamDef EthSwtTranslatedVlanId

Definition of EcucIntegerParamDef EthSwtETSConfigAvailableBandwidthIn

Definition of EcucIntegerParamDef EthSwtETSConfigAvailableBandwidthIn

Definition of EcucEnumerationParamDef EthSwtTrafficClassToPreemption

**Number Heading**

AddressRef

Assignment

Percent

WeightValue

StatusAssignment

TranslationTable

[\[SWS\\_EthSwt\\_00444\]](#page-34-0) SVL MAC address learning mode [\[SWS\\_EthSwt\\_00445\]](#page-34-1) IVL MAC address learning mode

TranslationTableEntry

AssignmentPriority

AssignmentTrafficClass

TransmissionSelectionETSConfig

[\[ECUC\\_EthSwt\\_-](#page-317-3)

[\[ECUC\\_EthSwt\\_-](#page-200-2)

[\[ECUC\\_EthSwt\\_-](#page-206-4)

[\[ECUC\\_EthSwt\\_-](#page-214-2)

[\[ECUC\\_EthSwt\\_-](#page-214-3)

[\[ECUC\\_EthSwt\\_-](#page-255-2)

[\[ECUC\\_EthSwt\\_-](#page-259-2)

[\[ECUC\\_EthSwt\\_-](#page-260-2)

[\[ECUC\\_EthSwt\\_-](#page-260-3)

[\[ECUC\\_EthSwt\\_-](#page-273-2)

[\[ECUC\\_EthSwt\\_-](#page-274-2)

[\[ECUC\\_EthSwt\\_-](#page-274-3)

[\[ECUC\\_EthSwt\\_-](#page-246-1)

[\[ECUC\\_EthSwt\\_-](#page-268-5)

[\[ECUC\\_EthSwt\\_-](#page-281-3)

[\[ECUC\\_EthSwt\\_-](#page-282-3)

[\[ECUC\\_EthSwt\\_-](#page-283-2)

[\[ECUC\\_EthSwt\\_-](#page-283-3)

[00242\]](#page-317-3)

[00243\]](#page-200-2)

[00244\]](#page-206-4)

[00245\]](#page-214-2)

[00246\]](#page-214-3)

[00247\]](#page-255-2)

[00248\]](#page-259-2)

[00249\]](#page-260-2)

[00250\]](#page-260-3)

[00251\]](#page-273-2)

[00252\]](#page-274-2)

[00253\]](#page-274-3)

[00254\]](#page-246-1)

[00255\]](#page-268-5)

[00256\]](#page-281-3)

[00257\]](#page-282-3)

[00258\]](#page-283-2)

[00259\]](#page-283-3)

4

VLAN-ID is set to value in a range from 1 to 4095

VLAN-ID is set to a value greater than 4095

[\[SWS\\_EthSwt\\_00518\]](#page-112-4) Behaviour if Ethernet switch port bit map exceeds uint32 data type

VLAN-ID is set to 0

[\[SWS\\_EthSwt\\_00517\]](#page-112-3) Behaviour for creation of Ethernet switch port bit map

[\[SWS\\_EthSwt\\_00516\]](#page-112-2) Creation of Ethernet switch port bit map

[\[SWS\\_EthSwt\\_00519\]](#page-112-0) compile configuration for API

[\[SWS\\_EthSwt\\_00524\]](#page-31-1) Triggering stream statistics readout

[\[SWS\\_EthSwt\\_00539\]](#page-72-0) Scheduling with strict priority

[\[SWS\\_EthSwt\\_00550\]](#page-78-1) Definition of bit time

[\[SWS\\_EthSwt\\_00555\]](#page-54-1) Translating VLAN IDs

[\[SWS\\_EthSwt\\_00525\]](#page-31-2) Concatenating stream statistics for buckets [\[SWS\\_EthSwt\\_00526\]](#page-31-3) Indicating the availability of stream statistics

[\[SWS\\_EthSwt\\_00535\]](#page-67-1) Determine traffic class for an Ethernet frame

[\[SWS\\_EthSwt\\_00540\]](#page-72-1) Scheduling with enhandced traffic shaping

configured in percent

[\[SWS\\_EthSwt\\_00554\]](#page-80-2) Use regenerated priority value as VLAN-priority

opportunity

[\[SWS\\_EthSwt\\_00556\]](#page-54-2) Wildcard for VLAN ID translation [\[SWS\\_EthSwt\\_00557\]](#page-54-3) Only one wildcard entry allowed

[\[SWS\\_EthSwt\\_00537\]](#page-67-2) Enqueue Ethernet frames to the matching egress port queue

[\[SWS\\_EthSwt\\_00541\]](#page-72-2) Dequeueing Ethernet frames with strict priority scheduling [\[SWS\\_EthSwt\\_00542\]](#page-73-0) Emission opportunity suspension with strict priority scheduling [\[SWS\\_EthSwt\\_00543\]](#page-74-0) Emission opportunity suspension with enhanced traffic shaping

[\[SWS\\_EthSwt\\_00520\]](#page-56-2) Broadcast destination [\[SWS\\_EthSwt\\_00521\]](#page-56-3) Unicast destination [\[SWS\\_EthSwt\\_00522\]](#page-57-1) Multicast destination [\[SWS\\_EthSwt\\_00523\]](#page-57-2) Processing or dropping

[\[SWS\\_EthSwt\\_00531\]](#page-64-2) IPV as priority

[\[SWS\\_EthSwt\\_00547\]](#page-77-0)

[\[SWS\\_EthSwt\\_00548\]](#page-77-1)

[\[SWS\\_EthSwt\\_00549\]](#page-78-0)

[\[SWS\\_EthSwt\\_00551\]](#page-78-2)

[\[SWS\\_EthSwt\\_00553\]](#page-79-0)

Behaviour if [EthSwtMacAddressLearningMode](#page-213-0) is set to [IVL](#page-213-2) and

Behaviour if [EthSwtMacAddressLearningMode](#page-213-0) is set to [IVL](#page-213-2) and

Behaviour if [EthSwtMacAddressLearningMode](#page-213-0) is set to [IVL](#page-213-2) and

Determination of egress port queue emission with available bandwidth

Tolerance of egress port queue emission within the defined measurement

Determination of egress port queue emission with available bandwidth

Utilization of all neighboring egress port queues with a resumed emission

Amount of Ethernet frames within one emission portion if available bandwidth is configured in weights as amount of Ethernet frames

interval if available bandwidth is configured in percent is used

configured in weights as amount of Ethernet frames

5

336 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Number Heading**

[\[SWS\\_EthSwt\\_00513\]](#page-111-1)

[\[SWS\\_EthSwt\\_00514\]](#page-111-2)

[\[SWS\\_EthSwt\\_00515\]](#page-112-1)

4

**Table A.9: Added Specification Items in R24-11**

Definition of EcucParamConfContainerDef EthSwtConfig

Definition of EcucParamConfContainerDef EthSwtGeneral

Definition of EcucParamConfContainerDef EthSwtPortEgress

Definition of EcucParamConfContainerDef EthSwtPortIngress

Definition of EcucEnumerationParamDef EthSwtPortSchedulerAlgorithm

Definition of EcucEnumerationParamDef EthSwtPortPhysicalLayerType

Definition of EcucEnumerationParamDef EthSwtPortMacLayerSpeed

Definition of EcucParamConfContainerDef EthSwtStreamFilterRule

Definition of EcucParamConfContainerDef EthSwtPortQueue

5

337 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Definition of EcucIntegerParamDef EthSwtPortQueueTrafficClass

Definition of EcucParamConfContainerDef EthSwtPortEgressQueue

Definition of EcucParamConfContainerDef EthSwtMacForwardingTable

Definition of EcucParamConfContainerDef EthSwtPort

**Number Heading**

**Number Heading**

[\[ECUC\\_EthSwt\\_-](#page-210-2)

[\[ECUC\\_EthSwt\\_-](#page-184-2)

[\[ECUC\\_EthSwt\\_-](#page-245-2)

[\[ECUC\\_EthSwt\\_-](#page-254-2)

[\[ECUC\\_EthSwt\\_-](#page-276-5)

[\[ECUC\\_EthSwt\\_-](#page-261-3)

[\[ECUC\\_EthSwt\\_-](#page-249-1)

[\[ECUC\\_EthSwt\\_-](#page-247-3)

[\[ECUC\\_EthSwt\\_-](#page-301-4)

[\[ECUC\\_EthSwt\\_-](#page-266-4)

[\[ECUC\\_EthSwt\\_-](#page-268-4)

[\[ECUC\\_EthSwt\\_-](#page-269-2)

[\[ECUC\\_EthSwt\\_-](#page-219-4)

[00001\]](#page-210-2)

[00003\]](#page-184-2)

[00005\]](#page-245-2)

[00007\]](#page-254-2)

[00014\]](#page-276-5)

[00018\]](#page-261-3)

[00054\]](#page-249-1)

[00114\]](#page-247-3)

[00141\]](#page-301-4)

[00182\]](#page-266-4)

[00185\]](#page-268-4)

[00186\]](#page-269-2)

[00205\]](#page-219-4)

[\[SWS\\_EthSwt\\_00558\]](#page-55-0) Wildcard match operation

[\[SWS\\_EthSwt\\_00560\]](#page-122-2) EthSwt\_ReadMmd functionality

[\[SWS\\_EthSwt\\_00562\]](#page-123-2) EthSwt\_WriteMmd functionality

<span id="page-336-0"></span>**A.3.2 Changed Specification Items in R24-11**

Assignment

TransmissionSelection

[\[SWS\\_EthSwt\\_00561\]](#page-122-3) Configuring EthSwt\_ReadMmd availability

[\[SWS\\_EthSwt\\_00563\]](#page-123-3) Configuring EthSwt\_WriteMmd availability

[\[SWS\\_EthSwt\\_91052\]](#page-122-4) Definition of API function EthSwt\_ReadMmd [\[SWS\\_EthSwt\\_91053\]](#page-123-4) Definition of API function EthSwt\_WriteMmd

[\[SWS\\_EthSwt\\_91051\]](#page-110-4) Definition of API function EthSwt\_GetPortMacAddrVlan

4

[\[SWS\\_EthSwt\\_00098\]](#page-174-3) Definition of optional interfaces requested by module EthSwt

[\[SWS\\_EthSwt\\_91134\]](#page-168-2) Definition of API function EthSwt\_MacSecGetMacSecStatistics

Notification

<span id="page-337-0"></span>**A.3.3 Deleted Specification Items in R24-11**

[\[SWS\\_EthSwt\\_91135\]](#page-159-3) Definition of callback function EthSwt\_MacSecUpdateSecYNotification [\[SWS\\_EthSwt\\_91136\]](#page-162-3) Definition of callback function EthSwt\_MacSecAddTxSaNotification [\[SWS\\_EthSwt\\_91137\]](#page-165-3) Definition of callback function EthSwt\_MacSecAddRxSaNotification

**Table A.10: Changed Specification Items in R24-11**

00015] Definition of EcucIntegerParamDef EthSwtPortIngressVlanModification

00023] Definition of EcucIntegerParamDef EthSwtPortTrafficClassAssignment

EthSwtPortPriorityTrafficClassAssignmentRegeneratedPriority

EthSwtPortOutboundVlanPriorityAssignmentRegeneratedPriority

EthSwtPortOutboundVlanPriorityAssignmentOutboundVlanPriority

EthSwtPortPriorityTrafficClassAssignmentTrafficClass

Definition of EcucParamConfContainerDef EthSwtPortPriorityTrafficClassAssignment

Definition of EcucParamConfContainerDef EthSwtPortOutboundVlanPriorityAssignment

00181] Definition of EcucStringParamDef EthSwtStreamFilterIEEE1722StreamId

5

338 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Definition of EcucIntegerParamDef

Definition of EcucIntegerParamDef

Definition of EcucIntegerParamDef

Definition of EcucIntegerParamDef

Definition of callback function EthSwt\_MacSecGetMacSecStatistics

**Number Heading**

[\[SWS\\_EthSwt\\_00502\]](#page-31-0) [\[SWS\\_EthSwt\\_00602\]](#page-59-0) [\[SWS\\_EthSwt\\_00604\]](#page-60-0)

[\[SWS\\_EthSwt\\_91138\]](#page-168-3)

[ECUC\_EthSwt\_-

[ECUC\_EthSwt\_-

[ECUC\_EthSwt\_-

[ECUC\_EthSwt\_-

[ECUC\_EthSwt\_-

[ECUC\_EthSwt\_-

[ECUC\_EthSwt\_-

[ECUC\_EthSwt\_-

[ECUC\_EthSwt\_-

[SWS\_EthSwt\_00179] [SWS\_EthSwt\_00245] [SWS\_EthSwt\_00451] [SWS\_EthSwt\_00455] [SWS\_EthSwt\_00456] [SWS\_EthSwt\_00459]

00027]

00028]

00029]

00138]

00192]

00193]

**Number Heading**

4

**Table A.11: Deleted Specification Items in R24-11**

SVL predefined MAC address configuration

IVL predefined MAC address configuration

Frame preemption enabling per [EthSwtPort](#page-245-1)

Ethernet switch hardware support for frame preemption

Frame preemption status classification of preemptable Ethernet frames on egress

Frame preemption status classification of express Ethernet frames on egress per

Value of priority to traffic class assignment should respect configured limitations

Value of traffic class assignment should respect configured limitations

5

339 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Number Heading**

<span id="page-338-0"></span>**A.3.4 Added Constraints in R24-11**

per traffic class

traffic class

[SWS\_EthSwt\_00460] [SWS\_EthSwt\_00501]

**Number Heading**

[\[SWS\\_-](#page-34-2) [EthSwt\\_-](#page-34-2) [CONSTR\\_-](#page-34-2) [00446\]](#page-34-2)

[\[SWS\\_-](#page-34-3) [EthSwt\\_-](#page-34-3) [CONSTR\\_-](#page-34-3) [00447\]](#page-34-3)

[\[SWS\\_-](#page-28-2) [EthSwt\\_-](#page-28-2) [CONSTR\\_-](#page-28-2) [00527\]](#page-28-2)

[\[SWS\\_-](#page-29-1) [EthSwt\\_-](#page-29-1) [CONSTR\\_-](#page-29-1) [00528\]](#page-29-1)

[\[SWS\\_-](#page-29-2) [EthSwt\\_-](#page-29-2) [CONSTR\\_-](#page-29-2) [00529\]](#page-29-2)

[\[SWS\\_-](#page-29-3) [EthSwt\\_-](#page-29-3) [CONSTR\\_-](#page-29-3) [00530\]](#page-29-3)

[\[SWS\\_-](#page-65-0) [EthSwt\\_-](#page-65-0) [CONSTR\\_-](#page-65-0) [00532\]](#page-65-0)

[\[SWS\\_-](#page-65-1) [EthSwt\\_-](#page-65-1) [CONSTR\\_-](#page-65-1) [00533\]](#page-65-1)

4

Egress configuration constraint for scheduling with enhanced traffic shaping

Neighboring egress port queues need the same variant of availability bandwidth

Enhanded traffic shaping require at least two egress port queues

Constraint for configuration of available bandwidth in percent

**Table A.12: Added Constraints in R24-11**

5

340 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

Availability of a default traffic class per [EthSwtPortEgress](#page-254-1)

Traffic class to egress port queue assignment

Definition of neighboring egress port queues

**Number Heading**

[\[SWS\\_-](#page-65-2) [EthSwt\\_-](#page-65-2) [CONSTR\\_-](#page-65-2) [00534\]](#page-65-2)

[\[SWS\\_-](#page-67-3) [EthSwt\\_-](#page-67-3) [CONSTR\\_-](#page-67-3) [00536\]](#page-67-3)

[\[SWS\\_-](#page-71-1) [EthSwt\\_-](#page-71-1) [CONSTR\\_-](#page-71-1) [00538\]](#page-71-1)

[\[SWS\\_-](#page-75-0) [EthSwt\\_-](#page-75-0) [CONSTR\\_-](#page-75-0) [00544\]](#page-75-0)

[\[SWS\\_-](#page-75-1) [EthSwt\\_-](#page-75-1) [CONSTR\\_-](#page-75-1) [00545\]](#page-75-1)

[\[SWS\\_-](#page-76-0) [EthSwt\\_-](#page-76-0) [CONSTR\\_-](#page-76-0) [00546\]](#page-76-0)

[\[SWS\\_-](#page-79-1) [EthSwt\\_-](#page-79-1) [CONSTR\\_-](#page-79-1) [00552\]](#page-79-1)

none

[SWS\_- EthSwt\_- CONSTR\_- 00413]

configuration

<span id="page-339-0"></span>**A.3.5 Changed Constraints in R24-11**

<span id="page-339-1"></span>**A.3.6 Deleted Constraints in R24-11**

**Number Heading**

4

**Table A.13: Deleted Constraints in R24-11**

341 of 341 Document ID 656: AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

**Number Heading**

[SWS\_- EthSwt\_- CONSTR\_- 00457] [SWS\_- EthSwt\_- CONSTR\_- 00495]