• Remodel EthSwtPort MAC address

EthSwtMgmtInfoIndicationTimeout

• Support for Ethernet wake on data

• Modified description of return values in EthSwt\_StoreConfiguration, EthSwt\_ResetConfiguration

Swt\_DeletePortMirrorConfiguration, EthSwt\_PortLinkStateRequest, EthSwt\_GetMaxFIFOBufferFillLevel

and VLAN definition • Implemented MACSec • Implemented Derterministic Communication with TSN

related requirements

• Updated the types for ReTaggingVlanId and DoubleTaggingVlanId • Fix service IDs for Eth-

• Editorial changes

1 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

• Removed

line

• Added 10BASE-T1S support • Clarified return values and development errors

**Document Title** Specification of Ethernet Switch Driver

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 656

• Possibility to explicitly request or release Ethernet link state added • Replace usage of EthTrcv\_ModeType

• Support for 2500 MBit/s Ethernet

• Fix Ethernet Hardware Initialization • Changed Document Status from

• Clarified Port Mirroring concepts. • Introduced timeout for ARL table

• Added counter synchronization for

• minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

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

2 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

• Introduced configuration of minimum

statistic by List pointer; reorganized interfaces to read HW-statistics.

Ethernet switch delays for Global

• Add / update elements to describe MAC interface and physical interface

• Added Possibility to switch off ports and switch instances according to

• Introduced interfaces for verification

policers on ingress side

double tagged frames

buffer size for FIFOS

with the Eth\_ModeType

connection

entries

parameter

Final to published

cascaded switches

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

• minor corrections / clarifications /

• Initial Release

3 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

editorial changes; For details please refer to the ChangeDocumentation

2015-07-31 4.2.2

2014-10-31 4.2.1

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-9-0) 10

[2 Acronyms and abbreviations](#page-10-0) 11

[3 Related documentation](#page-11-0) 12

[4 Constraints and assumptions](#page-13-0) 14

[5 Dependencies to other modules](#page-14-0) 15

[6 Requirements Tracing](#page-15-0) 16

[7 Functional specification](#page-22-0) 23

[7.1 Ethernet BSW stack](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.1.1 Indexing scheme](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.1.2 Ethernet Switch Port Mirroring](#page-23-1) . . . . . . . . . . . . . . . . . 24 [7.1.3 State Handling](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.1.4 Handling of cable diagnostic](#page-25-0) . . . . . . . . . . . . . . . . . . 26 [7.1.5 Functional Description](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . 26 [7.1.5.1 Learning Phase at Start-up](#page-25-2) . . . . . . . . . . . . . . 26 [7.1.5.2 Frame forwarding process](#page-29-0) . . . . . . . . . . . . . . . 30 [7.1.5.3 Ingress filtering](#page-31-0) . . . . . . . . . . . . . . . . . . . . . 32 [7.1.5.4 Frame filtering](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . 40 [7.1.5.5 Egress filtering](#page-40-0) . . . . . . . . . . . . . . . . . . . . . 41 [7.1.5.6 Stream identification, per-stream filtering and policing](#page-40-1) 41 [7.1.5.7 Transmission selection algorithm](#page-47-0) . . . . . . . . . . . 48 [7.1.5.8 Switch Management support](#page-51-0) . . . . . . . . . . . . . 52 [7.1.5.9 Global Time support](#page-52-0) . . . . . . . . . . . . . . . . . . 53

[7.1.5.10 Counter synchronization of Ethernet switches which](#page-52-1)

[7.2 Error Classifications](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [7.2.1 Development Errors](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . 56 [7.2.2 Runtime Errors](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [7.2.3 Transient Faults](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . . . . 58 [7.2.4 Production Errors](#page-57-2) . . . . . . . . . . . . . . . . . . . . . . . . 58 [7.2.5 Extended Production Errors](#page-57-3) . . . . . . . . . . . . . . . . . . . 58

[8 API specification](#page-59-0) 60

5 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

[7.1.5.11 Verification of Configuration](#page-53-0) . . . . . . . . . . . . . . 54 [7.1.5.12 Testing and Diagnostic of Switch Ports](#page-54-0) . . . . . . . . 55 [7.1.5.13 Low Power Mode Support](#page-54-1) . . . . . . . . . . . . . . . 55

[are connected via uplink ports](#page-52-1) . . . . . . . . . . . . . 53

[3.1 Input documents & related standards and norms](#page-11-1) . . . . . . . . . . . . 12 [3.2 Related specification](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[4.1 Limitations](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 Applicability to car domains](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14

**Contents**

[8.1 Imported types](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [8.2 Type definitions](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [8.2.1 EthSwt\\_StateType](#page-60-1) . . . . . . . . . . . . . . . . . . . . . . . . 61 [8.2.2 EthSwt\\_ConfigType](#page-60-2) . . . . . . . . . . . . . . . . . . . . . . . 61 [8.2.3 EthSwt\\_MacLearningType](#page-61-0) . . . . . . . . . . . . . . . . . . . 62 [8.2.4 EthSwt\\_MgmtInfoType](#page-61-1) . . . . . . . . . . . . . . . . . . . . . 62 [8.2.5 EthSwt\\_PortMirrorCfgType](#page-61-2) . . . . . . . . . . . . . . . . . . . 62 [8.2.6 EthSwt\\_PortMirrorStateType](#page-63-0) . . . . . . . . . . . . . . . . . . 64 [8.2.7 EthSwt\\_ReturnType](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . 64 [8.2.8 EthSwt\\_MgmtOwner](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . 65 [8.2.9 EthSwt\\_Mgmt\\_ObjectType](#page-64-1) . . . . . . . . . . . . . . . . . . . 65 [8.2.10 EthSwt\\_MgmtObjectValidType](#page-65-0) . . . . . . . . . . . . . . . . . 66 [8.3 Function definitions](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [8.3.1 EthSwt\\_Init](#page-65-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [8.3.2 EthSwt\\_SetSwitchPortMode](#page-67-0) . . . . . . . . . . . . . . . . . . 68 [8.3.3 EthSwt\\_GetSwitchPortMode](#page-68-0) . . . . . . . . . . . . . . . . . . 69 [8.3.4 EthSwt\\_StartSwitchPortAutoNegotiation](#page-69-0) . . . . . . . . . . . . 70 [8.3.5 EthSwt\\_CheckWakeup](#page-70-0) . . . . . . . . . . . . . . . . . . . . . 71 [8.3.6 EthSwt\\_GetSwitchPortWakeupReason](#page-70-1) . . . . . . . . . . . . 71 [8.3.7 EthSwt\\_GetLinkState](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . 72 [8.3.8 EthSwt\\_GetBaudRate](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . 73 [8.3.9 EthSwt\\_GetDuplexMode](#page-73-0) . . . . . . . . . . . . . . . . . . . . 74 [8.3.10 EthSwt\\_GetPortMacAddr](#page-74-0) . . . . . . . . . . . . . . . . . . . . 75 [8.3.11 EthSwt\\_GetArlTable](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . 76 [8.3.12 EthSwt\\_GetCounterValues](#page-76-0) . . . . . . . . . . . . . . . . . . . 77 [8.3.13 EthSwt\\_GetRxStats](#page-76-1) . . . . . . . . . . . . . . . . . . . . . . . 77 [8.3.14 EthSwt\\_GetTxStats](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . 78 [8.3.15 EthSwt\\_GetTxErrorCounterValues](#page-78-0) . . . . . . . . . . . . . . . 79 [8.3.16 EthSwt\\_GetSwitchReg](#page-78-1) . . . . . . . . . . . . . . . . . . . . . 79 [8.3.17 EthSwt\\_SetSwitchReg](#page-79-0) . . . . . . . . . . . . . . . . . . . . . 80 [8.3.18 EthSwt\\_ReadTrcvRegister](#page-80-0) . . . . . . . . . . . . . . . . . . . 81 [8.3.19 EthSwt\\_WriteTrcvRegister](#page-81-0) . . . . . . . . . . . . . . . . . . . 82 [8.3.20 EthSwt\\_EnableVlan](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . 82 [8.3.21 EthSwt\\_StoreConfiguration](#page-82-0) . . . . . . . . . . . . . . . . . . . 83 [8.3.22 EthSwt\\_ResetConfiguration](#page-83-0) . . . . . . . . . . . . . . . . . . . 84 [8.3.23 EthSwt\\_SetMacLearningMode](#page-84-0) . . . . . . . . . . . . . . . . . 85 [8.3.24 EthSwt\\_GetMacLearningMode](#page-85-0) . . . . . . . . . . . . . . . . . 86 [8.3.25 EthSwt\\_NvmSingleBlockCallback](#page-85-1) . . . . . . . . . . . . . . . 86 [8.3.26 EthSwt\\_GetVersionInfo](#page-86-0) . . . . . . . . . . . . . . . . . . . . . 87 [8.3.27 EthSwt\\_EthRxProcessFrame](#page-87-0) . . . . . . . . . . . . . . . . . . 88 [8.3.28 EthSwt\\_EthRxFinishedIndication](#page-88-0) . . . . . . . . . . . . . . . . 89 [8.3.29 EthSwt\\_EthTxPrepareFrame](#page-88-1) . . . . . . . . . . . . . . . . . . 89 [8.3.30 EthSwt\\_EthTxAdaptBufferLength](#page-89-0) . . . . . . . . . . . . . . . 90 [8.3.31 EthSwt\\_SetMgmtInfo](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . 91 [8.3.32 EthSwt\\_EthTxProcessFrame](#page-90-1) . . . . . . . . . . . . . . . . . . 91 [8.3.33 EthSwt\\_EthTxFinishedIndication](#page-91-0) . . . . . . . . . . . . . . . . 92

6 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

[8.3.34 EthSwt\\_PortEnableTimeStamp](#page-92-0) . . . . . . . . . . . . . . . . . 93 [8.3.35 EthSwt\\_VerifyConfig](#page-92-1) . . . . . . . . . . . . . . . . . . . . . . . 93 [8.3.36 EthSwt\\_SetForwardingMode](#page-93-0) . . . . . . . . . . . . . . . . . . 94 [8.3.37 EthSwt\\_GetPortSignalQuality](#page-94-0) . . . . . . . . . . . . . . . . . . 95 [8.3.38 EthSwt\\_GetPortIdentifier](#page-94-1) . . . . . . . . . . . . . . . . . . . . 95 [8.3.39 EthSwt\\_GetSwitchIdentifier](#page-95-0) . . . . . . . . . . . . . . . . . . . 96 [8.3.40 EthSwt\\_WritePortMirrorConfiguration](#page-96-0) . . . . . . . . . . . . . 97 [8.3.41 EthSwt\\_ReadPortMirrorConfiguration](#page-97-0) . . . . . . . . . . . . . 98 [8.3.42 EthSwt\\_DeletePortMirrorConfiguration](#page-98-0) . . . . . . . . . . . . 99 [8.3.43 EthSwt\\_GetPortMirrorState](#page-99-0) . . . . . . . . . . . . . . . . . . . 100 [8.3.44 EthSwt\\_SetPortMirrorState](#page-100-0) . . . . . . . . . . . . . . . . . . . 101 [8.3.45 EthSwt\\_SetPortTestMode](#page-100-1) . . . . . . . . . . . . . . . . . . . . 101 [8.3.46 EthSwt\\_SetPortLoopbackMode](#page-101-0) . . . . . . . . . . . . . . . . 102 [8.3.47 EthSwt\\_SetPortTxMode](#page-102-0) . . . . . . . . . . . . . . . . . . . . . 103 [8.3.48 EthSwt\\_RunPortCableDiagnostic](#page-103-0) . . . . . . . . . . . . . . . 104 [8.3.49 EthSwt\\_GetPortCableDiagnosticsResult](#page-103-1) . . . . . . . . . . . 104 [8.3.50 EthSwt\\_GetCfgDataRaw](#page-104-0) . . . . . . . . . . . . . . . . . . . . 105 [8.3.51 EthSwt\\_GetCfgDataInfo](#page-105-0) . . . . . . . . . . . . . . . . . . . . . 106 [8.3.52 EthSwt\\_PortLinkStateRequest](#page-106-0) . . . . . . . . . . . . . . . . . 107 [8.3.53 EthSwt\\_GetMaxFIFOBufferFillLevel](#page-106-1) . . . . . . . . . . . . . . 107 [8.3.54 EthSwt\\_GetRxMgmtObject](#page-107-0) . . . . . . . . . . . . . . . . . . . 108 [8.3.55 EthSwt\\_GetTxMgmtObject](#page-108-0) . . . . . . . . . . . . . . . . . . . 109 [8.3.56 EthSwt\\_MacSecUpdateSecY](#page-108-1) . . . . . . . . . . . . . . . . . . 109 [8.3.57 EthSwt\\_MacSecUpdateSecYNotification](#page-109-0) . . . . . . . . . . . 110 [8.3.58 EthSwt\\_MacSecInitRxSc](#page-110-0) . . . . . . . . . . . . . . . . . . . . 111 [8.3.59 EthSwt\\_MacSecResetRxSc](#page-110-1) . . . . . . . . . . . . . . . . . . 111 [8.3.60 EthSwt\\_MacSecAddTxSa](#page-111-0) . . . . . . . . . . . . . . . . . . . . 112 [8.3.61 EthSwt\\_MacSecAddTxSaNotification](#page-112-0) . . . . . . . . . . . . . 113 [8.3.62 EthSwt\\_MacSecUpdateTxSa](#page-112-1) . . . . . . . . . . . . . . . . . . 113 [8.3.63 EthSwt\\_MacSecDeleteTxSa](#page-113-0) . . . . . . . . . . . . . . . . . . 114 [8.3.64 EthSwt\\_MacSecAddRxSa](#page-114-0) . . . . . . . . . . . . . . . . . . . 115 [8.3.65 EthSwt\\_MacSecAddRxSaNotification](#page-114-1) . . . . . . . . . . . . . 115 [8.3.66 EthSwt\\_MacSecUpdateRxSa](#page-115-0) . . . . . . . . . . . . . . . . . . 116 [8.3.67 EthSwt\\_MacSecDeleteRxSa](#page-116-0) . . . . . . . . . . . . . . . . . . 117 [8.3.68 EthSwt\\_MacSecGetTxSaNextPn](#page-116-1) . . . . . . . . . . . . . . . . 117 [8.3.69 EthSwt\\_MacSecGetMacSecStats](#page-117-0) . . . . . . . . . . . . . . . 118 [8.3.70 EthSwt\\_MacSecGetMacSecStatsNotification](#page-117-1) . . . . . . . . . 118 [8.3.71 EthSwt\\_MacSecSetControlledPortEnabled](#page-118-0) . . . . . . . . . . 119 [8.4 Callback notifications](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 120 [8.4.1 EthSwtPersistentConfigurationResultCallback](#page-119-1) . . . . . . . . 120 [8.5 Scheduled functions](#page-119-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 120 [8.5.1 EthSwt\\_MainFunction](#page-119-3) . . . . . . . . . . . . . . . . . . . . . . 120 [8.5.2 EthSwt\\_BackgroundTask](#page-120-0) . . . . . . . . . . . . . . . . . . . . 121 [8.6 Expected interfaces](#page-120-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 121 [8.6.1 Mandatory Interfaces](#page-120-2) . . . . . . . . . . . . . . . . . . . . . . 121 [8.6.2 Optional Interfaces](#page-120-3) . . . . . . . . . . . . . . . . . . . . . . . . 121

7 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

[8.6.3 Configurable interfaces](#page-121-0) . . . . . . . . . . . . . . . . . . . . . 122 [8.6.3.1 <EthSwtLinkDownCallout>](#page-122-0) . . . . . . . . . . . . . . 123 [8.6.3.2 <EthSwtLinkUpCallout>](#page-122-1) . . . . . . . . . . . . . . . . 123 [8.6.3.3 <GetCfgDataRawDone>](#page-123-0) . . . . . . . . . . . . . . . . 124

[8.7 Service Interfaces](#page-123-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 124

[9.1 Switch Management support](#page-125-0) . . . . . . . . . . . . . . . . . . . . . . . . 126

[10.1 Containers and configuration parameters](#page-127-1) . . . . . . . . . . . . . . . . . 128 [10.1.1 EthSwt](#page-127-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 128 [10.1.2 EthSwtConfig](#page-129-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 130 [10.1.3 EthSwtDemEventParameterRefs](#page-132-0) . . . . . . . . . . . . . . . . 133 [10.1.4 EthSwtNvm](#page-133-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 134 [10.1.5 EthSwtPort](#page-134-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 135 [10.1.6 EthSwtPortEgress](#page-141-0) . . . . . . . . . . . . . . . . . . . . . . . . 142 [10.1.7 EthSwtPortEgressScheduler](#page-144-0) . . . . . . . . . . . . . . . . . . 145 [10.1.8 EthSwtPortEgressSchedulerPredecessor](#page-144-1) . . . . . . . . . . . 145 [10.1.9 EthSwtPortFifo](#page-145-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 146 [10.1.10 EthSwtPortQueue](#page-147-0) . . . . . . . . . . . . . . . . . . . . . . . . 148 [10.1.11 EthSwtPortEgressQueueTransmissionSelection](#page-148-0) . . . . . . . 149 [10.1.12 EthSwtPortEgressQueueTransmissionSelectionCBSConfig](#page-149-0) . 150 [10.1.13 EthSwtPortShaper](#page-151-0) . . . . . . . . . . . . . . . . . . . . . . . . 152 [10.1.14 EthSwtPortIngress](#page-152-0) . . . . . . . . . . . . . . . . . . . . . . . . 153 [10.1.15 EthSwtPortIngressScheduler](#page-156-0) . . . . . . . . . . . . . . . . . . 157 [10.1.16 EthSwtPortATSSchedulerGroup](#page-157-0) . . . . . . . . . . . . . . . . 158 [10.1.17 EthSwtPortOutboundVlanPriorityAssignment](#page-157-1) . . . . . . . . . 158 [10.1.18 EthSwtPortPolicer](#page-159-0) . . . . . . . . . . . . . . . . . . . . . . . . 160 [10.1.19 EthSwtPriorityRegeneration](#page-161-0) . . . . . . . . . . . . . . . . . . . 162 [10.1.20 EthSwtPriorityTrafficClassAssignment](#page-162-0) . . . . . . . . . . . . . 163 [10.1.21 EthSwtSpi](#page-163-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 164 [10.1.22 EthSwtSpiSequence](#page-163-1) . . . . . . . . . . . . . . . . . . . . . . . 164 [10.1.23 EthSwtStreamIdentification](#page-165-0) . . . . . . . . . . . . . . . . . . . 166 [10.1.24 EthSwtPSFP](#page-168-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 169 [10.1.25 EthSwtFlowMetering](#page-169-0) . . . . . . . . . . . . . . . . . . . . . . . 170 [10.1.26 EthSwtStreamGate](#page-171-0) . . . . . . . . . . . . . . . . . . . . . . . 172 [10.1.27 EthSwtPortATSScheduler](#page-172-0) . . . . . . . . . . . . . . . . . . . . 173 [10.1.28 EthSwtStreamFilterAction](#page-174-0) . . . . . . . . . . . . . . . . . . . . 175 [10.1.29 EthSwtStreamFilterActionDestinationPortModification](#page-175-0) . . . . 176 [10.1.30 EthSwtStreamFilterActionVlanModification](#page-177-0) . . . . . . . . . . 178 [10.1.31 EthSwtStreamFilterRule](#page-177-1) . . . . . . . . . . . . . . . . . . . . . 178 [10.1.32 EthSwtStreamFilterIPDestAddress](#page-181-0) . . . . . . . . . . . . . . . 182 [10.1.33 EthSwtStreamFilterIPSrcAddress](#page-182-0) . . . . . . . . . . . . . . . 183 [10.1.34 EthSwtStreamFilterMACDestAddress](#page-183-0) . . . . . . . . . . . . . 184 [10.1.35 EthSwtStreamFilterMACSrcAddress](#page-184-0) . . . . . . . . . . . . . . 185 [10.1.36 EthSwtStreamFilterTcpDestPort](#page-185-0) . . . . . . . . . . . . . . . . 186

[9 Sequence diagrams](#page-124-0) 125

[10 Configuration specification](#page-127-0) 128

8 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

[10.1.37 EthSwtStreamFilterTcpSrcPort](#page-186-0) . . . . . . . . . . . . . . . . . 187 [10.1.38 EthSwtStreamFilterUdpDestPort](#page-187-0) . . . . . . . . . . . . . . . . 188 [10.1.39 EthSwtStreamFilterUdpSrcPort](#page-188-0) . . . . . . . . . . . . . . . . . 189 [10.1.40 EthSwtMacForwardingTable](#page-189-0) . . . . . . . . . . . . . . . . . . 190 [10.1.41 EthSwtVlanMembership](#page-190-0) . . . . . . . . . . . . . . . . . . . . . 191 [10.1.42 EthSwtVlanMembershipPortRefEntry](#page-190-1) . . . . . . . . . . . . . 191 [10.1.43 EthSwtGeneral](#page-192-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 193 [10.2 Constraints](#page-211-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 212

9 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-9-0"></span>**1 Introduction and functional overview**

This indicates the main task of the Ethernet Switch Driver:

a configuration parameter of the Ethernet Interface.

done via the Ethernet Driver [\[4\]](#page-11-6) or the SPI driver [\[5\]](#page-11-7).

to the Communication Hardware Abstraction.

technology in a uniform manner.

In the AUTOSAR Layered Software Architecture [\[1\]](#page-11-3), the Ethernet Switch Driver belongs

Provide to the upper layers (e.g. Ethernet Interface [\[2\]](#page-11-4)) a hardware independent interface comprising a switch with several ports. This interface shall be uniform for all Ethernet switches. Thus, the upper layers may access the underlying communication

A single Ethernet Switch Driver module supports only one type of switch hardware. The Ethernet physical layer ports are configured by the Ethernet Transceiver Driver[\[3\]](#page-11-5). The Ethernet Switch Driver's prefix generates a unique namespace. The Ethernet Interface can access different Ethernet controller types using different Ethernet Switch Drivers using this prefix. The decision which driver to use to access a particular transceiver is

[Figure](#page-9-1) [1.1](#page-9-1) depicts the lower part of the Ethernet stack. Accesses via an SPI- and MII/MDIO-Hardware-Interface for switch specific configuration or functions are directly

<span id="page-9-1"></span>**Figure 1.1: Ethernet Switch Driver in layer architecture**

10 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

provided by Ethernet controllers to access Ethernet

<span id="page-10-0"></span>**2 Acronyms and abbreviations**

Abbreviation / Acronym: Description:

DEM Diagnostic Event Manager module EcuM ECU State Manager module

MDIO Management Data Input/Output

OA TC10 Open Alliance TC10 specification (see [\[7\]](#page-11-9))

sary].

The glossary below includes acronyms and abbreviations and terms relevant to the Network Management Interface module that are not included in the [\[6,](#page-11-8) AUTOSAR glos-

Eth Ethernet Controller Driver (AUTOSAR BSW module) EthIf Ethernet Interface (AUTOSAR BSW module)

EthTrcv Ethernet Transceiver Driver (AUTOSAR BSW module) MII Media Independent Interface (standardized interface

11 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

transceivers)

<span id="page-11-0"></span>**3 Related documentation**

<span id="page-11-3"></span>[1] Layered Software Architecture

<span id="page-11-4"></span>[2] Specification of Ethernet Interface

<span id="page-11-6"></span>[4] Specification of Ethernet Driver

AUTOSAR\_TR\_Glossary

<span id="page-11-8"></span>[6] Glossary

AUTOSAR\_SWS\_EthernetDriver

<span id="page-11-7"></span>[5] Specification of SPI Handler/Driver AUTOSAR\_SWS\_SPIHandlerDriver

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SRS\_BSWGeneral

Bridges and Bridged Networks <https://ieeexplore.ieee.org/>

<span id="page-11-15"></span>[13] Specification of NVRAM Manager

<span id="page-11-2"></span>**3.2 Related specification**

AUTOSAR\_SWS\_NVRAMManager

which is also valid for Ethernet Switch Driver.

AUTOSAR\_SRS\_Ethernet

AUTOSAR\_SWS\_EthernetInterface

<span id="page-11-5"></span>[3] Specification of Ethernet Transceiver Driver AUTOSAR\_SWS\_EthernetTransceiverDriver

<span id="page-11-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-11-9"></span>[7] OPEN Sleep/Wake-up Specification for Automotive Ethernet <http://www.opensig.org/Automotive-Ethernet-Specifications/>

<span id="page-11-13"></span>[11] IEEE 802.1Q-2018 - IEEE Standard for Local and Metropolitan Area Network -

AUTOSAR provides a General Specification on Basic Software [\[8,](#page-11-10) SWS\_BSWGeneral]

12 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-11-10"></span>[8] General Specification of Basic Software Modules

<span id="page-11-11"></span>[9] Requirements on Ethernet Support in AUTOSAR

<span id="page-11-12"></span>[10] General Requirements on Basic Software Modules

<span id="page-11-14"></span>[12] Specification of Time Synchronization over Ethernet AUTOSAR\_SWS\_TimeSyncOverEthernet

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Thus, the specifications [SWS\_BSWGeneral] [\[8\]](#page-11-10), SRS\_Ethernet [\[9\]](#page-11-11) shall be consid-

13 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

ered as additional and required specification for Ethernet Switch Driver.

<span id="page-13-0"></span>**4 Constraints and assumptions**

The execution must not be pre-empted by itself.

MAC-addresses is supported.

<span id="page-13-2"></span>**4.2 Applicability to car domains**

use cases, i.e. for low data rates.

The switch driver does not support the following features:

The Ethernet Switch Driver module is only able to handle a single thread of execution.

The implementation is limited to 10Mbit/s, 100MBit/s and 1000Mbit/s Ethernet and

Depending on the Ethernet hardware, it may become necessary that implementations deviate from API specifications in respect to the asynchronous/synchronous behavior.

• MAC-based Ingress Filtering: No filtering options for Ethernet frames based on

The Ethernet BSW stack is intended to be used wherever high data rates are required but no hard real-time is required. Of course, it can also be used for less-demanding

14 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

transceivers connected via (gigabit) Media Independent Interface (xMII).

External MACPHY connected over SPI will not be supported by a switch.

<span id="page-13-1"></span>**4.1 Limitations**

<span id="page-14-0"></span>**5 Dependencies to other modules**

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

15 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

In case of an SPI interface access to SPI module is necessary.

[\[SWS\\_EthSwt\\_00131\]](#page-23-2)

[\[SWS\\_EthSwt\\_00006\]](#page-65-3) [\[SWS\\_EthSwt\\_00007\]](#page-66-0) [\[SWS\\_EthSwt\\_00008\]](#page-66-1) [\[SWS\\_EthSwt\\_00011\]](#page-66-2)

[\[SWS\\_EthSwt\\_00099\]](#page-23-3) [\[SWS\\_EthSwt\\_00130\]](#page-23-4)

[\[SWS\\_EthSwt\\_00099\]](#page-23-3) [\[SWS\\_EthSwt\\_00130\]](#page-23-4)

[\[SWS\\_EthSwt\\_00022\]](#page-68-1) [\[SWS\\_EthSwt\\_00029\]](#page-69-1) [\[SWS\\_EthSwt\\_00035\]](#page-69-2) [\[SWS\\_EthSwt\\_00042\]](#page-72-1) [\[SWS\\_EthSwt\\_00049\]](#page-73-1) [\[SWS\\_EthSwt\\_00056\]](#page-74-1) [\[SWS\\_EthSwt\\_00058\]](#page-86-1) [\[SWS\\_EthSwt\\_00090\]](#page-83-1) [\[SWS\\_EthSwt\\_00095\]](#page-84-1) [\[SWS\\_EthSwt\\_00124\]](#page-87-1) [\[SWS\\_EthSwt\\_00129\]](#page-86-2) [\[SWS\\_EthSwt\\_00177\]](#page-82-1) [\[SWS\\_EthSwt\\_00186\]](#page-84-2) [\[SWS\\_EthSwt\\_00191\]](#page-85-2) [\[SWS\\_EthSwt\\_00202\]](#page-77-1) [\[SWS\\_EthSwt\\_00210\]](#page-79-1) [\[SWS\\_EthSwt\\_00215\]](#page-80-1) [\[SWS\\_EthSwt\\_00220\]](#page-80-2) [\[SWS\\_EthSwt\\_00225\]](#page-81-2) [\[SWS\\_EthSwt\\_00229\]](#page-75-1) [\[SWS\\_EthSwt\\_00230\]](#page-74-2) [\[SWS\\_EthSwt\\_00240\]](#page-51-1) [\[SWS\\_EthSwt\\_00243\]](#page-52-2) [\[SWS\\_EthSwt\\_00249\]](#page-88-2)

<span id="page-15-0"></span>**6 Requirements Tracing**

<span id="page-15-3"></span>**[SRS\_BSW\_00003]** All software modules shall

information

<span id="page-15-5"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall

<span id="page-15-1"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software

<span id="page-15-2"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software

<span id="page-15-4"></span>**[SRS\_BSW\_00171]** Optional functionality of a

The following tables reference the requirements specified in [\[9\]](#page-11-11) as well as [\[10\]](#page-11-12) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

hardware in a separate initialization function

shall provide a hardware

Basic-SW component that is not required in the ECU shall be configurable at pre-compile-time

16 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

abstraction layer

provide version and identification

be able to initialize variables and

shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

[\[SWS\\_EthSwt\\_00253\]](#page-88-3) [\[SWS\\_EthSwt\\_00257\]](#page-89-1) [\[SWS\\_EthSwt\\_00261\]](#page-89-2) [\[SWS\\_EthSwt\\_00264\]](#page-90-2) [\[SWS\\_EthSwt\\_00268\]](#page-91-1) [\[SWS\\_EthSwt\\_00273\]](#page-91-2) [\[SWS\\_EthSwt\\_00287\]](#page-93-1) [\[SWS\\_EthSwt\\_00291\]](#page-93-2) [\[SWS\\_EthSwt\\_00297\]](#page-94-2) [\[SWS\\_EthSwt\\_00303\]](#page-95-1) [\[SWS\\_EthSwt\\_00308\]](#page-96-1) [\[SWS\\_EthSwt\\_00312\]](#page-97-1) [\[SWS\\_EthSwt\\_00317\]](#page-98-1) [\[SWS\\_EthSwt\\_00322\]](#page-99-1) [\[SWS\\_EthSwt\\_00327\]](#page-100-2) [\[SWS\\_EthSwt\\_00332\]](#page-101-1) [\[SWS\\_EthSwt\\_00338\]](#page-102-1) [\[SWS\\_EthSwt\\_00344\]](#page-102-2) [\[SWS\\_EthSwt\\_00350\]](#page-104-1) [\[SWS\\_EthSwt\\_00362\]](#page-77-2) [\[SWS\\_EthSwt\\_00370\]](#page-78-2) [\[SWS\\_EthSwt\\_00379\]](#page-92-2) [\[SWS\\_EthSwt\\_00403\]](#page-104-2) [\[SWS\\_EthSwt\\_00405\]](#page-105-1) [\[SWS\\_EthSwt\\_00427\]](#page-99-2) [\[SWS\\_EthSwt\\_00432\]](#page-107-1) [\[SWS\\_EthSwt\\_00441\]](#page-70-2) [\[SWS\\_EthSwt\\_00443\]](#page-71-1)

[\[SWS\\_EthSwt\\_00009\]](#page-55-2) [\[SWS\\_EthSwt\\_00154\]](#page-57-4) [\[SWS\\_EthSwt\\_00156\]](#page-56-0) [\[SWS\\_EthSwt\\_00157\]](#page-56-1) [\[SWS\\_EthSwt\\_00180\]](#page-23-5)

[\[SWS\\_EthSwt\\_00131\]](#page-23-2)

[\[SWS\\_EthSwt\\_00386\]](#page-56-2) [\[SWS\\_EthSwt\\_00387\]](#page-56-3) [\[SWS\\_EthSwt\\_00389\]](#page-56-4) [\[SWS\\_EthSwt\\_00390\]](#page-56-5) [\[SWS\\_EthSwt\\_00391\]](#page-56-6) [\[SWS\\_EthSwt\\_00392\]](#page-56-7) [\[SWS\\_EthSwt\\_00393\]](#page-56-8)

[\[SWS\\_EthSwt\\_00009\]](#page-55-2) [\[SWS\\_EthSwt\\_00128\]](#page-86-3) [\[SWS\\_EthSwt\\_00154\]](#page-57-4) [\[SWS\\_EthSwt\\_00156\]](#page-56-0) [\[SWS\\_EthSwt\\_00157\]](#page-56-1) [\[SWS\\_EthSwt\\_00164\]](#page-55-3) [\[SWS\\_EthSwt\\_00180\]](#page-23-5)

[\[SWS\\_EthSwt\\_00098\]](#page-121-1)

**Requirement Description Satisfied by**

<span id="page-16-0"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-16-2"></span>**[SRS\_BSW\_00347]** A Naming seperation of different

be in place

<span id="page-16-3"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

errors.

<span id="page-16-1"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

API

<span id="page-16-4"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall

Modules shall check passed API

instances of BSW drivers shall

Modules shall not return specific development error codes via the

17 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

parameters for validity

Modules shall allow the enabling/disabling of detection and reporting of development

report wake-up reasons

[\[SWS\\_EthSwt\\_00113\]](#page-57-5) [\[SWS\\_EthSwt\\_00395\]](#page-58-0)

[\[SWS\\_EthSwt\\_00016\]](#page-66-3) [\[SWS\\_EthSwt\\_00164\]](#page-55-3)

[\[SWS\\_EthSwt\\_00165\]](#page-60-3)

[\[SWS\\_EthSwt\\_00123\]](#page-60-4)

[\[SWS\\_EthSwt\\_00120\]](#page-23-6) [\[SWS\\_EthSwt\\_00154\]](#page-57-4) [\[SWS\\_EthSwt\\_00156\]](#page-56-0) [\[SWS\\_EthSwt\\_00157\]](#page-56-1) [\[SWS\\_EthSwt\\_00180\]](#page-23-5)

[\[SWS\\_EthSwt\\_00114\]](#page-119-4) [\[SWS\\_EthSwt\\_00115\]](#page-119-5)

[\[SWS\\_EthSwt\\_00032\]](#page-69-4) [\[SWS\\_EthSwt\\_00060\]](#page-74-3) [\[SWS\\_EthSwt\\_00061\]](#page-74-4) [\[SWS\\_EthSwt\\_00086\]](#page-82-2) [\[SWS\\_EthSwt\\_00087\]](#page-82-3) [\[SWS\\_EthSwt\\_00091\]](#page-83-2) [\[SWS\\_EthSwt\\_00092\]](#page-83-3) [\[SWS\\_EthSwt\\_00098\]](#page-121-1) [\[SWS\\_EthSwt\\_00111\]](#page-75-2) [\[SWS\\_EthSwt\\_00117\]](#page-122-2) [\[SWS\\_EthSwt\\_00118\]](#page-122-3) [\[SWS\\_EthSwt\\_00125\]](#page-85-3) [\[SWS\\_EthSwt\\_00126\]](#page-86-4) [\[SWS\\_EthSwt\\_00127\]](#page-86-5) [\[SWS\\_EthSwt\\_00136\]](#page-28-0) [\[SWS\\_EthSwt\\_00162\]](#page-28-1) [\[SWS\\_EthSwt\\_00181\]](#page-28-2) [\[SWS\\_EthSwt\\_00182\]](#page-84-3) [\[SWS\\_EthSwt\\_00183\]](#page-84-4) [\[SWS\\_EthSwt\\_00187\]](#page-85-4) [\[SWS\\_EthSwt\\_00188\]](#page-85-5) [\[SWS\\_EthSwt\\_00193\]](#page-119-6) [\[SWS\\_EthSwt\\_00194\]](#page-119-7)

**Requirement Description Satisfied by**

specifications shall list all configuration parameter

if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW

instances of BSW modules shall

only allowed to be called from task bodies provided by the

<span id="page-17-1"></span>**[SRS\_Eth\_00087]** Semi-Static Auto-Configuration [\[SWS\\_EthSwt\\_00031\]](#page-69-3)

18 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

detecting an error

dependencies

module is called

BSW Scheduler

<span id="page-17-4"></span>**[SRS\_BSW\_00406]** A static status variable denoting

<span id="page-17-0"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

be done

<span id="page-17-6"></span>**[SRS\_BSW\_00433]** Main processing functions are

<span id="page-17-3"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-17-5"></span>**[SRS\_BSW\_00395]** The Basic Software Module

<span id="page-17-2"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_EthSwt\\_00001\]](#page-55-4)

configuration and conditions for

[\[SWS\\_EthSwt\\_00196\]](#page-86-6) [\[SWS\\_EthSwt\\_00197\]](#page-75-3) [\[SWS\\_EthSwt\\_00203\]](#page-122-4) [\[SWS\\_EthSwt\\_00204\]](#page-123-2) [\[SWS\\_EthSwt\\_00226\]](#page-25-3) [\[SWS\\_EthSwt\\_00227\]](#page-61-3) [\[SWS\\_EthSwt\\_00228\]](#page-75-4) [\[SWS\\_EthSwt\\_00235\]](#page-75-5)

[\[SWS\\_EthSwt\\_00442\]](#page-71-2) [\[SWS\\_EthSwt\\_91040\]](#page-70-3)

[\[SWS\\_EthSwt\\_00134\]](#page-33-0) [\[SWS\\_EthSwt\\_00172\]](#page-81-3) [\[SWS\\_EthSwt\\_00173\]](#page-82-4) [\[SWS\\_EthSwt\\_00233\]](#page-35-0) [\[SWS\\_EthSwt\\_00491\]](#page-46-0) [\[SWS\\_EthSwt\\_00492\]](#page-46-1) [\[SWS\\_EthSwt\\_00493\]](#page-47-1) [\[SWS\\_EthSwt\\_00494\]](#page-47-2)

[\[SWS\\_EthSwt\\_00018\]](#page-67-1) [\[SWS\\_EthSwt\\_00019\]](#page-67-2) [\[SWS\\_EthSwt\\_00023\]](#page-68-2) [\[SWS\\_EthSwt\\_00025\]](#page-68-3) [\[SWS\\_EthSwt\\_00026\]](#page-68-4) [\[SWS\\_EthSwt\\_00038\]](#page-72-2) [\[SWS\\_EthSwt\\_00044\]](#page-72-3) [\[SWS\\_EthSwt\\_00045\]](#page-73-2) [\[SWS\\_EthSwt\\_00051\]](#page-73-3) [\[SWS\\_EthSwt\\_00052\]](#page-73-4) [\[SWS\\_EthSwt\\_00098\]](#page-121-1) [\[SWS\\_EthSwt\\_00154\]](#page-57-4) [\[SWS\\_EthSwt\\_00156\]](#page-56-0) [\[SWS\\_EthSwt\\_00157\]](#page-56-1) [\[SWS\\_EthSwt\\_00164\]](#page-55-3) [\[SWS\\_EthSwt\\_00217\]](#page-80-3) [\[SWS\\_EthSwt\\_00222\]](#page-81-4) [\[SWS\\_EthSwt\\_00398\]](#page-67-3) [\[SWS\\_EthSwt\\_00440\]](#page-70-4) [\[SWS\\_EthSwt\\_91003\]](#page-70-5)

[\[SWS\\_EthSwt\\_00037\]](#page-71-3) [\[SWS\\_EthSwt\\_00038\]](#page-72-2) [\[SWS\\_EthSwt\\_00098\]](#page-121-1) [\[SWS\\_EthSwt\\_00117\]](#page-122-2) [\[SWS\\_EthSwt\\_00118\]](#page-122-3) [\[SWS\\_EthSwt\\_00154\]](#page-57-4) [\[SWS\\_EthSwt\\_00203\]](#page-122-4) [\[SWS\\_EthSwt\\_00204\]](#page-123-2) [\[SWS\\_EthSwt\\_00430\]](#page-107-2) [\[SWS\\_EthSwt\\_00431\]](#page-107-3)

19 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

[\[SWS\\_EthSwt\\_CONSTR\\_00450\]](#page-33-1)

**Requirement Description Satisfied by**

shall support access to the wake

underlying EthTrcv module(s)

<span id="page-18-3"></span>**[SRS\_Eth\_00107]** The Ethernet Transceiver Driver

<span id="page-18-0"></span>**[SRS\_Eth\_00114]** Ethernet Switch Filtering and Policing

<span id="page-18-1"></span>**[SRS\_Eth\_00118]** Transparent interface to

<span id="page-18-2"></span>**[SRS\_Eth\_00119]** Access to hardware status of ports

up reason.

[\[SWS\\_EthSwt\\_00098\]](#page-121-1) [\[SWS\\_EthSwt\\_00206\]](#page-78-3) [\[SWS\\_EthSwt\\_00207\]](#page-79-2) [\[SWS\\_EthSwt\\_00211\]](#page-79-3) [\[SWS\\_EthSwt\\_00212\]](#page-79-4) [\[SWS\\_EthSwt\\_00216\]](#page-80-4) [\[SWS\\_EthSwt\\_00217\]](#page-80-3) [\[SWS\\_EthSwt\\_00221\]](#page-81-5) [\[SWS\\_EthSwt\\_00222\]](#page-81-4)

[\[SWS\\_EthSwt\\_00133\]](#page-48-0) [\[SWS\\_EthSwt\\_00134\]](#page-33-0) [\[SWS\\_EthSwt\\_00135\]](#page-33-2) [\[SWS\\_EthSwt\\_00172\]](#page-81-3) [\[SWS\\_EthSwt\\_00173\]](#page-82-4) [\[SWS\\_EthSwt\\_00178\]](#page-38-0) [\[SWS\\_EthSwt\\_00179\]](#page-37-0) [\[SWS\\_EthSwt\\_00234\]](#page-49-0) [\[SWS\\_EthSwt\\_00460\]](#page-39-1) [\[SWS\\_EthSwt\\_00461\]](#page-39-2)

[\[SWS\\_EthSwt\\_CONSTR\\_00450\]](#page-33-1) [\[SWS\\_EthSwt\\_CONSTR\\_00451\]](#page-33-3) [\[SWS\\_EthSwt\\_CONSTR\\_00452\]](#page-34-0) [\[SWS\\_EthSwt\\_CONSTR\\_00453\]](#page-34-1) [\[SWS\\_EthSwt\\_CONSTR\\_00454\]](#page-34-2) [\[SWS\\_EthSwt\\_CONSTR\\_00456\]](#page-37-1) [\[SWS\\_EthSwt\\_CONSTR\\_00457\]](#page-38-1) [\[SWS\\_EthSwt\\_CONSTR\\_00458\]](#page-38-2) [\[SWS\\_EthSwt\\_CONSTR\\_00459\]](#page-39-3) [\[SWS\\_EthSwt\\_CONSTR\\_00495\]](#page-49-1) [\[SWS\\_EthSwt\\_CONSTR\\_00496\]](#page-51-3)

[\[SWS\\_EthSwt\\_00086\]](#page-82-2) [\[SWS\\_EthSwt\\_00087\]](#page-82-3) [\[SWS\\_EthSwt\\_00091\]](#page-83-2) [\[SWS\\_EthSwt\\_00092\]](#page-83-3) [\[SWS\\_EthSwt\\_00098\]](#page-121-1) [\[SWS\\_EthSwt\\_00125\]](#page-85-3) [\[SWS\\_EthSwt\\_00126\]](#page-86-4) [\[SWS\\_EthSwt\\_00127\]](#page-86-5) [\[SWS\\_EthSwt\\_00136\]](#page-28-0) [\[SWS\\_EthSwt\\_00182\]](#page-84-3) [\[SWS\\_EthSwt\\_00183\]](#page-84-4) [\[SWS\\_EthSwt\\_00192\]](#page-121-2) [\[SWS\\_EthSwt\\_00193\]](#page-119-6) [\[SWS\\_EthSwt\\_00194\]](#page-119-7) [\[SWS\\_EthSwt\\_00196\]](#page-86-6)

**Requirement Description Satisfied by**

<span id="page-19-1"></span>**[SRS\_Eth\_00121]** Configuration of forwarding rules [\[SWS\\_EthSwt\\_00132\]](#page-51-2)

<span id="page-19-2"></span>**[SRS\_Eth\_00120]** Hardware access via MII and/or SPI

<span id="page-19-0"></span>**[SRS\_Eth\_00122]** Persistent storage of

configurations

20 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

[\[SWS\\_EthSwt\\_00293\]](#page-94-3) [\[SWS\\_EthSwt\\_00299\]](#page-95-2) [\[SWS\\_EthSwt\\_00305\]](#page-96-2) [\[SWS\\_EthSwt\\_00309\]](#page-97-2) [\[SWS\\_EthSwt\\_00313\]](#page-98-2) [\[SWS\\_EthSwt\\_00318\]](#page-99-3) [\[SWS\\_EthSwt\\_00323\]](#page-100-3) [\[SWS\\_EthSwt\\_00328\]](#page-101-2) [\[SWS\\_EthSwt\\_00334\]](#page-102-3) [\[SWS\\_EthSwt\\_00340\]](#page-102-4) [\[SWS\\_EthSwt\\_00346\]](#page-104-3) [\[SWS\\_EthSwt\\_00416\]](#page-24-1) [\[SWS\\_EthSwt\\_00417\]](#page-24-2) [\[SWS\\_EthSwt\\_00418\]](#page-24-3) [\[SWS\\_EthSwt\\_00419\]](#page-24-4) [\[SWS\\_EthSwt\\_00420\]](#page-24-5) [\[SWS\\_EthSwt\\_00421\]](#page-66-4) [\[SWS\\_EthSwt\\_00422\]](#page-66-5) [\[SWS\\_EthSwt\\_00424\]](#page-97-3) [\[SWS\\_EthSwt\\_00425\]](#page-98-3) [\[SWS\\_EthSwt\\_00426\]](#page-98-4) [\[SWS\\_EthSwt\\_91014\]](#page-94-4) [\[SWS\\_EthSwt\\_91015\]](#page-94-5) [\[SWS\\_EthSwt\\_91016\]](#page-95-3) [\[SWS\\_EthSwt\\_91017\]](#page-61-4) [\[SWS\\_EthSwt\\_91018\]](#page-96-3) [\[SWS\\_EthSwt\\_91019\]](#page-97-4) [\[SWS\\_EthSwt\\_91020\]](#page-63-2) [\[SWS\\_EthSwt\\_91021\]](#page-99-4) [\[SWS\\_EthSwt\\_91022\]](#page-100-4) [\[SWS\\_EthSwt\\_91023\]](#page-101-3) [\[SWS\\_EthSwt\\_91024\]](#page-102-5) [\[SWS\\_EthSwt\\_91025\]](#page-103-2) [\[SWS\\_EthSwt\\_91029\]](#page-100-5) [\[SWS\\_EthSwt\\_91030\]](#page-104-4) [\[SWS\\_EthSwt\\_91031\]](#page-105-2) [\[SWS\\_EthSwt\\_91032\]](#page-123-3)

[\[SWS\\_EthSwt\\_00098\]](#page-121-1) [\[SWS\\_EthSwt\\_00240\]](#page-51-1) [\[SWS\\_EthSwt\\_00241\]](#page-51-4) [\[SWS\\_EthSwt\\_00242\]](#page-52-3) [\[SWS\\_EthSwt\\_00243\]](#page-52-2) [\[SWS\\_EthSwt\\_00245\]](#page-52-4) [\[SWS\\_EthSwt\\_00378\]](#page-52-5) [\[SWS\\_EthSwt\\_91002\]](#page-61-5) [\[SWS\\_EthSwt\\_91004\]](#page-87-2) [\[SWS\\_EthSwt\\_91005\]](#page-88-4) [\[SWS\\_EthSwt\\_91006\]](#page-88-5) [\[SWS\\_EthSwt\\_91007\]](#page-89-3) [\[SWS\\_EthSwt\\_91008\]](#page-90-3) [\[SWS\\_EthSwt\\_91009\]](#page-90-4) [\[SWS\\_EthSwt\\_91010\]](#page-91-3) [\[SWS\\_EthSwt\\_91028\]](#page-92-3)

**Requirement Description Satisfied by**

<span id="page-20-0"></span>**[SRS\_Eth\_00123]** Testing and diagnostic of switch ports

<span id="page-20-1"></span>**[SRS\_Eth\_00125]** The Ethernet Switch Driver shall

management

support switch frame

21 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

[\[SWS\\_EthSwt\\_00181\]](#page-28-2) [\[SWS\\_EthSwt\\_00292\]](#page-53-1) [\[SWS\\_EthSwt\\_91012\]](#page-92-4) [\[SWS\\_EthSwt\\_91013\]](#page-93-3)

[\[SWS\\_EthSwt\\_00106\]](#page-76-2) [\[SWS\\_EthSwt\\_00198\]](#page-76-3) [\[SWS\\_EthSwt\\_00199\]](#page-77-3) [\[SWS\\_EthSwt\\_00231\]](#page-76-4) [\[SWS\\_EthSwt\\_00372\]](#page-77-4) [\[SWS\\_EthSwt\\_00373\]](#page-78-4) [\[SWS\\_EthSwt\\_91000\]](#page-78-5) [\[SWS\\_EthSwt\\_91001\]](#page-77-5)

**Requirement Description Satisfied by**

provide statistic counter values

22 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

and switch hardware

<span id="page-21-0"></span>**[SRS\_Eth\_00126]** Independent reset of host ECU

<span id="page-21-1"></span>**[SRS\_Eth\_00128]** The Ethernet Switch Driver shall

per port

<span id="page-22-0"></span>**7 Functional specification**

Ethernet BSW modules also form a layered software stack.

[chapter](#page-127-0) [10](#page-127-0) in some parts has to be written to the switch device.

As part of the AUTOSAR Layered Software Architecture according to [Figure](#page-22-2) [7.1,](#page-22-2) the

[Figure](#page-22-2) [7.1](#page-22-2) depicts the basic Ethernet BSW stack. The EthIf module accesses several switches using one or more Ethernet Switch Driver modules. The role of the Ethernet transceiver driver is to configure and control the physical layer ports (PHY) integrated into or connected to a switch. Whereas, the role of the Ethernet switch driver is the configuration and control of the switch. In case the Ethernet interface wants to access a PHY, it has to use the APIs of the switch driver which forward the API call to the

By separating the transceiver driver from the switch driver, different hardware architectures will be supported. In HW-Variant 1, the PHYs are separate devices from different vendors. They are connected via MII and MDIO to a switch which is integrated into a microcontroller. In HW-Variant 2, the switch has integrated PHYs. In HW-Variant 3, the microcontroller can control the switch via MDIO or SPI and the switch has three external PHYs which can be controlled via MDIO. In this case, different Ethernet transceiver

Please note that the functional behavior of the ingress and egress port of a switch is implemented in hardware in the switch devices (see [\[11\]](#page-11-13)). Thus, the configuration from

<span id="page-22-2"></span>**Figure 7.1: Basic Structure of the Ethernet BSW stack.(Note: The different hardware**

23 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-22-1"></span>**7.1 Ethernet BSW stack**

addressed transceiver driver.

**variants are alternative setups)**

drivers might occur.

Users of the Ethernet Switch Driver identify switch resources using an indexing scheme

<span id="page-23-7"></span>**Figure 7.2: Ethernet Switch Driver indexing scheme**

<span id="page-23-3"></span>**[SWS\_EthSwt\_00099]** dThe Ethernet Switch Driver shall use a zero-based index to abstract the access for upper software layers.c*[\(SRS\\_BSW\\_00161,](#page-15-1) [SRS\\_BSW\\_00162\)](#page-15-2)*

<span id="page-23-4"></span>**[SWS\_EthSwt\_00130]** dThe SwitchPortIdx is an index for a port at the switch.c

<span id="page-23-6"></span>**[SWS\_EthSwt\_00120]** dThe parameter EthSwtIdx within the configuration shall cor-

<span id="page-23-5"></span>**[SWS\_EthSwt\_00180]** dThe parameter [EthSwtIndex](#page-200-0) shall be used to distinguish different instances of a switch driver module in case the API Det\_ReportError (uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 ErrorId)

<span id="page-23-2"></span>**[SWS\_EthSwt\_00131]** dIn case different Switch devices are used in one ECU, the function names of the different Ethernet Switch drivers must be modified such that no two functions with the same names are generated. It is the responsibility of the user to take care that no two functions with the same names are configured. The names may be extended with a vendor ID or a type ID.c*[\(SRS\\_BSW\\_00003,](#page-15-3) [SRS\\_BSW\\_00347\)](#page-16-2)*

Ethernet switch port mirroring use the common established functionality of the Ethernet switch hardware to mirror traffic of one or more Ethernet switch ports (mirrored port) to a another Ethernet switch port (capture port). The mirroring configuration is given by the port mirror configuration (see [\[SWS\\_EthSwt\\_91017\]](#page-61-4)). The port mirror configuration is set up per Ethernet switch. The configuration is stored persistently by the Ethernet switch driver. Therefore a shadow buffer is used to store the port mirror configura-

24 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

respond to the argument used in the API.c*[\(SRS\\_BSW\\_00413\)](#page-17-0)*

is called.c*[\(SRS\\_BSW\\_00413,](#page-17-0) [SRS\\_BSW\\_00323,](#page-16-0) [SRS\\_BSW\\_00369\)](#page-16-1)*

<span id="page-23-0"></span>**7.1.1 Indexing scheme**

as depicted in [Figure](#page-23-7) [7.2.](#page-23-7)

*[\(SRS\\_BSW\\_00161,](#page-15-1) [SRS\\_BSW\\_00162\)](#page-15-2)*

<span id="page-23-1"></span>**7.1.2 Ethernet Switch Port Mirroring**

tion during runtime and stored persistently according to the NvM storing strategy (e.g. store the shadow buffer persistently upon ECU shutdown). The port mirror configuration could be activated and de-activated, respectively, explicitly via dedicated APIs. The port mirroring is controlled by a dedicated diagnostic CDD with receive diagnostic

<span id="page-24-1"></span>**[SWS\_EthSwt\_00416]** dThe port mirror configuration (see [\[SWS\\_EthSwt\\_91017\]](#page-61-4) ) shall be written to a shadow buffer of the Ethernet switch driver per Ethernet Switch by

<span id="page-24-2"></span>**[SWS\_EthSwt\_00417]** dThe port mirror configuration shall be enabled and disabled, respectively, per Ethernet Switch by calling [EthSwt\\_SetPortMirrorState](#page-100-6). The current state of the stored port mirror configuration shall be stored persistently, to outlast an ECU reset and to restore the port mirroring activities after an ECU reset.c

<span id="page-24-3"></span>**[SWS\_EthSwt\_00418]** dThe stored port mirror configuration shall be marked as "to be deleted" by calling [EthSwt\\_DeletePortMirrorConfiguration](#page-98-5), if the port mirroring of the given Ethernet switch index is disabled (see [\[SWS\\_EthSwt\\_91022\]](#page-100-4). Otherwise the request to delete the port mirror configuration shall be rejected.c*[\(SRS\\_Eth\\_-](#page-20-0)*

**Note:** The shadow buffer is stored persistently according to the NvM storing strategy,

<span id="page-24-4"></span>**[SWS\_EthSwt\_00419]** dThe current port mirroring state shall be returned by calling

<span id="page-24-5"></span>**[SWS\_EthSwt\_00420]** dThe port mirror configuration per Ethernet switch shall be returned by calling [EthSwt\\_ReadPortMirrorConfiguration](#page-97-5).c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

**[SWS\_EthSwt\_00435]** dAll functions apart from [EthSwt\\_SetSwitchPortMode](#page-67-4), [EthSwt\\_GetSwitchPortMode](#page-68-5), [EthSwt\\_StartSwitchPortAutoNegotiation](#page-69-5), [EthSwt\\_GetLinkState](#page-71-4), [EthSwt\\_GetBaudRate](#page-72-4), [EthSwt\\_GetDuplexMode](#page-73-5), [EthSwt\\_ReadTrcvRegister](#page-80-5), [EthSwt\\_WriteTrcvRegister](#page-81-6), [EthSwt\\_Init](#page-65-4), [EthSwt\\_MainFunction](#page-119-8) and [EthSwt\\_BackgroundTask](#page-120-4) may only be called in state

If a function which can only run (succeed with E\_OK) in the states [ETHSWT\\_STATE\\_-](#page-60-6) [PORTINIT\\_COMPLETED](#page-60-6) and [ETHSWT\\_STATE\\_ACTIVE](#page-60-5) is called before state [ETH-](#page-60-6)[SWT\\_STATE\\_PORTINIT\\_COMPLETED](#page-60-6) is reached, the Ethernet switch driver shall raise

**[SWS\_EthSwt\_00436]** d[ETHSWT\\_STATE\\_PORTINIT\\_COMPLETED](#page-60-6) shall be reached

25 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

calling [EthSwt\\_WritePortMirrorConfiguration](#page-96-4).c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

**Note:** One port mirror configuration is maintained per Ethernet switch.

e.g. store the shadow buffer persistently upon ECU shutdown.

[EthSwt\\_GetPortMirrorState](#page-99-5).c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

the runtime error ETHSWT\_INIT\_NOT\_COMPLETED.c*()*

as soon as the port initialization has finished.c*()*

request and forward them to the Ethernet switch driver.

*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

<span id="page-24-0"></span>**7.1.3 State Handling**

[ETHSWT\\_STATE\\_ACTIVE](#page-60-5).

*[00123\)](#page-20-0)*

**Note:** [ETHSWT\\_STATE\\_PORTINIT\\_COMPLETED](#page-60-6) can be reached either by the function

**[SWS\_EthSwt\_00437]** d[ETHSWT\\_STATE\\_ACTIVE](#page-60-5) shall be reached, when the Ether-

**Note:** The initialization of the Ethernet switch takes longer than the initialization of the

Cable diagnostic measurement is triggered by calling [EthSwt\\_RunPortCableDiag](#page-103-3)[nostic](#page-103-3). The current state of the cable diagnostic measurement is polled by calling [EthSwt\\_GetPortCableDiagnosticsResult](#page-103-4). If [EthSwt\\_GetPortCableDiag](#page-103-4)[nosticsResult](#page-103-4) return with other value then ETHTRCV\_CABLEDIAG\_PENDING, then

Its up to the caller to re-trigger cable diagnostic again, if the measurement failed by

**[SWS\_EthSwt\_00428]** dThe cable diagnostic APIs ([EthSwt\\_RunPortCableDiag](#page-103-3)[nostic](#page-103-3), [EthSwt\\_GetPortCableDiagnosticsResult](#page-103-4)) shall only be called for Ethernet switch ports of a Ethernet switch, where the Ethernet switch ports reference an

**Note:** The upper layer is a CDD that triggers the cable diagnostic measurement and maintains the cable diagnostic result. The EthSwt forwards the API calls to the EthTrcv

<span id="page-25-3"></span>**[SWS\_EthSwt\_00226]** dThe switch driver shall support a learning phase which can be

Note: After assembly and initial power-up of the network, three learning phases follow which include MAC-Learning and IP-Address Assignment. Afterwards the learned parameters are stored to one or several non-volatile memories to make them available for subsequent start-ups. This process is shown in [Figure](#page-26-0) [7.3.](#page-26-0) As an example for triggering this process, the DCM receives a diagnostic request via a bus system or a broadcast message in the Ethernet network. This diagnostic request can be forwarded to an SWC which triggers the auto-configuration process. However, the trigger is not

26 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

[EthSwt\\_Init](#page-65-4) or by a background task (see [\[SWS\\_EthSwt\\_91104\]](#page-120-5)).

net switch initialization has finished.c*()*

<span id="page-25-0"></span>**7.1.4 Handling of cable diagnostic**

the cable diagnostic has finished.

Ethernet transceiver.c*()*

<span id="page-25-1"></span>**7.1.5 Functional Description**

part of this specification.

<span id="page-25-2"></span>**7.1.5.1 Learning Phase at Start-up**

returning ETHTRCV\_CABLEDIAG\_ERROR.

(see [\[SWS\\_EthSwt\\_00429\]](#page-103-5) and [\[SWS\\_EthSwt\\_00346\]](#page-104-3)).

divided into several sequential steps.c*[\(SRS\\_Eth\\_00087\)](#page-17-1)*

Ethernet switch ports.

<span id="page-26-0"></span>**Figure 7.3: Learning Process**

MAC-Learning (Optional Step): In this phase, messages need to be sent through the network and the switch will learn new MAC addresses (cf. [Figure](#page-27-0) [7.4\)](#page-27-0). These MACaddresses will be stored in addition to predefined addresses, e.g. multicast MAC addresses which are configured during the vehicle network design. If static learning is executed, i.e. MAC address will be persistently stored, it might be possible to add

If software MAC learning is supported by switch hardware and the switch hardware expects an external microcontroller (see Variant 2 and 3 in [Figure](#page-22-2) [7.1\)](#page-22-2), packets with unknown MAC Source Address will be routed to this microcontroller. The MAC learning is done by integration code. It is intentionally not defined where this algorithm is located

27 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

within the AUTOSAR stack as this might need a very time-optimized solution.

dynamically learned entries in the tables.

<span id="page-27-0"></span>**Figure 7.4: MAC-learning within the switch**

IP-Address Assignment: In this phase, ECUs without a predefined IP-address will start to acquire an IP-address via DHCP (cf. [Figure](#page-28-3) [7.5\)](#page-28-3). Thus, these ECUs will run a DHCP-client while the ECU with the switch will run a DHCP server. In order to be able to assign always the same IP-address to a certain node, the DHCP server needs the information at which port the MAC address has been received. This port information can be interpreted as a "domain name" in the internet which is resolved to an IP address using a domain name server (DNS). With this port information the DHCPserver will assign the IP-address according to the IP-Assignment Table to the node. As mentioned above, this allows the assignment of MAC addresses by the Tier 1 and assignment of IP addresses by the OEM. With this mechanism it is also possible to assign different IP addresses to several VLANs at the same port. For this purpose, the IP-Assignment Table needs to be extended with a VLAN-column. Please note that the

28 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

MAC-Learning-Phase can be combined with this phase.

<span id="page-28-3"></span>**Figure 7.5: IP-address assignment via DHCP**

<span id="page-28-0"></span>**[SWS\_EthSwt\_00136]** dThe Ethernet Switch driver shall support an API which allows to store learned parameters like address resolution tables in a persistent manner by using the API [EthSwt\\_StoreConfiguration](#page-82-5). This persistent storage can be done in an NVRAM of the host CPU which runs the Ethernet Switch driver. Alternatively, this can be done in a memory of the switch itself. The trigger for storing the learned configuration or resetting the stored configuration can be done e.g. by a DCM.c*[\(SRS\\_-](#page-19-0)*

<span id="page-28-2"></span>**[SWS\_EthSwt\_00181]** dThe Ethernet Switch driver shall support an API which allows to reset learned parameters like address resolution tables by using the API [EthSwt\\_-](#page-83-4)

<span id="page-28-1"></span>**[SWS\_EthSwt\_00162]** dThe switch driver shall provide APIs to read the MAC-address to switch port mapping from the switch device to support the IP-address assignment

29 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

[ResetConfiguration](#page-83-4).c*[\(SRS\\_Eth\\_00126,](#page-21-0) [SRS\\_Eth\\_00087\)](#page-17-1)*

by using the API [EthSwt\\_GetPortMacAddr](#page-74-5).c*[\(SRS\\_Eth\\_00087\)](#page-17-1)*

*[Eth\\_00122,](#page-19-0) [SRS\\_Eth\\_00087\)](#page-17-1)*

**[SWS\_EthSwt\_00407]** dUnused ARL table entries shall be removed from the ARL table after the timeout configured via [EthSwtArlTableEntryTimeout](#page-129-1), if this parame-

As shown in [Figure](#page-30-0) [7.6,](#page-30-0) the Ethernet switch consists of a certain number of Ethernet switch ports. A single physical Ethernet port is logically divided in an ingress port and an egress port. A frame is received by an Ethernet switch port in the role of an ingress port. This frame is processed within the Ethernet switch and most likely forwarded to one or more Ethernet switch ports in the role of an egress port. This process is called the "frame forwarding process". A frame forwarding process considers among others

• An Ethernet frame is typically not forwarded to the Ethernet switch port where it

• A unicast Ethernet frame could be forwarded to exactly one egress port. (Please note, for some reasons (e.g. mirroring or unkown unicast Ethernet frame) a uni-

• A multicast Ethernet frame (e.g. SOME/IP-SD offer frame) could be forwarded to

• A broadcast Ethernet frame (e.g. ARP frame) is forwarded to all egress ports

except the Ethernet switch port from where the frame has been received.

Please note: The route of the frame within an Ethernet switch from an ingress port to

30 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

cast Ethernet frame may forwarded to multiple egress ports)

one or multipe egress ports is called "internal frame route".

ters is present in the configuration.c*()*

<span id="page-29-0"></span>**7.1.5.2 Frame forwarding process**

the follwoing points:

has been received.

one or more egress ports.

Ethernet switch

P2 P3

P..

Frame forwarding process

P1 P2 P3 P..

<span id="page-30-0"></span>**Figure 7.6: Simplified frame forwarding process within an Ethernt switch**

The forwarding process consists of multiple frame processing levels. Some frame processing levels are always performed (e.g. check of VLAN membership ) and some frame processing levels are performed if they are configured (e.g. flow metering). A frame processing level may qualify a received frame as invalid. Such a frame is discarded and therefore not forwarded to the subsequential frame processing level. The IEEE802.1Q specifies the frame forwarding process and particular frame processing levels. [Figure](#page-31-1) [7.7](#page-31-1) shows an overview of the processing levels which are supported by

31 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

Vlan

Egress

Membership

Rx

Tx

AUTOSAR.

Ingress P1

Ethernet switch

P1 P2 P3 P..

<span id="page-31-1"></span>**Figure 7.7: Overview of frame processing levels within an Ethernet switch supported by**

If an Ethernet frame is received, then a so-called ingress filtering is performed by an Ethernet switch. The following sub chapters describe the details of the processing.

For each Ethernet switch port a VLAN membership could be defined. An Ethernet switch port could be member of 0..\* VLANs. The VLAN membership impacts the frame processing. A VLAN Membership describes ingress and egress behavior in terms of

• Ingress behaviour: The Ethernet switch inspect if an VLAN tag within an received Ethernet frame exists. If an VLAN tag within the received Ethernet frame exist, the Ethernet switch checks a received VLAN identifier (VLAN-ID). If the Ethernet switch port from where the Ethernet frame has been received is member of the VLAN which is associated with the received VLAN-ID, then the frame processing will continue, otherwise the frame is discarded and no further frame

32 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

The following chapters describe the behaviour of the supported procession levels.

Stream Identification (optional)

Per-stream filtering and policing (optional) Transmission selection algorithm

Egress filtering Frame filtering

Ingress filtering

P..

Vlan

Tx

<span id="page-31-0"></span>**7.1.5.3 Ingress filtering**

<span id="page-31-2"></span>**7.1.5.3.1 Vlan-Membership**

filtering, tagging or untagging.

**AUTOSAR**

Egress

Membership

Ingress P1

Rx P2 P3

processing will be performed. Thus, all supported VLAN-IDs are configured in

• Egress behaviour: If a received Ethernet frame with an particular VLAN-ID passed all processing levels, the Ethernet switch has to add the frame to an egress queue according to the internal frame route. Thereby, the VLAN membership defines with [EthSwtVlanForwardingType](#page-191-0), if an Ethernet frame with a particular VLAN-ID shall be sent on the affected port with a VLAN tag ([ETH-](#page-191-1)[SWT\\_SENT\\_TAGGED](#page-191-1), or if this Ethernet frame shall be sent on the affected port without the VLAN tag ([ETHSWT\\_SENT\\_UNTAGGED](#page-191-2)), or if this Ethernet frame shall

For each VLAN-ID a table is necessary which stores at which egress port an Ethernet frame with the corresponding VLAN-ID is sent tagged, sent untagged or not sent. For an 8-port switch, this table could look like the following example where T stands for

**1 2 3 4 5 6 7 8**

• Incoming Ethernet frames which contain a VLAN-ID of e.g. 1 can be forwarded to the ports 1, 2, 4, and 8. At ports 1, 2, and 8 these Ethernet frames will be transmitted with the VLAN tag and at port 4 the VLAN tag will be removed. Ethernet frames which contain a VLAN-ID e.g. 1 received on ports 3,5,6 and 7 will

• If a broadcast message with e.g. VLAN-ID 2 will be received at port 2, it will be forwarded to port 1,4 and 8. At ports 1 and 4 these Ethernet frames will be transmitted with the VLAN tag and on port 8 it will not be send, since the forwarding type is configured with N (ETHSWT\_NOT\_SENT). The other ports 3, 5, 6, and 7 are not in the same VLAN. Thus, the Ethernet frame will not be forwarded

• If a broadcast message with e.g. VLAN-ID 2 will be received at port 8, it will be forwarded to port 1,2 and 4. At ports 1 and 4 these Ethernet frames will be transmitted with the VLAN tag and on port 2 the VLAN tag will be removed. The other ports 3, 5, 6, and 7 are not in the same VLAN. Thus, the Ethernet frame will

The table considers only messages, which contain a VLAN-ID within the Ethernet

33 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

1 T T - U - - - T 2 T U - T - - - N

not be sent on the affected port ([ETHSWT\\_NOT\\_SENT](#page-191-3)).

tagging, U for untagging, N for not sent and "-" not member of this VLAN:

[EthSwtVlanMembership](#page-190-2).

Examples of communication scenarios:

**VLAN Forwarding Table VLAN-ID Port Number**

be discarded.

to these egress ports.

not be forwarded to these egress ports.

. . . 4094

switch.

<span id="page-33-0"></span>**[SWS\_EthSwt\_00134]**{OBSOLETE} dReplaced by [\[SWS\\_EthSwt\\_CONSTR\\_00450\]](#page-33-1). The switch configuration shall support the configuration how packets will be forwarded with respect to configured VLANs by using the configuration parameters of the subcon-

<span id="page-33-1"></span>**[SWS\_EthSwt\_CONSTR\_00450]**{DRAFT} dThe switch configuration shall support the configuration how packets will be forwarded with respect to configured VLANs by using the configuration parameters of the subcontainer [EthSwtVlanMembership](#page-190-2).c*[\(SRS\\_-](#page-19-1)*

Note: VLAN-Memberships of a port are modeled with the container [EthSwtVlanMem](#page-190-2)[bership](#page-190-2) where the associated ports are referenced via [EthSwtVlanMembership-](#page-191-4)

It is possible to define a port-based modification of the VLAN-ID or an insertion of a VLAN-ID into a received Ethernet frame. This is specified with another table, e.g.:

**1 2 3 4 5 6 7 8**

In this example, all incoming Ethernet frames at port 1 will get the VLAN-ID 2 no matter if they already had one before. At port 4, all incoming Ethernet frames will get 6 as their VLAN-ID. At the remaining ports, no VLAN-IDs will be inserted and an existing VLAN-

<span id="page-33-2"></span>**[SWS\_EthSwt\_00135]**{OBSOLETE} dReplaced by [\[SWS\\_EthSwt\\_CONSTR\\_00451\]](#page-33-3). The switch configuration shall support the configuration how VLANs will be inserted into Ethernet frames or existing VLANs will be modified by the configuration [EthSwt-](#page-153-0)

<span id="page-33-3"></span>**[SWS\_EthSwt\_CONSTR\_00451]**{DRAFT} dThe switch configuration shall support the configuration how VLANs will be inserted into Ethernet frames or existing VLANs will be modified by the configuration [EthSwtPortIngressVlanModification](#page-153-0).c*[\(SRS\\_-](#page-19-1)*

For Ethernet frames which are received without an VLAN tag, a specific Ethernet switch

34 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

VLAN-ID 2 - - 6 - - - -

[PortRef](#page-191-4) and the according [EthSwtVlanForwardingType](#page-191-0) is configured.

tainer [EthSwtVlanMembership](#page-190-2).c*[\(SRS\\_Eth\\_00121,](#page-19-1) [SRS\\_Eth\\_00114\)](#page-18-0)*

*[Eth\\_00121,](#page-19-1) [SRS\\_Eth\\_00114\)](#page-18-0)*

**Ingress VLAN Modification/Insertion Table**

**Port Number**

*[Eth\\_00121\)](#page-19-1)*

**7.1.5.3.2 VLAN-modification at ingress side**

ID in the Ethernet frame will remain without modification.

[PortIngressVlanModification](#page-153-0).c*[\(SRS\\_Eth\\_00121\)](#page-19-1)*

**7.1.5.3.3 VLAN network - Handling of untagged Ethernet frames**

handling could be configured via the AUTOSAR Ethernet switch driver.

There are two ways to handle untagged Ethernet frames at ingress side:

• Drop all untagged Ethernet frames at ingress side of the Ethernet port where the

• Tag all untagged Ethernet frames at ingress side with a default VLAN and default

Note: The handling of untagged Ethernet frames by the Ethernet switch is expected to be performed before all other modifications of the VLAN (e.g. VLAN modification). This applies also for the VLAN priority handling, which is expected to be performed before

Basically, an Ethernet switch tag all Ethernet frames internally for its internal processing with hardware specific default value for a VLAN tag. This hardware specific default value can be overwritten via [EthSwtPortIngressDefaultVlan](#page-153-1) and [EthSwtPort-](#page-152-1)

<span id="page-34-0"></span>**[SWS\_EthSwt\_CONSTR\_00452]**{DRAFT} dIf [EthSwtPortIngressDefaultVlan](#page-153-1) and [EthSwtPortIngressDefaultPriority](#page-152-1) for a particular Ethernet port is available, then the default VLAN and the default priority of this hardware Ethernet switch

<span id="page-34-1"></span>**[SWS\_EthSwt\_CONSTR\_00453]**{DRAFT} dIf Ethernet frames without a VLAN tag (untagged Ethernet frame) which are received on a particular Ethernet port shall be dropped, then the parameter [EthSwtPortIngressDropUntagged](#page-153-2) of this Ethernet port shall be set to TRUE and the parameters [EthSwtPortIngressDefaultVlan](#page-153-1) and [EthSwtPortIngressDefaultPriority](#page-152-1) of this Ethernet port shall not be con-

<span id="page-34-2"></span>**[SWS\_EthSwt\_CONSTR\_00454]**{DRAFT} dIf Ethernet frames without a VLAN tag (untagged Ethernet frame) which are received on a particular Ethernet port shall be handled for further processing with a dedicated VLAN-ID and VLAN priority, then the parameter [EthSwtPortIngressDropUntagged](#page-153-2) of this Ethernet port shall be set to FALSE and the parameters [EthSwtPortIngressDefaultVlan](#page-153-1) and [EthSwtPort-](#page-152-1)[IngressDefaultPriority](#page-152-1) of this Ethernet port shall be configured.c*[\(SRS\\_Eth\\_-](#page-19-1)*

Note: If a Ethernet frame shall be sent without a VLAN tag (untagged Ethernet frame) of a specific VLAN-ID and on a particular egress port, then EthSwtVlanForwarding-Type of this VLAN-ID at this Ethernet port need to be set to ETHSWT\_SENT\_UNTAGGED

AUTOSAR support to configure the handling for so-called "double tagged" Ethernet frames per Ethernet switch. Double tagged Ethernet frames contain two VLAN tags. For some use cases it may be avoided to handle such Ethernet frames. Therefore a boolean parameter [EthSwtDropDoubleTagged](#page-130-0) is available. Per default the forward-

35 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**7.1.5.3.4 VLAN network - Handling of double tagged Ethernet frames**

**Implementation Hint:** A VLAN tag consist of a VLAN-ID and the VLAN priority.

a Traffic Class assignement (see subsequential chapters) is done.

port shall be configured with the available values.c*[\(SRS\\_Eth\\_00121\)](#page-19-1)*

figured (multiplicity of both parameters are 0)c*[\(SRS\\_Eth\\_00121\)](#page-19-1)*

[IngressDefaultPriority](#page-152-1) per Ethernet switch port

Ethernet frame was received

VLAN priority.

*[00121\)](#page-19-1)*

(see [paragraph](#page-31-2) [7.1.5.3.1\)](#page-31-2)

ing of double tagged frames is supported. The Switch Driver supports a configuration of dropping double tagged frames via the configuration parameter [EthSwtDropDouble-](#page-130-0)[Tagged](#page-130-0), if the Ethernet switch hardware supports dropping of double tagged Ethernet

<span id="page-35-0"></span>**[SWS\_EthSwt\_00233]** dIf the parameter [EthSwtDropDoubleTagged](#page-130-0) is set to TRUE, the double tagged frames shall be dropped independent on which Ethernet switch port

A VLAN tag of an Ethernet frame consist of a VLAN-ID and the VLAN priority. The VLAN priority within an VLAN tag is called the PCP-field (priority code point). The PCP defines the priority this Ethernet frame shall be handled within the Ethernet frame forwarding process. The PCP is an 3bit value and define the lowest priority with 0 and highest priority with 7. The prioritisation of Ethernet traffic support the quality of service technique on a switched Ethernet network. From the Ethernet switch perspective the priority received with an Ethernet frame could be re-defined for the internal frame processing. AUTOSAR supports the following methodes to re-define the VLAN priority

• definition of an internal priority value (IPV) which could be configured if per-

The methods to re-define the VLAN priority of a received Ethernet frame could coexit. It is possible to define a table for priority regeneration and additionally per-stream filtering and policing with a IPV per stream gate. The usage of a re-defined priority differ partly:

• PCP regenenrated priority and internal priority values are used for the traffic class

The methods to re-define a VLAN priority and the configuration within the Ethernet

The Ethernet switch elects the priority for a traffic class assignment of a particular Ethernet frame. The elected priority is used to assign a particular Ethernet frame to a dedicated traffic class (please note, the usage of a traffic class is described in [subsubsection](#page-47-0) [7.1.5.7\)](#page-47-0). The priority selection of an particular Ethernet frame for the

36 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

• PCP regenerated priority is used for the outbound priority assignment

this Ethernet frame has been received.c*[\(SRS\\_Eth\\_00114\)](#page-18-0)*

of an received Ethernet frame for the internal frame processing:

• regeneration of the ingress PCP (PCP regenenrated priority)

stream filtering is used (see [paragraph](#page-46-2) [7.1.5.6.3\)](#page-46-2)

assignment of a Ethernet frame

switch driver are described in the following chapters.

<span id="page-35-2"></span>**7.1.5.3.5.1 Priority to traffic class assignment**

internal Ethernet frame processing is depicted in [Figure](#page-36-0) [7.8.](#page-36-0)

frames.

<span id="page-35-1"></span>**7.1.5.3.5 Priority handling**

Use IPV as priority

Use regenerated priority as priority

Use PCP as priority

<span id="page-36-0"></span>**Figure 7.8: Priority election process to elect the priority for the internal Ethernet frame**

The Ethernet switch has to check if the internal frame route of a received Ethernet frame is processed by a per-stream filtering to determine the stream gate and the availability of the according IPV (see [EthSwtStreamGateIPV](#page-171-1)). If no IPV is available, then the Ethernet switch has to determine if a regenerated priority value (see [EthSwt-](#page-161-1)[PriorityRegeneration](#page-161-1)) is available. If no regenerated priority value is available then the priority of the PCP field of the received Ethernet frame is used to assign the

**[SWS\_EthSwt\_00455]**{DRAFT} dIf an Ethernet switch has to elect an priority value for an received Ethernet frame, then the priority election process shall be performed

• If the Ethernet switch detect that the received Ethernet frame is handled by an per-stream filtering and policing (see [EthSwtPSFP](#page-168-1)) and the corresponding stream gate (see [EthSwtStreamGate](#page-171-2)) has an IPV configured, then this value shall be used as priority to map this Ethernet frame to a traffic class. Otherwise

• Else if the Ethernet switch detect that a regenerated priority value (see [EthSwt-](#page-161-1)[PriorityRegeneration](#page-161-1)) is available, then this value shall be used as priority to map this Ethernet frame to a traffic class. Otherwise the Ethernet switch shall

37 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

the Ethernet switch shall proceed as discribed within the next point.

Is an IPV available?

No

No

Ethernet frame to a particular traffic class.

proceed as discribed within the next point.

according the following order:

yes

yes

Processed Ethernet frame

Is an regenerated priority used?

**procession**

AUTOSAR CP R22-11

Perform priority to traffic class assignment

• Else if neither a IPV nor a regenerated priority value is available, then the PCP of the received Ethernet frame shall be used as priority to map this Ethernet frame

For the mapping of an Ethernet frame to a certain traffic class, a table is necessary where the priorities are mapped to traffic classes. Eight traffic classes are specified, similarly to the eight specified VLAN priorities. Most likely eight priorities are mapped to the eight traffic classes. It is also supported to map multiple priorities to one traffic class. The table for the priority based mapping can be defined at the ingress port.

**Table 7.1: In this table, "Priorities" are mapped to a particular "Traffic class".**

<span id="page-37-1"></span>**[SWS\_EthSwt\_CONSTR\_00456]**{DRAFT} dThe switch configuration shall support the configuration of priority to traffic class mapping per ingress port, i.e. a priority to traffic class table can be configured (see [EthSwtPortTrafficClassAssignment](#page-154-0)).c

As alternative to configure a table for priority to traffic class assignment, it is possible to configure an ingress port to traffic class assignment. This is used to simplify the configuration. This configuration will result also in a table for priority to traffic class assignment. All incoming traffic of the according ingress port is mapped to the according traffic class. [Table](#page-37-3) [7.2](#page-37-3) shows an example for ingress port to traffic class mapping.

**Table 7.2: In this table, "Ingress ports" are mapped to a particular "Traffic Class"**

<span id="page-37-0"></span>**[SWS\_EthSwt\_00179]** dThe switch configuration shall support the configuration of a default traffic class for incoming untagged Ethernet frames (Please also refer to [Eth-](#page-154-0)

38 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

[Table](#page-37-2) [7.1](#page-37-2) shows an example for priority to traffic class mapping.

<span id="page-37-2"></span>**Priority Traffic Class**

<span id="page-37-3"></span>**Ingress port Traffic Class**

[SwtPortTrafficClassAssignment](#page-154-0)).c*[\(SRS\\_Eth\\_00121\)](#page-19-1)*

e.g. Port2, Port3, Port4 7 e.g. Port1 6 - 5 - 4 - 3 - 2 - 1 - 0

Prio 0 7 Prio 1 6 Prio 2-7 5 - 4 - 3 - 2 - 1 - 0

to a traffic class.

*[\(SRS\\_Eth\\_00121\)](#page-19-1)*

c*()*

<span id="page-38-1"></span>**[SWS\_EthSwt\_CONSTR\_00457]**{DRAFT} dIf the same [EthSwtPortIngress](#page-152-2) need to configure a priority to traffic class assignment, then exclusively either [EthSwt-](#page-154-0)[PortTrafficClassAssignment](#page-154-0) or [EthSwtPriorityTrafficClassAssign-](#page-162-1)

A internal priority value could be defined by configuring a [EthSwtStreamIdenti](#page-165-1)[fication](#page-165-1) in combination with a [EthSwtPSFP](#page-168-1) (per-stream filtering and policing). As described in [paragraph](#page-35-1) [7.1.5.3.5](#page-35-1) the internal priority value is used to assign a Ethernet frame to the traffic class. Please refer to [paragraph](#page-46-2) [7.1.5.6.3](#page-46-2) for further description

The PCP-field (priority code point) of received VLAN tag can be modified at an ingress port of an Ethernet switch. For this purpose a so-called priority regeneration table has

**0 1 2 3 4 5 6 7**

0 1 2 3 4 5 6 7

**Table 7.3: In this table, the "Ingress PCP" is mapped to the "Regenerated PCP".**

<span id="page-38-0"></span>**[SWS\_EthSwt\_00178]**{OBSOLETE} dReplaced by [\[SWS\\_EthSwt\\_CONSTR\\_00458\]](#page-38-2). The switch configuration shall support the configuration how the PCP field of incoming Ethernet frames will be modified before they are forwarded to the egress port, i.e. a priority regeneration table can be configured (Please refer to [EthSwtPriori](#page-161-1)[tyRegeneration](#page-161-1),[EthSwtPriorityRegenerationIngressPriority](#page-161-2) and [Eth-](#page-162-2)

<span id="page-38-2"></span>**[SWS\_EthSwt\_CONSTR\_00458]**{DRAFT} dThe switch configuration shall support the configuration how the PCP field of incoming Ethernet frames will be modified before they are forwarded to the egress port, i.e. a priority regeneration table can be configured (Please refer to [EthSwtPriorityRegeneration](#page-161-1),[EthSwtPriorityRe](#page-161-2)[generationIngressPriority](#page-161-2) and [EthSwtPriorityRegenerationRegener-](#page-162-2)

39 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

[SwtPriorityRegenerationRegeneratedPriority](#page-162-2).c*[\(SRS\\_Eth\\_00121\)](#page-19-1)*

[ment](#page-162-1) shall be configured.c*[\(SRS\\_Eth\\_00121\)](#page-19-1)*

**7.1.5.3.5.3 Priority-Code-Point-Regeneration**

**7.1.5.3.5.2 Internal priority value**

regarding the configuration.

to be defined:

**Ingress PCP**

Regenerated PCP

**Priority Regeneration Table**

[atedPriority](#page-162-2).c*[\(SRS\\_Eth\\_00121\)](#page-19-1)*

**7.1.5.3.5.4 Outbound priority assignment**

[boundVlanPriority](#page-158-1)).c*[\(SRS\\_Eth\\_00121\)](#page-19-1)*

VLAN priority in the VLAN-tag.

<span id="page-39-0"></span>**7.1.5.4 Frame filtering**

setup the ARL table.

shall be aborted.c*[\(SRS\\_Eth\\_00121\)](#page-19-1)*

ingress port.

*[Eth\\_00121\)](#page-19-1)*

It is possible to define a particular VLAN priority at the ingress port for outgoing Ethernet frames. This VLAN priority is called outbound VLAN priority. An outbound VLAN priority could be assigned to a regenerated VLAN priority. Therefore a mapping between the regenerated VLAN priority (see [EthSwtPriorityRegenerated-](#page-158-0)[IngressVlanPriority](#page-158-0)) to an outbound VLAN priority (see [EthSwtPriorityOut](#page-158-1)[boundVlanPriority](#page-158-1)) could be configured. The outbound priority is configured at an

<span id="page-39-3"></span>**[SWS\_EthSwt\_CONSTR\_00459]**{DRAFT} dThe Ethernet switch configuration shall support a port based configuration at ingress side to assign an outbound VLAN priority to incoming Ethernet frames according to their regenerated VLAN priority (a.k.a. PCP field, see [\[SWS\\_EthSwt\\_00178\]](#page-38-0)), i.e. an outbound VLAN priority assignment can be configured (see [EthSwtPortOutboundVlanPriorityAssignment](#page-157-2), [Eth-](#page-158-0)[SwtPriorityRegeneratedIngressVlanPriority](#page-158-0), and [EthSwtPriorityOut-](#page-158-1)

The outbound VLAN priority is used within the VLAN tag as VLAN priority for an Ethernet frame which is transmitted on the network. The outbound VLAN priority does not impact the internal used priority of an particular Ethernet frame and vice versa. As soon as a Ethernet frame is transmitted with an VLAN-tag and this Ethernet frame has an assigned outbound VLAN priority, then this outbound VLAN priority is used as

<span id="page-39-1"></span>**[SWS\_EthSwt\_00460]**{DRAFT} dIf an Ethernet frame has to be transmitted on a particular egress port, this Ethernet frame is transmitted with an VLAN tag and a outbound VLAN priority is assgined to this Ethernet frame, then this Ethernet frame shall be transmitted with the VLAN priority set to the assigned outbound VLAN priorityc*[\(SRS\\_-](#page-19-1)*

If an Ethernet frame pass the "ingress filtering", then a so-called "frame filtering" is performed by an Ethernet switch. This processing level has the focus on the destination MAC address of the received Ethernet frame. The Ethernet switch check if this destination MAC address is available in the internal address resolution table (ARL). Please refer to chapter [subsubsection](#page-25-2) [7.1.5.1](#page-25-2) for further information regarding the process to

<span id="page-39-2"></span>**[SWS\_EthSwt\_00461]**{DRAFT} dIf the destination MAC address of a received Ethernet frame is qualified as a MAC unicast/multicast address and this MAC address is available in the ARL table, then this Ethernet frame shall be forwarded for further processing. Otherwise this Ethernet frame shall be dropped and the forwarding process

40 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

Note: If the destination MAC address of a received Ethernet frame is qualified as a MAC broadcast address, then this Ethernet frame is forwarded for further processing.

If the Ethernet frame is forwarded, then the Ethernet frame is assigned to the corresponding egress port(s) according the ARL table entries. If the frame is forwarded and MAC address learning is enabled, the source MAC address is added into the ARL

If an Ethernet frame pass the "frame filtering" than a so-called "egress filtering" is performed by an Ethernet switch. This processing level has the focus on the VLAN membership. The previous processing level "frame filtering" assigned this Ethernet to one or multiple egress ports. The egress filtering inspect the VLAN membership of the egress ports where the received Ethernet frame has been assigned to and the VLAN-ID of the received Ethernet frame. The egress filtering process keep the Ethernet frame assignment to those egress ports where the VLAN-ID of the received Ethernet frame and the VLAN membership of the egress port match. Otherwise the assignment of the

**[SWS\_EthSwt\_00462]**{DRAFT} dIf the VLAN membership of a egress port match to the VLAN-ID of a received Ethernet frame and this Ethernet frame has been assigned to this egress port, then the assignment of this Ethernet frame to this egress port shall be kept. Otherwise the assignment of this Ethernet frame to the affected egress port

**[SWS\_EthSwt\_00463]**{DRAFT} dAfter the egress filtering has been finalized for an received Ethernet frame and the Ethernet frame is still assigned to a least one egress port, then this Ethernet frame shall be forwarded for further processing. Otherwise this

If an Ethernet frame pass the "egress filtering" than a so-called "stream indentification and per-stream filtering and policing" could be performed by an Ethernet switch, if this processing level is configured. Otherwise the Ethernet switch forward the Ethernet

IEEE802.1Q-2018 defines per-stream filtering and policing. If the Ethernet switch HW supports this feature, then it can be configured by using the sub container [EthSwtStreamIdentification](#page-165-1). [EthSwtStreamIdentification](#page-165-1) represent the stream identification definition. The stream identification definition applies to traffic (i.e. streams) within an Ethernet switch. Ethernet frames (i.e. streams) are received by an ingress port and may be forwarded to one or multiple egress ports. A stream identifi-

41 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

Ethernet frame shall be dropped and the forwarding process shall be aborted.c*()*

<span id="page-40-1"></span>**7.1.5.6 Stream identification, per-stream filtering and policing**

frame to the next processing level "Transmission selection algorithm".

No check in ARL table is performed.

Ethernet frame to a egress port is removed.

<span id="page-40-0"></span>**7.1.5.5 Egress filtering**

shall be removed.c*()*

cation could be defined

table.

• (1) in dependency of ingress ports, or

• (2) in dependency of egress ports, or

ports.

route".

cationRef respectively.c*()*

egress port the stream is forwarded.c*()*

• (3) in dependency of egress and ingress ports, or

Therefore a stream identification could reference 0...n ingress ports ([EthSwtPort-](#page-152-2)[Ingress](#page-152-2)), or 0...n egress ports([EthSwtPortEgress](#page-141-1)), or both ingress and egress

**[SWS\_EthSwt\_CONSTR\_00464]**{DRAFT} dIf an instance of an [EthSwtStreamI](#page-165-1)[dentification](#page-165-1) is configured, then it shall be possible that this [EthSwtStreamI](#page-165-1)[dentification](#page-165-1) could reference none, one or multiple ingress and egress ports via EthSwtPortIngressStreamIndentificationRef and EthSwtPortEgressStreamIdentifi-

**[SWS\_EthSwt\_00465]**{DRAFT} dIf an instance of an [EthSwtStreamIdentifica](#page-165-1)[tion](#page-165-1) references one or multiple ingress ports, then the stream identification shall be

**[SWS\_EthSwt\_00466]**{DRAFT} dIf an instance of an [EthSwtStreamIdentifica](#page-165-1)[tion](#page-165-1) references one or multiple egress ports, then the stream identification shall be

**[SWS\_EthSwt\_00467]**{DRAFT} dIf an instance of an [EthSwtStreamIdentifica](#page-165-1)[tion](#page-165-1) neither reference ingress ports nor egress ports, then the stream identification shall be processed for all streams received via any ingress port regardless to which

**[SWS\_EthSwt\_CONSTR\_00468]**{DRAFT} dIf an instance of a configured [Eth-](#page-165-1)[SwtStreamIdentification](#page-165-1) references an [EthSwtPortIngress](#page-152-2) or [EthSwt-](#page-141-1)[PortEgress](#page-141-1), then this instance of stream identification definition shall reference the

The configuration of an [EthSwtStreamIdentification](#page-165-1) which references ingress or egress ports define the dependency between a instance of an [EthSwtStreamI](#page-165-1)[dentification](#page-165-1) and the stream route of a received Ethernet frame (i.e. stream) within an Ethernet switch. Therefore this stream route is called the "internal stream

**[SWS\_EthSwt\_00469]**{DRAFT} dIf an Ethernet frame (i.e stream) has been received, then the stream identification shall be processed by instances of configured [EthSwt-](#page-165-1)

Multiple instances of [EthSwtStreamIdentification](#page-165-1)s are configured as an ordered list. The position within the ordered list is defined with the configured value of [EthSwtStreamIdentificationPosition](#page-165-2). The list is processed in ascending order by the Ethernet switch. As soon as the first instance of a [EthSwtStreamIden](#page-165-1)[tification](#page-165-1) matches, the Ethernet switch will threat this Ethernet frame according

42 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

[StreamIdentification](#page-165-1) where the internal stream route match.c*()*

same [EthSwtPortIngress](#page-152-2) or [EthSwtPortEgress](#page-141-1) exclusively one time.c*()*

processed for streams received via any of the referencing ingress ports.c*()*

processed for streams which are forwarded to all referenced egress ports.c*()*

• (4) independent of ingress and egress ports.

to the configuration that is associated with this intstance of the [EthSwtStreamIden](#page-165-1)[tification](#page-165-1). Subsequential instances of [EthSwtStreamIdentification](#page-165-1)s of the odered list will not be applied. In case a received Ethernet frame does not match any instances of [EthSwtStreamIdentification](#page-165-1)s, the Ethernet frame will be forwarded

**[SWS\_EthSwt\_CONSTR\_00470]**{DRAFT} dEvery instance of [EthSwtStreamIden](#page-165-1)[tification](#page-165-1) shall have a unique position value configured via [EthSwtStreamIden](#page-165-2)[tificationPosition](#page-165-2). The value shall start with 0 and continue in ascending order with no gaps for each subsequential instance of [EthSwtStreamIdentification](#page-165-1).c

Note: The position value forms a ordered list of instances of [EthSwtStreamIdenti-](#page-165-1)

**[SWS\_EthSwt\_00471]**{DRAFT} dIf a Ethernet frame (i.e stream) has been received, then the Ethernet switch shall check for a matching instance of [EthSwtStreamI](#page-165-1)[dentification](#page-165-1) in ascending order according the [EthSwtStreamIdentifica](#page-165-2)[tionPosition](#page-165-2), starting with [EthSwtStreamIdentificationPosition](#page-165-2) config-

**[SWS\_EthSwt\_00472]**{DRAFT} dIf a received Ethernet frame (i.e stream) does not match any instances of [EthSwtStreamIdentification](#page-165-1)s, the Ethernet frame shall be forwarded to the next frame processing level without applying any further stream

An [EthSwtStreamIdentification](#page-165-1) consist of the [EthSwtStreamFilterRule](#page-177-2) (multiplicity 1) and additionally of the following optional elements: [EthSwtStream-](#page-174-1)

The elements of an [EthSwtStreamIdentification](#page-165-1) define the filter rules, filter actions and further stream handling. Further stream handling is represented by [Eth-](#page-168-1)[SwtPSFP](#page-168-1) (per-stream filtering and policing ) and [EthSwtPortATSScheduler](#page-172-1) (asynchronous traffic shaping). An [EthSwtPSFP](#page-168-1) could define a flow metering. The [Eth-](#page-172-1)[SwtPortATSScheduler](#page-172-1) could define an scheduler for asynchronous traffic shaping. The same [EthSwtStreamIdentification](#page-165-1) could either have an flow metering (see

**[SWS\_EthSwt\_CONSTR\_00473]**{DRAFT} dThe configuration shall allow to have exlusively either [EthSwtFlowMetering](#page-169-1) or [EthSwtPortATSScheduler](#page-172-1) in the same

**[SWS\_EthSwt\_CONSTR\_00474]**{DRAFT} dIf an [EthSwtPortATSScheduler](#page-172-1) is configured, then additionally a [EthSwtPSFP](#page-168-1) shall be available in the same [EthSwt-](#page-165-1)

The order to perform the stream identification (apply filter rules, filter actions and further

43 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

[FilterAction](#page-174-1), [EthSwtPSFP](#page-168-1) and [EthSwtPortATSScheduler](#page-172-1)

[EthSwtFlowMetering](#page-169-1)) or an [EthSwtPortATSScheduler](#page-172-1) configured.

[EthSwtStreamIdentification](#page-165-1) configured.c*()*

[StreamIdentification](#page-165-1).c*()*

stream handling) is statically defined.

to the next frame processing level.

*()*

[fication](#page-165-1)s

ured with value 0.c*()*

identification handling.c*()*

**[SWS\_EthSwt\_00475]**{DRAFT} dIf a Ethernet frame (i.e. stream) has been received and the internal stream route match to an instance of a configured [EthSwtStreamI](#page-165-1)[dentification](#page-165-1), then this stream identification shall be processed in the following

• Perform the [EthSwtPSFP](#page-168-1), if configured and if the Ethernet frame has passed the

• Perform the [EthSwtPortATSScheduler](#page-172-1), if configured and if the Ethernet frame has passed the [EthSwtStreamFilterRule](#page-177-2) and [EthSwtStreamFilterAc-](#page-174-1)

Note: If a filter rule is empty (no filter rule primitves configured (see [paragraph](#page-43-0) [7.1.5.6.1\)](#page-43-0)), then the Ethernet frame (i.e. stream) pass this filter per default. The stream processing proceed with [EthSwtPSFP](#page-168-1) or [EthSwtPortATSScheduler](#page-172-1), if configured. Otherwise forward the Ethernet frame (i.e. stream) to the egress port for further pro-

An instance of an [EthSwtStreamIdentification](#page-165-1) is considered as an empty stream identification definition, where none of the optional elements are defined. Thus, incoming Ethernet frames which match the internal stream route of an empty stream identification definition, always pass this instance of [EthSwtStreamIdentifica-](#page-165-1)

**[SWS\_EthSwt\_00476]**{DRAFT} dA configured instance of an [EthSwtStreamIden](#page-165-1)[tification](#page-165-1) where no optional elements are configured, shall be considered as

An instance of an [EthSwtStreamIdentification](#page-165-1) has always a filter rule configured ([EthSwtStreamFilterRule](#page-177-2)). [EthSwtStreamFilterRule](#page-177-2) defines which parts of a received Ethernet frame are considered for the filtering (e.g. MAC source address, IP destination address a.s.o). The [EthSwtStreamFilterRule](#page-177-2) could contain multiple filter rules. One particular filter rule (e.g. [EthSwtStreamFilterMA-](#page-183-1)

**[SWS\_EthSwt\_00477]**{DRAFT} dIf an [EthSwtStreamFilterRule](#page-177-2) have multiple filter rule primitives configured (e.g. [EthSwtStreamFilterMACSrcAddress](#page-184-1) and [EthSwtStreamFilterVlanId](#page-178-0)), then the filter rule primitives shall be considered as

44 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

empty stream identification, where incoming Ethernet frames always pass.c*()*

<span id="page-43-0"></span>**7.1.5.6.1 Stream identification and filter rules**

[CDestAddress](#page-183-1)) is called a "filter rule primitive".

[EthSwtStreamFilterRule](#page-177-2) and [EthSwtStreamFilterAction](#page-174-1)

• Perform the [EthSwtStreamFilterRule](#page-177-2)

• Perform the [EthSwtStreamFilterAction](#page-174-1), if configured

order:

c*()*

cessing.

[tion](#page-174-1)

[tion](#page-165-1) per default.

AND-linked filter rules.c*()*

Note: A received Ethernet frame (i.e. stream) matches the filter, if all configured filter rule primitives are matches. E.g. if [EthSwtStreamFilterMACSrcAddress](#page-184-1) and [EthSwtStreamFilterVlanId](#page-178-0) is configured, then a stream matches, if the source MAC address AND the VLAN id match the defined values. A stream where for example only the [EthSwtStreamFilterMACSrcAddress](#page-184-1) matches is considered as NOT

**[SWS\_EthSwt\_00478]**{DRAFT} dIf a Ethernet frame (i.e. stream) has been received, the internal stream route for this Ethernet frame matches to an instance of a configured [EthSwtStreamIdentification](#page-165-1), the [EthSwtStreamFilterRule](#page-177-2) of this instance has filter rule primitives configured (e.g. [EthSwtStreamFilterMACSrcAddress](#page-184-1) and [EthSwtStreamFilterVlanId](#page-178-0)) and the Ethernet frame matches all configured filter

**[SWS\_EthSwt\_00479]**{DRAFT} dIf an Ethernet frame (i.e. stream) has been received, the internal stream route for this Ethernet frame matches to an instance of a configured [EthSwtStreamIdentification](#page-165-1) and a particular filter rule primitive in the [EthSwt-](#page-177-2)[StreamFilterRule](#page-177-2) of this instance is not configured, then this filter rule primitive

Note: Not configured filter rule primitives within an existing [EthSwtStreamFilter-](#page-177-2)[Rule](#page-177-2) are called "wildcard filter rule primitives". In order to qualify an Ethernet frame (i.e. stream) as matching stream, this Ethernet frame must match all filter rule primitives, as all filter rule primitives shall be AND-linked. Therefore, an empty [EthSwt-](#page-177-2)[StreamFilterRule](#page-177-2), i.e. without any filter rule primitives configured, will match every received Ethernet frame for which the internal stream route matches to the according

An [EthSwtStreamIdentification](#page-165-1) could define a filter action ([EthSwtStream-](#page-174-1)[FilterAction](#page-174-1)). The filter action describe the expected behaviour, if a matching stream has been detected. A filter action always refer to the filter rule of the same

**[SWS\_EthSwt\_00480]**{DRAFT} dIf a Ethernet frame (i.e. stream) has been qualified as matching stream and an [EthSwtStreamFilterAction](#page-174-1) is configured, then this

**[SWS\_EthSwt\_00481]**{DRAFT} dIf a filter action is applied on a Ethernet frame (i.e. stream) and the corresponding [EthSwtStreamFilterAction](#page-174-1) has [EthSwtStream-](#page-175-1)[FilterActionDropFrame](#page-175-1) set to TRUE, then this Ethernet frame shall be dropped.c

45 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

rule primitives, then this Ethernet frame shall be qualified as matching stream.c*()*

shall be considered a matching filter rule primitive.c*()*

instance of [EthSwtStreamIdentification](#page-165-1).

**7.1.5.6.2 Stream identification and filter action**

filter action shall be applied on this Ethernet frame.c*()*

[EthSwtStreamIdentification](#page-165-1).

*()*

matching Ethernet frame.

**[SWS\_EthSwt\_00482]**{DRAFT} dIf a filter action is applied on a Ethernet frame (i.e. stream) and the corresponding [EthSwtStreamFilterAction](#page-174-1) [EthSwtStreamFil](#page-174-2)[terActionBlockSource](#page-174-2) set to TRUE, then this Ethernet frame and all sub sequential receptions of Ethernet frames with the same source MAC address shall be

**[SWS\_EthSwt\_00483]**{DRAFT} dIf a filter action is applied on a Ethernet frame (i.e. stream) and the corresponding [EthSwtStreamFilterAction](#page-174-1) has an [EthSwt-](#page-177-3)[StreamFilterActionVlanModification](#page-177-3) configured, then the VLAN-ID of this Ethernet frame shall be modified with the configured VLAN-ID given by [EthSwt-](#page-177-4)

An Ethernet switch determine the egress destination of an Ethernet frame within the forwarding process. An egress destination for an Ethernet frame could include one or multiple destination ports (egress ports). This egress destination could be modified if [EthSwtStreamFilterActionDestinationPortModification](#page-175-2) is configured. The egress destination which is used for the modification is configured as reference to

**[SWS\_EthSwt\_00484]**{DRAFT} dIf a filter action [EthSwtStreamFilterAction-](#page-175-2)[DestinationPortModification](#page-175-2) is configured, then the egress destination which is used for the modification shall be determined according the configured references to egress ports via [EthSwtStreamFilterActionDestinationPortModifica-](#page-176-0)

**[SWS\_EthSwt\_CONSTR\_00485]**{DRAFT} dIf a filter action [EthSwtStreamFilter-](#page-175-2)[ActionDestinationPortModification](#page-175-2) is configured, then this [EthSwtStream-](#page-175-2)[FilterActionDestinationPortModification](#page-175-2) shall reference the same [Eth-](#page-141-1)[SwtPortEgress](#page-141-1) via [EthSwtStreamFilterActionDestinationPortModifi-](#page-176-0)

**[SWS\_EthSwt\_00486]**{DRAFT} dIf a filter action is applied on a Ethernet frame (i.e. stream), the corresponding [EthSwtStreamFilterAction](#page-174-1) has an [Eth-](#page-175-2)[SwtStreamFilterActionDestinationPortModification](#page-175-2) configured and the [EthSwtStreamFilterActionDestinationPortModificationType](#page-176-1) is set to [ETHSWT\\_STREAM\\_EGRESS\\_DESTINATION\\_OVERWRITE](#page-176-2), then the egress destination of this Ethernet frame shall be overwritten with the configured egress destination (see [EthSwtStreamFilterActionDestinationPortModificationE-](#page-176-0)

**[SWS\_EthSwt\_00487]**{DRAFT} dIf a filter action is applied on a Ethernet frame (i.e. stream), the corresponding [EthSwtStreamFilterAction](#page-174-1) has an EthSwtStream-FilterActionDestinationPortModification configured and the [EthSwtStreamFil](#page-176-1)[terActionDestinationPortModificationType](#page-176-1) is set to [ETHSWT\\_STREAM\\_-](#page-176-3) [EGRESS\\_DESTINATION\\_EXTEND](#page-176-3), then the egress destination of this Ethernet frame shall be extended with the configured egress destination (see [EthSwtStreamFil-](#page-176-0)

46 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

[terActionDestinationPortModificationEgressPortRef](#page-176-0)).c*()*

[StreamFilterActionVlanModificationVlanId](#page-177-4).c*()*

[cationEgressPortRef](#page-176-0) exclusively one time.c*()*

blocked.c*()*

the according egress port(s).

[tionEgressPortRef](#page-176-0).c*()*

[gressPortRef](#page-176-0)).c*()*

<span id="page-46-2"></span>**7.1.5.6.3 Per-stream filtering and policing**

(i.e. streams) could always pass through (open gate).c*()*

received Ethernet frame and an traffic class.

be assigned to this Ethernet frame.c*()*

shaping ([EthSwtPortATSScheduler](#page-172-1)).

[graph](#page-35-2) [7.1.5.3.5.1\)](#page-35-2)

*[\(SRS\\_Eth\\_00114\)](#page-18-0)*

streams).

*[00114\)](#page-18-0)*

open gates.

An [EthSwtStreamIdentification](#page-165-1) could exclusively define a per stream filtering and policing ([EthSwtPSFP](#page-168-1)) or a scheduler for asynchornous traffic shaping ([EthSwt-](#page-172-1)[PortATSScheduler](#page-172-1)). The [EthSwtPSFP](#page-168-1) has always an [EthSwtStreamGate](#page-171-2) configured. The state of a gate could be open or close. If a gate is open, then Ethernet frames could pass through for further processing. Otherwise a gate is closed and Ethernet frames are not permitted to pass through. Please note, AUTOSAR supports only

**[SWS\_EthSwt\_CONSTR\_00488]**{DRAFT} dIf a [EthSwtStreamIdentification](#page-165-1) has a [EthSwtPSFP](#page-168-1) configured, then a [EthSwtStreamGate](#page-171-2) shall be configured.c*()*

**[SWS\_EthSwt\_CONSTR\_00489]**{DRAFT} dIf a [EthSwtPSFP](#page-168-1) is configured, then the corresponding Ethernet switch hardware shall be configured such that Ethernet frames

An [EthSwtPSFP](#page-168-1) has the possibility to define a internal priority value (see [EthSwt-](#page-171-1)[StreamGateIPV](#page-171-1)). This internal priority value is used for the traffic class assignment (see [subparagraph](#page-35-2) [7.1.5.3.5.1\)](#page-35-2) of an received Ethernet frame. The internal prioity value is modeled as an 32bit value, but only the least 3 signification bits are considered. Thus, the internal priority value directly matches to the VLAN priority of an

**[SWS\_EthSwt\_00490]**{DRAFT} dIf a [EthSwtPSFP](#page-168-1) is available, the corresponding [EthSwtStreamGate](#page-171-2) has an [EthSwtStreamGateIPV](#page-171-1) (internal priority value) configured and an Ethernet frame pass through the gate, then the internal priority value shall

Note: The internal priority value is used for the traffic class assignment (see [subpara-](#page-35-2)

A [EthSwtPSFP](#page-168-1) has the possibility to define a flow metering ([EthSwtFlowMetering](#page-169-1)). The configuration of the flow metering support to limit the rate of Ethernet frames (i.e.

<span id="page-46-0"></span>**[SWS\_EthSwt\_00491]**{DRAFT} dIf an Ethernet frame match to [EthSwtStreamIden](#page-165-1)[tification](#page-165-1), this Ethernet frame pass the filtering and a [EthSwtFlowMetering](#page-169-1) is available, then this Ethernet frame shall be handled by this [EthSwtFlowMetering](#page-169-1).c

<span id="page-46-1"></span>**[SWS\_EthSwt\_00492]**{DRAFT} dA configured [EthSwtFlowMetering](#page-169-1) shall perform the metering according to the configuration: [EthSwtFlowMeteringColor-](#page-170-0)[Mode](#page-170-0), [EthSwtFlowMeteringCIR](#page-170-1), [EthSwtFlowMeteringCBS](#page-169-2), [EthSwtFlowMe](#page-171-3)[teringEIR](#page-171-3), [EthSwtFlowMeteringEBS](#page-170-2) and [EthSwtFlowMeterCF](#page-169-3)c*[\(SRS\\_Eth\\_-](#page-18-0)*

A [EthSwtStreamIdentification](#page-165-1) could define a scheduler for asynchronous traffic

47 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-47-1"></span>**[SWS\_EthSwt\_00493]**{DRAFT} dIf an Ethernet frame match to [EthSwtStreamIden](#page-165-1)[tification](#page-165-1), this Ethernet frame pass the filtering and a [EthSwtPortATSSched](#page-172-1)[uler](#page-172-1) is available, then a elegibility time shall be assigned to this Ethernet frame and

<span id="page-47-2"></span>**[SWS\_EthSwt\_00494]**{DRAFT} dA configured [EthSwtPortATSScheduler](#page-172-1) shall perform the scheduling according to the following configuration: [EthSwtPor](#page-172-2)[tATSCommitedBurstSize](#page-172-2) , [EthSwtPortATSCommitedInformationRate](#page-173-0) and

Note: [EthSwtATSGroupMaximumResidenceTime](#page-157-3) is available by the referenced [EthSwtPortATSSchedulerGroup](#page-157-4) (referenced via [EthSwtPortATSScheduler-](#page-173-1)

If an Ethernet frame pass all previous processing levels of the forwarding process, then this Ethernet frame has been assigned to a traffic class at ingress side by the processing level "ingress filtering". Additionally, this Ethernet frame has also been assigned to one or multiple egress ports by processing the levels "frame filtering" and "egress filtering". As result, the forwarding process is adding the Ethernet frame to the queue according the traffic class assignment of each egress port where this Ethernet frame has been assigned. [Figure](#page-47-3) [7.9](#page-47-3) shows the linkage between the priority of an received

Ethernet frame and the according egress queue via the traffic class assignment.

Ingress Egress

<span id="page-47-3"></span>**Figure 7.9: Traffic class assignment as linkage between the priority at ingress side and**

48 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

traffic class usage

traffic class to egress

queue assignment Egress queue

scheduled by this [EthSwtPortATSScheduler](#page-172-1).c*[\(SRS\\_Eth\\_00114\)](#page-18-0)*

[EthSwtATSGroupMaximumResidenceTime](#page-157-3).c*[\(SRS\\_Eth\\_00114\)](#page-18-0)*

[GroupRef](#page-173-1)) at the [EthSwtPortIngress](#page-152-2).

<span id="page-47-0"></span>**7.1.5.7 Transmission selection algorithm**

Priority Priority to traffic class

**a queue at egress side**

assignment

TC\_0 maps to Queue\_0

TC\_7 maps to Queue\_7

TC\_... maps to Queue\_…

Each egress port supports up to 8 queues. Each traffic class is mapped to excatly one queue. [Figure](#page-48-1) [7.10](#page-48-1) shows the linkage between the priority of an received Ethernet

Ingress Egress

<span id="page-48-1"></span>**Figure 7.10: Mapping between the priority of an received Ethernet frame and the egress**

May be a Ethernet switch hardware cannot provide 8 queues per egress port. In such a case only a subset of traffic classes should be used. Starting from traffic class 0 in consecutive and ascending order. [Table](#page-48-2) [7.4](#page-48-2) shows an example of traffic class to egress port queue mapping, if only 4 queues are provided by an Ethernet switch hardware.

**Table 7.4: In this table,"Queue" to "Traffic class" at an egress port is depict**

<span id="page-48-0"></span>**[SWS\_EthSwt\_00133]**{OBSOLETE} dReplaced by [\[SWS\\_EthSwt\\_CONSTR\\_00495\]](#page-49-1). The Ethernet switch configuration shall support to configure the linkage between the priority of an received Ethernet frame and the according queue of an egress port via the traffic class assignment. Therefore the priority to traffic class assignment at an ingress port (exclusively either via [EthSwtPortTrafficClassAssignment](#page-154-0) or [Eth-](#page-162-1)[SwtPriorityTrafficClassAssignment](#page-162-1)) and the traffic class to a queue assignment at the egress port ( via [EthSwtPortQueueTrafficClassAssignment](#page-148-1)) shall

49 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-48-2"></span>**Traffic Class Queue (if 4 Queues available)**

0 0 1 1 2 2 3 3

be configured.c*[\(SRS\\_Eth\\_00121\)](#page-19-1)*

frame and the according egress queue via the traffic class assignment.

Determination of priority Regenerated

IPV

PCP

**port queues**

Priority Traffic class (TC) 0..7

AUTOSAR CP R22-11

Egress Port

<span id="page-49-1"></span>**[SWS\_EthSwt\_CONSTR\_00495]**{DRAFT} dThe Ethernet switch configuration shall support to configure the linkage between the priority of an received Ethernet frame and the according queue of an egress port via the traffic class assignment. Therefore the priority to traffic class assignment at an ingress port (exclusively either via [EthSwtPortTrafficClassAssignment](#page-154-0) or [EthSwtPriorityTrafficClassAs](#page-162-1)[signment](#page-162-1)) and the traffic class to a queue assignment at the egress port ( via [EthSwtPortQueueTrafficClassAssignment](#page-148-1)) shall be configured.c*[\(SRS\\_Eth\\_-](#page-19-1)*

<span id="page-49-0"></span>**[SWS\_EthSwt\_00234]** dThe Parameter [EthSwtPortQueueMinimumLength](#page-147-1) shall define the minimum length for one queue of an dedicated egress port.c*[\(SRS\\_Eth\\_-](#page-19-1)*

**Note:** The actual queue length can be longer. The decision on the queue length is most likely to be taken by the Ethernet switch hardware or fixed by the Ethernet switch design. The definition of the minimum queue length in the configuration is supposed to

Each egress queue (see [EthSwtPortQueue](#page-147-2)) has to configure the algorithm to select the Ethernet frames for transmission. Therefore each egress queue has an mandatory sub containter [EthSwtPortEgressQueueTransmissionSelection](#page-148-2). [Eth-](#page-148-2)[SwtPortEgressQueueTransmissionSelection](#page-148-2) defines the selection algorithm via [EthSwtPortEgressQueueTransmissionSelectionAlgorithm](#page-149-1) (e.g. credit based shaper, asynchronous traffic shaper ... a.s.o.). Each [EthSwtPortQueue](#page-147-2) is connected to an port scheduler. The port scheduler has to schedule all connected egress queues. Each port scheduler has an mandatory sub container [EthSwtPortE](#page-144-2)[gressScheduler](#page-144-2) which defines the scheduler algorithm via [EthSwtPortSched](#page-144-3)[ulerAlgorithm](#page-144-3) (e.g. strict priority, weighted round robin ... a.s.o.). Multiple egress schedulers at the same egress port could be configured and connected in an cascaded manner. Thus, the output of an egress scheduler is used as an input for the sub sequential egress port scheduler. [Figure](#page-50-0) [7.11](#page-50-0) shows examples for an egress port

50 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

guarantee that some priorities have enough egress buffer.

*[00121\)](#page-19-1)*

*[00121\)](#page-19-1)*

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

<span id="page-50-0"></span>Transmission selection Traffic class assignment

**Figure 7.11: Examples for an egress port structure**

The port scheduler algorithm schedule its input (either an egress queue or an egress port scheduler) by considering the according properties (e.g. traffic class assignment). Once the port scheduler algorithm has decided which of its input should be handled, the port scheduler select an Ethernet frame from the according egress queue based

• If the transmission selection alogrithm is configured as credit based shaper, then the according egress queue is handled as FIFO. The egress queue has an budget of credits, which is increased in the idle phase and decreased for each transmis-

• If the transmission selection alogrithm is configured as asynchronous traffic shaper, then the according egress queue is handled as queue. Each Ethernet frame of the queue has an assigned eligibility time. According the eligibility time a Ethernet frame is selected from this egress queue. The Ethernet frames are not handled according the arrival in this egress queue, but according the assigned

• If the transmission selection alogrithm is configured as unshaped, then the ac-

• If the transmission selection alogrithm is configured as enhanced traffic shaping,

Note: The parameterization of the egress port influences the latency of Ethernet frames

51 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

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

The configuration of the egress port schedulers is done with the container [EthSwt-](#page-144-2)[PortEgressScheduler](#page-144-2) and its sub-container [EthSwtPortEgressScheduler-](#page-144-4)[Predecessor](#page-144-4) with multiplicity 1 to \*. Egress port scheduler connect its predecessors with the predecessor references [EthSwtPortEgressPredecessorRef](#page-145-1). An egress port scheduler could either have an further egress port scheduler or a egress port

<span id="page-51-2"></span>**[SWS\_EthSwt\_00132]**{OBSOLETE} dReplaced by [\[SWS\\_EthSwt\\_CONSTR\\_00496\]](#page-51-3). The configuration of the Ethernet switch driver shall support different egress port struc-

<span id="page-51-3"></span>**[SWS\_EthSwt\_CONSTR\_00496]**{DRAFT} dThe configuration of the Ethernet switch driver shall support different egress port structures by the configuration [EthSwt-](#page-144-2)

Switch Management enables the possibility to control an Ethernet frame regarding a Switch-Port specific ingress and egress handling as well as providing a Switch-Port specific timestamp. This functionality is essential for other BSW modules, in particular for EthTSyn, which requires Port specific information associated to a time synchroniza-

For an introduction of the basic HW architecture and interaction, please refer to [\[4,](#page-11-6)

if [EthSwtManagementSupportApi](#page-202-0) is set to TRUE.c*[\(SRS\\_BSW\\_00171,](#page-15-4) [SRS\\_Eth\\_-](#page-20-1)*

Note: Switch management APIs support the EthIf to gather / modify Switch-Port spe-

52 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-51-1"></span>**[SWS\_EthSwt\_00240]** dThe Switch driver shall offer Switch management APIs

tures by the configuration [EthSwtPortEgressScheduler](#page-144-2).c*[\(SRS\\_Eth\\_00121\)](#page-19-1)*

queue as predecessor.

[PortEgressScheduler](#page-144-2).c*[\(SRS\\_Eth\\_00121\)](#page-19-1)*

<span id="page-51-0"></span>**7.1.5.8 Switch Management support**

tion or path-delay measurement frame.

• [EthSwt\\_EthRxProcessFrame](#page-87-3)

• [EthSwt\\_EthTxPrepareFrame](#page-88-7)

• [EthSwt\\_EthRxProcessFrame](#page-87-3)

• [EthSwt\\_SetMgmtInfo](#page-90-5)

cific communication attributes.

• [EthSwt\\_EthRxFinishedIndication](#page-88-6)

• [EthSwt\\_EthTxAdaptBufferLength](#page-89-4)

• [EthSwt\\_EthTxProcessFrame](#page-90-6) and

• [EthSwt\\_EthTxFinishedIndication](#page-91-4)

<span id="page-51-4"></span>**[SWS\_EthSwt\_00241]** dThe Switch Driver management APIs

SWS\_EthernetDriver].

*[00125\)](#page-20-1)*

• [EthSwt\\_EthRxFinishedIndication](#page-88-6)

• [EthSwt\\_EthTxAdaptBufferLength](#page-89-4)

• [EthSwt\\_EthTxProcessFrame](#page-90-6) and

• [EthSwt\\_EthTxFinishedIndication](#page-91-4)

shall support the Ethernet Driver to gather the Switch specific management information out of an Ethernet frame for reception or to prepare an Ethernet frame for management mode conformant frame transmission, e.g. the egress route of a frame.c*[\(SRS\\_Eth\\_-](#page-20-1)*

<span id="page-52-3"></span>**[SWS\_EthSwt\_00242]** dThe Switch Driver management APIs [EthSwt\\_EthTxPro](#page-90-6)[cessFrame](#page-90-6) and [EthSwt\\_EthTxFinishedIndication](#page-91-4) shall return immediately, if [EthSwt\\_SetMgmtInfo](#page-90-5) has not been called before a call of [EthSwt\\_EthTxPro-](#page-90-6)

For more details regarding time measurement with Switches, please refer to [\[12,](#page-11-14)

<span id="page-52-2"></span>**[SWS\_EthSwt\_00243]** dThe Switch driver shall access the port specific hardware time stamps if EthSwtPortTimeStampSupport of the port is set to TRUE.c*[\(SRS\\_BSW\\_-](#page-15-4)*

<span id="page-52-5"></span>**[SWS\_EthSwt\_00378]** dIf [EthSwt\\_PortEnableTimeStamp](#page-92-5) is called for a PortIdx, the switch driver shall enable the time-stamping for this port if [EthSwtPortTimeS-](#page-138-0)

<span id="page-52-4"></span>**[SWS\_EthSwt\_00245]** dThe Switch driver shall inform the EthIf about the availability of port specific ingress and egress timestamps using the APIs EthIf\_SwitchIngressTimeStampIndication and EthIf\_SwitchEgressTimeStampIndication , if [EthSwtGlobalTimeSup-](#page-200-1)

**Note:** Global Time support typically requires the activation of the Switch management

<span id="page-52-1"></span>**7.1.5.10 Counter synchronization of Ethernet switches which are connected via**

Some Ethernet Switches provide the possibility to synchronize their internal clock. For Ethernet switches which are connected via uplink ports it is not necessary to measure

53 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

[tampSupport](#page-138-0) is set to TRUE for this port.c*[\(SRS\\_Eth\\_00125\)](#page-20-1)*

[portApi](#page-200-1) is set to TRUE.c*[\(SRS\\_Eth\\_00125\)](#page-20-1)*

support functionality within the Switch device.

**uplink ports**

• [EthSwt\\_EthTxPrepareFrame](#page-88-7)

• [EthSwt\\_SetMgmtInfo](#page-90-5)

[cessFrame](#page-90-6).c*[\(SRS\\_Eth\\_00125\)](#page-20-1)*

<span id="page-52-0"></span>**7.1.5.9 Global Time support**

SWS\_TimeSyncOverEthernet].

*[00171,](#page-15-4) [SRS\\_Eth\\_00125\)](#page-20-1)*

*[00125\)](#page-20-1)*

the delay between the connected uplink ports, if the clock synchronization clock is

**[SWS\_EthSwt\_00408]** dThe Switch driver shall enable clock synchronization with another Ethernet switch to which it is connected via uplink port, if [EthSwtClockSyn-](#page-129-2)

**[SWS\_EthSwt\_CONSTR\_00409]** dThe port specific timestamping (EthSwtPortTime StampSupport) can be set to TRUE, if clock synchronization for connected Ethernet switches is deactivated ([EthSwtClockSynchronizationSupport](#page-129-2) set to FALSE).c

**[SWS\_EthSwt\_CONSTR\_00410]** dThe port specific timestamping ([EthSwtPort-](#page-138-0)[TimeStampSupport](#page-138-0)) can be set to TRUE, if [EthSwtClockSynchronization-](#page-129-2)[Support](#page-129-2) is activated and [EthSwtPortRole](#page-137-0) is not [ETHSWT\\_UP\\_LINK\\_PORT](#page-137-1). Eth SwtPorts with [EthSwtPortRole](#page-137-0) [ETHSWT\\_UP\\_LINK\\_PORT](#page-137-1) are connected to another Ethernet switch and not considered for the time delay compensation, if [EthSwt-](#page-129-2)

There are some situations where the Host controller needs to verify the Switch config-

<span id="page-53-1"></span>**[SWS\_EthSwt\_00292]** dIf the parameter [EthSwtVerifyConfigApi](#page-207-0) is set to TRUE the function [EthSwt\\_VerifyConfig](#page-92-6) shall be used to verify switch configuration.c

**Implementation hint:** As Switch configuration is highly HW-Architecture dependent

In some use cases, it is necessary to stop frame forwarding during the verification

The function [EthSwt\\_VerifyConfig](#page-92-6) could for example do the following steps:

• Stop frame forwarding by calling [EthSwt\\_SetForwardingMode\(](#page-93-4)FALSE).

by calling [EthSwt\\_SetForwardingMode\(](#page-93-4)TRUE)(if disabled in step 1).

• In case the switch configuration is valid then frame forwarding shall be enabled

• In case the switch configuration is not valid then the switch shall be reset and

**Note:** Please note that a reset of the Host Controller does not necessarily need a reset of the connected Switch HW. This needs to be evaluated individually very carefully as a reset raises the risk of uncontrolled communication during reset phase of the host

54 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

activated ([EthSwtClockSynchronizationSupport](#page-129-2) set to TRUE).

[chronizationSupport](#page-129-2) is set to TRUE.c*()*

[ClockSynchronizationSupport](#page-129-2) is activated.c*()*

the steps inside the function are implementation specific.

using the optional function [EthSwt\\_SetForwardingMode](#page-93-4)

<span id="page-53-0"></span>**7.1.5.11 Verification of Configuration**

• Verify the switch configuration

reconfigured.

controller.

*()*

uration.

*[\(SRS\\_Eth\\_00126\)](#page-21-0)*

**Note:** The Verification of the Switch Configuration as described above is just an example how and when this Verification may be done. It is very dependent on the used switch HW as well as the individual HW-Architecture and even Power supply and Reset strategy of the Switch of the ECU how the Configuration is verified or even how it can be verified. The only thing what this Module specifies is the interface to the upper layer

If configured, the Ethernet Switch Driver provides following interfaces to apply Testing

The Availabiliy of these functions is strongly depending on the possibilities of the used

**[SWS\_EthSwt\_00376]** dIf [EthSwtLowPowerModeSupport](#page-201-0) is set to TRUE and at least one EthSwtPort of a Ethernet switch is enabled and the corresponding Ethernet switch HW is in an inactive or low power mode the Ethernet switch HW shall be set

**[SWS\_EthSwt\_00377]** dIf [EthSwtLowPowerModeSupport](#page-201-0) is set to TRUE and no Eth SwtPort for a certain Ethernet switch is enabled, the corresponding Ethernet switch HW

55 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

to an active mode in which forwarding of Ethernet frames is possible.c*()*

to apply some verification on the switch configuration.

<span id="page-54-0"></span>**7.1.5.12 Testing and Diagnostic of Switch Ports**

• [EthSwt\\_GetPortSignalQuality](#page-94-6)

• [EthSwt\\_GetPortIdentifier](#page-94-7)

• [EthSwt\\_GetSwitchIdentifier](#page-95-4)

• [EthSwt\\_GetPortMirrorState](#page-99-5)

• [EthSwt\\_SetPortMirrorState](#page-100-6)

• [EthSwt\\_SetPortLoopbackMode](#page-101-4)

• [EthSwt\\_SetPortTestMode](#page-100-7)

• [EthSwt\\_SetPortTxMode](#page-102-6)

• [EthSwt\\_GetCfgDataRaw](#page-104-5)

• [EthSwt\\_GetCfgDataInfo](#page-105-3)

<span id="page-54-1"></span>**7.1.5.13 Low Power Mode Support**

shall be set to an inactive or low power mode.c*()*

Transceiver-(Phy)-HW.

• [EthSwt\\_WritePortMirrorConfiguration](#page-96-4)

• [EthSwt\\_ReadPortMirrorConfiguration](#page-97-5)

• [EthSwt\\_GetPortCableDiagnosticsResult](#page-103-4)

and diagnostic functionalities

Section 7.2 "Error Handling" of the document [\[8,](#page-11-10) SWS\_BSW General] describes the error handling of the Basic Software in detail. Above all, it constitutes a classification

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error value* Invalid switch index ETHSWT\_E\_INV\_SWITCH\_IDX 0x01 EthSwt module was not initialized ETHSWT\_E\_UNINIT 0x02 Invalid pointer in parameter list ETHSWT\_E\_PARAM\_POINTER 0x03

Invalid switch port index ETHSWT\_E\_INV\_SWITCHPORT\_IDX 0x06 Invalid Controller Index ETHSWT\_E\_INV\_CTRL\_IDX 0x07 Invalid input parameter ETHSWT\_E\_INV\_PARAM 0x08 Invalid configuration ETHSWT\_E\_INIT\_FAILED 0x09

**Note:** Please note that in case of variant pre-compile NULL\_PTR is allowed.

In order to resolve this conflict, this check has been implemented.

<span id="page-55-2"></span>**[SWS\_EthSwt\_00009]** dIf development error detection is enabled, the function [Eth-](#page-65-4)[Swt\\_Init](#page-65-4) shall check the parameter [CfgPtr](#page-65-5) for being valid. If the check fails, [EthSwt\\_Init](#page-65-4) shall raise the development error ETHSWT\_E\_INIT\_FAILED.c*[\(SRS\\_-](#page-16-0)*

<span id="page-55-3"></span>**[SWS\_EthSwt\_00164]** dThe switch driver shall check whether the lower layer driver, i.e. the EthTrcv provides the APIs which can be called by an upper layer module (Eth If) of the switch driver and will be forwarded to the lower layer. In case of missing APIs, the switch driver shall raise the development error ETHSWT\_E\_INV\_API if APIs are missing in the lower layer module.c*[\(SRS\\_BSW\\_00369,](#page-16-1) [SRS\\_BSW\\_00386,](#page-17-3) [SRS\\_-](#page-18-1)*

**Note:** This check will be performed upon calling a certain API. For this check the input parameter SwitchPortIdx and a configuration table which needs to be derived from the configuration of the Ethernet transceiver drivers which are attached to the Ethernet switch driver are necessary. This functionality is necessary if development error tracing is activated. This check is necessary because an Ethernet switch driver API can be called by an upper layer module with the argument SwitchPortIdx. This value of this SwitchPortIdx can be in a valid range, but some Ethernet transceiver driver which are used by the switch driver support the API and some do not support this API.

56 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

ETHSWT\_E\_INV\_API 0x05

scheme consisting of five error types which may occur in BSW modules.

<span id="page-55-0"></span>**7.2 Error Classifications**

the respective subsections below

<span id="page-55-1"></span>**7.2.1 Development Errors**

Invalid API which is not available by another

*[BSW\\_00323,](#page-16-0) [SRS\\_BSW\\_00369\)](#page-16-1)*

<span id="page-55-4"></span>**[SWS\_EthSwt\_00001]** d

c*[\(SRS\\_BSW\\_00385\)](#page-17-2)*

*[Eth\\_00118\)](#page-18-1)*

module

<span id="page-56-0"></span>**[SWS\_EthSwt\_00156]** dThe function [EthSwt\\_SetSwitchPortMode](#page-67-4) shall check whether the EthTrcv\_SetTransceiverMode API of the indexed transceiver driver is available by checking whether for this SwitchPortIdx the corresponding EthTrcv API is available. If this is not the case, the function shall raise the development error ETHSWT\_E\_INV\_API.c*[\(SRS\\_BSW\\_00413,](#page-17-0) [SRS\\_BSW\\_00323,](#page-16-0) [SRS\\_BSW\\_00369,](#page-16-1)*

<span id="page-56-1"></span>**[SWS\_EthSwt\_00157]** dThe function [EthSwt\\_GetSwitchPortMode](#page-68-5) shall check whether the EthTrcv\_GetTransceiverMode API of the indexed transceiver driver is available by checking whether for this SwitchPortIdx the corresponding EthTrcv API is available. If this is not the case, the function shall raise the development error ETHSWT\_E\_INV\_API.c*[\(SRS\\_BSW\\_00413,](#page-17-0) [SRS\\_BSW\\_00323,](#page-16-0) [SRS\\_BSW\\_00369,](#page-16-1)*

<span id="page-56-2"></span>**[SWS\_EthSwt\_00386]** dIf development error detection is activated by EthSwtDev-ErrorDetect, all functions except [EthSwt\\_Init](#page-65-4) shall check that the service [Eth-](#page-65-4)[Swt\\_Init](#page-65-4) was previously called. If the check fails, the function shall raise the devel-

<span id="page-56-3"></span>**[SWS\_EthSwt\_00387]** dIf development error detection is activated by EthSwtDev-ErrorDetect, all functions with input parameter SwitchIdx shall check the parameter for being valid. If the check fails, the functions shall raise the development error ETH-

<span id="page-56-4"></span>**[SWS\_EthSwt\_00389]** dIf development error detection is enabled, all functions with input parameter SwitchPortIdx or PortIdx shall check the parameter for being valid. If the check fails, the functions shall raise the development error ETHSWT\_E\_-

<span id="page-56-5"></span>**[SWS\_EthSwt\_00390]** dIf development error detection is enabled, all functions with input parameter CtrlIdx shall check the parameter for being valid. If the check fails, the functions shall raise the development error ETHSWT\_E\_INV\_CTRL\_IDX.c*[\(SRS\\_-](#page-16-3)*

<span id="page-56-6"></span>**[SWS\_EthSwt\_00391]** dIf development error detection is enabled, all functions with input parameter BufIdx shall check the parameter for being valid. If the check fails, the functions shall raise the development error ETHSWT\_E\_INV\_PARAM.c*[\(SRS\\_BSW\\_-](#page-16-3)*

<span id="page-56-7"></span>**[SWS\_EthSwt\_00392]** dIf development error detection is enabled, all functions with inout or output pointer parameter shall check the parameter for being valid. If the check fails, the functions shall raise the development error ETHSWT\_E\_PARAM\_POINTER.c

<span id="page-56-8"></span>**[SWS\_EthSwt\_00393]** dIf development error tracing is activated by [EthSwtDevEr](#page-193-0)[rorDetect](#page-193-0), the functions which call an Ethernet Transceiver API and do not obtain the functionality directly from the switch port interface shall check whether the API of the indexed transceiver driver is available. If this is not the case, the functions shall

57 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

raise the development error ETHSWT\_E\_INV\_API.c*[\(SRS\\_BSW\\_00350\)](#page-16-3)*

opment error ETHSWT\_E\_UNINIT.c*[\(SRS\\_BSW\\_00350\)](#page-16-3)*

SWT\_E\_INV\_SWITCH\_IDX.c*[\(SRS\\_BSW\\_00350\)](#page-16-3)*

INV\_SWITCH\_IDX.c*[\(SRS\\_BSW\\_00350\)](#page-16-3)*

*[SRS\\_Eth\\_00118\)](#page-18-1)*

*[SRS\\_Eth\\_00118\)](#page-18-1)*

*[BSW\\_00350\)](#page-16-3)*

*[\(SRS\\_BSW\\_00350\)](#page-16-3)*

*[00350\)](#page-16-3)*

<span id="page-57-4"></span>**[SWS\_EthSwt\_00154]** dIf development error detection is activated by EthSwt-DevErrorDetect, the function [EthSwt\\_GetLinkState](#page-71-4) shall check whether the EthTrcv\_GetLinkState API of the indexed transceiver driver is available by checking whether for this SwitchPortIdx the corresponding EthTrcv API is available. If this is not the case, the function shall raise the development error ETHSWT\_E\_INV\_- API.c*[\(SRS\\_Eth\\_00118,](#page-18-1) [SRS\\_Eth\\_00119,](#page-18-2) [SRS\\_BSW\\_00413,](#page-17-0) [SRS\\_BSW\\_00323,](#page-16-0)*

*Type of error Related error code Error value* Initialization of ports is not finished ETHSWT\_INIT\_NOT\_COMPLETED 0x01

Long Description: This production error shall be issued when the switch is not accessible.

5

58 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-57-6"></span>Fail When access to the Ethernet Switch

Pass When access to the Ethernet Switch

fails the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_

succeeds the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_ PREPASSED to DEM.

PREFAILED to DEM.

*[SRS\\_BSW\\_00369\)](#page-16-1)*

<span id="page-57-0"></span>**7.2.2 Runtime Errors**

**[SWS\_EthSwt\_00434]** d

<span id="page-57-1"></span>**7.2.3 Transient Faults**

There are no transient faults.

<span id="page-57-2"></span>**7.2.4 Production Errors**

<span id="page-57-5"></span>**[SWS\_EthSwt\_00113]** d

Detection Criteria:

There are no production errors.

<span id="page-57-3"></span>**7.2.5 Extended Production Errors**

Recommended DTC: N/A

Error Name: ETHSWT\_E\_ACCESS Short Description: Ethernet Switch Access Failure

c*()*

4

**Table 7.5: ETHSWT\_E\_ACCESS**

Short Description: Ethernet switch port and the referenced Ethernet transceiver are in contradicting

Long Description: While getting the Ethernet switch port mode, the Ethernet switch driver detected

**Table 7.6: ETHSWT\_E\_SYNCPORT2PHY**

59 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

an inconsistent state between Ethernet switch port and the referenced Ethernet

Fail When getting the Ethernet switch port

Pass When getting the Ethernet switch port

mode together with the Ethernet transceiver mode and the mode of the two referenced modules was found inconsistent the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_

mode together with the Ethernet transceiver mode and the mode of the two referenced modules was found consistent the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_ PREPASSED to DEM.

PREFAILED to DEM.

Secondary Parameters: N/A Time Required: N/A Monitor Frequency N/A MIL illumination: N/A

Recommended DTC: N/A

Secondary Parameters: N/A Time Required: N/A Monitor Frequency N/A MIL illumination: N/A

c*[\(SRS\\_BSW\\_00385\)](#page-17-2)*

Error Name: ETHSWT\_E\_SYNCPORT2PHY

<span id="page-58-1"></span>modes.

transceiver Mode.

c*[\(SRS\\_BSW\\_00385\)](#page-17-2)*

Detection Criteria:

<span id="page-58-0"></span>**[SWS\_EthSwt\_00395]** d

<span id="page-59-0"></span>**8 API specification**

This chapter lists all types included from the following files:

Rte\_Dem\_Type.h Dem\_EventStatusType Eth\_GeneralTypes.h Eth\_BufIdxType Eth\_GeneralTypes.h Eth\_CounterType Eth\_GeneralTypes.h Eth\_DataType Eth\_GeneralTypes.h Eth\_MacVlanType Eth\_GeneralTypes.h Eth\_ModeType Eth\_GeneralTypes.h Eth\_RxStatsType Eth\_GeneralTypes.h Eth\_TimeStampType

Eth\_GeneralTypes.h Eth\_TxErrorCounterValuesType

Eth\_GeneralTypes.h EthTrcv\_PhyLoopbackModeType Eth\_GeneralTypes.h EthTrcv\_PhyTestModeType Eth\_GeneralTypes.h EthTrcv\_PhyTxModeType

Eth\_GeneralTypes.h EthTrcv\_WakeupReasonType

Mka.h Mka\_ConfidentialityOffsetType (DRAFT) Mka.h Mka\_MacSecConfigType (DRAFT) Mka.h Mka\_SakKeyPtrType (DRAFT) Mka.h Mka\_Stats\_Rx\_ScType (DRAFT) Mka.h Mka\_Stats\_Rx\_SecYType (DRAFT) Mka.h Mka\_Stats\_SecYType (DRAFT) Mka.h Mka\_Stats\_Tx\_ScType (DRAFT) Mka.h Mka\_Stats\_Tx\_SecYType (DRAFT)

Mka.h Mka\_ValidateFramesType (DRAFT)

Rte\_NvM\_Type.h NvM\_BlockIdType Rte\_NvM\_Type.h NvM\_BlockRequestType

Rte\_NvM\_Type.h NvM\_RequestResultType Spi.h Spi\_AsyncModeType Spi.h Spi\_ChannelType Spi.h Spi\_DataBufferType

Spi.h Spi\_NumberOfDataType

5

60 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

Eth\_GeneralTypes.h Eth\_TxStatsType Eth\_GeneralTypes.h EthTrcv\_BaudRateType Eth\_GeneralTypes.h EthTrcv\_CableDiagResultType Eth\_GeneralTypes.h EthTrcv\_DuplexModeType Eth\_GeneralTypes.h EthTrcv\_LinkStateType

*Module Header File Imported Type* Dem Rte\_Dem\_Type.h Dem\_EventIdType

<span id="page-59-1"></span>**8.1 Imported types**

**[SWS\_EthSwt\_00002]** d

Eth

EthTrcv

Mka

NvM

Spi

4

ETHSWT\_STATE\_UNINIT 0x00 Switch is not yet configured ETHSWT\_STATE\_INIT 0x01 Switch driver is initialized

ETHSWT\_STATE\_ACTIVE 0x03 Switch is active *Description* Status supervision used for Development Error Detection. The state shall be available for

61 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-60-9"></span><span id="page-60-8"></span><span id="page-60-6"></span><span id="page-60-5"></span>0x02 Port initialization is completed

Spi.h Spi\_SequenceType

Std\_Types.h Std\_VersionInfoType

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

ETHSWT\_STATE\_ PORTINIT\_COMPLETED

<span id="page-60-7"></span>implementation specific *Type* –

*Comment* – *Description* Implementation specific structure of the post build configuration.

debugging.

c*()*

*Range*

<span id="page-60-0"></span>**8.2 Type definitions**

<span id="page-60-1"></span>**8.2.1 EthSwt\_StateType**

<span id="page-60-4"></span>**[SWS\_EthSwt\_00123]** d

*Name* EthSwt\_StateType *Kind* Enumeration

*Available via* Eth\_GeneralTypes.h

<span id="page-60-2"></span>**8.2.2 EthSwt\_ConfigType**

*Name* EthSwt\_ConfigType

<span id="page-60-3"></span>**[SWS\_EthSwt\_00165]** d

*Kind* Structure

*Available via* EthSwt.h

c*[\(SRS\\_BSW\\_00395\)](#page-17-5)*

*Elements*

c*[\(SRS\\_BSW\\_00406\)](#page-17-4)*

<span id="page-61-7"></span>– If hardware learning disabled, the switch must not learn new MAC addresses

– If hardware learning enabled, the switch learns new MAC addresses

– If software learning enabled, the hardware

host CPU

learning is disabled and the switch forwards packets with an unknown source address to a

<span id="page-61-0"></span>**8.2.3 EthSwt\_MacLearningType**

*Name* EthSwt\_MacLearningType

ETHSWT\_ MACLEARNING\_ HWDISABLED

ETHSWT\_ MACLEARNING\_ HWENABLED

ETHSWT\_ MACLEARNING\_ SWENABLED

*Description* The interpretation of this value

*Available via* Eth\_GeneralTypes.h

<span id="page-61-1"></span>**8.2.4 EthSwt\_MgmtInfoType**

*Name* EthSwt\_MgmtInfoType

*Available via* Eth\_GeneralTypes.h

<span id="page-61-2"></span>**8.2.5 EthSwt\_PortMirrorCfgType**

*Name* EthSwt\_PortMirrorCfgType

srcMacAddrFilter

*Type* Array of uint8

<span id="page-61-8"></span>5

62 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*Size* 6

c*[\(SRS\\_Eth\\_00125\)](#page-20-1)*

<span id="page-61-4"></span>**[SWS\_EthSwt\_91017]** d

*Kind* Structure

*Elements*

<span id="page-61-6"></span>SwitchIdx

SwitchPortIdx

*Type* uint8 *Comment* Switch index

*Type* uint8

*Comment* Port index of the switch

*Description* Type for holding the management information received/transmitted on Switches (ports).

<span id="page-61-5"></span>**[SWS\_EthSwt\_91002]** d

*Kind* Structure

*Elements*

c*[\(SRS\\_Eth\\_00087\)](#page-17-1)*

<span id="page-61-3"></span>**[SWS\_EthSwt\_00227]** d

*Range*

*Kind* Enumeration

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

63 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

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

Configuration. One port mirror configuration is maintained per Ethernet Switch.

*Comment* Specifies the VLAN address 0..4094 which shall be used for

switch. The configuration is written to the Ethernet switch driver by calling EthSwt\_WritePortMirror

<span id="page-63-3"></span>0x01 port mirroring enabled

0x02 port mirroring configuration is not

hardware

supported by Ethernet switch driver or by the Ethernet switch

*Type* uint16

*Available via* Eth\_GeneralTypes.h

<span id="page-63-0"></span>**8.2.6 EthSwt\_PortMirrorStateType**

*Name* EthSwt\_PortMirrorStateType

PORT\_MIRRORING\_

PORT\_MIRRORING\_

configuration per Ethernet switch.

*Range* 0x00 port mirroring disabled

*Description* Type to request or obtain the port mirroring state (enable/disable) for a particular port mirror

*Description* Overlayed return value of Std\_ReturnType for Ethernet switch driver API EthSwt\_WritePortMirror

64 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

configuration are not accessible by the Ethernet switch driver)

Configuration, if the port mirroring configuration is not supported by Ethernet switch driver or by the Ethernet switch hardware (e.g. the configured mirrored traffic direction (see SWS\_EthSwt\_91017 "TrafficDirectionIngressBitMask" and "TrafficDirectionEgressBitMask") for ingress and egress traffic of the same port is not supported, or the addressed Ethernet switch ports within the port mirror

DISABLED

ENABLED

MIRRORING\_

SUPPORTED

CONFIGURATION\_NOT\_

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

<span id="page-63-2"></span>**[SWS\_EthSwt\_91020]** d

*Kind* Enumeration

*Available via* Eth\_GeneralTypes.h

<span id="page-63-1"></span>**8.2.7 EthSwt\_ReturnType**

*Range* ETHSWT\_PORT\_

*Available via* Eth\_GeneralTypes.h

c*()*

**[SWS\_EthSwt\_91033]** d

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

0x01 Object used and EthSwt collects needed data

0x02 Object used and the upper layer does calculations

<span id="page-64-2"></span>0x00 Object unused

<span id="page-64-0"></span>**8.2.8 EthSwt\_MgmtOwner**

*Name* EthSwt\_MgmtOwner *Kind* Enumeration

*Available via* Eth\_GeneralTypes.h

<span id="page-64-1"></span>**8.2.9 EthSwt\_Mgmt\_ObjectType**

*Name* EthSwt\_MgmtObjectType

<span id="page-64-3"></span>Validation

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

*Type* [EthSwt\\_MgmtObjectValidType](#page-65-6)

*Type* Eth\_TimeStampType

*Type* Eth\_TimeStampType

*Type* [EthSwt\\_MgmtInfoType](#page-61-6)

*Type* [EthSwt\\_MgmtOwner](#page-64-2)

*Comment* The ownership of MgmtObj.

definitively unique within the RxIndication() / TxConfirmation() context.c*()*

*Comment* The validation information for the mgmt\_obj.

*Comment* The ingress timestamp value out of the switch.

*Comment* The egress timestamp value out of the switch.

*Description* Provides information about all struct member elements. The ownership gives information whether EthSwt has finished its activities in providing all struct member elements.

**[SWS\_EthSwt\_00433]** dA MgmtObject is just allowed to be owned between EthSwt and only one <UPPER\_LAYER>. The structure element can be identified unambiguously using the DataPtr in Rx- and BufIdx in Tx-context, because both elements are

65 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*Comment* Received/Transmitted Management information of the switches.

UNUSED

LAYER

**[SWS\_EthSwt\_91035]** d

*Range*

c*()*

*Elements*

c*()*

<span id="page-65-0"></span>**8.2.10 EthSwt\_MgmtObjectValidType**

*Name* EthSwt\_MgmtObjectValidType

<span id="page-65-6"></span>IngressTimestampValid

EgressTimestampValid

MgmtInfoValid

*Available via* Eth\_GeneralTypes.h

<span id="page-65-1"></span>**8.3 Function definitions**

<span id="page-65-2"></span>**8.3.1 EthSwt\_Init**

<span id="page-65-3"></span>**[SWS\_EthSwt\_00006]** d

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthSwt.h

c*[\(SRS\\_BSW\\_00101\)](#page-15-5)*

*Service Name* EthSwt\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void EthSwt\_Init (

<span id="page-65-5"></span>)

*Description* Initializes the Ethernet Switch Driver

*Type* Std\_ReturnType

*Type* Std\_ReturnType

*Type* Std\_ReturnType

able to detect inconsistencies.

This is a list of functions provided for upper layer modules.

<span id="page-65-4"></span>[const EthSwt\\_ConfigType\\*](#page-60-7) CfgPtr

*Parameters (in)* CfgPtr Points to the implementation specific structure

66 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*Comment* IngressTimestampValid shall be set to E\_NOT\_OK if ingress timestamp is not available

*Comment* EgressTimestampValid shall be set to E\_NOT\_OK if ingress timestamp is not available.

available(e.g. timeout). *Description* Will be set from EthSwt and marks EthSwt\_MgmtObject as valid or not. So the upper layer will be

*Comment* MgmtInfoValid shall be set to E\_NOT\_OK if ingress timestamp is not

**[SWS\_EthSwt\_91036]** d

*Kind* Structure

*Elements*

c*()*

<span id="page-66-0"></span>**[SWS\_EthSwt\_00007]** dThe function [EthSwt\\_Init](#page-65-4) shall store the access to the con-

<span id="page-66-1"></span>**[SWS\_EthSwt\_00008]** dThe function [EthSwt\\_Init](#page-65-4) shall change the state of all switches controlled by this Switch Driver from [ETHSWT\\_STATE\\_UNINIT](#page-60-8) to [ETHSWT\\_-](#page-60-9)

<span id="page-66-4"></span>**[SWS\_EthSwt\_00421]** dThe EthSwt shall check for enabled port mirror configuration. The enabled port mirror configuration shall be activated by reconfiguring the Ethernet switch hardware according to the port mirror configuration, before frame forwarding is

<span id="page-66-5"></span>**[SWS\_EthSwt\_00422]** dIf the PortMirrorState is set to 0x01 (port mirroring enabled), then the stored port mirror configuration for the given Ethernet switch shall be written to hardware registers of the given Ethernet switch and enable port mirroring.c*[\(SRS\\_-](#page-20-0)*

**[SWS\_EthSwt\_00423]** dIf the PortMirrorState is set to 0x00 (port mirroring disabled) the corresponding hardware registers of the given Ethernet switch shall be reset (to the

<span id="page-66-2"></span>**[SWS\_EthSwt\_00011]** dAfter initialization of the Ethernet switch within the [EthSwt\\_-](#page-120-4) [BackgroundTask](#page-120-4), the Ethernet switch shall enter an inactive or low power mode if [EthSwtLowPowerModeSupport](#page-201-0) is set to TRUE. If [EthSwtLowPowerModeSupport](#page-201-0) is not defined or set to FALSE the Ethernet switch shall enter an active state.c*[\(SRS\\_-](#page-15-5)*

Note: The execution of this function may take a long time (e.g. port structure, VLAN configuration, internal Ethernet switch engine ... a.s.o.) and therefore cannot be called by EcuM or BswM. Instead it should be called e.g. by a background task (see [Eth-](#page-120-4)

**[SWS\_EthSwt\_00374]** dAll Ethernet switch HW ports which are not configured as a EthSwtPort shall be switched off during initialization. This Ethernet switch HW ports

**[SWS\_EthSwt\_00375]** dAll EthSwtPorts shall be set to ETH\_MODE\_DOWN during ini-

<span id="page-66-3"></span>**[SWS\_EthSwt\_00016]** dThe function EthSwt\_SwitchInit shall check the access to the Ethernet Switch hardware, i.e. by trying to read or write registers during the configuration of the switch. If the access to the registers fails, the function shall raise the extended production error [ETHSWT\\_E\\_ACCESS](#page-57-6) and return E\_NOT\_OK.c*[\(SRS\\_BSW\\_-](#page-17-3)*

**Note:** Access to the Ethernet Switch hardware is device dependent, e.g. access

67 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

through the Ethernet Controller Mii, access through SPI, ... etc.

figuration structure for subsequent API calls.c*[\(SRS\\_BSW\\_00101\)](#page-15-5)*

HW's default values) and the port mirroring shall be disabled.c*()*

[STATE\\_INIT](#page-60-9).c*[\(SRS\\_BSW\\_00101\)](#page-15-5)*

being enabled.c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

*[Eth\\_00123\)](#page-20-0)*

*[BSW\\_00101\)](#page-15-5)*

tialization.c*()*

*[00386\)](#page-17-3)*

[Swt\\_BackgroundTask](#page-120-4)).

shall never be switched on during runtimec*()*

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

PortMode ETH\_MODE\_DOWN: Disable the addressed Ethernet switch port at the given Ethernet switch

port at the given Ethernet switch

or ETHSWT\_STATE\_INIT.

<span id="page-67-2"></span>**[SWS\_EthSwt\_00019]** dThe function [EthSwt\\_SetSwitchPortMode](#page-67-4) shall put the indexed port of the switch into the specified mode. If EthSwtPort references an EthTrcv then the function EthTrcv\_SetTransceiverMode of the Ethernet Transceiver Driver shall additionally be called with the corresponding transceiver mode.c*[\(SRS\\_Eth\\_-](#page-18-1)*

**[SWS\_EthSwt\_00396]** dWhen calling the function [EthSwt\\_SetSwitchPortMode](#page-67-4) with mode ETH\_MODE\_DOWN, the EthSwt shall disable the Ethernet switch port directly

**[SWS\_EthSwt\_00397]** dWhen calling the function [EthSwt\\_SetSwitchPortMode](#page-67-4), the function shall check the access to the Ethernet switch driver. If the check fails, the function shall raise the extended production error [ETHSWT\\_E\\_ACCESS](#page-57-6) and return E\_NOT\_OK, otherwise pass the extended production error [ETHSWT\\_E\\_ACCESS](#page-57-6) and re-

<span id="page-67-3"></span>**[SWS\_EthSwt\_00398]** dIf EthSwtPort does not references an EthTrcv, EthSwt shall indicate a mode of the port by the API EthIf\_SwitchPortModeIndication latest

68 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

ETH\_MODE\_ACTIVE: Enable the addressed Ethernet switch

E\_NOT\_OK: The indexed switch port could not be set to Port Mode, or the function is called in state ETHSWT\_STATE\_UNINIT

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST: Enable the addressed Ethernet switch port at the given Ethernet switch and request to trigger a wake-up on the network. (This could be used e.g. for Ethernet hardware which is compatible with the OA TC10)

SwitchPortIdx Index of the port at the addressed switch

<span id="page-67-0"></span>**8.3.2 EthSwt\_SetSwitchPortMode**

*Service Name* EthSwt\_SetSwitchPortMode

<span id="page-67-4"></span>)

*Return value* Std\_ReturnType E\_OK: success

*Description* Enables/disables the indexed switch port

for reduction of power consumption, if it is possible.c*()*

during the next [EthSwt\\_MainFunction](#page-119-8).c*[\(SRS\\_Eth\\_00118\)](#page-18-1)*

*Syntax* Std\_ReturnType EthSwt\_SetSwitchPortMode ( uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_ModeType PortMode

<span id="page-67-1"></span>**[SWS\_EthSwt\_00018]** d

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00118\)](#page-18-1)*

*[00118\)](#page-18-1)*

turn E\_OK.c*()*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

Ethernet switch is disabled ETH\_MODE\_ACTIVE: The Ethernet

E\_NOT\_OK: The mode of the indexed switch port could not be obtained, or the function is called in state ETHSWT\_STATE\_

switch port of the given Ethernet switch is enabled

UNINIT or ETHSWT\_STATE\_INIT.

<span id="page-68-1"></span>**[SWS\_EthSwt\_00022]** dThe function [EthSwt\\_SetSwitchPortMode](#page-67-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwt-](#page-206-0)

<span id="page-68-2"></span>**[SWS\_EthSwt\_00023]** dIf the switch is already in the requested mode E\_OK shall be

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

<span id="page-68-4"></span>**[SWS\_EthSwt\_00026]** dThe function [EthSwt\\_GetSwitchPortMode](#page-68-5) shall read the mode of the indexed port of the switch. If EthSwtPort references an EthTrcv then the function shall additionally call the corresponding function EthTrcv\_Get-

**[SWS\_EthSwt\_00439]** dThe function shall report the active mode always as ETH\_MODE\_ACTIVE, even though the previous requested (via [EthSwt\\_SetSwitch-](#page-67-4)

**[SWS\_EthSwt\_00399]** dIf the obtained modes of the EthSwtPort and the EthTrcv are not aligned, the function [EthSwt\\_GetSwitchPortMode](#page-68-5) shall raise the extended pro-

If EthTrcv\_GetTransceiverMode returns E\_NOT\_OK, the [EthSwt\\_GetSwitch-](#page-68-5)

69 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

TransceiverMode of the Ethernet Transceiver Driver.c*[\(SRS\\_Eth\\_00118\)](#page-18-1)*

[PortMode](#page-67-4)) mode was ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST.c*()*

duction error [ETHSWT\\_E\\_SYNCPORT2PHY](#page-58-1) and return E\_NOT\_OK.

[PortMode](#page-68-5) shall also return E\_NOT\_OK without raising an error.c*()*

*Parameters (out)* SwitchModePtr ETH\_MODE\_DOWN: The Ethernet switch port of the given

returned and no development error shall be raised.c*[\(SRS\\_Eth\\_00118\)](#page-18-1)*

[SetSwitchPortModeApi](#page-206-0).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

<span id="page-68-0"></span>**8.3.3 EthSwt\_GetSwitchPortMode**

*Service Name* EthSwt\_GetSwitchPortMode

<span id="page-68-5"></span>)

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the mode of the indexed switch port

*Syntax* Std\_ReturnType EthSwt\_GetSwitchPortMode ( uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_ModeType\* SwitchModePtr

<span id="page-68-3"></span>**[SWS\_EthSwt\_00025]** d

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00118\)](#page-18-1)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

E\_NOT\_OK: Automatic negotiation could not be started for the indexed switch port, or the function is called in state ETHSWT\_

STATE\_UNINIT or ETHSWT\_STATE\_INIT.

**[SWS\_EthSwt\_00400]** dIf the function [EthSwt\\_GetSwitchPortMode](#page-68-5) is called, the function shall check the access to the Ethernet Switch Driver. If the check fails, the function shall raise the extended production error [ETHSWT\\_E\\_ACCESS](#page-57-6) and return E\_NOT\_OK, otherwise pass the production error [ETHSWT\\_E\\_ACCESS](#page-57-6) and return

<span id="page-69-1"></span>**[SWS\_EthSwt\_00029]** dThe function [EthSwt\\_GetSwitchPortMode](#page-68-5) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwt-](#page-198-0)

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

<span id="page-69-4"></span>**[SWS\_EthSwt\_00032]** dThe function [EthSwt\\_StartSwitchPortAutoNegotia](#page-69-5)[tion](#page-69-5) shall restart the automatic negotiation of the used transmission parameters of the referenced Ethernet transceiver driver by calling the function EthTrcv\_StartAu-

<span id="page-69-2"></span>**[SWS\_EthSwt\_00035]** dThe function [EthSwt\\_StartSwitchPortAutoNegotia](#page-69-5)[tion](#page-69-5) shall be pre compile time configurable On/Off by the configuration parameter:

70 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

[EthSwtStartSwitchPortAutoNegotiationApi](#page-206-1).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

[GetSwitchPortModeApi](#page-198-0).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

<span id="page-69-0"></span>**8.3.4 EthSwt\_StartSwitchPortAutoNegotiation**

*Service Name* EthSwt\_StartSwitchPortAutoNegotiation

*Return value* Std\_ReturnType E\_OK: success

*Description* Starts the auto-negotiation of the indexed switch port

)

*Syntax* Std\_ReturnType EthSwt\_StartSwitchPortAutoNegotiation (

<span id="page-69-5"></span>uint8 SwitchIdx, uint8 SwitchPortIdx

E\_OK.c*()*

<span id="page-69-3"></span>**[SWS\_EthSwt\_00031]** d

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

toNegotiation.c*[\(SRS\\_Eth\\_00087\)](#page-17-1)*

c*[\(SRS\\_Eth\\_00087\)](#page-17-1)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

E\_NOT\_OK: request to check for a wake-up is not accepted

switch ports which reference an EthTrcv. For those Ethernet switch ports the call is forwarded to the referenced EthTrcv. The function could be called in context of an interrupt service routine or

Note: Interrupt service routine consuming time has to be considered, since all EthSwtPorts of the maintained Ethernet switches has to be checked. Therefore the call is forwarded to the referred EthTrcv where the request to check for wake-up is stored. The check of the Ethernet

hardware is done asynchronously in the context of the EthTrcv\_MainFunction.

<span id="page-70-0"></span>**8.3.5 EthSwt\_CheckWakeup**

*Service Name* EthSwt\_CheckWakeup

<span id="page-70-6"></span>)

*Syntax* Std\_ReturnType EthSwt\_CheckWakeup ( uint8 SwitchIdx

on task level

<span id="page-70-1"></span>**8.3.6 EthSwt\_GetSwitchPortWakeupReason**

*Service Name* EthSwt\_GetSwitchPortWakeupReason

)

*Syntax* Std\_ReturnType EthSwt\_GetSwitchPortWakeupReason ( uint8 SwitchIdx, uint8 SwitchPortIdx,

EthTrcv\_WakeupReasonType Reason

<span id="page-70-7"></span>5

71 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

*Description* API is called by EthIf. The Ethernet switch driver request to check for a wake-up at all Ethernet

<span id="page-70-4"></span>**[SWS\_EthSwt\_00440]** dThe function [EthSwt\\_CheckWakeup](#page-70-6) shall iterate over the Ethernet switch ports of the indexed Ethernet switch and forward the call to EthTrcv\_- CheckWakeup for those Ethernet switch ports, which reference an EthTrcv.c*[\(SRS\\_-](#page-18-1)*

<span id="page-70-2"></span>**[SWS\_EthSwt\_00441]** dThe function [EthSwt\\_CheckWakeup](#page-70-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtCheckWakeupApi](#page-192-1)c

*Return value* Std\_ReturnType E\_OK: request to check for a wake-up is accepted

<span id="page-70-5"></span>**[SWS\_EthSwt\_91003]** d

*Service ID [hex]* 0x4c

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00118\)](#page-18-1)*

*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

<span id="page-70-3"></span>**[SWS\_EthSwt\_91040]** d

*Service ID [hex]* 0x4b

*Sync/Async* Synchronous *Reentrancy* Reentrant

*[Eth\\_00118\)](#page-18-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

4

*Parameters (out)* Reason Pointer to structure of least recent wakeup event, which was

*Description* This function obtains the wake up reasons of the the indexed Ethernet switch port by calling Eth

<span id="page-71-2"></span>**[SWS\_EthSwt\_00442]** dThe function [EthSwt\\_GetSwitchPortWakeupReason](#page-70-7) shall read the current wake-up reason of the indexed Ethernet switch port by forwarding the call to EthTrcv\_GetBusWuReason of the referenced EthTrcv. If the indexed Ethernet switch port has no reference to an EthTrcv, the function shall return E\_NOT\_OK.c

<span id="page-71-1"></span>**[SWS\_EthSwt\_00443]** dThe function [EthSwt\\_GetSwitchPortWakeupReason](#page-70-7) shall be pre compile time configurable On/Off by the configuration parameter: [Eth-](#page-199-0)

<span id="page-71-4"></span>EthTrcv\_LinkStateType\* LinkStatePtr

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

*Parameters (out)* LinkStatePtr ETHTRCV\_LINK\_STATE\_DOWN: Switch port is disconnected

5

72 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

[SwtGetSwitchPortWakeupReasonApi](#page-199-0)c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

*Syntax* Std\_ReturnType EthSwt\_GetLinkState ( uint8 SwitchIdx, uint8 SwitchPortIdx,

*Return value* Std\_ReturnType E\_OK: success

*Return value* Std\_ReturnType E\_OK: Ethernet switch port wake up reason request has

Trcv\_GetBusWuReason(...) of the referenced EthTrcv

*Parameters (in)*

*Parameters (inout)* None

*Available via* EthSwt.h

<span id="page-71-0"></span>**8.3.7 EthSwt\_GetLinkState**

*Service Name* EthSwt\_GetLinkState

)

<span id="page-71-3"></span>**[SWS\_EthSwt\_00037]** d

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(SRS\\_Eth\\_00107\)](#page-18-3)*

*[\(SRS\\_Eth\\_00107\)](#page-18-3)*

Switch driver

been accepted.

not been accepted.

SwitchIdx Index of the Ethernet switch within the context of the Ethernet

detected by the Ethernet switch port

E\_NOT\_OK: Ethernet switch port wake up reason request has

ETHTRCV\_LINK\_STATE\_ACTIVE: Switch port is connected

E\_NOT\_OK: Link state of the indexed switch port could not be obtained, or the function is called in state ETHSWT\_STATE\_

UNINIT or ETHSWT\_STATE\_INIT.

SwitchPortIdx Index of the Ethernet switch port index in the context of the Ethernet switch driver

4

<span id="page-72-2"></span>**[SWS\_EthSwt\_00038]** dThe function [EthSwt\\_GetLinkState](#page-71-4) shall read the current (link) state of the indexed switch port. If the indexed Ethernet port references an Ethernet transceiver, the link state shall be obtained by calling the function EthTrcv\_- GetLinkState of the Ethernet Transceiver Driver. If the indexed Ethernet Switch port does not reference an Ethernet transceiver, the state shall be obtained from the MAC interface of the Switch port. If the MAC interface is not able to provide a link state (e.g. Ethernet hardware does not support a link state of the MAC interface), the API shall

• If the current mode of the indexed switch port is ETH\_MODE\_ACTIVE, then

• If the current mode of the indexed switch port is ETH\_MODE\_DOWN, then

<span id="page-72-1"></span>**[SWS\_EthSwt\_00042]** dThe function [EthSwt\\_GetLinkState](#page-71-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwt-](#page-196-0)

<span id="page-72-4"></span>EthTrcv\_BaudRateType\* BaudRatePtr

*Parameters (out)* BaudRatePtr ETHTRCV\_BAUD\_RATE\_10MBIT: 10MBit connection

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

5

73 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

ETHTRCV\_BAUD\_RATE\_100MBIT: 100MBit connection ETHTRCV\_BAUD\_RATE\_1000MBIT: 1000MBit connection ETHTRCV\_BAUD\_RATE\_2500MBIT: 2500MBit connection

*Description* Obtains the link state of the indexed switch port

return the following state which is derived from the current mode:

ETHTRCV\_LINK\_STATE\_ACTIVE shall be returned

ETHTRCV\_LINK\_STATE\_DOWN shall be returned

c*[\(SRS\\_Eth\\_00118,](#page-18-1) [SRS\\_Eth\\_00119\)](#page-18-2)*

<span id="page-72-0"></span>**8.3.8 EthSwt\_GetBaudRate**

*Service Name* EthSwt\_GetBaudRate

)

*Syntax* Std\_ReturnType EthSwt\_GetBaudRate ( uint8 SwitchIdx, uint8 SwitchPortIdx,

<span id="page-72-3"></span>**[SWS\_EthSwt\_00044]** d

*Service ID [hex]* 0x07

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

[GetLinkStateApi](#page-196-0).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00119\)](#page-18-2)*

E\_NOT\_OK: Baud rate of the indexed switch port could not be obtained, or the function is called in state ETHSWT\_STATE\_

UNINIT or ETHSWT\_STATE\_INIT.

4

<span id="page-73-2"></span>**[SWS\_EthSwt\_00045]** dThe function [EthSwt\\_GetBaudRate](#page-72-4) shall read the current baud rate of the indexed switch port. If the indexed Ethernet port reference an Ethernet transceiver, the baud rate shall be obtained by the function EthTrcv\_GetBaudRate of the Ethernet Transceiver Driver. If the indexed Ethernet Switch port does not reference an Ethernet transceiver, the baud rate shall be obtained from the MAC interface of the

<span id="page-73-1"></span>**[SWS\_EthSwt\_00049]** dThe function [EthSwt\\_GetBaudRate](#page-72-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetBaudRateApi](#page-194-0).c

<span id="page-73-5"></span>EthTrcv\_DuplexModeType\* DuplexModePtr

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

<span id="page-73-4"></span>**[SWS\_EthSwt\_00052]** dThe function [EthSwt\\_GetDuplexMode](#page-73-5) shall read the current duplex mode of the indexed switch port. If the indexed Ethernet port reference an Ethernet transceiver, the duplex mode shall be obtained by calling the function

74 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

ETHTRCV\_DUPLEXMODE\_FULL: full duplex connection

UNINIT or ETHSWT\_STATE\_INIT.

E\_NOT\_OK: duplex mode of the indexed switch port could not be obtained, or the function is called in state ETHSWT\_STATE\_

*Parameters (out)* DuplexModePtr ETHTRCV\_DUPLEX\_MODE\_HALF: half duplex connections

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the baud rate of the indexed switch port

*Available via* EthSwt.h

Switch port.c*[\(SRS\\_Eth\\_00118\)](#page-18-1)*

<span id="page-73-0"></span>**8.3.9 EthSwt\_GetDuplexMode**

*Service Name* EthSwt\_GetDuplexMode

)

*Syntax* Std\_ReturnType EthSwt\_GetDuplexMode ( uint8 SwitchIdx, uint8 SwitchPortIdx,

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the duplex mode of the indexed switch port

c*[\(SRS\\_Eth\\_00118\)](#page-18-1)*

*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

<span id="page-73-3"></span>**[SWS\_EthSwt\_00051]** d

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00118\)](#page-18-1)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

EthTrcv\_ GetDuplexMode of the Ethernet Transceiver Driver. If the indexed Ethernet Switch port does not reference an Ethernet transceiver, the duplex mode shall be

<span id="page-74-1"></span>**[SWS\_EthSwt\_00056]** dThe function [EthSwt\\_GetDuplexMode](#page-73-5) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetDuplexMod-](#page-195-0)

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

*Description* Obtains the port over which this MAC-address at the indexed switch can be reached. The result

<span id="page-74-4"></span>**[SWS\_EthSwt\_00061]** dThe function [EthSwt\\_GetPortMacAddr](#page-74-5) shall return the port index over which the given MAC-address is reachable within the indexed switch. If for the PortIdxPtr the maximal possible value (255) is returned the given MAC address cannot be reached via a port of this switch. If multiple ports were found the API returns

<span id="page-74-2"></span>**[SWS\_EthSwt\_00230]** dThe function [EthSwt\\_GetPortMacAddr](#page-74-5) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetPort-](#page-197-0)

75 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

port of this switch. If multiple ports were found the API returns E\_NOT\_OK.

MacAddrPtr MAC-address for which a switch port is searched over which the

E\_NOT\_OK: multiple ports were found

might be used for a DHCP-server which will need the port/MAC-resolution. If for the PortIdxPtr the maximal possible value (255) is returned the given MAC address cannot be reached via a

node with this MAC-address can be reached.

obtained from the MAC interface of the Switch port.c*[\(SRS\\_Eth\\_00118\)](#page-18-1)*

[eApi](#page-195-0).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

<span id="page-74-3"></span>**[SWS\_EthSwt\_00060]** d

*Service ID [hex]* 0x09

*Parameters (inout)* None

*Available via* EthSwt.h

E\_NOT\_OK.c*[\(SRS\\_Eth\\_00087\)](#page-17-1)*

[MacAddrApi](#page-197-0).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

c*[\(SRS\\_Eth\\_00087\)](#page-17-1)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-74-0"></span>**8.3.10 EthSwt\_GetPortMacAddr**

*Service Name* EthSwt\_GetPortMacAddr

)

*Syntax* Std\_ReturnType EthSwt\_GetPortMacAddr ( uint8 SwitchIdx,

*Parameters (out)* PortIdxPtr Pointer to the port index

*Return value* Std\_ReturnType E\_OK: success

<span id="page-74-5"></span>const uint8\* MacAddrPtr, uint8\* PortIdxPtr

arlTable Out: Number of elements which are currently available in

switch consisting of a list of structs with MAC-address, VLAN-ID

E\_NOT\_OK: requested switchIdx is not valid or inactive

<span id="page-75-0"></span>**8.3.11 EthSwt\_GetArlTable**

*Service Name* EthSwt\_GetArlTable

)

*Syntax* Std\_ReturnType EthSwt\_GetArlTable ( uint8 switchIdx,

*Return value* Std\_ReturnType E\_OK: success

shall return the number of copied elements.c*[\(SRS\\_Eth\\_00087\)](#page-17-1)*

<span id="page-75-6"></span>uint16\* numberOfElements,

Eth\_MacVlanType\* arlTableListPointer

*Parameters (in)* switchIdx Index of the switch within the context of the Ethernet Switch Driver *Parameters (inout)* numberOfElements In: Maximum number of elements which can be written into the

*Parameters (out)* arlTableListPointer Returns a pointer to the memory where the ARL table of the

*Description* Obtains the address resolution table of a switch and copies the list into a user provided buffer.

the cache. arlTableListPointer may be NULL\_PTR in this case.

<span id="page-75-4"></span>**[SWS\_EthSwt\_00228]** dThe function [EthSwt\\_GetArlTable](#page-75-6) shall provide a list of structs with MAC-address, VLAN-ID and port for the indexed switch.c*[\(SRS\\_Eth\\_-](#page-17-1)*

<span id="page-75-3"></span>**[SWS\_EthSwt\_00197]** dIf the numberOfElements is greater 0x00, the arlTableList-Pointer shall be filled with up to numberOfElements elements. numberOfElements

<span id="page-75-5"></span>**[SWS\_EthSwt\_00235]** dThe [EthSwt\\_GetArlTable](#page-75-6) API shall return only the numberOfElements if the numberOfElements is set to 0x00. In this case no data will be copied and a NULLPTR can be used for the arlTableListPointer.c*[\(SRS\\_Eth\\_00087\)](#page-17-1)*

<span id="page-75-1"></span>**[SWS\_EthSwt\_00229]** dThe function [EthSwt\\_GetArlTable](#page-75-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetArlTableApi](#page-194-1).c

76 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

the EthSwitch module.

and port shall be stored.

The function will copy all or numberOfElements into the output list. If input value of numberOf Elements is 0 the function will not copy any data but only return the number of valid entries in

<span id="page-75-2"></span>**[SWS\_EthSwt\_00111]** d

*Service ID [hex]* 0x0a

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00087\)](#page-17-1)*

*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

*[00087\)](#page-17-1)*

<span id="page-76-0"></span>**8.3.12 EthSwt\_GetCounterValues**

*Service Name* EthSwt\_GetCounterValues

<span id="page-76-5"></span>)

*Syntax* Std\_ReturnType EthSwt\_GetCounterValues ( uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_CounterType\* CounterPtr

*Return value* Std\_ReturnType E\_OK: success

described at Eth\_CounterType.c*[\(SRS\\_Eth\\_00128\)](#page-21-1)*

*Syntax* Std\_ReturnType EthSwt\_GetRxStats (

*Return value* Std\_ReturnType E\_OK: success

<span id="page-76-6"></span>uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_RxStatsType\* RxStats

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

*Parameters (out)* CounterPtr counter values according to IETF RFC 1757, RFC 1643 and RFC 2233.

*Description* Reads a list with drop counter values of the corresponding port of the switch. The meaning of

<span id="page-76-2"></span>**[SWS\_EthSwt\_00106]** d [EthSwt\\_GetCounterValues](#page-76-5) shall read a list with drop counter values of the corresponding port of the switch. The meaning of these values is

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

5

77 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

Monitoring Management Information Base)

E\_NOT\_OK: drop counter could not be obtained

*Parameters (out)* RxStats List of values according to IETF RFC 2819 (Remote Network

these values is described at Eth\_CounterType.

E\_NOT\_OK: counter values read failure

<span id="page-76-4"></span>**[SWS\_EthSwt\_00231]** d

*Service ID [hex]* 0x0c

*Parameters (inout)* None

*Available via* EthSwt.h

<span id="page-76-1"></span>**8.3.13 EthSwt\_GetRxStats**

*Service Name* EthSwt\_GetRxStats

)

<span id="page-76-3"></span>**[SWS\_EthSwt\_00198]** d

*Service ID [hex]* 0x0d

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(SRS\\_Eth\\_00128\)](#page-21-1)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

4 *Description* Returns a list of statistic counters defined with Eth\_RxTatsType. The majority of these Counters

<span id="page-77-3"></span>**[SWS\_EthSwt\_00199]** d[EthSwt\\_GetRxStats](#page-76-6) shall return a list of statistic counters defined with Eth\_RxStatsType. The majority of these Counters are derived from the

<span id="page-77-1"></span>**[SWS\_EthSwt\_00202]** dThe function [EthSwt\\_GetRxStats](#page-76-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetRxStatsApi](#page-198-1).c

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

*Description* Returns the list of Transmission Statistics out of IETF RFC1213 defined with Eth\_TxStatsType,

<span id="page-77-4"></span>**[SWS\_EthSwt\_00372]** d[EthSwt\\_GetTxStats](#page-77-6) shall return the list of Transmission Statistics out of IETF RFC1213 defined with Eth\_TxStatsType, where the maximal possible value shall denote an invalid value, e.g. this counter is not available.c

<span id="page-77-2"></span>**[SWS\_EthSwt\_00362]** dThe function [EthSwt\\_GetTxStats](#page-77-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetTxStatsApi](#page-200-2).c

78 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

E\_NOTOK: Tx-statistics could not be obtained

where the maximal possible value shall denote an invalid value, e.g. this counter is not

*Parameters (out)* TxStats List of values to read statistic values for transmission.

are derived from the IETF RFC2819.

*Available via* EthSwt.h

IETF RFC2819.c*[\(SRS\\_Eth\\_00128\)](#page-21-1)*

c*[\(SRS\\_Eth\\_00128\)](#page-21-1)*

*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

<span id="page-77-0"></span>**8.3.14 EthSwt\_GetTxStats**

*Service Name* EthSwt\_GetTxStats

)

*Syntax* Std\_ReturnType EthSwt\_GetTxStats (

*Return value* Std\_ReturnType E\_OK: success

available.

<span id="page-77-6"></span>uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_TxStatsType\* TxStats

<span id="page-77-5"></span>**[SWS\_EthSwt\_91001]** d

*Service ID [hex]* 0x20

*Parameters (inout)* None

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00128\)](#page-21-1)*

*[\(SRS\\_Eth\\_00128\)](#page-21-1)*

*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-78-0"></span>**8.3.15 EthSwt\_GetTxErrorCounterValues**

*Service Name* EthSwt\_GetTxErrorCounterValues

)

*Return value* Std\_ReturnType E\_OK: success,

*Syntax* Std\_ReturnType EthSwt\_GetTxErrorCounterValues ( uint8 SwitchIdx, uint8 SwitchPortIdx,

<span id="page-78-6"></span>Eth\_TxErrorCounterValuesType\* TxStats

*Parameters (out)* TxStats List of values to read statistic error counter values for

value, e.g. this counter is not available.

invalid value, e.g. this counter is not available.c*[\(SRS\\_Eth\\_00128\)](#page-21-1)*

[GetTxErrorCounterValuesApi](#page-199-1).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

*Syntax* Std\_ReturnType EthSwt\_GetSwitchReg ( uint8 SwitchIdx, uint32 page, uint32 register, uint32\* registerContent

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Drive SwitchPortIdx Index of the port at the addressed switch

*Description* Returns the list of Transmission Error Counters out of IETF RFC1213 and RFC1643 defined

<span id="page-78-4"></span>**[SWS\_EthSwt\_00373]** d[EthSwt\\_GetTxErrorCounterValues](#page-78-6) returns the list of Transmission Error Counters out of IETF RFC1213 and RFC1643 defined with Eth\_- TxErrorCounterValuesType, where the maximal possible value shall denote an

<span id="page-78-2"></span>**[SWS\_EthSwt\_00370]** dThe function [EthSwt\\_GetTxErrorCounterValues](#page-78-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwt-](#page-199-1)

5

79 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

transmission.

E\_NOTOK: Tx-statistics could not be obtained

with Eth\_TxErrorCounterValuesType, where the maximal possible value shall denote an invalid

<span id="page-78-5"></span>**[SWS\_EthSwt\_91000]** d

*Service ID [hex]* 0x21

*Parameters (inout)* None

*Available via* EthSwt.h

<span id="page-78-1"></span>**8.3.16 EthSwt\_GetSwitchReg**

*Service Name* EthSwt\_GetSwitchReg

<span id="page-78-7"></span>)

<span id="page-78-3"></span>**[SWS\_EthSwt\_00206]** d

*Service ID [hex]* 0x0e

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(SRS\\_Eth\\_00128\)](#page-21-1)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

4

<span id="page-79-2"></span>**[SWS\_EthSwt\_00207]** dThe function [EthSwt\\_GetSwitchReg](#page-78-7) shall read the content

<span id="page-79-1"></span>**[SWS\_EthSwt\_00210]** dThe function [EthSwt\\_GetSwitchReg](#page-78-7) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetSwitchRe-](#page-199-2)

> page Address of a register page register Address of a register

registerContent Content of the addresses register

<span id="page-79-4"></span>**[SWS\_EthSwt\_00212]** dThe function [EthSwt\\_SetSwitchReg](#page-79-5) shall write the content

80 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

page Address of a register page

register Address of a register

*Parameters (out)* registerContent Content of the addresses register

*Return value* Std\_ReturnType E\_OK: success

*Description* Generic API for reading the content of a switch register

*Parameters (in)*

*Parameters (inout)* None

*Available via* EthSwt.h

[gApi](#page-199-2).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

<span id="page-79-3"></span>**[SWS\_EthSwt\_00211]** d

*Service ID [hex]* 0x0f

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

to the switch register.c*[\(SRS\\_Eth\\_00120\)](#page-19-2)*

c*[\(SRS\\_Eth\\_00120\)](#page-19-2)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-79-0"></span>**8.3.17 EthSwt\_SetSwitchReg**

*Service Name* EthSwt\_SetSwitchReg

<span id="page-79-5"></span>)

*Syntax* Std\_ReturnType EthSwt\_SetSwitchReg ( uint8 SwitchIdx, uint32 page, uint32 register, uint32 registerContent

*Return value* Std\_ReturnType E\_OK: success

*Description* Generic API for writing the content of a switch register

of a switch register.c*[\(SRS\\_Eth\\_00120\)](#page-19-2)*

c*[\(SRS\\_Eth\\_00120\)](#page-19-2)*

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

E\_NOT\_OK: drop counter could not be obtained

E\_NOT\_OK: drop counter could not be obtained

<span id="page-80-1"></span>**[SWS\_EthSwt\_00215]** dThe function [EthSwt\\_SetSwitchReg](#page-79-5) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtSetSwitchRe-](#page-206-2)

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

E\_NOT\_OK: Content of the transceiver could not be obtained, or the function is called in state ETHSWT\_STATE\_UNINIT or

SwitchPortIdx Index of the port at the addressed switch

<span id="page-80-3"></span>**[SWS\_EthSwt\_00217]** dThe function [EthSwt\\_ReadTrcvRegister](#page-80-5) shall read the specified transceiver register through the MII or SPI of the indexed switch port.c*[\(SRS\\_-](#page-18-1)*

<span id="page-80-2"></span>**[SWS\_EthSwt\_00220]** dThe function [EthSwt\\_ReadTrcvRegister](#page-80-5) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtReadTr-](#page-204-0)

81 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

ETHSWT\_STATE\_INIT.

RegIdx Index of the register

[gApi](#page-206-2).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

<span id="page-80-4"></span>**[SWS\_EthSwt\_00216]** d

*Service ID [hex]* 0x10

*Parameters (inout)* None

*Available via* EthSwt.h

*[Eth\\_00118,](#page-18-1) [SRS\\_Eth\\_00120\)](#page-19-2)*

[cvRegisterApi](#page-204-0).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

c*[\(SRS\\_Eth\\_00120\)](#page-19-2)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-80-0"></span>**8.3.18 EthSwt\_ReadTrcvRegister**

*Service Name* EthSwt\_ReadTrcvRegister

<span id="page-80-5"></span>)

*Syntax* Std\_ReturnType EthSwt\_ReadTrcvRegister ( uint8 SwitchIdx, uint8 SwitchPortIdx, uint8 RegIdx, uint16\* RegValPtr

*Parameters (out)* RegValPtr Pointer to the register content

*Description* Generic API for reading the content of a transceiver register

*Return value* Std\_ReturnType E\_OK: success

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

E\_NOT\_OK: Content given by RegVal could not be written to the given register (RegIdx) of the transceiver, or the function is called in state ETHSWT\_STATE\_UNINIT or ETHSWT\_STATE\_INIT.

SwitchPortIdx Index of the port at the addressed switch

RegVal Content for the indexed register

<span id="page-81-4"></span>**[SWS\_EthSwt\_00222]** dThe function [EthSwt\\_WriteTrcvRegister](#page-81-6) shall write the specified transceiver register through the MII or SPI of the indexed switch port.c*[\(SRS\\_-](#page-18-1)*

<span id="page-81-2"></span>**[SWS\_EthSwt\_00225]** dThe function [EthSwt\\_WriteTrcvRegister](#page-81-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtWriteTr-](#page-208-0)

5

82 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

RegIdx Index of the register

<span id="page-81-0"></span>**8.3.19 EthSwt\_WriteTrcvRegister**

*Service Name* EthSwt\_WriteTrcvRegister

<span id="page-81-6"></span>)

*Return value* Std\_ReturnType E\_OK: success

*Description* Generic API for writing the content of a transceiver register

*Syntax* Std\_ReturnType EthSwt\_WriteTrcvRegister ( uint8 SwitchIdx, uint8 SwitchPortIdx, uint8 RegIdx, uint16 RegVal

<span id="page-81-5"></span>**[SWS\_EthSwt\_00221]** d

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*[Eth\\_00118,](#page-18-1) [SRS\\_Eth\\_00120\)](#page-19-2)*

<span id="page-81-1"></span>**8.3.20 EthSwt\_EnableVlan**

*Service Name* EthSwt\_EnableVlan

)

*Syntax* Std\_ReturnType EthSwt\_EnableVlan (

<span id="page-81-7"></span>uint8 SwitchIdx, uint8 SwitchPortIdx, uint16 VlanId, boolean Enable

<span id="page-81-3"></span>**[SWS\_EthSwt\_00172]** d

*Service ID [hex]* 0x12

*Sync/Async* Synchronous

[cvRegisterApi](#page-208-0).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

c*[\(SRS\\_Eth\\_00120\)](#page-19-2)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

4

port

<span id="page-82-4"></span>**[SWS\_EthSwt\_00173]** dThe function [EthSwt\\_EnableVlan](#page-81-7) shall enable or disable a pre-configured VLAN at a certain port of a switch.c*[\(SRS\\_Eth\\_00121,](#page-19-1) [SRS\\_Eth\\_00114\)](#page-18-0)*

<span id="page-82-1"></span>**[SWS\_EthSwt\_00177]** dThe function [EthSwt\\_EnableVlan](#page-81-7) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtEnableVlanApi](#page-194-2).c

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

was not accepted

*Return value* Std\_ReturnType E\_OK: Request to persistently store the MAC/Port table was accepted

*Description* Trigger the storage/reset of the configuration of the learned MAC/Port tables of a switch in a

<span id="page-82-3"></span>**[SWS\_EthSwt\_00087]** dThe function [EthSwt\\_StoreConfiguration](#page-82-5) shall request to store the configuration of the learned MAC/Port tables of a switch in a persistent manner. This can be done in two ways: 1.) Reading out the parameters and storing

83 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

persistent manner and will be used by e.g. CDD.

SwitchPortIdx Index of the port at the addressed switch

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

VlanId VLAN-ID to a preconfigured configuration on the given ingress

Enable 1 = VLAN-configuration enabled 0 = VLAN-configuration disabled (frames with given VLAN-ID will be dropped)

E\_NOT\_OK: buffer level could not be obtained

E\_NOT\_OK: Request to persistently store the MAC/Port table

*Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

<span id="page-82-2"></span>**[SWS\_EthSwt\_00086]** d

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00087,](#page-17-1) [SRS\\_Eth\\_00122\)](#page-19-0)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(SRS\\_Eth\\_00121,](#page-19-1) [SRS\\_Eth\\_00114\)](#page-18-0)*

<span id="page-82-0"></span>**8.3.21 EthSwt\_StoreConfiguration**

*Service Name* EthSwt\_StoreConfiguration

<span id="page-82-5"></span>)

*Syntax* Std\_ReturnType EthSwt\_StoreConfiguration ( uint8 SwitchIdx

*Return value* Std\_ReturnType E\_OK: success

*Description* Enables or disables a pre-configured VLAN at a certain port of a switch.

*Parameters (in)*

them in the NV-RAM of the host CPU using the NV-RAM manager. 2.) Advising the

In both alternatives [<EthSwtPersistentConfigurationResultCallback>](#page-119-9) shall be invoked if [EthSwtPersistentConfigurationResultCallback](#page-202-1) is configured. In case of storage to switch local NV-RAM, JobResult shall be set to NVM\_REQ\_OK to indicate success or to NVM\_REQ\_NOT\_OK to indicate failure.c*[\(SRS\\_Eth\\_00087,](#page-17-1) [SRS\\_-](#page-19-0)*

<span id="page-83-1"></span>**[SWS\_EthSwt\_00090]** dThe function [EthSwt\\_StoreConfiguration](#page-82-5) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtStoreCon-](#page-207-1)

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

*Description* The function shall request to reset and store the configuration of the learned MAC/Port tables of

<span id="page-83-3"></span>**[SWS\_EthSwt\_00092]** dThe function [EthSwt\\_ResetConfiguration](#page-83-4) shall request to reset the configuration of the learned MAC/Port tables of a switch in a persistent manner. This can be done in two ways: 1.) Overwriting the learned parameters in the NV-RAM of the host CPU with preconfigured default values. 2.) Advising the switch to

In both alternatives [<EthSwtPersistentConfigurationResultCallback>](#page-119-9) shall be invoked if [EthSwtPersistentConfigurationResultCallback](#page-202-1) is configured. In case of storage to switch local NV-RAM, JobResult shall be set to NVM\_REQ\_OK to indicate success or to NVM\_REQ\_NOT\_OK to indicate failure.c*[\(SRS\\_Eth\\_00122,](#page-19-0) [SRS\\_-](#page-17-1)*

84 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

was not accepted

a Ethernet switch in a persistent manner. This could be used by e.g. a CDD.

E\_NOT\_OK: Request to persistently reset the MAC/Port table

*Return value* Std\_ReturnType E\_OK: Request to persistently reset the MAC/Port table was accepted

switch to store the configuration data in its local NV-RAM.

[figurationApi](#page-207-1).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

<span id="page-83-0"></span>**8.3.22 EthSwt\_ResetConfiguration**

*Service Name* EthSwt\_ResetConfiguration

<span id="page-83-4"></span>)

*Syntax* Std\_ReturnType EthSwt\_ResetConfiguration ( uint8 SwitchIdx

<span id="page-83-2"></span>**[SWS\_EthSwt\_00091]** d

*Service ID [hex]* 0x14

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*[Eth\\_00087\)](#page-17-1)*

c*[\(SRS\\_Eth\\_00087,](#page-17-1) [SRS\\_Eth\\_00122\)](#page-19-0)*

reset the learned configuration data in its local NV-RAM.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*[Eth\\_00122\)](#page-19-0)*

<span id="page-84-1"></span>**[SWS\_EthSwt\_00095]** dThe function [EthSwt\\_ResetConfiguration](#page-83-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtResetCon-](#page-204-1)

<span id="page-84-5"></span>[EthSwt\\_MacLearningType](#page-61-7) MacLearningMode

SwitchPortIdx Index of the port at the addressed switch

*Description* Sets the MAC learning mode in one of the tree modes: 1.) HW learning enabled, 2.) Hardware

the switch hardware needs to support the different learning modes.

<span id="page-84-4"></span>**[SWS\_EthSwt\_00183]** dThe function [EthSwt\\_SetMacLearningMode](#page-84-5) shall set the MAC learning mode according to [EthSwt\\_MacLearningType](#page-61-7).c*[\(SRS\\_Eth\\_00122,](#page-19-0)*

**Note:** This feature is hardware dependent, i.e. the switch hardware needs to support

<span id="page-84-2"></span>**[SWS\_EthSwt\_00186]** dThe function [EthSwt\\_SetMacLearningMode](#page-84-5) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtSet-](#page-204-2)

85 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

learning disabled, 3.) Software learning enabled. Note: This feature is hardware dependent, i.e.

E\_NOT\_OK: configuration could be persistently reset

MacLearningMode Defines whether MAC addresses shall be learned and if they shall be learned in software or hardware.

[figurationApi](#page-204-1).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

<span id="page-84-0"></span>**8.3.23 EthSwt\_SetMacLearningMode**

*Service Name* EthSwt\_SetMacLearningMode

)

*Return value* Std\_ReturnType E\_OK: success

*Syntax* Std\_ReturnType EthSwt\_SetMacLearningMode ( uint8 SwitchIdx, uint8 SwitchPortIdx,

<span id="page-84-3"></span>**[SWS\_EthSwt\_00182]** d

*Service ID [hex]* 0x15

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*[SRS\\_Eth\\_00087\)](#page-17-1)*

the different modes.

c*[\(SRS\\_Eth\\_00087,](#page-17-1) [SRS\\_Eth\\_00122\)](#page-19-0)*

[MacLearningModeApi](#page-204-2).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-85-0"></span>**8.3.24 EthSwt\_GetMacLearningMode**

*Service Name* EthSwt\_GetMacLearningMode

)

*Return value* Std\_ReturnType E\_OK: success

*Syntax* Std\_ReturnType EthSwt\_GetMacLearningMode ( uint8 SwitchIdx, uint8 SwitchPortIdx,

<span id="page-85-6"></span>[EthSwt\\_MacLearningType\\*](#page-61-7) MacLearningMode

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

shall be learned in software or hardware.

3.) Software learning enabled. Note: This feature is hardware dependent, i.e. the switch

E\_NOT\_OK: configuration could be persistently reset

*Parameters (out)* MacLearningMode Defines whether MAC addresses shall be learned and if they

*Description* Returns the MAC learning mode, i.e. 1.) HW learning enabled, 2.) Hardware learning disabled,

<span id="page-85-5"></span>**[SWS\_EthSwt\_00188]** dThe function [EthSwt\\_GetMacLearningMode](#page-85-6) shall return the MAC learning mode according to [EthSwt\\_MacLearningType](#page-61-7).c*[\(SRS\\_Eth\\_-](#page-17-1)*

**Note:** This feature is hardware dependent, i.e. the switch hardware needs to support

<span id="page-85-2"></span>**[SWS\_EthSwt\_00191]** dThe function [EthSwt\\_GetMacLearningMode](#page-85-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGet-](#page-196-1)

hardware needs to support the different learning modes

<span id="page-85-4"></span>**[SWS\_EthSwt\_00187]** d

*Service ID [hex]* 0x16

*Parameters (inout)* None

*Available via* EthSwt.h

the different learning modes.

<span id="page-85-3"></span>**[SWS\_EthSwt\_00125]** d

*Service ID [hex]* 0x17

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

[MacLearningModeApi](#page-196-1).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

<span id="page-85-1"></span>**8.3.25 EthSwt\_NvmSingleBlockCallback**

*Service Name* EthSwt\_NvmSingleBlockCallback

)

*Syntax* Std\_ReturnType EthSwt\_NvmSingleBlockCallback (

NvM\_BlockRequestType BlockRequest, NvM\_RequestResultType JobResult

<span id="page-85-7"></span>5

86 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

c*[\(SRS\\_Eth\\_00087\)](#page-17-1)*

*[00087\)](#page-17-1)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

4

*Parameters (in)*

*[00087\)](#page-17-1)*

*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

<span id="page-86-1"></span>**[SWS\_EthSwt\_00058]** d

*Service ID [hex]* 0x18

*Sync/Async* Synchronous

<span id="page-86-0"></span>**8.3.26 EthSwt\_GetVersionInfo**

*Service Name* EthSwt\_GetVersionInfo

*Syntax* void EthSwt\_GetVersionInfo (

)

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt\_NvM.h

c*[\(SRS\\_Eth\\_00087,](#page-17-1) [SRS\\_Eth\\_00122\)](#page-19-0)*

*[\(SRS\\_Eth\\_00122,](#page-19-0) [SRS\\_Eth\\_00087\)](#page-17-1)*

*Return value* Std\_ReturnType E\_OK: success

reset in the the NV RAM.c*[\(SRS\\_Eth\\_00122,](#page-19-0) [SRS\\_Eth\\_00087\)](#page-17-1)*

request has been finished unsuccessfully.c*[\(SRS\\_BSW\\_00369\)](#page-16-1)*

resetted.

block job

successfully *Description* Function will be called by the NVRAMManager after the switch configuration has been stored or

<span id="page-86-4"></span>**[SWS\_EthSwt\_00126]** dThe function [EthSwt\\_NvmSingleBlockCallback](#page-85-7) shall be called by the NVRAMManager [\[13\]](#page-11-15) after the switch configuration has been stored or

<span id="page-86-6"></span>**[SWS\_EthSwt\_00196]** dThe function [EthSwt\\_NvmSingleBlockCallback](#page-85-7) shall call the function <user>\_PersistentConfigurationResult to provide the JobResult to the caller of [EthSwt\\_StoreConfiguration](#page-82-5) or [EthSwt\\_ResetConfiguration](#page-83-4).c

<span id="page-86-5"></span>**[SWS\_EthSwt\_00127]** dThe function [EthSwt\\_NvmSingleBlockCallback](#page-85-7) shall always return E\_OK according to SWS\_NvM\_00368.c*[\(SRS\\_Eth\\_00122,](#page-19-0) [SRS\\_Eth\\_-](#page-17-1)*

<span id="page-86-3"></span>**[SWS\_EthSwt\_00128]** dThe function [EthSwt\\_NvmSingleBlockCallback](#page-85-7) shall raise a development error if the JobResult equals NVM\_REQ\_NOT\_OK, i.e. the write

**Note:** Please note that a production error at this point is not necessary because the

<span id="page-86-2"></span>**[SWS\_EthSwt\_00129]** dThe function [EthSwt\\_NvmSingleBlockCallback](#page-85-7) shall be pre compile time configurable On/Off by the existence of the container [EthSwtNvm](#page-133-1).c

NvM will raise also a production error if the write to NV RAM was not successful.

<span id="page-86-7"></span>Std\_VersionInfoType\* VersionInfoPtr

5

87 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

BlockRequest The request type (read, write, ... etc.) of the previous processed

JobResult Covers the job result of the previous processed single block job.

E\_NOT\_OK: Callback function has not been processed

4

*Parameters (out)* VersionInfoPtr Pointer to where to store the version information of this module.

<span id="page-87-1"></span>**[SWS\_EthSwt\_00124]** dThe function [EthSwt\\_GetVersionInfo](#page-86-7) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtVersionIn-](#page-207-2)

*Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Return value* None

c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

*Available via* EthSwt.h

[foApi](#page-207-2).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

<span id="page-87-2"></span>**[SWS\_EthSwt\_91004]** d

*Service ID [hex]* 0x23

*Parameters (inout)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EthSwt\_Eth.h

c*[\(SRS\\_Eth\\_00125\)](#page-20-1)*

<span id="page-87-0"></span>**8.3.27 EthSwt\_EthRxProcessFrame**

*Service Name* EthSwt\_EthRxProcessFrame

)

*Syntax* Std\_ReturnType EthSwt\_EthRxProcessFrame ( uint8 CtrlIdx,

*Parameters (in)* CtrlIdx Ethernet Controller index

*Parameters (out)* IsMgmtFrameOnlyPtr Information about the kind of frame

*Return value* Std\_ReturnType E\_OK: Frame successfully processed

<span id="page-87-3"></span>Eth\_BufIdxType BufIdx, uint8\*\* DataPtr, uint16\* LengthPtr,

boolean\* IsMgmtFrameOnlyPtr

BufIdx Ethernet Rx Buffer index

frame

frame

*Description* Function inspects the Ethernet frame passed by the data pointer for management information and stores it for later use in EthSwt\_EthRxFinishedIndication().

88 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

LengthPtr IN: Pointer to the length of the frame received

information length.

normal communication.

processed in common receive process

E\_NOT\_OK: Frame processing failed

DataPtr IN: Pointer to the position of the EtherType of a common Ethernet

OUT: Pointer to the position of the EtherType in the management

FALSE: Frame is not only for management purpose, but also for

TRUE: Frame is only for management purpose and must not be

OUT: Pointer to the length decreased by the management

*Description* Returns the version information of this module.

<span id="page-88-2"></span>**[SWS\_EthSwt\_00249]** dThe function [EthSwt\\_EthRxProcessFrame](#page-87-3) shall be pre compile time configurable ON/OFF by the configuration parameter: [EthSwtManage-](#page-202-0)

[mentSupportApi](#page-202-0) .c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

<span id="page-88-0"></span>**8.3.28 EthSwt\_EthRxFinishedIndication**

*Service Name* EthSwt\_EthRxFinishedIndication

<span id="page-88-6"></span>)

*Syntax* Std\_ReturnType EthSwt\_EthRxFinishedIndication ( uint8 CtrlIdx, Eth\_BufIdxType BufIdx

*Parameters (in)* CtrlIdx Ethernet Controller index

[ManagementSupportApi](#page-202-0) .c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

*Syntax* Std\_ReturnType EthSwt\_EthTxPrepareFrame ( uint8 CtrlIdx,

*Parameters (in)* CtrlIdx Ethernet Controller index

<span id="page-88-7"></span>Eth\_BufIdxType BufIdx, uint8\*\* DataPtr, uint16\* LengthPtr

BufIdx Ethernet Rx Buffer index

5

89 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-88-1"></span>**8.3.29 EthSwt\_EthTxPrepareFrame**

*Service Name* EthSwt\_EthTxPrepareFrame

)

*Return value* Std\_ReturnType E\_OK: Frame successfully processed

BufIdx Ethernet Rx Buffer index

*Description* Indication for a finished receive process for a specific Ethernet frame, which results in providing

<span id="page-88-3"></span>**[SWS\_EthSwt\_00253]** dThe function [EthSwt\\_EthRxFinishedIndication](#page-88-6) shall be pre compile time configurable ON/OFF by the configuration parameter: [EthSwt-](#page-202-0)

the management information retrieved during EthSwt\_EthRxProcessFrame().

E\_NOT\_OK: Frame processing failed

<span id="page-88-4"></span>**[SWS\_EthSwt\_91005]** d

*Service ID [hex]* 0x24

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EthSwt\_Eth.h

c*[\(SRS\\_Eth\\_00125\)](#page-20-1)*

<span id="page-88-5"></span>**[SWS\_EthSwt\_91006]** d

*Service ID [hex]* 0x25

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

OUT: Pointer to the position of the EtherType in the management

OUT: Pointer to the modified length needed for buffer and

OUT: Pointer to the modified length needed for buffer and

4

frame

*Parameters (inout)*

*Parameters (out)* None

c*[\(SRS\\_Eth\\_00125\)](#page-20-1)*

<span id="page-89-3"></span>**[SWS\_EthSwt\_91007]** d

*Service ID [hex]* 0x26

*Parameters (in)* None

*Parameters (out)* None *Return value* None

c*[\(SRS\\_Eth\\_00125\)](#page-20-1)*

*Available via* EthSwt\_Eth.h

[agementSupportApi](#page-202-0) .c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EthSwt\_Eth.h

[mentSupportApi](#page-202-0) .c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

<span id="page-89-0"></span>**8.3.30 EthSwt\_EthTxAdaptBufferLength**

*Service Name* EthSwt\_EthTxAdaptBufferLength

)

*Syntax* void EthSwt\_EthTxAdaptBufferLength ( uint16\* LengthPtr

frame

*Description* Prepares the Ethernet frame for common Ethernet communication (frame shall be handled by

<span id="page-89-1"></span>**[SWS\_EthSwt\_00257]** dThe function [EthSwt\\_EthTxPrepareFrame](#page-88-7) shall be pre compile time configurable ON/OFF by the configuration parameter: [EthSwtManage-](#page-202-0)

*Parameters (inout)* LengthPtr IN: Pointer to the length of the buffer without management

*Description* Modifies the buffer length to be able to insert management information.

<span id="page-89-4"></span>information.

<span id="page-89-2"></span>**[SWS\_EthSwt\_00261]** dThe function [EthSwt\\_EthTxAdaptBufferLength](#page-89-4) shall be pre compile time configurable ON/OFF by the configuration parameter: [EthSwtMan-](#page-202-0)

90 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

management information.

processing of EthSwt\_EthTxFinishedIndication().

*Return value* Std\_ReturnType E\_OK: Frame successfully prepared

information

DataPtr IN: Pointer to the position of the EtherType of a common Ethernet

E\_NOT\_OK: Frame preparation failed

switch according to the common address resolution behavior) and stores the information for

LengthPtr IN: Pointer to the length of the buffer without management

management information

<span id="page-90-0"></span>**8.3.31 EthSwt\_SetMgmtInfo**

*Service Name* EthSwt\_SetMgmtInfo

)

*Syntax* Std\_ReturnType EthSwt\_SetMgmtInfo ( uint8 CtrlIdx,

<span id="page-90-5"></span>Eth\_BufIdxType BufIdx,

[const EthSwt\\_MgmtInfoType\\*](#page-61-6) MgmtInfoPtr

CtrlIdx Ethernet Controller index BufIdx Ethernet Rx Buffer index

*Return value* Std\_ReturnType E\_OK: Management infos successfully set

MgmtInfoPtr Pointer to the management information

management information to achieve transmission only on specific ports.

*Description* Extends the Ethernet frame prepared previously by EthSwt\_EthTxPrepareFrame() with the

<span id="page-90-2"></span>**[SWS\_EthSwt\_00264]** dThe function [EthSwt\\_SetMgmtInfo](#page-90-5) shall be pre compile time configurable ON/OFF by the configuration parameter: [EthSwtManagementSup-](#page-202-0)

E\_NOT\_OK: Setting of management infos failed

OUT: Pointer to the position of the EtherType in the management

<span id="page-90-3"></span>**[SWS\_EthSwt\_91008]** d

*Service ID [hex]* 0x27

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

[portApi](#page-202-0) .c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

<span id="page-90-4"></span>**[SWS\_EthSwt\_91009]** d

*Service ID [hex]* 0x28

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-90-1"></span>**8.3.32 EthSwt\_EthTxProcessFrame**

*Service Name* EthSwt\_EthTxProcessFrame

)

*Syntax* Std\_ReturnType EthSwt\_EthTxProcessFrame ( uint8 CtrlIdx,

*Parameters (in)* CtrlIdx Ethernet Controller index

<span id="page-90-6"></span>Eth\_BufIdxType BufIdx, uint8\*\* DataPtr, uint16\* LengthPtr

BufIdx Ethernet Rx Buffer index

*Parameters (inout)* DataPtr IN: Pointer to the position of the EtherType of a common Ethernet frame

> frame 5

91 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

c*[\(SRS\\_Eth\\_00125\)](#page-20-1)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

OUT: Pointer to the length decreased by the management

4

<span id="page-91-1"></span>**[SWS\_EthSwt\_00268]** dThe function [EthSwt\\_EthTxProcessFrame](#page-90-6) shall be pre compile time configurable ON/OFF by the configuration parameter: [EthSwtManage-](#page-202-0)

*Return value* Std\_ReturnType E\_OK: Frame successfully processed

*Description* Function inserts management information into the Ethernet frame.

*Syntax* Std\_ReturnType EthSwt\_EthTxFinishedIndication ( uint8 CtrlIdx, Eth\_BufIdxType BufIdx

*Parameters (in)* CtrlIdx Ethernet Controller index

[ManagementSupportApi](#page-202-0) .c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

*Return value* Std\_ReturnType E\_OK: Frame successfully processed

*Description* Indication for a finished transmit process for a specific Ethernet frame.

BufIdx Ethernet Rx Buffer index

<span id="page-91-2"></span>**[SWS\_EthSwt\_00273]** dThe function [EthSwt\\_EthTxFinishedIndication](#page-91-4) shall be pre compile time configurable ON/OFF by the configuration parameter: [EthSwt-](#page-202-0)

92 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*Parameters (out)* None

c*[\(SRS\\_Eth\\_00125\)](#page-20-1)*

<span id="page-91-3"></span>**[SWS\_EthSwt\_91010]** d

*Service ID [hex]* 0x29

*Parameters (inout)* None *Parameters (out)* None

c*[\(SRS\\_Eth\\_00125\)](#page-20-1)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EthSwt\_Eth.h

*Available via* EthSwt\_Eth.h

[mentSupportApi](#page-202-0) .c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

<span id="page-91-0"></span>**8.3.33 EthSwt\_EthTxFinishedIndication**

*Service Name* EthSwt\_EthTxFinishedIndication

<span id="page-91-4"></span>)

LengthPtr IN: Pointer to the length of the received frame

information length

E\_NOT\_OK: Frame processing failed

E\_NOT\_OK: Frame processing failed

<span id="page-92-0"></span>**8.3.34 EthSwt\_PortEnableTimeStamp**

*Service Name* EthSwt\_PortEnableTimeStamp

)

*Syntax* Std\_ReturnType EthSwt\_PortEnableTimeStamp ( uint8 CtrlIdx,

<span id="page-92-5"></span>Eth\_BufIdxType BufIdx,

[EthSwt\\_MgmtInfoType\\*](#page-61-6) MgmtInfoPtr

CtrlIdx Ethernet Controller index BufIdx Ethernet Rx Buffer index

*Return value* Std\_ReturnType E\_OK: Time stamping on egress successfully enabled

*Description* Activates egress time stamping on a dedicated message object on a dedicated port of a Switch

the message type is always "time stamped" by network design.

<span id="page-92-2"></span>**[SWS\_EthSwt\_00379]** dThe function [EthSwt\\_PortEnableTimeStamp](#page-92-5) shall be pre compile time configurable ON/OFF by the configuration parameter: [EthSwtGlobal-](#page-200-1)

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

*Parameters (out)* Result Result of verification, TRUE: configureation verified ok, FALSE:

5

93 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

configuraton values found corrupted

MgmtInfoPtr Management information including SwitchIdx and SwitchPortIdx

if EthSwtPortTimeStampSupport is set to TRUE for this port. The selective activation of dedicated message objects for time stamping reduces the number of notification calls only to the required calls. Some HW does store once the egress time stamp marker and some HW needs it always before transmission. There will be no disabled functionality, due to the fact, that

E\_NOT\_OK: Enabling of time stamping on egress has been failed

<span id="page-92-3"></span>**[SWS\_EthSwt\_91028]** d

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

<span id="page-92-1"></span>**8.3.35 EthSwt\_VerifyConfig**

*Service Name* EthSwt\_VerifyConfig

<span id="page-92-6"></span>)

*Syntax* Std\_ReturnType EthSwt\_VerifyConfig ( uint8 SwitchIdx, boolean\* Result

<span id="page-92-4"></span>**[SWS\_EthSwt\_91012]** d

*Service ID [hex]* 0x31

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

[TimeSupportApi](#page-200-1) .c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

c*[\(SRS\\_Eth\\_00125\)](#page-20-1)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

E\_NOT\_OK: Configuration verification not succeeded.

4

*Description* Verifies the Switch Configuration depending on the HW-Architecture, HW-capability and the

<span id="page-93-1"></span>**[SWS\_EthSwt\_00287]** dThe function [EthSwt\\_VerifyConfig](#page-92-6) shall be compile time configurable On/Off by the configuration parameter: [EthSwtVerifyConfigApi](#page-207-0).c

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

*Description* Configures switch to start or stop forwarding for all ports. This API call may be used during

<span id="page-93-2"></span>**[SWS\_EthSwt\_00291]** dThe function [EthSwt\\_SetForwardingMode](#page-93-4) shall be compile time configurable On/Off by the configuration parameter: [EthSwtSetForward-](#page-204-3)

94 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*Return value* Std\_ReturnType E\_OK: stopping of frame forwarding succeeded,

switch configuration verification.

mode True Forewarding enabled, False Forwarding disabled

E\_NOT\_OK: stopping of frame forwarding not succeeded.

*Return value* Std\_ReturnType E\_OK: Configuration verificaton succeeded,

intended accuracy of this verification.

*Available via* EthSwt.h

<span id="page-93-0"></span>**8.3.36 EthSwt\_SetForwardingMode**

*Service Name* EthSwt\_SetForwardingMode

<span id="page-93-4"></span>)

*Syntax* Std\_ReturnType EthSwt\_SetForwardingMode ( uint8 SwitchIdx, boolean mode

c*[\(SRS\\_Eth\\_00126\)](#page-21-0)*

*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

<span id="page-93-3"></span>**[SWS\_EthSwt\_91013]** d

*Service ID [hex]* 0x32

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

[ingModeApi](#page-204-3).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

c*[\(SRS\\_Eth\\_00126\)](#page-21-0)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

E\_NOT\_OK: signal quality could not be read (i.e. no Ethernet transceiver is available for this Ethernet switch port)

<span id="page-94-0"></span>**8.3.37 EthSwt\_GetPortSignalQuality**

*Service Name* EthSwt\_GetPortSignalQuality

)

*Syntax* Std\_ReturnType EthSwt\_GetPortSignalQuality ( uint8 SwitchIdx, uint8 PortIdx,

<span id="page-94-6"></span>uint32\* SignalQualityPtr

*Return value* Std\_ReturnType E\_OK: signal quality could be read.

signal quality shall be set to 0xFFFFFFFF.c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

*Syntax* Std\_ReturnType EthSwt\_GetPortIdentifier ( uint8 SwitchIdx, uint8 PortIdx,

> <span id="page-94-7"></span>uint32\* OrgUniqueIdPtr, uint8\* ModelNrPtr, uint8\* RevisionNrPtr

[PortSignalQualityApi](#page-198-2).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

<span id="page-94-1"></span>**8.3.38 EthSwt\_GetPortIdentifier**

*Service Name* EthSwt\_GetPortIdentifier

)

<span id="page-94-5"></span>**[SWS\_EthSwt\_91015]** d

*Service ID [hex]* 0x34

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

*Parameters (out)* SignalQualityPtr Pointer to the memory where the signal quality shall be stored.

*Description* The function retrieves the signal quality of the link of the indexed Ethernet switch port. If no

transceiver is referenced the signal quality shall be set to 0xFFFFFFFF.

<span id="page-94-3"></span>**[SWS\_EthSwt\_00293]** dThe function [EthSwt\\_GetPortSignalQuality](#page-94-6) shall obtain the signal quality by calling the function EthTrcv\_GetPhySignalQuality of the referenced Ethernet Transceiver Driver. If the current signal quality is not available, the

<span id="page-94-2"></span>**[SWS\_EthSwt\_00297]** dThe function [EthSwt\\_GetPortSignalQuality](#page-94-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGet-](#page-198-2)

5

95 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-94-4"></span>**[SWS\_EthSwt\_91014]** d

*Service ID [hex]* 0x33

*Parameters (inout)* None

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

4 *Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

> OrgUniqueIdPtr Pointer to the memory where the Organizationally Unique Identifier (OUI) shall be stored. ModelNrPtr Pointer to the memory where the Manufacturer's Model Number

RevisionNrPtr Pointer to the memory where the Revision Number shall be

transceiver could be read.

E\_NOT\_OK: organizationally unique identifier of the Ethernet transceiver could not be obtained (i.e. OUI is not available).

shall be stored.

stored.

<span id="page-95-2"></span>**[SWS\_EthSwt\_00299]** dThe function [EthSwt\\_GetPortIdentifier](#page-94-7) shall return the value of the organizationally unique identifier (OUI 24 bit) of the indexed Ethernet switch port that is connected to the indexed Ethernet switch. It shall set the 8 most significant bits of the OUI to 0xFFxxxxxx. If the Ethernet switch port references an Ethernet transceiver, the function shall obtain the OUI by calling the function EthTrcv\_Get-PhyIdentifier and set the 8 most significant bits of the OUI to 0x00xxxxxx.c*[\(SRS\\_-](#page-20-0)*

**[SWS\_EthSwt\_00394]** dIf neither the Ethernet switch port nor the Ethernet Transceiver Driver can provide an OUI the function [EthSwt\\_GetPortIdentifier](#page-94-7) shall return

<span id="page-95-1"></span>**[SWS\_EthSwt\_00303]** dThe function [EthSwt\\_GetPortIdentifier](#page-94-7) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetPor-](#page-197-1)

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

5

96 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*Return value* Std\_ReturnType E\_OK: organizationally unique identifier of the Ethernet

*Description* This function retrieves the OUI (24 bit) of the indexed Ethernet switch port.

*Parameters (inout)* None

*Available via* EthSwt.h

[tIdentifierApi](#page-197-1).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

<span id="page-95-0"></span>**8.3.39 EthSwt\_GetSwitchIdentifier**

*Service Name* EthSwt\_GetSwitchIdentifier

<span id="page-95-4"></span>)

*Syntax* Std\_ReturnType EthSwt\_GetSwitchIdentifier ( uint8 SwitchIdx, uint32\* OrgUniqueIdPtr

<span id="page-95-3"></span>**[SWS\_EthSwt\_91016]** d

*Service ID [hex]* 0x35

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

*[Eth\\_00123\)](#page-20-0)*

E\_NOT\_OK.c*()*

*Parameters (out)*

E\_NOT\_OK: organizationally unique identifier of the Ethernet switch could not be read (i.e. no OUI is available for this Ethernet

4

Identifier shall be stored.

switch. This function shall provide the OUI of Ethernet switch. The OUI has a size of 24 bit. If a ethernet switch can provide the OUI the 8 most significant bits of the OUI shall be set to 0x00xxxxxx. If a Ethernet switch can not provide the OUI the 8 most significant bits of the OUI

could be read.

*Parameters (out)* OrgUniqueIdPtr Pointer to the memory where the Organizationally Unique

shall be set to 0xFFxxxxxx.

[GetSwitchIdentifierApi](#page-198-3).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

<span id="page-96-0"></span>**8.3.40 EthSwt\_WritePortMirrorConfiguration**

*Service Name* EthSwt\_WritePortMirrorConfiguration

)

Ptr

*Syntax* Std\_ReturnType EthSwt\_WritePortMirrorConfiguration ( uint8 MirroredSwitchIdx,

PortMirrorConfiguration

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

<span id="page-96-3"></span>**[SWS\_EthSwt\_91018]** d

*Service ID [hex]* 0x36

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Return value* Std\_ReturnType E\_OK: organizationally unique identifier of the Ethernet switch

switch) *Description* Obtain the Organizationally Unique Identifier that is given by the IEEE of the indexed Ethernet

<span id="page-96-2"></span>**[SWS\_EthSwt\_00305]** dThe function [EthSwt\\_GetSwitchIdentifier](#page-95-4) shall return the value of the organizationally unique identifier of the indexed Ethernet switch.c

<span id="page-96-1"></span>**[SWS\_EthSwt\_00308]** dThe function [EthSwt\\_GetSwitchIdentifier](#page-95-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwt-](#page-198-3)

[const EthSwt\\_PortMirrorCfgType\\*](#page-61-8) PortMirrorConfigurationPtr

MirroredSwitchIdx Index of the switch within the context of the Ethernet Switch

switch port was written.

is not available)

5

97 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

mirrored

*Return value* Std\_ReturnType E\_OK: the port mirror configuration for the indexed Ethernet

<span id="page-96-5"></span><span id="page-96-4"></span>Driver, where the Ethernet switch port is located, that has to be

Pointer of the port configuration, which shall be stored in a

E\_NOT\_OK: the port mirror configuration for the indexed Ethernet switch port was not written. (i.e. indexed ethernet switch

ETHSWT\_PORT\_MIRRORING\_CONFIGURATION\_NOT\_ SUPPORTED: port mirroring configuration is not supported by Ethernet switch driver or by the Ethernet switch hardware

shadow buffer in the Ethernet switch driver

4 *Description* Store the given port mirror configuration in a shadow buffer in the Ethernet switch driver for the

<span id="page-97-2"></span>**[SWS\_EthSwt\_00309]** dThe function [EthSwt\\_WritePortMirrorConfiguration](#page-96-4) shall store the port mirror configuration of the given [MirroredSwitchIdx](#page-96-5) in a shadow buffer. The [MirroredSwitchIdx](#page-96-5) shall be used to identify the port mirror configura-

<span id="page-97-1"></span>**[SWS\_EthSwt\_00312]** dThe function [EthSwt\\_WritePortMirrorConfiguration](#page-96-4) shall be pre compile time configurable On/Off by the configuration parameter: [Eth-](#page-207-3)

<span id="page-97-3"></span>**[SWS\_EthSwt\_00424]** dThe function shall return with ETH-SWT\_PORT\_MIRRORING\_CONFIGURATION\_NOT\_SUPPORTED, if the port mirroring configuration is not supported by the Ethernet switch driver or by the Ethernet switch

• the configured mirrored traffic direction (see [\[SWS\\_EthSwt\\_91017\]](#page-61-4) "TrafficDirectionIngressBitMask" and "TrafficDirectionEgressBitMask") for ingress and egress

• mirrored ports and capture ports, respectively, are not available within the Ether-

[EthSwt\\_PortMirrorCfgType\\*](#page-61-8) PortMirrorConfigurationPtr

have to be mirrored

<span id="page-97-5"></span>Switch Driver, where the Ethernet switch ports are located, that

Pointer to the memory where the port configuration shall be

*Parameters (in)* MirroredSwitchIdx Index of the Ethernet switch within the context of the Ethernet

stored. 5

98 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

given MirroredSwitchIdx.

tion within the Ethernet switch driver.c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

traffic of the same port is not supported

<span id="page-97-0"></span>**8.3.41 EthSwt\_ReadPortMirrorConfiguration**

*Service Name* EthSwt\_ReadPortMirrorConfiguration

)

*Syntax* Std\_ReturnType EthSwt\_ReadPortMirrorConfiguration ( uint8 MirroredSwitchIdx,

[SwtWritePortMirrorConfigurationApi](#page-207-3).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

hardware, e.g.:

net switch driver

<span id="page-97-4"></span>**[SWS\_EthSwt\_91019]** d

*Service ID [hex]* 0x37

*Parameters (inout)* None

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Parameters (out)* PortMirrorConfiguration Ptr

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

4 *Return value* Std\_ReturnType E\_OK: the port mirror configuration for the indexed Ethernet

<span id="page-98-2"></span>**[SWS\_EthSwt\_00313]** dThe function [EthSwt\\_ReadPortMirrorConfiguration](#page-97-5) shall return the port mirror configuration identified by the given MirroredSwitchIdx. If no port mirror configuration is found for the MirroredSwitchIdx, the function shall return

<span id="page-98-1"></span>**[SWS\_EthSwt\_00317]** dThe function [EthSwt\\_ReadPortMirrorConfiguration](#page-97-5) shall be pre compile time configurable On/Off by the configuration parameter: [Eth-](#page-203-0)

*Description* Obtain the port mirror configuration of the given Ethernet switch.

[SwtReadPortMirrorConfigurationApi](#page-203-0).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

*Syntax* Std\_ReturnType EthSwt\_DeletePortMirrorConfiguration ( uint8 MirroredSwitchIdx

*Reentrancy* Reentrant for different MirroredSwitchIdx. Non reentrant for the same SwitchIdx.

*Parameters (in)* MirroredSwitchIdx Index of the switch within the context of the Ethernet Switch Driver.

*Return value* Std\_ReturnType E\_OK: Port mirror configuration was deleted successfully

*Description* Delete the stored port mirror configuration of the given MirroredSwitchIdx. If no port mirror

<span id="page-98-3"></span>**[SWS\_EthSwt\_00425]** dThe function [EthSwt\\_DeletePortMirrorConfigura](#page-98-5)[tion](#page-98-5) shall mark the stored port mirror configuration in the shadow buffer of the given

<span id="page-98-4"></span>**[SWS\_EthSwt\_00426]** dIf a port mirroring for the given MirroredSwitchIdx is enabled, the request to delete the configuration shall be rejected by returning E\_NOT\_OK. Only those port configurations are allowed to be deleted, where the port mirroring of the

99 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-98-0"></span>**8.3.42 EthSwt\_DeletePortMirrorConfiguration**

*Service Name* EthSwt\_DeletePortMirrorConfiguration

MirroredSwitchIdx as "to be deleted".c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

given MirroredSwitchIdx is disabled.c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

<span id="page-98-5"></span>)

*Available via* EthSwt.h

E\_NOT\_OK.c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

**[SWS\_EthSwt\_91034]** d

*Service ID [hex]* 0x4a

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

c*()*

*Sync/Async* Synchronous

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

switch port was red successfully.

switch is not available)

E\_NOT\_OK: the port mirror configuration for the indexed Ethernet switch was not read successfully. (i.e. indexed Ethernet

E\_NOT\_OK: Port mirror configuration was not deleted successfully. (e.g. the port mirroring is enabled)

configuration was found for the given MirroredSwitchIdx, the return value shall be E\_OK.

<span id="page-99-2"></span>**[SWS\_EthSwt\_00427]** dThe function [EthSwt\\_DeletePortMirrorConfigura](#page-98-5)[tion](#page-98-5) shall be pre compile time configurable On/Off by the configuration parameter:

<span id="page-99-5"></span>[EthSwt\\_PortMirrorStateType\\*](#page-63-3) PortMirrorStatePtr

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

> PORT\_MIRRORING\_ENABLED or PORT\_MIRRORING\_ DISABLED)of the given Ethernet switch port shall be stored.

E\_NOT\_OK: the port mirror configuration for the indexed Ethernet switch returned not successfully. (i.e. indexed ethernet

*Parameters (out)* PortMirrorStatePtr Pointer to the memory where the port mirroring state (either

*Return value* Std\_ReturnType E\_OK: the port mirroring state for the indexed Ethernet switch

<span id="page-99-3"></span>**[SWS\_EthSwt\_00318]** dThe function [EthSwt\\_GetPortMirrorState](#page-99-5) shall return

<span id="page-99-1"></span>**[SWS\_EthSwt\_00322]** dThe function [EthSwt\\_GetPortMirrorState](#page-99-5) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtGetPort-](#page-197-2)

100 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*Description* Obtain the current status of the port mirroring for the indexed Ethernet switch port

the port mirroring state of the indexed ethernet switch port.c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

port returned successfully.

switch port is not available)

[EthSwtDeletePortMirrorConfigurationApi](#page-193-1).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

<span id="page-99-0"></span>**8.3.43 EthSwt\_GetPortMirrorState**

*Service Name* EthSwt\_GetPortMirrorState

)

*Syntax* Std\_ReturnType EthSwt\_GetPortMirrorState ( uint8 SwitchIdx, uint8 PortIdx,

<span id="page-99-4"></span>**[SWS\_EthSwt\_91021]** d

*Service ID [hex]* 0x38

*Parameters (inout)* None

*Available via* EthSwt.h

[MirrorStateApi](#page-197-2).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-100-0"></span>**8.3.44 EthSwt\_SetPortMirrorState**

*Service Name* EthSwt\_SetPortMirrorState

)

*Syntax* Std\_ReturnType EthSwt\_SetPortMirrorState (

Ethernet switch.

<span id="page-100-6"></span>uint8 MirroredSwitchIdx,

[EthSwt\\_PortMirrorStateType](#page-63-3) PortMirrorState

*Return value* Std\_ReturnType E\_OK: the requested port mirroring state for the indexed Ethernet

<span id="page-100-3"></span>**[SWS\_EthSwt\_00323]** dThe function [EthSwt\\_SetPortMirrorState](#page-100-6) shall request the given port mirroring state for the port mirroring configuration of the indexed Ethernet switch, and store the requested port mirror state in a shadow buffer.c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

<span id="page-100-2"></span>**[SWS\_EthSwt\_00327]** dThe function [EthSwt\\_SetPortMirrorState](#page-100-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtSetPort-](#page-205-0)

5

101 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*Description* Request to set the given port mirroring state of the port mirror configuration for the given

MirroredSwitchIdx Index of the Ethernet switch within the context of the Ethernet

switch port was set successfully.

PortMirrorState Contain the requested port mirroring state either PORT\_

Switch Driver, where the port mirroring configuration is located

MIRRORING\_ENABLED or PORT\_MIRRORING\_DISABLED

E\_NOT\_OK: the requested port mirroring state for the indexed Ethernet switch was not set successfully. (i.e. indexed Ethernet switch is not available, no port mirrior configuration is available)

that has to be enabled and disabled, repectively.

<span id="page-100-4"></span>**[SWS\_EthSwt\_91022]** d

*Service ID [hex]* 0x39

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

[MirrorStateApi](#page-205-0).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

<span id="page-100-1"></span>**8.3.45 EthSwt\_SetPortTestMode**

*Service Name* EthSwt\_SetPortTestMode

)

*Syntax* Std\_ReturnType EthSwt\_SetPortTestMode ( uint8 SwitchIdx, uint8 PortIdx,

<span id="page-100-7"></span>EthTrcv\_PhyTestModeType Mode

<span id="page-100-5"></span>**[SWS\_EthSwt\_91029]** d

*Service ID [hex]* 0x3a

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

E\_NOT\_OK: the port test mode for the indexed Ethernet switch was not set successfully. (i.e. indexed Ethernet switch port is not

4

Mode Test mode to be activated

*Description* Activates a given test mode of the indexed Ethernet switch port.

the referenced Ethernet Transceiver Driver.c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

*Syntax* Std\_ReturnType EthSwt\_SetPortLoopbackMode ( uint8 SwitchIdx, uint8 PortIdx,

<span id="page-101-4"></span>EthTrcv\_PhyLoopbackModeType Mode

*Return value* Std\_ReturnType E\_OK: the port test mode for the indexed Ethernet switch port

available)

<span id="page-101-2"></span>**[SWS\_EthSwt\_00328]** dThe function [EthSwt\\_SetPortTestMode](#page-100-7) shall forward the call with the given test mode by calling the function EthTrcv\_SetPhyTestMode of

<span id="page-101-1"></span>**[SWS\_EthSwt\_00332]** dThe function [EthSwt\\_SetPortTestMode](#page-100-7) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtSetPortTest-](#page-205-1)

*Parameters (in)*

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

[ModeApi](#page-205-1).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

<span id="page-101-3"></span>**[SWS\_EthSwt\_91023]** d

*Service ID [hex]* 0x3b

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-101-0"></span>**8.3.46 EthSwt\_SetPortLoopbackMode**

*Service Name* EthSwt\_SetPortLoopbackMode

)

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

PortIdx Index of the port at the addressed switch

was set successfully.

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

Ethernet switch port is not available)

Ethernet switch port was activated successfully.

E\_NOT\_OK: the port mirroring loop-back mode for the indexed Ethernet switch port was not activated successfully. (i.e. indexed

PortIdx Index of the port at the addressed switch

Mode Loop-back mode to be activated

*Return value* Std\_ReturnType E\_OK: the port mirroring loop-back back mode for the indexed

102 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*Description* Activates a given test loop-back mode of the indexed Ethernet switch port.

<span id="page-102-3"></span>**[SWS\_EthSwt\_00334]** dThe function [EthSwt\\_SetPortLoopbackMode](#page-101-4) shall forward the call with the given loop-back mode by calling the function EthTrcv\_SetPhyLoop-

<span id="page-102-1"></span>**[SWS\_EthSwt\_00338]** dThe function [EthSwt\\_SetPortLoopbackMode](#page-101-4) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtSetPort-](#page-205-2)

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

E\_NOT\_OK: the port Tx mode for the indexed Ethernet switch port was not activated successfully. (i.e. indexed Ethernet switch

PortIdx Index of the port at the addressed switch

Mode Transmission mode to be activated

*Return value* Std\_ReturnType E\_OK: the port Tx mode for the indexed Ethernet switch port was

<span id="page-102-4"></span>**[SWS\_EthSwt\_00340]** dThe function [EthSwt\\_SetPortTxMode](#page-102-6) shall forward the call with the given transmission mode by calling the function EthTrcv\_SetPhyTxMode of

<span id="page-102-2"></span>**[SWS\_EthSwt\_00344]** dThe function [EthSwt\\_SetPortTxMode](#page-102-6) shall be pre compile time configurable On/Off by the configuration parameter: [EthSwtSetPortTxMod-](#page-205-3)

103 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

activated successfully.

port is not available)

backMode of the referenced Ethernet Transceiver Driver.c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

[LoopbackModeApi](#page-205-2).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

<span id="page-102-0"></span>**8.3.47 EthSwt\_SetPortTxMode**

*Service Name* EthSwt\_SetPortTxMode

)

*Syntax* Std\_ReturnType EthSwt\_SetPortTxMode ( uint8 SwitchIdx, uint8 PortIdx,

<span id="page-102-6"></span>EthTrcv\_PhyTxModeType Mode

*Description* Activates a given transmission mode of the indexed Ethernet switch port.

the referenced Ethernet Transceiver Driver.c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

<span id="page-102-5"></span>**[SWS\_EthSwt\_91024]** d

*Service ID [hex]* 0x3c

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

[eApi](#page-205-3).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-103-0"></span>**8.3.48 EthSwt\_RunPortCableDiagnostic**

*Service Name* EthSwt\_RunPortCableDiagnostic

)

Idx.

<span id="page-103-1"></span>**8.3.49 EthSwt\_GetPortCableDiagnosticsResult**

*Service Name* EthSwt\_GetPortCableDiagnosticsResult

)

*Syntax* Std\_ReturnType EthSwt\_GetPortCableDiagnosticsResult (

EthTrcv\_CableDiagResultType\* ResultPtr

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

*Parameters (out)* ResultPtr Pointer to the location where the cable diagnostics result shall be stored 5

104 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-103-4"></span>uint8 SwitchIdx, uint8 PortIdx,

*Syntax* Std\_ReturnType EthSwt\_RunPortCableDiagnostic ( uint8 SwitchIdxIdx, uint8 PortIdx

*Reentrancy* Reentrant for different SwitchIdx and PortIdx. Non reentrant for the same SwitchIdx and Port

<span id="page-103-3"></span>Driver.

*Return value* Std\_ReturnType E\_OK: The trigger to run the cable diagnostic has been accepted

<span id="page-103-5"></span>**[SWS\_EthSwt\_00429]** dThe function [EthSwt\\_RunPortCableDiagnostic](#page-103-3) shall forward the call by calling EthTrcv\_RunCableDiagnostic of the referenced Ethernet

accepted *Description* Trigger the cable diagnostics of the given Ethernet Switch port (PortIdx) by calling EthTrcv\_Run CableDiagnostic of the referenced Ethernet transceiver.

PortIdx Index of the port at the addressed switch.

SwitchIdxIdx Index of the switch within the context of the Ethernet Switch

E\_NOT\_OK: The trigger to run the cable diagnostic has not been

**[SWS\_EthSwt\_91011]** d

*Service ID [hex]* 0x45

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

Transceiver Driver.c*()*

<span id="page-103-2"></span>**[SWS\_EthSwt\_91025]** d

*Service ID [hex]* 0x3f

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (in)*

c*()*

*Sync/Async* Asynchronous

4 *Return value* Std\_ReturnType E\_OK:the port cable diagnostic result for the indexed Ethernet

*Description* Retrieves the cable diagnostics result of the indexed Ethernet switch port respectively the

<span id="page-104-3"></span>**[SWS\_EthSwt\_00346]** dThe function [EthSwt\\_GetPortCableDiagnosticsRe](#page-103-4)[sult](#page-103-4) shall obtain the cable diagnostics result by calling the function EthTrcv\_Get-CableDiagnosticsResult of the referenced Ethernet Transceiver Driver.c*[\(SRS\\_-](#page-20-0)*

<span id="page-104-1"></span>**[SWS\_EthSwt\_00350]** dThe function [EthSwt\\_GetPortCableDiagnosticsRe](#page-103-4)[sult](#page-103-4) shall be pre compile time configurable On/Off by the configuration parameter:

[EthSwtGetPortCableDiagnosticsResultApi](#page-197-3).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

referenced Ethernet Transceiver Driver.

*Available via* EthSwt.h

<span id="page-104-0"></span>**8.3.50 EthSwt\_GetCfgDataRaw**

*Service Name* EthSwt\_GetCfgDataRaw

<span id="page-104-5"></span>)

*Syntax* Std\_ReturnType EthSwt\_GetCfgDataRaw ( uint8 SwitchIdx, uint32 Offset, uint16 Length, uint8\* BufferPtr

<span id="page-104-4"></span>**[SWS\_EthSwt\_91030]** d

*Service ID [hex]* 0x41

*Parameters (inout)* None

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

*[Eth\\_00123\)](#page-20-0)*

switch port was obtained successfully.

Ethernet switch port is not available)

SwitchIdx Index of the Ethernet switch within the context of the Ethernet

Offset Offset of the Ethernet switch memory from where the reading

indexed Ethernet switch is not available)

E\_NOT\_OK: the data read was not triggered successfully (i.e.

Switch Driver

Length Length of data in bytes that shall be copied

starts

<span id="page-104-2"></span>**[SWS\_EthSwt\_00403]** dThe function [EthSwt\\_GetCfgDataRaw](#page-104-5) shall only be avail-

105 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*Parameters (out)* BufferPtr Pointer to the location where the data shall be copied *Return value* Std\_ReturnType E\_OK: the data read was triggered successfully

*Description* Retrieves the data in memory of the indexed Ethernet switch in variable length

able if parameter EthSwtGetCfgRaw is set to TRUE.c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

E\_NOT\_OK: the port cable diagnostic result for the indexed Ethernet switch port was not obtained successfully. (i.e. indexed

**[SWS\_EthSwt\_00404]** dWhen calling the function [EthSwt\\_GetCfgDataRaw](#page-104-5), the function shall check the access to the Ethernet switch driver. If the check fails, the function shall raise the extended production error [ETHSWT\\_E\\_ACCESS](#page-57-6) and return E\_NOT\_OK, otherwise pass the extended production error [ETHSWT\\_E\\_ACCESS](#page-57-6) and re-

*Parameters (in)* SwitchIdx Index of the Ethernet switch within the context of the Ethernet

*Description* Retrieves the total size of data and the memory start address of the indexed Ethernet Switch.

<span id="page-105-1"></span>**[SWS\_EthSwt\_00405]** dThe function [EthSwt\\_GetCfgDataInfo](#page-105-3) shall only be avail-

**[SWS\_EthSwt\_00406]** dWhen calling the function [EthSwt\\_GetCfgDataInfo](#page-105-3), the function shall check the access to the Ethernet switch driver. If the check fails, the function shall raise the extended production error [ETHSWT\\_E\\_ACCESS](#page-57-6) and return E\_NOT\_OK, otherwise pass the extended production error [ETHSWT\\_E\\_ACCESS](#page-57-6) and re-

106 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*Return value* Std\_ReturnType E\_OK: the data was obtained successfully

able if parameter EthSwtGetCfgRaw is set to TRUE.c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

Switch Driver

data shall be copied

DataAdressPtr Pointer to the location where the start address of the

DataSizePtr Pointer to the location where the total size of the configuration

Ethernet switch is not available)

configuration registers shall be copied

E\_NOT\_OK: the data was not obtained successfully. (i.e. indexed

turn E\_OK.c*()*

<span id="page-105-0"></span>**8.3.51 EthSwt\_GetCfgDataInfo**

*Service Name* EthSwt\_GetCfgDataInfo

<span id="page-105-3"></span>)

*Syntax* Std\_ReturnType EthSwt\_GetCfgDataInfo ( uint8 SwitchIdx, uint32\* DataSizePtr, uint32\* DataAdressPtr

<span id="page-105-2"></span>**[SWS\_EthSwt\_91031]** d

*Service ID [hex]* 0x42

*Parameters (inout)* None

*Available via* EthSwt.h

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

turn E\_OK.c*()*

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-106-0"></span>**8.3.52 EthSwt\_PortLinkStateRequest**

*Service Name* EthSwt\_PortLinkStateRequest

)

Idx.

*Syntax* Std\_ReturnType EthSwt\_PortLinkStateRequest ( uint8 SwitchIdx, uint8 PortIdx,

<span id="page-106-2"></span>EthTrcv\_LinkStateType PortLinkState

*Reentrancy* Reentrant for different SwitchIdx and PortIdx. Non reentrant for the same SwitchIdx and Port

Driver. PortIdx Index of the port at the addressed switch.

*Return value* Std\_ReturnType E\_OK: Request has been accepted and if the function call is in

*Description* Request a link state by calling EthTrcv\_TransceiverLinkStateRequest with the TrcvIdx of the

**[SWS\_EthSwt\_00415]** dThe function [EthSwt\\_PortLinkStateRequest](#page-106-2) shall request the given link state for the indexed Ethernet switch port of the switch by calling the EthTrcv\_TransceiverLinkStateRequest with the given EthTrcv\_- LinkStateType. If the EthSwtPort does not reference an EthTrcv, then the function

STATE\_ACTIVE

Ethernet transceiver which is referenced by the Ethernet Switch port (PortIdx).

SwitchIdx Index of the switch within the context of the Ethernet Switch

PortLinkState The Ethernet link state of a physical Ethernet connection.

state ETHSWT\_STATE\_PORTINIT\_COMPLETED or ETHSWT\_

E\_NOT\_OK: Request has not been accepted. (e.g. the indexed

Ethernet switch port does not reference an EthTrcv)

**[SWS\_EthSwt\_91123]** d

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

shall return E\_NOT\_OK.c*()*

**[SWS\_EthSwt\_91050]** d

*Service ID [hex]* 0x48

*Sync/Async* Synchronous

<span id="page-106-1"></span>**8.3.53 EthSwt\_GetMaxFIFOBufferFillLevel**

*Service Name* EthSwt\_GetMaxFIFOBufferFillLevel

)

*Syntax* Std\_ReturnType EthSwt\_GetMaxFIFOBufferFillLevel ( uint8 SwitchIdx, uint8 SwitchPortIdx,

uint8 SwitchPortEgressFifoIdx,

uint32\* SwitchPortEgressFifoBufferLevelPtr

<span id="page-106-3"></span>5

107 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*Parameters (in)*

c*()*

*Sync/Async* Asynchronous

4 *Reentrancy* Reentrant for different SwitchIdx and PortIdx. Non reentrant for the same SwitchIdx and Port

stored *Return value* Std\_ReturnType E\_OK: The FIFO buffer fill level was written to the address

*Description* The function retrieves the maximum amount of allocated FIFO buffer of the indexed Ethernet

<span id="page-107-2"></span>**[SWS\_EthSwt\_00430]** dThe function [EthSwt\\_GetMaxFIFOBufferFillLevel](#page-106-3) shall read out the maximum amount of allocated FIFO buffer since the last read out.c

<span id="page-107-3"></span>**[SWS\_EthSwt\_00431]** dWhen the maximum amount of allocated FIFO buffer is read out, the value shall be reset to 0x00000000 explicitly, if it is not done by the hardware.c

<span id="page-107-1"></span>**[SWS\_EthSwt\_00432]** dThe function [EthSwt\\_GetMaxFIFOBufferFillLevel](#page-106-3) shall be pre compile time configurable On/Off by the configuration parameter: [Eth-](#page-196-2)

[SwtGetMaxFIFOBufferFillLevelApi](#page-196-2).c*[\(SRS\\_BSW\\_00171\)](#page-15-4)*

*Syntax* Std\_ReturnType EthSwt\_GetRxMgmtObject ( uint8 CtrlIdx,

Eth\_DataType\* DataPtr,

*Parameters (in)* CtrlIdx Index of an Ethernet Interface controller

DataPtr Ethernet data pointer

5

108 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

[EthSwt\\_MgmtObjectType\\*\\*](#page-64-3) MgmtObjectPtr

set to 0xFFFFFFFF. This API may be called by e.g. a CDD.

Switch Driver.

Ethernet switch.

SwitchIdx Index of the Ethernet switch within the context of the Ethernet

SwitchPortEgressFifoIdx Index of the egress FIFO of the addressed Ethernet switch port

switch egress port. If the Ethernet switch hardware does not support Ethernet switch port based maximal FIFO buffer level, the content of SwitchPortEgressFifoBufferLevelPtr shall be

Pointer to a memory location, where the maximum amount of allocated FIFO buffer (in bytes) since the last read out shall be

E\_NOT\_OK: The maximal FIFO buffer level could not be obtained

pointed to by SwitchPortEgressFifoBufferLevelPtr.

SwitchPortIdx Index of the Ethernet switch egress port at the addressed

Idx.

BufferLevelPtr

*Parameters (in)*

c*()*

*Parameters (inout)* None

*Available via* EthSwt.h

*[\(SRS\\_Eth\\_00119\)](#page-18-2)*

*[\(SRS\\_Eth\\_00119\)](#page-18-2)*

*Parameters (out)* SwitchPortEgressFifo

<span id="page-107-0"></span>**8.3.54 EthSwt\_GetRxMgmtObject**

*Service Name* EthSwt\_GetRxMgmtObject

)

**[SWS\_EthSwt\_91038]** d

*Service ID [hex]* 0x47

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

E\_NOT\_OK: management object could not be obtained

E\_NOT\_OK: management object could not be obtained

4

*Parameters (out)* MgmtObjectPtr Pointer to the management object.

*Description* Obtains the MgmtObject of the (in this context) unique DataPtr.

*Syntax* Std\_ReturnType EthSwt\_GetTxMgmtObject ( uint8 CtrlIdx,

Eth\_BufIdxType BufIdx,

*Parameters (in)* CtrlIdx Index of an Ethernet Interface controller

*Parameters (out)* MgmtObjectPtr Pointer to the management object.

*Description* Obtains the MgmtObject of the (in this context) unique BufIdx.

*Return value* Std\_ReturnType E\_OK: success

[EthSwt\\_MgmtObjectType\\*\\*](#page-64-3) MgmtObjectPtr

BufIdx Ethernet Rx Buffer index

[const EthSwt\\_MgmtInfoType\\*](#page-61-6) MgmtInfoPtr, const Mka\_MacSecConfigType\* MACsecCfgPtr,

5

109 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

*Return value* Std\_ReturnType E\_OK: success

*Available via* EthSwt.h

**[SWS\_EthSwt\_91039]** d

*Service ID [hex]* 0x44

*Parameters (inout)* None

*Available via* EthSwt.h

<span id="page-108-1"></span>**8.3.56 EthSwt\_MacSecUpdateSecY**

*Service Name* EthSwt\_MacSecUpdateSecY (DRAFT)

)

*Syntax* Std\_ReturnType EthSwt\_MacSecUpdateSecY (

uint64 TxSci

**[SWS\_EthSwt\_91124]**{DRAFT} d

*Service ID [hex]* 0x4d

*Sync/Async* Asynchronous

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-108-0"></span>**8.3.55 EthSwt\_GetTxMgmtObject**

*Service Name* EthSwt\_GetTxMgmtObject

)

c*()*

c*()*

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

4

channel

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Requests the Ethernet Switch to update the SecY/PAC of the PHY with the provided

[const EthSwt\\_MgmtInfoType\\*](#page-61-6) MgmtInfoPtr

*Parameters (in)* MgmtInfoPtr Pointer to the management information within the context of an

110 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

context of EthSwt.

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

*Description* Callback to notify that EthSwt\_MacSecUpdateSecY finished. **Tags:** atp.Status=DRAFT

create the Secure Channel. **Tags:** atp.Status=DRAFT

<span id="page-109-0"></span>**8.3.57 EthSwt\_MacSecUpdateSecYNotification**

*Service Name* EthSwt\_MacSecUpdateSecYNotification (DRAFT) *Syntax* void EthSwt\_MacSecUpdateSecYNotification (

*Parameters (in)*

c*()*

c*()*

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

**[SWS\_EthSwt\_91135]**{DRAFT} d

*Service ID [hex]* 0x58

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthSwt.h

*Sync/Async* Synchronous

)

context of EthSwt.

has not been accepted

MgmtInfoPtr Pointer to the management information within the context of an

MACsecCfgPtr Pointer to the structure to configure a MACsec Entity (SecY)

TxSci Secure Channel Identifier for the MACsec's Transmission Secure

parameters. A Transmission Secure Channel with the provided SCI shall be configured during the first call. A pointer to a MACsec Basic Parameters Configuration file shall be provided to

<span id="page-110-0"></span>**8.3.58 EthSwt\_MacSecInitRxSc**

**[SWS\_EthSwt\_91125]**{DRAFT} d

*Service ID [hex]* 0x4e

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

<span id="page-110-1"></span>**8.3.59 EthSwt\_MacSecResetRxSc**

*Service Name* EthSwt\_MacSecResetRxSc (DRAFT)

)

*Syntax* Std\_ReturnType EthSwt\_MacSecResetRxSc (

uint64 Sci

**[SWS\_EthSwt\_91126]**{DRAFT} d

*Service ID [hex]* 0x4f

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

*Service Name* EthSwt\_MacSecInitRxSc (DRAFT)

)

*Syntax* Std\_ReturnType EthSwt\_MacSecInitRxSc (

Secure Channel Identifier. **Tags:** atp.Status=DRAFT

uint64 Sci

[const EthSwt\\_MgmtInfoType\\*](#page-61-6) MgmtInfoPtr,

MgmtInfoPtr Pointer to the management information within the context of an

Sci Secure Channel Identifier for the MACsec's Reception Secure

MgmtInfoPtr Pointer to the management information within the context of an

Sci Secure Channel Identifier for the MACsec's Reception Secure

context of EthSwt.

has not been accepted

channel

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

5

111 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

context of EthSwt.

has not been accepted

channel

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Requests the Ethernet Switch Driver to configure a Reception Secure Channel for the given

[const EthSwt\\_MgmtInfoType\\*](#page-61-6) MgmtInfoPtr,

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

4 *Description* Requests the Ethernet Switch Driver to reset to default the MACsec values of the Reception Secure Channel for the given Secure Channel Identifier.

**Tags:** atp.Status=DRAFT

*Available via* EthSwt.h

<span id="page-111-0"></span>**8.3.60 EthSwt\_MacSecAddTxSa**

**[SWS\_EthSwt\_91127]**{DRAFT} d

*Service ID [hex]* 0x50

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

c*()*

*Parameters (in)*

*Sync/Async* Asynchronous

*Service Name* EthSwt\_MacSecAddTxSa (DRAFT)

)

*Syntax* Std\_ReturnType EthSwt\_MacSecAddTxSa (

boolean Active

**Tags:** atp.Status=DRAFT

uint8 An, uint64 NextPn, uint32 Ssci,

[EthSwt\\_MgmtInfoType\\*](#page-61-6) MgmtInfoPtr,

const Mka\_SakKeyPtrType\* KeysPtr,

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's transmission secure

the MACsec's transmission secure association

NextPn Next accepted Packet Number in the MACsec's transmission

Active Boolean to enable/disable the MACsec's transmission secure

Transceiver. The Short Secure Channel Identifier is included to support XPN configurations.

has not been accepted

context of EthSwt.

secure association Ssci Short Secure Channel Identifiert used in the MACsec's transmission secure association KeysPtr Pointer to the SAKs Key (and needed Key information) to use in

association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

112 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*Description* Requests the Ethernet Switch Driver to create a Transmission Secure Association in the

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

c*()*

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

<span id="page-112-0"></span>**8.3.61 EthSwt\_MacSecAddTxSaNotification**

)

*Service Name* EthSwt\_MacSecAddTxSaNotification (DRAFT) *Syntax* void EthSwt\_MacSecAddTxSaNotification (

*Description* Callback to notify that EthSwt\_MacSecAddTxSa finished. **Tags:** atp.Status=DRAFT

[const EthSwt\\_MgmtInfoType\\*](#page-61-6) MgmtInfoPtr

*Parameters (in)* MgmtInfoPtr Pointer to the management information within the context of an

[const EthSwt\\_MgmtInfoType\\*](#page-61-6) MgmtInfoPtr,

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's transmission secure

NextPn Next accepted Packet Number in the MACsec's transmission

Active Boolean to enable/disable the MACsec's transmission secure

context of EthSwt.

secure association

has not been accepted

association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

5

113 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

context of EthSwt.

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

**[SWS\_EthSwt\_91136]**{DRAFT} d

*Service ID [hex]* 0x59

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthSwt.h

<span id="page-112-1"></span>**8.3.62 EthSwt\_MacSecUpdateTxSa**

*Service Name* EthSwt\_MacSecUpdateTxSa (DRAFT)

)

*Syntax* Std\_ReturnType EthSwt\_MacSecUpdateTxSa (

uint8 An, uint64 NextPn, boolean Active

**[SWS\_EthSwt\_91128]**{DRAFT} d

*Service ID [hex]* 0x51

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous

c*()*

*Sync/Async* Synchronous

4 *Description* Requests the Ethernet Switch Driver to update the Transmission Secure Association with the

[const EthSwt\\_MgmtInfoType\\*](#page-61-6) MgmtInfoPtr,

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

by the provided Association Number.

**Tags:** atp.Status=DRAFT

**Tags:** atp.Status=DRAFT

*Available via* EthSwt.h

<span id="page-113-0"></span>**8.3.63 EthSwt\_MacSecDeleteTxSa**

*Service Name* EthSwt\_MacSecDeleteTxSa (DRAFT)

)

*Syntax* Std\_ReturnType EthSwt\_MacSecDeleteTxSa (

uint8 An

**[SWS\_EthSwt\_91129]**{DRAFT} d

*Service ID [hex]* 0x52

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

c*()*

given Packet Number. The Active parameter is included to change the specified AN status.

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's transmission secure

context of EthSwt.

has not been accepted

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Switch Driver to remove the Transmission Secure Association identified

114 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

<span id="page-114-0"></span>**8.3.64 EthSwt\_MacSecAddRxSa**

**[SWS\_EthSwt\_91130]**{DRAFT} d

*Service ID [hex]* 0x53

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

**[SWS\_EthSwt\_91137]**{DRAFT} d

*Service ID [hex]* 0x5a

*Sync/Async* Synchronous

c*()*

*Parameters (in)*

*Sync/Async* Asynchronous

*Service Name* EthSwt\_MacSecAddRxSa (DRAFT)

)

*Syntax* Std\_ReturnType EthSwt\_MacSecAddRxSa (

boolean Active

uint8 An, uint64 LowestPn, uint32 Ssci,

[const EthSwt\\_MgmtInfoType\\*](#page-61-6) MgmtInfoPtr,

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

*Description* Request the Ethernet Switch Driver to create a Reception Secure Association in the

[const EthSwt\\_MgmtInfoType\\*](#page-61-6) MgmtInfoPtr

5

115 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

**Tags:** atp.Status=DRAFT

<span id="page-114-1"></span>**8.3.65 EthSwt\_MacSecAddRxSaNotification**

)

*Service Name* EthSwt\_MacSecAddRxSaNotification (DRAFT) *Syntax* void EthSwt\_MacSecAddRxSaNotification (

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

const Mka\_SakKeyPtrType\* KeysPtr,

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

4 *Parameters (in)* MgmtInfoPtr Pointer to the management information within the context of an

*Description* Callback to notify that EthSwt\_MacSecAddRxSa finished. **Tags:** atp.Status=DRAFT

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthSwt.h

<span id="page-115-0"></span>**8.3.66 EthSwt\_MacSecUpdateRxSa**

*Service Name* EthSwt\_MacSecUpdateRxSa (DRAFT)

)

*Syntax* Std\_ReturnType EthSwt\_MacSecUpdateRxSa (

**Tags:** atp.Status=DRAFT

uint8 An, uint64 LowestPn, boolean Active

[const EthSwt\\_MgmtInfoType\\*](#page-61-6) MgmtInfoPtr,

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's reception secure

LowestPn Lowest accepted Packet Number in the MACsec's reception

Active Boolean to enable/disable the MACsec's reception secure

has not been accepted

Packet Number. The Active parameter is included to change the specified AN status.

context of EthSwt.

secure association

association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Switch Driver to update the Reception Secure Association with the given

116 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

**[SWS\_EthSwt\_91131]**{DRAFT} d

*Service ID [hex]* 0x54

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

c*()*

context of EthSwt.

<span id="page-116-0"></span>**8.3.67 EthSwt\_MacSecDeleteRxSa**

*Service Name* EthSwt\_MacSecDeleteRxSa (DRAFT)

)

*Syntax* Std\_ReturnType EthSwt\_MacSecDeleteRxSa (

uint8 An

[const EthSwt\\_MgmtInfoType\\*](#page-61-6) MgmtInfoPtr,

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's reception secure

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's reception secure

context of EthSwt.

association

Entity (SecY) *Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

has not been accepted

*Parameters (out)* NextPnPtr Pointer to the Next Packet Number read out from the MACsec

5

117 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

context of EthSwt.

has not been accepted

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Switch Driver to remove the Reception Secure Association identified by

[const EthSwt\\_MgmtInfoType\\*](#page-61-6) MgmtInfoPtr,

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

the provided Association Number.

**Tags:** atp.Status=DRAFT

**[SWS\_EthSwt\_91132]**{DRAFT} d

*Service ID [hex]* 0x55

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

<span id="page-116-1"></span>**8.3.68 EthSwt\_MacSecGetTxSaNextPn**

)

*Service Name* EthSwt\_MacSecGetTxSaNextPn (DRAFT)

uint8 An,

*Syntax* Std\_ReturnType EthSwt\_MacSecGetTxSaNextPn (

uint64\* NextPnPtr

**[SWS\_EthSwt\_91133]**{DRAFT} d

*Service ID [hex]* 0x56

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

4 *Description* Request the Ethernet Switch Driver to return the Packet Number that is used for the next packet

in the given Transmission Secure Association.

**Tags:** atp.Status=DRAFT

*Available via* EthSwt.h

<span id="page-117-0"></span>**8.3.69 EthSwt\_MacSecGetMacSecStats**

)

*Service Name* EthSwt\_MacSecGetMacSecStats (DRAFT)

*Syntax* Std\_ReturnType EthSwt\_MacSecGetMacSecStats (

[const EthSwt\\_MgmtInfoType\\*](#page-61-6) MgmtInfoPtr

*Parameters (in)* MgmtInfoPtr Pointer to the management information within the context of an

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

[const EthSwt\\_MgmtInfoType\\*](#page-61-6) MgmtInfoPtr, const Mka\_Stats\_SecYType\* MacSecStats

*Parameters (in)* MgmtInfoPtr Pointer to the management information within the context of an

5

118 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

context of EthSwt.

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

context of EthSwt.

has not been accepted

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

*Description* Request the Ethernet Switch Driver to provide MACsec statistics.

**Tags:** atp.Status=DRAFT

<span id="page-117-1"></span>**8.3.70 EthSwt\_MacSecGetMacSecStatsNotification**

*Service Name* EthSwt\_MacSecGetMacSecStatsNotification (DRAFT) *Syntax* void EthSwt\_MacSecGetMacSecStatsNotification (

**[SWS\_EthSwt\_91134]**{DRAFT} d

*Service ID [hex]* 0x57

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

**[SWS\_EthSwt\_91138]**{DRAFT} d

*Service ID [hex]* 0x5b

*Sync/Async* Synchronous

)

*Sync/Async* Asynchronous

c*()*

c*()*

4

*Description* Callback to notify that EthSwt\_MacSecGetMacSecStats finished and provide the requested

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthSwt.h

**[SWS\_EthSwt\_91139]**{DRAFT} d

*Service ID [hex]* 0x5c

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthSwt.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

)

c*()*

statistics.

**Tags:** atp.Status=DRAFT

<span id="page-118-0"></span>**8.3.71 EthSwt\_MacSecSetControlledPortEnabled**

*Service Name* EthSwt\_MacSecSetControlledPortEnabled (DRAFT)

*Syntax* Std\_ReturnType EthSwt\_MacSecSetControlledPortEnabled (

boolean ControlledPortEnabled

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

*Description* Requests to set the Controlled Port enabled parameter of a PAE.

**Tags:** atp.Status=DRAFT

[const EthSwt\\_MgmtInfoType\\*](#page-61-6) MgmtInfoPtr,

participant

MacSecStats Pointer to a structure including the MACsec statistics of an MKA

MgmtInfoPtr Pointer to the management information within the context of an

context of EthSwt.

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

119 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

ControlledPortEnabled Boolean to activate the Controlled Port of the PAE

has not been accepted

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

<span id="page-119-0"></span>**8.4 Callback notifications**

<span id="page-119-6"></span>**[SWS\_EthSwt\_00193]** d

*Service ID [hex]* 0x1b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* EthSwtExternals.h

<span id="page-119-2"></span>**8.5 Scheduled functions**

<span id="page-119-3"></span>**8.5.1 EthSwt\_MainFunction**

<span id="page-119-8"></span>*Service Name* EthSwt\_MainFunction

*Available via* EthSwt\_SchM.h

*Syntax* void EthSwt\_MainFunction ( void )

*Description* Service to support asynchronous behavior of API calls

<span id="page-119-4"></span>**[SWS\_EthSwt\_00114]** d

*Service ID [hex]* 0x1c

c*[\(SRS\\_BSW\\_00433\)](#page-17-6)*

*[BSW\\_00433\)](#page-17-6)*

c*[\(SRS\\_Eth\\_00122,](#page-19-0) [SRS\\_Eth\\_00087\)](#page-17-1)*

<span id="page-119-1"></span>**8.4.1 EthSwtPersistentConfigurationResultCallback**

*Service Name* <EthSwtPersistentConfigurationResultCallback>

<span id="page-119-9"></span>)

*Syntax* void <EthSwtPersistentConfigurationResultCallback> ( NvM\_RequestResultType JobResult

*Parameters (in)* JobResult Covers the job result of the previous processed single block job.

<span id="page-119-7"></span>**[SWS\_EthSwt\_00194]** dThe callback function <EthSwtPersistentConfigurationResult-Callback> shall be called by the [EthSwt\\_NvmSingleBlockCallback](#page-85-7) to inform the caller of [EthSwt\\_StoreConfiguration](#page-82-5) or [EthSwt\\_ResetConfiguration](#page-83-4) about

<span id="page-119-5"></span>**[SWS\_EthSwt\_00115]** dThe [EthSwt\\_MainFunction](#page-119-8) support asynchronous behavior of API calls. This function is directly called by Basic Software Scheduler.c*[\(SRS\\_-](#page-17-6)*

120 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

*Description* Job end notification of EthSwt\_StoreConfiguration or EthSwt\_ResetConfiguration

the state of the past calls.c*[\(SRS\\_Eth\\_00122,](#page-19-0) [SRS\\_Eth\\_00087\)](#page-17-1)*

<span id="page-120-0"></span>**8.5.2 EthSwt\_BackgroundTask**

*Service Name* EthSwt\_BackgroundTask

*Syntax* void EthSwt\_BackgroundTask ( void )

*Description* The background task should be scheduled as often as possible when no other task runs. It may

This chapter defines all external interfaces which are required to fulfill the core func-

This chapter defines all external interfaces which are required to fulfill an optional func-

121 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

In this chapter all external interfaces required from other modules are listed.

<span id="page-120-4"></span>be used for switch and port initialization in case the EthSwt\_Init function needs too much time.

<span id="page-120-5"></span>**[SWS\_EthSwt\_91104]** d

*Service ID [hex]* 0x46

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthSwt.h

<span id="page-120-1"></span>**8.6 Expected interfaces**

<span id="page-120-2"></span>**8.6.1 Mandatory Interfaces**

No mandatory Interfaces defined.

<span id="page-120-3"></span>**8.6.2 Optional Interfaces**

tionality of the module.

tionality of the module.

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

function offered by the receiver

information.

transmission.

parameter.

corresponding RAM block.

corresponding NV block.

parameters used by the indexed transceiver

from an IB SPI Handler/Driver Channel specified by

for the EB SPI Handler/Driver Channel specified.

Handler/Driver Channel specified by parameter.

for SPI busses handled asynchronously.

<span id="page-121-1"></span>**[SWS\_EthSwt\_00098]** d

*API Function Header File Description*

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

Det\_ReportError Det.h Service to report development errors.

Eth\_WriteMii Eth.h Configures a transceiver register or triggers a

EthTrcv\_GetBaudRate EthTrcv.h Obtains the baud rate of the indexed transceiver EthTrcv\_GetDuplexMode EthTrcv.h Obtains the duplex mode of the indexed transceiver EthTrcv\_GetLinkState EthTrcv.h Obtains the link state of the indexed transceiver EthTrcv\_GetTransceiverMode EthTrcv.h Obtains the state of the indexed transceiver EthTrcv\_SetTransceiverMode EthTrcv.h Enables / disables the indexed transceiver EthTrcv\_StartAutoNegotiation EthTrcv.h Restarts the negotiation of the transmission

NvM\_GetErrorStatus NvM.h Service to read the block dependent error/status

NvM\_ReadBlock NvM.h Service to copy the data of the NV block to its

NvM\_WriteBlock NvM.h Service to copy the data of the RAM block to its

Spi\_Cancel Spi.h Service cancels the specified on-going sequence

Spi\_ReadIB Spi.h Service for reading synchronously one or more data

Spi\_SetAsyncMode Spi.h Service to set the asynchronous mechanism mode

Spi\_SetupEB Spi.h Service to setup the buffers and the length of data

Spi\_WriteIB Spi.h Service for writing one or more data to an IB SPI

c*[\(SRS\\_Eth\\_00122,](#page-19-0) [SRS\\_Eth\\_00118,](#page-18-1) [SRS\\_Eth\\_00119,](#page-18-2) [SRS\\_Eth\\_00120,](#page-19-2) [SRS\\_Eth\\_-](#page-17-1)*

<span id="page-121-2"></span>**[SWS\_EthSwt\_00192]** dThe NvM APIs will only be used if the respective block is not

In this chapter all interfaces are listed where the target function could be configured.

122 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

The names of these kind of interfaces are not fixed because they are configurable.

Spi\_SyncTransmit Spi.h Service to transmit data on the SPI bus

configured for NvM\_ReadAll and NvM\_WriteAll.c*[\(SRS\\_Eth\\_00122\)](#page-19-0)*

*[00087,](#page-17-1) [SRS\\_Eth\\_00125,](#page-20-1) [SRS\\_BSW\\_00375\)](#page-16-4)*

<span id="page-121-0"></span>**8.6.3 Configurable interfaces**

Spi\_AsyncTransmit Spi.h Service to transmit data on the SPI bus.

Eth\_ReadMii Eth.h Reads a transceiver register

<span id="page-122-0"></span>**8.6.3.1 <EthSwtLinkDownCallout>**

*Service Name* <EthSwtLinkDownCallout>

)

*Syntax* void <EthSwtLinkDownCallout> (

uint8 SwitchIdx, uint8 PortIdx

*Description* Is called, if a link which is configured goes down.

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

<span id="page-122-3"></span>**[SWS\_EthSwt\_00118]** dThe function <EthSwtLinkDownCallout> shall be called if a link, which is configured, goes down (link loss). The function provides the Switch index and the Port index, such that the port which went down can be identified.c*[\(SRS\\_-](#page-18-2)*

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

123 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-122-2"></span>**[SWS\_EthSwt\_00117]** d

*Service ID [hex]* 0x19

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EthSwt\_Externals.h

*[Eth\\_00119,](#page-18-2) [SRS\\_Eth\\_00087\)](#page-17-1)*

<span id="page-122-4"></span>**[SWS\_EthSwt\_00203]** d

*Service ID [hex]* 0x1a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EthSwt\_Externals.h

c*[\(SRS\\_Eth\\_00119,](#page-18-2) [SRS\\_Eth\\_00087\)](#page-17-1)*

<span id="page-122-1"></span>**8.6.3.2 <EthSwtLinkUpCallout>**

*Service Name* <EthSwtLinkUpCallout>

*Syntax* void <EthSwtLinkUpCallout> (

*Description* Is called, if a link which is configured goes up

)

uint8 SwitchIdx, uint8 PortIdx

c*[\(SRS\\_Eth\\_00119,](#page-18-2) [SRS\\_Eth\\_00087\)](#page-17-1)*

<span id="page-123-2"></span>**[SWS\_EthSwt\_00204]** dThe function <EthSwtLinkUpCallout> shall be called if a link, which is configured, goes up. The function provides the Switch index and the Port index, such that the port which went up can be identified.c*[\(SRS\\_Eth\\_00119,](#page-18-2) [SRS\\_-](#page-17-1)*

**Note:** If the hardware cannot signal a link up with an interrupt, the status of the link

*Parameters (in)* SwitchIdx Index of the Ethernet switch where the Configuration is read.

*Description* The call of the function EthSwt\_GetCfgDataRaw() triggers a asynchrony read of a certain

124 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<GetCfgDataRawDone> shall be called]

No direct access is necessary from the application layer.

memory section of the Ethernet switch driver. If the read is done, the configured callout function

has to be determined in polling mode by checking the state of the link.

*[Eth\\_00087\)](#page-17-1)*

<span id="page-123-0"></span>**8.6.3.3 <GetCfgDataRawDone>**

*Service Name* <GetCfgDataRawDone>

*Syntax* void <GetCfgDataRawDone> (

)

uint8 SwitchIdx

<span id="page-123-3"></span>**[SWS\_EthSwt\_91032]** d

*Service ID [hex]* 0x43

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_Eth\\_00123\)](#page-20-0)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* EthSwt\_Externals.h

<span id="page-123-1"></span>**8.7 Service Interfaces**

EthSwt\_GetPortMacAddr(Std\_ReturnType, uint8, const uint8\*,

EthTrcv\_SetTransceiverMode or EthTrcv\_GetTransceiverMode

> EthTrcv\_GetDuplexMode, EthTrdv\_GetLinkState, EthTrcv\_GetBaudRate, EthTrcv\_StartAutoNegotiation

<span id="page-124-0"></span>**9 Sequence diagrams**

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

125 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

«module» EthSwt

EthSwt\_SetSwitchPortMode or EthSwt\_GetSwitchPortMode

«module» EthSwt

«module» EthIf

uint8\*\*)

AUTOSAR CP R22-11

«module» EthSwt

«module» EthTrcv

«module» EthTrcv

-

 

«Module» :Eth

EthSwt\_EthTxAdaptBufferLength(uint16\*\*)

<span id="page-125-0"></span>**9.1 Switch Management support**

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

126 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

opt EthSwt Tx Switch management info preparation [EthSwtSwitchManagementSupport == ON]

«Module» :EthIf

Eth Rx frame()

«Module» :Eth

«Module» :EthIf

> -

 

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

127 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

Update Rx Managenment Info

[(RxMgmtObject.Ownership ==

(Management Info Available)]:

RxMgmtObject.Ownership =

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_<UPPER\_LAYER>

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_ETHSWT) &&

EthSwt\_MainFunction()

AUTOSAR CP R22-11

EthRxFrame

<span id="page-127-0"></span>**10 Configuration specification**

<span id="page-127-1"></span>**10.1 Containers and configuration parameters**

of the parameters describe [chapter](#page-22-0) [7](#page-22-0) and [chapter](#page-59-0) [8.](#page-59-0)

**SWS Item [ECUC\_EthSwt\_00046]**

**Container Name Multiplicity Scope / Dependency**

<span id="page-127-3"></span>**Module Name** EthSwt

**Post-Build Variant Support** true

Swt.

<span id="page-127-2"></span>**10.1.1 EthSwt**

**Included Containers**

[section](#page-211-0) [10.2](#page-211-0) specifies the structure (containers) and the parameters of the module Eth

The following chapters summarize all configuration parameters. The detailed meanings

**[SWS\_EthSwt\_00414]** dThe Ethernet Switch Driver module shall reject configurations

with partition mappings which are not supported by the implementation.c*()*

**Description** Configuration of the EthSwt (Ethernet Switch Driver) module.

[EthSwtConfig](#page-129-3) 1..\* Configuration of one Ethernet Switch.

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[EthSwtGeneral](#page-192-2) 1 General configuration of Ethernet Switch Driver module.

128 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

EthSwtDropDoubleTagged: EcucBooleanParamDef defaultValue = false

+reference

EthCtrlConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtStreamFilterRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+destination

+parameter

+subContainer

+parameter

+parameter

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

+destination

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

EthSwtArlTableEntryTimeout: EcucFloatParamDef

EthSwtClockSynchronizationSupport: EcucBooleanParamDef defaultValue = false

> min = 1 max = 65535 defaultValue = 300 lowerMultiplicity = 0 upperMultiplicity = 1

+destination

EthSwt: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtGeneral: EcucParamConfContainerDef

EthSwtIdx: EcucIntegerParamDef

symbolicNameValue = true

EthSwtManagementEthCtrlRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

EthSwtManagementPortRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference +destination

EthSwtStreamIdentification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtSpi: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtMacForwardingTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtNvm: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtConfigEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+reference

ETHSWT\_E\_ACCESS: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

ETHSWT\_E\_SYNCPORT2PHY: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

**Figure 10.1: EthSwt**

129 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

min = 0 max = 255

+subContainer

+reference

+parameter

+container

+subContainer

+subContainer

+subContainer

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

EthSwtDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

AUTOSAR CP R22-11

EthSwtEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-129-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-129-1"></span>from the ARL table of the Ethernet switch. If the parameter is not configured, entries

**Description** If present, this parameter specifies the timeout in seconds for removing unused entries

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-129-2"></span>another Ethernet switch to which it is connected via uplink port.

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

130 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-129-0"></span>**10.1.2 EthSwtConfig**

**SWS Item [ECUC\_EthSwt\_00001]**

**SWS Item [ECUC\_EthSwt\_00127] Parameter Name** EthSwtArlTableEntryTimeout

**Parent Container** [EthSwtConfig](#page-129-3)

**Type** EcucFloatParamDef

**Range** [1 .. 65535] **Default value** 300 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtConfig](#page-129-3)

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** true

**SWS Item [ECUC\_EthSwt\_00128]**

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtClockSynchronizationSupport

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Configuration of one Ethernet Switch.

**Container Name** EthSwtConfig **Parent Container** [EthSwt](#page-127-3)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

<span id="page-130-0"></span>4

**Description** This parameter defines if a switch shall drop double tagged (Q in Q) frames.

**Scope / Dependency** scope: local

**Parent Container** [EthSwtConfig](#page-129-3)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthSwtIdx **Parent Container** [EthSwtConfig](#page-129-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtConfig](#page-129-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**SWS Item [ECUC\_EthSwt\_00130] Parameter Name** EthSwtConfigEcucPartitionRef

**Type** Reference to EcucPartition

**SWS Item [ECUC\_EthSwt\_00073] Parameter Name** EthSwtDropDoubleTagged

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00004]**

**Description** Specifies the instance ID of the configured Ethernet Switch.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Maps the configuration of one single Ethernet switch to zero or one ECUC partitions.

**Link time** –

5

131 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

switch driver is mapped to.

**Multiplicity Configuration Class Pre-compile time** X All Variants

<span id="page-130-1"></span>The ECUC partition referenced is a subset of the ECUC partitions where the Ethernet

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

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

can be extended by vendor-specific error references.

**Post-build time** –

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

[EthSwtDemEventParameterRefs](#page-132-1) 0..1 Container for the references to DemEventParameter elements

5

132 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Description** Reference to the port where the management CPU is connected to.

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtConfig](#page-129-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtConfig](#page-129-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

[EthSwtMacForwardingTable](#page-189-1) 0..\* Represents a MAC forwarding table.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_EthSwt\_00111] Parameter Name** EthSwtManagementPortRef

**Type** Reference to [EthSwtPort](#page-134-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00110] Parameter Name** EthSwtManagementEthCtrlRef

**Type** Symbolic name reference to EthCtrlConfig

module requires non volatile memory in the Ecu to store switch

<span id="page-132-1"></span>referenced ports to the virtual network, i.e. frames with this VID can be received and transmitted via the referenced ports.

using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

4

[EthSwtNvm](#page-133-1) 0..1 Configuration of one Ethernet Switch Nvm usage in case the

[EthSwtSpi](#page-163-2) 0..1 Configuration of one Ethernet Switch SPI access (if SPI is used).

[EthSwtVlanMembership](#page-190-2) 0..4095 Determines the membership of this Ethernet switch and the

**Description** Container for the references to DemEventParameter elements which shall be invoked

**Pre-compile time** X All Variants

vendor-specific error references.

**Link time** –

**Post-build time** –

**Description** Reference to the DemEventParameter which shall be issued when the error "Ethernet

133 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Switch Access Failure" has occurred.

[EthSwtPort](#page-134-1) 1..\* Configuration of one Ethernet Switch Port.

[EthSwtStreamIdentification](#page-165-1) 0..\* Configuration of a stream identification.

configuration.

**Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

<span id="page-132-0"></span>**10.1.3 EthSwtDemEventParameterRefs**

**SWS Item [ECUC\_EthSwt\_00016]**

**SWS Item [ECUC\_EthSwt\_00006] Parameter Name** ETHSWT\_E\_ACCESS

**Parent Container** [EthSwtDemEventParameterRefs](#page-132-1)

**Type** Symbolic name reference to DemEventParameter

**Parent Container** [EthSwtConfig](#page-129-3)

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name** EthSwtDemEventParameterRefs

**Included Containers**

**SWS Item [ECUC\_EthSwt\_00125] Parameter Name** ETHSWT\_E\_SYNCPORT2PHY **Parent Container** [EthSwtDemEventParameterRefs](#page-132-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00043]**

**SWS Item [ECUC\_EthSwt\_00134]**

**Parent Container** [EthSwtNvm](#page-133-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthSwtConfigurationNvmBlockDescriptorRef

**Type** Symbolic name reference to NvMBlockDescriptor

**Container Name** EthSwtNvm **Parent Container** [EthSwtConfig](#page-129-3)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

<span id="page-133-0"></span>**10.1.4 EthSwtNvm**

occurred.

**Type** Symbolic name reference to DemEventParameter

**Description** Reference to the DemEventParameter which shall be issued when the error "Ethernet

**Description** Configuration of one Ethernet Switch Nvm usage in case the module requires non

**Link time** –

**Post-build time** –

**Description** Reference to the Nvm block description in the Nvm module configuration to store e.g.

**Link time** –

**Post-build time** –

134 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Pre-compile time** X All Variants

the port mirror configurations

<span id="page-133-1"></span>volatile memory in the Ecu to store switch configuration.

**Pre-compile time** X All Variants

switch port and the referenced Ethernet transceiver are in contradicting modes" has

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**SWS Item [ECUC\_EthSwt\_00044]**

**Parent Container** [EthSwtNvm](#page-133-1)

**Scope / Dependency** scope: ECU

EthSwtNvm: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**SWS Item [ECUC\_EthSwt\_00005]**

**SWS Item [ECUC\_EthSwt\_00013]**

**Parameter Name** EthSwtPortIdx **Parent Container** [EthSwtPort](#page-134-1)

**Description** Configuration of one Ethernet Switch Port.

**Description** Specifies the instance ID of the configured Ethernet Switch Port.

5

135 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Container Name** EthSwtPort **Parent Container** [EthSwtConfig](#page-129-3)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

+subContainer

<span id="page-134-0"></span>**10.1.5 EthSwtPort**

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Parameter Name** EthSwtTableNvmBlockDescriptorRef

**Description** Reference to the Nvm block description in the Nvm module configuration to store e.g.

**Link time** –

**Post-build time** –

EthSwtTableNvmBlockDescriptorRef: EcucReferenceDef requiresSymbolicNameValue = true

**Figure 10.2: EthSwt Nvm Interaction**

<span id="page-134-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

EthSwtConfigurationNvmBlockDescriptorRef: EcucReferenceDef requiresSymbolicNameValue = true

**Pre-compile time** X All Variants

the learned ARL table

**Type** Symbolic name reference to NvMBlockDescriptor

+reference

+reference

AUTOSAR CP R22-11

NvMNvramBlockIdentifier: EcucIntegerParamDef symbolicNameValue = true

NvMBlockDescriptor: EcucParamConfContainerDef upperMultiplicity = 65536 lowerMultiplicity = 1

min = 2 max = 65535

+parameter

+destination

+destination

4

**Pre-compile time** X All Variants

–

–

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

REDUCED Reduced media-independent interface

STANDARD standard media-independent interface

5

136 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

REVERSED reversed media-independent interface (to provide

SERIAL low-power and low pin-count serial 8b/10b-coded

media-independent interface

VARIANT-POST-BUILD

VARIANT-POST-BUILD

direct connection between two Ethernet MACs)

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

ETH\_MAC\_LAYER\_SPEED\_10G – ETH\_MAC\_LAYER\_SPEED\_10M – ETH\_MAC\_LAYER\_SPEED\_1G –

**Post-build time** –

**Post-build time** –

**Multiplicity** 1

**Value Configuration Class**

**Range**

**Range**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtPort](#page-134-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtPort](#page-134-1)

**Multiplicity** 0..1

**SWS Item [ECUC\_EthSwt\_00113] Parameter Name** EthSwtPortMacLayerSubType

**Type** EcucEnumerationParamDef

**Description** Defines the MAC layer subtype of this EthSwtPort.

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00114] Parameter Name** EthSwtPortMacLayerSpeed

**Type** EcucEnumerationParamDef

**Description** Defines the baud rate of the MAC layer.

ETH\_MAC\_LAYER\_ SPEED\_100M

ETH\_MAC\_LAYER\_ SPEED\_2500M

10b-coded media-independent interface

VARIANT-POST-BUILD

VARIANT-POST-BUILD

MAC layer interface (data) bandwith class 1Gbit/ s (e.g. GMII, RGMII, SGMII, RvGMII, USGMII)

MAC layer interface (data) bandwith class 100Mbit/s (e.g. MII, RMII, RvMII, SMII, RvMII)

MAC layer interface (data) bandwith class

VARIANT-POST-BUILD

VARIANT-POST-BUILD

pairs). Used for consumer electronic.

pair). Used for automotive.

10Gbit/s

ETHSWT\_PORT\_1000BASE\_T physical layer interface 1000BASE-T (1Gbit/s, 4

ETHSWT\_PORT\_1000BASE\_T1 physical layer interface 1000BASE-T1 (1Gbit/s, 1

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

4

**Post-build time** –

**Post-build time** –

ETHSWT\_PORT\_MAC\_LAYER\_

ETHSWT\_PORT\_MAC\_LAYER\_

ETHSWT\_PORT\_MAC\_LAYER\_

**Post-build time** –

**Post-build time** –

5

137 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtPort](#page-134-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtPort](#page-134-1)

**Multiplicity** 0..1

**SWS Item [ECUC\_EthSwt\_00054] Parameter Name** EthSwtPortPhysicalLayerType

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**Range**

**SWS Item [ECUC\_EthSwt\_00072] Parameter Name** EthSwtPortMacLayerType

**Type** EcucEnumerationParamDef

**Description** Defines the MAC layer type of this EthSwtPort.

TYPE\_XGMII

TYPE\_XMII

**Description** Defines the physical layer type of this EthSwtPort.

TYPE\_XXGMII

**Multiplicity Configuration Class**

**Value Configuration Class**

UNIVERSAL\_SERIAL Universal low-power and low pin-count serial 8b/

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

4

**Post-build time** –

**Post-build time** –

**Description** Set a special role of the Ethernet switch port. It is either a host port or a up link port. If

not configured it is a standard port.

<span id="page-137-0"></span>shall reference an EthTrcv.

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_EthSwt\_00101]**

**Type** EcucEnumerationParamDef

**Parameter Name** EthSwtPortRole **Parent Container** [EthSwtPort](#page-134-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**Multiplicity Configuration Class**

**Value Configuration Class**

ETHSWT\_PORT\_100BASE\_T1 physical layer interface 100BASE-T1 (100Mbit/s,

ETHSWT\_PORT\_100BASE\_TX physical layer interface 100BASE-TX (100Mbit/s,

ETHSWT\_PORT\_10BASE\_T1S physical layer interface 10BASE-T1S (10Mbit/s, 1

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: If a EthSwtPort has an EthSwtPortPhysicalLayerType then EthSwtPort

ETHSWT\_HOST\_PORT The hostPort is connected to an ECU (host ecu).

ETHSWT\_UP\_LINK\_PORT A CouplingPort can be connected to another

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

shall be connected to a master switch by one up link port.

138 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

dependency: One Ethernet switch shall have either exactly one host port or at least one up link port. In case of having a host port also multiple up link port can exist. A master switch shall be connected by one host port with the host ecu. A slave switch

1 pair). Used for automotive.

pair). Used for automotive.

2 pairs). Used for consumer electronic.

VARIANT-POST-BUILD

VARIANT-POST-BUILD

The host ECU controls the connected Coupling

CouplingPort of a CouplingElement located on the same ECU (CouplingElement.ecuInstance) using the CouplingPortConnection. This is used

<span id="page-137-1"></span>Element (e.g. Ethernet switch).

to model a cascaded switch.

**SWS Item [ECUC\_EthSwt\_00112] Parameter Name** EthSwtPortTimeStampSupport

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00041] Parameter Name** EthSwtPortTrcvRef **Parent Container** [EthSwtPort](#page-134-1)

**Type** Symbolic name reference to EthTrcvConfig

**Container Name Multiplicity Scope / Dependency**

**Description** Enables/Disables the Switch-port specific timestamping.

<span id="page-138-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

is TRUE) AND (EthSwtPortRole is NOT ETHSWT\_UP\_LINK\_PORT))

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: If EthSwtPortPhysicalLayerType is defined, then EthSwtPortTrcvRef holds

VARIANT-POST-BUILD

**Description** Reference to the Ethernet transceiver driver this EthSwtPort is connected with.

**Post-build time** –

the reference to the corresponding EthTrcv.

[EthSwtPortEgress](#page-141-1) 1 Configuration of one Ethernet Switch Port Egress behavior. [EthSwtPortIngress](#page-152-2) 1 Configuration of one Ethernet Switch Port ingress behavior.

139 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

dependency: EthSwtPortTimeStampSupport can only be set to TRUE, \* if (EthSwt ClockSynchronizationSupport is FALSE) OR \* if ((EthSwtClockSynchronizationSupport

**Parent Container** [EthSwtPort](#page-134-1)

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

EthTrcvConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

ETHSWT\_HOST\_PORT: EcucEnumerationLiteralDef ETHSWT\_UP\_LINK\_PORT: EcucEnumerationLiteralDef

> EthSwtManagementPortRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtVlanMembershipPortRef: EcucReferenceDef

EthSwtMacForwardingTablePortRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 255

EthTrcvIdx: EcucIntegerParamDef

symbolicNameValue = true

min = 0 max = 255

+parameter

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPortIdx: EcucIntegerParamDef

symbolicNameValue = true

EthSwtPortIngress: EcucParamConfContainerDef

EthSwtPortRole: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtPortEgress: EcucParamConfContainerDef

EthSwtPortTimeStampSupport: EcucBooleanParamDef

**Figure 10.3: EthSwt Port (1/2)**

140 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

+reference +parameter

+literal

+literal

+destination

EthSwtPortTrcvRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

min = 0 max = 255

+parameter

+subContainer

+subContainer

+destination

+destination

+destination

+parameter

+reference

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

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

EthSwtPortMacLayerType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

related to the switch configuration.

EthSwtPortMacLayerSubType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtPortMacLayerSpeed: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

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

**Figure 10.4: EthSwt Port (2/2)**

Please note that the functional behavior of the ingress and egress port of a switch is implemented in hardware in the switch devices (see [\[11\]](#page-11-13)). Thus, the configuration of EthSwtPort and described in the following has to be written to the switch device or is

141 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

+literal

<span id="page-141-0"></span>**10.1.6 EthSwtPortEgress**

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Configuration Parameters**

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_EthSwt\_00007] Container Name** EthSwtPortEgress **Parent Container** [EthSwtPort](#page-134-1)

**SWS Item [ECUC\_EthSwt\_00008]**

**Parent Container** [EthSwtPortEgress](#page-141-1)

**Parameter Name** EthSwtPortEgressLastSchedulerRef

**Type** Reference to [EthSwtPortEgressScheduler](#page-144-2)

**Container Name Multiplicity Scope / Dependency**

[EthSwtPortEgressScheduler](#page-144-2) 1..\* Represents a Scheduler in the egress port. [EthSwtPortFifo](#page-145-2) 1..\* Represents a Fifo in the egress port.

[EthSwtPortQueue](#page-147-2) 1..8 Represents a Queue at the egress port.

[EthSwtPortShaper](#page-151-1) 0..\* Represents a Shaper in the egress port.

**Description** Configuration of one Ethernet Switch Port Egress behavior.

**Description** Reference to the port scheduler which is the last in the egress port structure.

<span id="page-141-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

**Tags:** atp.Status=draft

142 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

EthSwtPortEgressSchedulerPredecessor: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPortEgressPredecessorRef: EcucChoiceReferenceDef

+reference

EthSwtPortEgressQueueTransmissionSelection: EcucParamConfContainerDef

> EthSwtStreamIdentification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 1 upperMultiplicity = 1

+reference

+subContainer

+subContainer

+destination

+destination

EthSwtPortEgress: EcucParamConfContainerDef

EthSwtPortEgressLastSchedulerRef: EcucReferenceDef

+reference

+subContainer

+subContainer

+destination

EthSwtPortEgressScheduler: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

EthSwtPortQueue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 8

lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtPortEgressStreamIdentificationEgressPortRef: EcucReferenceDef

**Figure 10.5: EthSwtPortEgress (1/2)**

143 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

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

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+literal

**Figure 10.6: EthSwtPortEgress (2/2)**

144 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

+literal

+literal

+literal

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

+parameter +subContainer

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

+subContainer

+parameter

EthSwtPortEgressQueueTransmissionSelection: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1 AUTOSAR CP R22-11

+literal

<span id="page-144-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-144-3"></span>deficit round robin

weighted round robin

strict priority

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

1..\* Defines an ordered list of predecessors for this scheduler.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-144-4"></span>5

145 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-144-0"></span>**10.1.7 EthSwtPortEgressScheduler**

**Parent Container** [EthSwtPortEgress](#page-141-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Included Containers**

[Predecessor](#page-144-4)

[EthSwtPortEgressScheduler](#page-144-4)

**Multiplicity Configuration Class**

**Configuration Parameters**

**Range**

**SWS Item [ECUC\_EthSwt\_00017] Container Name** EthSwtPortEgressScheduler

**SWS Item [ECUC\_EthSwt\_00018] Parameter Name** EthSwtPortSchedulerAlgorithm **Parent Container** [EthSwtPortEgressScheduler](#page-144-2) **Description** Defines the scheduler algorithm.

**Type** EcucEnumerationParamDef

ETHSWT\_SCHEDULER\_ DEFICIT\_ROUND\_ROBIN

ETHSWT\_SCHEDULER\_ STRICT\_PRIORITY

ETHSWT\_SCHEDULER\_ WEIGHTED\_ROUND\_ROBIN

**Container Name Multiplicity Scope / Dependency**

<span id="page-144-1"></span>**10.1.8 EthSwtPortEgressSchedulerPredecessor**

**Container Name** EthSwtPortEgressSchedulerPredecessor

**Description** Defines an ordered list of predecessors for this scheduler.

**SWS Item [ECUC\_EthSwt\_00019]**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Parent Container** [EthSwtPortEgressScheduler](#page-144-2)

**Description** Represents a Scheduler in the egress port.

4

This value has to be understood as a relative value, i.e. the value shows only the relative ordering of the elements. The highest value has the highest priority and gaps are allowed (not dense based). The values need to be unique within one EthSwtPort

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-145-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

**Type** Choice reference to [ [EthSwtPortEgressScheduler,](#page-144-2) [EthSwtPortFifo,](#page-145-2) [EthSwtPortQueue,](#page-147-2)

[EthSwtPortShaper](#page-151-1) ]

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name** EthSwtPortFifo **Parent Container** [EthSwtPortEgress](#page-141-1)

**Post-Build Variant Multiplicity** true

**Value Configuration Class**

**No Included Containers**

<span id="page-145-0"></span>**10.1.9 EthSwtPortFifo**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_EthSwt\_00010]**

**Parameter Name** EthSwtPortEgressPredecessorRef **Parent Container** [EthSwtPortEgressSchedulerPredecessor](#page-144-4) **Description** Choice reference to the scheduler predecessor.

**SWS Item [ECUC\_EthSwt\_00011]** (Obsolete)

**Description** Represents a Fifo in the egress port.

<span id="page-145-2"></span>**Tags:** atp.Status=obsolete

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

146 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00020]**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parameter Name** EthSwtPortSchedulerPredecessorOrder **Parent Container** [EthSwtPortEgressSchedulerPredecessor](#page-144-4) **Description** Defines the order of the scheduler predecessors.

Scheduler.

4

**Description** Specifies the instance ID of the fifo of the configured Ethernet switch egress port

**Link time** –

**Post-build time** –

**Description** FIFO minimum length in Byte. This assignment is used to configure a guaranteed size

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Tags:** atp.Status=obsolete

of a configured FIFO. **Tags:** atp.Status=obsolete

**Configuration Parameters**

**SWS Item [ECUC\_EthSwt\_00132]** (Obsolete)

**SWS Item [ECUC\_EthSwt\_00098]** (Obsolete) **Parameter Name** EthSwtPortFifoMinimumLength

**Parameter Name** EthSwtPortEgressFifoIdx

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parent Container** [EthSwtPortFifo](#page-145-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtPortFifo](#page-145-2)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtPortFifo](#page-145-2)

**Type** EcucIntegerParamDef

**Multiplicity** 0..8

**Range** 0 .. 7

**SWS Item [ECUC\_EthSwt\_00012]** (Obsolete) **Parameter Name** EthSwtPortFifoTrafficClassAssignment

**Description** Defines which traffic classes are assigned to this Fifo.

**Tags:** atp.Status=obsolete

5

147 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**Post-build time** X VARIANT-POST-BUILD

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Specifies the instance ID of the queue of the configured Ethernet switch egress port.

**Description** Queue minimum length in Byte. This assignment is used to configure a guaranteed

<span id="page-147-1"></span>5

148 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

size of a configured Queue. **Tags:** atp.Status=draft

**Default value** – **Post-Build Variant Value** true

<span id="page-147-0"></span>**10.1.10 EthSwtPortQueue**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00184]**

**Parent Container** [EthSwtPortQueue](#page-147-2)

**Multiplicity** 0..1

**Parameter Name** EthSwtPortQueueMinimumLength

**Multiplicity Configuration Class**

**Configuration Parameters**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_EthSwt\_00182] Container Name** EthSwtPortQueue **Parent Container** [EthSwtPortEgress](#page-141-1)

**SWS Item [ECUC\_EthSwt\_00183] Parameter Name** EthSwtPortEgressQueueIdx

**Parent Container** [EthSwtPortQueue](#page-147-2)

**Type** EcucIntegerParamDef

**Description** Represents a Queue at the egress port.

<span id="page-147-2"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Value Configuration Class**

**No Included Containers**

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-148-2"></span>**Tags:** atp.Status=draft

1 Represents the transmission selection of an egress port queue.

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00185]**

**Parent Container** [EthSwtPortQueue](#page-147-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

[EthSwtPortEgressQueue](#page-148-2) [TransmissionSelection](#page-148-2)

**Configuration Parameters**

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthSwtPortQueueTrafficClassAssignment

**Container Name Multiplicity Scope / Dependency**

<span id="page-148-0"></span>**10.1.11 EthSwtPortEgressQueueTransmissionSelection**

**Container Name** EthSwtPortEgressQueueTransmissionSelection

**Description** Represents the transmission selection of an egress port queue. **Tags:** atp.Status=draft

149 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**SWS Item [ECUC\_EthSwt\_00186]**

**Parent Container** [EthSwtPortQueue](#page-147-2)

**Description** Defines which traffic class is mapped to this queue.

<span id="page-148-1"></span>**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-149-1"></span>Ethernet frames are selected from the egress queue for transmission according the asynchronous traffic shaping algorithm.

Ethernet frames are selected from the egress queue for transmission according the credit

Ethernet frames are selected from the egress queue for transmission according the enhanced

Ethernet frames are selected from the egress queue for transmission in an unshaped manner. Please note: IEEE802.1Q uses the term "strict priority". Term "UNSHAPED" is used to avoid confusion with strict priority in context of EthSwt

**Tags:** atp.Status=draft

based shaping algorithm. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

PortEgressScheduler. **Tags:** atp.Status=draft

transmission selection algorithm of an egress port queue. This configuration is used if the EthSwtPortEgressQueue TransmissionSelectionAlgorithm is set to ETHSWT\_ TRANSMISSION\_SELECTION\_ALGORITHM\_CBS.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

0..1 Represents the configuration of a credit based shaper

**Tags:** atp.Status=draft

transmission selection algorithm.

**SWS Item [ECUC\_EthSwt\_00191]**

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00187]**

**Value Configuration Class**

**Included Containers**

[EthSwtPortEgressQueue](#page-149-3) [TransmissionSelectionCBSConfig](#page-149-3)

**Range**

**Parameter Name** EthSwtPortEgressQueueTransmissionSelectionAlgorithm

**Tags:** atp.Status=draft

ETHSWT\_TRANSMISSION\_ SELECTION\_ALGORITHM\_ATS

ETHSWT\_TRANSMISSION\_ SELECTION\_ALGORITHM\_CBS

ETHSWT\_TRANSMISSION\_ SELECTION\_ALGORITHM\_ETS

ETHSWT\_TRANSMISSION\_ SELECTION\_ALGORITHM\_

**Default value** [ETHSWT\\_TRANSMISSION\\_SELECTION\\_ALGORITHM\\_UNSHAPED](#page-149-2)

<span id="page-149-0"></span>**10.1.12 EthSwtPortEgressQueueTransmissionSelectionCBSConfig**

<span id="page-149-3"></span>5

150 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Container Name** EthSwtPortEgressQueueTransmissionSelectionCBSConfig

**Parent Container** [EthSwtPortEgressQueueTransmissionSelection](#page-148-2)

<span id="page-149-2"></span>UNSHAPED

**Container Name Multiplicity Scope / Dependency**

**Description** Represents the transmission selection algorithm of an egress port queue.

**Parent Container** [EthSwtPortEgressQueueTransmissionSelection](#page-148-2)

4 **Description** Represents the configuration of a credit based shaper transmission selection algorithm

> This configuration is used if the EthSwtPortEgressQueueTransmissionSelection Algorithm is set to ETHSWT\_TRANSMISSION\_SELECTION\_ALGORITHM\_CBS.

Note: this parameter maps to IEEE802.1Q parameter "ieee8021FqtssAdminIdleSlope

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

151 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

of an egress port queue.

**Tags:** atp.Status=draft

**Parameter Name** EthSwtPortEgressQueueCreditBasedShaperIdleSlope **Parent Container** [EthSwtPortEgressQueueTransmissionSelectionCBSConfig](#page-149-3)

**Description** Defines the increase of credit in bits per second for the AVB shaper.

**Tags:** atp.Status=draft

**Parameter Name** EthSwtPortEgressQueueCreditBasedShaperLowerBoundary **Parent Container** [EthSwtPortEgressQueueTransmissionSelectionCBSConfig](#page-149-3) **Description** Defines the lower credit boundary for the Credit Based Shaper. **Tags:** atp.Status=draft

Ms" and "ieee8021FqtssAdminIdleSlopeLs".

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00190]**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00188]**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_EthSwt\_00189]**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-151-0"></span>**10.1.13 EthSwtPortShaper**

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_EthSwt\_00021]** (Obsolete)

**Description** Represents a Shaper in the egress port.

**SWS Item [ECUC\_EthSwt\_00042]** (Obsolete) **Parameter Name** EthSwtPortShaperIdleSlope

<span id="page-151-1"></span>**Tags:** atp.Status=obsolete

**Description** Defines the increase of credit in bits per second for the AVB shaper. **Tags:** atp.Status=obsolete

5

152 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Container Name** EthSwtPortShaper **Parent Container** [EthSwtPortEgress](#page-141-1)

**Parent Container** [EthSwtPortShaper](#page-151-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Parameter Name** EthSwtPortEgressQueueCreditBasedShaperUpperBoundary **Parent Container** [EthSwtPortEgressQueueTransmissionSelectionCBSConfig](#page-149-3) **Description** Defines the upper credit boundary for the Credit Based Shaper. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

4

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-152-0"></span>**10.1.14 EthSwtPortIngress**

**SWS Item [ECUC\_EthSwt\_00014] Container Name** EthSwtPortIngress **Parent Container** [EthSwtPort](#page-134-1)

**SWS Item [ECUC\_EthSwt\_00096]**

**Parent Container** [EthSwtPortIngress](#page-152-2) **Description** Default priority for ingress.

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 .. 7 **Default value** 0 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** EthSwtPortIngressDefaultPriority

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Parent Container** [EthSwtPortShaper](#page-151-1)

**Type** Reference to [EthSwtPortFifo](#page-145-2)

**SWS Item [ECUC\_EthSwt\_00009]** (Obsolete) **Parameter Name** EthSwtPortEgressPredecessorFifoRef

**Description** Reference to the fifo which is the predecessor for this shaper. **Tags:** atp.Status=obsolete

**Description** Configuration of one Ethernet Switch Port ingress behavior.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-152-2"></span>**Post-build time** X VARIANT-POST-BUILD

<span id="page-152-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

153 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-153-1"></span>4

dependency: If EthSwtPortIngressDefaultPriority is configured (multiplicity set to 1) then EthSwtPortIngressDefaultVlan shall be configured. If EthSwtPortIngressDefault Vlan is configured EthSwtPortIngressDropUntagged shall be set to FALSE.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-153-2"></span>is configured EthSwtPortIngressDropUntagged shall be set to FALSE.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-153-0"></span>5

154 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

dependency: If EthSwtPortIngressDropUntagged is set to TRUE then EthSwtPort IngressDefaultVlan and EthSwtPortIngressDefaultPriority parameters shall not be

dependency: If EthSwtPortIngressDefaultVlan is configured (multiplicity set to 1) then EthSwtPortIngressDefaultPriority shall be configured. If EthSwtPortIngressDefaultVlan

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00095] Parameter Name** EthSwtPortIngressDefaultVlan

**Parent Container** [EthSwtPortIngress](#page-152-2) **Description** Default VLAN for ingress.

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 4094 **Default value** 1 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00097]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00015]**

**Parent Container** [EthSwtPortIngress](#page-152-2)

**Parameter Name** EthSwtPortIngressVlanModification

**Parent Container** [EthSwtPortIngress](#page-152-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthSwtPortIngressDropUntagged

**Description** Defines the ingress behavior for untagged frames.

configured.

4 **Description** If this parameter is defined all messages which arrive at this ingress port will be tagged

VLAN Id, it will be overwritten by the defined one.

**Description** If this parameter is defined all arriving messages at this ingress port shall be assigned

port.

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 4095 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00023]**

**Parent Container** [EthSwtPortIngress](#page-152-2)

**Type** EcucIntegerParamDef

**Parameter Name** EthSwtPortTrafficClassAssignment

<span id="page-154-0"></span>this traffic class.

**Type** EcucIntegerParamDef

with this VLAN Id. This tagging happen also if the arriving message already has a

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

If this parameter is not defined no general port based traffic class assignment is done.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

155 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

If this parameter is not defined no changes to the VLAN Id shall happen at this ingress

**Included Containers**

[Assignment](#page-157-2)

[EthSwtPortOutboundVlanPriority](#page-157-2)

[EthSwtPriorityTrafficClass](#page-162-1)

[Assignment](#page-162-1)

**Container Name Multiplicity Scope / Dependency**

[EthSwtPortPolicer](#page-159-1) 0..32760 Definition of Rate Policing parameters.

[EthSwtPortIngressScheduler](#page-156-1) 0..\* Represents a Scheduler configuration at an ingress port.

[EthSwtPriorityRegeneration](#page-161-1) 0..8 Defines a priority regeneration where the EthSwtPriority

156 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=obsolete

RegenerationRegeneratedPriority.

regeneration shall be performed.

mappings, one for each priority.

0..8 Defines a priority based traffic class assignment. All messages

0..8 Defines a priority mapping from a regenerated VLAN priority (Eth

SwtPriorityRegeneratedIngressVlanPriority) to an outbound VLAN priority (EthSwtPriorityOutboundVlanPriority).

The EthSwtPortOutboundVlanPriorityAssignment is optional. The outbound priority mapping shall only be performed if EthSwt

RegenerationIngressPriority is replaced by EthSwtPriority

The EthSwtPriorityRegeneration is optional in case no priority

In case a EthSwtPriorityRegeneration is defined it shall have 8

with a specific priority (EthSwtPriorityTrafficClassAssignment Priority) arriving at this ingress port or, if enabled regenerated priorities (EthSwtPriorityRegeneration), shall be assigned to a traffic class (EthSwtPriorityTrafficClassAssignmentTrafficClass).

PortOutboundVlanPriorityAssignment is configured. In case an EthSwtPortOutboundVlanPriorityAssignment is defined it shall have 8 mappings, one for each priority.

EthSwtPortIngressVlanModification: EcucIntegerParamDef

EthSwtPortTrafficClassAssignment: EcucIntegerParamDef

EcucBooleanParamDef

EthSwtStreamIdentification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

defaultValue = false

min = 0 max = 4095 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = 0 EthSwtPortIngressDropUntagged:

+parameter

+reference

<span id="page-156-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

157 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

+parameter

+parameter

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPriorityRegeneration: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 8

EthSwtPortIngressDefaultVlan: EcucIntegerParamDef

EthSwtPortIngressDefaultPriority: EcucIntegerParamDef

min = 0 max = 4094 lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 1

+subContainer

+subContainer

+subContainer

+subContainer

+parameter

+parameter

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtPriorityTrafficClassAssignment: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 8

EthSwtPortOutboundVlanPriorityAssignment: EcucParamConfContainerDef

> EthSwtPortIngressScheduler: EcucParamConfContainerDef

EthSwtStreamIdentificationIngressPortRef: EcucReferenceDef

**Figure 10.7: EthSwtPortIngress**

lowerMultiplicity = 0 upperMultiplicity = 8

lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = \*

**Description** Represents a Scheduler configuration at an ingress port. **Tags:** atp.Status=draft

+destination

<span id="page-156-0"></span>**10.1.15 EthSwtPortIngressScheduler**

**Parent Container** [EthSwtPortIngress](#page-152-2)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_EthSwt\_00139] Container Name** EthSwtPortIngressScheduler

EthSwtPortIngress: EcucParamConfContainerDef

+subContainer

**Included Containers**

**Container Name Multiplicity Scope / Dependency**

<span id="page-157-0"></span>**10.1.16 EthSwtPortATSSchedulerGroup**

**SWS Item [ECUC\_EthSwt\_00194] Container Name** EthSwtPortATSSchedulerGroup **Parent Container** [EthSwtPortIngressScheduler](#page-156-1)

**SWS Item [ECUC\_EthSwt\_00195]**

**Type** EcucFloatParamDef

**Parent Container** [EthSwtPortATSSchedulerGroup](#page-157-4)

**Parameter Name** EthSwtATSGroupMaximumResidenceTime

<span id="page-157-1"></span>**10.1.17 EthSwtPortOutboundVlanPriorityAssignment**

**Container Name** EthSwtPortOutboundVlanPriorityAssignment

<span id="page-157-3"></span>bridge in seconds. **Tags:** atp.Status=draft

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00138]**

**Parent Container** [EthSwtPortIngress](#page-152-2)

**Multiplicity Configuration Class**

**Configuration Parameters**

[EthSwtPortATSSchedulerGroup](#page-157-4) 0..\* Represents an Asynchronous Traffic Scheduler Group

**Description** Represents an Asynchronous Traffic Scheduler Group configuration. **Tags:** atp.Status=draft

**Description** The parameter defines the maximum duration limit for which frames can reside in a

**Link time** –

**Post-build time** –

<span id="page-157-2"></span>5

158 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Pre-compile time** X All Variants

configuration.

<span id="page-157-4"></span>**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

RegeneratedIngressVlanPriority) to an outbound VLAN priority (EthSwtPriority

The EthSwtPortOutboundVlanPriorityAssignment is optional. The outbound priority mapping shall only be performed if EthSwtPortOutboundVlanPriorityAssignment is

In case an EthSwtPortOutboundVlanPriorityAssignment is defined it shall have 8

<span id="page-158-1"></span>Note: This parameter maps IEEE802.1Q parameter "ieee8021BridgePortOutbound

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-158-0"></span>Note: this parameter maps to IEEE802.1Q parameter "ieee8021BridgePortOutbound

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

159 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Defines a priority mapping from a regenerated VLAN priority (EthSwtPriority

OutboundVlanPriority).

**Tags:** atp.Status=draft

mappings, one for each priority.

configured.

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00192]**

**Type** EcucIntegerParamDef

**Parameter Name** EthSwtPriorityRegeneratedIngressVlanPriority **Parent Container** [EthSwtPortOutboundVlanPriorityAssignment](#page-157-2) **Description** Message priority of the outgoing message.

> AccessPriorityEntry". **Tags:** atp.Status=draft

**SWS Item [ECUC\_EthSwt\_00193]**

**Type** EcucIntegerParamDef

**Parameter Name** EthSwtPriorityOutboundVlanPriority

**Parent Container** [EthSwtPortOutboundVlanPriorityAssignment](#page-157-2)

**Description** Message priority the outgoing message will be tagged with.

AccessPriority". **Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Configuration Parameters**

<span id="page-159-0"></span>**10.1.18 EthSwtPortPolicer**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [EthSwtPortPolicer](#page-159-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_EthSwt\_00074]** (Obsolete)

**Description** Definition of Rate Policing parameters.

**SWS Item [ECUC\_EthSwt\_00075]** (Obsolete) **Parameter Name** EthSwtPortRatePolicedByteCount

**SWS Item [ECUC\_EthSwt\_00077]** (Obsolete) **Parameter Name** EthSwtPortRatePolicedPriority

<span id="page-159-1"></span>**Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

**Description** Amount of Byte Counts (excluding Header information) which can be received in a configured EthSwtPortRatePolicedTimeInterval.

**Description** Defines the priority which this rate policy shall be limited on. If no priority is given this

rate policy is not considering priority.

**Tags:** atp.Status=obsolete

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

160 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Container Name** EthSwtPortPolicer **Parent Container** [EthSwtPortIngress](#page-152-2)

**Parent Container** [EthSwtPortPolicer](#page-159-1)

**Type** EcucIntegerParamDef **Range** 1 .. 18446744073709551615

4

**Description** Time interval in seconds where a configured EthSwtPortRatePolicedByteCount can be

**Description** Action to be taken when the rate policy criteria defined for this EthSwtPortPolicer are

**Tags:** atp.Status=obsolete

EthSwtRateVlanMembershipRef.

received without a rate limitation. **Tags:** atp.Status=obsolete

dependency: If no priority is configured the rate policing only applies to the configured

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

BLOCK\_SOURCE All incoming traffic from the violating Source

DROP\_FRAME The received frame which led to the violation of

If no EthSwtRateVlanMembershipRef is configured the rate policing applies only on the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

based on the MAC-Address is blocked.

**Tags:** atp.Status=obsolete

the rate policy is dropped. **Tags:** atp.Status=obsolete

**Scope / Dependency** scope: local

**Parent Container** [EthSwtPortPolicer](#page-159-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [EthSwtPortPolicer](#page-159-1)

**Multiplicity** 0..4095

**SWS Item [ECUC\_EthSwt\_00081]** (Obsolete) **Parameter Name** EthSwtRateVlanMembershipRef

**Description** References the Vlans this rate policy shall apply to.

configured EthSwtPortRatePolicedPriority.

5

161 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Tags:** atp.Status=obsolete

**Value Configuration Class**

**Range**

**Parent Container** [EthSwtPortPolicer](#page-159-1)

**Type** EcucEnumerationParamDef

**SWS Item [ECUC\_EthSwt\_00076]** (Obsolete) **Parameter Name** EthSwtPortRatePolicedTimeInterval

**SWS Item [ECUC\_EthSwt\_00078]** (Obsolete) **Parameter Name** EthSwtPortRateViolationAction

met.

4

**Description** Defines a priority regeneration where the EthSwtPriorityRegenerationIngressPriority is

<span id="page-161-1"></span>replaced by EthSwtPriorityRegenerationRegeneratedPriority.

The EthSwtPriorityRegeneration is optional in case no priority regeneration shall be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-161-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

162 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

In case a EthSwtPriorityRegeneration is defined it shall have 8 mappings, one for each

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Type** Reference to [EthSwtVlanMembership](#page-190-2)

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-161-0"></span>**10.1.19 EthSwtPriorityRegeneration**

**Parent Container** [EthSwtPortIngress](#page-152-2)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00057] Container Name** EthSwtPriorityRegeneration

**SWS Item [ECUC\_EthSwt\_00058]**

**Type** EcucIntegerParamDef

**Parent Container** [EthSwtPriorityRegeneration](#page-161-1)

performed.

priority.

**Parameter Name** EthSwtPriorityRegenerationIngressPriority

**Description** Message priority of the incoming message.

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_EthSwt\_00059]**

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [EthSwtPriorityRegeneration](#page-161-1)

<span id="page-162-0"></span>**10.1.20 EthSwtPriorityTrafficClassAssignment**

**Container Name** EthSwtPriorityTrafficClassAssignment

**SWS Item [ECUC\_EthSwt\_00027]**

**SWS Item [ECUC\_EthSwt\_00028]**

**Description** Message priority.

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** EthSwtPriorityTrafficClassAssignmentPriority **Parent Container** [EthSwtPriorityTrafficClassAssignment](#page-162-1)

**Parent Container** [EthSwtPortIngress](#page-152-2)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**Parameter Name** EthSwtPriorityRegenerationRegeneratedPriority

**Description** Message priority the incoming message will be tagged with.

<span id="page-162-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-162-1"></span>(EthSwtPriorityTrafficClassAssignmentPriority) arriving at this ingress port or, if enabled regenerated priorities (EthSwtPriorityRegeneration), shall be assigned to a traffic class

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

163 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Description** Defines a priority based traffic class assignment. All messages with a specific priority

(EthSwtPriorityTrafficClassAssignmentTrafficClass).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-163-2"></span>**Pre-compile time** X All Variants

sequence. One SPI sequence used by EthSwt driver is in exclusive use for it. No other driver is allowed to access this sequence. EthSwt driver may use one sequence to access n Eth Swt hardware chips of the same type or n sequences are used to access one single EthSwt hardware chip. If a EthSwt hardware has no SPI interface, there is no instance of this container.

**SWS Item [ECUC\_EthSwt\_00029]**

**Description** Traffic Class value.

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

<span id="page-163-0"></span>**10.1.21 EthSwtSpi**

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_EthSwt\_00030]**

**Description** Configuration of one Ethernet Switch SPI access (if SPI is used).

**Container Name Multiplicity Scope / Dependency**

**Link time** –

**Post-build time** –

[EthSwtSpiSequence](#page-163-3) 1..\* Container gives EthSwt driver information about one SPI

<span id="page-163-3"></span>5

164 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Container Name** EthSwtSpi **Parent Container** [EthSwtConfig](#page-129-3)

**Post-Build Variant Multiplicity** true

<span id="page-163-1"></span>**10.1.22 EthSwtSpiSequence**

**Parent Container** [EthSwtSpi](#page-163-2)

**SWS Item [ECUC\_EthSwt\_00034] Container Name** EthSwtSpiSequence

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

**Parameter Name** EthSwtPriorityTrafficClassAssignmentTrafficClass

**Parent Container** [EthSwtPriorityTrafficClassAssignment](#page-162-1)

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

165 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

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

**SWS Item [ECUC\_EthSwt\_00035] Parameter Name** EthSwtSpiSequenceName **Parent Container** [EthSwtSpiSequence](#page-163-3)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00036] Parameter Name** EthSwtSpiAccessSynchronous

**Parent Container** [EthSwtSpiSequence](#page-163-3)

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Configuration Parameters**

used by EthSwt driver is in exclusive use for it. No other driver is allowed to access this sequence. EthSwt driver may use one sequence to access n EthSwt hardware chips of the same type or n sequences are used to access one single EthSwt hardware chip. If a EthSwt hardware has no SPI interface, there is no instance of this container.

SpiSequence: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+destination

SpiSequenceId: EcucIntegerParamDef symbolicNameValue = true

max = 255

+parameter

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtSpiSequence: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-165-0"></span>**10.1.23 EthSwtStreamIdentification**

**Parent Container** [EthSwtConfig](#page-129-3)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_EthSwt\_00140] Container Name** EthSwtStreamIdentification

**SWS Item [ECUC\_EthSwt\_00142]**

**Type** EcucIntegerParamDef

**Parameter Name** EthSwtStreamIdentificationPosition **Parent Container** [EthSwtStreamIdentification](#page-165-1)

gaps.

**Tags:** atp.Status=draft

**Description** Configuration of a stream identification.

<span id="page-165-1"></span>**Tags:** atp.Status=draft

+reference

+subContainer

+parameter

+subContainer

EthSwtSpi: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtSpiSequenceName: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

requiresSymbolicNameValue = true EthSwtSpiAccessSynchronous: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.8: EthSwt SPI Interaction**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-165-2"></span>Identifications. The ordered list shall start with 0 and continue as linear list with no

Note: The list is processed in ascending order. The instance of EthSwtStream

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Specifies the position as unique ID within an ordered list of instances of EthSwtStream

Identification with position 0 is processed first.

5

166 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

167 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

configuration in the scope of the PSFP.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[EthSwtPSFP](#page-168-1) 0..\* Configuration of Per-stream Filtering and Policing (PSFP).

[EthSwtPortATSScheduler](#page-172-1) 0..1 Configuration of an Asynchronous Traffic Scheduler

[EthSwtStreamFilterAction](#page-174-1) 0..1 Configuration of a stream filter action.

[EthSwtStreamFilterRule](#page-177-2) 1 Configuration of a filter rule.

**Description** Reference to the ingress ports this stream identification applies to. **Tags:** atp.Status=draft

**Scope / Dependency** scope: ECU

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_EthSwt\_00152]**

**Parent Container** [EthSwtStreamIdentification](#page-165-1)

**Type** Reference to [EthSwtPortIngress](#page-152-2)

**Parameter Name** EthSwtStreamIdentificationIngressPortRef

**Container Name Multiplicity Scope / Dependency**

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00153]**

**Parent Container** [EthSwtStreamIdentification](#page-165-1)

**Type** Reference to [EthSwtPortEgress](#page-141-1)

**Parameter Name** EthSwtPortEgressStreamIdentificationEgressPortRef

**Description** Reference to the egress ports this stream identification applies to. **Tags:** atp.Status=draft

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

+reference

+subContainer

+parameter

+parameter

+subContainer

lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+destination

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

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

> EthSwtPortATSScheduler: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> EthSwtPSFP: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.9: EthSwtStreamIdentification**

168 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtStreamIdentificationIngressPortRef: EcucReferenceDef

ETHSWT\_STREAM\_EGRESS\_DESTINATION\_EXTEND: EcucEnumerationLiteralDef

EthSwtPortEgressStreamIdentificationEgressPortRef: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1

+literal

+reference

+reference

+subContainer

+subContainer

EthSwtStreamIdentification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

EthSwtStreamGateIPV: EcucIntegerParamDef

EthSwtFlowMeteringCIR: EcucIntegerParamDef

EthSwtFlowMeteringCBS: EcucIntegerParamDef

EthSwtFlowMeteringEIR: EcucIntegerParamDef

EthSwtFlowMeteringEBS: EcucIntegerParamDef

EthSwtFlowMeterCF: EcucBooleanParamDef

ETHSWT\_COLOR\_BLIND: EcucEnumerationLiteralDef

EcucEnumerationLiteralDef

upperMultiplicity = 1 ETHSWT\_COLOR\_AWARE:

+literal

+literal

+parameter

+parameter

+parameter

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

min = 0 max = 4294967295

min = 0 max = 255

min = 0 max = 4294967295

min = 0 max = 255

<span id="page-168-0"></span>**10.1.24 EthSwtPSFP**

**SWS Item [ECUC\_EthSwt\_00154]**

**Parent Container** [EthSwtStreamIdentification](#page-165-1)

**Description** Configuration of Per-stream Filtering and Policing (PSFP). **Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

[EthSwtFlowMetering](#page-169-1) 0..1 Configuration of a flow metering.

[EthSwtStreamGate](#page-171-2) 1 Configuration of a stream gate.

+subContainer

+subContainer

<span id="page-168-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

EthSwtStreamGate: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

EthSwtFlowMetering: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtFlowMeteringColorMode: EcucEnumerationParamDef lowerMultiplicity = 1

**Figure 10.10: EthSwtPSFP**

169 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

+parameter

**Container Name** EthSwtPSFP

**Post-Build Variant Multiplicity** true

EthSwtStreamIdentification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtPSFP: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

<span id="page-169-0"></span>**10.1.25 EthSwtFlowMetering**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_EthSwt\_00157] Container Name** EthSwtFlowMetering **Parent Container** [EthSwtPSFP](#page-168-1)

**SWS Item [ECUC\_EthSwt\_00162] Parameter Name** EthSwtFlowMeterCF **Parent Container** [EthSwtFlowMetering](#page-169-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00159] Parameter Name** EthSwtFlowMeteringCBS **Parent Container** [EthSwtFlowMetering](#page-169-1)

**Type** EcucIntegerParamDef

**Description** Configuration of a flow metering.

<span id="page-169-1"></span>**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Note: this parameter maps to IEEE802.1Q parameter "ieee8021PSFPFlowMeterCF".

<span id="page-169-2"></span>Note: this parameter maps to IEEE802.1Q parameter "ieee8021PSFPFlowMeterCBS".

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

170 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Description** Coupling Flag that defines if unused "green" tokens in the first bucket are transferred to

<span id="page-169-3"></span>the second bucket as "yellow" tokens.

**Tags:** atp.Status=draft

**Description** Committed Burst Size (accepted burst size in green token bucket).

**Tags:** atp.Status=draft

**SWS Item [ECUC\_EthSwt\_00158] Parameter Name** EthSwtFlowMeteringCIR **Parent Container** [EthSwtFlowMetering](#page-169-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Range** 0 .. 255

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00161] Parameter Name** EthSwtFlowMeteringEBS **Parent Container** [EthSwtFlowMetering](#page-169-1)

**Type** EcucIntegerParamDef

**Value Configuration Class**

**Range**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00163] Parameter Name** EthSwtFlowMeteringColorMode

**Type** EcucEnumerationParamDef

**Parent Container** [EthSwtFlowMetering](#page-169-1)

**Value Configuration Class**

**Description** Committed Information Rate (accepted rate in green token bucket) in bits per second.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Parameter that defines if color-aware or color-blind mode is used. The mode indicates

ETHSWT\_COLOR\_AWARE color aware color mode.

ETHSWT\_COLOR\_BLIND color blind color mode.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-170-2"></span>Note: this parameter maps to IEEE802.1Q parameter "ieee8021PSFPFlowMeterEBS".

frames are treated like green frames.

**Tags:** atp.Status=draft

**Description** Excess burst size (accepted burst size in yellow token bucket).

**Tags:** atp.Status=draft

5

171 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Tags:** atp.Status=draft

<span id="page-170-1"></span>Note: this parameter maps to IEEE802.1Q parameter "ieee8021PSFPFlowMeterCIR".

<span id="page-170-0"></span>if a color that might be assigned at ingress is used to chose the bucket from which to take tokens; only green and yellow can be assigned; basically, in color-blind mode, all

Note: this parameter maps to IEEE802.1Q parameter "ieee8021PSFPFlowMeterCM".

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

4

**Link time** –

**Post-build time** –

**Description** Excess Information Rate (accepted rate in yellow token bucket) in bits per second.

**Link time** –

**Post-build time** –

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-171-1"></span>5

172 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-171-3"></span>Note: this parameter maps to IEEE802.1Q parameter "ieee8021PSFPFlowMeterEIR".

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-171-0"></span>**10.1.26 EthSwtStreamGate**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_EthSwt\_00155] Container Name** EthSwtStreamGate **Parent Container** [EthSwtPSFP](#page-168-1)

**SWS Item [ECUC\_EthSwt\_00156] Parameter Name** EthSwtStreamGateIPV **Parent Container** [EthSwtStreamGate](#page-171-2)

**Description** Configuration of a stream gate.

<span id="page-171-2"></span>**Tags:** atp.Status=draft

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00160] Parameter Name** EthSwtFlowMeteringEIR **Parent Container** [EthSwtFlowMetering](#page-169-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Value Configuration Class**

4 **Description** Internal Priority Value (IPV), a priority value that determines the assigned traffic class.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Configuration of an Asynchronous Traffic Scheduler configuration in the scope of the

<span id="page-172-2"></span>5

173 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

ignored.

**Multiplicity** 0..1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-172-0"></span>**10.1.27 EthSwtPortATSScheduler**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_EthSwt\_00151] Container Name** EthSwtPortATSScheduler **Parent Container** [EthSwtStreamIdentification](#page-165-1)

**SWS Item [ECUC\_EthSwt\_00197]**

**Parent Container** [EthSwtPortATSScheduler](#page-172-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parameter Name** EthSwtPortATSCommitedBurstSize

**Description** Maximum token capacity of the token bucket.

<span id="page-172-1"></span>PSFP.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Type** EcucIntegerParamDef

**Tags:** atp.Status=draft

Note: Only the least 3 significant bits shall be configured. The remaining bits shall be

<span id="page-173-0"></span>4

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00196]**

**Parent Container** [EthSwtPortATSScheduler](#page-172-1)

**Parameter Name** EthSwtPortATSSchedulerGroupRef

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00198]**

**Parent Container** [EthSwtPortATSScheduler](#page-172-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parameter Name** EthSwtPortATSCommitedInformationRate

**Description** Defines the rate at which the token bucket is refilled with tokens. **Tags:** atp.Status=draft

**Description** Defines to which ATS scheduler group this ATS scheduler belongs to.

**Link time** –

**Post-build time** –

174 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-173-1"></span>**Tags:** atp.Status=draft

**Type** Reference to [EthSwtPortATSSchedulerGroup](#page-157-4)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

EthSwtStreamIdentification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

EthSwtPortATSCommitedBurstSize: EcucIntegerParamDef

EthSwtPortATSCommitedInformationRate: EcucIntegerParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

EthSwtStreamIdentificationIngressPortRef: EcucReferenceDef

+reference

lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtATSGroupMaximumResidenceTime: EcucFloatParamDef

+subContainer

**Figure 10.11: EthSwtPortEgressShaperATS**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-174-2"></span>5

175 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

+parameter

+parameter

min = 0 max = INF

EthSwtPortATSSchedulerGroupRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+reference

+parameter

+destination

EthSwtPortATSScheduler: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-174-1"></span>**Tags:** atp.Status=draft

EthSwtPortIngress: EcucParamConfContainerDef

EthSwtPortIngressScheduler: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

EthSwtPortATSSchedulerGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

<span id="page-174-0"></span>**10.1.28 EthSwtStreamFilterAction**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Configuration Parameters**

**SWS Item [ECUC\_EthSwt\_00143] Container Name** EthSwtStreamFilterAction **Parent Container** [EthSwtStreamIdentification](#page-165-1)

**SWS Item [ECUC\_EthSwt\_00145]**

**Parent Container** [EthSwtStreamFilterAction](#page-174-1)

**Description** Configuration of a stream filter action.

**Parameter Name** EthSwtStreamFilterActionBlockSource

**Description** Enables Blocking all frames from the MAC address.

**Tags:** atp.Status=draft

AUTOSAR CP R22-11

EthSwtPSFP: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-175-1"></span>**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

overwritten.

**Description** Defines the action to modify the destination port(s) determined by the frame forwarding

5

176 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

frame is extended or overwritten.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-175-2"></span>an Ethernet frame. **Tags:** atp.Status=draft

0..1 Defines the action to modify the destination port(s) determined

0..1 Defines the action to modify the VLAN-ID within a VLAN tag of

process for an particular Ethernet frame. Either the egress destination of an Ethernet

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

by the frame forwarding process for an particular Ethernet frame. Either the egress destination of an Ethernet frame is extended or

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00144]**

**Parent Container** [EthSwtStreamFilterAction](#page-174-1) **Description** Enables Drop Frame action.

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00148]**

**Parent Container** [EthSwtStreamFilterAction](#page-174-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Parameter Name** EthSwtStreamFilterActionDropFrame

**Container Name Multiplicity Scope / Dependency**

<span id="page-175-0"></span>**10.1.29 EthSwtStreamFilterActionDestinationPortModification**

**Container Name** EthSwtStreamFilterActionDestinationPortModification

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Included Containers**

[EthSwtStreamFilterAction](#page-175-2) [DestinationPortModification](#page-175-2)

[EthSwtStreamFilterActionVlan](#page-177-3)

[Modification](#page-177-3)

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-176-1"></span>extend the egress destination of an Ethernet

overwrite the egress destination of an Ethernet

<span id="page-176-3"></span>frame.

<span id="page-176-2"></span>frame.

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

<span id="page-176-0"></span>**Tags:** atp.Status=draft

4

**Description** Defines the method to modify the egress destination. Either overwrite or extend the

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00149]**

**Type** Reference to [EthSwtPortEgress](#page-141-1)

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_EthSwt\_00150]**

**Type** EcucEnumerationParamDef

**Parameter Name** EthSwtStreamFilterActionDestinationPortModificationType **Parent Container** [EthSwtStreamFilterActionDestinationPortModification](#page-175-2)

> egress destination. **Tags:** atp.Status=draft

ETHSWT\_STREAM\_EGRESS\_ DESTINATION\_EXTEND

ETHSWT\_STREAM\_EGRESS\_ DESTINATION\_OVERWRITE

**Link time** –

**Post-build time** –

**Description** Defines a set of destination ports (egress ports) used for the modification of the egress

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** EthSwtStreamFilterActionDestinationPortModificationEgressPortRef

destination of an Ethernet frame.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

177 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Parent Container** [EthSwtStreamFilterActionDestinationPortModification](#page-175-2)

**Tags:** atp.Status=draft

<span id="page-177-0"></span>**10.1.30 EthSwtStreamFilterActionVlanModification**

**Container Name** EthSwtStreamFilterActionVlanModification

**Parameter Name** EthSwtStreamFilterActionVlanModificationVlanId **Parent Container** [EthSwtStreamFilterActionVlanModification](#page-177-3)

> <span id="page-177-4"></span>Ethernet frame. **Tags:** atp.Status=draft

> <span id="page-177-2"></span>**Tags:** atp.Status=draft

5

178 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-177-3"></span>**Tags:** atp.Status=draft

**Description** Defines the action to modify the VLAN-ID within a VLAN tag of an Ethernet frame.

**Link time** –

**Post-build time** –

**Description** Defines the VLAN-ID to modify the existing VLAN-ID within the VLAN tag of an

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**SWS Item [ECUC\_EthSwt\_00146]**

**Parent Container** [EthSwtStreamFilterAction](#page-174-1)

**SWS Item [ECUC\_EthSwt\_00147]**

**Type** EcucIntegerParamDef

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Range** 0 .. 4094 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-177-1"></span>**10.1.31 EthSwtStreamFilterRule**

**SWS Item [ECUC\_EthSwt\_00141] Container Name** EthSwtStreamFilterRule **Parent Container** [EthSwtStreamIdentification](#page-165-1) **Description** Configuration of a filter rule.

**SWS Item [ECUC\_EthSwt\_00170] Parameter Name** EthSwtStreamFilterEtherType **Parent Container** [EthSwtStreamFilterRule](#page-177-2)

**Configuration Parameters**

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Definition of the filter IEEE1722 Stream Id. Specifies a 64 bit Stream Id.

**Link time** –

**Post-build time** –

5

179 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Tags:** atp.Status=draft

<span id="page-178-0"></span>**Tags:** atp.Status=draft

**Description** Definition of the filter Ether Type.

**Type** EcucIntegerParamDef

**Multiplicity** 0..\*

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Range** 0 .. 4094 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_EthSwt\_00168] Parameter Name** EthSwtStreamFilterVlanId **Parent Container** [EthSwtStreamFilterRule](#page-177-2) **Description** Definition of the filter VLAN ID.

**Type** EcucIntegerParamDef

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00181]**

**Parent Container** [EthSwtStreamFilterRule](#page-177-2)

**Type** EcucStringParamDef

**Parameter Name** EthSwtStreamFilterIEEE1722StreamId

**Tags:** atp.Status=draft

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

[EthSwtStreamFilterMACDest](#page-183-1)

[EthSwtStreamFilterMACSrc](#page-184-1)

[Address](#page-183-1)

[Address](#page-184-1)

**SWS Item [ECUC\_EthSwt\_00169] Parameter Name** EthSwtStreamFilterVlanPriority **Parent Container** [EthSwtStreamFilterRule](#page-177-2)

**Type** EcucIntegerParamDef

**Description** Definition of the filter VLAN Priority.

**Container Name Multiplicity Scope / Dependency**

[EthSwtStreamFilterIPDestAddress](#page-181-1) 0..\* Configuration of one IP destination filter.

[EthSwtStreamFilterTcpDestPort](#page-185-1) 0..\* Configuration of a TCP destination port filter.

[EthSwtStreamFilterUdpDestPort](#page-187-1) 0..\* Configuration of a UDP destination port filter.

[EthSwtStreamFilterTcpSrcPort](#page-186-1) 0..\* Configuration of a TCP source port filter.

[EthSwtStreamFilterUdpSrcPort](#page-188-1) 0..\* Configuration of a UDP source port filter.

[EthSwtStreamFilterIPSrcAddress](#page-182-1) 0..\* Configuration of one IP source filter.

**Tags:** atp.Status=draft

**Value Configuration Class**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

0..\* Configuration of one MAC destination filter. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

180 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

0..\* Configuration of one MAC source filter. **Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

EthSwtStreamFilterMACAddressKey: EcucStringParamDef regularExpression = [0-9a-fA-F]{2}[[:-][0-9a-fA-F]{2}]{5}

EthSwtStreamFilterMACAddressMask: EcucStringParamDef regularExpression = [0-9a-fA-F]{2}[[:-][0-9a-fA-F]{2}]{5}

minLength = 17 maxLength = 17

minLength = 17 maxLength = 17

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtStreamFilterVlanPriority: EcucIntegerParamDef

EthSwtStreamFilterIPAddressKey: EcucStringParamDef

EthSwtStreamFilterIPAddressMask: EcucStringParamDef

EthSwtStreamFilterPortLowerValue: EcucIntegerParamDef

EthSwtStreamFilterPortUpperValue: EcucIntegerParamDef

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

+parameter

+parameter

+parameter

min = 0 max = 65535

EthSwtStreamFilterRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

EthSwtStreamFilterMACSrcAddress: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtStreamFilterMACDestAddress: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> EthSwtStreamFilterVlanId: EcucIntegerParamDef

EthSwtStreamFilterEtherType: EcucIntegerParamDef

EthSwtStreamFilterIPSrcAddress: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer +parameter

EthSwtStreamFilterIPDestAddress: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtStreamFilterUdpSrcPort: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* EthSwtStreamFilterTcpSrcPort: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtStreamFilterUdpDestPort: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* EthSwtStreamFilterTcpDestPort: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtStreamFilterIEEE1722StreamId: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.12: EthSwtStreamFilterRule**

181 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

min = 0 max = 4094 lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+parameter

+parameter

+subContainer

+subContainer

+parameter

+subContainer

+subContainer

+subContainer

+subContainer

EthSwtStreamIdentification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-181-0"></span>**10.1.32 EthSwtStreamFilterIPDestAddress**

**Container Name** EthSwtStreamFilterIPDestAddress

**Description** Configuration of one IP destination filter.

<span id="page-181-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

182 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**SWS Item [ECUC\_EthSwt\_00172]**

**Parent Container** [EthSwtStreamFilterRule](#page-177-2)

**SWS Item [ECUC\_EthSwt\_00173]**

**Description** IP address key pattern.

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00174]**

**Description** IP address mask pattern.

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Parameter Name** EthSwtStreamFilterIPAddressMask **Parent Container** [EthSwtStreamFilterIPDestAddress](#page-181-1)

**Parameter Name** EthSwtStreamFilterIPAddressKey **Parent Container** [EthSwtStreamFilterIPDestAddress](#page-181-1)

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

<span id="page-182-0"></span>**10.1.33 EthSwtStreamFilterIPSrcAddress**

**SWS Item [ECUC\_EthSwt\_00171]**

**Parent Container** [EthSwtStreamFilterRule](#page-177-2)

**SWS Item [ECUC\_EthSwt\_00173]**

**Description** IP address key pattern.

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00174]**

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Parameter Name** EthSwtStreamFilterIPAddressMask **Parent Container** [EthSwtStreamFilterIPSrcAddress](#page-182-1) **Description** IP address mask pattern.

**Parameter Name** EthSwtStreamFilterIPAddressKey **Parent Container** [EthSwtStreamFilterIPSrcAddress](#page-182-1)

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

<span id="page-182-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

183 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-183-0"></span>**10.1.34 EthSwtStreamFilterMACDestAddress**

**Container Name** EthSwtStreamFilterMACDestAddress

**Description** Configuration of one MAC destination filter.

<span id="page-183-1"></span>**Tags:** atp.Status=draft

**Description** Specifies the 48-bit physical address (MAC address) key value. **Tags:** atp.Status=draft

**Description** Specifies the 48-bit physical address (MAC address) mask value. **Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

184 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**SWS Item [ECUC\_EthSwt\_00165]**

**Parent Container** [EthSwtStreamFilterRule](#page-177-2)

**SWS Item [ECUC\_EthSwt\_00166]**

**Type** EcucStringParamDef

**Parameter Name** EthSwtStreamFilterMACAddressKey **Parent Container** [EthSwtStreamFilterMACDestAddress](#page-183-1)

**Regular Expression** [0-9a-fA-F]{2}[[:-][0-9a-fA-F]{2}]{5}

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

**Parameter Name** EthSwtStreamFilterMACAddressMask **Parent Container** [EthSwtStreamFilterMACDestAddress](#page-183-1)

**Regular Expression** [0-9a-fA-F]{2}[[:-][0-9a-fA-F]{2}]{5}

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

<span id="page-184-0"></span>**10.1.35 EthSwtStreamFilterMACSrcAddress**

**Container Name** EthSwtStreamFilterMACSrcAddress

**Description** Configuration of one MAC source filter.

<span id="page-184-1"></span>**Tags:** atp.Status=draft

**Description** Specifies the 48-bit physical address (MAC address) key value. **Tags:** atp.Status=draft

**Description** Specifies the 48-bit physical address (MAC address) mask value. **Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

185 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**SWS Item [ECUC\_EthSwt\_00164]**

**Parent Container** [EthSwtStreamFilterRule](#page-177-2)

**SWS Item [ECUC\_EthSwt\_00166]**

**Type** EcucStringParamDef

**Parameter Name** EthSwtStreamFilterMACAddressKey **Parent Container** [EthSwtStreamFilterMACSrcAddress](#page-184-1)

**Regular Expression** [0-9a-fA-F]{2}[[:-][0-9a-fA-F]{2}]{5}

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

**Parameter Name** EthSwtStreamFilterMACAddressMask **Parent Container** [EthSwtStreamFilterMACSrcAddress](#page-184-1)

**Regular Expression** [0-9a-fA-F]{2}[[:-][0-9a-fA-F]{2}]{5}

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

<span id="page-185-0"></span>**10.1.36 EthSwtStreamFilterTcpDestPort**

**SWS Item [ECUC\_EthSwt\_00178] Container Name** EthSwtStreamFilterTcpDestPort **Parent Container** [EthSwtStreamFilterRule](#page-177-2)

**SWS Item [ECUC\_EthSwt\_00179]**

**Type** EcucIntegerParamDef

**Parameter Name** EthSwtStreamFilterPortLowerValue **Parent Container** [EthSwtStreamFilterTcpDestPort](#page-185-1) **Description** Definition of the filter port lower value.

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

**Parameter Name** EthSwtStreamFilterPortUpperValue **Parent Container** [EthSwtStreamFilterTcpDestPort](#page-185-1) **Description** Definition of the filter port upper value.

**Multiplicity Configuration Class**

**Configuration Parameters**

**Description** Configuration of a TCP destination port filter.

<span id="page-185-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

186 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** –

**Post-build time** –

<span id="page-186-0"></span>**10.1.37 EthSwtStreamFilterTcpSrcPort**

**SWS Item [ECUC\_EthSwt\_00176] Container Name** EthSwtStreamFilterTcpSrcPort **Parent Container** [EthSwtStreamFilterRule](#page-177-2)

**SWS Item [ECUC\_EthSwt\_00179]**

**Type** EcucIntegerParamDef

**Parameter Name** EthSwtStreamFilterPortLowerValue **Parent Container** [EthSwtStreamFilterTcpSrcPort](#page-186-1) **Description** Definition of the filter port lower value.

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

**Parameter Name** EthSwtStreamFilterPortUpperValue **Parent Container** [EthSwtStreamFilterTcpSrcPort](#page-186-1) **Description** Definition of the filter port upper value.

**Multiplicity Configuration Class**

**Configuration Parameters**

**Description** Configuration of a TCP source port filter.

<span id="page-186-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

187 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** –

**Post-build time** –

<span id="page-187-0"></span>**10.1.38 EthSwtStreamFilterUdpDestPort**

**SWS Item [ECUC\_EthSwt\_00177] Container Name** EthSwtStreamFilterUdpDestPort

**Parent Container** [EthSwtStreamFilterRule](#page-177-2)

**SWS Item [ECUC\_EthSwt\_00179]**

**Type** EcucIntegerParamDef

**Parameter Name** EthSwtStreamFilterPortLowerValue **Parent Container** [EthSwtStreamFilterUdpDestPort](#page-187-1) **Description** Definition of the filter port lower value.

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

**Parameter Name** EthSwtStreamFilterPortUpperValue **Parent Container** [EthSwtStreamFilterUdpDestPort](#page-187-1) **Description** Definition of the filter port upper value.

**Multiplicity Configuration Class**

**Configuration Parameters**

**Description** Configuration of a UDP destination port filter.

<span id="page-187-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

188 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** –

**Post-build time** –

<span id="page-188-0"></span>**10.1.39 EthSwtStreamFilterUdpSrcPort**

**SWS Item [ECUC\_EthSwt\_00175] Container Name** EthSwtStreamFilterUdpSrcPort **Parent Container** [EthSwtStreamFilterRule](#page-177-2)

**SWS Item [ECUC\_EthSwt\_00179]**

**Type** EcucIntegerParamDef

**Parameter Name** EthSwtStreamFilterPortLowerValue **Parent Container** [EthSwtStreamFilterUdpSrcPort](#page-188-1) **Description** Definition of the filter port lower value.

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

**Parameter Name** EthSwtStreamFilterPortUpperValue **Parent Container** [EthSwtStreamFilterUdpSrcPort](#page-188-1) **Description** Definition of the filter port upper value.

**Multiplicity Configuration Class**

**Configuration Parameters**

**Description** Configuration of a UDP source port filter.

<span id="page-188-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

189 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Link time** –

**Post-build time** –

<span id="page-189-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

190 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

be reached via the referenced port and if available via the referenced VLAN . Note that

**Description** Specifies a 48-bit physical addresses (MAC addresses) network byte order, which can

further addresses can be learned during runtime.

<span id="page-189-0"></span>**10.1.40 EthSwtMacForwardingTable**

**Parent Container** [EthSwtConfig](#page-129-3)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** –

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 0..255

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_EthSwt\_00207]**

**Type** Reference to [EthSwtPort](#page-134-1)

**Parameter Name** EthSwtMacForwardingTablePortRef **Parent Container** [EthSwtMacForwardingTable](#page-189-1)

**Description** References the ports the MAC shall be assigned to.

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_EthSwt\_00205] Container Name** EthSwtMacForwardingTable

**SWS Item [ECUC\_EthSwt\_00206] Parameter Name** EthSwtPredefinedMacAddress **Parent Container** [EthSwtMacForwardingTable](#page-189-1)

**Type** EcucStringParamDef

**Regular Expression** [0-9a-fA-F]{2}[[:-][0-9a-fA-F]{2}]{5}

**Description** Represents a MAC forwarding table.

<span id="page-190-0"></span>**10.1.41 EthSwtVlanMembership**

**Parent Container** [EthSwtConfig](#page-129-3)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Range** 0 .. 4094 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**Included Containers**

[Entry](#page-190-3)

[EthSwtVlanMembershipPortRef](#page-190-3)

**SWS Item [ECUC\_EthSwt\_00199] Container Name** EthSwtVlanMembership

**SWS Item [ECUC\_EthSwt\_00202] Parameter Name** EthSwtVlanMembershipId **Parent Container** [EthSwtVlanMembership](#page-190-2)

**Type** EcucIntegerParamDef

**Description** Determines the membership of this Ethernet switch and the referenced ports to the

referenced ports.

**Description** Determines the VID of the virtual network this port belongs to.

**Container Name Multiplicity Scope / Dependency**

<span id="page-190-1"></span>**10.1.42 EthSwtVlanMembershipPortRefEntry**

**Container Name** EthSwtVlanMembershipPortRefEntry

**SWS Item [ECUC\_EthSwt\_00203]**

**Parent Container** [EthSwtVlanMembership](#page-190-2)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

<span id="page-190-2"></span>virtual network, i.e. frames with this VID can be received and transmitted via the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Determines the VLAN membership of one referenced ports to the virtual network and

191 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

0..255 Determines the VLAN membership of one referenced ports to

the according forwarding type (NOT\_SENT, SENT\_UNTAGGED, SENT\_TAGGED).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-190-3"></span>SENT, SENT\_UNTAGGED, SENT\_TAGGED).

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

**SWS Item [ECUC\_EthSwt\_00204] Parameter Name** EthSwtVlanMembershipPortRef **Parent Container** [EthSwtVlanMembershipPortRefEntry](#page-190-3)

**Type** Reference to [EthSwtPort](#page-134-1)

**Value Configuration Class**

**Range**

**Parent Container** [EthSwtVlanMembershipPortRefEntry](#page-190-3)

handled.

**Description** Reference to one port the VLAN shall be assigned to.

**Description** Defines how the message with a specific VLAN Id at the referenced port shall be

ETHSWT\_NOT\_SENT The message with the specific VLAN Id shall not

ETHSWT\_SENT\_TAGGED The message with the specific VLAN Id shall be

ETHSWT\_SENT\_UNTAGGED The message with the specific VLAN Id shall be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

192 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-191-3"></span><span id="page-191-1"></span><span id="page-191-0"></span>be sent at the referenced port.

<span id="page-191-2"></span>sent with its VLAN Id at the referenced port.

<span id="page-191-4"></span>sent untagged at the referenced port.

ETHSWT\_NOT\_SENT: EcucEnumerationLiteralDef ETHSWT\_SENT\_UNTAGGED: EcucEnumerationLiteralDef ETHSWT\_SENT\_TAGGED: EcucEnumerationLiteralDef

+literal +literal

+literal

+reference

+reference

+destination

EthSwtVlanMembershipPortRef: EcucReferenceDef

EthSwtMacForwardingTablePortRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 255

+destination

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtManagementPortRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

+reference

EthSwtMacForwardingTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+subContainer

EthSwtVlanForwardingType: EcucEnumerationParamDef

+parameter

EthSwtVlanMembershipPortRefEntry: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 255

EthSwtPredefinedMacAddress: EcucStringParamDef regularExpression = [0-9a-fA-F]{2}[[:-][0-9a-fA-F]{2}]{5}

EthSwtVlanMembershipId: EcucIntegerParamDef

<span id="page-192-2"></span>**Figure 10.13: EthSwtVlanMacForward**

<span id="page-192-1"></span>5

193 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

min = 0 max = 4094

+parameter

**Description** General configuration of Ethernet Switch Driver module.

**Description** Enables / Disables EthSwt\_CheckWakeup API.

+subContainer

EthSwt: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

EthSwtVlanMembership: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 4095

+subContainer

<span id="page-192-0"></span>**10.1.43 EthSwtGeneral**

**Configuration Parameters**

**SWS Item [ECUC\_EthSwt\_00003]**

**SWS Item [ECUC\_EthSwt\_00136] Parameter Name** EthSwtCheckWakeupApi

**Type** EcucBooleanParamDef

**Container Name** EthSwtGeneral **Parent Container** [EthSwt](#page-127-3)

**Parent Container** [EthSwtGeneral](#page-192-2)

**Multiplicity** 1

<span id="page-193-1"></span>4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Switches the development error detection and notification on or off.

**Description** Enables / Disables EthSwt\_DeletePortMirrorConfiguration API

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-193-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Enable/disable the APIs for cable diagnostic: EthSwt\_RunPortCableDiagnostic, Eth Swt\_GetPortCableDiagnosticsResult

**Link time** –

**Post-build time** –

5

194 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthSwt\_00133]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00002] Parameter Name** EthSwtDevErrorDetect **Parent Container** [EthSwtGeneral](#page-192-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00135]**

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtEnableCableDiagnosticApi

**Parameter Name** EthSwtDeletePortMirrorConfigurationApi

**Value Configuration Class**

<span id="page-194-2"></span>4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

<span id="page-194-1"></span>**Post-build time** –

**Link time** –

<span id="page-194-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

5

195 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Multiplicity** 0..1

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00055] Parameter Name** EthSwtEnableVlanApi **Parent Container** [EthSwtGeneral](#page-192-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00052] Parameter Name** EthSwtGetArlTableApi **Parent Container** [EthSwtGeneral](#page-192-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00121] Parameter Name** EthSwtGetBaudRateApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00124] Parameter Name** EthSwtGetCfgDataRawDone

**Type** EcucFunctionNameDef

**Description** Enables / Disables EthSwt\_EnableVLAN API.

**Description** Enables / Disables EthSwt\_GetArlTable API.

**Description** Enables / Disables EthSwt\_GetBaudRate API

**Description** Defines the function name for <GetCfgDataRawDone>

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-195-0"></span>5

196 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

EthSwtGetCfgRaw is set to TRUE.

**Description** Disable /Enable support of reading raw data from switch memory

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: The function GetCfgDataRawDone shall only be configured if parameter

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** –

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00123] Parameter Name** EthSwtGetCfgRaw **Parent Container** [EthSwtGeneral](#page-192-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00053] Parameter Name** EthSwtGetCounterValuesApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00122] Parameter Name** EthSwtGetDuplexModeApi

**Type** EcucBooleanParamDef

**Description** Enables / Disables EthSwt\_GetCounterValues API

**Description** Enables / Disables EthSwt\_GetDuplexMode API

**Value Configuration Class**

4

**Link time** –

<span id="page-196-0"></span>**Post-build time** –

**Link time** –

<span id="page-196-1"></span>**Post-build time** –

**Link time** –

<span id="page-196-2"></span>**Post-build time** –

**Link time** –

**Post-build time** –

197 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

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

**SWS Item [ECUC\_EthSwt\_00120] Parameter Name** EthSwtGetLinkStateApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00061]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00131]**

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtGetMaxFIFOBufferFillLevelApi

**Parameter Name** EthSwtGetMacLearningModeApi

**Description** Enables / Disables EthSwt\_GetMacLearningMode API.

**Description** Enables / Disables EthSwt\_GetMaxFIFOBufferFillLevel API.

**Description** Enables / Disables EthSwt\_GetLinkState API

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00092]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00083] Parameter Name** EthSwtGetPortIdentifierApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00051] Parameter Name** EthSwtGetPortMacAddrApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00087] Parameter Name** EthSwtGetPortMirrorStateApi

**Type** EcucBooleanParamDef

**Description** Enables / Disables EthSwt\_GetPortIdentifier API

**Description** Enables / Disables EthSwt\_GetPortMacAddr API.

**Description** Enables / Disables EthSwt\_GetPortMirrorState API

**Parent Container** [EthSwtGeneral](#page-192-2)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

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

**Parameter Name** EthSwtGetPortCableDiagnosticsResultApi

**Description** Enables / Disables EthSwt\_GetPortCableDiagnosticsResult API

<span id="page-197-3"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

<span id="page-197-1"></span>**Post-build time** –

**Link time** –

<span id="page-197-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-197-2"></span>5

198 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-198-2"></span>4

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-198-1"></span>**Post-build time** –

**Link time** –

<span id="page-198-3"></span>**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-198-0"></span>5

199 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Description** Enables / Disables EthSwt\_GetPortSignalQuality API

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Value Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00082] Parameter Name** EthSwtGetPortSignalQualityApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00065] Parameter Name** EthSwtGetRxStatsApi **Parent Container** [EthSwtGeneral](#page-192-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00084] Parameter Name** EthSwtGetSwitchIdentifierApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00118] Parameter Name** EthSwtGetSwitchPortModeApi

**Description** Enables / Disables EthSwt\_GetRxStats API.

**Description** Enables / Disables EthSwt\_GetSwitchIdentifier API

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

<span id="page-199-0"></span>**Post-build time** –

**Link time** –

<span id="page-199-2"></span>**Post-build time** –

**Link time** –

<span id="page-199-1"></span>**Post-build time** –

**Link time** –

**Post-build time** –

5

200 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Description** Enables / Disables EthSwt\_GetSwitchPortWakeupReason API.

**Description** Enables / Disables EthSwt\_GetSwitchPortMode API

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Value Configuration Class**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00137]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00066] Parameter Name** EthSwtGetSwitchRegApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00100]**

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtGetTxErrorCounterValuesApi

**Description** Enables/Disables Eth\_GetTxErrorCounterValues API.

**Description** Enables / Disables EthSwt\_GetSwitchReg API.

**Parameter Name** EthSwtGetSwitchPortWakeupReasonApi

<span id="page-200-2"></span>4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

<span id="page-200-1"></span>**Post-build time** –

**Description** Enables/Disables the Global Time APIs used amongst others by Global Time Synchronization over Ethernet.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

201 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Description** Specifies the InstanceId of this module instance. If only one instance is present it shall

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Scope / Dependency** scope: local

**Parameter Name** EthSwtIndex **Parent Container** [EthSwtGeneral](#page-192-2)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**SWS Item [ECUC\_EthSwt\_00115] Parameter Name** EthSwtLinkDownCallout

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00099] Parameter Name** EthSwtGetTxStatsApi **Parent Container** [EthSwtGeneral](#page-192-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00107] Parameter Name** EthSwtGlobalTimeSupportApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00033]**

**Type** EcucIntegerParamDef

<span id="page-200-0"></span>have the Id 0.

**Description** Enables/Disables Eth\_GetTxStats API.

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-201-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

5

202 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Value Configuration Class Pre-compile time** X All Variants

**Description** Defines the function name for the <EthSwtLinkDownCallout> callout.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Defines the function name for the <EthSwtLinkUpCallout> callout.

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_EthSwt\_00102] Parameter Name** EthSwtLowPowerModeSupport

**Type** EcucBooleanParamDef

**Description** Disable / Enable support of low power mode.

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00116] Parameter Name** EthSwtLinkUpCallout **Parent Container** [EthSwtGeneral](#page-192-2)

**Type** EcucFunctionNameDef

**Value Configuration Class**

**Type** EcucFunctionNameDef

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-build time** –

**Description** The cycle time of the periodic main function of EthSwt. Defined in seconds .

**Link time** –

**Post-build time** –

**Description** Enables/Disables the Switch management APIs to support a Switch-port specific

**Link time** –

**Post-build time** –

**Description** Enables / Disables the callback API <User>\_PersistentConfigurationResult.

**Link time** –

**Post-build time** –

<span id="page-202-1"></span>5

203 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-202-0"></span>communication attribute access.

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Type** EcucFloatParamDef

**SWS Item [ECUC\_EthSwt\_00108] Parameter Name** EthSwtManagementSupportApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00062]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00063]**

**Parameter Name** EthSwtPersistentConfigurationResultCallback

**Parameter Name** EthSwtPersistentConfigurationResult

**Parent Container** [EthSwtGeneral](#page-192-2)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**SWS Item [ECUC\_EthSwt\_00071] Parameter Name** EthSwtMainFunctionPeriod

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Defines the function name for <EthSwtPersistentConfigurationResultCallback>.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Defines header files for callback functions which shall be included in case of CDDs.

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-203-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

204 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Type** EcucStringParamDef

**Multiplicity** 0..\*

**Default value** – **Length** 1-32 **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00086]**

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtReadPortMirrorConfigurationApi

**Description** Enables / Disables EthSwt\_ReadPortMirrorConfiguration API

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00064] Parameter Name** EthSwtPublicCddHeaderFile

**Value Configuration Class**

**Type** EcucFunctionNameDef

**SWS Item [ECUC\_EthSwt\_00069] Parameter Name** EthSwtReadTrcvRegisterApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00049] Parameter Name** EthSwtResetConfigurationApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00104] Parameter Name** EthSwtSetForwardingModeApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00060] Parameter Name** EthSwtSetMacLearningModeApi

**Type** EcucBooleanParamDef

**Description** Enables / Disables EthSwt\_ReadTrcvRegister API.

**Description** Enables / Disables EthSwt\_ResetConfiguration API.

**Description** Enables /disables EthSwt\_SetForwardingMode API.

**Description** Enables / Disables EthSwt\_SetMacLearningMode API.

<span id="page-204-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

<span id="page-204-1"></span>**Post-build time** –

**Link time** –

<span id="page-204-3"></span>**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-204-2"></span>5

205 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Parent Container** [EthSwtGeneral](#page-192-2)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

<span id="page-205-2"></span>4

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-205-0"></span>**Post-build time** –

**Link time** –

<span id="page-205-1"></span>**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-205-3"></span>5

206 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Description** Enables / Disables EthSwt\_SetPortLoopbackModeApi API

**Description** Enables / Disables EthSwt\_SetPortMirrorState API

**Description** Enables / Disables EthSwt\_SetPortTestMode API

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00090]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00088] Parameter Name** EthSwtSetPortMirrorStateApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00089] Parameter Name** EthSwtSetPortTestModeApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00091] Parameter Name** EthSwtSetPortTxModeApi

**Parameter Name** EthSwtSetPortLoopbackModeApi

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

<span id="page-206-0"></span>**Post-build time** –

**Link time** –

<span id="page-206-2"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-206-1"></span>5

207 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Description** Enables / Disables EthSwt\_StartSwitchPortAutoNegotiation API

**Description** Enables / Disables EthSwt\_SetPortTxModeApi API

**Description** Enables / Disables EthSwt\_SetSwitchPortMode API

**Description** Enables / Disables EthSwt\_SetSwitchReg API.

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

**Parent Container** [EthSwtGeneral](#page-192-2)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Value Configuration Class**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00117] Parameter Name** EthSwtSetSwitchPortModeApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00067] Parameter Name** EthSwtSetSwitchRegApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00119]**

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtStartSwitchPortAutoNegotiationApi

<span id="page-207-1"></span>4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

<span id="page-207-0"></span>**Post-build time** –

**Link time** –

<span id="page-207-2"></span>**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-207-3"></span>5

208 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_EthSwt\_00050] Parameter Name** EthSwtStoreConfigurationApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00105] Parameter Name** EthSwtVerifyConfigApi **Parent Container** [EthSwtGeneral](#page-192-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00031] Parameter Name** EthSwtVersionInfoApi **Parent Container** [EthSwtGeneral](#page-192-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00085]**

**Type** EcucBooleanParamDef

**Parameter Name** EthSwtWritePortMirrorConfigurationApi

**Description** Enables / Disables EthSwt\_WritePortMirrorConfiguration API

**Description** Enables / Disables version info API.

**Description** Enables /disables EthSwt\_VerifyConfig API.

**Description** Enables / Disables EthSwt\_StoreConfiguration API.

4

**Link time** –

<span id="page-208-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Maps the Ethernet switch driver to zero or multiple ECUC partitions to make the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

209 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

independent instance in each of the partitions.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-208-1"></span>modules API available in this partition. The Ethernet switch driver will operate as an

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [EthSwtGeneral](#page-192-2)

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_EthSwt\_00070] Parameter Name** EthSwtWriteTrcvRegisterApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthSwt\_00129] Parameter Name** EthSwtEcucPartitionRef **Parent Container** [EthSwtGeneral](#page-192-2)

**Type** Reference to EcucPartition

**Description** Enables / Disables EthSwt\_WriteTrcvRegister API.

**Value Configuration Class**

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

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

> EthSwtMainFunctionPeriod: EcucFloatParamDef

**Figure 10.14: EthSwtGeneral (1/2)**

210 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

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

+destination

+parameter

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

**Figure 10.15: EthSwtGeneral (2/2)**

211 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 1 upperMultiplicity = 1

defaultValue = false

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false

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

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

**[SWS\_EthSwt\_CONSTR\_00413]** dThe module will operate as an independent instance in each of the partitions (see [EthSwtEcucPartitionRef](#page-208-1)), means the called

**[SWS\_EthSwt\_CONSTR\_00411]** dThe ECUC partitions referenced by [EthSwtCon](#page-130-1)[figEcucPartitionRef](#page-130-1) shall be a subset of the ECUC partitions referenced by [Eth-](#page-208-1)

**[SWS\_EthSwt\_CONSTR\_00412]** d[EthSwtConfig](#page-129-3), EthCtrlConfig and EthTrcvConfig of one communication channel shall all reference the same ECUC parti-

**[SWS\_EthSwt\_CONSTR\_00438]** dIf [EthSwtEcucPartitionRef](#page-208-1) references one or more ECUC partitions, [EthSwtConfigEcucPartitionRef](#page-130-1) shall have a multiplicity

212 of 212 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver

<span id="page-211-0"></span>**10.2 Constraints**

[SwtEcucPartitionRef](#page-208-1).c*()*

tion.c*()*

API will only target the partition it is called in.c*()*

of one and reference one of these ECUC partitions as well.c*()*