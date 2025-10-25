**Document Title** Specification of Ethernet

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

**Document Identification No** 417

Interface

**Document Change History**

• IEEE1722 streams support

• Editorial changes

• New chapters for: **–** Firewall support **–** Communication

• Editorial changes

• New chapters for:

• Editorial changes

**–** CAN-XL **–** MACSec

5

1 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

• Independent VLAN learning support

• Migration from word document to LaTex

• Changed [\[SWS\\_EthIf\\_00498\]](#page-175-0) and [\[SWS\\_EthIf\\_00504\]](#page-36-0) to Valid

**–** CellularV2x (V2X for China)

• Updates on 10BASE-T1S

items valid (no "Draft" tag)

reporting

Concept

(DRAFT)

corrected

corrected

draft

5

2 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

published

added in EthIf

• Introduction of

• Clarification on

• Removed section

MandNMhandling

• EthenetWakeOnDataLine Specification

• Clarification on Return codes and error

• Updates on ReworkofPNCrelatedCom-

"Synchronous/Asynchronous" APIs

• Removed [SWS\_EthIf\_00248]

EthIfSwitchTimeStampIndicationConfig

• Update uptraces of Security Event tables

• Introduction of Security Event reporting

EthernetWakeupOnDataline (DRAFT)

• Introduction of 10BASE-T1S (DRAFT)

• API Table for EthIf\_MainFunctionRx\_ <PriorityProcessing ShortName>

• EthSwt\_PortModeType introduced to explicitly distinguish between Port Mode

• Missing and duplicate service IDs

• Missing API of EthSwt and EthTrcv are

• "BSWDistribution" CONC\_643 added as

• Changed Document Status from Final to

• Some empty pages removed

and Transceiver Mode

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

• Explicite link control in Ethernet

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Improved transceiver tests (Signal

• Diagnostics access APIs added

• gPTP Timestamp rework

• Wireless Ethernet support

• EthIf\_TransceiverInit and EthIf\_ControllerInit removed

Default Error Tracer

Asynchronous API

• Change from Synchronous to

• gPTP Timestamp Support

• Ethernet Switch Support

• Ethernet Wakeup Support

• Extended UL\_RxIndication

• Support of API deviation for asynchronous implementation

and EthIf\_SetPhysAddr

• Removed chapter(s) on change

• Editiorial changes

documentation

5

3 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

• Introduction of Eth\_GeneralTypes.h

• Changes in API of EthIf\_ProvideTxBuffer

• Editiorial changes

• Enhanced sequence charts (Ethernet

• Ethernet Switch enhancements (Port

• Development Error Tracer renamed to

transceiver

quality)

Groups)

switch handling)

4

AUTOSAR Release Management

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

2014-03-31 4.1.3

2013-10-31 4.1.2

• Remove "Comercial Off The Shelf" use

4

case

• VLAN support

parameters

split)

Administration • Initial Release

4 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

• 1000MBit Ethernet support

• Description of payload data in EthIf\_Cbk\_RxIndication adapted

• Further post-build configurable

• EthIf\_MainFunctionTx functional requirements improved (functionality

• Additional development error in EthIf\_GetVersionInfo API

• 'Instance ID' removed from Version Info (concerns EthIf\_GetVersionInfo API)

Administration

Administration

Adiministration

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-12-0) 13

[2 Acronyms and Abbreviations](#page-14-0) 15

[3 Related documentation](#page-15-0) 16

[4 Constraints and assumptions](#page-17-0) 18

[5 Dependencies to other modules](#page-18-0) 19

[6 Requirements Tracing](#page-19-0) 20

[7 Functional specification](#page-22-0) 23

[7.1 Ethernet BSW stack](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.1.1 Indexing scheme for Ethernet controller](#page-22-2) . . . . . . . . . . . . 23 [7.1.2 Indexing scheme for Ethernet switches](#page-23-0) . . . . . . . . . . . . 24 [7.1.3 Initialization](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.1.4 Ethernet Interface main function](#page-24-0) . . . . . . . . . . . . . . . . 25 [7.1.5 Requirements](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.1.6 Configuration description](#page-25-0) . . . . . . . . . . . . . . . . . . . . 26 [7.1.7 VLAN support](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.1.8 Wake up support](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.1.9 Ethernet Switch Management support](#page-26-2) . . . . . . . . . . . . . 27 [7.1.10 Handling of maintained Ethernet hardware](#page-27-0) . . . . . . . . . . 28 [7.1.10.1 EthIfSwitchPortGroup](#page-27-1) . . . . . . . . . . . . . . . . . 28

[7.1.10.2 Switching of EthIfController and the corresponding](#page-29-0)

6 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

[7.1.10.3 Additional Ethernet switch port handling](#page-35-0) . . . . . . . 36 [7.1.11 Communication control](#page-36-1) . . . . . . . . . . . . . . . . . . . . . 37 [7.1.12 Communication](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.1.12.1 Reception](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.1.12.2 Transmission](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . 42 [7.1.12.3 Transmission confirmation](#page-48-0) . . . . . . . . . . . . . . . 49 [7.1.12.4 State handling of PDUs](#page-49-0) . . . . . . . . . . . . . . . . 50 [7.1.12.5 Meta data handling](#page-50-0) . . . . . . . . . . . . . . . . . . . 51 [7.1.12.6 Ingress queue handling](#page-51-0) . . . . . . . . . . . . . . . . 52 [7.1.13 Global Time support](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . 54 [7.1.14 Wireless Ethernet Support](#page-53-1) . . . . . . . . . . . . . . . . . . . 54 [7.1.15 Cellular V2X Support](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . 55 [7.1.16 MACsec support](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.1.17 Firewall support](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . 60

[Ethernet hardware](#page-29-0) . . . . . . . . . . . . . . . . . . . 30

[3.1 Input documents & related standards and norms](#page-15-1) . . . . . . . . . . . . 16 [3.2 Related specification](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[4.1 Limitations](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.2 Applicability to car domains](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . 18

**Contents**

[7.2 Security Events](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [7.3 Error Classification](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [7.3.1 Development Errors](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . 62 [7.3.2 Runtime Errors](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [7.3.3 Production Errors](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . 63 [7.3.4 Extended Production Errors](#page-62-2) . . . . . . . . . . . . . . . . . . . 63

[8 API specification](#page-63-0) 64

7 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

[8.1 API Parameter Checking](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [8.2 Imported types](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [8.3 Type definitions](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [8.3.1 EthIf\\_ConfigType](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . . 67 [8.3.2 EthIf\\_SwitchPortGroupIdxType](#page-66-2) . . . . . . . . . . . . . . . . . 67 [8.3.3 EthIf\\_MeasurementIdxType](#page-66-3) . . . . . . . . . . . . . . . . . . . 67 [8.3.4 EthIf\\_SignalQualityResultType](#page-67-0) . . . . . . . . . . . . . . . . . 68 [8.4 Function definitions](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [8.4.1 Driver](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [8.4.1.1 EthIf\\_SetControllerMode](#page-68-1) . . . . . . . . . . . . . . . . 69 [8.4.1.2 EthIf\\_GetControllerMode](#page-68-2) . . . . . . . . . . . . . . . 69 [8.4.1.3 EthIf\\_GetPhysAddr](#page-69-0) . . . . . . . . . . . . . . . . . . . 70 [8.4.1.4 EthIf\\_SetPhysAddr](#page-70-0) . . . . . . . . . . . . . . . . . . . 71 [8.4.1.5 EthIf\\_UpdatePhysAddrFilter](#page-70-1) . . . . . . . . . . . . . . 71 [8.4.1.6 EthIf\\_GetPortMacAddr](#page-71-0) . . . . . . . . . . . . . . . . . 72 [8.4.1.7 EthIf\\_GetPortMacAddrVlan](#page-72-0) . . . . . . . . . . . . . . 73 [8.4.1.8 EthIf\\_GetArlTable](#page-73-0) . . . . . . . . . . . . . . . . . . . . 74 [8.4.1.9 EthIf\\_SetPhcTime](#page-74-0) . . . . . . . . . . . . . . . . . . . 75 [8.4.1.10 EthIf\\_SetPhcCorrection](#page-75-0) . . . . . . . . . . . . . . . . 76 [8.4.1.11 EthIf\\_GetPhcTime](#page-77-0) . . . . . . . . . . . . . . . . . . . 78 [8.4.1.12 EthIf\\_SetPpsSignalMode](#page-78-0) . . . . . . . . . . . . . . . 79 [8.4.1.13 EthIf\\_Transmit](#page-79-0) . . . . . . . . . . . . . . . . . . . . . 80 [8.4.1.14 EthIf\\_GetSwitchPortMode](#page-80-0) . . . . . . . . . . . . . . . 81 [8.4.1.15 EthIf\\_EthGetSpiStatus](#page-81-0) . . . . . . . . . . . . . . . . . 82 [8.4.2 Firewall](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [8.4.2.1 EthIf\\_GetStreamStatistics](#page-82-1) . . . . . . . . . . . . . . . 83 [8.4.2.2 EthIf\\_SetStreamState](#page-82-2) . . . . . . . . . . . . . . . . . 83 [8.4.3 General](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [8.4.3.1 EthIf\\_Init](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . . . . 84 [8.4.3.2 EthIf\\_GetCtrlIdxList](#page-84-0) . . . . . . . . . . . . . . . . . . . 85 [8.4.3.3 EthIf\\_GetVlanId](#page-84-1) . . . . . . . . . . . . . . . . . . . . . 85 [8.4.3.4 EthIf\\_GetAndResetMeasurementData](#page-85-0) . . . . . . . . 86 [8.4.3.5 EthIf\\_VerifyConfig](#page-86-0) . . . . . . . . . . . . . . . . . . . 87 [8.4.3.6 EthIf\\_SetForwardingMode](#page-87-0) . . . . . . . . . . . . . . . 88 [8.4.3.7 EthIf\\_ClearTrcvSignalQuality](#page-88-0) . . . . . . . . . . . . . 89 [8.4.3.8 EthIf\\_ClearSwitchPortSignalQuality](#page-88-1) . . . . . . . . . . 89 [8.4.3.9 EthIf\\_ReleaseRxBuffer](#page-89-0) . . . . . . . . . . . . . . . . . 90 [8.4.3.10 EthIf\\_GetVersionInfo](#page-90-0) . . . . . . . . . . . . . . . . . . 91

[8.4.4 MacSec](#page-90-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [8.4.4.1 EthIf\\_SwitchMacSecUpdateSecY](#page-90-2) . . . . . . . . . . . 91 [8.4.4.2 EthIf\\_MacSecUpdateSecY](#page-91-0) . . . . . . . . . . . . . . 92 [8.4.4.3 EthIf\\_SwitchMacSecUpdateSecYNotification](#page-92-0) . . . . 93 [8.4.4.4 EthIf\\_MacSecUpdateSecYNotification](#page-92-1) . . . . . . . . 93 [8.4.4.5 EthIf\\_SwitchMacSecInitRxSc](#page-93-0) . . . . . . . . . . . . . 94 [8.4.4.6 EthIf\\_MacSecInitRxSc](#page-94-0) . . . . . . . . . . . . . . . . . 95 [8.4.4.7 EthIf\\_SwitchMacSecResetRxSc](#page-95-0) . . . . . . . . . . . 96 [8.4.4.8 EthIf\\_MacSecResetRxSc](#page-95-1) . . . . . . . . . . . . . . . 96 [8.4.4.9 EthIf\\_SwitchMacSecAddTxSa](#page-96-0) . . . . . . . . . . . . . 97 [8.4.4.10 EthIf\\_MacSecAddTxSa](#page-97-0) . . . . . . . . . . . . . . . . 98 [8.4.4.11 EthIf\\_SwitchMacSecAddTxSaNotification](#page-98-0) . . . . . . 99 [8.4.4.12 EthIf\\_MacSecAddTxSaNotification](#page-99-0) . . . . . . . . . . 100 [8.4.4.13 EthIf\\_SwitchMacSecUpdateTxSa](#page-99-1) . . . . . . . . . . . 100 [8.4.4.14 EthIf\\_MacSecUpdateTxSa](#page-100-0) . . . . . . . . . . . . . . . 101 [8.4.4.15 EthIf\\_SwitchMacSecDeleteTxSa](#page-101-0) . . . . . . . . . . . 102 [8.4.4.16 EthIf\\_MacSecDeleteTxSa](#page-102-0) . . . . . . . . . . . . . . . 103 [8.4.4.17 EthIf\\_SwitchMacSecAddRxSa](#page-102-1) . . . . . . . . . . . . 103 [8.4.4.18 EthIf\\_MacSecAddRxSa](#page-103-0) . . . . . . . . . . . . . . . . 104 [8.4.4.19 EthIf\\_SwitchMacSecAddRxSaNotification](#page-104-0) . . . . . . 105 [8.4.4.20 EthIf\\_MacSecAddRxSaNotification](#page-105-0) . . . . . . . . . . 106 [8.4.4.21 EthIf\\_SwitchMacSecUpdateRxSa](#page-106-0) . . . . . . . . . . . 107 [8.4.4.22 EthIf\\_MacSecUpdateRxSa](#page-107-0) . . . . . . . . . . . . . . 108 [8.4.4.23 EthIf\\_SwitchMacSecDeleteRxSa](#page-108-0) . . . . . . . . . . . 109 [8.4.4.24 EthIf\\_MacSecDeleteRxSa](#page-108-1) . . . . . . . . . . . . . . . 109 [8.4.4.25 EthIf\\_SwitchMacSecGetTxSaNextPn](#page-109-0) . . . . . . . . . 110 [8.4.4.26 EthIf\\_MacSecGetTxSaNextPn](#page-110-0) . . . . . . . . . . . . 111 [8.4.4.27 EthIf\\_SwitchMacSecGetMacSecStatistics](#page-110-1) . . . . . . 111 [8.4.4.28 EthIf\\_MacSecGetMacSecStatistics](#page-111-0) . . . . . . . . . . 112 [8.4.4.29 EthIf\\_SwitchMacSecOperational](#page-112-0) . . . . . . . . . . . 113 [8.4.4.30 EthIf\\_MacSecOperational](#page-112-1) . . . . . . . . . . . . . . . 113 [8.4.4.31 EthIf\\_SwitchMacSecSetControlledPortEnabled](#page-113-0) . . . 114 [8.4.4.32 EthIf\\_MacSecSetControlledPortEnabled](#page-114-0) . . . . . . . 115 [8.4.5 Switch driver](#page-114-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [8.4.5.1 EthIf\\_GetSwitchPortWakeupReason](#page-114-2) . . . . . . . . . 115 [8.4.5.2 EthIf\\_StoreConfiguration](#page-115-0) . . . . . . . . . . . . . . . . 116 [8.4.5.3 EthIf\\_ResetConfiguration](#page-116-0) . . . . . . . . . . . . . . . 117 [8.4.5.4 EthIf\\_SwitchPortGroupRequestMode](#page-117-0) . . . . . . . . . 118 [8.4.5.5 EthIf\\_StartAllPorts](#page-118-0) . . . . . . . . . . . . . . . . . . . 119 [8.4.5.6 EthIf\\_SetSwitchMgmtInfo](#page-119-0) . . . . . . . . . . . . . . . 120 [8.4.5.7 EthIf\\_GetRxMgmtObject](#page-119-1) . . . . . . . . . . . . . . . . 120 [8.4.5.8 EthIf\\_GetTxMgmtObject](#page-120-0) . . . . . . . . . . . . . . . . 121 [8.4.5.9 EthIf\\_GetSwitchPortSignalQuality](#page-120-1) . . . . . . . . . . . 121 [8.4.5.10 EthIf\\_SwitchPortGetLinkState](#page-121-0) . . . . . . . . . . . . . 122 [8.4.5.11 EthIf\\_SwitchPortGetBaudRate](#page-122-0) . . . . . . . . . . . . 123 [8.4.5.12 EthIf\\_SwitchPortGetDuplexMode](#page-123-0) . . . . . . . . . . . 124

8 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

[8.4.5.13 EthIf\\_SwitchPortGetCounterValues](#page-123-1) . . . . . . . . . . 124 [8.4.5.14 EthIf\\_SwitchPortGetRxStats](#page-124-0) . . . . . . . . . . . . . . 125 [8.4.5.15 EthIf\\_SwitchPortGetTxStats](#page-125-0) . . . . . . . . . . . . . . 126 [8.4.5.16 EthIf\\_SwitchPortGetTxErrorCounterValues](#page-125-1) . . . . . 126 [8.4.5.17 EthIf\\_SwitchPortGetMacLearningMode](#page-126-0) . . . . . . . 127 [8.4.5.18 EthIf\\_GetSwitchPortIdentifier](#page-127-0) . . . . . . . . . . . . . 128 [8.4.5.19 EthIf\\_GetSwitchIdentifier](#page-127-1) . . . . . . . . . . . . . . . . 128 [8.4.5.20 EthIf\\_WritePortMirrorConfiguration](#page-128-0) . . . . . . . . . . 129 [8.4.5.21 EthIf\\_ReadPortMirrorConfiguration](#page-129-0) . . . . . . . . . . 130 [8.4.5.22 EthIf\\_DeletePortMirrorConfiguration](#page-130-0) . . . . . . . . . 131 [8.4.5.23 EthIf\\_GetPortMirrorState](#page-131-0) . . . . . . . . . . . . . . . . 132 [8.4.5.24 EthIf\\_SetPortMirrorState](#page-131-1) . . . . . . . . . . . . . . . . 132 [8.4.5.25 EthIf\\_SetPortTestMode](#page-132-0) . . . . . . . . . . . . . . . . 133 [8.4.5.26 EthIf\\_SetPortLoopbackMode](#page-133-0) . . . . . . . . . . . . . 134 [8.4.5.27 EthIf\\_SetPortTxMode](#page-134-0) . . . . . . . . . . . . . . . . . 135 [8.4.5.28 EthIf\\_GetPortCableDiagnosticsResult](#page-134-1) . . . . . . . . 135 [8.4.5.29 EthIf\\_RunPortCableDiagnostic](#page-135-0) . . . . . . . . . . . . 136 [8.4.5.30 EthIf\\_SwitchGetCfgDataRaw](#page-136-0) . . . . . . . . . . . . . 137 [8.4.5.31 EthIf\\_SwitchGetCfgDataInfo](#page-137-0) . . . . . . . . . . . . . . 138 [8.4.5.32 EthIf\\_SwitchPortGetMaxQueueBufferFillLevel](#page-137-1) . . . . 138 [8.4.6 TimeSync](#page-138-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 139 [8.4.6.1 EthIf\\_SwitchEnableTimeStamping](#page-138-1) . . . . . . . . . . 139 [8.4.6.2 EthIf\\_GetCurrentTime](#page-139-0) . . . . . . . . . . . . . . . . . 140 [8.4.6.3 EthIf\\_GetCurrentTimeTuple](#page-140-0) . . . . . . . . . . . . . . 141 [8.4.6.4 EthIf\\_EnableEgressTimeStamp](#page-142-0) . . . . . . . . . . . . 143 [8.4.6.5 EthIf\\_GetEgressTimeStamp](#page-143-0) . . . . . . . . . . . . . . 144 [8.4.6.6 EthIf\\_GetIngressTimeStamp](#page-143-1) . . . . . . . . . . . . . 144 [8.4.7 Transceiver Driver](#page-144-0) . . . . . . . . . . . . . . . . . . . . . . . . 145 [8.4.7.1 EthIf\\_CheckWakeup](#page-144-1) . . . . . . . . . . . . . . . . . . 145 [8.4.7.2 EthIf\\_GetPhyWakeupReason](#page-145-0) . . . . . . . . . . . . . 146 [8.4.7.3 EthIf\\_GetTrcvSignalQuality](#page-146-0) . . . . . . . . . . . . . . 147 [8.4.7.4 EthIf\\_SetPhyTestMode](#page-147-0) . . . . . . . . . . . . . . . . . 148 [8.4.7.5 EthIf\\_SetPhyLoopbackMode](#page-147-1) . . . . . . . . . . . . . 148 [8.4.7.6 EthIf\\_SetPhyTxMode](#page-148-0) . . . . . . . . . . . . . . . . . . 149 [8.4.7.7 EthIf\\_GetCableDiagnosticsResult](#page-149-0) . . . . . . . . . . . 150 [8.4.7.8 EthIf\\_GetPhyIdentifier](#page-150-0) . . . . . . . . . . . . . . . . . 151 [8.4.7.9 EthIf\\_GetTransceiverMode](#page-150-1) . . . . . . . . . . . . . . . 151 [8.4.7.10 EthIf\\_TransceiverGetLinkState](#page-151-0) . . . . . . . . . . . . 152 [8.4.7.11 EthIf\\_TransceiverGetBaudRate](#page-152-0) . . . . . . . . . . . . 153 [8.4.7.12 EthIf\\_TransceiverGetDuplexMode](#page-152-1) . . . . . . . . . . . 153 [8.4.7.13 EthIf\\_RunCableDiagnostic](#page-153-0) . . . . . . . . . . . . . . . 154 [8.4.7.14 EthIf\\_TransceiverGetMacMethod](#page-154-0) . . . . . . . . . . . 155 [8.4.8 Wireless\(CC2x\)](#page-155-0) . . . . . . . . . . . . . . . . . . . . . . . . . 156 [8.4.8.1 EthIf\\_GetBufWRxParams](#page-155-1) . . . . . . . . . . . . . . . 156 [8.4.8.2 EthIf\\_GetBufWTxParams](#page-156-0) . . . . . . . . . . . . . . . 157 [8.4.8.3 EthIf\\_SetBufWTxParams](#page-157-0) . . . . . . . . . . . . . . . 158

9 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

[8.4.8.4 EthIf\\_SetRadioParams](#page-158-0) . . . . . . . . . . . . . . . . . 159 [8.4.8.5 EthIf\\_SetChanRxParams](#page-159-0) . . . . . . . . . . . . . . . 160 [8.4.8.6 EthIf\\_SetChanTxParams](#page-160-0) . . . . . . . . . . . . . . . . 161 [8.4.8.7 EthIf\\_GetChanRxParams](#page-161-0) . . . . . . . . . . . . . . . 162 [8.4.8.8 EthIf\\_GetBufCV2xPC5RxParams](#page-162-0) . . . . . . . . . . . 163 [8.4.8.9 EthIf\\_GetBufCV2xPC5TxParams](#page-163-0) . . . . . . . . . . . 164 [8.4.8.10 EthIf\\_SetBufCV2xPC5TxParams](#page-164-0) . . . . . . . . . . . 165 [8.4.8.11 EthIf\\_GetChanCV2xPC5TxParams](#page-165-0) . . . . . . . . . . 166

[8.5 Callback notifications](#page-165-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 166 [8.5.1 EthIf\\_RxIndication](#page-166-0) . . . . . . . . . . . . . . . . . . . . . . . . 167 [8.5.2 EthIf\\_TxConfirmation](#page-167-0) . . . . . . . . . . . . . . . . . . . . . . 168 [8.5.3 EthIf\\_CtrlModeIndication](#page-167-1) . . . . . . . . . . . . . . . . . . . . 168 [8.5.4 EthIf\\_TrcvModeIndication](#page-168-0) . . . . . . . . . . . . . . . . . . . . 169 [8.5.5 EthIf\\_SwitchPortModeIndication](#page-169-0) . . . . . . . . . . . . . . . . 170 [8.5.6 EthIf\\_SleepIndication](#page-169-1) . . . . . . . . . . . . . . . . . . . . . . 170 [8.5.7 EthIf\\_StreamStateIndication](#page-170-0) . . . . . . . . . . . . . . . . . . 171 [8.5.8 EthIf\\_StreamStatisticsIndication](#page-171-0) . . . . . . . . . . . . . . . . 172 [8.5.9 EthIf\\_SwitchMacSecGetMacSecStatisticsNotification](#page-171-1) . . . . 172 [8.5.10 EthIf\\_MacSecGetMacSecStatisticsNotification](#page-172-0) . . . . . . . . 173 [8.6 Scheduled functions](#page-172-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 173 [8.6.1 EthIf\\_MainFunctionRx](#page-173-0) . . . . . . . . . . . . . . . . . . . . . . 174 [8.6.2 EthIf\\_MainFunctionRx\\_<PriorityProcessing ShortName>](#page-173-1) . . 174

[8.6.3 EthIf\\_MainFunctionRx\\_<IngressQueueProcessing Short-](#page-173-2)

[9 Sequence diagrams](#page-183-0) 184

[10 Configuration specification](#page-193-0) 194

10 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

[10.1 How to read this chapter](#page-193-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 194 [10.2 Containers and configuration parameters](#page-193-2) . . . . . . . . . . . . . . . . . 194 [10.2.1 EthIf](#page-201-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 202

[9.1 Initialization](#page-183-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 184 [9.2 Communication Initialization](#page-184-0) . . . . . . . . . . . . . . . . . . . . . . . . 185 [9.3 Switch Initialization](#page-185-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 186 [9.4 Data Transmission](#page-185-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 186 [9.5 Data Reception](#page-186-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 187 [9.6 Link State Change](#page-187-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 188 [9.7 Link State Change without Port Groups](#page-188-0) . . . . . . . . . . . . . . . . . . 189 [9.8 Link State Change with Port Groups](#page-189-0) . . . . . . . . . . . . . . . . . . . 190 [9.9 Link State Change with Port Groups and Partial Network Cluster](#page-190-0) . . . 191 [9.10 Switch Management support](#page-191-0) . . . . . . . . . . . . . . . . . . . . . . . . 192

[8.6.4 EthIf\\_MainFunctionTx](#page-174-0) . . . . . . . . . . . . . . . . . . . . . . 175 [8.6.5 EthIf\\_MainFunctionState](#page-175-1) . . . . . . . . . . . . . . . . . . . . 176 [8.7 Expected interfaces](#page-177-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 178 [8.7.1 Mandatory interfaces](#page-177-1) . . . . . . . . . . . . . . . . . . . . . . 178 [8.7.2 Optional interfaces](#page-177-2) . . . . . . . . . . . . . . . . . . . . . . . . 178 [8.7.3 Configurable interfaces](#page-181-0) . . . . . . . . . . . . . . . . . . . . . 182

[Name>](#page-173-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 174

[10.2.2 EthIfGeneral](#page-201-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 202 [10.2.3 EthIfConfigSet](#page-216-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 217 [10.2.4 EthIfController](#page-217-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 218 [10.2.5 EthIfFrameConfig](#page-222-0) . . . . . . . . . . . . . . . . . . . . . . . . 223 [10.2.5.1 EthIfFrameRxPool](#page-224-0) . . . . . . . . . . . . . . . . . . . 225 [10.2.5.2 EthIfFrameRxPdu](#page-225-0) . . . . . . . . . . . . . . . . . . . . 226 [10.2.5.3 EthIfFrameTxPool](#page-227-0) . . . . . . . . . . . . . . . . . . . 228 [10.2.5.4 EthIfFrameTxPdu](#page-229-0) . . . . . . . . . . . . . . . . . . . . 230 [10.2.6 EthIfPhysController](#page-230-0) . . . . . . . . . . . . . . . . . . . . . . . 231 [10.2.7 EthIfPhysCtrlRxMainFunctionIngressQueueProcessing](#page-234-0) . . . 235 [10.2.8 EthIfClkUnit](#page-237-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 238 [10.2.9 EthIfRxIndicationConfig](#page-238-0) . . . . . . . . . . . . . . . . . . . . . 239 [10.2.10 EthIfSwitch](#page-239-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 240 [10.2.11 EthIfSwitchPortGroup](#page-240-0) . . . . . . . . . . . . . . . . . . . . . . 241 [10.2.12 EthIfTransceiver](#page-242-0) . . . . . . . . . . . . . . . . . . . . . . . . . 243 [10.2.13 EthIfTrcvLinkStateChgConfig](#page-245-0) . . . . . . . . . . . . . . . . . . 246 [10.2.14 EthIfTxConfirmationConfig](#page-246-0) . . . . . . . . . . . . . . . . . . . 247 [10.2.15 EthIfSecurityEventRefs](#page-247-0) . . . . . . . . . . . . . . . . . . . . . 248 [10.3 Published Information](#page-250-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 251

[A Not applicable requirements](#page-251-0) 252

[B Change History](#page-252-0) 253

[R24-11](#page-252-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 253 [B.1.1 Added Constraints in R24-11](#page-252-2) . . . . . . . . . . . . . . . . . . 253 [B.1.2 Changed Constraints in R24-11](#page-252-3) . . . . . . . . . . . . . . . . 253 [B.1.3 Deleted Constraints in R24-11](#page-253-0) . . . . . . . . . . . . . . . . . 254 [B.1.4 Added Specification Items in R24-11](#page-253-1) . . . . . . . . . . . . . . 254 [B.1.5 Changed Specification Items in R24-11](#page-255-0) . . . . . . . . . . . . 256 [B.1.6 Deleted Specification Items in R24-11](#page-256-0) . . . . . . . . . . . . . 257

[R23-11](#page-261-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 262 [B.2.1 Added Specification Items in R23-11](#page-261-1) . . . . . . . . . . . . . . 262 [B.2.2 Changed Specification Items in R23-11](#page-263-0) . . . . . . . . . . . . 264 [B.2.3 Deleted Specification Items in R23-11](#page-264-0) . . . . . . . . . . . . . 265 [B.2.4 Added Constraints in R23-11](#page-264-1) . . . . . . . . . . . . . . . . . . 265 [B.2.5 Changed Constraints in R23-11](#page-265-0) . . . . . . . . . . . . . . . . 266 [B.2.6 Deleted Constraints in R23-11](#page-265-1) . . . . . . . . . . . . . . . . . 266

[R22-11](#page-265-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 266 [B.3.1 Added Specification Items in R22-11](#page-265-3) . . . . . . . . . . . . . . 266 [B.3.2 Changed Specification Items in R22-11](#page-268-0) . . . . . . . . . . . . 269 [B.3.3 Deleted Specification Items in R22-11](#page-271-0) . . . . . . . . . . . . . 272 [B.3.4 Added Constraints in R22-11](#page-271-1) . . . . . . . . . . . . . . . . . . 272 [B.3.5 Changed Constraints in R22-11](#page-271-2) . . . . . . . . . . . . . . . . 272 [B.3.6 Deleted Constraints in R22-11](#page-271-3) . . . . . . . . . . . . . . . . . 272

[B.1 Change History of this document according to AUTOSAR Release](#page-252-1)

[B.2 Change History of this document according to AUTOSAR Release](#page-261-0)

[B.3 Change History of this document according to AUTOSAR Release](#page-265-2)

11 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Currently, chapter [5](#page-18-0) Dependencies to other modules does not describe the versions of

12 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

dependent modules. Thus, a version check will extend the chapter.

**Known Limitations**

<span id="page-12-0"></span>**1 Introduction and functional overview**

Basic Software module Ethernet Interface.

hardware-specific driver modules.

Communication Controller(s).c

This indicates the main task of the Ethernet Interface:

straction.

manner.

This specification specifies the functionality, API and the configuration of the AUTOSAR

In the AUTOSAR Layered Software Architecture [\[1\]](#page-15-2), the Ethernet Interface belongs to the ECU Abstraction Layer, or more precisely, to the Communication Hardware Ab-

Provide to upper layers a hardware independent interface to the Ethernet Communication System comprising multiple different wired or wireless Ethernet controllers and transceivers. This interface shall be uniform for all Ethernet controllers and transceivers, as well as Cellular V2X controllers. Thus, the upper layers (TCP/IP [\[2\]](#page-15-3), EthSM [\[3\]](#page-15-4), CDD, V2x modules) may access the underlying bus system in a uniform

The Ethernet Interface does not directly access the Ethernet hardware (Ethernet Communication Controller and Ethernet Transceiver) but by means of one or more

**[SWS\_EthIf\_00111]** dIn order to access the Ethernet controller(s), the Ethernet Interface shall use one or multiple Ethernet Driver modules, which abstract the specific

**[SWS\_EthIf\_00123]** dIn order to access the Ethernet transceiver(s), the Ethernet Interface shall use one or multiple Ethernet Transceiver Driver modules, which abstract

**[SWS\_EthIf\_00228]** dIn order to access the Ethernet switch(es), the Ethernet Interface shall use one or multiple Ethernet Switch Driver modules, which abstract the specific

**[SWS\_EthIf\_00112]** dTherefore, the Ethernet Interface executable code (however, not the configuration used during runtime) shall be completely independent of the Ethernet

13 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

the specific features and interfaces of the respective Ethernet transceiver(s).c

features and interfaces of the respective Ethernet controller(s).c

features and interfaces of the respective Ethernet switch(es).c

**Figure 1.1: Ethernet stack module overview**

Note: The Ethernet Interface is specified in a way that allows for object code delivery of the code module, following the "one-fits-all" principle, i.e. the entire configuration of the Ethernet Interface can be carried out without modifying any source code. Thus, the configuration of the Ethernet Interface can be carried out largely without detailed

14 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

knowledge of the underlying hardware.

<span id="page-14-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:** CBR Channel Busy Ratio CIT Channel Idle Time CV2x Cellular Vehicle to X driver

IP Internet Protocol

MCG Module Configuration Generator

RSSI Received Signal Strength Indicator TCP Transmission Control Protocol TCP/IP Stack Ethernet communication stack VLAN Virtual Local Area Network WEth Wireless Ethernet Driver

WEthTrcv Wireless Ethernet Transceiver Driver OA TC10 Open Alliance TC10 Specification [\[5\]](#page-15-6)

The glossary below includes acronyms and abbreviations relevant to the Ethernet In-

MII Media Independent Interface (standardized Interface provided by Ethernet

controllers to access Ethernet transceivers)

15 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

terface module that are not included in the [\[4,](#page-15-5) AUTOSAR glossary].

Eth Ethernet Controller Driver (AUTOSAR BSW module) EthIf Ethernet Interface (AUTOSAR BSW module) EthSM Ethernet State Manager (AUTOSAR BSW module) EthTrcv Ethernet Transceiver Driver (AUTOSAR BSW module)

<span id="page-15-0"></span>**3 Related documentation**

<span id="page-15-2"></span>[1] Layered Software Architecture

<span id="page-15-3"></span>[2] Specification of TCP/IP Stack AUTOSAR\_CP\_SWS\_TcpIp

AUTOSAR\_FO\_TR\_Glossary

<span id="page-15-11"></span>[10] Specification of Ethernet Driver

<span id="page-15-5"></span>[4] Glossary

<span id="page-15-4"></span>[3] Specification of Ethernet State Manager

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-15-8"></span>[7] Specification of Vehicle-2-X Geo Networking AUTOSAR\_CP\_SWS\_V2XGeoNetworking

<span id="page-15-9"></span>[8] Specification of Chinese Vehicle-2-X Network AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

AUTOSAR\_CP\_SWS\_EthernetDriver

<span id="page-15-12"></span>[11] Specification of Ethernet Transceiver Driver

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_CP\_RS\_Ethernet

<span id="page-15-15"></span>[14] Specification of Default Error Tracer

<span id="page-15-10"></span>[9] Specification of Chinese Vehicle-2-X Management AUTOSAR\_CP\_SWS\_ChineseV2XManagement

AUTOSAR\_CP\_SWS\_EthernetTransceiverDriver

<span id="page-15-13"></span>[12] General Requirements on Basic Software Modules

<span id="page-15-14"></span>[13] Requirements on Ethernet Support in AUTOSAR

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-15-17"></span>[16] Specification of Wireless Ethernet Driver

<span id="page-15-16"></span>[15] Specification of Time Synchronization over Ethernet AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

AUTOSAR\_CP\_SWS\_WirelessEthernetDriver

<span id="page-15-18"></span>[17] Specification of IEEE1722 Transport Protocol Module

16 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

AUTOSAR\_CP\_SWS\_EthernetStateManager

<span id="page-15-7"></span>[6] General Specification of Basic Software Modules

<span id="page-15-6"></span>[5] OPEN Sleep/Wake-up Specification for Automotive Ethernet <http://www.opensig.org/Automotive-Ethernet-Specifications/>

<span id="page-15-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-16-1"></span>[18] Specification of Linklayer Sdu Routing Module

AUTOSAR\_CP\_SWS\_EthernetSwitchDriver

<span id="page-16-4"></span>[21] Specification of Wireless Ethernet Transceiver Driver

<https://ieeexplore.ieee.org/document/8585421>

General], which is also valid for Ethernet Interface.

quired specification for Ethernet Interface.

AUTOSAR\_CP\_SWS\_WirelessEthernetTransceiverDriver

<span id="page-16-6"></span>[23] IEEE Standard for Local and metropolitan area networks-Media Access Control

AUTOSAR provides a General Specification on Basic Software modules [\[6,](#page-15-7) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

17 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-16-3"></span>[20] Specification of Ethernet Switch Driver

<span id="page-16-5"></span>[22] Specification of Cellular Vehicle-2-X Driver AUTOSAR\_CP\_SWS\_CellularV2XDriver

<https://www.ieee802.org/3/>

<span id="page-16-2"></span>[19] IEEE 802.3-2022

(MAC) Security

<span id="page-16-0"></span>**3.2 Related specification**

<span id="page-17-0"></span>**4 Constraints and assumptions**

one or more Ethernet Transceiver Driver.

or Transmission Control Protocol (TCP).

<span id="page-17-2"></span>**4.2 Applicability to car domains**

use cases, i.e. for low data rates.

The Ethernet Interface is conceptually able to access one or more Ethernet Driver and

It is not possible to transmit data which exceeds the available buffer size of the used Ethernet controller. Longer data has to be transmitted using the Internet Protocol (IP)

The Ethernet BSW stack is intended to be used wherever high data rates are required but no hard real-time is required. Of course, it can also be used for less-demanding

18 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-17-1"></span>**4.1 Limitations**

<span id="page-18-0"></span>**5 Dependencies to other modules**

• Ethernet Communication Stack (TCP/IP Stack [\[2\]](#page-15-3))

Modules that use Ethernet Interface module:

• Ethernet State Manager (EthSM) [\[3\]](#page-15-4)

• V2xGn [\[7\]](#page-15-8)

• CnV2xNet [\[8\]](#page-15-9)

• CnV2xM [\[9\]](#page-15-10)

Dependencies to other Modules:

This chapter lists the modules interacting with the Ethernet Interface module.

• The Ethernet Interface module doesn't take care of configuring Ethernet

• The Ethernet Interface module doesn't take care of configuring Ethernet Transceiver Driver [\[11\]](#page-15-12) but requires its preceding initialization and configuration.

19 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Driver [\[10\]](#page-15-11) but requires its preceding initialization and configuration.

[\[SWS\\_EthIf\\_91023\]](#page-171-2) [\[SWS\\_EthIf\\_91024\]](#page-170-1) [\[SWS\\_EthIf\\_91025\]](#page-82-3) [\[SWS\\_EthIf\\_91027\]](#page-82-4)

[\[SWS\\_EthIf\\_00581\]](#page-58-0) [\[SWS\\_EthIf\\_00582\]](#page-59-1)

[\[SWS\\_EthIf\\_00561\]](#page-55-0) [\[SWS\\_EthIf\\_00562\]](#page-55-1)

[\[SWS\\_EthIf\\_00569\]](#page-56-2) [\[SWS\\_EthIf\\_00570\]](#page-56-3)

[\[SWS\\_EthIf\\_00563\]](#page-55-2)

[\[SWS\\_EthIf\\_00571\]](#page-57-0)

[\[SWS\\_EthIf\\_00572\]](#page-57-1)

[\[SWS\\_EthIf\\_00577\]](#page-58-1)

[\[SWS\\_EthIf\\_00578\]](#page-58-2)

[\[SWS\\_EthIf\\_00999\]](#page-251-1)

<span id="page-19-0"></span>**6 Requirements Tracing**

<span id="page-19-20"></span>**[FO\_RS\_Fw\_00011]** Hardware-Accelerated Filtering Support

support

MACsec

(XPN)

solution

suites

<span id="page-19-21"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components

**Requirement Description Satisfied by**

MACsec Key Agreement Protocol

Configure which Ethernet ports use

Configuration of unprotected traffic (for Software-based MACsec)

Support of Extended Packet Number

Validation function in software

List of minimal supported cipher

shall provide information about their dependency from faults, signal qualities, driver demands

not fulfilled by this document.

<span id="page-19-1"></span>**[FO\_RS\_MACsec\_-**

<span id="page-19-17"></span>**[FO\_RS\_MACsec\_-**

<span id="page-19-2"></span>**[FO\_RS\_MACsec\_-**

<span id="page-19-3"></span>**[FO\_RS\_MACsec\_-**

<span id="page-19-4"></span>**[FO\_RS\_MACsec\_-**

<span id="page-19-5"></span>**[FO\_RS\_MACsec\_-**

<span id="page-19-6"></span>**[FO\_RS\_MACsec\_-**

<span id="page-19-7"></span>**[FO\_RS\_MACsec\_-**

<span id="page-19-8"></span>**[FO\_RS\_MACsec\_-**

<span id="page-19-9"></span>**[FO\_RS\_MACsec\_-**

<span id="page-19-10"></span>**[FO\_RS\_MACsec\_-**

<span id="page-19-11"></span>**[FO\_RS\_MACsec\_-**

<span id="page-19-12"></span>**[FO\_RS\_MACsec\_-**

<span id="page-19-13"></span>**[FO\_RS\_MACsec\_-**

<span id="page-19-18"></span>**[FO\_RS\_MACsec\_-**

<span id="page-19-14"></span>**[FO\_RS\_MACsec\_-**

<span id="page-19-15"></span>**[FO\_RS\_MACsec\_-**

<span id="page-19-16"></span>**[FO\_RS\_MACsec\_-**

**00001]**

**00002]**

**00004]**

**00007]**

**00009]**

**00010]**

**00011]**

**00012]**

**00017]**

**00018]**

**00019]**

**00020]**

**00021]**

**00022]**

**00023]**

**00032]**

**00033]**

**00034]**

The following tables reference the requirements specified in [\[12,](#page-15-13) SRS BSWGeneral] and [\[13,](#page-15-14) SRS Ethernet] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is

MACsec Protocol support [\[SWS\\_EthIf\\_00560\]](#page-54-2)

MACsec Security Events [\[SWS\\_EthIf\\_00564\]](#page-55-3)

Support of integrity and confidentiality [\[SWS\\_EthIf\\_00565\]](#page-55-4)

MACsec EtherType [\[SWS\\_EthIf\\_00567\]](#page-56-4)

Secure Channel Identifier (SCI) [\[SWS\\_EthIf\\_00573\]](#page-57-2)

Secure Data [\[SWS\\_EthIf\\_00574\]](#page-57-3)

Integrity Check Value (ICV) [\[SWS\\_EthIf\\_00575\]](#page-57-4)

Protect function in software solution [\[SWS\\_EthIf\\_00576\]](#page-57-5)

Support of MKA Packets [\[SWS\\_EthIf\\_00583\]](#page-59-2)

Validation function for ICVs [\[SWS\\_EthIf\\_00579\]](#page-58-3)

Generation function for ICVs [\[SWS\\_EthIf\\_00580\]](#page-58-4)

5

20 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-19-19"></span>**[RS\_Ids\_00810]** Basic SW security events [\[SWS\\_EthIf\\_00502\]](#page-60-1) [\[SWS\\_EthIf\\_00503\]](#page-61-2)

MAC Security TAG [\[SWS\\_EthIf\\_00566\]](#page-56-0) [\[SWS\\_EthIf\\_00568\]](#page-56-1)

[\[SWS\\_EthIf\\_00605\]](#page-141-0) [\[SWS\\_EthIf\\_00610\]](#page-74-1) [\[SWS\\_EthIf\\_00623\]](#page-76-0) [\[SWS\\_EthIf\\_00630\]](#page-77-1)

[\[SWS\\_EthIf\\_00652\]](#page-63-2) [\[SWS\\_EthIf\\_00653\]](#page-63-3) [\[SWS\\_EthIf\\_00654\]](#page-63-4) [\[SWS\\_EthIf\\_00655\]](#page-63-5) [\[SWS\\_EthIf\\_00656\]](#page-63-6) [\[SWS\\_EthIf\\_00657\]](#page-63-7)

[\[SWS\\_EthIf\\_00654\]](#page-63-4) [\[SWS\\_EthIf\\_00655\]](#page-63-5) [\[SWS\\_EthIf\\_00656\]](#page-63-6) [\[SWS\\_EthIf\\_00657\]](#page-63-7)

[\[SWS\\_EthIf\\_00600\]](#page-48-1) [\[SWS\\_EthIf\\_00638\]](#page-40-0) [\[SWS\\_EthIf\\_00639\]](#page-40-1) [\[SWS\\_EthIf\\_00640\]](#page-40-2) [\[SWS\\_EthIf\\_00641\]](#page-41-1) [\[SWS\\_EthIf\\_00644\]](#page-48-2) [\[SWS\\_EthIf\\_00645\]](#page-49-1) [\[SWS\\_EthIf\\_00646\]](#page-49-2) [\[SWS\\_EthIf\\_00647\]](#page-50-1) [\[SWS\\_EthIf\\_00651\]](#page-24-2) [\[SWS\\_EthIf\\_00663\]](#page-38-0) [\[SWS\\_EthIf\\_00664\]](#page-39-0) [\[SWS\\_EthIf\\_00665\]](#page-40-3) [\[SWS\\_EthIf\\_00666\]](#page-42-0) [\[SWS\\_EthIf\\_00667\]](#page-43-0) [\[SWS\\_EthIf\\_00670\]](#page-42-1) [\[SWS\\_EthIf\\_00671\]](#page-44-0) [\[SWS\\_EthIf\\_00672\]](#page-46-0) [\[SWS\\_EthIf\\_00673\]](#page-46-1) [\[SWS\\_EthIf\\_00674\]](#page-47-0) [\[SWS\\_EthIf\\_00675\]](#page-48-3) [\[SWS\\_EthIf\\_00676\]](#page-45-0) [\[SWS\\_EthIf\\_00677\]](#page-44-1) [\[SWS\\_EthIf\\_00678\]](#page-45-1)

[\[SWS\\_EthIf\\_00600\]](#page-48-1) [\[SWS\\_EthIf\\_00603\]](#page-141-1) [\[SWS\\_EthIf\\_00609\]](#page-74-2) [\[SWS\\_EthIf\\_00622\]](#page-76-1) [\[SWS\\_EthIf\\_00627\]](#page-77-2) [\[SWS\\_EthIf\\_00638\]](#page-40-0) [\[SWS\\_EthIf\\_00639\]](#page-40-1) [\[SWS\\_EthIf\\_00640\]](#page-40-2) [\[SWS\\_EthIf\\_00641\]](#page-41-1) [\[SWS\\_EthIf\\_00644\]](#page-48-2) [\[SWS\\_EthIf\\_00645\]](#page-49-1) [\[SWS\\_EthIf\\_00646\]](#page-49-2) [\[SWS\\_EthIf\\_00647\]](#page-50-1) [\[SWS\\_EthIf\\_00651\]](#page-24-2) [\[SWS\\_EthIf\\_00663\]](#page-38-0) [\[SWS\\_EthIf\\_00664\]](#page-39-0) [\[SWS\\_EthIf\\_00665\]](#page-40-3) [\[SWS\\_EthIf\\_00666\]](#page-42-0) [\[SWS\\_EthIf\\_00667\]](#page-43-0) [\[SWS\\_EthIf\\_00670\]](#page-42-1) [\[SWS\\_EthIf\\_00671\]](#page-44-0) [\[SWS\\_EthIf\\_00672\]](#page-46-0) [\[SWS\\_EthIf\\_00673\]](#page-46-1) [\[SWS\\_EthIf\\_00674\]](#page-47-0) [\[SWS\\_EthIf\\_00675\]](#page-48-3) [\[SWS\\_EthIf\\_00676\]](#page-45-0) [\[SWS\\_EthIf\\_00677\]](#page-44-1) [\[SWS\\_EthIf\\_00678\]](#page-45-1)

[\[SWS\\_EthIf\\_00606\]](#page-142-1) [\[SWS\\_EthIf\\_00611\]](#page-75-1) [\[SWS\\_EthIf\\_00625\]](#page-76-2) [\[SWS\\_EthIf\\_00632\]](#page-78-1)

[\[SWS\\_EthIf\\_00245\]](#page-144-2) [\[SWS\\_EthIf\\_00500\]](#page-145-1)

[\[SWS\\_EthIf\\_00486\]](#page-146-1) [\[SWS\\_EthIf\\_00490\]](#page-115-1)

[\[SWS\\_EthIf\\_00474\]](#page-154-1) [\[SWS\\_EthIf\\_91014\]](#page-149-1) [\[SWS\\_EthIf\\_91016\]](#page-147-2) [\[SWS\\_EthIf\\_91018\]](#page-147-3) [\[SWS\\_EthIf\\_91020\]](#page-150-2) [\[SWS\\_EthIf\\_91021\]](#page-154-2)

[\[SWS\\_EthIf\\_91003\]](#page-119-2) [\[SWS\\_EthIf\\_91007\]](#page-138-2)

[\[SWS\\_EthIf\\_00635\]](#page-79-1)

[\[SWS\\_EthIf\\_00658\]](#page-64-1)

[\[SWS\\_EthIf\\_00658\]](#page-64-1)

[\[SWS\\_EthIf\\_00651\]](#page-24-2)

[\[SWS\\_EthIf\\_91004\]](#page-145-2)

[\[SWS\\_EthIf\\_91061\]](#page-148-1)

4

**Requirement Description Satisfied by**

component that is not required in the ECU shall be configurable at

Modules shall check passed API

Modules shall allow the enabling/ disabling of detection and reporting of

<span id="page-20-3"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_EthIf\\_91136\]](#page-62-3)

configuration and conditions for

module shall return immediately

execute a service offered by a BSW module in different partitions

switch on/off wake up functionality at

support access to the wake up

provide access to standardized

support switch frame management

5

21 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

detecting an error

<span id="page-20-5"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_EthIf\\_00652\]](#page-63-2) [\[SWS\\_EthIf\\_00653\]](#page-63-3)

<span id="page-20-6"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-20-4"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-20-0"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-20-1"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-20-2"></span>**[SRS\_BSW\_00450]** A Main function of a un-initialized

<span id="page-20-7"></span>**[SRS\_BSW\_00459]** It shall be possible to concurrently

<span id="page-20-10"></span>**[SRS\_Eth\_00106]** The Ethernet Transceiver Driver shall

<span id="page-20-8"></span>**[SRS\_Eth\_00107]** The Ethernet Transceiver Driver shall

reason.

<span id="page-20-11"></span>**[SRS\_Eth\_00117]** The Ethernet Transceiver Driver shall

<span id="page-20-9"></span>**[SRS\_Eth\_00125]** The Ethernet Switch Driver shall

pre compile time.

hardware features

pre-compile-time

parameters for validity

development errors.

[\[SWS\\_EthIf\\_00497\]](#page-170-2) [\[SWS\\_EthIf\\_00499\]](#page-176-0)

[\[SWS\\_EthIf\\_00264\]](#page-30-0) [\[SWS\\_EthIf\\_00266\]](#page-30-1) [\[SWS\\_EthIf\\_00478\]](#page-30-2) [\[SWS\\_EthIf\\_00479\]](#page-31-0) [\[SWS\\_EthIf\\_00480\]](#page-31-1) [\[SWS\\_EthIf\\_00481\]](#page-32-0) [\[SWS\\_EthIf\\_00482\]](#page-32-1) [\[SWS\\_EthIf\\_00483\]](#page-33-0) [\[SWS\\_EthIf\\_00504\]](#page-36-0) [\[SWS\\_EthIf\\_00649\]](#page-34-0)

[\[SWS\\_EthIf\\_00085\]](#page-166-1) [\[SWS\\_EthIf\\_91138\]](#page-89-1)

[\[SWS\\_EthIf\\_00648\]](#page-53-2) [\[SWS\\_EthIf\\_91139\]](#page-174-1)

[\[SWS\\_EthIf\\_00585\]](#page-141-2) [\[SWS\\_EthIf\\_00586\]](#page-75-2) [\[SWS\\_EthIf\\_00624\]](#page-76-3) [\[SWS\\_EthIf\\_00631\]](#page-78-2) [\[SWS\\_EthIf\\_00636\]](#page-79-2) [\[SWS\\_EthIf\\_91062\]](#page-74-3) [\[SWS\\_EthIf\\_91063\]](#page-75-3) [\[SWS\\_EthIf\\_91064\]](#page-77-3)

[\[SWS\\_EthIf\\_00659\]](#page-72-1) [\[SWS\\_EthIf\\_00660\]](#page-72-2)

[\[SWS\\_EthIf\\_91006\]](#page-169-2)

[\[SWS\\_EthIf\\_00650\]](#page-34-1)

[\[SWS\\_EthIf\\_91066\]](#page-140-1)

[\[SWS\\_EthIf\\_91065\]](#page-78-3)

4

**Table 6.1: Requirements Tracing**

22 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Requirement Description Satisfied by**

indication for a received sleep

requested modes for Ethernet hardware with wake-up capability even if the requested mode has already been reached.

based communication

subset of ingress queues

access to PTP Physical Clocks

control of pulse per second signal

hardware independent APIs to access hardware functionality and configuration via the Ethernet stack

<span id="page-21-6"></span>**[SRS\_Eth\_00156]** The Ethernet Interface shall provide

request.

<span id="page-21-0"></span>**[SRS\_Eth\_00157]** The Ethernet Interface shall trigger

<span id="page-21-5"></span>**[SRS\_Eth\_00169]** Ethernet Interface upper layer PDU

<span id="page-21-3"></span>**[SRS\_Eth\_00175]** The Ethernet Interface shall support

<span id="page-21-4"></span>**[SRS\_Eth\_00176]** The Ethernet Interface shall support

<span id="page-21-2"></span>**[SRS\_Eth\_00182]** The Ethernet Interface shall support

drivers

generation

<span id="page-21-1"></span>**[SRS\_Eth\_00170]** Ethernet Interface scheduling a

<span id="page-22-0"></span>**7 Functional specification**

<span id="page-22-2"></span>**7.1.1 Indexing scheme for Ethernet controller**

be called as CanXLTrcv\_Yyy, otherwise EthTrcv\_Yyy.

scheme as depicted in Figure [7.2.](#page-23-2)

As part of the AUTOSAR Layered Software Architecture [\[1\]](#page-15-2), the Ethernet BSW modules also form a layered software stack. Figure [7.1](#page-22-3) depicts the basic structure of this Ethernet BSW stack. The Ethernet Interface module accesses several Ethernet controllers using the Ethernet Driver layer, which can be made up of several Ethernet

<span id="page-22-3"></span>**Figure 7.1: Basic Structure of the Enthernet BSW Stack**

In case CAN XL is used as physical medium, the configuration will contain an EthIfEth-CanXLCtrlRef instead of an EthIfEthCtrlRef and an EthIfCanXLTrcvRef instead of an EthIfEthTrcvRef. In this case, APIs denoted as <EthDrv>\_Xxx will be called as CanXL\_Xxx, otherwise as Eth\_Xxx, and likewise APIs denoted as <EthTrcv>\_Yyy will

Users of the Ethernet Interface identify Ethernet controller resources using an indexing

23 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-22-1"></span>**7.1 Ethernet BSW stack**

Drivers modules.

<span id="page-23-2"></span>**Figure 7.2: Ethernet Interface controller indexing scheme**

**[SWS\_EthIf\_00003]** dThe Ethernet Interface is using an index (EthIfCtrlIdx) to abstract the access to VLANs from the underlying communication system compromised of Eth-

Therefore the Ethernet Interface shall implement a mapping from Ethernet Interface controllers (EthIfCtrlIdx) to respective hardware ressource controllers (EthCtrlId

Since the EthIf is not concerned with the individual EthSwtPorts which belong to the individual EthSwtes there is no indexing scheme for EthSwtPorts required in the EthIf. Any BSW module which interacts with EthSwtPorts can directly refer to the ECU con-

**[SWS\_EthIf\_00224]** dThe EthIf shall dispatch all accesses by the EthIfSwitchIdx index

The [EthIf](#page-201-2) module is initialized via [EthIf\\_Init](#page-83-2), and de-initialized via EthIf\_- DeInit. Except for [EthIf\\_GetVersionInfo](#page-90-3), [EthIf\\_Init](#page-83-2) and any [EthIf](#page-201-2) scheduled function (e.g. [EthIf\\_MainFunctionTx](#page-174-2)), the API functions of the [EthIf](#page-201-2) module

24 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

to the respective EthSwt driver module with the EthSwtIdx valuec

may only be called after the module has been properly initialized.

ernet Controller and Ethernet Transceiver.

<span id="page-23-0"></span>**7.1.2 Indexing scheme for Ethernet switches**

figuration of the EthSwtPort for the indexing.

+ EthTrcvId).c

<span id="page-23-1"></span>**7.1.3 Initialization**

<span id="page-24-2"></span>**[SWS\_EthIf\_00651] DET error reporting of [ETHIF\\_E\\_UNINIT](#page-61-3)**

a calling period configurable at system configuration time.c

<span id="page-24-0"></span>**7.1.4 Ethernet Interface main function**

interfaces of the Ethernet Interface module.

link time and post-build time configuration.c

numbers of related code files and header files.c

validity and report detected errors to the DET.c

<span id="page-24-1"></span>**7.1.5 Requirements**

plementations.

version number.c

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386,](#page-20-1) [SRS\\_BSW\\_00450](#page-20-2)

function (e.g. [EthIf\\_MainFunctionTx](#page-174-2)) is called in uninitialized state.c

dIf development error reporting is enabled via [EthIfDevErrorDetect](#page-202-0), the [EthIf](#page-201-2) module shall call Det\_ReportError with the error code [ETHIF\\_E\\_UNINIT](#page-61-3) when any API other than [EthIf\\_Init](#page-83-2), [EthIf\\_GetVersionInfo](#page-90-3) or any [EthIf](#page-201-2) scheduled

**[SWS\_EthIf\_00004]** dThe Ethernet Interface shall implement main functions to be used for frame transmission confirmation and frame reception in polling mode with

This chapter lists requirements that shall be fulfilled by Ethernet Interface module im-

The Ethernet Interface module environment comprises all modules which are calling

**[SWS\_EthIf\_00005]** dThe Ethernet Interface module shall support pre-compile time,

**[SWS\_EthIf\_00006]** dThe header file EthIf.h shall include a software and specification

**[SWS\_EthIf\_00007]** dThe Ethernet Interface module shall perform a consistency check between code files and header files based on pre-process-checking the version

**[SWS\_EthIf\_00008]** dIn case development error detection is enabled for the Ethernet Interface module: The Ethernet Interface module shall check API parameters for

25 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

DET API functions are specified in [\[14,](#page-15-15) Specification of Default Error Tracer].

**[SWS\_EthIf\_00010]** dThe Ethernet Interface module shall implement the API functions specified by the Ethernet Interface SWS as real C-code functions and shall not

**[SWS\_EthIf\_00011]** dNone of the Ethernet Interface module header files shall define

**[SWS\_EthIf\_00012]** dThe Ethernet Interface module shall provide an XML file that contains the data, which is required for the SW identification (it shall contain the vendor identification, module ID and software version information), configuration and integration process. This file should describe vendor specific configuration parameters as well

**[SWS\_EthIf\_00117]** dThe MCG shall read the ECU configuration description of the Ethernet Driver and the Ethernet Interface module(s). While cluster related configuration parameters are contained in the Ethernet Interface module configuration description, Ethernet Driver related configuration data is contained in the Ethernet Driver module configuration description. The Ethernet Interface module specific configuration tool shall read both ECU module descriptions to derive the configuration data for all

**[SWS\_EthIf\_00118]** dThe MCG shall ensure the consistency of the generated config-

**[SWS\_EthIf\_00013]** dThe configuration of the Ethernet Interface module shall be configured at ECU configuration time. None of the communication parameters shall be

**[SWS\_EthIf\_00014]** dThe start address of post-build time configuration data shall be

An assignment of those configuration classes to configuration parameters can be found

A detailed description of all Ethernet Interface related configuration parameters can be found in chapter [10](#page-193-0) of this document. Additionally, the configuration description of the Ethernet Driver (see chapter 10 of [\[10,](#page-15-11) Specification of Ethernet Driver]) shall be

26 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

as it should contain recommended configuration parameter values.c

Ethernet Drivers mapped to the Ethernet Interface module.c

implement the API as macros for object code deliveries.c

global variables.c

uration data.c

in chapter [10.](#page-193-0)

configured at runtime.c

passed during module initialization.c

evaluated for Ethernet Interface module configuration.

<span id="page-25-0"></span>**7.1.6 Configuration description**

**[SWS\_EthIf\_00128]** dThe Ethernet Interface shall support Virtual Local Area Networks

**[SWS\_EthIf\_00129]** dThe Ethernet Interface shall encapsulate Virtual Local Area Networks (VLAN) into virtual controllers (Ethernet Interface controller) representing a ded-

All BSW modules above the Ethernet Interface shall interact based on those virtual

The Ethernet Driver and Transceiver deal only with real controllers and are not aware

<span id="page-26-3"></span>**[SWS\_EthIf\_00130]** dThe Ethernet Interface shall use the buffers provided by the Ethernet Driver for VLAN support. If Can XL is used the Ethernet Interface shall use the

The Ethernet Interface supports wake up depending on the parameter EthIfWakeUp-

Note: Enabling wake-up support in EthIf makes only sense if the underlying EthTrcv

Ethernet switch management enables the possibility to control an Ethernet frame regarding an Ethernet switch port specific ingress and egress handling as well as providing a Ethernet switch port specific timestamp. This functionality is essential for other BSW modules, in particular for EthTSyn, which requires Port specific information as-

For an introduction of the basic HW architecture and interaction, please refer to [\[10,](#page-15-11)

For more details regarding functional sequences, please refer to [\[16,](#page-15-17) Specification of

Note: Ethernet switch management API's supporting the <Upper Layer> to gather /

27 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

sociated to a time synchronization [\[15\]](#page-15-16) or path-delay measurement frame.

modify Ethernet switch port specific communication attributes.

Caveat: the virtual controller represents the untagged VLAN if no VLAN ID is set.c

<span id="page-26-0"></span>**7.1.7 VLAN support**

(VLAN).c

icated VLAN.

controllers.

Support.

of the existence of virtual controllers.

buffers provided by the Can XL Driver.c

<span id="page-26-2"></span>**7.1.9 Ethernet Switch Management support**

<span id="page-26-1"></span>**7.1.8 Wake up support**

supports also wake up.

Specification of Ethernet Driver].

Wireless Ethernet Driver].

<span id="page-27-0"></span>**7.1.10 Handling of maintained Ethernet hardware**

• EthIfTransceiver (representing PHYs)

request to the corresponding Ethernet hardware:

• EthIfSwitchPortGroup with reference of type "control"

the corresponding Ethernet Hardware for a DOWN-request.

<span id="page-27-1"></span>**7.1.10.1 EthIfSwitchPortGroup**

• EthIfTransceiver

• EthIfSwitch

• EthIfSwitch (representation of an Ethernet switch)

tion:

The Ethernet Interface handle the maintained Ethernet hardware due to its configura-

• EthIfController (representing virtual Ethernet controller to support VLANs)

At least one EthIfPhysController should be present in the configuration to interact with the Ethernet driver. EthIfController represent the connection between the physical Ethernet controller and used Ethernet hardware to communicate on and Ethernet network. This could be either an EthIfTransceiver or an EthIfSwitch or an EthIfSwitchPortGroup. If an upper layer wants to control the communication on a particular Ethernet network, it calls the corresponding EthIfController via [EthIf\\_SetControllerMode](#page-68-3). The Ethernet Interface handle a communication request, such that it takes care to forward the

For EthIfController with reference of type "link-information" to an EthIfSwitchPortGroup, the Ethernet Interface supervise the link state of all EthSwtPorts within a EthIfSwitch-PortGroup and signal the accumulated link state to the corresponding upper layer (EthSM [\[3\]](#page-15-4)). Those EthIfSwitchPortGroups are controlled via a call of [EthIf\\_Switch-](#page-117-1)[PortGroupRequestMode](#page-117-1). This is used if EthIfSwitchPortGroups are controlled according to partial network requests. Partial network requests are forwarded to BswM and a particular rule in the BswM lead to an action to control the corresponding EthIf-SwitchPortGroup. Thus the upper layer of the Ethernet Interface to control the communication is EthSM and the BswM, if EthIfSwitchPortGroup switching is used. Independent if an EthIfController or an EthIfSwitchPortGroup are addressed for a communication request, the upper layer request the Ethernet Connection to be ACTIVE (ETH\_MODE\_ACTIVE or ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST) or DOWN ( ETH\_MODE\_DOWN). The Ethernet Inteface requests the corresponding lower layer to switch on the corresponding Ethernet hardware for an ACTIVE-request or switch off

The Ethernet Interface supports the grouping of Ethernet switch ports (EthIfSwitch-PortGroup). The request (either ACTIVE or DOWN) will be handled and rated by the

28 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

• EthIfPhysController (representing physical Ethernet controller)

• EthIfSwitchPortGroups (representing groups of EthSwtPorts)

Ethernet Interface. The Ethernet Interface has to decide either to put the EthifSwitch-PotGroup to DOWN or ACTIVE state. ACTIVE-request for EthIfSwitchPortGroup will always overrule DOWN-request for EthIfSwitchPortGroups. If a DOWN-request for an EthIfSwitchPortGroup is ready for execution, the EthIf will check the EthSwtPorts which are referenced by the EthIfSwitchPortGroup and decide if the EthSwtPort can be set to DOWN state. If this is valid, the EthSwtPort is set to DOWN state after the configured

Note: Further requirements for switching of EthIfSwitchPortGroups are available in

The Ethernet Interface need to know the actual link state of the EthIfSwitchPortGroups. The link state for an EthIfSwitchPortGroup is computed over all link states of the Eth-SwtPorts which are referenced by the EthIfSwitchPortGroup. The execution of the computation is called "link state accumulation" and the result is called "accumulated link state". The accumulated link state of the EthIfSwitchPortGroup is the actual state of the EthIfSwitchPortGroup. The actual state of the EthIfSwitchPortGroup. The actual state of EthIfSwitchPortGroups referenced by an EthIfController is reported to the EthSM by calling EthSM\_TrcvLinkStateChg. The actual state of EthIfSwitchPort-Groups which are not referenced by any EthIfController is reported to the BswM by

<span id="page-28-0"></span>**[SWS\_EthIf\_00259]** dThe link state for an EthIfSwitchPortGroup is computed over all link states of the EthSwtPorts which are referenced by the EthIfSwitchPortGroup. Its status is ETHTRCV\_LINK\_STATE\_DOWN (link down) if one of the following conditions

• Referenced EthSwtPort with the role "host port" or the role "up link port" has link

Otherwise its accumulated link state is ETHTRCV\_LINK\_STATE\_ACTIVE (link up).c

**[SWS\_EthIf\_00260]** dIf the EthIfCtrl references a EthIfSwitch but no port group is configured, the EthIf shall indicate the link state of the host port to the EthSM by calling EthSM\_TrcvLinkStateChg for the EthIfController when the link state changes.c

**[SWS\_EthIf\_00261]** dIn case a EthIfSwitchPortGroup is not connected to any EthIf-Controller, the EthIf shall indicate the accumulated link state of the EthIfSwitchPort-Group to the BswM by calling BswM\_EthIf\_PortGroupLinkStateChg for the EthIf-SwitchPortGroup when the link state changes (refer to [\[SWS\\_EthIf\\_00259\]](#page-28-0) for link

29 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

• All referenced EthSwtPort without a role have link down state

**7.1.10.1.1 Link state accumulation of EthIfSwitchPortGroup**

calling BswM\_EthIf\_PortGroupLinkStateChg.

switch off delay timer has expired.

chapter [7.1.10.2](#page-29-0) and [8.4.5.4.](#page-117-0)

is met:

down state

state accumulation).c

Note: Reporting of BswM\_EthIf\_PortGroupLinkStateChg is intentionally reporting the accumulated link state of the port group independent of any EthIf controller

**[SWS\_EthIf\_00262]** dIn case a EthIfSwitchPortGroup is connected to a EthIfController, the EthIf shall indicate the accumulated link state of the EthIfSwitchPortGroup to the EthSM by calling EthSM\_TrcvLinkStateChg for the EthIfController when the link

<span id="page-29-0"></span>**7.1.10.2 Switching of EthIfController and the corresponding Ethernet hardware**

Switching of an EthIfController is triggered via a call of [EthIf\\_SetControllerMode](#page-68-3). Switching of an EthIfController implicitly include the switching of the corresponding Ethernet hardware (PHY, Ethernet switch, Ethernet switch port). The Ethernet Interface interact with the lower layer via asynchronous callback notification (e.g. [EthIf\\_Trcv-](#page-168-1)[ModeIndication](#page-168-1)). The chapter describe the interaction of the APIs used to switch

1. A call of the [EthIf\\_SetControllerMode](#page-68-3) causes an asynchronous indication by calling [EthIf\\_CtrlModeIndication](#page-167-2), if the mode of the referenced EthIf-

2. The requirements assume that Ethernet Controller (EthIfPhysControllerIdx) and the referenced Ethernet hardware (e.g. PHY, Ethernet Switch) are controlled independent from each other. For example, if ETH\_MODE\_ACTIVE or ETH\_MODE\_- ACTIVE\_WITH\_WAKEUP\_REQUEST has been requested and Ethernet Controller Driver of the affected Ethernet Controller (EthIfPhysControllerIdx) has NOT indicated ETH\_MODE\_ACTIVE yet, then those requests can be forwarded directly to the corresponding lower layers of the referenced Ethernet hardware. An imple-

• ETH\_MODE\_ACTIVE and ETH\_MODE\_DOWN are activating and de-activiating the communication capability of an Ethernet Controller, but not the control

• The implementation has to ensure, that the control capabilities via an Ethernet controller are always available, if needed by the driver modules (e.g.

3. EthIf has to ensure that a request with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_- REQUEST is not overwritten by another call of [EthIf\\_SetControllerMode](#page-68-3) with ETH\_MODE\_ACTIVE, if the request is deferred due to the EthIfPhysController has

30 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

capability of connected Ethernet hardware (e.g. MDIO).

state changes (refer to [\[SWS\\_EthIf\\_00259\]](#page-28-0) for link state accumulation).c

the EthIfController and the corresponding Ethernet hardware.

mentation has to consider the following points:

PhysController has changed.

Ethernet switch driver)

not already indicated ETH\_MODE\_ACTIVE.

mode.

Note:

<span id="page-30-3"></span>**[SWS\_EthIf\_00035]** dThe function [EthIf\\_SetControllerMode](#page-68-3) shall forward the call to function <EthDrv>\_SetControllerMode of the corresponding Ethernet Controller Driver (EthIfPhysControllerIdx) with ETH\_MODE\_ACTIVE, if mode ETH\_MODE\_- ACTIVE or ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST has been requested and the corresponding Ethernet Controller Driver (EthIfPhysControllerIdx) has NOT already

dIf [EthIf\\_SetControllerMode](#page-68-3) has been called for an EthIfController with ETH\_- MODE\_ACTIVE and this EthIfController has a reference to an EthIfTransceiver, then EthIf shall forward the call to the following functions in the given order, if the current

2. <EthTrcv>\_TransceiverLinkStateRequest with ETHTRCV\_LINK\_-

dIf [EthIf\\_SetControllerMode](#page-68-3) has been called for an EthIfController with ETH\_- MODE\_ACTIVE and this EthIfController has a reference to an EthIfSwitch, then EthIf shall forward the call to the following functions in the given order for all EthSwtPorts of the referenced switch if mode ETH\_MODE\_ACTIVE has been requested and the current

2. EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_ACTIVE

dIf [EthIf\\_SetControllerMode](#page-68-3) has been called for an EthIfController with ETH\_- MODE\_ACTIVE and this EthIfController has a reference to an EthIfSwitchPortGroup of type "control", then EthIf shall forward the call to the following functions in the given order for all EthSwtPorts of the respective EthIfSwitchPortGroup if the mode ETH\_- MODE\_ACTIVE has been requested for the first EthIfSwitchPortGroup referencing the

2. EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_ACTIVE

31 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

1. <EthTrcv>\_SetTransceiverMode with ETH\_MODE\_ACTIVE

1. EthSwt\_SetSwitchPortMode with ETH\_MODE\_ACTIVE

EthSwtPort and the current EthSwtPort mode is ETH\_MODE\_DOWN:

1. EthSwt\_SetSwitchPortMode with ETH\_MODE\_ACTIVE

indicated ETH\_MODE\_ACTIVE.c

*Upstream requirements:* [SRS\\_Eth\\_00157](#page-21-0)

*Upstream requirements:* [SRS\\_Eth\\_00157](#page-21-0)

EthSwtPort mode is ETH\_MODE\_DOWN:

*Upstream requirements:* [SRS\\_Eth\\_00157](#page-21-0)

mode of the EthIfTransceiver is ETH\_MODE\_DOWN:

<span id="page-30-1"></span>**[SWS\_EthIf\_00266]**

STATE\_ACTIVE

<span id="page-30-2"></span>**[SWS\_EthIf\_00478]**

<span id="page-30-0"></span>**[SWS\_EthIf\_00264]**

c

c

Note: EthIfController that reference EthIfSwitfhPortGroups and the reference is of type "link-information" (see [\[ECUC\\_EthIf\\_00048\]](#page-222-1)), then those EthIfSwitchPortGroups could be switched according to PNC states via a dedicatd rules in the BswM. The BswM rule can be configured via the BswMEthIfSwitchPortGroupRequestMode action. The BswM call the API [EthIf\\_SwitchPortGroupRequestMode](#page-117-1) to switch the corresponding

**[SWS\_EthIf\_00272]** dIf [EthIf\\_SwitchPortGroupRequestMode](#page-117-1) has been called with ETH\_MODE\_ACTIVE, EthIf shall forward the call to the following functions in the

1. Call EthSwt\_SetSwitchPortMode with ETH\_MODE\_ACTIVE, if the current

2. Call EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_AC-

dEverytime [EthIf\\_SetControllerMode](#page-68-3) has been called for an EthIfController with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST and this EthIfController has a reference to an EthIfTransceiver, then EthIf shall forward the call to the following functions

1. <EthTrcv>\_SetTransceiverMode with ETH\_MODE\_ACTIVE\_WITH\_-

2. <EthTrcv>\_TransceiverLinkStateRequest with ETHTRCV\_LINK\_- STATE\_ACTIVE, only if the current state is ETHTRCV\_LINK\_STATE\_DOWN

dEverytime [EthIf\\_SetControllerMode](#page-68-3) has been called for an EthIfController with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST and this EthIfController has a reference to an EthIfSwitch, then EthIf shall forward the call to the following functions in the given order for all EthSwtPorts of the respective EthIfSwitchPortGroup, independ

1. EthSwt\_SetSwitchPortMode with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_RE-

32 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

given order for all EthSwtPorts of the respective EthIfSwitchPortGroup:

TIVE, if the current link state is ETHTRCV\_LINK\_STATE\_DOWN

c

c

c

EthIfSwitchPortGroup.

<span id="page-31-0"></span>**[SWS\_EthIf\_00479]**

<span id="page-31-1"></span>**[SWS\_EthIf\_00480]**

of the current mode:

QUEST

mode is ETH\_MODE\_DOWN.

*Upstream requirements:* [SRS\\_Eth\\_00157](#page-21-0)

*Upstream requirements:* [SRS\\_Eth\\_00157](#page-21-0)

WAKEUP\_REQUEST

in the given order, independent of the current mode:

2. EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_ACTIVE, if

dEverytime [EthIf\\_SetControllerMode](#page-68-3) has been called for an EthIfController with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST and this EthIfController has a reference to an EthIfSwitchPortGroup of type "control", then EthIf shall forward the call to the following functions in the given order for all EthSwtPorts of the respective EthIf-

1. EthSwt\_SetSwitchPortMode with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_RE-

2. EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_ACTIVE, if

dEverytime [EthIf\\_SwitchPortGroupRequestMode](#page-117-1) has been called with ETH\_- MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST, EthIf shall forward the call for all EthSwt-Ports of the respective EthIfSwitchPortGroup to the following functions in the given

1. EthSwt\_SetSwitchPortMode with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_RE-

2. EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_ACTIVE,

Rational for [\[SWS\\_EthIf\\_00479\]](#page-31-0), [\[SWS\\_EthIf\\_00480\]](#page-31-1), [\[SWS\\_EthIf\\_00481\]](#page-32-0) and [\[SWS\\_EthIf\\_00482\]](#page-32-1): A wake-up request has always to be forwarded to the lower layer independent of the current mode to ensure that a wake-up is triggered on the network. This could be used for e.g. communication channels where the Ethernet hardware is compliant to OA TC10 (see [\[5,](#page-15-6) OPEN Sleep/Wake-up Specification for Automotive

33 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

only if current link state is ETHTRCV\_LINK\_STATE\_DOWN

the current mode is ETHTRCV\_LINK\_STATE\_DOWN

c

c

c

Ethernet])

<span id="page-32-0"></span>**[SWS\_EthIf\_00481]**

QUEST

<span id="page-32-1"></span>**[SWS\_EthIf\_00482]**

QUEST

*Upstream requirements:* [SRS\\_Eth\\_00157](#page-21-0)

*Upstream requirements:* [SRS\\_Eth\\_00157](#page-21-0)

SwitchPortGroup, independent of the current mode:

order independent of the current EthSwtPort mode:

the current mode is ETHTRCV\_LINK\_STATE\_DOWN

<span id="page-33-0"></span>**[SWS\_EthIf\_00483]**

canceled.c

Note:

c

c

*Upstream requirements:* [SRS\\_Eth\\_00157](#page-21-0)

dIf [EthIf\\_SwitchPortGroupRequestMode](#page-117-1) is called with ETH\_MODE\_ACTIVE or ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST, then a running timer to delay the switch off all ports of the respective EthIfSwitchPortGroup ([PortGroupIdx](#page-117-2)) shall be

<span id="page-33-1"></span>**[SWS\_EthIf\_00263]** dEthIf shall call the function <EthDrv>\_SetControllerMode of the corresponding Ethernet Controller Driver (EthIfPhysControllerIdx) with ETH\_- MODE\_DOWN, if [EthIf\\_SetControllerMode](#page-68-3) has been called with mode ETH\_- MODE\_DOWN for all Ethernet Interface Controller referencing the Ethernet Controller.c

• In case of VLAN support, EthIf has to store internally the state of each EthIfController in order to filter out the requests from upper layers and disable the callouts

<span id="page-33-2"></span>**[SWS\_EthIf\_00484]** dIf [EthIf\\_SetControllerMode](#page-68-3) is called for an EthIfController with ETH\_MODE\_DOWN and this EthIfController has a reference to an EthIfTransceiver, then EthIf shall forward the call to the following functions in the given order, if the current

2. <EthTrcv>\_TransceiverLinkStateRequest with ETHTRCV\_LINK\_-

**[SWS\_EthIf\_00485]** dIf [EthIf\\_SetControllerMode](#page-68-3) is called for an EthIfController with ETH\_MODE\_DOWN and this EthIfController has a reference to an EthIfSwitch, then EthIf shall forward the call to the following functions in the given order for all EthSwt-

1. EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_DOWN

**[SWS\_EthIf\_00265]** dIf [EthIf\\_SetControllerMode](#page-68-3) is called for an EthIfController with ETH\_MODE\_DOWN and this EthIfController has a reference to an EthIfSwitchPort-Group of type "control", then EthIf shall forward the call to the following functions in the given order for all EthSwtPorts of the respective EthIf\_SwitchPortGroup, but only for those EthSwtPorts where all referencing EthIfSwitchPortGroups has been requested with ETH\_MODE\_DOWN and the current mode of the EthSwtPort is ETH\_MODE\_ACTIVE:

34 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

to upper layers when the EthIfController is disabled.

1. <EthTrcv>\_SetTransceiverMode with ETH\_MODE\_DOWN

Ports, where the current mode of the EthSwtPort is ETH\_MODE\_ACTIVE:

2. EthSwt\_SetSwitchPortMode with ETH\_MODE\_DOWN

mode of the EthIfTransceiver is ETH\_MODE\_ACTIVE:

STATE\_DOWN

1. EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_DOWN

Rationale: In case the respective EthIfController has no reference to an EthIf\_SwitchPortGroup or the reference is of type "link information" the requested modes are not forwarded. This EthIf\_SwitchPortGroups will be requested by an up-

<span id="page-34-2"></span>**[SWS\_EthIf\_00661] Setting of [TrcvLinkState](#page-181-1) in configured state change function when the referenced controller is not referencing a transceiver, nor a switch or switch port group** dIf [EthIf\\_CtrlModeIndication](#page-167-2) is called and the controller (either Ethernet of CanXL) given by [CtrlIdx](#page-167-3) is referenced by a [EthIfController](#page-217-1) which neither has a [EthIfEthTrcvRef](#page-244-0) or [EthIfCanXLTrcvRef](#page-244-1) nor a reference to a [EthIfSwitch](#page-239-1) or [EthIfSwitchPortGroup](#page-241-0) configured, then for this [EthIfCon](#page-217-1)[troller](#page-217-1) which has a state change function configured (see [EthIfTrcvLinkState-](#page-246-1)[ChgFunction](#page-246-1)) the [User\\_TrcvLinkStateChg](#page-181-2) shall be called and [TrcvLinkState](#page-181-1)

per layer (e.g. BswM) with API [EthIf\\_SwitchPortGroupRequestMode](#page-117-1).

shall be used according to the following mode / transceiver link state mapping:

TIVE shall be propagated as [TrcvLinkState](#page-181-1)

index and link state set to ETHTRCV\_LINK\_STATE\_ACTIVE.c

shall be propagated as [TrcvLinkState](#page-181-1)

**a transceiver, switch or switch port group**

*Upstream requirements:* [SRS\\_Eth\\_00157](#page-21-0)

*Upstream requirements:* [SRS\\_Eth\\_00157](#page-21-0)

1. if ETH\_MODE\_ACTIVE has been indicated, then ETHTRCV\_LINK\_STATE\_AC-

2. if ETH\_MODE\_DOWN has been indicated, then ETHTRCV\_LINK\_STATE\_DOWN

<span id="page-34-0"></span>**[SWS\_EthIf\_00649] Controller mode request ETH\_MODE\_ACTIVE or ETH\_MODE\_- ACTIVE\_WITH\_WAKEUP\_REQUEST for an EthIf controller which is not referencing**

dIf [EthIf\\_SetControllerMode](#page-68-3) has been called for an [EthIfController](#page-217-1) with ETH\_MODE\_ACTIVE or ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST and this [EthIfController](#page-217-1) has no reference to an [EthIfTransceiver](#page-243-0) or [EthIfSwitch](#page-239-1) or [EthIfSwitchPortGroup](#page-241-0), then EthIf shall call EthSM\_TrcvLinkStateChg and all configured [<User>\\_TrcvLinkStateChg](#page-181-2) functions with this [EthIfController](#page-217-1)

<span id="page-34-1"></span>**[SWS\_EthIf\_00650] Controller mode request ETH\_MODE\_DOWN for an EthIf con-**

dIf [EthIf\\_SetControllerMode](#page-68-3) has been called for an [EthIfController](#page-217-1) with ETH\_MODE\_DOWN and this [EthIfController](#page-217-1) has no reference to an [EthIf-](#page-243-0)[Transceiver](#page-243-0) or [EthIfSwitch](#page-239-1) or [EthIfSwitchPortGroup](#page-241-0), then EthIf shall

35 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**troller which is not referencing a transceiver, switch or switch port group**

2. EthSwt\_SetSwitchPortMode with ETH\_MODE\_DOWN

c

c

call EthSM\_TrcvLinkStateChg and all configured [<User>\\_TrcvLinkStateChg](#page-181-2) functions with this [EthIfController](#page-217-1) index and link state set to ETHTRCV\_LINK\_-

The following additional Ethernet switch port handling has been introduced to support a use case for a passive wake up of an ECU where all Ethernet switch ports of the corresponding Ethernet switches shall be switched on immediately. E.g. after a wakeup occurred. Afterwards it is checked if a PN request is received via NM frames within EthIfPortStartupActiveTime. If a PN request is received, then the corresponding EthIfSwitchPortGroups are requested with ETH\_MODE\_ACTIVE and corresponding Ethernet switch ports stay active. All Ethernet switch ports where the corresponding EthIfSwitchPortGroups are not requested (due to no according PN request received

<span id="page-35-1"></span>**[SWS\_EthIf\_00275]** dIf [EthIf\\_StartAllPorts](#page-118-1) has been called, then EthIf shall forward the call to the following functions in the given order to all EthSwtPorts of all con-

1. Call EthSwt\_SetSwitchPortMode with ETH\_MODE\_ACTIVE, if the current

2. Call EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_AC-

**[SWS\_EthIf\_00276]** dAfter [EthIf\\_StartAllPorts](#page-118-1) has been called, EthIf shall deactivate all those ports activated due to [EthIf\\_StartAllPorts](#page-118-1) (see [\[SWS\\_EthIf\\_00275\]](#page-35-1)) which are not requested with ETH\_MODE\_ACTIVE within EthIf-

TIVE, if the current link state is ETHTRCV\_LINK\_STATE\_DOWN

PortStartupActiveTime by calling the following functions in the given order:

2. EthSwt\_SetSwitchPortMode with ETH\_MODE\_DOWN

PNC information are received and the requested PNCs are activated.

1. EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_DOWN

Rational: Delaying with EthIfPortStartTime is needed to ensure that NM messages with

1. [EthIf\\_StartAllPorts](#page-118-1) could be called in context of BswM\_EcuM\_Current-Wakeup. After a wakeup occurred on the wakeup line, all EthIfSwitchPortgroups shall be activated to enable communication stack to receive NM messages (PNC

36 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

and start a timer with EthIfPortStartupActiveTime for all these ports.c

<span id="page-35-0"></span>**7.1.10.3 Additional Ethernet switch port handling**

within EthIfPortStartupActiveTime) are switched off.

STATE\_DOWN.c

figured EthIfSwitches:

c

Note:

mode is ETH\_MODE\_DOWN.

information). With this it is possible to start the EthIfSwitchPortGroups without

2. Further requirements for switching of EthSwtPorts, if an EthIfController referenc-

The Ethernet Interface has to provide a kind of communication control to support the so-called "silent communication". Silent communication is used for mode management to support a communication mode where the transmission path for a particular EthIfController is disabled, while the reception path is still enabled (see COMM\_SILENT\_COMMUNICATION). Disabling of the transmission path is exclusively introduced in the Ethernet Interface and has no impact on the used Ethernet hardware.

dIf [EthIf\\_SetControllerMode](#page-68-3) is called for an EthIfController with ETH\_MODE\_- ACTIVE\_TX\_OFFLINE and the latest accepted controller mode for this EthIfController is ETH\_MODE\_ACTIVE or ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST, then ETH\_- MODE\_ACTIVE\_TX\_OFFLINE shall be stored as current controller mode. Otherwise the requested controller mode shall be rejected and function shall return with E\_NOT\_-

Note: The transmission related API (see [\[SWS\\_EthIf\\_00075\]](#page-79-3)) will only forward transmission requests, if the stored communication mode is ETH\_MODE\_ACTIVE or ETH\_-

The Ethernet Interface support a PDU-based communication approach to transfer data from the lower layer to the upper layer and vice versa. The EthIf module interchange PDUs with the upper layers (e.g. [\[17,](#page-15-18) SWS IEEE1722Tp module]) via the [\[18,](#page-16-1) SWS L-SDU router module]. This approach interchanges frame-specific information via specific PDUs. The APIs carries [PduId](#page-79-4) and [PduInfoPtr](#page-79-5). [PduId](#page-79-4) identifies the according PDU. [PduInfoPtr](#page-79-5) contains SduDataPtr, which addresses the location of buffer where data is provided and SduDataLength which denotes the length of the provided data. Optionally, meta data can be used to transfer additional frame specific informa-

PDUs are configured in PDU pools. Multiple PDU pools could be configured per [EthIfFrameType](#page-223-0). The PDU pools are organized in [EthIfFrameRx-](#page-224-1)[Pool](#page-224-1)s and [EthIfFrameTxPool](#page-227-1)s. A [EthIfFrameRxPool](#page-224-1) could contain multiple

37 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

ing an EthIfSwitch are available in chapter [7.1.10.2.](#page-29-0)

starting a PNC.

<span id="page-36-0"></span>**[SWS\_EthIf\_00504]**

OK.c

<span id="page-36-1"></span>**7.1.11 Communication control**

*Upstream requirements:* [SRS\\_Eth\\_00157](#page-21-0)

MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST.

tion (see [7.1.12.5](#page-50-0) ["Meta data handling"](#page-50-0))

<span id="page-36-2"></span>**7.1.12 Communication**

[EthIfFrameRxPdu](#page-225-1)s and a [EthIfFrameTxPool](#page-227-1) multiple [EthIfFrameTxPdu](#page-229-1)s. A PDU pool could reference a specific [EthIfController](#page-217-1), i.e. the PDU pool is utilized for communication via this specific [EthIfController](#page-217-1). Such PDU pools are called "fixed" PDU pools. Fixed PDU pools are used per [EthIfFrameType](#page-223-0) and [EthIf-](#page-217-1)[Controller](#page-217-1). PDU pools without an configured reference to an specific [EthIf-](#page-217-1)[Controller](#page-217-1) are called "floating" PDU pools. Such PDU pools are configured per [EthIfFrameType](#page-223-0) and shared across configured [EthIfController](#page-217-1). PDUs of PDU pools should have the same PDU properties configured, since they are used for the

<span id="page-37-1"></span>**[SWS\_EthIf\_CONSTR\_00010] Same configuration of PDUs that belong to the**

dAll [EthIfFrameRxPdu](#page-225-1)s that belong to the same [EthIfFrameRxPool](#page-224-1) and all [EthIfFrameTxPdu](#page-229-1)s that belong to same [EthIfFrameTxPool](#page-227-1) shall have the same

Note: Please refer to (see [7.1.12.5](#page-50-0) ["Meta data handling"](#page-50-0)) for configuration of Meta-

The EthIf need to translate between PDU-based communicaton and frame-based communication for the interaction with the Eth driver and vice versa, since the Eth driver is

• The Eth driver provide frame specific API parameter via [EthIf\\_RxIndication](#page-166-2) and EthIf translate the frame specific parameter to a PDU-based reception indi-

• The upper layer modules (e.g. IEEE1722Tp module) request the EthIf to transmit PDUs with frame specific information via meta data (e.g. VLAN-priority), and the EthIf translate the PDU-based transmission request to an frame-based transmis-

**–** direct data provision: the upper layer request EthIf to forward the provided

**–** indirect data provision: the upper layer request EthIf to call the upper layers TriggerTransmit function to retrieve data, and EthIf trigger transmission

If EthIf is indicated via a call of [EthIf\\_RxIndication](#page-166-2) to receive an Ethernet frame, then EthIf need to check if the frame type of the received Ethernet frame matches [t](#page-222-2)o a configured [EthIfFrameType](#page-223-0). If a match is identified and the referencing

38 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

value for KeepLocalPduBuffer configured (either TRUE or FALSE)c

same purpose.

*Status:* DRAFT

DataItems

not PDU-aware:

cation.

**same PDU pool for KeepLocalPduBuffer**

sion request towards the Eth driver:

data directly to Eth driver

afterwards

<span id="page-37-0"></span>**7.1.12.1 Reception**

[EthIfFrameConfig](#page-222-2) of the matching [EthIfFrameType](#page-223-0) have an [EthIfFrameRx-](#page-224-1)[Pool](#page-224-1) configured, then EthIf has to search for an available [EthIfFrameRxPdu](#page-225-1). If a [EthIfFrameRxPdu](#page-225-1) is available, then this [EthIfFrameRxPdu](#page-225-1) is used to perform the

The reception is indicated and forwarded to the destination upper layer. The destination upper layer receive an indication and perform a reception processing. Optionally, if the reception processing is finalized, the upper layer could explicitly indicate to release the [EthIfFrameRxPdu](#page-225-1) with a call of [EthIf\\_ReleaseRxBuffer](#page-89-2). This behaviour is configurable and used to support hardware supported data transfer (e.g. via DMA) from the lower layer buffers to the upper layers destination receive buffer. As long as the asynchronous data transfer is not finalized, the EthCtrlConfigIngressQueue element is locked, and consequently also the used [EthIfFrameRxPdu](#page-225-1). For further receptions that matches the same [EthIfFrameType](#page-223-0) another [EthIfFrameRxPdu](#page-225-1) of the corresponding [EthIfFrameRxPool](#page-224-1) has to be used. A call of [EthIf\\_Re](#page-89-2)[leaseRxBuffer](#page-89-2) is only expected by the EthIf, if a global PDU is configured with KeepLocalPduBuffer set to TRUE. KeepLocalPduBuffer set to TRUE indicate, that the destination upper layer may trigger a hardware supported data transfer. Therefore the EthCtrlConfigIngressQueue element need to be locked until the upper layer indicate to release EthCtrlConfigIngressQueue element. If a global PDU is configured with KeepLocalPduBuffer set to FALSE, the EthIf module call directly

Eth\_ReleaseRxBuffer after the RxIndication function call returns.

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386](#page-20-1)

then the EthIf shall perform the following actions:

is referenced by the [EthIfFrameRxPdu](#page-225-1):

<span id="page-38-0"></span>**[SWS\_EthIf\_00663] Reception handling with fixed [EthIfFrameRxPool](#page-224-1)s**

dIf [EthIf\\_RxIndication](#page-166-2) is called and the following conditions are true:

where at least one [EthIfFrameRxPdu](#page-225-1) is in state PDU\_AVAILABLE

• the given [FrameType](#page-166-3) match to [EthIfFrameType](#page-223-0) of a configured

• the matching [EthIfFrameConfig](#page-222-2) has an [EthIfFrameRxPool](#page-224-1) configured,

• the VLAN-ID of the received Ethernet frame match to the [EthIfVlanId](#page-220-0) of the [EthIfController](#page-217-1) which is referenced via [EthIfFrameRxControllerRef](#page-224-2)

• set the RxPduId to the PDU-ID of the PDU, which is referenced by the

• transfer the given [DataPtr](#page-166-4) and [DataLen](#page-166-5) to the PduInfoPtr of the used

• if MetaDataItem TIMETUPLE\_TYPE\_PTR is configured at the used PDU, which

39 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

receive processing.

*Status:* DRAFT

[EthIfFrameConfig](#page-222-2)

[EthIfFrameRxPdu](#page-225-1)

[EthIfFrameRxPdu](#page-225-1)

**–** produce MetaDataItem TIMETUPLE\_TYPE\_PTR and transfer the given [IngressTimeTuplePtr](#page-166-6) to the produced MetaDataItem TIMETUPLE\_-

**–** add a pointer of the produced MetaDataItem to the PduInfoPtr of the

• store a mapping of the given [RxHandleId](#page-166-7) with the PDU-ID of the used

• call LSduR\_EthIfRxIndication with created PduInfoPtr and RxPduId of

<span id="page-39-0"></span>**[SWS\_EthIf\_00664] Reception handling with floating [EthIfFrameRxPool](#page-224-1)s**

where at least one [EthIfFrameRxPdu](#page-225-1) is in state PDU\_AVAILABLE

• the given [FrameType](#page-166-3) match to [EthIfFrameType](#page-223-0) of a configured

• the matching [EthIfFrameConfig](#page-222-2) has an [EthIfFrameRxPool](#page-224-1) configured,

• the [EthIfFrameRxPool](#page-224-1) is not assigned to an specific [EthIfController](#page-217-1), i.e.

• the VLAN-ID of the received Ethernet frame match to the [EthIfVlanId](#page-220-0) of an

• set the RxPduId to the PDU-ID of the PDU, which is referenced by the

• transfer the given [DataPtr](#page-166-4) and [DataLen](#page-166-5) to the PduInfoPtr of the used

• if MetaDataItem TIMETUPLE\_TYPE\_PTR is configured at the used PDU, which

**–** produce MetaDataItem TIMETUPLE\_TYPE\_PTR and transfer the given [IngressTimeTuplePtr](#page-166-6) to the produced MetaDataItem TIMETUPLE\_-

**–** add a pointer of the produced MetaDataItem to the PduInfoPtr of the

40 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

dIf [EthIf\\_RxIndication](#page-166-2) is called and the following conditions are true:

TYPE\_PTR

[EthIfFrameRxPdu](#page-225-1)

*Status:* DRAFT

[EthIfFrameConfig](#page-222-2)

[EthIfFrameRxPdu](#page-225-1)

[EthIfFrameRxPdu](#page-225-1)

TYPE\_PTR

configured [EthIfController](#page-217-1)

then the EthIf shall perform the following actions:

is referenced by the [EthIfFrameRxPdu](#page-225-1):

used [EthIfFrameRxPdu](#page-225-1)

• set the [EthIfFrameRxPdu](#page-225-1) to state PDU\_IN\_USE

c

the used [EthIfFrameRxPdu](#page-225-1)

used [EthIfFrameRxPdu](#page-225-1)

• set the [EthIfFrameRxPdu](#page-225-1) to state PDU\_IN\_USE

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386](#page-20-1)

[EthIfFrameRxControllerRef](#page-224-2) is not configured

• store a mapping of the given [RxHandleId](#page-166-7) with the PDU-ID of the used

• call LSduR\_EthIfRxIndication with created PduInfoPtr and RxPduId of

dIf [EthIf\\_RxIndication](#page-166-2) is called, then the EthIf shall first try to find a matching [EthIfFrameRxPdu](#page-225-1) from an fixed [EthIfFrameRxPool](#page-224-1) and second from an floating [EthIfFrameRxPool](#page-224-1). If no matching [EthIfFrameRxPdu](#page-225-1) is available, then the pro-

<span id="page-40-0"></span>**[SWS\_EthIf\_00638] Error handling for aborted reception indication process**

dIf a reception indication processing is aborted, then EthIf shall call Eth\_Re-

<span id="page-40-1"></span>**[SWS\_EthIf\_00639] Recpetion handling for PDUs with KeepLocalPduBuffer set**

dIf LSduR\_EthIfRxIndication returns and the used PDU-ID refer to a global PDU which has KeepLocalPduBuffer set to FALSE, then the EthIf shall perform the fol-

• remove the mapping between the [RxHandleId](#page-166-7) and the PDU-ID of the used

• call Eth\_ReleaseRxBuffer with RxHandleId mapped to the given [RxPduId](#page-89-3)

<span id="page-40-2"></span>**[SWS\_EthIf\_00640] Recpetion handling for PDUs with KeepLocalPduBuffer set**

dIf LSduR\_EthIfRxIndication returns and the used PDU-ID refer to a global PDU which has KeepLocalPduBuffer set to TRUE, then the EthIf shall keep the local

41 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

• set the affected [EthIfFrameRxPdu](#page-225-1) to state PDU\_AVAILABLE

[EthIfFrameRxPdu](#page-225-1)

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

[EthIfFrameRxPdu](#page-225-1)

*Status:* DRAFT

**to FALSE**

lowing actions:

c

**to TRUE**

c

the used [EthIfFrameRxPdu](#page-225-1)

<span id="page-40-3"></span>**[SWS\_EthIf\_00665] Abort of reception indication process**

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386](#page-20-1)

cessing of the reception indication shall be aborted.c

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386](#page-20-1)

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386](#page-20-1)

• release the local buffer produced for this PDU

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386](#page-20-1)

leaseRxBuffer with the given RxHandleId.c

buffer and the state of the used PDU, until [EthIf\\_ReleaseRxBuffer](#page-89-2) for the used

• the given [PduId](#page-89-3) refer to a PDU-ID, where a mapping is stored to a corresponding

then the EthIf shall perform the following actions. Otherwise the function shall return

• remove the mapping between the [RxHandleId](#page-166-7) and the PDU-ID of the used

• call Eth\_ReleaseRxBuffer with RxHandleId mapped to the given [RxPduId](#page-89-3)

• [EthIf\\_ReleaseRxBuffer](#page-89-2) could be called by the upper layer in context of the

• Eth\_ReleaseRxBuffer could be called by the EthIf in context of the [EthIf\\_-](#page-166-2)

If EthIf is requested via a call of [EthIf\\_Transmit](#page-79-6) to transmit a PDU, then EthIf need to check the availability of [EthIfFrameTxPdu](#page-229-1) addressed with the given [TxPduId](#page-79-4). For an available [EthIfFrameTxPdu](#page-229-1), EthIf transform the given [PduInfoPtr](#page-79-5) together with the given meta data to a frame-based API call towards the Eth driver. Whereat, the EthIf module need to consider the data provision of the upper layer. The EthIf module support transmission requests with "indirect data provision" and with "direct

• Indirect data provision: If [EthIf\\_Transmit](#page-79-6) is called with PduInfoPtr.SduDataPtr set to NULL\_PTR, then the EthIf allocate a queue element at an egress queue with a call to Eth\_ProvideTxBuffer, call the TriggerTransmit function from the upper layer via LSduR\_EthIfTriggerTransmit and call

42 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-41-1"></span>**[SWS\_EthIf\_00641] Handling if [EthIf\\_ReleaseRxBuffer](#page-89-2) is called**

• set the affected [EthIfFrameRxPdu](#page-225-1) to state PDU\_AVAILABLE

dIf [EthIf\\_ReleaseRxBuffer](#page-89-2) is called and the following conditions are true:

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386](#page-20-1)

• the [EthIfFrameRxPdu](#page-225-1) is in state PDU\_IN\_USE

• release the local buffer produced for this PDU

PDU-ID is called.c

*Status:* DRAFT

[EthIfFrameRxPdu](#page-225-1)

[RxIndication](#page-166-2)

<span id="page-41-0"></span>**7.1.12.2 Transmission**

data provision":

LSduR\_EthIfRxIndication

[RxHandleId](#page-166-7)

with E\_NOT\_OK:

c

Note:

afterwards Eth\_Transmit to trigger the transmission of the data stored in the

• direct data provision: If [EthIf\\_Transmit](#page-79-6) is called with PduInfoPtr.SduDataPtr set to data pointer, then the EthIf prepare the data and forward the call directly to the Eth driver via a call of Eth\_ImmediateTransmit

<span id="page-42-1"></span>**[SWS\_EthIf\_00670] Evaluation of transmission request with direct data provision**

dIf [EthIf\\_Transmit](#page-79-6) is called with PduInfoPtr.SduDataPtr set to a data pointer, then the EthIf shall proceed with an deferred forwarding, if the following conditions are

• the given [TxPduId](#page-79-4) match to a [EthIfFrameTxPduId](#page-230-1) aggregated by a

• the [EthIfFrameTxPdu](#page-229-1)s of this [EthIfFrameTxPool](#page-227-1) have KeepLocalP-

• the affected [EthIfController](#page-217-1) refer to an [EthIfPhysController](#page-231-0) that references an EthCtrlConfig at the Eth driver that have EthCtrlEnableE-

<span id="page-42-0"></span>**[SWS\_EthIf\_00666] Transmission request with direct data provision and immedi-**

dIf EthIf qualified an immediate forwarding (see [\[SWS\\_EthIf\\_00670\]](#page-42-1)) for a transmission

• the given [TxPduId](#page-79-4) match to a [EthIfFrameTxPduId](#page-230-1) aggregated by a

• the referenced PDU of the matching [EthIfFrameTxPduId](#page-230-1) is in state PDU\_-

• set the CtrlIdx parameter to the corresponding [EthIfPhysController](#page-231-0)

• set the TxHandleId parameter to the matching [EthIfFrameTxPduId](#page-230-1) of the

43 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

then the EthIf shall perform the following actions as preparation for a call of Eth\_-

ImmediateTransmit. Otherwise the function shall return with E\_NOT\_OK:

allocated egress queue element.

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386](#page-20-1)

true. Otherwise the EthIf shall proceed with an immediate forwarding:

[EthIfFrameTxPdu](#page-229-1) of a configured [EthIfFrameTxPool](#page-227-1)

gressHardwareSupportedDataTransfer set to TRUE

request with direct data provision and the following conditions are true:

[EthIfFrameTxPdu](#page-229-1) of a configured [EthIfFrameTxPool](#page-227-1)

which belongs to the referencing [EthIfController](#page-217-1)

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386](#page-20-1)

*Status:* DRAFT

duBuffer set to FALSE

*Status:* DRAFT

AVAILABLE

used [EthIfFrameTxPdu](#page-229-1)

c

**ate forwarding**

• set priority to either configured value of [EthIfFrameTxPriority](#page-228-0) of the corresponding [EthIfFrameTxPool](#page-227-1), if available, otherwise to the priority from

• create a list-element-struct of type ListElemStructType according to [\[SWS\\_EthIf\\_00667\]](#page-43-0) and set the HeaderListPtr parameter to the address of

• set the PayloadPtr to the SduDataPtr given with the received [PduInfoPtr](#page-79-5) and the PayloadLength to the SduLength given with the received [PduIn-](#page-79-5)

• call Eth\_ImmediateTransmit with CtrlIdx, TxHandleId, priority, HeaderListPtr, PayloadPtr and PayloadLength set to values as de-

<span id="page-43-0"></span>**[SWS\_EthIf\_00667] Creation of a list-element-struct of type ListElemStruct-**

dIf EthIf has to create a list-element-struct of type ListElemStructType due to a transmission request with direct data provision and the given [TxPduId](#page-79-4) match to [EthIfFrameTxPduId](#page-230-1) which reference a PDU that has MetaDataItemType ETH-ERNET\_MAC\_64 configured, then EthIf shall consider the following points to create a

• consume destination MAC address from the MetaDataItem ETHERNET\_MAC\_-

• derive the source MAC address from the EthCtrl which corresponds to the [EthIfPhysController](#page-231-0) that is referenced by the [EthIfController](#page-217-1) that be-

• use the [EthIfFrameType](#page-223-0) of the [EthIfFrameConfig](#page-222-2) which aggregates the

• derive the VLAN-ID of the [EthIfController](#page-217-1) which is referenced by the

• use either the configured priority value of [EthIfFrameTxPriority](#page-228-0) of [EthIfFrameTxPool](#page-227-1) which aggregates the used [EthIfFrameTxPdu](#page-229-1), if avail-

able, otherwise the priority of the configured MetaDataItem PRIORITY\_8

44 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

• create an Ethernet header according the [\[19,](#page-16-2) IEEE 802.3 Std 2022] (Dst-MacAdr;SrcMacAdr;QTag;EtherType) and use the pointer to the constructed header for DataPtr and length of the Ethernet header for DataLength of the

[EthIfFrameTxPool](#page-227-1) that refers to the used [EthIfFrameTxPdu](#page-229-1)

[EthIfFrameTxPool](#page-227-1) of the used [EthIfFrameTxPdu](#page-229-1)

the configured MetaDataItem PRIORITY\_8

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386](#page-20-1)

list-element-struct of type ListElemStructType:

longs to the respective [EthIfFrameTxPool](#page-227-1)

create a list-element-struct

the created list-element-struct

scribed by the previous steps

*Status:* DRAFT

[foPtr](#page-79-5)

c

**Type**

64

• If the referenced PDU has MetaDataItemType LISTELEM\_PTR configured, then consume the HeaderListPtr from MetaDataItem LISTELEM\_PTR and set NextListElemPtr of the created list-element-struct to the address of the consumed HeaderListPtr. Otherwise set NextListElemPtr of the created

<span id="page-44-0"></span>**[SWS\_EthIf\_00671] Transmission request with direct data provision and deferred**

dIf EthIf qualified a deferred forwarding (see [\[SWS\\_EthIf\\_00670\]](#page-42-1)) for a transmission

• the given [TxPduId](#page-79-4) match to a [EthIfFrameTxPduId](#page-230-1) aggregated by a

• the referenced PDU of the matching [EthIfFrameTxPduId](#page-230-1) is in state PDU\_-

then the EthIf shall perform the following actions. Otherwise the function shall return

• mark the transmission request as direct data provision with deferred forwarding

• proceed with preparation for a call of Eth\_ProvideTxBuffer according to

<span id="page-44-1"></span>**[SWS\_EthIf\_00677] Return of Eth\_ProvideTxBuffer for transmission request**

dIf Eth\_ProvideTxBuffer returns with E\_OK for transmission request with direct data provision and deferred forwarding, then EthIf shall perform the following actions, otherwise release all resources prepared for this call (see [\[SWS\\_EthIf\\_00672\]](#page-46-0)) and

• if affected [EthIfController](#page-217-1) has [EthIfVlanId](#page-220-0) configured, then store the following frame attributes at the beginning of the provided BufPtr: priority (VLANpriority) determined within the preparation for call of Eth\_ProvideTxBuffer (see [\[SWS\\_EthIf\\_00672\]](#page-46-0)), CFI (always 0), VID (configured [EthIfVlanId](#page-220-0)) and

• copy data provided via PduInfoPtr.SduDataPtr with PduInfoPtr.SduDataLength to next position after the previous added frame

45 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

the configured [EthIfFrameType](#page-223-0) associated with [EthIfFrameTxPdu](#page-229-1)

list-element-struct to NULL\_PTR.

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386](#page-20-1)

**with direct data provision and deferred forwarding**

return the [EthIf\\_Transmit](#page-79-6) call with E\_NOT\_OK:

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386](#page-20-1)

request with direct data provision and the following conditions are true:

[EthIfFrameTxPdu](#page-229-1) of a configured [EthIfFrameTxPool](#page-227-1)

*Status:* DRAFT

AVAILABLE

[\[SWS\\_EthIf\\_00672\]](#page-46-0)

*Status:* DRAFT

attributes

with E\_NOT\_OK:

c

c

**forwarding**

**–** set the CtrlIdx parameter to the corresponding [EthIfPhysController](#page-231-0) which belongs to the referencing [EthIfController](#page-217-1) of the corresponding

**–** set FrameType to configured [EthIfFrameType](#page-223-0) associated with

**–** set LenByte to total length of bytes written to the provided buffer addressed

**–** set PhysAddrPtr to location where the MAC destination address associated with [EthIfFrameTxPdu](#page-229-1) (see [\[SWS\\_EthIf\\_00672\]](#page-46-0)) is available

**–** call Eth\_Transmit with CtrlIdx, BufIdx, FrameType, TxConfirmation, LenByte, PhysAddrPtr with values determined by previous steps

<span id="page-45-1"></span>**[SWS\_EthIf\_00678] Eth\_Transmit return E\_NOT\_OK for transmission request**

dIf Eth\_Transmit returns with E\_NOT\_OK from a transmission request with direct data provision and deferred forwarding, then EthIf shall return the [EthIf\\_Transmit](#page-79-6)

dIf [EthIf\\_Transmit](#page-79-6) is called with PduInfoPtr.SduDataPtr set to NULL\_PTR and

• the given [TxPduId](#page-79-4) match to a [EthIfFrameTxPduId](#page-230-1) aggregated by a

• the referenced PDU of the matching [EthIfFrameTxPduId](#page-230-1) is in state PDU\_-

then the EthIf shall perform the following actions. Otherwise the function shall return

46 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-45-0"></span>**[SWS\_EthIf\_00676] Transmission request with indirect data provision**

[EthIfFrameTxPdu](#page-229-1) of a configured [EthIfFrameTxPool](#page-227-1)

• mark the transmission request as indirect data provision

**–** set BufIdx which is assigned to this transmission request

• prepare a call of Eth\_Transmit:

[EthIfFrameTxPdu](#page-229-1)

[EthIfFrameTxPdu](#page-229-1)

via BufPtr

*Status:* DRAFT

*Status:* DRAFT

the following conditions are true:

AVAILABLE

with E\_NOT\_OK:

with E\_NOT\_OKc

c

**–** set TxConfirmation to TRUE

**with direct data provision and deferred forwarding**

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386](#page-20-1)

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386](#page-20-1)

• proceed with preparation for a call of Eth\_ProvideTxBuffer according to

dIf EthIf is requested to perform a preparation for a call of Eth\_ProvideTxBuffer,

• set the CtrlIdx parameter to the corresponding [EthIfPhysController](#page-231-0)

• set priority to either configured value of [EthIfFrameTxPriority](#page-228-0) of the corresponding [EthIfFrameTxPool](#page-227-1), if available, otherwise to the priority from

• allocate buffer of type Eth\_BufIdxType and set the BufIdxPtr to the allocated

**–** destination MAC address from the MetaDataItem ETHERNET\_MAC\_64

• allocate buffer for the inout-paramter LenBytePtr and set the value to PduInfoPtr.SduDataLength, if the affected [EthIfController](#page-217-1) has no [EthIfVlanId](#page-220-0) configured or [EthIfVlanId](#page-220-0) is set 0. Otherwise set the value

• create a mapping of [EthIfFrameTxPdu](#page-229-1), allocated buffer and consumed meta

• call Eth\_ProvideTxBuffer with CtrlIdx, priority, BufPtr and

<span id="page-46-1"></span>**[SWS\_EthIf\_00673] Return of Eth\_ProvideTxBuffer for transmission request**

dIf Eth\_ProvideTxBuffer returns with E\_OK for transmission request with indirect data provision, then EthIf shall perform the following actions as preparation for a call of LSduR\_EthIfTriggerTransmit, otherwise release all resources prepared for this

47 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**–** time tuple from the MetaDataItem TIMETUPLE\_TYPE\_PTR

to PduInfoPtr.SduDataLength + 4 as desired length

LenBytePtr set to values as described by the previous steps

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386](#page-20-1)

<span id="page-46-0"></span>**[SWS\_EthIf\_00672] Preparation for call Eth\_ProvideTxBuffer**

which belongs to the referencing [EthIfController](#page-217-1)

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386](#page-20-1)

the configured MetaDataItem PRIORITY\_8

• consume MetaDataItem, if configured:

• allocate buffer for out-parameter BufPtr

[\[SWS\\_EthIf\\_00672\]](#page-46-0)

*Status:* DRAFT

buffer

data

**with indirect data provision** *Status:* DRAFT

c

the following points shall be considered:

c

call (see [\[SWS\\_EthIf\\_00672\]](#page-46-0)) and call LSduR\_EthIfTxConfirmation with TxPduId set to the corresponding [EthIfFrameTxPdu](#page-229-1) and result set to E\_NOT\_OK:

the configured [EthIfFrameType](#page-223-0) associated with [EthIfFrameTxPdu](#page-229-1)

• if affected [EthIfController](#page-217-1) has [EthIfVlanId](#page-220-0) configured, then store the following frame attributes at the beginning of the provided BufPtr: priority (VLANpriority) determined within the preparation for call of Eth\_ProvideTxBuffer (see [\[SWS\\_EthIf\\_00672\]](#page-46-0)), CFI (always 0), VID (configured [EthIfVlanId](#page-220-0)) and

• if affected [EthIfController](#page-217-1) has [EthIfVlanId](#page-220-0) configured, then set PduInfoPtr.SduDataLength to value of LenBytePtr - 4, otherwise set value to

• if affected [EthIfController](#page-217-1) has [EthIfVlanId](#page-220-0) configured, set PduInfoPtr.SduDataPtr to BufPtr + offset of 4, otherwise set PduIn-

• assign the egress buffer idenitifier provided via BufIdxPtr to this transmission request identified with [EthIfFrameTxPduId](#page-230-1) of the corresponding [EthIfFram-](#page-229-1)

• call LSduR\_EthIfTriggerTransmit with TxPduId set to the corresponding [EthIfFrameTxPdu](#page-229-1) and PduInfoPtr with values of the previous steps

<span id="page-47-0"></span>**[SWS\_EthIf\_00674] Return of LSduR\_EthIfTriggerTransmit for transmission**

dIf LSduR\_EthIfTriggerTransmit returns with E\_OK from a transmission request with indirect data provision, then EthIf shall perform the following actions as preparation for a call of Eth\_Transmit, otherwise release all resources prepared for this call (see [\[SWS\\_EthIf\\_00673\]](#page-46-1)) and call LSduR\_EthIfTxConfirmation with TxPduId set to

• set the CtrlIdx parameter to the corresponding [EthIfPhysController](#page-231-0) which belongs to the referencing [EthIfController](#page-217-1) of the corresponding

• set BufIdx which is assigned to this transmission request (see

• set FrameType to configured [EthIfFrameType](#page-223-0) associated with [EthIfFram-](#page-229-1)

48 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

PduInfoPtr.SduDataLength to LenBytePtr as output granted length

foPtr.SduDataPtr to BufPtr

**request with indirect data provision**

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386](#page-20-1)

the corresponding [EthIfFrameTxPdu](#page-229-1) and result set E\_NOT\_OK:

*Status:* DRAFT

[EthIfFrameTxPdu](#page-229-1)

[\[SWS\\_EthIf\\_00673\]](#page-46-1))

• set TxConfirmation to TRUE

[eTxPdu](#page-229-1)

[eTxPdu](#page-229-1)

c

• set LenByte to accumulated length returned via PduInfoPtr.SduDataLength and length of stored frame attributes prepared

• set PhysAddrPtr to location where the MAC destination address associated

• call Eth\_Transmit with CtrlIdx, BufIdx, FrameType, TxConfirmation,

<span id="page-48-3"></span>**[SWS\_EthIf\_00675] Eth\_Transmit return E\_NOT\_OK for transmission request**

dIf Eth\_Transmit returns with E\_NOT\_OK from a transmission request with indirect data provision, then EthIf shall call LSduR\_EthIfTxConfirmation with TxPduId

<span id="page-48-1"></span>**[SWS\_EthIf\_00600] Finalization of transmission request with direct or indirect**

dIf Eth\_ImmediateTransmit or Eth\_Transmit returns with E\_OK and the used PDU-ID refer to a global PDU which has KeepLocalPduBuffer set to TRUE, then the EthIf shall keep the local buffer and the state of the used PDU, until [EthIf\\_-](#page-167-4) [TxConfirmation](#page-167-4) for the used PDU-ID is called. In all other cases, where EthIf calls Eth\_ImmediateTransmit or Eth\_Transmit, the buffer for local produced data of

set to the corresponding [EthIfFrameTxPdu](#page-229-1) and result set E\_NOT\_OKc

for a call of Eth\_ProvideTxBuffer (see [\[SWS\\_EthIf\\_00673\]](#page-46-1))

with [EthIfFrameTxPdu](#page-229-1) (see [\[SWS\\_EthIf\\_00672\]](#page-46-0)) is available

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386](#page-20-1)

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386](#page-20-1)

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386](#page-20-1)

dIf [EthIf\\_TxConfirmation](#page-167-4) is called and the following conditions are true:

• the affected [EthIfFrameTxPdu](#page-229-1) is in state PDU\_IN\_USE

• the given [BufIdx](#page-167-5) and [CtrlIdx](#page-167-6) refer to a [EthIfFrameTxPdu](#page-229-1) (given in previous call of Eth\_ImmediateTransmit as TxHandleId or given with previous call

49 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

c

**with indirect data provision** *Status:* DRAFT

*Status:* DRAFT

the affected PDU shall be released.c

<span id="page-48-0"></span>**7.1.12.3 Transmission confirmation**

of Eth\_Transmit as BufIdx

**data provision**

<span id="page-48-2"></span>**[SWS\_EthIf\_00644]**

*Status:* DRAFT

LenByte, PhysAddrPtr with values determined by previous steps

then the EthIf shall perform the following action, otherwise abort transmission process-

• call LSduR\_EthIfTxConfirmation with TxPduId set to PDU-ID referenced

<span id="page-49-3"></span>**[SWS\_EthIf\_00115] Polling mode to trigger transmission confirmation** dIn each call of [EthIf\\_MainFunctionTx](#page-174-2) the component shall call <EthDrv>\_TxConfirma-

Note: The Ethernet Interface expects that each Ethernet Controller Driver issues confirmations for all transmitted frames using the call-back function [EthIf\\_TxConfir-](#page-167-4)

The EthIf module has to maintain the usage-state of PDUs from the according PDU-

Note: The definition of PDU\_IN\_USE or PDU\_AVAILABLE represents only the functional behavior, but not the implementation, since the state of a PDU is kept locally and is not propagated to other modules. Therefore, no type definition for the PDU state is

dThe EthIf module shall maintain for each PDU of all configured [EthIfFrameRxPdus](#page-225-1) and [EthIfFrameTxPdus](#page-229-1) two states: state PDU\_AVAILABLE and state PDU\_IN\_USEc

dIf the EthIf module is requested to transmit data or is indicated to receive data, or if transmission confirmation or release reception buffer is indicated, then the EthIf module

• If the PDU of the given PDU-ID is in state PDU\_AVAILABLE and requested to be transmitted or indicated to be received, then the EthIf module shall set the state of this PDU to PDU\_IN\_USE. Otherwise the EthIf module shall abort further

50 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

pool. Therefore PDUs have two states PDU\_IN\_USE or PDU\_AVAILABLE.

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386](#page-20-1)

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386](#page-20-1)

shall check the state of the PDU according the given PDU-ID:

• set the affected PDU of [EthIfFrameTxPdu](#page-229-1) to state PDU\_AVAILABLE

ing and return:

c

[mation](#page-167-4).

specified.

<span id="page-49-1"></span>**[SWS\_EthIf\_00645]**

<span id="page-49-2"></span>**[SWS\_EthIf\_00646]**

*Status:* DRAFT

*Status:* DRAFT

[EthIfFrameTxPdu](#page-229-1)

tion for all Ethernet Controller Drivers.c

<span id="page-49-0"></span>**7.1.12.4 State handling of PDUs**

handling, report a runtime error [ETHIF\\_E\\_PDU\\_STATE\\_TRANSITION\\_FAILED](#page-62-4)

• If the PDU of the given PDU-ID is in state PDU\_IN\_USE and transmission confirmation or release reception buffer is indicated, then the EthIf module shall set the state of this PDU to PDU\_AVAILABLE. Otherwise the EthIf module shall abort further handling, report an runtime error [ETHIF\\_E\\_PDU\\_STATE\\_TRANSITION\\_-](#page-62-4)

dIf the EthIf module is requested to transmit data and the function call Eth\_ImmediateTransmit or Eth\_Transmit returns with E\_NOT\_OK, then the IEEE1722Tp

The EthIf module uses meta data as specified in [\[6,](#page-15-7) CP-SWS-BSWGeneral]. Meta data are addressed with the MetaDataPtr, which is part of the PduInfoPtr. Basically, the EthIf module act as intermediate layer to transfer provided (frame-based) data from the Ethernet driver to the upper layer as PDUs, and to transfer PDUs from the upper layer communication stack to Ethernet driver as frame-related API call. In both directions the EthIf module need to translate between the frame-based approach and the PDUbased approach and vice versa. The following communication scenarios have to be

• UpperLayer-To-LowerLayer-TxData: upper layer (e.g. IEEE1722Tp) data trans-

• LowerLayer-To-UpperLayer-RxData: EthIf reception indication of Ethernet frame, transformation of data PDU-based approach and forwarding of data to upper layer

This sub chapter describe the expected meta data types, which are produces or con-

51 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

and, if possible return with E\_NOT\_OK.

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386](#page-20-1)

mission via the LSduR module to EthIf

(e.g. IEEE1722Tp) via LSduR

**7.1.12.5.1 Meta data types**

sumed by EthIf.

module shall set the state of the affected PDU to PDU\_AVAILABLE.c

[FAILED](#page-62-4) and return.

*Status:* DRAFT

<span id="page-50-0"></span>**7.1.12.5 Meta data handling**

<span id="page-50-1"></span>**[SWS\_EthIf\_00647]**

considered:

c

<span id="page-51-1"></span>**[SWS\_EthIf\_CONSTR\_00002]**

MetaDataItemType configured than:

• TIMETUPLE\_TYPE\_PTR

• ETHERNET\_MAC\_64

<span id="page-51-2"></span>**[SWS\_EthIf\_CONSTR\_00003]**

• ETHERNET\_MAC\_64

• TIMETUPLE\_TYPE\_PTR

<span id="page-51-0"></span>**7.1.12.6 Ingress queue handling**

• PRIORITY\_8

• LISTELEM\_PTR

• VLAN\_16

approaches:

ingress queue:

MetaDataItemType configured than:

• BROADCAST\_8

*Status:* DRAFT

c

c

dA PDU which refer to an [EthIfFrameRxPdu](#page-225-1), shall have no other MetaDataItem of

dA PDU which refer to an [EthIfFrameTxPdu](#page-229-1), shall have no other MetaDataItem of

The Ethernet interface module support different approaches for ingress queue handling. Ingress queue handlng higly depends on the configured ingress queue processing in context of the Ethernet driver. The Ethernet driver support the following

• all ingress queues of an specific Ethernet controller are handled in interrupt mode

• all ingress queues of an specific Ethernet controller are handled in polling mode

• specific ingress queue of an specific Ethernet controller handled in interrupt mode

The polling mode need to destinguish which function is reponsible for polling a specific

1. If an [EthIfPhysController](#page-231-0) reference multiple ingress queues via [EthIf-](#page-234-1)[PhysCtrlRxMainFunctionIngressQueueProcessing](#page-234-1), then the referenced

52 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

and the remaing ingress queues in polling mode

*Status:* DRAFT

queues handled in a specific [EthIf\\_MainFunctionRx\\_<IngressQueuePro-](#page-174-3)

2. If the corresponding EthController of an [EthIfPhysController](#page-231-0) have ingress queues configured with an EthCtrlConfigIngressQueueHandlerFunction, then this ingress queue is handled within an specific ingress queue handler function. The scheduling of this function is integration specific (e.g. scheduled by

3. All ingress queues which have no specific ingress queue handler function config-

The Ethernet driver support to handle specific ingress queues in interrput mode A [EthIfPhysController](#page-231-0)could configure multiple Rx mainfunctions to handle specific ingress queues by using [EthIfPhysCtrlRxMainFunctionIngressQueue-](#page-234-1)[Processing](#page-234-1). A [EthIfPhysCtrlRxMainFunctionIngressQueueProcessing](#page-234-1) could reference one ingress queue via [EthIfCanXLCtrlRxIngressFifoRef](#page-235-0) or [EthIfPhysCtrlRxIngressQueueRef](#page-236-0). Along with this reference a specific main function is generated (see [EthIf\\_MainFunctionRx\\_<IngressQueueProcessing](#page-174-3)

dIf a [EthIfPhysController](#page-231-0) have [EthIfPhysCtrlRxMainFunction-](#page-234-1)[IngressQueueProcessing](#page-234-1) configured and reference ingress queues via [EthIfPhysCtrlRxIngressQueueRef](#page-236-0) or [EthIfCanXLCtrlRxIngressFi](#page-235-0)[foRef](#page-235-0), then the configuration shall be qualified as valid, if the referenced ingress queues have neither EthCtrlConfigIngressQueueHandlerFunction nor

dIf a [EthIfPhysController](#page-231-0) have [EthIfPhysCtrlRxMainFunction-](#page-234-1)[IngressQueueProcessing](#page-234-1) configured, then the referenced ingress queues via [EthIfPhysCtrlRxIngressQueueRef](#page-236-0) or [EthIfCanXLCtrlRxIngress-](#page-235-0)[FifoRef](#page-235-0) shall be handled by the corresponding [EthIf\\_MainFunctionRx\\_](#page-174-3)

The generic [EthIf\\_MainFunctionRx](#page-173-3) could perform a polling for all ingress queues, which are not handled by other ingress handler functions. Other ingress queue handler functions could be provided by the EthIf or by the Eth driver. The existence of other handler functions influences the ingress queue handling of [EthIf\\_MainFunctionRx](#page-173-3).

53 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

ured, are handled in the context of the [EthIf\\_MainFunctionRx](#page-173-3)

[ShortName>](#page-174-3)), where the ingress queue handler is implemented.

EthCtrlEnableIngressQueueInterrupt set to TRUE configuredc

[cessing ShortName>](#page-174-3)

<span id="page-52-0"></span>**[SWS\_EthIf\_CONSTR\_00004]**

<span id="page-52-1"></span>**[SWS\_EthIf\_CONSTR\_00005]**

[<IngressQueueProcessing ShortName>](#page-174-3)c

*Status:* DRAFT

*Status:* DRAFT

an CDD or mapped to an Os task)

<span id="page-53-2"></span>**[SWS\_EthIf\_00648]**

tions apply:

c

*Status:* DRAFT

<span id="page-53-0"></span>**7.1.13 Global Time support**

ification of Ethernet Switch Driver].

<span id="page-53-1"></span>**7.1.14 Wireless Ethernet Support**

upper module and the controller/transceiver.

• [EthIf\\_GetBufWRxParams](#page-155-2)

• [EthIf\\_GetBufWTxParams](#page-156-1)

• [EthIf\\_SetBufWTxParams](#page-157-1)

• [EthIf\\_SetRadioParams](#page-158-1)

wireless radio's channel by:

eters by the APIs:

*Upstream requirements:* [SRS\\_Eth\\_00170](#page-21-1)

gressQueueInterrupt set to FALSE

gressQueueHandlerFunction configured

dIf EthIf has [EthIfEnableRxInterrupt](#page-203-0) is set to FALSE, then the [EthIf\\_Main-](#page-173-3)[FunctionRx](#page-173-3) shall perform the polling for ingress queues where all following condi-

• an ingress queue is neither referenced by [EthIfPhysCtrlRxIn-](#page-236-0)

• an ingress queue at the Ethernet driver has EthCtrlEnableIn-

• an ingress queue at the Ethernet driver has no EthCtrlConfigIn-

For more details regarding time measurement with Switches, please refer to [\[20,](#page-16-3) Spec-

**[SWS\_EthIf\_00340]** dThe Ethernet Interface shall support Wireless Ethernet specific

The Wireless functions are divided in controller and transceiver specific functionality. Mainly, transmission and reception parameters are being exchanged with the EthIf

The controller is being called only for buffer specific transmission and reception param-

The Transceiver is being called for general configuration of the wireless radio and the

54 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

functionality, depending on the parameter EthIfEnableWEthApi.c

[gressQueueRef](#page-236-0) nor by [EthIfCanXLCtrlRxIngressFifoRef](#page-235-0)

• [EthIf\\_SetChanRxParams](#page-159-1)

• [EthIf\\_SetChanTxParams](#page-160-1)

• [EthIf\\_GetChanRxParams](#page-161-1)

<span id="page-54-0"></span>**7.1.15 Cellular V2X Support**

the parameter EthIfEnableCV2xApic

and reception parameters by the APIs:

the Cellular V2X radio's channel by:

<span id="page-54-1"></span>**7.1.16 MACsec support**

*Status:* DRAFT

<span id="page-54-2"></span>**[SWS\_EthIf\_00560]**

[\[23\]](#page-16-6).c

• [EthIf\\_GetBufCV2xPC5RxParams](#page-162-1)

• [EthIf\\_GetBufCV2xPC5TxParams](#page-163-1)

• [EthIf\\_SetBufCV2xPC5TxParams](#page-164-1)

• [EthIf\\_GetChanCV2xPC5TxParams](#page-165-2)

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00001](#page-19-1)

They are defined within the controller specification [\[22\]](#page-16-5).

<span id="page-54-3"></span>**[SWS\_EthIf\_00520]**

*Status:* DRAFT

The parameter values are requested or transmitted by unique parameter identifiers.

dThe Ethernet Interface shall support Cellular V2X specific functionality, depending on

Transmission and reception parameters are being exchanged with the EthIf upper module and the controller. The controller is being called only for buffer specific transmission

The controller is being called for general configuration of the Cellular V2X radio and

The parameter values are requested or transmitted by unique parameter identifiers.

dThe Ethernet Interface shall support MACsec as a SW implementation as specified in

55 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

They are defined within the controller and transceiver specification [\[16\]](#page-15-17) [\[21\]](#page-16-4).

<span id="page-55-0"></span>**[SWS\_EthIf\_00561]**

are MACsec protected.c

<span id="page-55-1"></span>**[SWS\_EthIf\_00562]**

<span id="page-55-2"></span>**[SWS\_EthIf\_00563]**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

figuration time of the Ports.c

*Status:* DRAFT

<span id="page-55-3"></span>**[SWS\_EthIf\_00564]**

<span id="page-55-4"></span>**[SWS\_EthIf\_00565]**

*Status:* DRAFT

c

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00004](#page-19-2)

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00004](#page-19-2)

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00007](#page-19-3)

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00009](#page-19-4)

• Unsuccessful MKA sequence per peer.

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00010](#page-19-5)

MACsec Entity to use (per SW or HW i.e., offloaded).c

dThe Ethernet Interface shall support configuring which Ethernet Interface Controllers

dThe Ethernet Interface shall support configuring per Ethernet Interface Controller the

**Note:** This is included per configuration with the parameter [EthIfMacSecSupport](#page-219-0).

dThe MACsec Entity per SW of the Ethernet Interface shall provide a mechanism to configure rules to bypass MACsec for incoming and outgoing traffic based on Ether-Type and/or VLAN-ID. All traffic not configured as bypassed traffic shall be processed by the MACsec entity or dropped. This configuration shall be supported at initial con-

dThe MACsec entity per SW of the Ethernet Interface shall support status counters for

dThe MACsec entity per SW of the Ethernet Interface shall support "Integrity only" as

56 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

the following information, which may be attached to IDSM functionality:

• Dropped frames because of incorrect ICV per port.

• Additionally, all the port statistics required by [\[23\]](#page-16-6).

well as "Integrity with Confidentiality" for all supported ciphers.c

<span id="page-56-0"></span>**[SWS\_EthIf\_00566]**

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00011](#page-19-6)

• TAG Control Information (TCI)

• Association Number (AN)

• Short Length (SL)

<span id="page-56-4"></span>**[SWS\_EthIf\_00567]**

as defined in [\[23\]](#page-16-6).c

<span id="page-56-1"></span>**[SWS\_EthIf\_00568]**

<span id="page-56-2"></span>**[SWS\_EthIf\_00569]**

<span id="page-56-3"></span>**[SWS\_EthIf\_00570]**

c

• Packet Number (PN)

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

(SecTAG) as defined in [\[23\]](#page-16-6). The SecTAG shall convey:

• Secure Channel Identifier (SCI) - Optional

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00012](#page-19-7)

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00011](#page-19-6)

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00011](#page-19-6)

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00011](#page-19-6)

dThe MACsec entity per SW of the Ethernet Interface shall support MAC Security TAG

dThe MACsec entity per SW of the Ethernet Interface shall support MACsec EtherType

dThe MACsec entity per SW of the Ethernet Interface shall support TAG Control Infor-

dThe MACsec entity per SW of the Ethernet Interface shall support Association Num-

dThe MACsec entity per SW of the Ethernet Interface shall support Short Length (SL)

57 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

mation (TCI) as defined in [\[23\]](#page-16-6). The TCI shall be encoded in the SecTAG.c

ber (AN) as defined in [\[23\]](#page-16-6). The AN shall be encoded in the SecTAG.c

as defined in [\[23\]](#page-16-6). The SL shall be encoded in the SecTAG.c

<span id="page-57-0"></span>**[SWS\_EthIf\_00571]**

<span id="page-57-1"></span>**[SWS\_EthIf\_00572]**

<span id="page-57-2"></span>**[SWS\_EthIf\_00573]**

required to be sent.c

<span id="page-57-3"></span>**[SWS\_EthIf\_00574]**

defined in [\[23\]](#page-16-6).c

octets.c

<span id="page-57-4"></span>**[SWS\_EthIf\_00575]**

<span id="page-57-5"></span>**[SWS\_EthIf\_00576]**

as specified in [\[23\]](#page-16-6).c

SecTAG.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00011](#page-19-6)

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00017](#page-19-8)

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00018](#page-19-9)

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00019](#page-19-10)

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00020](#page-19-11)

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00021](#page-19-12)

dThe MACsec entity per SW of the Ethernet Interface shall support Packet Number (PN) with 32 least significant bits, as defined in [\[23\]](#page-16-6). The PN shall be encoded in the

dThe MACsec entity per SW of the Ethernet Interface shall support Extended Packet

dThe MACsec entity per SW of the Ethernet Interface shall support Secure Channel Identifier (SCI), as defined in [\[23\]](#page-16-6). The SCI may be encoded in the SecTAG if SCI is

dThe MACsec entity per SW of the Ethernet Interface shall support Secure Data as

dThe MACsec entity per SW of the Ethernet Interface shall support Integrity check value (ICV) as defined in [\[23\]](#page-16-6). The ICV length depends on the used cipher suite but is not less than 8 octets and not more than 16 octets. The transmitted ICV is always 16

dThe MACsec entity per SW of the Ethernet Interface shall support a protect function

58 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Number (XPN) as defined in [\[23\]](#page-16-6). The XPN extends the PN to 64 bits.c

<span id="page-58-1"></span>**[SWS\_EthIf\_00577]**

as specified in [\[23\]](#page-16-6).c

<span id="page-58-2"></span>**[SWS\_EthIf\_00578]**

• GCM-AES-128

• GCM-AES-256

<span id="page-58-3"></span>**[SWS\_EthIf\_00579]**

for MACsec ICV.c

<span id="page-58-4"></span>**[SWS\_EthIf\_00580]**

tion for MACsec ICV.c

<span id="page-58-0"></span>**[SWS\_EthIf\_00581]**

• GCM-AES-XPN-128

• GCM-AES-XPN-256

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

or [EthIf\\_TrcvModeIndication](#page-168-1).c

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00033](#page-19-15)

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00034](#page-19-16)

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00002](#page-19-17)

phers suites:

c

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00022](#page-19-13)

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00032](#page-19-14)

dThe MACsec entity per SW of the Ethernet Interface shall support a validation function

dThe MACsec entity per SW of the Ethernet Interface shall support the following ci-

dThe MACsec entity per SW of the Ethernet Interface shall support a validation function

dThe MACsec entity per SW of the Ethernet Interface shall support a generation func-

dThe Ethernet Interface Module shall share the MACsec Operational status between Ethernet Interface Controllers sharing a physical or virtual controlled port. An Ethernet Interface controller shall trigger the MKA Module to start the MKA sequence in a port with MKA\_LinkStateChange after receiving the "Mode Indication" from the Switch or Transceiver with the corresponding function [EthIf\\_SwitchPortModeIndication](#page-169-3)

59 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-59-1"></span>**[SWS\_EthIf\_00582]**

<span id="page-59-2"></span>**[SWS\_EthIf\_00583]**

<span id="page-59-5"></span>**[SWS\_EthIf\_00584]**

<span id="page-59-0"></span>**7.1.17 Firewall support**

**[PERSTREAMFILTERING](#page-205-1)**

*Status:* DRAFT

**[STREAMFILTERING](#page-206-0)**

*Status:* DRAFT

*Status:* DRAFT

in [\[23\]](#page-16-6).c

*Status:* DRAFT

EthSM\_TrcvLinkStateChg.c

*Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00002](#page-19-17)

*Upstream requirements:* [FO\\_RS\\_MACsec\\_00023](#page-19-18)

a specific EtherType to multiple frame owners if configured.c

dOnce the physical or virtual port can generate and validate MACsec traffic (signaled by [EthIf\\_MacSecOperational](#page-112-2)), all Controllers using the virtual or physical port shall immediately communicate the MacSecOperational status to the upper layers with

dThe Ethernet Interface module shall support the MKA related EtherTypes as defined

dThe Ethernet Interface module shall allow forwarding the received Ethernet frames of

The Ethernet stack supports firewalling of network packets by means of the firewall

<span id="page-59-3"></span>**[SWS\_EthIf\_00668] Handling if [EthIfFwSupport](#page-205-0) is set to [FIREWALL\\_WITHOUT\\_-](#page-205-1)**

dIf [EthIfFwSupport](#page-205-0) is set to [FIREWALL\\_WITHOUT\\_PERSTREAMFILTERING](#page-205-1), EthIf

<span id="page-59-4"></span>**[SWS\_EthIf\_00669] Handling if [EthIfFwSupport](#page-205-0) is set to [FIREWALL\\_WITH\\_PER-](#page-206-0)**

dIf [EthIfFwSupport](#page-205-0) is set to [FIREWALL\\_WITH\\_PERSTREAMFILTERING](#page-206-0), EthIf shall call EthSwt\_ExtractStreamHandleIdx to set the FILTER\_RULE\_ID\_16 in the

60 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

module. The firewall support is managed by the parameter [EthIfFwSupport](#page-205-0).

shall set FILTER\_RULE\_ID\_16 in the PDU MetaData to 0xFFFF.c

PDU MetaData to the value stored at the StreamHandleIdxPtr.c

**Call forwarding to the switch**

<span id="page-60-3"></span>**[SWS\_EthIf\_00592]**

*Status:* DRAFT

*Status:* DRAFT

same parameters.c

<span id="page-60-4"></span>**[SWS\_EthIf\_00593]**

<span id="page-60-0"></span>**7.2 Security Events**

*Status:* DRAFT

*Upstream requirements:* [RS\\_Ids\\_00810](#page-19-19)

gether with their trigger conditions:

<span id="page-60-1"></span>**[SWS\_EthIf\_00502]**

*Status:* DRAFT

The EthIf module has thus to forward these calls.

GetStreamStatistics with the same parameters.c

StateIndication with the same parameters.c

The firewall has some interactions with the Ethernet Switch Driver for some use-cases.

dIf [EthIf\\_GetStreamStatistics](#page-82-5) is called, the EthIf module shall call EthSwt\_-

<span id="page-60-2"></span>**[SWS\_EthIf\_00662] Forwarding of stream statistics indications to firewall module**

dWhen the respective callback function [EthIf\\_StreamStatisticsIndication](#page-171-3) is called, the EthIf module shall call Fw\_StreamStatisticsIndication with the

dIf [EthIf\\_SetStreamState](#page-82-6) is called, the EthIf module shall call EthSwt\_Set-StreamState with the same parameters. When the respective callback function [EthIf\\_StreamStateIndication](#page-170-3) is called, the EthIf module shall call Fw\_Stream-

dIf security event reporting has been enabled for the EthIf module ( EthIfEnableSecurityEventReporting = true) the respective security events shall be reported to the IdsM

The following table lists the security events which are standardized for the EthIf to-

61 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

via the interfaces defined in AUTOSAR\_SWS\_BSWGeneral [\[6\]](#page-15-7).c

<span id="page-61-2"></span>**[SWS\_EthIf\_00503] Security events for EthIf**

*Name Description ID*

SEV\_ETH\_DROP\_UNKNOWN\_ETHERTYPE An ethernet datagram was dropped due the Ethertype is not known.

SEV\_ETH\_DROP\_VLAN\_DOUBLE\_TAG An ethernet datagram was dropped due to double VLAN tag.

SEV\_ETH\_DROP\_INV\_VLAN An ethernet datagram was dropped due to an invalid Crtl Idx/VLAN.

SEV\_ETH\_DROP\_MAC\_COLLISION Ethernet datagram was dropped because local MAC was

Section "Error Handling" of the document [\[6\]](#page-15-7) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-61-10"></span>**[SWS\_EthIf\_00017] Definiton of development errors in module EthIf** d

*Type of error Related error code Error value* API service called with invalid controller index ETHIF\_E\_INV\_CTRL\_IDX 0x01 API service called with invalid transceiver index ETHIF\_E\_INV\_TRCV\_IDX 0x02 API service called with invalid switch index ETHIF\_E\_INV\_SWT\_IDX 0x03 API service called with invalid port group index ETHIF\_E\_INV\_PORT\_GROUP\_IDX 0x04

API service called with invalid parameter ETHIF\_E\_INV\_PARAM 0x07

<span id="page-61-9"></span><span id="page-61-8"></span><span id="page-61-4"></span>5

62 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-61-7"></span><span id="page-61-6"></span><span id="page-61-5"></span><span id="page-61-3"></span>ETHIF\_E\_UNINIT 0x05

ETHIF\_E\_PARAM\_POINTER 0x06

Context data is not provided by the EthIf for the security events.

same as source MAC in an incoming frame.

*Status:* DRAFT

<span id="page-61-0"></span>**7.3 Error Classification**

the respective subsections below.

API service called when EthIf module was not

API service called with invalid pointer in parameter

<span id="page-61-1"></span>**7.3.1 Development Errors**

BSW modules.

initialized

list

d

c

*Upstream requirements:* [RS\\_Ids\\_00810](#page-19-19)

AUTOSAR CP R24-11

15

16

17

18

<span id="page-62-6"></span><span id="page-62-5"></span>ETHIF\_E\_INIT\_FAILED 0x08

<span id="page-62-4"></span>ETHIF\_E\_PDU\_STATE\_TRANSITION\_FAILED 0x01

4 *Type of error Related error code Error value*

Invalid port index ETHIF\_E\_INV\_PORT\_IDX 0x09

*Type of error Related error code Error value*

63 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-62-3"></span>**[SWS\_EthIf\_91136] Definiton of runtime errors in module EthIf**

EthIf\_Init called with an invalid configuration

<span id="page-62-0"></span>**7.3.2 Runtime Errors**

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-20-3)

A PDU is requested to be used while it is already in use or requested to be available while it is

<span id="page-62-1"></span>**7.3.3 Production Errors**

There are no production errors.

<span id="page-62-2"></span>**7.3.4 Extended Production Errors**

There are no extended production errors.

pointer

c

d

c

already availalbe **Tags:** atp.Status=draft

<span id="page-63-0"></span>**8 API specification**

<span id="page-63-1"></span>**8.1 API Parameter Checking**

<span id="page-63-2"></span>**[SWS\_EthIf\_00652] DET error reporting of [ETHIF\\_E\\_PARAM\\_POINTER](#page-61-4)**

exact behavior is specified in [SWS\_BSW\_00050] and [SWS\_BSW\_00212]c

[ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-61-5) when the development error detection is enabled.c

[ETHIF\\_E\\_INV\\_TRCV\\_IDX](#page-61-6) when the development error detection is enabled.c

<span id="page-63-3"></span>**[SWS\_EthIf\_00653] DET error reporting of [ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-61-5)**

<span id="page-63-4"></span>**[SWS\_EthIf\_00654] DET error reporting of [ETHIF\\_E\\_INV\\_TRCV\\_IDX](#page-61-6)**

<span id="page-63-5"></span>**[SWS\_EthIf\_00655] DET error reporting of [ETHIF\\_E\\_INV\\_SWT\\_IDX](#page-61-7)**

dThe [EthIf](#page-201-2) module reports the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-61-4) when a NULL\_PTR is not accepted as an argument to a service or callback function. The

dThe [EthIf](#page-201-2) APIs which has the parameter CtrlIdx shall check the parameter CtrlIdx for being valid. If the check fails, the function shall raise the development error

dThe [EthIf](#page-201-2) APIs which has the parameter TrcvIdx shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error

dThe [EthIf](#page-201-2) APIs which has the parameter SwitchIdx shall check the parameter SwitchIdx for being valid. If the check fails, the function shall raise the development error [ETHIF\\_E\\_INV\\_SWT\\_IDX](#page-61-7) when the development error detection is enabled.c

dThe [EthIf](#page-201-2) APIs which has the parameter PortGroupIdx shall check the parameter PortGroupIdx for being valid. If the check fails, the function shall raise the development error [ETHIF\\_E\\_INV\\_PORT\\_GROUP\\_IDX](#page-61-8) when the development error detection

dThe [EthIf](#page-201-2) APIs which has the parameter SwitchPortIdx shall check the parameter SwitchPortIdx for being valid. If the check fails, the function shall raise the

64 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-63-6"></span>**[SWS\_EthIf\_00656] DET error reporting of [ETHIF\\_E\\_INV\\_PORT\\_GROUP\\_IDX](#page-61-8)**

<span id="page-63-7"></span>**[SWS\_EthIf\_00657] DET error reporting of [ETHIF\\_E\\_INV\\_PORT\\_IDX](#page-62-5)**

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-20-4) [SRS\\_BSW\\_00337](#page-20-5)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-20-4) [SRS\\_BSW\\_00337](#page-20-5)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-20-4) [SRS\\_BSW\\_00337](#page-20-5)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-20-4) [SRS\\_BSW\\_00337](#page-20-5)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-20-4) [SRS\\_BSW\\_00337](#page-20-5)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-20-4) [SRS\\_BSW\\_00337](#page-20-5)

is enabled.c

development error [ETHIF\\_E\\_INV\\_PORT\\_IDX](#page-62-5) when the development error detection

dThe [EthIf](#page-201-2) APIs which has the parameter BufIdx shall check the parameter BufIdx for being valid. If the check fails, the function shall raise the development error

<span id="page-64-1"></span>**[SWS\_EthIf\_00658] DET error reporting of [ETHIF\\_E\\_INV\\_PARAM](#page-61-9)**

[ETHIF\\_E\\_INV\\_PARAM](#page-61-9) when the development error detection is enabled.c

<span id="page-64-2"></span>**[SWS\_EthIf\_00023] Definition of imported datatypes of module EthIf** d

ComStack\_Types.h BufReq\_ReturnType ComStack\_Types.h ListElemStructType (draft)

ComStackTypes.h TimeStampQualType (draft) ComStackTypes.h TimeStampType (draft)

CV2x\_GeneralTypes.h CV2x\_BufCV2xPC5RxParamIdType (draft) CV2x\_GeneralTypes.h CV2x\_BufCV2xPC5TxParamIdType (draft)

CV2x\_GeneralTypes.h CV2x\_GetChanTxParamIdType (draft)

ComStackTypes.h TimeTupleType (draft)

Eth.h Eth\_SpiStatusType (draft)

Eth\_GeneralTypes.h Eth\_StreamStatisticCounterType Eth\_GeneralTypes.h Eth\_TimeStampQualType (obsolete)

Eth\_GeneralTypes.h Eth\_TimeStampType (obsolete) 5

65 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Eth\_GeneralTypes.h Eth\_BufIdxType Eth\_GeneralTypes.h Eth\_CounterType Eth\_GeneralTypes.h Eth\_DataType Eth\_GeneralTypes.h Eth\_FilterActionType Eth\_GeneralTypes.h Eth\_FrameType Eth\_GeneralTypes.h Eth\_MacVlanType Eth\_GeneralTypes.h Eth\_ModeType Eth\_GeneralTypes.h Eth\_RxStatsType Eth\_GeneralTypes.h Eth\_RxStatusType

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType

EcuM EcuM.h EcuM\_WakeupSourceType

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-20-4) [SRS\\_BSW\\_00337](#page-20-5)

This chapter lists all types included from the following module:

*Module Header File Imported Type*

is enabled.c

Comtype

CV2x

Eth

<span id="page-64-0"></span>**8.2 Imported types**

4

Eth\_GeneralTypes.h Eth\_TxErrorCounterValuesType

Eth\_GeneralTypes.h EthSwt\_MacLearningType Eth\_GeneralTypes.h EthSwt\_MgmtInfoType Eth\_GeneralTypes.h EthSwt\_MgmtObjectType Eth\_GeneralTypes.h EthSwt\_MgmtObjectValidType

Eth\_GeneralTypes.h Eth\_TxStatsType

Eth\_GeneralTypes.h EthSwt\_MgmtOwner Eth\_GeneralTypes.h EthSwt\_PortMirrorCfgType

Eth\_GeneralTypes.h EthSwt\_PortMirrorStateType Eth\_GeneralTypes.h EthTrcv\_BaudRateType Eth\_GeneralTypes.h EthTrcv\_CableDiagResultType Eth\_GeneralTypes.h EthTrcv\_DuplexModeType Eth\_GeneralTypes.h EthTrcv\_LinkStateType

Eth\_GeneralTypes.h EthTrcv\_MacMethodType (draft) Eth\_GeneralTypes.h EthTrcv\_PhyLoopbackModeType Eth\_GeneralTypes.h EthTrcv\_PhyTestModeType Eth\_GeneralTypes.h EthTrcv\_PhyTxModeType

Eth\_GeneralTypes.h EthTrcv\_WakeupReasonType

Mka.h Mka\_ConfidentialityOffsetType (draft) Mka.h Mka\_MacSecConfigType (draft) Mka.h Mka\_SakKeyPtrType (draft) Mka.h Mka\_Stats\_Rx\_ScType (draft) Mka.h Mka\_Stats\_Rx\_SecYType (draft) Mka.h Mka\_Stats\_SecYType (draft) Mka.h Mka\_Stats\_Tx\_ScType (draft) Mka.h Mka\_Stats\_Tx\_SecYType (draft)

Mka.h Mka\_ValidateFramesType (draft)

Std\_Types.h Std\_VersionInfoType

WEth\_GeneralTypes.h WEth\_BufWTxParamIdType WEth\_GeneralTypes.h WEthTrcv\_BandwidthType

WEth\_GeneralTypes.h WEthTrcv\_RadioModeType WEth\_GeneralTypes.h WEthTrcv\_RssiType

WEth\_GeneralTypes.h WEthTrcv\_TxPwrLvlType

WEth\_GeneralTypes.h WEthTrcv\_GetChanRxParamIdType

WEth\_GeneralTypes.h WEthTrcv\_SetChanRxParamIdType WEth\_GeneralTypes.h WEthTrcv\_SetChanTxParamIdType WEth\_GeneralTypes.h WEthTrcv\_SetRadioParamIdType

66 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

IdsM IdsM\_Types.h IdsM\_SecurityEventIdType

Std Std\_Types.h Std\_ReturnType

WEth WEth\_GeneralTypes.h WEth\_BufWRxParamIdType

*Module Header File Imported Type*

EthSwt

EthTrcv

Mka

WEthTrcv

c

<span id="page-66-0"></span>**8.3 Type definitions**

<span id="page-66-1"></span>**8.3.1 EthIf\_ConfigType**

*Available via* EthIf.h

*Kind* Type *Derived from* uint8

*Available via* EthIf.h

*Kind* Type *Derived from* uint8

*Range*

c

c

<span id="page-66-4"></span>*Name* EthIf\_ConfigType *Kind* Structure

<span id="page-66-2"></span>**8.3.2 EthIf\_SwitchPortGroupIdxType**

*Name* EthIf\_SwitchPortGroupIdxType

<span id="page-66-3"></span>**8.3.3 EthIf\_MeasurementIdxType**

*Name* EthIf\_MeasurementIdxType

CRTLIDX

ETHIF\_MEAS\_ RESERVED\_1

ETHIF\_MEAS\_ RESERVED\_2

ETHIF\_MEAS\_DROP\_

<span id="page-66-7"></span>**[SWS\_EthIf\_00149] Definition of datatype EthIf\_ConfigType** d

*Description* Implementation specific structure of the post build configuration

*Range* 0..255 – –

<span id="page-66-6"></span>and unique for every configured switch port group.

<span id="page-66-8"></span>**[SWS\_EthIf\_91010] Definition of datatype EthIf\_MeasurementIdxType** d

5

67 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-66-5"></span>0x01 Measurement index of dropped

0x02-0x7F reserved by AUTOSAR

0x80-0xEF Vendor specific range

Idx/VLAN

datagrams caused by invalid Crtl

<span id="page-66-9"></span>**[SWS\_EthIf\_91101] Definition of datatype EthIf\_SwitchPortGroupIdxType** d

*Description* Data Type that represents the Ethernet interface switch port group index. The index is zero based

0xF0-0xFE reserved by AUTOSAR (future use)

indexes

4

<span id="page-67-6"></span>**[SWS\_EthIf\_91057] Definition of datatype EthIf\_SignalQualityResultType** d

*Comment* the highest signal quality of a link since last clear

*Comment* the lowest link signal quality of a link since last clear

Note: All functions in this chapter requires previous initialization ([EthIf\\_Init](#page-83-2)), except

68 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

ETHIF\_MEAS\_ALL 0xFF represents all measurement

ETHIF\_MEAS\_ RESERVED\_3

*Description* Index to select specific measurement data

<span id="page-67-0"></span>**8.3.4 EthIf\_SignalQualityResultType**

*Name* EthIf\_SignalQualityResultType

<span id="page-67-4"></span><span id="page-67-2"></span>HighestSignalQuality

<span id="page-67-5"></span>LowestSignalQuality

<span id="page-67-3"></span>ActualSignalQuality

*Type* uint32

*Type* uint32

*Type* uint32

This is a list of functions provided for upper layer modules.

the following ones: [EthIf\\_Init](#page-83-2), [EthIf\\_GetVersionInfo](#page-90-3)

*Comment* the actual signal quality

*Available via* EthIf.h

*Kind* Structure

*Description* – *Available via* EthIf.h

<span id="page-67-1"></span>**8.4 Function definitions**

*Elements*

c

c

<span id="page-68-0"></span>**8.4.1 Driver**

*Parameters (in)*

c

<span id="page-68-1"></span>**8.4.1.1 EthIf\_SetControllerMode**

*Service Name* EthIf\_SetControllerMode

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

<span id="page-68-3"></span>)

*Syntax* Std\_ReturnType EthIf\_SetControllerMode ( uint8 CtrlIdx, Eth\_ModeType CtrlMode

*Return value* Std\_ReturnType E\_OK: success

*Description* Enables / disables the indexed controller

described in chapter [7.1.10.2](#page-29-0) and [7.1.11.](#page-36-1)

<span id="page-68-2"></span>**8.4.1.2 EthIf\_GetControllerMode**

*Service Name* EthIf\_GetControllerMode

*Service ID [hex]* 0x04

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType EthIf\_GetControllerMode ( uint8 CtrlIdx,

<span id="page-68-4"></span>Eth\_ModeType\* CtrlModePtr

<span id="page-68-5"></span>**[SWS\_EthIf\_00034] Definition of API function EthIf\_SetControllerMode** d

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

ETH\_MODE\_ACTIVE: enable the controller

controller and request a wake-up on the network.

E\_NOT\_OK: controller mode could not be changed

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST: enable the

ETH\_MODE\_TX\_OFFLINE: disable transmission handling in Eth If. Please note, the according Ethernet controller is not affected

Interface

Note: Further requirements regarding the call of [EthIf\\_SetControllerMode](#page-68-3) are

5

69 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-68-6"></span>**[SWS\_EthIf\_00039] Definition of API function EthIf\_GetControllerMode** d

CtrlMode ETH\_MODE\_DOWN: disable the controller

4 *Parameters (in)* CtrlIdx Index of the Ethernet controller within the context of the Ethernet Interface

*Parameters (out)* CtrlModePtr ETH\_MODE\_DOWN: the controller is disabled ETH\_MODE\_

<span id="page-69-2"></span>**[SWS\_EthIf\_00040]** dThe function [EthIf\\_GetControllerMode](#page-68-4) shall forward the call to function EthDrv\_GetControllerMode of the corresponding Ethernet Con-

*Parameters (in)* CtrlIdx Index of the Ethernet controller within the context of the Ethernet Interface

*Parameters (out)* PhysAddrPtr Physical source address (MAC address) in network byte order.

**[SWS\_EthIf\_00062]** dThe function [EthIf\\_GetPhysAddr](#page-69-1) shall forward the call to the

70 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-69-3"></span>**[SWS\_EthIf\_00061] Definition of API function EthIf\_GetPhysAddr** d

*Description* Obtains the physical source address used by the indexed controller

ACTIVE: the controller is enabled

E\_NOT\_OK: controller could not be initialized

*Parameters (inout)* None

*Available via* EthIf.h

<span id="page-69-0"></span>**8.4.1.3 EthIf\_GetPhysAddr**

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Return value* None

*Available via* EthIf.h

respective Ethernet Controller Driver.c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthIf\_GetPhysAddr

*Syntax* void EthIf\_GetPhysAddr (

)

<span id="page-69-1"></span>uint8 CtrlIdx, uint8\* PhysAddrPtr

c

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the state of the indexed controller

troller Driver [EthIfPhysControllerIdx](#page-231-1).c

<span id="page-70-0"></span>**8.4.1.4 EthIf\_SetPhysAddr**

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous

<span id="page-70-1"></span>**8.4.1.5 EthIf\_UpdatePhysAddrFilter**

*Service Name* EthIf\_UpdatePhysAddrFilter

)

*Parameters (in)*

c

*Sync/Async* Synchronous

*Service Name* EthIf\_SetPhysAddr

*Syntax* void EthIf\_SetPhysAddr (

)

<span id="page-70-3"></span>uint8 CtrlIdx,

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

*Description* Sets the physical source address used by the indexed controller.

*Syntax* Std\_ReturnType EthIf\_UpdatePhysAddrFilter ( uint8 CtrlIdx,

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

<span id="page-70-2"></span>const uint8\* PhysAddrPtr, Eth\_FilterActionType Action

*Return value* Std\_ReturnType E\_OK: filter was successfully changed

<span id="page-70-4"></span>**[SWS\_EthIf\_00132] Definition of API function EthIf\_SetPhysAddr** d

const uint8\* PhysAddrPtr

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

PhysAddrPtr Pointer to memory containing the physical source address (MAC address) in network byte order.

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

PhysAddrPtr Pointer to memory containing the physical destination address

Action Add or remove the address from the Ethernet controllers filter.

E\_NOT\_OK: filter could not be changed

(MAC address) in network byte order. This is the multicast destination address of the layer 2 Ethernet packet.

Driver.

<span id="page-70-5"></span>**[SWS\_EthIf\_00139] Definition of API function EthIf\_UpdatePhysAddrFilter** d

Driver.

5

71 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

4

**[SWS\_EthIf\_00140]** dThe function [EthIf\\_SetPhysAddrFilter](#page-70-2) shall forward the

*Parameters (in)* MacAddrPtr MAC-address for which a switch port is searched over which the

**[SWS\_EthIf\_00191]** dThe function [EthIf\\_GetPortMacAddr](#page-71-1) shall return the switch and port index over which the given MAC-address is reachable. If multiple or no ports are possible, this API call will return E\_NOT\_OK. EthSwt\_GetPortMacAddr will be

<span id="page-71-2"></span>**[SWS\_EthIf\_00192]** dThe function shall be pre compile time configurable On/Off by

72 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

PortIdxPtr Pointer to the port index

node with this MAC-address can be reached.

E\_NOT\_OK: an error occurred, e.g. multiple ports were found

<span id="page-71-3"></span>**[SWS\_EthIf\_00190] Definition of API function EthIf\_GetPortMacAddr** d

<span id="page-71-1"></span>const uint8\* MacAddrPtr, uint8\* SwitchIdxPtr, uint8\* PortIdxPtr

Controller is not capable to do the filtering, the software has to do this.

*Description* Update the physical source address to/from the indexed controller filter. If the Ethernet

*Available via* EthIf.h

<span id="page-71-0"></span>**8.4.1.6 EthIf\_GetPortMacAddr**

*Service Name* EthIf\_GetPortMacAddr

*Service ID [hex]* 0x28

*Parameters (inout)* None

*Available via* EthIf.h

called for all Ethernet Switch drivers.c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

call to the respective Ethernet Controller Driver.c

*Syntax* Std\_ReturnType EthIf\_GetPortMacAddr (

*Parameters (out)* SwitchIdxPtr Pointer to the switch index

*Description* Obtains the port over which this MAC-address can be reached

the configuration parameter: [EthIfGetPortMacAddrVlanApi](#page-207-0).c

*Return value* Std\_ReturnType E\_OK: success

c

<span id="page-72-0"></span>**8.4.1.7 EthIf\_GetPortMacAddrVlan**

*Service Name* EthIf\_GetPortMacAddrVlan

)

*Return value* Std\_ReturnType E\_OK: success

<span id="page-72-1"></span>**[SWS\_EthIf\_00659] Behaviour if function is called**

driver by calling EthSwt\_GetPortMacAddrVlan.c

<span id="page-72-2"></span>**[SWS\_EthIf\_00660] Pre compile configuration switch**

*Upstream requirements:* [SRS\\_Eth\\_00182](#page-21-2)

*Upstream requirements:* [SRS\\_Eth\\_00182](#page-21-2)

rameter: [EthIfGetPortMacAddrVlanApi](#page-207-0).c

*Service ID [hex]* 0x9d

*Parameters (inout)* None

*Available via* EthIf.h

c

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_GetPortMacAddrVlan ( uint8 SwitchIdx,

> <span id="page-72-3"></span>const uint8\* MacAddrPtr, const uint16\* VlanIdPtr, uint32\* PortBitMapPtr

<span id="page-72-4"></span>**[SWS\_EthIf\_91140] Definition of API function EthIf\_GetPortMacAddrVlan** d

SwitchIdx Index of the Ethernet switch within the context of the Ethernet

VlanIdPtr VlanId which is requested to look-up the assignment to an Ethernet switch port

MacAddrPtr MAC-address which is requested to look-up the assignment to an

VLAN-ID is assigned to. The return argurment PortBitMapPtr points to uint32 value which shall be handled as Ethernet switch port bit map. Each bit of the Ethernet switch port bit map represents a EthSwtPortIdx, where the least significant bit (bit 0) represents EthSwichtPortIdx 0 and most signification bit (bit 32) represents EthSwichtPortIdx 31 (e.g. 0x0001 == EthSwicht

requested MAC-address with respect to the given VLAN-ID is

E\_NOT\_OK: request could not be successfully finalized, due to several possible reasons (e.g. requested Ethernet switch addressed with switchIdx is not valid or inactive)

Switch Driver

*Parameters (out)* PortBitMapPtr Returns a pointer to an Ethernet switch port bit map, where the

available

*Description* Obtains a Ethernet switch port bit map, where the given MAC-address with respect to the given

PortIdx 0 is set; 0x8005 == EthSwichtPortIdx 0, 2 and 31 are set

dThe function [EthIf\\_GetPortMacAddrVlan](#page-72-3) shall forward the call to the EthSwt

dThe function shall be pre compile time configurable On/Off by the configuration pa-

73 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Ethernet switch port

arlTable Out: Number of elements which are currently available in

switch consisting of a list of structs with MAC-address, VLAN-ID

E\_NOT\_OK: requested switchIdx is not valid or inactive

<span id="page-73-0"></span>**8.4.1.8 EthIf\_GetArlTable**

*Service ID [hex]* 0x29

*Available via* EthIf.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthIf\_GetArlTable

)

<span id="page-73-2"></span>**[SWS\_EthIf\_00196] Definition of API function EthIf\_GetArlTable** d

uint16\* numberOfElements,

Eth\_MacVlanType\* arlTableListPointer

*Parameters (in)* switchIdx Index of the switch within the context of the Ethernet Switch Driver *Parameters (inout)* numberOfElements In: Maximum number of elements which can be written into the

*Parameters (out)* arlTableListPointer Returns a pointer to the memory where the ARL table of the

*Description* Obtains the address resolution table of a switch and copies the list into a user provided buffer.

the cache. arlTableListPointer may be NULL\_PTR in this case.

**[SWS\_EthIf\_00197]** dThe function [EthIf\\_GetArlTable](#page-73-1) shall return a list of structs

**[SWS\_EthIf\_00254]** dThe function [EthIf\\_GetArlTable](#page-73-1) shall forward the call to

**[SWS\_EthIf\_00198]** dThe function shall be pre compile time configurable On/Off by

74 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

function EthSwt\_GetArlTable of the respective Ethernet Switch Driver.c

the EthSwitch module.

and port shall be stored.

The function will copy all or numberOfElements into the output list. If input value of numberOf Elements is 0 the function will not copy any data but only return the number of valid entries in

*Syntax* Std\_ReturnType EthIf\_GetArlTable (

*Return value* Std\_ReturnType E\_OK: success

with MAC-address, VLAN-ID and port for the indexed switch.c

the configuration parameter: EthIfGetArlTable.c

<span id="page-73-1"></span>uint8 switchIdx,

<span id="page-74-0"></span>**8.4.1.9 EthIf\_SetPhcTime**

*Status:* DRAFT

*Service ID [hex]* 0x96

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Status:* DRAFT

ETHIF\_E\_INV\_CLKUNIT\_IDX.c

*Status:* DRAFT

rameter: [EthIfPhcSupport](#page-210-0).c

*Upstream requirements:* [SRS\\_BSW\\_00386](#page-20-1)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-20-6)

<span id="page-74-2"></span>**[SWS\_EthIf\_00609]**

<span id="page-74-1"></span>**[SWS\_EthIf\_00610]**

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

d

c

*Upstream requirements:* [SRS\\_Eth\\_00175](#page-21-3)

*Service Name* EthIf\_SetPhcTime (draft)

)

*Description* Sets the absolute time of the PHC.

*Syntax* Std\_ReturnType EthIf\_SetPhcTime ( uint8 CtrlIdx, uint8 ClkUnitIdx,

*Return value* Std\_ReturnType E\_OK: PHC successfully set

**Tags:** atp.Status=draft

<span id="page-74-3"></span>**[SWS\_EthIf\_91062] Definition of API function EthIf\_SetPhcTime**

<span id="page-74-4"></span>const TimeStampType\* timeStampPtr

<span id="page-74-5"></span>CtrlIdx Index of Ethernet Controller within the context of the Ethernet Interface which owns the clock unit ClkUnitIdx Index of the Clock Unit within the context of the Ethernet Interface

E\_NOT\_OK: PHC could not be set

to provide the time tuple

timeStampPtr Time value to which the PHC shall be set

dIf development error detection is enabled: the function shall check the parameter Clk UnitIdx for being valid. If the check fails, the function shall raise the development error

dThe function shall be pre compile time configurable On/Off by the configuration pa-

75 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-75-2"></span>**[SWS\_EthIf\_00586]**

<span id="page-75-1"></span>**[SWS\_EthIf\_00611]**

lite.c

d

*Status:* DRAFT

[tRef](#page-238-1) of the given [ClkUnitIdx](#page-74-5).c

*Status:* DRAFT

*Upstream requirements:* [SRS\\_BSW\\_00459](#page-20-7)

<span id="page-75-0"></span>**8.4.1.10 EthIf\_SetPhcCorrection**

*Upstream requirements:* [SRS\\_Eth\\_00175](#page-21-3)

*Service Name* EthIf\_SetPhcCorrection (draft)

)

*Syntax* Std\_ReturnType EthIf\_SetPhcCorrection ( uint8 CtrlIdx, uint8 ClkUnitIdx, sint32 rateDeviation,

<span id="page-75-4"></span>sint32 offset

*Status:* DRAFT

*Service ID [hex]* 0x97

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Upstream requirements:* [SRS\\_Eth\\_00175](#page-21-3)

dThe function [EthIf\\_SetPhcTime](#page-74-4) shall forward the call to function <Eth-Drv>\_SetPhcTime by setting the CtrlIdx to the Ethernet controller which is referenced via [EthIfEthCtrlRef](#page-233-0) of the corresponding [EthIfPhysController](#page-231-0) and ClkUnitIdx to Ethernet controller clock unit which is referenced via [EthIfClkUni-](#page-238-1)

dThe EthIf module shall apply appropriate mechanisms to allow calls of EthIf\_SetPhc Time API from other partitions than its main function, e.g. by providing an EthIf satel-

> <span id="page-75-5"></span>CtrlIdx Index of Ethernet Controller within the context of the Ethernet Interface which owns the clock unit ClkUnitIdx Index of the Clock Unit within the context of the Ethernet Interface

rateDeviation Rate deviation (resolution: 2-41), by which the PHC is requested

offset Time offset, by which the PHC is requested to be updated.

to provide the time tuple

to be corrected

5

76 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-75-3"></span>**[SWS\_EthIf\_91063] Definition of API function EthIf\_SetPhcCorrection**

4

dIf development error detection is enabled: the function shall check the parameter Clk UnitIdx for being valid. If the check fails, the function shall raise the development error

dThe function shall be pre compile time configurable On/Off by the configuration pa-

dThe function [EthIf\\_SetPhcCorrection](#page-75-4) shall forward the call to function <Eth-Drv>\_SetPhcTime by setting the CtrlIdx to the Ethernet controller which is referenced via [EthIfEthCtrlRef](#page-233-0) of the corresponding [EthIfPhysController](#page-231-0) and ClkUnitIdx to Ethernet controller clock unit which is referenced via [EthIfClkUni-](#page-238-1)

dThe EthIf module shall apply appropriate mechanisms to allow calls of EthIf\_SetPhc Time API from other partitions than its main function, e.g. by providing an EthIf satel-

77 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

E\_NOT\_OK: PHC could not be set

*Return value* Std\_ReturnType E\_OK: PHC successfully set

*Description* Sets PHC parameters to adapt rate and offset of the PHC. **Tags:** atp.Status=draft

*Available via* EthIf.h

*Status:* DRAFT

ETHIF\_E\_INV\_CLKUNIT\_IDX.c

*Status:* DRAFT

rameter: [EthIfPhcSupport](#page-210-0).c

*Status:* DRAFT

[tRef](#page-238-1) of the given [ClkUnitIdx](#page-75-5).c

*Status:* DRAFT

*Upstream requirements:* [SRS\\_BSW\\_00459](#page-20-7)

*Upstream requirements:* [SRS\\_Eth\\_00175](#page-21-3)

*Upstream requirements:* [SRS\\_BSW\\_00386](#page-20-1)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-20-6)

<span id="page-76-1"></span>**[SWS\_EthIf\_00622]**

<span id="page-76-0"></span>**[SWS\_EthIf\_00623]**

<span id="page-76-3"></span>**[SWS\_EthIf\_00624]**

<span id="page-76-2"></span>**[SWS\_EthIf\_00625]**

lite.c

c

<span id="page-77-0"></span>**8.4.1.11 EthIf\_GetPhcTime**

*Status:* DRAFT

*Service ID [hex]* 0x98

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Status:* DRAFT

ETHIF\_E\_INV\_CLKUNIT\_IDX.c

*Status:* DRAFT

rameter: [EthIfPhcSupport](#page-210-0).c

*Upstream requirements:* [SRS\\_BSW\\_00386](#page-20-1)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-20-6)

<span id="page-77-2"></span>**[SWS\_EthIf\_00627]**

<span id="page-77-1"></span>**[SWS\_EthIf\_00630]**

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

d

c

*Upstream requirements:* [SRS\\_Eth\\_00175](#page-21-3)

*Service Name* EthIf\_GetPhcTime (draft)

)

*Syntax* Std\_ReturnType EthIf\_GetPhcTime ( uint8 CtrlIdx, uint8 ClkUnitIdx,

<span id="page-77-3"></span>**[SWS\_EthIf\_91064] Definition of API function EthIf\_GetPhcTime**

<span id="page-77-4"></span>TimeStampQualType timeQualPtr, TimeStampType timeStampPtr

timeStampPtr current time stamp

dIf development error detection is enabled: the function shall check the parameter Clk UnitIdx for being valid. If the check fails, the function shall raise the development error

dThe function shall be pre compile time configurable On/Off by the configuration pa-

78 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Return value* Std\_ReturnType E\_OK: PHC value successfully retrieved

*Description* Returns the current time value out of the HW registers of the PHC

**Tags:** atp.Status=draft

CtrlIdx Index of Ethernet Controller within the context of the Ethernet Interface which owns the clock unit ClkUnitIdx Index of the Clock Unit within the context of the Ethernet Interface

E\_NOT\_OK: PHC value could not be retrieved

<span id="page-77-5"></span>to provide the time tuple timeQualPtr quality of HW time stamp, e.g. based on current drift

<span id="page-78-2"></span>**[SWS\_EthIf\_00631]**

<span id="page-78-1"></span>**[SWS\_EthIf\_00632]**

lite.c

d

*Status:* DRAFT

[tRef](#page-238-1) of the given [ClkUnitIdx](#page-77-5).c

*Status:* DRAFT

*Upstream requirements:* [SRS\\_BSW\\_00459](#page-20-7)

<span id="page-78-0"></span>**8.4.1.12 EthIf\_SetPpsSignalMode**

*Upstream requirements:* [SRS\\_Eth\\_00176](#page-21-4)

*Service Name* EthIf\_SetPpsSignalMode (draft)

<span id="page-78-4"></span>)

*Syntax* Std\_ReturnType EthIf\_SetPpsSignalMode ( uint8 CtrlIdx, uint8 ClkUnitIdx, boolean signalMode

*Status:* DRAFT

*Service ID [hex]* 0x99

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Upstream requirements:* [SRS\\_Eth\\_00175](#page-21-3)

dThe function [EthIf\\_GetPhcTime](#page-77-4) shall forward the call to function <Eth-Drv>\_GetPhcTime by setting the CtrlIdx to the Ethernet controller which is referenced via [EthIfEthCtrlRef](#page-233-0) of the corresponding [EthIfPhysController](#page-231-0) and ClkUnitIdx to Ethernet controller clock unit which is referenced via [EthIfClkUni-](#page-238-1)

dThe EthIf module shall apply appropriate mechanisms to allow calls of EthIf\_GetPhc Time API from other partitions than its main function, e.g. by providing an EthIf satel-

> <span id="page-78-5"></span>CtrlIdx Index of Ethernet Controller within the context of the Ethernet Interface which owns the clock unit ClkUnitIdx Index of the Clock Unit within the context of the Ethernet Interface

> > FALSE: PPS signal generation is disabled

E\_NOT\_OK: Failed to enable/disable PPS signal generation

to provide the time tuple

signalMode TRUE: PPS signal generation is enabled

*Return value* Std\_ReturnType E\_OK: PPS signal generation successfully enabled/disabled

5

79 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-78-3"></span>**[SWS\_EthIf\_91065] Definition of API function EthIf\_SetPpsSignalMode**

4

dThe function shall be pre compile time configurable On/Off by the configuration pa-

dThe function [EthIf\\_SetPpsSignalMode](#page-78-4) shall forward the call to function <Eth-Drv>\_SetPpsSignalMode by setting the CtrlIdx to the Ethernet controller which is referenced via [EthIfEthCtrlRef](#page-233-0) of the corresponding [EthIfPhysController](#page-231-0) and ClkUnitIdx to Ethernet controller clock unit which is referenced via [EthIf-](#page-238-1)

<span id="page-79-3"></span>**[SWS\_EthIf\_00075] Definition of API function EthIf\_Transmit** d

const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

80 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-79-5"></span><span id="page-79-4"></span>PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

<span id="page-79-6"></span>PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

*Description* Enables/disables the generation of a PPS signal **Tags:** atp.Status=draft

*Available via* EthIf.h

*Status:* DRAFT

rameter: [EthIfPhcSupport](#page-210-0).c

*Status:* DRAFT

<span id="page-79-0"></span>**8.4.1.13 EthIf\_Transmit**

*Service ID [hex]* 0x1d

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

c

*Service Name* EthIf\_Transmit

*Sync/Async* Synchronous

*Upstream requirements:* [SRS\\_Eth\\_00175](#page-21-3)

[ClkUnitRef](#page-238-1) of the given [ClkUnitIdx](#page-78-5).c

*Syntax* Std\_ReturnType EthIf\_Transmit (

)

*Description* Requests transmission of a PDU.

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-20-6)

<span id="page-79-1"></span>**[SWS\_EthIf\_00635]**

<span id="page-79-2"></span>**[SWS\_EthIf\_00636]**

c

<span id="page-80-3"></span>**[SWS\_EthIf\_00250]** dIf CtrlIdx refers to an EthIfCtrl where an EthIfVlanID is configured, the parameters FrameType is not used, and 0x8100 is provided to <EthDrv>

**[SWS\_EthIf\_00076]** dIf the latest accepted controller mode is equal to ETH\_MODE\_AC-TIVE or ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST for the given EthIfController, then the function [EthIf\\_Transmit](#page-79-6) shall forward the call to the respective Ethernet Controller Driver. Otherwise the function shall reject the request for a transmission and

<span id="page-80-2"></span>**[SWS\_EthIf\_91107] Definition of API function EthIf\_GetSwitchPortMode** d

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

**[SWS\_EthIf\_00415]** dThe function [EthIf\\_GetSwitchPortMode](#page-80-1) shall forward the call to function EthSwt\_GetSwitchPortMode of the corresponding Ethernet Switch

81 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Ethernet switch is disabled ETH\_MODE\_ACTIVE: The Ethernet

E\_NOT\_OK: The mode of the indexed switch port could not be

switch port of the given Ethernet switch is enabled

ETHSWT\_STATE\_UNINIT or ETHSWT\_STATE\_INIT.

obtained, or the function is called in state

*Parameters (out)* PortModePtr ETH\_MODE\_DOWN: The Ethernet switch port of the given

\_Transmit instead.c

return with E\_NOT\_OK.c

*Service ID [hex]* 0x49

*Parameters (inout)* None

*Available via* EthIf.h

Driver (EthIfSwitchIdx).c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-80-0"></span>**8.4.1.14 EthIf\_GetSwitchPortMode**

*Service Name* EthIf\_GetSwitchPortMode

<span id="page-80-1"></span>)

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the mode of the indexed switch port

*Syntax* Std\_ReturnType EthIf\_GetSwitchPortMode ( uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_ModeType\* PortModePtr

<span id="page-81-0"></span>**8.4.1.15 EthIf\_EthGetSpiStatus**

*Service Name* EthIf\_EthGetSpiStatus (draft)

<span id="page-81-2"></span>)

*Syntax* Std\_ReturnType EthIf\_EthGetSpiStatus ( uint8\* CtrlIdx,

*Parameters (out)* SpiStatusPtr Status of the SPI interface

**Tags:** atp.Status=draft

*Description* When MACPHY controller are used, obtains the SPI interface status.

GetSpiStatus of the corresponding Ethernet Driver ([CtrlIdx](#page-81-2)).c

*Return value* Std\_ReturnType E\_OK: success.

*Status:* DRAFT

*Service ID [hex]* 0x6a

*Parameters (inout)* None

*Available via* EthIf.h

**[SWS\_EthIf\_00505]**

*Status:* DRAFT

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

d

c

<span id="page-81-3"></span>**[SWS\_EthIf\_91022] Definition of API function EthIf\_EthGetSpiStatus**

<span id="page-81-1"></span>Eth\_SpiStatusType\* SpiStatusPtr

*Parameters (in)* CtrlIdx Index of the controller within the context of the Ethernet controller Driver

dThe function [EthIf\\_EthGetSpiStatus](#page-81-1) shall forward the call to function Eth\_-

82 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

E\_NOT\_OK: Controller request has not been accepted.

<span id="page-82-0"></span>**8.4.2 Firewall**

d

c

d

<span id="page-82-1"></span>**8.4.2.1 EthIf\_GetStreamStatistics**

*Upstream requirements:* [FO\\_RS\\_Fw\\_00011](#page-19-20)

*Service Name* EthIf\_GetStreamStatistics (draft)

)

*Syntax* void EthIf\_GetStreamStatistics (

<span id="page-82-5"></span>uint8 SwitchIdx

**Tags:** atp.Status=draft

*Status:* DRAFT

*Service ID [hex]* 0x91

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

<span id="page-82-2"></span>**8.4.2.2 EthIf\_SetStreamState**

*Status:* DRAFT

*Service ID [hex]* 0x92

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Upstream requirements:* [FO\\_RS\\_Fw\\_00011](#page-19-20)

*Service Name* EthIf\_SetStreamState (draft) *Syntax* void EthIf\_SetStreamState (

)

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-82-4"></span>**[SWS\_EthIf\_91027] Definition of API function EthIf\_GetStreamStatistics**

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

*Description* Requests the statistics (bucket counter values) of an Ethernet switch of all configured streams.

<span id="page-82-3"></span>**[SWS\_EthIf\_91025] Definition of API function EthIf\_SetStreamState**

<span id="page-82-6"></span>uint8 SwitchIdx,

uint8 StreamHandleIdxPtr, boolean StreamActivityStatus

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

5

83 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

StreamHandleIdxPtr Pointer to the StreamHandleIdx for which the status shall be set

4

*Description* This function is called by the Firewall module to control the activity status of a stream in the

Ethernet switch. **Tags:** atp.Status=draft

<span id="page-83-4"></span>**[SWS\_EthIf\_00024] Definition of API function EthIf\_Init** d

<span id="page-83-2"></span>[const EthIf\\_ConfigType\\*](#page-66-4) CfgPtr

*Parameters (in)* CfgPtr Points to the implementation specific structure

**[SWS\_EthIf\_00025]** dThe function shall store the access to the configuration structure

**[SWS\_EthIf\_00114]** dThe function shall change the state of the component from unini-

**[SWS\_EthIf\_00116]** dIf development error detection is enabled: the function shall check the parameter [CfgPtr](#page-83-3) for containing a valid configuration. If the check fails,

84 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

the function shall raise the development error [ETHIF\\_E\\_INIT\\_FAILED](#page-62-6).c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

<span id="page-83-0"></span>**8.4.3 General**

<span id="page-83-1"></span>**8.4.3.1 EthIf\_Init**

*Service Name* EthIf\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

for subsequent API calls.c

tialized to initialized.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void EthIf\_Init (

<span id="page-83-3"></span>)

*Description* Initializes the Ethernet Interface

c

c

inactive) to be set

StreamActivityStatus Activity status of the StreamHandleIdx (True = active, False =

<span id="page-84-3"></span>the number of controllers but without filling CtrlIdxListPtr. out:

controller. 0 if the the Ethernet controller represents no virtual

<span id="page-84-0"></span>**8.4.3.2 EthIf\_GetCtrlIdxList**

*Service ID [hex]* 0x44

*Parameters (in)* None

*Available via* EthIf.h

<span id="page-84-1"></span>**8.4.3.3 EthIf\_GetVlanId**

*Service ID [hex]* 0x43

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthIf\_GetVlanId

c

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service Name* EthIf\_GetCtrlIdxList

)

the [NumberOfCtrlIdx](#page-84-3) which are active.c

*Syntax* Std\_ReturnType EthIf\_GetVlanId (

<span id="page-84-5"></span>)

<span id="page-84-4"></span>uint8 CtrlIdx, uint16\* VlanIdPtr

<span id="page-84-7"></span>**[SWS\_EthIf\_91053] Definition of API function EthIf\_GetCtrlIdxList** d

*Parameters (inout)* NumberOfCtrlIdx in: maximum number of controllers in CtrlIdxListPtr, 0 to return

**[SWS\_EthIf\_00298]** dThe optional [EthIf\\_GetCtrlIdxList](#page-84-2) API shall return only

*Parameters (in)* CtrlIdx Index of the Ethernet controller within the context of the Ethernet Interface

5

85 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

network (VLAN).

*Parameters (out)* VlanIdPtr Pointer to store the VLAN identifier (VID) of the Ethernet

number of active controllers.

E\_NOT\_OK: failure

<span id="page-84-2"></span>uint8\* NumberOfCtrlIdx, uint8\* CtrlIdxListPtr

*Parameters (out)* CtrlIdxListPtr List of active controller indexes

*Description* Returns the number and index of all active Ethernet controllers.

<span id="page-84-6"></span>**[SWS\_EthIf\_91052] Definition of API function EthIf\_GetVlanId** d

*Return value* Std\_ReturnType E\_OK: success

*Syntax* Std\_ReturnType EthIf\_GetCtrlIdxList (

4

**[SWS\_EthIf\_00301]** dThe optional [EthIf\\_GetVlanId](#page-84-4) API shall return the VlanId of

<span id="page-85-3"></span>**[SWS\_EthIf\_91011] Definition of API function EthIf\_GetAndResetMeasurement**

<span id="page-85-1"></span>[EthIf\\_MeasurementIdxType](#page-66-5) MeasurementIdx,

*Parameters (out)* MeasurementDataPtr Reference to data buffer, where to copy measurement data

**[SWS\_EthIf\_00308]** d[EthIf\\_GetAndResetMeasurementData](#page-85-1) shall return mea-

**[SWS\_EthIf\_00309]** dFor measurement index ETHIF\_MEAS\_DROP\_CRTLIDX the function shall return the number of all dropped datagrams, caused by invalid CrtlIdx/VLAN. If the VLAN is not enabled, all received VLAN tagged datagrams are

86 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Description* Allows to read and reset detailed measurement data for diagnostic purposes. Get all

E\_NOT\_OK: failed

MeasurementIdx's at once is not supported. ETHIF\_MEAS\_ALL shall only be used to reset all MeasurementIdx's at once. A NULL\_PTR shall be provided for MeasurementDataPtr in this

Flag to trigger a reset of the measurement data

E\_NOT\_OK: failure

*Return value* Std\_ReturnType E\_OK: success

<span id="page-85-0"></span>**8.4.3.4 EthIf\_GetAndResetMeasurementData**

*Service Name* EthIf\_GetAndResetMeasurementData

)

*Available via* EthIf.h

the requested [CtrlIdx](#page-84-5).c

*Service ID [hex]* 0x45

*Parameters (inout)* None

*Available via* EthIf.h

invalid and shall be counted also.c

*Sync/Async* Synchronous *Reentrancy* Reentrant

c

**Data** d

c

*Description* Returns the VLAN identifier of the requested Ethernet controller.

*Syntax* Std\_ReturnType EthIf\_GetAndResetMeasurementData (

*Parameters (in)* MeasurementIdx Data index of measurement data

MeasurementReset

*Return value* Std\_ReturnType E\_OK: successful

<span id="page-85-2"></span>Needed

case.

surement data for selected measurement index.c

boolean MeasurementResetNeeded, uint32\* MeasurementDataPtr

**[SWS\_EthIf\_00310]** dThe function shall return E\_NOT\_OK if the requested measure-

**[SWS\_EthIf\_00312]** dThe function shall reset all existing measurement data to 0, if [MeasurementResetNeeded](#page-85-2) is true and measurement index is set to

**[SWS\_EthIf\_00313]** dAll measurement data which counts data shall not overrun.c

**[SWS\_EthIf\_00314]** dThe function shall accept NULL\_PTR. In this case the measure-

**[SWS\_EthIf\_00316]** dThe function shall be pre compile time configurable On/Off by

**[SWS\_EthIf\_00317]** dIf the VLAN is not active the Ethernet Interface shall increment

**[SWS\_EthIf\_00319]** dIf development error detection is enabled: The function shall check that the service [EthIf\\_Init](#page-83-2) was previously called. If the check fails, the func-

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Interface

*Parameters (out)* Result Result of verification, TRUE: configureation verified ok, FALSE:

*Description* Forwarded to EthSwt\_VerifyConfig. EthSwt\_VerifyConfig verifies the Switch Configuration

5

87 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

configuraton values found corrupted

depending on the HW-Architecture, HW-capability and the intended accuracy of this verification.

E\_NOT\_OK: Configuration verification not succeeded.

the configuration parameter: [EthIfGetAndResetMeasurementDataApi](#page-206-1).c

the corresponding measurement data and filter the message.c

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-61-3).c

*Syntax* Std\_ReturnType EthIf\_VerifyConfig ( uint8 SwitchIdx, boolean\* Result

<span id="page-86-1"></span>**[SWS\_EthIf\_91012] Definition of API function EthIf\_VerifyConfig** d

*Return value* Std\_ReturnType E\_OK: Configuration verificaton succeeded,

ment index is not supported.c

ment data shall not be copied.c

<span id="page-86-0"></span>**8.4.3.5 EthIf\_VerifyConfig**

*Service ID [hex]* 0x40

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthIf\_VerifyConfig

)

ETHIF\_MEAS\_ALL.c

4

**[SWS\_EthIf\_00305]** dThe function shall be compile time configurable On/Off by the

<span id="page-87-1"></span>**[SWS\_EthIf\_91013] Definition of API function EthIf\_SetForwardingMode** d

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

**[SWS\_EthIf\_00307]** dThe function shall be compile time configurable On/Off by the

88 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Return value* Std\_ReturnType E\_OK: stopping of frame forwarding succeeded,

configuration parameter: [EthIfSetForwardingModeApi](#page-212-0).c

*Description* Verifies the Switch Configuration. If Configuration is not valid, Switch is reconfigured.

mode True Forwarding enabled, False Forwarding disabled

E\_NOT\_OK: stopping of frame forwarding not succeeded.

configuration parameter: [EthIfVerifyConfigApi](#page-215-0).c

*Syntax* Std\_ReturnType EthIf\_SetForwardingMode ( uint8 SwitchIdx, boolean mode

*Available via* EthIf.h

<span id="page-87-0"></span>**8.4.3.6 EthIf\_SetForwardingMode**

*Service Name* EthIf\_SetForwardingMode

*Service ID [hex]* 0x41

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

c

<span id="page-88-0"></span>**8.4.3.7 EthIf\_ClearTrcvSignalQuality**

*Service Name* EthIf\_ClearTrcvSignalQuality

<span id="page-88-3"></span>)

*Service ID [hex]* 0x19

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

EthIfTransceiver given by [TrcvIdx](#page-88-3).c

<span id="page-88-1"></span>**8.4.3.8 EthIf\_ClearSwitchPortSignalQuality**

*Service Name* EthIf\_ClearSwitchPortSignalQuality

)

*Service ID [hex]* 0x1b

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous

c

**ity** d

*Sync/Async* Synchronous

<span id="page-88-7"></span>**[SWS\_EthIf\_91059] Definition of API function EthIf\_ClearTrcvSignalQuality** d

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

<span id="page-88-2"></span>Interface

**[SWS\_EthIf\_00400]** dThe function [EthIf\\_ClearTrcvSignalQuality](#page-88-2) shall clear the stored signal quality values (see [EthIf\\_SignalQualityResultType](#page-67-2)) of the

<span id="page-88-8"></span>**[SWS\_EthIf\_91060] Definition of API function EthIf\_ClearSwitchPortSignalQual-**

*Reentrancy* Reentrant for different Ethernet switch indexes and Ethernet Switch port indexes. Non reentrant

Interface

5

89 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-88-5"></span>SwitchIdx Index of the Ethernet switch within the context of the Ethernet

<span id="page-88-6"></span>SwitchPortIdx Index of the Ethernet switch port within the context of the Ethernet Interface

*Syntax* Std\_ReturnType EthIf\_ClearSwitchPortSignalQuality (

<span id="page-88-4"></span>uint8 SwitchIdx, uint8 SwitchPortIdx

for the same SwitchPortIdx.

E\_NOT\_OK: The signal quality cleared not successfully

*Syntax* Std\_ReturnType EthIf\_ClearTrcvSignalQuality ( uint8 TrcvIdx

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value* Std\_ReturnType E\_OK: The signal quality cleared successfully

*Description* Clear the stored signal quality of the link of the given Ethernet transceiver

E\_NOT\_OK: The signal quality cleared not successfully

4

**[SWS\_EthIf\_00404]** dThe function [EthIf\\_ClearSwitchPortSignalQuality](#page-88-4) shall clear the stored signal quality values (see [EthIf\\_SignalQualityResult-](#page-67-2)

*Return value* Std\_ReturnType E\_OK: The signal quality cleared successfully

*Description* Clear the stored signal quality of the link of the given Ethernet switch port

[Type](#page-67-2)) of the EthSwtPort given by [SwitchIdx](#page-88-5) and [SwitchPortIdx](#page-88-6).c

<span id="page-89-1"></span>**[SWS\_EthIf\_91138] Definition of API function EthIf\_ReleaseRxBuffer**

*Available via* EthIf.h

<span id="page-89-0"></span>**8.4.3.9 EthIf\_ReleaseRxBuffer**

*Status:* DRAFT

*Service ID [hex]* 0x9b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

*Sync/Async* Synchronous

*Upstream requirements:* [SRS\\_Eth\\_00169](#page-21-5)

*Service Name* EthIf\_ReleaseRxBuffer (draft)

<span id="page-89-3"></span>)

*Syntax* void EthIf\_ReleaseRxBuffer (

<span id="page-89-2"></span>PduIdType RxPduId

**Tags:** atp.Status=draft

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId *Parameters (in)* RxPduId Identifier of the received PDU.

*Description* Indication from the upper layer to release the lower layer reception buffer.

90 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

c

d

c

<span id="page-90-0"></span>**8.4.3.10 EthIf\_GetVersionInfo**

*Service Name* EthIf\_GetVersionInfo

*Service ID [hex]* 0x0b

*Return value* None

*Available via* EthIf.h

<span id="page-90-1"></span>**8.4.4 MacSec**

*Status:* DRAFT

*Parameters (in)*

*Service ID [hex]* 0x6d

*Parameters (inout)* None

*Sync/Async* Asynchronous

c

d

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void EthIf\_GetVersionInfo (

)

<span id="page-90-5"></span>**[SWS\_EthIf\_00082] Definition of API function EthIf\_GetVersionInfo** d

*Parameters (out)* VersionInfoPtr Version information of this module

*Description* Returns the version information of this module

<span id="page-90-2"></span>**8.4.4.1 EthIf\_SwitchMacSecUpdateSecY**

*Service Name* EthIf\_SwitchMacSecUpdateSecY (draft)

)

*Syntax* Std\_ReturnType EthIf\_SwitchMacSecUpdateSecY (

uint64 TxSci

<span id="page-90-3"></span>Std\_VersionInfoType\* VersionInfoPtr

<span id="page-90-4"></span>**[SWS\_EthIf\_91219] Definition of API function EthIf\_SwitchMacSecUpdateSecY**

const EthSwt\_MgmtInfoType\* MgmtInfoPtr, const Mka\_MacSecConfigType\* MACsecCfgPtr,

MgmtInfoPtr Pointer to the management information within the context of an

MACsecCfgPtr Pointer to the structure to configure a MACsec Entity (SecY)

TxSci Secure Channel Identifier for the MACsec's Transmission Secure

EthSwtPortIdx).

channel

5

91 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Ethernet Switch Driver. SwitchIdx in context of the EthIf (EthIf Switch/EthIfSwitchIdx), PortIdx in context of EthSwt (EthSwtPort/

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

4

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Requests the Ethernet Switch to update the SecY/PAC of the the provided port with the

<span id="page-91-1"></span>**[SWS\_EthIf\_91215] Definition of API function EthIf\_MacSecUpdateSecY**

const Mka\_MacSecConfigType\* MACsecCfgPtr,

Interface

channel

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Requests the Ethernet Inferface (MACsec per SW) or the Ethernet Transceiver to update the

Configuration file shall be provided to create the Secure Channel.

92 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

be provided to create the Secure Channel.

**Tags:** atp.Status=draft

has not been accepted

provided parameters. A Transmission Secure Channel with the provided SCI shall be

configured during the first call. A pointer to a MACsec Basic Parameters Configuration file shall

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

TxSci Secure Channel Identifier for the MACsec's Transmission Secure

SecY/PAC of the PHY with the provided parameters. A Transmission Secure Channel with the provided SCI shall be configured during the first call. A pointer to a MACsec Basic Parameters

MACsecCfgPtr Pointer to the structure to configure a MACsec Entity (SecY)

has not been accepted

*Parameters (out)* None

*Available via* EthIf.h

*Status:* DRAFT

*Parameters (in)*

*Service ID [hex]* 0x88

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Sync/Async* Asynchronous

<span id="page-91-0"></span>**8.4.4.2 EthIf\_MacSecUpdateSecY**

*Service Name* EthIf\_MacSecUpdateSecY (draft)

)

*Syntax* Std\_ReturnType EthIf\_MacSecUpdateSecY ( uint8 CtrlIdx,

uint64 TxSci

**Tags:** atp.Status=draft

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

c

d

c

<span id="page-92-0"></span>**8.4.4.3 EthIf\_SwitchMacSecUpdateSecYNotification**

*Service Name* EthIf\_SwitchMacSecUpdateSecYNotification (draft)

)

*Syntax* void EthIf\_SwitchMacSecUpdateSecYNotification (

Std\_ReturnType Result

*Description* Callback to notify that EthSwt\_MacSecUpdateSecY has finished.

**Tags:** atp.Status=draft

<span id="page-92-1"></span>**8.4.4.4 EthIf\_MacSecUpdateSecYNotification**

*Service Name* EthIf\_MacSecUpdateSecYNotification (draft)

)

*Syntax* void EthIf\_MacSecUpdateSecYNotification ( uint8 CtrlIdx, Std\_ReturnType Result

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

**SecYNotification** *Status:* DRAFT

*Service ID [hex]* 0x6b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

*Parameters (in)*

*Sync/Async* Synchronous

d

c

**tification**

d

*Status:* DRAFT

<span id="page-92-2"></span>**[SWS\_EthIf\_91217] Definition of callback function EthIf\_SwitchMacSecUpdate**

const EthSwt\_MgmtInfoType\* MgmtInfoPtr,

MgmtInfoPtr Pointer to the management information within the context of an

Result E\_OK: EthSwt\_MacSecUpdateSecY has finished and SecY is

EthSwtPortIdx).

SecY

<span id="page-92-3"></span>**[SWS\_EthIf\_91218] Definition of callback function EthIf\_MacSecUpdateSecYNo-**

5

93 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Ethernet Switch Driver. SwitchIdx in context of the EthIf (EthIf Switch/EthIfSwitchIdx), PortIdx in context of EthSwt (EthSwtPort/

updated with the provided parameters of EthSwt\_MacSecUpdate

E\_NOT\_OK: SecY has not been updated with the provided

parameters of EthSwt\_MacSecUpdateSecY.

4

Interface

SecY

<span id="page-93-1"></span>**[SWS\_EthIf\_91220] Definition of API function EthIf\_SwitchMacSecInitRxSc**

const EthSwt\_MgmtInfoType\* MgmtInfoPtr,

MgmtInfoPtr Pointer to the management information within the context of an

Sci Secure Channel Identifier for the MACsec's Reception Secure

EthSwtPortIdx).

has not been accepted

channel

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Requests the Ethernet Switch Driver to configure a Reception Secure Channel for the given

5

94 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Ethernet Switch Driver. SwitchIdx in context of the EthIf (EthIf Switch/EthIfSwitchIdx), PortIdx in context of EthSwt (EthSwtPort/

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

updated with the provided parameters of EthTrcv\_MacSecUpdate

E\_NOT\_OK: SecY has not been updated with the provided

parameters of EthTrcv\_MacSecUpdateSecY.

Result E\_OK: EthTrcv\_MacSecUpdateSecY has finished and SecY is

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

*Description* Callback to notify that EthTrcv\_MacSecUpdateSecY finished.

**Tags:** atp.Status=draft

*Service ID [hex]* 0x6c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

*Status:* DRAFT

*Parameters (in)*

*Service ID [hex]* 0x6e

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

<span id="page-93-0"></span>**8.4.4.5 EthIf\_SwitchMacSecInitRxSc**

*Service Name* EthIf\_SwitchMacSecInitRxSc (draft)

)

*Syntax* Std\_ReturnType EthIf\_SwitchMacSecInitRxSc (

Secure Channel Identifier. **Tags:** atp.Status=draft

uint64 Sci

*Parameters (in)*

c

d

*Sync/Async* Synchronous

4

<span id="page-94-1"></span>**[SWS\_EthIf\_91211] Definition of API function EthIf\_MacSecInitRxSc**

*Available via* EthIf.h

<span id="page-94-0"></span>**8.4.4.6 EthIf\_MacSecInitRxSc**

*Service Name* EthIf\_MacSecInitRxSc (draft)

)

*Syntax* Std\_ReturnType EthIf\_MacSecInitRxSc ( uint8 CtrlIdx, uint64 Sci

**Tags:** atp.Status=draft

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

Sci Secure Channel Identifier for the MACsec's Reception Secure

has not been accepted

configure a Reception Secure Channel for the given Secure Channel Identifier.

Interface

channel

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

95 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Description* Requests the Ethernet Inferface (MACsec per SW) or the Ethernet Transceiver Driver to

*Status:* DRAFT

*Parameters (in)*

*Service ID [hex]* 0x87

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Sync/Async* Synchronous

c

d

c

<span id="page-95-0"></span>**8.4.4.7 EthIf\_SwitchMacSecResetRxSc**

*Service Name* EthIf\_SwitchMacSecResetRxSc (draft)

)

*Syntax* Std\_ReturnType EthIf\_SwitchMacSecResetRxSc (

uint64 Sci

**Tags:** atp.Status=draft

*Status:* DRAFT

*Parameters (in)*

*Service ID [hex]* 0x6f

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Status:* DRAFT

*Service ID [hex]* 0x86

*Sync/Async* Synchronous

<span id="page-95-1"></span>**8.4.4.8 EthIf\_MacSecResetRxSc**

*Service Name* EthIf\_MacSecResetRxSc (draft)

)

*Syntax* Std\_ReturnType EthIf\_MacSecResetRxSc ( uint8 CtrlIdx, uint64 Sci

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

5

96 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Sync/Async* Synchronous

d

c

d

<span id="page-95-3"></span>**[SWS\_EthIf\_91221] Definition of API function EthIf\_SwitchMacSecResetRxSc**

const EthSwt\_MgmtInfoType\* MgmtInfoPtr,

MgmtInfoPtr Pointer to the management information within the context of an

Sci Secure Channel Identifier for the MACsec's Reception Secure

EthSwtPortIdx).

has not been accepted

channel

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Requests the Ethernet Switch Driver to reset to default the MACsec values of the Reception Secure Channel for the given Secure Channel Identifier.

<span id="page-95-2"></span>**[SWS\_EthIf\_91213] Definition of API function EthIf\_MacSecResetRxSc**

Ethernet Switch Driver. SwitchIdx in context of the EthIf (EthIf Switch/EthIfSwitchIdx), PortIdx in context of EthSwt (EthSwtPort/

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

4

*Parameters (in)*

c

d

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Status:* DRAFT

Identifier.

<span id="page-96-0"></span>**8.4.4.9 EthIf\_SwitchMacSecAddTxSa**

*Service Name* EthIf\_SwitchMacSecAddTxSa (draft)

)

*Service ID [hex]* 0x70

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType EthIf\_SwitchMacSecAddTxSa (

boolean Active

uint8 An, uint64 NextPn, uint32 Ssci,

**Tags:** atp.Status=draft

Interface

channel

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Requests the Ethernet Inferface (MACsec per SW) or the Ethernet Transceiver Driver to reset

<span id="page-96-1"></span>**[SWS\_EthIf\_91222] Definition of API function EthIf\_SwitchMacSecAddTxSa**

const EthSwt\_MgmtInfoType\* MgmtInfoPtr,

const Mka\_SakKeyPtrType\* KeysPtr,

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

Sci Secure Channel Identifier for the MACsec's Reception Secure

to default the MACsec values of the Reception Secure Channel for the given Secure Channel

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's transmission secure

the MACsec's transmission secure association

NextPn Next accepted Packet Number in the MACsec's transmission

Active Boolean to enable/disable the MACsec's transmission secure

EthSwtPortIdx).

secure association Ssci Short Secure Channel Identifiert used in the MACsec's transmission secure association KeysPtr Pointer to the SAKs Key (and needed Key information) to use in

association

association

5

97 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Ethernet Switch Driver. SwitchIdx in context of the EthIf (EthIf Switch/EthIfSwitchIdx), PortIdx in context of EthSwt (EthSwtPort/

has not been accepted

4

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Requests the Ethernet Switch Driver to create a Transmission Secure Association in the

<span id="page-97-1"></span>**[SWS\_EthIf\_91206] Definition of API function EthIf\_MacSecAddTxSa**

const Mka\_SakKeyPtrType\* KeysPtr,

**Tags:** atp.Status=draft

has not been accepted

provided port. The Short Secure Channel Identifier is included to support XPN configurations.

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

An Association Number to use in the MACsec's transmission secure

the MACsec's transmission secure association

NextPn Next accepted Packet Number in the MACsec's transmission

Active Boolean to enable/disable the MACsec's transmission secure

has not been accepted

Interface

association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

5

98 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

secure association Ssci Short Secure Channel Identifiert used in the MACsec's transmission secure association KeysPtr Pointer to the SAKs Key (and needed Key information) to use in

*Parameters (out)* None

*Available via* EthIf.h

*Status:* DRAFT

<span id="page-97-0"></span>**8.4.4.10 EthIf\_MacSecAddTxSa**

*Service Name* EthIf\_MacSecAddTxSa (draft)

)

*Service ID [hex]* 0x85

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType EthIf\_MacSecAddTxSa ( uint8 CtrlIdx, uint8 An, uint64 NextPn, uint32 Ssci,

boolean Active

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

c

d

4 *Description* Requests the Ethernet Inferface (MACsec per SW) or the Ethernet Transceiver Driver to create

<span id="page-98-1"></span>**[SWS\_EthIf\_91223] Definition of callback function EthIf\_SwitchMacSecAddTxSa**

const EthSwt\_MgmtInfoType\* MgmtInfoPtr,

included to support XPN configurations.

**Tags:** atp.Status=draft

<span id="page-98-0"></span>**8.4.4.11 EthIf\_SwitchMacSecAddTxSaNotification**

*Service Name* EthIf\_SwitchMacSecAddTxSaNotification (draft)

)

*Syntax* void EthIf\_SwitchMacSecAddTxSaNotification (

Std\_ReturnType Result

*Description* Callback to notify that EthSwt\_MacSecAddTxSa has finished.

**Tags:** atp.Status=draft

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

*Available via* EthIf.h

c

d

c

**Notification**

*Parameters (in)*

*Status:* DRAFT

*Service ID [hex]* 0x71

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

*Sync/Async* Synchronous

a Transmission Secure Association in the Transceiver. The Short Secure Channel Identifier is

MgmtInfoPtr Pointer to the management information within the context of an

Result E\_OK: EthSwt\_MacSecAddTxSa has finished and Transmission Secure Association is created

through EthSwt\_MacSecAddTxSa.

EthSwtPortIdx).

99 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Ethernet Switch Driver. SwitchIdx in context of the EthIf (EthIf Switch/EthIfSwitchIdx), PortIdx in context of EthSwt (EthSwtPort/

E\_NOT\_OK: The Transmission Secure Association is not created

<span id="page-99-0"></span>**8.4.4.12 EthIf\_MacSecAddTxSaNotification**

*Service Name* EthIf\_MacSecAddTxSaNotification (draft)

)

*Syntax* void EthIf\_MacSecAddTxSaNotification ( uint8 CtrlIdx, Std\_ReturnType Result

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

*Description* Callback to notify that EthTrcv\_MacSecAddTxSa has finished.

**Tags:** atp.Status=draft

<span id="page-99-1"></span>**8.4.4.13 EthIf\_SwitchMacSecUpdateTxSa**

*Service Name* EthIf\_SwitchMacSecUpdateTxSa (draft)

)

uint8 An, uint64 NextPn, boolean Active

*Syntax* Std\_ReturnType EthIf\_SwitchMacSecUpdateTxSa (

**cation**

d

c

d

*Status:* DRAFT

*Parameters (in)*

*Service ID [hex]* 0x72

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

*Status:* DRAFT

*Service ID [hex]* 0x73

*Sync/Async* Synchronous

*Sync/Async* Synchronous

<span id="page-99-2"></span>**[SWS\_EthIf\_91224] Definition of callback function EthIf\_MacSecAddTxSaNotifi-**

Interface

<span id="page-99-3"></span>**[SWS\_EthIf\_91225] Definition of API function EthIf\_SwitchMacSecUpdateTxSa**

const EthSwt\_MgmtInfoType\* MgmtInfoPtr,

5

100 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

Result E\_OK: EthTrcv\_MacSecAddTxSa has finished and Transmission Secure Association is created

through EthTrcv\_MacSecAddTxSa.

E\_NOT\_OK: The Transmission Secure Association is not created

4

EthSwtPortIdx).

secure association

has not been accepted

association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Requests the Ethernet Switch Driver to update the Transmission Secure Association with the

<span id="page-100-1"></span>**[SWS\_EthIf\_91216] Definition of API function EthIf\_MacSecUpdateTxSa**

**Tags:** atp.Status=draft

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's transmission secure

NextPn Next accepted Packet Number in the MACsec's transmission

Active Boolean to enable/disable the MACsec's transmission secure

given Packet Number. The Active parameter is included to change the specified AN status.

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

An Association Number to use in the MACsec's transmission secure

NextPn Next accepted Packet Number in the MACsec's transmission

Active Boolean to enable/disable the MACsec's transmission secure

Interface

association

association

5

101 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

secure association

Ethernet Switch Driver. SwitchIdx in context of the EthIf (EthIf Switch/EthIfSwitchIdx), PortIdx in context of EthSwt (EthSwtPort/

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

*Parameters (in)*

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Status:* DRAFT

*Service ID [hex]* 0x84

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous

<span id="page-100-0"></span>**8.4.4.14 EthIf\_MacSecUpdateTxSa**

*Service Name* EthIf\_MacSecUpdateTxSa (draft)

)

*Syntax* Std\_ReturnType EthIf\_MacSecUpdateTxSa ( uint8 CtrlIdx, uint8 An, uint64 NextPn, boolean Active

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

c

d

4

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Requests the Ethernet Inferface (MACsec per SW) or the Ethernet Transceiver Driver to update

<span id="page-101-1"></span>**[SWS\_EthIf\_91226] Definition of API function EthIf\_SwitchMacSecDeleteTxSa**

const EthSwt\_MgmtInfoType\* MgmtInfoPtr,

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

by the provided Association Number.

**Tags:** atp.Status=draft

included to change the specified AN status.

**Tags:** atp.Status=draft

<span id="page-101-0"></span>**8.4.4.15 EthIf\_SwitchMacSecDeleteTxSa**

*Service Name* EthIf\_SwitchMacSecDeleteTxSa (draft)

)

uint8 An

*Syntax* Std\_ReturnType EthIf\_SwitchMacSecDeleteTxSa (

has not been accepted

the Transmission Secure Association with the given Packet Number. The Active parameter is

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's transmission secure

EthSwtPortIdx).

has not been accepted

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Switch Driver to remove the Transmission Secure Association identified

102 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Ethernet Switch Driver. SwitchIdx in context of the EthIf (EthIf Switch/EthIfSwitchIdx), PortIdx in context of EthSwt (EthSwtPort/

*Parameters (out)* None

*Available via* EthIf.h

*Status:* DRAFT

*Parameters (in)*

*Service ID [hex]* 0x74

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Sync/Async* Synchronous

c

d

c

<span id="page-102-0"></span>**8.4.4.16 EthIf\_MacSecDeleteTxSa**

*Service Name* EthIf\_MacSecDeleteTxSa (draft)

)

<span id="page-102-1"></span>**8.4.4.17 EthIf\_SwitchMacSecAddRxSa**

*Service Name* EthIf\_SwitchMacSecAddRxSa (draft)

)

*Service ID [hex]* 0x75

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType EthIf\_SwitchMacSecAddRxSa (

boolean Active

uint8 An, uint64 LowestPn, uint32 Ssci,

*Syntax* Std\_ReturnType EthIf\_MacSecDeleteTxSa ( uint8 CtrlIdx, uint8 An

**Tags:** atp.Status=draft

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

An Association Number to use in the MACsec's transmission secure

Interface

association

has not been accepted

the Transmission Secure Association identified by the provided Association Number.

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Inferface (MACsec per SW) or the Ethernet Transceiver Driver to remove

<span id="page-102-3"></span>**[SWS\_EthIf\_91227] Definition of API function EthIf\_SwitchMacSecAddRxSa**

const EthSwt\_MgmtInfoType\* MgmtInfoPtr,

5

103 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

const Mka\_SakKeyPtrType\* KeysPtr,

*Status:* DRAFT

*Parameters (in)*

*Service ID [hex]* 0x16

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Status:* DRAFT

*Sync/Async* Synchronous

d

c

d

<span id="page-102-2"></span>**[SWS\_EthIf\_91208] Definition of API function EthIf\_MacSecDeleteTxSa**

4

EthSwtPortIdx).

secure association

secure association

association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Switch Driver to create a Reception Secure Association in the provided

<span id="page-103-1"></span>**[SWS\_EthIf\_91205] Definition of API function EthIf\_MacSecAddRxSa**

const Mka\_SakKeyPtrType\* KeysPtr,

**Tags:** atp.Status=draft

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's reception secure

LowestPn Lowest accepted Packet Number in the MACsec's reception

Ssci Short Secure Channel Identifiert used in the MACsec's reception

KeysPtr Pointer to the SAKs Key (and needed Key information) to use in the MACsec's reception secure association

Active Boolean to enable/disable the MACsec's reception secure

has not been accepted

Port. The Short Secure Channel Identifier is included to support XPN configurations.

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

An Association Number to use in the MACsec's reception secure

Interface

association 5

104 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Ethernet Switch Driver. SwitchIdx in context of the EthIf (EthIf Switch/EthIfSwitchIdx), PortIdx in context of EthSwt (EthSwtPort/

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

*Parameters (in)*

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Status:* DRAFT

<span id="page-103-0"></span>**8.4.4.18 EthIf\_MacSecAddRxSa**

*Service Name* EthIf\_MacSecAddRxSa (draft)

)

*Service ID [hex]* 0x83

*Parameters (in)*

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType EthIf\_MacSecAddRxSa ( uint8 CtrlIdx, uint8 An, uint64 LowestPn, uint32 Ssci,

boolean Active

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

c

d

4

LowestPn Lowest accepted Packet Number in the MACsec's reception

Ssci Short Secure Channel Identifiert used in the MACsec's reception

KeysPtr Pointer to the SAKs Key (and needed Key information) to use in the MACsec's reception secure association

Active Boolean to enable/disable the MACsec's reception secure

has not been accepted

Reception Secure Association in the Transceiver. The Short Secure Channel Identifier is

MgmtInfoPtr Pointer to the management information within the context of an

Result E\_OK: EthSwt\_MacSecAddRxSa has finished and Reception Secure Association is created

through EthSwt\_MacSecAddRxSa.

EthSwtPortIdx).

5

105 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Ethernet Switch Driver. SwitchIdx in context of the EthIf (EthIf Switch/EthIfSwitchIdx), PortIdx in context of EthSwt (EthSwtPort/

E\_NOT\_OK: The Reception Secure Association is not created

secure association

secure association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Inferface (MACsec per SW) or the Ethernet Transceiver Driver to create a

<span id="page-104-1"></span>**[SWS\_EthIf\_91228] Definition of callback function EthIf\_SwitchMacSecAddRxSa**

const EthSwt\_MgmtInfoType\* MgmtInfoPtr,

included to support XPN configurations.

**Tags:** atp.Status=draft

<span id="page-104-0"></span>**8.4.4.19 EthIf\_SwitchMacSecAddRxSaNotification**

*Service Name* EthIf\_SwitchMacSecAddRxSaNotification (draft)

)

*Syntax* void EthIf\_SwitchMacSecAddRxSaNotification (

Std\_ReturnType Result

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

c

d

**Notification**

*Parameters (in)*

*Status:* DRAFT

*Service ID [hex]* 0x76

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous

4

<span id="page-105-1"></span>**[SWS\_EthIf\_91229] Definition of callback function EthIf\_MacSecAddRxSaNotifi-**

Interface

106 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

through EthTrcv\_MacSecAddRxSa.

E\_NOT\_OK: The Reception Secure Association is not created

Result E\_OK: EthTrcv\_MacSecAddRxSa has finished and Reception Secure Association is created

*Description* Callback to notify that EthSwt\_MacSecAddRxSa finished. **Tags:** atp.Status=draft

<span id="page-105-0"></span>**8.4.4.20 EthIf\_MacSecAddRxSaNotification**

*Service Name* EthIf\_MacSecAddRxSaNotification (draft)

)

*Syntax* void EthIf\_MacSecAddRxSaNotification ( uint8 CtrlIdx, Std\_ReturnType Result

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

*Description* Callback to notify that EthTrcv\_MacSecAddRxSa has finished

**Tags:** atp.Status=draft

*Available via* EthIf.h

c

**cation**

d

c

*Status:* DRAFT

*Parameters (in)*

*Service ID [hex]* 0x77

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

*Sync/Async* Synchronous

<span id="page-106-0"></span>**8.4.4.21 EthIf\_SwitchMacSecUpdateRxSa**

*Service Name* EthIf\_SwitchMacSecUpdateRxSa (draft)

)

uint8 An, uint64 LowestPn, boolean Active

**Tags:** atp.Status=draft

*Syntax* Std\_ReturnType EthIf\_SwitchMacSecUpdateRxSa (

*Status:* DRAFT

*Service ID [hex]* 0x78

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

c

*Parameters (in)*

*Sync/Async* Synchronous

d

<span id="page-106-1"></span>**[SWS\_EthIf\_91230] Definition of API function EthIf\_SwitchMacSecUpdateRxSa**

const EthSwt\_MgmtInfoType\* MgmtInfoPtr,

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's reception secure

LowestPn Lowest accepted Packet Number in the MACsec's reception

Active Boolean to enable/disable the MACsec's reception secure

has not been accepted

Packet Number. The Active parameter is included to change the specified AN status.

EthSwtPortIdx).

secure association

association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Switch Driver to update the Reception Secure Association with the given

107 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Ethernet Switch Driver. SwitchIdx in context of the EthIf (EthIf Switch/EthIfSwitchIdx), PortIdx in context of EthSwt (EthSwtPort/

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

<span id="page-107-0"></span>**8.4.4.22 EthIf\_MacSecUpdateRxSa**

*Service Name* EthIf\_MacSecUpdateRxSa (draft)

)

*Syntax* Std\_ReturnType EthIf\_MacSecUpdateRxSa ( uint8 CtrlIdx, uint8 An, uint64 LowestPn, boolean Active

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

An Association Number to use in the MACsec's reception secure

LowestPn Lowest accepted Packet Number in the MACsec's reception

Active Boolean to enable/disable the MACsec's reception secure

has not been accepted

the Reception Secure Association with the given Packet Number. The Active parameter is

Interface

association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Inferface (MACsec per SW) or the Ethernet Transceiver Driver to update

108 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

included to change the specified AN status.

**Tags:** atp.Status=draft

secure association

*Status:* DRAFT

*Service ID [hex]* 0x82

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Parameters (in)*

*Sync/Async* Synchronous

d

c

<span id="page-107-1"></span>**[SWS\_EthIf\_91214] Definition of API function EthIf\_MacSecUpdateRxSa**

<span id="page-108-0"></span>**8.4.4.23 EthIf\_SwitchMacSecDeleteRxSa**

*Service Name* EthIf\_SwitchMacSecDeleteRxSa (draft)

)

uint8 An

*Syntax* Std\_ReturnType EthIf\_SwitchMacSecDeleteRxSa (

the provided Association Number.

**Tags:** atp.Status=draft

*Status:* DRAFT

*Parameters (in)*

*Service ID [hex]* 0x79

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Status:* DRAFT

*Service ID [hex]* 0x81

*Sync/Async* Synchronous

<span id="page-108-1"></span>**8.4.4.24 EthIf\_MacSecDeleteRxSa**

*Service Name* EthIf\_MacSecDeleteRxSa (draft)

)

*Syntax* Std\_ReturnType EthIf\_MacSecDeleteRxSa ( uint8 CtrlIdx, uint8 An

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

5

109 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Sync/Async* Synchronous

d

c

d

<span id="page-108-3"></span>**[SWS\_EthIf\_91231] Definition of API function EthIf\_SwitchMacSecDeleteRxSa**

const EthSwt\_MgmtInfoType\* MgmtInfoPtr,

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's reception secure

has not been accepted

EthSwtPortIdx).

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Switch Driver to remove the Reception Secure Association identified by

<span id="page-108-2"></span>**[SWS\_EthIf\_91207] Definition of API function EthIf\_MacSecDeleteRxSa**

Ethernet Switch Driver. SwitchIdx in context of the EthIf (EthIf Switch/EthIfSwitchIdx), PortIdx in context of EthSwt (EthSwtPort/

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

4

*Parameters (in)*

c

**Pn**

d

c

*Status:* DRAFT

*Parameters (in)*

*Service ID [hex]* 0x7a

*Parameters (inout)* None

*Available via* EthIf.h

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

Interface

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Inferface (MACsec per SW) or the Ethernet Transceiver Driver to remove

<span id="page-109-1"></span>**[SWS\_EthIf\_91232] Definition of API function EthIf\_SwitchMacSecGetTxSaNext**

const EthSwt\_MgmtInfoType\* MgmtInfoPtr,

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's reception secure

EthSwtPortIdx).

association

Entity (SecY)

has not been accepted

*Parameters (out)* NextPnPtr Pointer to the Next Packet Number read out from the MACsec

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Switch Driver to return the Packet Number that is used for the next packet

110 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Ethernet Switch Driver. SwitchIdx in context of the EthIf (EthIf Switch/EthIfSwitchIdx), PortIdx in context of EthSwt (EthSwtPort/

**Tags:** atp.Status=draft

<span id="page-109-0"></span>**8.4.4.25 EthIf\_SwitchMacSecGetTxSaNextPn**

*Service Name* EthIf\_SwitchMacSecGetTxSaNextPn (draft)

)

uint8 An,

*Syntax* Std\_ReturnType EthIf\_SwitchMacSecGetTxSaNextPn (

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

in the given Transmission Secure Association.

**Tags:** atp.Status=draft

uint64\* NextPnPtr

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

An Association Number to use in the MACsec's reception secure

has not been accepted

the Reception Secure Association identified by the provided Association Number.

<span id="page-110-0"></span>**8.4.4.26 EthIf\_MacSecGetTxSaNextPn**

*Service Name* EthIf\_MacSecGetTxSaNextPn (draft)

Association.

**Tags:** atp.Status=draft

<span id="page-110-1"></span>**8.4.4.27 EthIf\_SwitchMacSecGetMacSecStatistics**

*Service Name* EthIf\_SwitchMacSecGetMacSecStatistics (draft)

)

*Syntax* Std\_ReturnType EthIf\_SwitchMacSecGetMacSecStatistics (

const EthSwt\_MgmtInfoType\* MgmtInfoPtr, Mka\_Stats\_SecYType\* MacSecStatsPtr

5

111 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

)

*Syntax* Std\_ReturnType EthIf\_MacSecGetTxSaNextPn ( uint8 CtrlIdx, uint8 An,

uint64\* NextPnPtr

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

*Status:* DRAFT

*Parameters (in)*

*Service ID [hex]* 0x90

*Parameters (inout)* None

*Available via* EthIf.h

*Sync/Async* Synchronous

d

c

d

**Statistics**

*Status:* DRAFT

*Service ID [hex]* 0x7b

*Sync/Async* Asynchronous

<span id="page-110-3"></span>**[SWS\_EthIf\_91210] Definition of API function EthIf\_MacSecGetTxSaNextPn**

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

An Association Number to use in the MACsec's reception secure

Interface

association

Entity (SecY)

has not been accepted

the Packet Number that is used for the next packet in the given Transmission Secure

*Parameters (out)* NextPnPtr Pointer to the Next Packet Number read out from the MACsec

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Inferface (MACsec per SW) or the Ethernet Transceiver Driver to return

<span id="page-110-2"></span>**[SWS\_EthIf\_91233] Definition of API function EthIf\_SwitchMacSecGetMacSec**

Ethernet Switch Driver. SwitchIdx in context of the EthIf (EthIf Switch/EthIfSwitchIdx), PortIdx in context of EthSwt (EthSwtPort/

4

*Parameters (in)* MgmtInfoPtr Pointer to the management information within the context of an

*Parameters (out)* MacSecStatsPtr Pointer to a structure including the MACsec statistics of an MKA participant *Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet switch Driver to provide MACsec statistics. The result is returned through

<span id="page-111-1"></span>**[SWS\_EthIf\_91209] Definition of API function EthIf\_MacSecGetMacSecStatistics**

*Parameters (in)* CtrlIdx Index of the Ethernet controller within the context of the Ethernet Interface

*Parameters (out)* MacSecStatsPtr Pointer to a structure including the MACsec statistics of an MKA participant *Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Inferface (MACsec per SW) or the Ethernet Transceiver Driver to provide

112 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

has not been accepted

MACsec statistics. The result is returned through EthIf\_MacSecGetMacSecStatistics

EthIf\_SwitchMacSecGetMacSecStatisticsNotification

**Tags:** atp.Status=draft

<span id="page-111-0"></span>**8.4.4.28 EthIf\_MacSecGetMacSecStatistics**

*Service Name* EthIf\_MacSecGetMacSecStatistics (draft)

Notification

**Tags:** atp.Status=draft

)

*Syntax* Std\_ReturnType EthIf\_MacSecGetMacSecStatistics (

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

Mka\_Stats\_SecYType\* MacSecStatsPtr

uint8 CtrlIdx,

EthSwtPortIdx).

has not been accepted

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

*Parameters (inout)* None

*Available via* EthIf.h

*Status:* DRAFT

*Service ID [hex]* 0x89

*Parameters (inout)* None

*Available via* EthIf.h

*Sync/Async* Asynchronous

c

d

c

<span id="page-112-0"></span>**8.4.4.29 EthIf\_SwitchMacSecOperational**

*Service Name* EthIf\_SwitchMacSecOperational (draft)

)

*Syntax* Std\_ReturnType EthIf\_SwitchMacSecOperational (

**Tags:** atp.Status=draft

boolean MacSecOperational

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

*Status:* DRAFT

*Parameters (in)*

*Service ID [hex]* 0x7e

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Status:* DRAFT

*Service ID [hex]* 0x1c

*Sync/Async* Synchronous

<span id="page-112-1"></span>**8.4.4.30 EthIf\_MacSecOperational**

*Service Name* EthIf\_MacSecOperational (draft)

)

*Syntax* Std\_ReturnType EthIf\_MacSecOperational ( uint8 CtrlIdx,

boolean MacSecOperational

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

<span id="page-112-2"></span>5

113 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Sync/Async* Synchronous

d

c

d

<span id="page-112-4"></span>**[SWS\_EthIf\_91236] Definition of API function EthIf\_SwitchMacSecOperational**

const EthSwt\_MgmtInfoType\* MgmtInfoPtr,

MgmtInfoPtr Pointer to the management information within the context of an

EthSwtPortIdx).

has not been accepted

MacSecOperational Boolean to notify if MACsec is operational

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* To inform EthIf that MacSec is operational and that EthSM can be notified. (Switch case)

<span id="page-112-3"></span>**[SWS\_EthIf\_91212] Definition of API function EthIf\_MacSecOperational**

Ethernet Switch Driver. SwitchIdx in context of the EthIf (EthIf Switch/EthIfSwitchIdx), PortIdx in context of EthSwt (EthSwtPort/

4

*Parameters (in)*

**PortEnabled**

*Parameters (in)*

*Status:* DRAFT

*Service ID [hex]* 0x7f

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Sync/Async* Synchronous

c

d

c

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

Interface

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* To inform EthIf that MacSec is operational and that EthSM can be informed. (Ethernet Inferface

<span id="page-113-1"></span>**[SWS\_EthIf\_91237] Definition of API function EthIf\_SwitchMacSecSetControlled**

MgmtInfoPtr Pointer to the management information within the context of an

EthSwtPortIdx).

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

114 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

ControlledPortEnabled Boolean to activate the Controlled Port of the PAE

has not been accepted

Ethernet Switch Driver. SwitchIdx in context of the EthIf (EthIf Switch/EthIfSwitchIdx), PortIdx in context of EthSwt (EthSwtPort/

*Syntax* Std\_ReturnType EthIf\_SwitchMacSecSetControlledPortEnabled ( const EthSwt\_MgmtInfoType\* MgmtInfoPtr,

boolean ControlledPortEnabled

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

*Description* Requests to set the Controlled Port enabled parameter of a PAE.

**Tags:** atp.Status=draft

(MACsec per SW) or the Ethernet Transceiver Driver)

**Tags:** atp.Status=draft

<span id="page-113-0"></span>**8.4.4.31 EthIf\_SwitchMacSecSetControlledPortEnabled**

*Service Name* EthIf\_SwitchMacSecSetControlledPortEnabled (draft)

)

MacSecOperational Boolean to notify if MACsec is operational

has not been accepted

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

<span id="page-114-0"></span>**8.4.4.32 EthIf\_MacSecSetControlledPortEnabled**

*Service Name* EthIf\_MacSecSetControlledPortEnabled (draft)

)

uint8 CtrlIdx,

*Syntax* Std\_ReturnType EthIf\_MacSecSetControlledPortEnabled (

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

*Description* Requests to set the Controlled Port enabled parameter of a PAE.

*Syntax* Std\_ReturnType EthIf\_GetSwitchPortWakeupReason ( uint8 SwitchIdx, uint8 SwitchPortIdx,

**Tags:** atp.Status=draft

<span id="page-114-2"></span>**8.4.5.1 EthIf\_GetSwitchPortWakeupReason**

*Service Name* EthIf\_GetSwitchPortWakeupReason

)

boolean ControlledPortEnabled

**abled**

d

c

**son** d

*Status:* DRAFT

*Parameters (in)*

*Service ID [hex]* 0x80

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

<span id="page-114-1"></span>**8.4.5 Switch driver**

*Service ID [hex]* 0x67

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Sync/Async* Synchronous

<span id="page-114-4"></span>**[SWS\_EthIf\_91238] Definition of API function EthIf\_MacSecSetControlledPortEn-**

Interface

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

<span id="page-114-5"></span>**[SWS\_EthIf\_91005] Definition of API function EthIf\_GetSwitchPortWakeupRea-**

EthTrcv\_WakeupReasonType\* WakeupReasonPtr

<span id="page-114-3"></span>5

115 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

ControlledPortEnabled Boolean to activate the Controlled Port of the PAE

has not been accepted

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

4

*Parameters (in)*

c

*Parameters (inout)* None

*Available via* EthIf.h

*Upstream requirements:* [SRS\\_Eth\\_00107](#page-20-8)

respective Ethernet Controller Driver.c

<span id="page-115-0"></span>**8.4.5.2 EthIf\_StoreConfiguration**

*Service Name* EthIf\_StoreConfiguration

*Service ID [hex]* 0x2c

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-115-2"></span>)

<span id="page-115-1"></span>**[SWS\_EthIf\_00490]**

Driver (EthIfSwitchIdx).c

Interface

been accepted.

been accepted.

*Parameters (out)* WakeupReasonPtr Pointer to structure of least recent wakeup event, which was

*Description* This function obtains the wake up reasons of the indexed Ethernet switch port by calling Eth

dThe function [EthIf\\_GetSwitchPortWakeupReason](#page-114-3) shall forward the call to function EthSwt\_GetSwitchPortWakeupReason of the corresponding Ethernet Switch

**[SWS\_EthIf\_00134]** dThe function [EthIf\\_SetPhysAddr](#page-70-3) shall forward the call to the

<span id="page-115-3"></span>**[SWS\_EthIf\_00214] Definition of API function EthIf\_StoreConfiguration** d

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

*Description* Trigger the storage/reset of the configuration of the learned MAC/Port tables of a switch in a

5

116 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

E\_NOT\_OK: Storage/Reset request not accepted

*Syntax* Std\_ReturnType EthIf\_StoreConfiguration ( uint8 SwitchIdx

*Return value* Std\_ReturnType E\_OK: Storage/Reset request accepted

persistent manner and will be used by e.g. CDD.

*Return value* Std\_ReturnType E\_OK: Ethernet switch port wake up reason request has

Swt\_GetSwitchPortWakeupReason().

SwitchIdx Index of the Ethernet switch within the context of the Ethernet

detected by the Ethernet switch port

E\_NOT\_OK: Ethernet switch port wake up reason request has not

SwitchPortIdx Index of the Ethernet switch port index in the context of the Ethernet switch driver

4

**[SWS\_EthIf\_00215]** dThe function [EthIf\\_StoreConfiguration](#page-115-2) shall trigger to

**[SWS\_EthIf\_00216]** dThe function shall be pre compile time configurable On/Off by

<span id="page-116-2"></span>**[SWS\_EthIf\_00219] Definition of API function EthIf\_ResetConfiguration** d

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

not accepted

Ethernet switch in a persistent manner. This could be used by e.g. a CDD. The statically

E\_NOT\_OK: Request to persistently reset the MAC/Port table was

*Return value* Std\_ReturnType E\_OK: Request to persistently reset the MAC/Port table was accepted

*Description* The function shall request to reset the configuration of the learned MAC/Port tables of a

**[SWS\_EthIf\_00220]** dThe function [EthIf\\_ResetConfiguration](#page-116-1) shall trigger to re-

**[SWS\_EthIf\_00221]** dThe function shall be pre compile time configurable On/Off by

117 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

configured entries shall still remain.

the configuration parameter: EthIfResetConfigurationApi.c

set the learned MAC/Port tables of a Ethernet switch.c

store the learned MAC/Port tables of a Ethernet switch.c

the configuration parameter: EthIfStoreConfigurationApi.c

*Syntax* Std\_ReturnType EthIf\_ResetConfiguration ( uint8 SwitchIdx

*Available via* EthIf.h

<span id="page-116-0"></span>**8.4.5.3 EthIf\_ResetConfiguration**

*Service Name* EthIf\_ResetConfiguration

*Service ID [hex]* 0x2d

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-116-1"></span>)

c

<span id="page-117-0"></span>**8.4.5.4 EthIf\_SwitchPortGroupRequestMode**

*Service Name* EthIf\_SwitchPortGroupRequestMode

*Return value* Std\_ReturnType E\_OK: success

)

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

ETH\_MODE\_ACTIVE.c

EthSwtPort:

c

c

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_SwitchPortGroupRequestMode (

Eth\_ModeType PortMode

**Mode** d

<span id="page-117-4"></span>**[SWS\_EthIf\_91102] Definition of API function EthIf\_SwitchPortGroupRequest**

<span id="page-117-1"></span>[EthIf\\_SwitchPortGroupIdxType](#page-66-6) PortGroupIdx,

*Parameters (in)* PortGroupIdx Index of the port group within the context of the Ethernet Interface

*Description* Request a mode for the EthIfSwtPortGroup. The call shall be forwarded to EthSwt by calling

<span id="page-117-3"></span>**[SWS\_EthIf\_00270]** dIf [EthIf\\_SwitchPortGroupRequestMode](#page-117-1) is called with ETH\_MODE\_DOWN EthIf shall start a timer with EthIfSwitchOffPortTimedelay for all ports of the respective EthIf\_SwitchPortGroup if the mode ETH\_MODE\_DOWN has been requested for all EthIfSwitchPortGroups referencing the port and the current mode is

**[SWS\_EthIf\_00271]** dIf the timer to switch off ports (see [\[SWS\\_EthIf\\_00270\]](#page-117-3)) elapses for a port, EthIf shall call the following functions in the given order for the corresponding

Note: The implementation has to ensure that EthSwtPorts within EthIfSwitchPort-Groups are only disabled if all prior activation request have been withdrawn. This

118 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

1. EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_DOWN

2. EthSwt\_SetSwitchPortMode with ETH\_MODE\_DOWN

could be realized e.g. by a counter mechanism.

EthSwt\_SetSwitchPortMode for all EthSwtPorts referenced by the port group.

<span id="page-117-2"></span>PortMode ETH\_MODE\_DOWN: disable the Ethernet switch port group

ETH\_MODE\_ACTIVE: enable the Ethernet switch port group ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST: enable the

port group and request for a wake-up on the network

E\_NOT\_OK: port group mode could not be changed

Rationale: Delaying to switch off EthSwtPorts by EthIfSwitchOffPortTimedelay is needed to ensure a simultaneous switch-off of the Ethernet switch port and the Ethernet hardware (PHY or another Ethernet switch) of the connected communication

1. If the Ethernet hardware of the connected communication partner is an PHY, then the EthIfSwitchOffPortTimedelay cover the time which is needed until the PHY of the connected communication partner will be switched off, due to the NM

2. If the Ethernet hardware of the connected communication partner is an Ethernet switch, then both EthSwtPorts should be switched off in the same point in time to

Rationale: Avoid that a EthIfSwitchPortGroup which shall be controlled by EthIfCon-

<span id="page-118-1"></span>E\_NOT\_OK: Request was rejected

<span id="page-118-2"></span>**[SWS\_EthIf\_91103] Definition of API function EthIf\_StartAllPorts** d

*Syntax* Std\_ReturnType EthIf\_StartAllPorts ( void )

*Return value* Std\_ReturnType E\_OK: Request was accepted

*Description* Request to set all configured and affected EthSwtPorts to ETH\_MODE\_ACTIVE

119 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

partner:

handling.

avoid link down recognition.

troller is incidentally called by BswM

*Service Name* EthIf\_StartAllPorts

*Sync/Async* Asynchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

<span id="page-118-0"></span>**8.4.5.5 EthIf\_StartAllPorts**

*Service ID [hex]* 0x07

*Available via* EthIf.h

c

<span id="page-119-0"></span>**8.4.5.6 EthIf\_SetSwitchMgmtInfo**

*Upstream requirements:* [SRS\\_Eth\\_00125](#page-20-9)

*Service Name* EthIf\_SetSwitchMgmtInfo

*Service ID [hex]* 0x38

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

<span id="page-119-1"></span>**8.4.5.7 EthIf\_GetRxMgmtObject**

*Service Name* EthIf\_GetRxMgmtObject

*Service ID [hex]* 0x47

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* Std\_ReturnType EthIf\_GetRxMgmtObject ( PduIdType PduId,

*Parameters (in)* PduId Ethernet Interface PDU ID

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType EthIf\_SetSwitchMgmtInfo ( PduIdType PduId,

*Parameters (in)* PduId Ethernet Interface PDU ID

Transmit API.

d

c

<span id="page-119-2"></span>**[SWS\_EthIf\_91003] Definition of API function EthIf\_SetSwitchMgmtInfo**

EthSwt\_MgmtInfoType\* MgmtInfoPtr

*Return value* Std\_ReturnType E\_OK: Management infos successfully set

the configuration parameter: [EthIfSwitchManagementSupport](#page-213-0).c

<span id="page-119-3"></span>**[SWS\_EthIf\_91105] Definition of API function EthIf\_GetRxMgmtObject** d

EthSwt\_MgmtObjectType \*\*MgmtObjectPtr

5

120 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

MgmtInfoPtr Pointer to the management information

*Description* Provides additional management information along to an Ethernet frame that requires special

**[SWS\_EthIf\_00279]** dThe function shall be pre compile time configurable ON/OFF by

E\_NOT\_OK: Setting of management infos failed

treatment within the Switch. For direct data provision, it has to be called before the transmit request is called. For indirect data provision, it can also be called in the context of the Trigger

E\_NOT\_OK: management object could not be obtained

E\_NOT\_OK: management object could not be obtained

4

*Parameters (out)* \*\*MgmtObjectPtr MgmtObjectPtr Pointer to the management object

<span id="page-120-3"></span>**[SWS\_EthIf\_91106] Definition of API function EthIf\_GetTxMgmtObject** d

EthSwt\_MgmtObjectType \*\*MgmtObjectPtr

<span id="page-120-4"></span>**[SWS\_EthIf\_91058] Definition of API function EthIf\_GetSwitchPortSignalQuality**

[EthIf\\_SignalQualityResultType\\*](#page-67-2) ResultPtr

<span id="page-120-2"></span>5

121 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Description* Request the MgmtObject of the (in this context) unique DataPtr.

*Return value* Std\_ReturnType E\_OK: success

*Available via* EthIf.h

*Service ID [hex]* 0x48

*Parameters (inout)* None

*Available via* EthIf.h

*Service ID [hex]* 0x1a

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-120-0"></span>**8.4.5.8 EthIf\_GetTxMgmtObject**

*Service Name* EthIf\_GetTxMgmtObject

)

*Syntax* Std\_ReturnType EthIf\_GetTxMgmtObject ( PduIdType PduId,

*Parameters (in)* PduId Ethernet Interface PDU ID

*Return value* Std\_ReturnType E\_OK: success

<span id="page-120-1"></span>**8.4.5.9 EthIf\_GetSwitchPortSignalQuality**

*Service Name* EthIf\_GetSwitchPortSignalQuality

)

*Parameters (out)* \*\*MgmtObjectPtr Pointer to the management object

*Description* Request the MgmtObject of the (in this context) unique BufIdx.

*Syntax* Std\_ReturnType EthIf\_GetSwitchPortSignalQuality ( uint8 SwitchIdx, uint8 SwitchPortIdx,

c

c

d

4

*Reentrancy* Reentrant for different Ethernet switch indexes and Ethernet Switch port indexes. Non reentrant

Interface

*Parameters (out)* ResultPtr Pointer to the memory where the signal quality in percent shall be stored.

**[SWS\_EthIf\_00395]** dThe function [EthIf\\_GetSwitchPortSignalQuality](#page-120-2) shall forward the call to function EthSwt\_GetPortSignalQuality of the corresponding

<span id="page-121-2"></span>**[SWS\_EthIf\_91109] Definition of API function EthIf\_SwitchPortGetLinkState** d

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

*Parameters (out)* LinkStatePtr ETHTRCV\_LINK\_STATE\_DOWN: Switch port is disconnected

122 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-121-1"></span>EthTrcv\_LinkStateType\* LinkStatePtr

*Return value* Std\_ReturnType E\_OK: The signal quality retrieved successfully

*Description* Retrieves the signal quality of the link of the given Ethernet switch port

SwitchIdx Index of the Ethernet switch within the context of the Ethernet

E\_NOT\_OK: The signal quality not retrieved successfully

ETHTRCV\_LINK\_STATE\_ACTIVE: Switch port is connected

E\_NOT\_OK: Link state of the indexed switch port could not be

ETHSWT\_STATE\_UNINIT or ETHSWT\_STATE\_INIT.

obtained, or the function is called in state

SwitchPortIdx Index of the Ethernet switch port within the context of the Ethernet Interface

for the same SwitchPortIdx.

*Sync/Async* Synchronous

*Parameters (inout)* None

*Available via* EthIf.h

Ethernet Switch Driver (EthIfSwitchIdx).c

<span id="page-121-0"></span>**8.4.5.10 EthIf\_SwitchPortGetLinkState**

*Service Name* EthIf\_SwitchPortGetLinkState

)

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the link state of the indexed switch port

*Service ID [hex]* 0x4b

*Parameters (inout)* None

*Available via* EthIf.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_SwitchPortGetLinkState ( uint8 SwitchIdx, uint8 SwitchPortIdx,

*Parameters (in)*

c

**[SWS\_EthIf\_00419]** dThe function [EthIf\\_SwitchPortGetLinkState](#page-121-1) shall forward the call to function EthSwt\_GetLinkState of the corresponding Ethernet

<span id="page-122-2"></span>**[SWS\_EthIf\_91111] Definition of API function EthIf\_SwitchPortGetBaudRate** d

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

**[SWS\_EthIf\_00423]** dThe function [EthIf\\_SwitchPortGetBaudRate](#page-122-1) shall forward the call to function EthSwt\_GetBaudRate of the corresponding Ethernet Switch

123 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

ETHTRCV\_BAUD\_RATE\_100MBIT: 100MBit connection ETHTRCV\_BAUD\_RATE\_1000MBIT: 1000MBit connection ETHTRCV\_BAUD\_RATE\_2500MBIT: 2500MBit connection

E\_NOT\_OK: Baud rate of the indexed switch port could not be

ETHSWT\_STATE\_UNINIT or ETHSWT\_STATE\_INIT.

obtained, or the function is called in state

<span id="page-122-1"></span>EthTrcv\_BaudRateType\* BaudRatePtr

*Parameters (out)* BaudRatePtr ETHTRCV\_BAUD\_RATE\_10MBIT: 10MBit connection

Switch Driver (EthIfSwitchIdx).c

<span id="page-122-0"></span>**8.4.5.11 EthIf\_SwitchPortGetBaudRate**

*Service Name* EthIf\_SwitchPortGetBaudRate

)

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the baud rate of the indexed switch port

*Service ID [hex]* 0x4d

*Parameters (inout)* None

*Available via* EthIf.h

Driver (EthIfSwitchIdx).c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_SwitchPortGetBaudRate ( uint8 SwitchIdx, uint8 SwitchPortIdx,

<span id="page-123-0"></span>**8.4.5.12 EthIf\_SwitchPortGetDuplexMode**

*Service Name* EthIf\_SwitchPortGetDuplexMode

)

*Return value* Std\_ReturnType E\_OK: success

<span id="page-123-1"></span>**8.4.5.13 EthIf\_SwitchPortGetCounterValues**

*Service Name* EthIf\_SwitchPortGetCounterValues

<span id="page-123-3"></span>)

*Service ID [hex]* 0x51

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_SwitchPortGetCounterValues ( uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_CounterType\* CounterPtr

*Description* Obtains the duplex mode of the indexed switch port

*Service ID [hex]* 0x4f

*Parameters (inout)* None

*Available via* EthIf.h

Switch Driver (EthIfSwitchIdx).c

c

d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_SwitchPortGetDuplexMode ( uint8 SwitchIdx, uint8 SwitchPortIdx,

<span id="page-123-4"></span>**[SWS\_EthIf\_91113] Definition of API function EthIf\_SwitchPortGetDuplexMode** d

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

**[SWS\_EthIf\_00428]** dThe function [EthIf\\_SwitchPortGetDuplexMode](#page-123-2) shall forward the call to function EthSwt\_GetDuplexMode of the corresponding Ethernet

<span id="page-123-5"></span>**[SWS\_EthIf\_91115] Definition of API function EthIf\_SwitchPortGetCounterValues**

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver 5

124 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

ETHTRCV\_DUPLEXMODE\_FULL: full duplex connection

ETHSWT\_STATE\_UNINIT or ETHSWT\_STATE\_INIT.

obtained, or the function is called in state

E\_NOT\_OK: duplex mode of the indexed switch port could not be

*Parameters (out)* DuplexModePtr ETHTRCV\_DUPLEX\_MODE\_HALF: half duplex connections

<span id="page-123-2"></span>EthTrcv\_DuplexModeType\* DuplexModePtr

4 SwitchPortIdx Index of the port at the addressed switch

*Parameters (out)* CounterPtr counter values according to IETF RFC 1757, RFC 1643 and RFC 2233.

*Description* Reads a list with drop counter values of the corresponding port of the switch. The meaning of

**[SWS\_EthIf\_00432]** dThe function [EthIf\\_SwitchPortGetCounterValues](#page-123-3) shall forward the call to function EthSwt\_GetCounterValues of the corresponding Ether-

<span id="page-124-2"></span>**[SWS\_EthIf\_91116] Definition of API function EthIf\_SwitchPortGetRxStats** d

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

Monitoring Management Information Base)

E\_NOT\_OK: drop counter could not be obtained

*Parameters (out)* RxStatsPtr List of values according to IETF RFC 2819 (Remote Network

*Description* Returns a list of statistic counters defined with Eth\_RxTatsType. The majority of these Counters

**[SWS\_EthIf\_00434]** dThe function [EthIf\\_SwitchPortGetRxStats](#page-124-1) shall forward the call to function EthSwt\_GetRxStats of the corresponding Ethernet Switch Driver

125 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

these values is described at Eth\_CounterType.

E\_NOT\_OK: counter values read failure

*Parameters (inout)* None

*Available via* EthIf.h

net Switch Driver (EthIfSwitchIdx).c

<span id="page-124-0"></span>**8.4.5.14 EthIf\_SwitchPortGetRxStats**

*Service Name* EthIf\_SwitchPortGetRxStats

<span id="page-124-1"></span>)

*Return value* Std\_ReturnType E\_OK: success

are derived from the IETF RFC2819.

*Service ID [hex]* 0x52

*Parameters (inout)* None

*Available via* EthIf.h

(EthIfSwitchIdx).c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_SwitchPortGetRxStats ( uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_RxStatsType\* RxStatsPtr

c

*Return value* Std\_ReturnType E\_OK: success

<span id="page-125-0"></span>**8.4.5.15 EthIf\_SwitchPortGetTxStats**

*Service Name* EthIf\_SwitchPortGetTxStats

<span id="page-125-2"></span>)

*Parameters (in)* SwitchIdx –

*Return value* Std\_ReturnType E\_OK: success

*Description* List of values to read statistic values for transmission.

<span id="page-125-1"></span>**8.4.5.16 EthIf\_SwitchPortGetTxErrorCounterValues**

*Service Name* EthIf\_SwitchPortGetTxErrorCounterValues

)

<span id="page-125-3"></span>uint8 SwitchIdx, uint8 SwitchPortIdx,

*Service ID [hex]* 0x53

*Parameters (inout)* None

*Available via* EthIf.h

(EthIfSwitchIdx).c

**CounterValues** d

*Service ID [hex]* 0x54

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_SwitchPortGetTxStats ( uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_TxStatsType\* TxStatsPtr

<span id="page-125-4"></span>**[SWS\_EthIf\_91117] Definition of API function EthIf\_SwitchPortGetTxStats** d

SwitchPortIdx Index of the port at the addressed switch

**[SWS\_EthIf\_00436]** dThe function [EthIf\\_SwitchPortGetTxStats](#page-125-2) shall forward the call to function EthSwt\_GetTxStats of the corresponding Ethernet Switch Driver

<span id="page-125-5"></span>**[SWS\_EthIf\_91118] Definition of API function EthIf\_SwitchPortGetTxError**

Eth\_TxErrorCounterValuesType\* TxStatsPtr

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Drive SwitchPortIdx Index of the port at the addressed switch

5

126 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Syntax* Std\_ReturnType EthIf\_SwitchPortGetTxErrorCounterValues (

E\_NOTOK: Tx-statistics could not be obtained

*Parameters (out)* TxStatsPtr List of values to read statistic values for transmission.

4

**[SWS\_EthIf\_00438]** dThe function [EthIf\\_SwitchPortGetTxErrorCounterVal](#page-125-3)[ues](#page-125-3) shall forward the call to function EthSwt\_GetTxErrorCounterValues of the

<span id="page-126-2"></span>**[SWS\_EthIf\_91119] Definition of API function EthIf\_SwitchPortGetMacLearning**

EthSwt\_MacLearningType\* MacLearningModePtr

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

shall be learned in software or hardware.

3.) Software learning enabled. Note: This feature is hardware dependent, i.e. the switch

E\_NOT\_OK: configuration could be persistently reset

*Parameters (out)* MacLearningModePtr Defines whether MAC addresses shall be learned and if they

*Description* Returns the MAC learning mode, i.e. 1.) HW learning enabled, 2.) Hardware learning disabled,

**[SWS\_EthIf\_00440]** dThe function [EthIf\\_SwitchPortGetMacLearningMode](#page-126-1) shall forward the call to function EthSwt\_GetMacLearningMode of the correspond-

127 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

hardware needs to support the different learning modes

transmission.

E\_NOTOK: Tx-statistics could not be obtained

*Parameters (out)* TxStatsPtr List of values to read statistic error counter values for

*Description* List of values to read statistic error counter values for transmission from.

*Syntax* Std\_ReturnType EthIf\_SwitchPortGetMacLearningMode (

<span id="page-126-1"></span>uint8 SwitchIdx, uint8 SwitchPortIdx,

*Return value* Std\_ReturnType E\_OK: success,

corresponding Ethernet Switch Driver (EthIfSwitchIdx).c

<span id="page-126-0"></span>**8.4.5.17 EthIf\_SwitchPortGetMacLearningMode**

*Service Name* EthIf\_SwitchPortGetMacLearningMode

*Return value* Std\_ReturnType E\_OK: success

ing Ethernet Switch Driver (EthIfSwitchIdx).c

)

*Service ID [hex]* 0x55

*Parameters (inout)* None

*Available via* EthIf.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EthIf.h

c

**Mode** d

<span id="page-127-0"></span>**8.4.5.18 EthIf\_GetSwitchPortIdentifier**

*Service Name* EthIf\_GetSwitchPortIdentifier

<span id="page-127-2"></span>)

*Service ID [hex]* 0x56

*Parameters (inout)* None

*Available via* EthIf.h

net Switch Driver (EthIfSwitchIdx).c

<span id="page-127-1"></span>**8.4.5.19 EthIf\_GetSwitchIdentifier**

*Service Name* EthIf\_GetSwitchIdentifier

*Service ID [hex]* 0x57

)

*Parameters (out)*

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-127-4"></span>**[SWS\_EthIf\_91120] Definition of API function EthIf\_GetSwitchPortIdentifier** d

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

> OrgUniqueIdPtr Pointer to the memory where the Organizationally Unique Identifier (OUI) shall be stored. ModelNrPtr Pointer to the memory where the Manufacturer's Model Number

RevisionNrPtr Pointer to the memory where the Revision Number shall be

transceiver could be read.

E\_NOT\_OK: organizationally unique identifier of the Ethernet transceiver could not be obtained (i.e. OUI is not available).

shall be stored.

stored.

**[SWS\_EthIf\_00442]** dThe function [EthIf\\_GetSwitchPortIdentifier](#page-127-2) shall forward the call to function EthSwt\_GetPortIdentifier of the corresponding Ether-

<span id="page-127-5"></span>**[SWS\_EthIf\_91121] Definition of API function EthIf\_GetSwitchIdentifier** d

<span id="page-127-3"></span>5

128 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Syntax* Std\_ReturnType EthIf\_GetSwitchIdentifier ( uint8 SwitchIdx, uint32\* OrgUniqueIdPtr

*Return value* Std\_ReturnType E\_OK: organizationally unique identifier of the Ethernet

*Description* This function retrieves the OUI (24 bit) of the indexed Ethernet switch port.

*Syntax* Std\_ReturnType EthIf\_GetSwitchPortIdentifier ( uint8 SwitchIdx, uint8 SwitchPortIdx, uint32\* OrgUniqueIdPtr, uint8\* ModelNrPtr, uint8\* RevisionNrPtr

4

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

Identifier shall be stored.

switch. This function shall provide the OUI of Ethernet switch. The OUI has a size of 24 bit. If a ethernet switch can provide the OUI the 8 most significant bits of the OUI shall be set to 0x00xxxxxx. If a Ethernet switch can not provide the OUI the 8 most significant bits of the OUI

E\_NOT\_OK: organizationally unique identifier of the Ethernet switch could not be read (i.e. no OUI is available for this Ethernet

could be read.

*Parameters (out)* OrgUniqueIdPtr Pointer to the memory where the Organizationally Unique

shall be set to 0xFFxxxxxx.

*Return value* Std\_ReturnType E\_OK: organizationally unique identifier of the Ethernet switch

switch) *Description* Obtain the Organizationally Unique Identifier that is given by the IEEE of the indexed Ethernet

**[SWS\_EthIf\_00444]** dThe function [EthIf\\_GetSwitchIdentifier](#page-127-3) shall forward the call to function EthSwt\_GetSwitchIdentifier of the corresponding Ethernet

<span id="page-128-2"></span>**[SWS\_EthIf\_91122] Definition of API function EthIf\_WritePortMirrorConfiguration**

mirrored

5

129 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

–

const EthSwt\_PortMirrorCfgType\* PortMirrorConfigurationPtr

MirroredSwitchIdx Index of the switch within the context of the Ethernet Switch

<span id="page-128-1"></span>Driver, where the Ethernet switch port is located, that has to be

*Syntax* Std\_ReturnType EthIf\_WritePortMirrorConfiguration ( uint8 MirroredSwitchIdx,

PortMirrorConfiguration

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None

*Available via* EthIf.h

Switch Driver (EthIfSwitchIdx).c

<span id="page-128-0"></span>**8.4.5.20 EthIf\_WritePortMirrorConfiguration**

*Service Name* EthIf\_WritePortMirrorConfiguration

)

Ptr

*Service ID [hex]* 0x58

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c

d

E\_NOT\_OK: the port mirror configuration for the indexed Ethernet switch port was not written. (i.e. indexed ethernet switch is not

<span id="page-129-1"></span>Switch Driver, where the Ethernet switch ports are located, that

Pointer to the memory where the port configuration shall be

E\_NOT\_OK: the port mirror configuration for the indexed Ethernet switch was not red successfully. (i.e. indexed Ethernet switch is

ETHSWT\_PORT\_MIRRORING\_CONFIGURATION\_NOT\_- SUPPORTED: port mirroring configuration is not supported by Ethernet switch driver or by the Ethernet switch hardware

4 *Return value* Std\_ReturnType E\_OK: the port mirror configuration for the indexed Ethernet

available)

*Description* Store the given port mirror configuration in a shadow buffer in the Ethernet switch driver for the

**[SWS\_EthIf\_00446]** dThe function [EthIf\\_WritePortMirrorConfiguration](#page-128-1) shall forward the call to function EthSwt\_WritePortMirrorConfiguration of the

<span id="page-129-2"></span>**[SWS\_EthIf\_91123] Definition of API function EthIf\_ReadPortMirrorConfiguration**

*Parameters (in)* MirroredSwitchIdx Index of the Ethernet switch within the context of the Ethernet

stored. *Return value* Std\_ReturnType E\_OK: the port mirror configuration for the indexed Ethernet

130 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

not available)

EthSwt\_PortMirrorCfgType\* PortMirrorConfigurationPtr

have to be mirrored

switch port was red successfully.

*Syntax* Std\_ReturnType EthIf\_ReadPortMirrorConfiguration ( uint8 MirroredSwitchIdx,

*Description* Obtain the port mirror configuration of the given Ethernet switch.

given MirroredSwitchIdx.

corresponding Ethernet Switch Driver (EthIfSwitchIdx).c

<span id="page-129-0"></span>**8.4.5.21 EthIf\_ReadPortMirrorConfiguration**

*Service Name* EthIf\_ReadPortMirrorConfiguration

)

*Service ID [hex]* 0x59

*Parameters (inout)* None

*Available via* EthIf.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (out)* PortMirrorConfiguration Ptr

*Available via* EthIf.h

c

d

c

switch port was written.

**[SWS\_EthIf\_00448]** dThe function [EthIf\\_ReadPortMirrorConfiguration](#page-129-1) shall forward the call to function EthSwt\_ReadPortMirrorConfiguration of the corre-

<span id="page-130-2"></span>**[SWS\_EthIf\_91124] Definition of API function EthIf\_DeletePortMirrorConfigura-**

*Reentrancy* Reentrant Reentrant for different MirroredSwitchIdx. Non reentrant for the same SwitchIdx. *Parameters (in)* MirroredSwitchIdx Index of the switch within the context of the Ethernet Switch Driver.

*Return value* Std\_ReturnType E\_OK: Port mirror configuration was deleted successfully

*Description* Delete the stored port mirror configuration of the given MirroredSwitchIdx. If no port mirror

**[SWS\_EthIf\_00450]** dThe function [EthIf\\_DeletePortMirrorConfiguration](#page-130-1) shall forward the call to function EthSwt\_DeletePortMirrorConfiguration of

131 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

the corresponding Ethernet Switch Driver (EthIfSwitchIdx).c

E\_NOT\_OK: Port mirror configuration was not deleted successfully. (e.g. the port mirroring is enabled)

configuration was found for the given MirroredSwitchIdx, the return value shall be E\_OK.

*Syntax* Std\_ReturnType EthIf\_DeletePortMirrorConfiguration ( uint8 MirroredSwitchIdx

sponding Ethernet Switch Driver (EthIfSwitchIdx).c

<span id="page-130-0"></span>**8.4.5.22 EthIf\_DeletePortMirrorConfiguration**

*Service Name* EthIf\_DeletePortMirrorConfiguration

<span id="page-130-1"></span>)

*Service ID [hex]* 0x5a

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Sync/Async* Synchronous

**tion** d

c

PORT\_MIRRORING\_ENABLED or PORT\_MIRRORING\_ DISABLED)of the given Ethernet switch port shall be stored.

E\_NOT\_OK: the port mirror configuration for the indexed Ethernet switch returned not successfully. (i.e. indexed ethernet switch port

<span id="page-131-0"></span>**8.4.5.23 EthIf\_GetPortMirrorState**

*Service Name* EthIf\_GetPortMirrorState

*Service ID [hex]* 0x5b

*Parameters (inout)* None

*Available via* EthIf.h

Driver (EthIfSwitchIdx).c

*Service ID [hex]* 0x5c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-131-1"></span>**8.4.5.24 EthIf\_SetPortMirrorState**

*Service Name* EthIf\_SetPortMirrorState

)

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

<span id="page-131-4"></span>**[SWS\_EthIf\_91125] Definition of API function EthIf\_GetPortMirrorState** d

<span id="page-131-2"></span>EthSwt\_PortMirrorStateType\* PortMirrorStatePtr

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

*Return value* Std\_ReturnType E\_OK: the port mirroring state for the indexed Ethernet switch port

**[SWS\_EthIf\_00452]** dThe function [EthIf\\_GetPortMirrorState](#page-131-2) shall forward the call to function EthSwt\_GetPortMirrorState of the corresponding Ethernet Switch

returned successfully.

is not available)

*Parameters (out)* PortMirrorStatePtr Pointer to the memory where the port mirroring state (either

*Description* Obtain the current status of the port mirroring for the indexed Ethernet switch port

<span id="page-131-5"></span>**[SWS\_EthIf\_91126] Definition of API function EthIf\_SetPortMirrorState** d

EthSwt\_PortMirrorStateType PortMirrorState

5

132 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Syntax* Std\_ReturnType EthIf\_SetPortMirrorState (

uint8 PortIdx,

<span id="page-131-3"></span>uint8 MirroredSwitchIdx,

*Syntax* Std\_ReturnType EthIf\_GetPortMirrorState ( uint8 SwitchIdx, uint8 PortIdx,

Switch Driver, where the port mirroring configuration is located

MIRRORING\_ENABLED or PORT\_MIRRORING\_DISABLED

E\_NOT\_OK: the requested port mirroring state for the indexed Ethernet switch was not set successfully. (i.e. indexed Ethernet switch is not available, no port mirrior configuration is available)

that has to be enabled and disabled, repectively.

indexed Ethernet switch port was set successfully.

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

E\_NOT\_OK: the port test mode for the indexed Ethernet switch was not set successfully. (i.e. indexed Ethernet switch port is not

PortIdx Index of the port at the addressed switch

*Return value* Std\_ReturnType E\_OK: the port test mode for the indexed Ethernet switch port was

available)

5

133 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

set successfully.

Mode Test mode to be activated

4

*Parameters (in)*

c

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

Driver (EthIfSwitchIdx).c

*Service ID [hex]* 0x5d

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-132-0"></span>**8.4.5.25 EthIf\_SetPortTestMode**

*Service Name* EthIf\_SetPortTestMode

)

*Syntax* Std\_ReturnType EthIf\_SetPortTestMode ( uint8 SwitchIdx, uint8 PortIdx,

PortIdx Index of the port at the addressed switch

*Return value* Std\_ReturnType Std\_ReturnType E\_OK: the requested port mirroring state for the

*Description* Request to set the given port mirroring state of the port mirror configuration for the given

**[SWS\_EthIf\_00454]** dThe function [EthIf\\_SetPortMirrorState](#page-131-3) shall forward the call to function EthSwt\_SetPortMirrorState of the corresponding Ethernet Switch

<span id="page-132-2"></span>**[SWS\_EthIf\_91127] Definition of API function EthIf\_SetPortTestMode** d

<span id="page-132-1"></span>EthTrcv\_PhyTestModeType Mode

*Description* Activates a given test mode of the indexed Ethernet switch port.

Ethernet switch.

MirroredSwitchIdx Index of the Ethernet switch within the context of the Ethernet

PortMirrorState Contain the requested port mirroring state either PORT\_

4

**[SWS\_EthIf\_00456]** dThe function [EthIf\\_SetPortTestMode](#page-132-1) shall forward the call to function EthSwt\_SetPortTestMode of the corresponding Ethernet Switch Driver

<span id="page-133-2"></span>**[SWS\_EthIf\_91128] Definition of API function EthIf\_SetPortLoopbackMode** d

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

Ethernet switch port was activated successfully.

indexed Ethernet switch port is not available)

E\_NOT\_OK: the port mirroring loop-back back mode for the indexed Ethernet switch port was not activated successfully. (i.e.

PortIdx Index of the port at the addressed switch

Mode Loop-back mode to be activated

*Return value* Std\_ReturnType E\_OK: the port mirroring loop-back back mode for the indexed

**[SWS\_EthIf\_00458]** dThe function [EthIf\\_SetPortLoopbackMode](#page-133-1) shall forward the call to function EthSwt\_SetPortLoopbackMode of the corresponding Ethernet

134 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Description* Activates a given test loop-back mode of the indexed Ethernet switch port.

<span id="page-133-1"></span>EthTrcv\_PhyLoopbackModeType Mode

*Available via* EthIf.h

<span id="page-133-0"></span>**8.4.5.26 EthIf\_SetPortLoopbackMode**

*Service Name* EthIf\_SetPortLoopbackMode

)

*Service ID [hex]* 0x5e

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

Switch Driver (EthIfSwitchIdx).c

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_SetPortLoopbackMode ( uint8 SwitchIdx, uint8 PortIdx,

(EthIfSwitchIdx).c

c

<span id="page-134-0"></span>**8.4.5.27 EthIf\_SetPortTxMode**

*Service Name* EthIf\_SetPortTxMode

*Service ID [hex]* 0x5f

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Parameters (in)*

c

SwitchIdx).c

**sult** d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType EthIf\_SetPortTxMode ( uint8 SwitchIdx, uint8 PortIdx,

<span id="page-134-4"></span>**[SWS\_EthIf\_91129] Definition of API function EthIf\_SetPortTxMode** d

<span id="page-134-2"></span>EthTrcv\_PhyTxModeType Mode

*Description* Activates a given transmission mode of the indexed Ethernet switch port.

<span id="page-134-1"></span>**8.4.5.28 EthIf\_GetPortCableDiagnosticsResult**

*Service Name* EthIf\_GetPortCableDiagnosticsResult

)

*Service ID [hex]* 0x60

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

E\_NOT\_OK: the port Tx mode for the indexed Ethernet switch port was not activated successfully. (i.e. indexed Ethernet switch port

PortIdx Index of the port at the addressed switch

Mode Transmission mode to be activated

*Return value* Std\_ReturnType E\_OK: the port Tx mode for the indexed Ethernet switch port was

**[SWS\_EthIf\_00460]** dThe function [EthIf\\_SetPortTxMode](#page-134-2) shall forward the call to function EthSwt\_SetPortTxMode of the corresponding Ethernet Switch Driver (EthIf-

<span id="page-134-5"></span>**[SWS\_EthIf\_91130] Definition of API function EthIf\_GetPortCableDiagnosticsRe-**

EthTrcv\_CableDiagResultType\* ResultPtr

<span id="page-134-3"></span>5

135 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Syntax* Std\_ReturnType EthIf\_GetPortCableDiagnosticsResult (

uint8 SwitchIdx, uint8 PortIdx,

activated successfully.

is not available)

4 *Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

*Parameters (out)* ResultPtr Pointer to the location where the cable diagnostics result shall be stored *Return value* Std\_ReturnType E\_OK:the port cable diagnostic result for the indexed Ethernet

*Description* Retrieves the cable diagnostics result of the indexed Ethernet switch port respectively the

**[SWS\_EthIf\_00462]** dThe function [EthIf\\_GetPortCableDiagnosticsResult](#page-134-3) shall forward the call to function EthSwt\_GetPortCableDiagnosticsResult of

<span id="page-135-2"></span>**[SWS\_EthIf\_91131] Definition of API function EthIf\_RunPortCableDiagnostic** d

*Reentrancy* Reentrant Reentrant for different SwitchIdx and PortIdx. Non reentrant for the same SwitchIdx

Driver.

*Return value* Std\_ReturnType E\_OK: The trigger to run the cable diagnostic has been accepted

accepted *Description* Trigger the cable diagnostics of the given Ethernet Switch port (PortIdx) by calling EthTrcv\_Run CableDiagnostic of the referenced Ethernet transceiver.

136 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

PortIdx Index of the port at the addressed switch.

SwitchIdx Index of the switch within the context of the Ethernet Switch

E\_NOT\_OK: The trigger to run the cable diagnostic has not been

referenced Ethernet Transceiver Driver.

the corresponding Ethernet Switch Driver (EthIfSwitchIdx).c

*Syntax* Std\_ReturnType EthIf\_RunPortCableDiagnostic ( uint8 SwitchIdx, uint8 PortIdx

<span id="page-135-0"></span>**8.4.5.29 EthIf\_RunPortCableDiagnostic**

*Service Name* EthIf\_RunPortCableDiagnostic

<span id="page-135-1"></span>)

and PortIdx.

*Service ID [hex]* 0x61

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Parameters (in)*

c

*Sync/Async* Synchronous

switch port was obtained successfully.

Ethernet switch port is not available)

E\_NOT\_OK: the port cable diagnostic result for the indexed Ethernet switch port was not obtained successfully. (i.e. indexed

*Parameters (inout)* None

*Available via* EthIf.h

c

**[SWS\_EthIf\_00464]** dIf the function [EthIf\\_RunPortCableDiagnostic](#page-135-1) is called, EthIf shall ensure that the corresponding EthIfController is in mode ETH\_MODE\_AC-TIVE and forward the call to function EthSwt\_RunPortCableDiagnostic of the

<span id="page-136-2"></span>**[SWS\_EthIf\_91133] Definition of API function EthIf\_SwitchGetCfgDataRaw** d

SwitchIdx Index of the Ethernet switch within the context of the Ethernet

Offset Offset of the Ethernet switch memory from where the reading

indexed Ethernet switch is not available)

E\_NOT\_OK: the data read was not triggered successfully (i.e.

Switch Driver

Length Length of data in bytes that shall be copied

starts

**[SWS\_EthIf\_00468]** dThe function [EthIf\\_SwitchGetCfgDataRaw](#page-136-1) shall forward the call to function EthSwt\_GetCfgDataRaw of the corresponding Ethernet Switch Driver

137 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Parameters (out)* BufferPtr Pointer to the location where the data shall be copied *Return value* Std\_ReturnType E\_OK: the data read was triggered successfully

*Description* Retrieves the data in memory of the indexed Ethernet switch in variable length

corresponding Ethernet Switch Driver (EthIfSwitchIdx).c

*Syntax* Std\_ReturnType EthIf\_SwitchGetCfgDataRaw ( uint8 SwitchIdx, uint32 Offset, uint16 Length, uint8\* BufferPtr

<span id="page-136-0"></span>**8.4.5.30 EthIf\_SwitchGetCfgDataRaw**

*Service Name* EthIf\_SwitchGetCfgDataRaw

<span id="page-136-1"></span>)

*Service ID [hex]* 0x63

*Parameters (inout)* None

*Available via* EthIf.h

(EthIfSwitchIdx).c

*Parameters (in)*

c

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

<span id="page-137-0"></span>**8.4.5.31 EthIf\_SwitchGetCfgDataInfo**

*Service Name* EthIf\_SwitchGetCfgDataInfo

<span id="page-137-2"></span>)

*Service ID [hex]* 0x64

*Parameters (inout)* None

*Available via* EthIf.h

Driver (EthIfSwitchIdx).c

**BufferFillLevel** d

*Service ID [hex]* 0x65

*Sync/Async* Asynchronous

*Parameters (out)*

c

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType EthIf\_SwitchGetCfgDataInfo ( uint8 SwitchIdx, uint32\* DataSizePtr, uint32\* DataAdressPtr

<span id="page-137-5"></span>**[SWS\_EthIf\_91134] Definition of API function EthIf\_SwitchGetCfgDataInfo** d

*Parameters (in)* SwitchIdx Index of the Ethernet switch within the context of the Ethernet

*Description* Retrieves the total size of data and the memory start address of the indexed Ethernet Switch.

**[SWS\_EthIf\_00470]** dThe function [EthIf\\_SwitchGetCfgDataInfo](#page-137-2) shall forward the call to function EthSwt\_GetCfgDataInfo of the corresponding Ethernet Switch

<span id="page-137-4"></span>**[SWS\_EthIf\_91135] Definition of API function EthIf\_SwitchPortGetMaxQueue**

uint32\* SwitchPortEgressMaxQueueBufferFillLevelPtr

<span id="page-137-3"></span>5

138 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Syntax* Std\_ReturnType EthIf\_SwitchPortGetMaxQueueBufferFillLevel (

uint8 SwitchPortEgressQueueIdx,

*Return value* Std\_ReturnType E\_OK: the data was obtained successfully

<span id="page-137-1"></span>**8.4.5.32 EthIf\_SwitchPortGetMaxQueueBufferFillLevel**

uint8 SwitchPortIdx, uint8 PortIdx,

*Service Name* EthIf\_SwitchPortGetMaxQueueBufferFillLevel

)

Switch Driver

data shall be copied

DataAdressPtr Pointer to the location where the start address of the

DataSizePtr Pointer to the location where the total size of the configuration

Ethernet switch is not available)

configuration registers shall be copied

E\_NOT\_OK: the data was not obtained successfully. (i.e. indexed

Index of the egress queue of the addressed Ethernet switch port

Pointer to a memory location, where the maximum amount of allocated queue buffer (in bytes) since the last read out shall be

E\_NOT\_OK: The maximal queue buffer level could not be obtained

4 *Reentrancy* Reentrant Reentrant for different SwitchIdx and PortIdx. Non reentrant for the same SwitchIdx

stored

*Description* The function retrieves the maximum amount of allocated queue buffer of the indexed Ethernet

shall be set to 0xFFFFFFFF. This API may be called by e.g. a CDD.

<span id="page-138-4"></span>**[SWS\_EthIf\_00472]** dThe function [EthIf\\_SwitchPortGetMaxQueueBufferFil](#page-137-3)[lLevel](#page-137-3) shall forward the call to function EthSwt\_GetMaxQueueBufferFillLevel

<span id="page-138-2"></span>**[SWS\_EthIf\_91007] Definition of API function EthIf\_SwitchEnableTimeStamping**

5

139 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Switch Driver.

Ethernet switch.

SwitchPortIdx Index of the Ethernet switch within the context of the Ethernet

PortIdx Index of the Ethernet switch egress port at the addressed

switch egress port. If the Ethernet switch hardware does not support Ethernet switch port based maximal queue buffer level, the content of SwitchPortEgressMaxQueueBufferFillLevelPtr

and PortIdx.

Idx

*Parameters (out)* SwitchPortEgressMax

SwitchPortEgressQueue

QueueBufferFillLevelPtr

of the corresponding Ethernet Switch Driver (EthIfSwitchIdx).c

*Syntax* Std\_ReturnType EthIf\_SwitchEnableTimeStamping ( PduIdType PduId,

*Parameters (in)* PduId Ethernet Interface PDU ID

*Parameters (out)* MgmtInfo Management information

<span id="page-138-3"></span>EthSwt\_MgmtInfoType\* MgmtInfo

<span id="page-138-1"></span>**8.4.6.1 EthIf\_SwitchEnableTimeStamping**

*Service Name* EthIf\_SwitchEnableTimeStamping

)

*Service ID [hex]* 0x39

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Upstream requirements:* [SRS\\_Eth\\_00125](#page-20-9)

*Return value* Std\_ReturnType E\_OK: success

*Parameters (in)*

*Parameters (inout)* None

*Available via* EthIf.h

<span id="page-138-0"></span>**8.4.6 TimeSync**

c

d

E\_NOT\_OK: Enabling of time stamping on egress has been failed

4

*Description* Activates egress time stamping on a dedicated message object, addressed addressed by the

**[SWS\_EthIf\_00387]** dIf [EthIf\\_SwitchEnableTimeStamping](#page-138-3) is called, the EthIf

**[SWS\_EthIf\_00285]** dThe function shall be pre compile time configurable ON/OFF by

shall call EthSwt\_PortEnableTimeStamp for every port in the group.c

<span id="page-139-4"></span>**[SWS\_EthIf\_00154] Definition of API function EthIf\_GetCurrentTime**

<span id="page-139-3"></span>Eth\_TimeStampQualType\* timeQualPtr, Eth\_TimeStampType\* timeStampPtr

*Parameters (out)* timeQualPtr quality of HW time stamp, e.g. based on current drift timeStampPtr current time stamp

<span id="page-139-2"></span><span id="page-139-1"></span>E\_NOT\_OK: failed

Important Note: EthIf\_GetCurrentTime may be called within an exclusive area.

resolution is lower than the Eth\_TimeStampType resolution resp. range, the remaining bits will

*Description* Returns a time value out of the HW registers according to the capability of the HW. Is the HW

140 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Parameters (in)* CtrlIdx Index of the addresses ETH controller.

the configuration parameter: [EthIfGlobalTimeSupport](#page-208-0).c

PduId which is associated with an Ethernet controller index and an egress queue.

*Return value* Std\_ReturnType E\_OK: Time stamping on egress successfully enabled

*Available via* EthIf.h

<span id="page-139-0"></span>**8.4.6.2 EthIf\_GetCurrentTime**

*Service Name* EthIf\_GetCurrentTime (obsolete)

)

*Syntax* Std\_ReturnType EthIf\_GetCurrentTime ( uint8 CtrlIdx,

*Return value* Std\_ReturnType E\_OK: successful

be filled with 0.

**Tags:** atp.Status=obsolete

*Status:* OBSOLETE

*Service ID [hex]* 0x22

*Parameters (inout)* None

*Available via* EthIf.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c

d

c

dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-83-2) was previously called. If the check fails, the function shall raise the

dIf development error detection is enabled: the function shall check the parameter [timeQualPtr](#page-139-1) and [timeStampPtr](#page-139-2) for being valid. If the check fails, the function

dThe function shall be pre compile time configurable On/Off by the configuration pa-

dThe EthIf module shall apply appropriate mechanisms to allow calls of [EthIf\\_-](#page-139-3) [GetCurrentTime](#page-139-3) API from other partitions than its main function, e.g. by providing

<span id="page-140-1"></span>**[SWS\_EthIf\_91066] Definition of API function EthIf\_GetCurrentTimeTuple**

TimeTupleType\* currentTimeTuplePtr

<span id="page-140-2"></span>5

141 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-61-4).c

<span id="page-140-3"></span>**[SWS\_EthIf\_00155]** *Status:* OBSOLETE

<span id="page-140-4"></span>**[SWS\_EthIf\_00157]** *Status:* OBSOLETE

<span id="page-140-5"></span>**[SWS\_EthIf\_00158]** *Status:* OBSOLETE

<span id="page-140-6"></span>**[SWS\_EthIf\_00473]** *Status:* OBSOLETE

an EthIf satellite.c

d

development error [ETHIF\\_E\\_UNINIT](#page-61-3).c

rameter: [EthIfGlobalTimeSupport](#page-208-0).c

<span id="page-140-0"></span>**8.4.6.3 EthIf\_GetCurrentTimeTuple**

*Upstream requirements:* [SRS\\_Eth\\_00175](#page-21-3)

*Service Name* EthIf\_GetCurrentTimeTuple (draft)

)

*Syntax* Std\_ReturnType EthIf\_GetCurrentTimeTuple ( uint8 CtrlIdx, uint8 ClkUnitIdx,

*Status:* DRAFT

*Service ID [hex]* 0x95

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

4

*Description* Reads the current time of the timestamp clock and the current time of the PHC in an atomic

dIf development error detection is enabled: the function shall check the parameter Clk UnitIdx for being valid. If the check fails, the function shall raise the development error

dThe function [EthIf\\_GetCurrentTimeTuple](#page-140-2) shall forward the call to function <Eth-Drv>\_GetCurrentTimeTuple by setting the CtrlIdx to the Ethernet controller which is referenced via [EthIfEthCtrlRef](#page-233-0) of the corresponding [EthIfPhysController](#page-231-0) and ClkUnitIdx to Ethernet controller clock unit which is referenced via [EthIf-](#page-238-1)

dThe function shall be pre compile time configurable On/Off by the configuration pa-

142 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Parameters (out)* currentTimeTuplePtr Current time tuple with the

**Tags:** atp.Status=draft

operation.

*Return value* Std\_ReturnType E\_OK: Current time successfully retrieved

*Parameters (in)*

c

*Parameters (inout)* None

*Available via* EthIf.h

*Status:* DRAFT

ETHIF\_E\_INV\_CLKUNIT\_IDX.c

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00175](#page-21-3)

[ClkUnitRef](#page-238-1) of the given [ClkUnitIdx](#page-141-3).c

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-20-6)

rameter: [EthIfGlobalTimeSupport](#page-208-0).c

*Upstream requirements:* [SRS\\_BSW\\_00386](#page-20-1)

<span id="page-141-1"></span>**[SWS\_EthIf\_00603]**

<span id="page-141-2"></span>**[SWS\_EthIf\_00585]**

<span id="page-141-0"></span>**[SWS\_EthIf\_00605]**

CtrlIdx Index of Ethernet Controller within the context of the Ethernet Interface which owns the clock unit

• value of the adjustable PHC

to provide the time tuple

<span id="page-141-3"></span>ClkUnitIdx Index of the Clock Unit within the context of the Ethernet Interface

• value of the free-running clock used for timestamping

E\_NOT\_OK: Current time could not be retrieved

<span id="page-142-1"></span>**[SWS\_EthIf\_00606]**

EthIf satellite.c

*Status:* DRAFT

*Upstream requirements:* [SRS\\_BSW\\_00459](#page-20-7)

<span id="page-142-0"></span>**8.4.6.4 EthIf\_EnableEgressTimeStamp**

*Service Name* EthIf\_EnableEgressTimeStamp

)

*Service ID [hex]* 0x23

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void EthIf\_EnableEgressTimeStamp ( PduIdType PduId

network design.

*Parameters (in)* PduId Ethernet Interface PDU ID

the configuration parameter: [EthIfGlobalTimeSupport](#page-208-0).c

dThe EthIf module shall apply appropriate mechanisms to allow calls of EthIf\_GetCurrentTimeTuple API from other partitions than its main function, e.g. by providing an

<span id="page-142-2"></span>**[SWS\_EthIf\_00160] Definition of API function EthIf\_EnableEgressTimeStamp** d

*Description* Activates egress time stamping on a dedicated message object. Some HW does store once the

**[SWS\_EthIf\_00164]** dThe function shall be pre compile time configurable On/Off by

143 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

egress time stamp marker and some HW needs it always before transmission. There will be no "disable" functionality, due to the fact, that the message type is always "time stamped" by

<span id="page-143-0"></span>**8.4.6.5 EthIf\_GetEgressTimeStamp**

*Service Name* EthIf\_GetEgressTimeStamp

)

*Service ID [hex]* 0x24

*Parameters (inout)* None

*Available via* EthIf.h

<span id="page-143-1"></span>**8.4.6.6 EthIf\_GetIngressTimeStamp**

*Service Name* EthIf\_GetIngressTimeStamp

)

*Service ID [hex]* 0x25

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_GetEgressTimeStamp ( PduIdType TxPduId,

*Parameters (in)* TxPduId Ethernet Interface PDU ID

TxConfirmation() function.

the configuration parameter: [EthIfGlobalTimeSupport](#page-208-0).c

*Syntax* Std\_ReturnType EthIf\_GetIngressTimeStamp ( PduIdType PduId,

*Parameters (in)* PduId Ethernet Interface PDU ID

*Return value* Std\_ReturnType E\_OK: success

<span id="page-143-2"></span>**[SWS\_EthIf\_00166] Definition of API function EthIf\_GetEgressTimeStamp** d

Eth\_TimeStampQualType\* timeQualPtr, Eth\_TimeStampType\* timeStampPtr

*Parameters (out)* timeQualPtr quality of HW time stamp, e.g. based on current drift timeStampPtr current time stamp

*Description* Reads back the egress time stamp on a dedicated message object. It must be called within the

**[SWS\_EthIf\_00170]** dThe function shall be pre compile time configurable On/Off by

<span id="page-143-3"></span>**[SWS\_EthIf\_00172] Definition of API function EthIf\_GetIngressTimeStamp** d

Eth\_TimeStampQualType\* timeQualPtr, Eth\_TimeStampType\* timeStampPtr

*Parameters (out)* timeQualPtr quality of HW time stamp, e.g. based on current drift timeStampPtr current time stamp

5

144 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

E\_NOT\_OK: failed to read time stamp.

4

*Description* Reads back the ingress time stamp on a dedicated message object. It must be called within the

**[SWS\_EthIf\_00176]** dThe function shall be pre compile time configurable On/Off by

E\_NOT\_OK: failed to read time stamp.

*Return value* Std\_ReturnType E\_OK: success

*Available via* EthIf.h

<span id="page-144-0"></span>**8.4.7 Transceiver Driver**

*Service ID [hex]* 0x30

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

<span id="page-144-2"></span>**[SWS\_EthIf\_00245]**

c

*Sync/Async* Asynchronous *Reentrancy* Reentrant

<span id="page-144-1"></span>**8.4.7.1 EthIf\_CheckWakeup**

*Service Name* EthIf\_CheckWakeup

)

task level.

*Upstream requirements:* [SRS\\_Eth\\_00106](#page-20-10)

*Syntax* Std\_ReturnType EthIf\_CheckWakeup (

c

RxIndication() function.

the configuration parameter: [EthIfGlobalTimeSupport](#page-208-0).c

<span id="page-144-4"></span>**[SWS\_EthIf\_00244] Definition of API function EthIf\_CheckWakeup** d

<span id="page-144-3"></span>EcuM\_WakeupSourceType WakeupSource

*Parameters (in)* WakeupSource Source device which initiated the wake up event. The source

*Return value* Std\_ReturnType E\_OK when the request to check for a wake-up of the affected

*Description* This API request the affected Ethernet hardware to check for a signaled wake-up. The used

dFor all affected Ethernet transceivers (either referenced by EthIfTransceiver or by EthIfSwitchPortGroups) the function [EthIf\\_CheckWakeup](#page-144-3) shall forward the call to function <EthTrcv>\_CheckWakeup of the respective Ethernet Transceiver Driver.

145 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

The call shall be forwarded to each Ethernet transceiver only oncec

device could either be a Ethernet switch or a Ethernet transceiver

Ethernet hardware (e.g. PHY) has been accepted. E\_NOT\_OK when the request to check for a wake-up of the

affected Ethernet hardware is rejected.

Ethernet hardware could be an Ethernet switch or Ethernet transceiver (PHY). This is used e.g. for Ethernet hardware which is compliant to the specification of Open Alliance TC10. This API is called by the integration code. The function could be called in context of the interrupt or on

Note:[\[SWS\\_EthIf\\_00245\]](#page-144-2) avoids multiple calls if multiple EthIfSwitchPortGroups and/or

dFor all affected Ethernet switches (referenced by EthIfSwitch) the function [EthIf\\_-](#page-144-3) [CheckWakeup](#page-144-3) shall forward the call to function EthSwt\_SwitchCheckWakeup of the respective Ethernet Switch Driver. The call shall be forwarded to each Ethernet switch

Note:[\[SWS\\_EthIf\\_00500\]](#page-145-1) avoids multiple calls if multiple EthIfControllers reference the

<span id="page-145-2"></span>**[SWS\_EthIf\_91004] Definition of API function EthIf\_GetPhyWakeupReason**

<span id="page-145-3"></span>EthTrcv\_WakeupReasonType\* WakeupReasonPtr

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Parameters (out)* WakeupReasonPtr Pointer to structure of least recent wakeup event, which was

*Return value* Std\_ReturnType E\_OK: PHY wake up reason request has

EthTrcv\_GetBusWuReason(...)

Interface

been accepted.

been accepted.

*Description* This function obtains the wake up reasons of the indexed Ethernet Transceiver (PHY) by calling

146 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

detected by the Ethernet PHY

E\_NOT\_OK: PHY wake up reason request has not

multiple EthIfControllers reference the same EthIfTransceiver.

<span id="page-145-1"></span>**[SWS\_EthIf\_00500]**

only once.c

d

c

same EthIfSwitch.

*Upstream requirements:* [SRS\\_Eth\\_00106](#page-20-10)

<span id="page-145-0"></span>**8.4.7.2 EthIf\_GetPhyWakeupReason**

*Upstream requirements:* [SRS\\_Eth\\_00107](#page-20-8)

*Service Name* EthIf\_GetPhyWakeupReason

)

*Service ID [hex]* 0x69

*Parameters (inout)* None

*Available via* EthIf.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType EthIf\_GetPhyWakeupReason ( uint8 TrcvIdx,

<span id="page-146-1"></span>**[SWS\_EthIf\_00486]**

TransceiverIdx).c

*Upstream requirements:* [SRS\\_Eth\\_00107](#page-20-8)

<span id="page-146-0"></span>**8.4.7.3 EthIf\_GetTrcvSignalQuality**

*Service Name* EthIf\_GetTrcvSignalQuality

)

Transceiver Driver (EthIfTransceiverIdx).c

*Service ID [hex]* 0x18

*Parameters (inout)* None

*Available via* EthIf.h

c

*Sync/Async* Synchronous

dThe function [EthIf\\_GetPhyWakeupReason](#page-145-3) shall forward the call to function EthTrcv\_GetBusWuReason of the corresponding Ethernet Transceiver Driver (EthIf-

<span id="page-146-3"></span>**[SWS\_EthIf\_91056] Definition of API function EthIf\_GetTrcvSignalQuality** d

<span id="page-146-2"></span>[EthIf\\_SignalQualityResultType\\*](#page-67-2) ResultPtr

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Return value* Std\_ReturnType E\_OK: The signal quality retrieved successfully

*Description* Retrieves the signal quality of the link of the given Ethernet transceiver

Interface

*Parameters (out)* ResultPtr Pointer to the memory where the signal quality in percent shall be stored.

**[SWS\_EthIf\_00391]** dThe function [EthIf\\_GetTrcvSignalQuality](#page-146-2) shall forward the call to function EthTrcv\_GetPhySignalQuality of the corresponding Ethernet

147 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

E\_NOT\_OK: The signal quality not retrieved successfully

*Syntax* Std\_ReturnType EthIf\_GetTrcvSignalQuality ( uint8 TrcvIdx,

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

<span id="page-147-0"></span>**8.4.7.4 EthIf\_SetPhyTestMode**

d

c

d

*Upstream requirements:* [SRS\\_Eth\\_00117](#page-20-11)

*Service Name* EthIf\_SetPhyTestMode

*Service ID [hex]* 0x17

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

Driver (EthIfTransceiverIdx).c

*Parameters (in)*

*Sync/Async* Synchronous

)

*Description* Activates a given test mode.

<span id="page-147-1"></span>**8.4.7.5 EthIf\_SetPhyLoopbackMode**

*Upstream requirements:* [SRS\\_Eth\\_00117](#page-20-11)

*Service Name* EthIf\_SetPhyLoopbackMode

)

*Service ID [hex]* 0x12

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType EthIf\_SetPhyLoopbackMode ( uint8 TrcvIdx,

*Syntax* Std\_ReturnType EthIf\_SetPhyTestMode ( uint8 TrcvIdx,

<span id="page-147-2"></span>**[SWS\_EthIf\_91016] Definition of API function EthIf\_SetPhyTestMode**

<span id="page-147-4"></span>EthTrcv\_PhyTestModeType Mode

TrcvIdx Index of the transceiver within the context of the Ethernet

E\_NOT\_OK: The request has not been accepted.

Interface

**[SWS\_EthIf\_00324]** dThe function [EthIf\\_SetPhyTestMode](#page-147-4) shall forward the call to function EthTrcv\_SetPhyTestMode of the corresponding Ethernet Transceiver

<span id="page-147-3"></span>**[SWS\_EthIf\_91018] Definition of API function EthIf\_SetPhyLoopbackMode**

EthTrcv\_PhyLoopbackModeType Mode

<span id="page-147-5"></span>5

148 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Mode Test mode to be activated

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

4

Interface

**[SWS\_EthIf\_00327]** dThe function [EthIf\\_SetPhyLoopbackMode](#page-147-5) shall forward the call to function EthTrcv\_SetPhyLoopbackMode of the corresponding Ethernet

Mode Loopback mode to be activated

TrcvIdx Index of the transceiver within the context of the Ethernet

TrcvIdx Index of the transceiver within the context of the Ethernet

E\_NOT\_OK: The request has not been accepted

Interface

Mode Transmission mode to be activated

149 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

E\_NOT\_OK: The request has not been accepted.

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

<span id="page-148-1"></span>**[SWS\_EthIf\_91061] Definition of API function EthIf\_SetPhyTxMode**

<span id="page-148-2"></span>EthTrcv\_PhyTxModeType Mode

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

*Parameters (in)*

c

d

c

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Description* Activates a given loopback mode.

Transceiver Driver (EthIfTransceiverIdx).c

*Upstream requirements:* [SRS\\_Eth\\_00117](#page-20-11)

*Service Name* EthIf\_SetPhyTxMode

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Parameters (in)*

*Sync/Async* Synchronous

)

*Description* Activates a given transmission mode.

*Syntax* Std\_ReturnType EthIf\_SetPhyTxMode ( uint8 TrcvIdx,

<span id="page-148-0"></span>**8.4.7.6 EthIf\_SetPhyTxMode**

**[SWS\_EthIf\_00388]** dThe function [EthIf\\_SetPhyTxMode](#page-148-2) shall forward the call to function EthTrcv\_SetPhyTxMode of the corresponding Ethernet Transceiver Driver

<span id="page-149-1"></span>**[SWS\_EthIf\_91014] Definition of API function EthIf\_GetCableDiagnosticsResult**

EthTrcv\_CableDiagResultType\* ResultPtr

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

Interface

E\_NOT\_OK: The request has not been accepted

*Parameters (out)* ResultPtr Pointer to the location where the cable diagnostics result shall be stored

**[SWS\_EthIf\_00330]** dThe function [EthIf\\_GetCableDiagnosticsResult](#page-149-2) shall forward the call to function EthTrcv\_GetCableDiagnosticsResult of the corre-

150 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

(EthIfTransceiverIdx).c

d

c

<span id="page-149-0"></span>**8.4.7.7 EthIf\_GetCableDiagnosticsResult**

*Service Name* EthIf\_GetCableDiagnosticsResult

)

*Service ID [hex]* 0x14

*Parameters (inout)* None

*Available via* EthIf.h

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType EthIf\_GetCableDiagnosticsResult (

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

*Description* Retrieves the cable diagnostics result of a given transceiver.

sponding Ethernet Transceiver Driver (EthIfTransceiverIdx).c

<span id="page-149-2"></span>uint8 TrcvIdx,

*Upstream requirements:* [SRS\\_Eth\\_00117](#page-20-11)

<span id="page-150-0"></span>**8.4.7.8 EthIf\_GetPhyIdentifier**

d

*Upstream requirements:* [SRS\\_Eth\\_00117](#page-20-11)

*Service Name* EthIf\_GetPhyIdentifier

*Service ID [hex]* 0x15

*Parameters (inout)* None

*Available via* EthIf.h

Driver (EthIfTransceiverIdx).c

<span id="page-150-1"></span>**8.4.7.9 EthIf\_GetTransceiverMode**

*Service Name* EthIf\_GetTransceiverMode

)

*Parameters (out)*

c

*Sync/Async* Synchronous

)

<span id="page-150-2"></span>**[SWS\_EthIf\_91020] Definition of API function EthIf\_GetPhyIdentifier**

*Syntax* Std\_ReturnType EthIf\_GetPhyIdentifier ( uint8 TrcvIdx,

> <span id="page-150-3"></span>uint32\* OrgUniqueIdPtr, uint8\* ModelNrPtr, uint8\* RevisionNrPtr

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

22.2.4.3.1 PHY Identifer.

*Syntax* Std\_ReturnType EthIf\_GetTransceiverMode ( uint8 TrcvIdx,

Eth\_ModeType\* TrcvModePtr

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

Interface

shall be stored.

stored.

**[SWS\_EthIf\_00334]** dThe function [EthIf\\_GetPhyIdentifier](#page-150-3) shall forward the call to function EthTrcv\_GetPhyIdentifier of the corresponding Ethernet Transceiver

<span id="page-150-5"></span>**[SWS\_EthIf\_91108] Definition of API function EthIf\_GetTransceiverMode** d

<span id="page-150-4"></span>5

151 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Description* Obtains the PHY identifier of the Ethernet Interface according to IEEE 802.3-2015 chapter

OrgUniqueIdPtr Pointer to the memory where the Organizationally Unique Identifier shall be stored.

RevisionNrPtr Pointer to the memory where the Revision Number shall be

ModelNrPtr Pointer to the memory where the Manufacturer's Model Number

E\_NOT\_OK: The request has not been accepted

4

Transceiver Driver

ACTIVE: the transceiver is enable

E\_NOT\_OK: transceiver could not be initialized

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Parameters (out)* TrcvModePtr ETH\_MODE\_DOWN: the transceiver is disabled ETH\_MODE\_

<span id="page-151-2"></span>**[SWS\_EthIf\_00417]** dThe function [EthIf\\_GetTransceiverMode](#page-150-4) shall forward the call to function <EthTrcv>\_GetTransceiverMode of the corresponding Ethernet

<span id="page-151-4"></span>**[SWS\_EthIf\_91110] Definition of API function EthIf\_TransceiverGetLinkState** d

<span id="page-151-1"></span>EthTrcv\_LinkStateType\* LinkStatePtr

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Parameters (out)* LinkStatePtr ETHTRCV\_LINK\_STATE\_DOWN: transceiver is disconnected

<span id="page-151-3"></span>**[SWS\_EthIf\_00421]** dThe function [EthIf\\_TransceiverGetLinkState](#page-151-1) shall forward the call to function <EthTrcv>\_GetLinkState of the corresponding Ethernet

152 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Transceiver Driver

ETHTRCV\_LINK\_STATE\_ACTIVE: transceiver is connected

E\_NOT\_OK: transceiver could not be initialized

*Service ID [hex]* 0x4a

*Parameters (inout)* None

*Available via* EthIf.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the state of the indexed transceiver

Transceiver Driver (EthIfTransceiverIdx).c

<span id="page-151-0"></span>**8.4.7.10 EthIf\_TransceiverGetLinkState**

*Service Name* EthIf\_TransceiverGetLinkState

)

Transceiver Driver (EthIfTransceiverIdx).c

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the link state of the indexed transceiver

*Service ID [hex]* 0x4c

*Parameters (inout)* None

*Available via* EthIf.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_TransceiverGetLinkState ( uint8 TrcvIdx,

<span id="page-152-0"></span>**8.4.7.11 EthIf\_TransceiverGetBaudRate**

*Service Name* EthIf\_TransceiverGetBaudRate

)

*Return value* Std\_ReturnType E\_OK: success

Transceiver Driver (EthIfTransceiverIdx).c

<span id="page-152-1"></span>**8.4.7.12 EthIf\_TransceiverGetDuplexMode**

*Service Name* EthIf\_TransceiverGetDuplexMode

)

*Service ID [hex]* 0x50

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_TransceiverGetDuplexMode ( uint8 TrcvIdx,

*Description* Obtains the baud rate of the indexed transceiver

*Service ID [hex]* 0x4e

*Parameters (inout)* None

*Available via* EthIf.h

c

d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_TransceiverGetBaudRate ( uint8 TrcvIdx,

<span id="page-152-4"></span>**[SWS\_EthIf\_91112] Definition of API function EthIf\_TransceiverGetBaudRate** d

<span id="page-152-2"></span>EthTrcv\_BaudRateType\* BaudRatePtr

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Parameters (out)* BaudRatePtr ETHTRCV\_BAUD\_RATE\_10MBIT: 10MBit connection

**[SWS\_EthIf\_00426]** dThe function [EthIf\\_TransceiverGetBaudRate](#page-152-2) shall forward the call to function EthTrcv\_GetBaudRate of the corresponding Ethernet

<span id="page-152-5"></span>**[SWS\_EthIf\_91114] Definition of API function EthIf\_TransceiverGetDuplexMode**

EthTrcv\_DuplexModeType\* DuplexModePtr

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

5

153 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-152-3"></span>Transceiver Driver

Transceiver Driver

ETHTRCV\_BAUD\_RATE\_100MBIT: 100MBit connection ETHTRCV\_BAUD\_RATE\_1000MBIT: 1000MBit connection ETHTRCV\_BAUD\_RATE\_2500MBIT: 2500MBit connection

E\_NOT\_OK: transceiver could not be initialized

ETHTRCV\_DUPLEX\_MODE\_FULL: full duplex connection

E\_NOT\_OK: transceiver could not be initialized

4 *Parameters (out)* DuplexModePtr ETHTRCV\_DUPLEX\_MODE\_HALF: half duplex connections

**[SWS\_EthIf\_00430]** dThe function [EthIf\\_TransceiverGetDuplexMode](#page-152-3) shall forward the call to function EthTrcv\_GetDuplexMode of the corresponding Ethernet

<span id="page-153-2"></span>**[SWS\_EthIf\_91132] Definition of API function EthIf\_RunCableDiagnostic** d

*Reentrancy* Reentrant Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value* Std\_ReturnType E\_OK: The trigger has been accepted.

*Description* Trigger the cable diagnostics for the given Ethernet transceiver.

Ethernet Transceiver Driver (EthIfTransceiverIdx).c

*Parameters (in)* TrcvIdx Index of the Ethernet transceiver within the context of the

**[SWS\_EthIf\_00466]** dIf the function [EthIf\\_RunCableDiagnostic](#page-153-1) is called, EthIf shall ensure that the corresponding EthIfController is in mode ETH\_MODE\_ACTIVE and forward the call to function EthTrcv\_RunCableDiagnostic of the corresponding

154 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Ethernet Transceiver Driver.

E\_NOT\_OK: The trigger has not been accepted.

*Return value* Std\_ReturnType E\_OK: success

Transceiver Driver (EthIfTransceiverIdx).c

<span id="page-153-0"></span>**8.4.7.13 EthIf\_RunCableDiagnostic**

*Service Name* EthIf\_RunCableDiagnostic

*Service ID [hex]* 0x62

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

c

*Sync/Async* Synchronous

<span id="page-153-1"></span>)

*Syntax* Std\_ReturnType EthIf\_RunCableDiagnostic ( uint8 TrcvIdx

*Available via* EthIf.h

c

*Description* Obtains the duplex mode of the indexed transceiver

<span id="page-154-0"></span>**8.4.7.14 EthIf\_TransceiverGetMacMethod**

*Upstream requirements:* [SRS\\_Eth\\_00117](#page-20-11)

*Service Name* EthIf\_TransceiverGetMacMethod

)

*Return value* Std\_ReturnType E\_OK: success.

*Description* Obtains the media access mode of the transceiver.

*Service ID [hex]* 0x66

*Parameters (inout)* None

*Available via* EthIf.h

*Upstream requirements:* [SRS\\_Eth\\_00117](#page-20-11)

<span id="page-154-1"></span>**[SWS\_EthIf\_00474]**

TransceiverIdx).c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_TransceiverGetMacMethod ( uint8\* TrcvIdx,

EthTrcv\_MacMethodType\* MacModePtr

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Parameters (out)* MacModePtr ETHTRCV\_MAC\_TYPE\_CSMA\_CD: Carrier-sense multiple

dThe function [EthIf\\_TransceiverGetMacMethod](#page-154-3) shall forward the call to function EthTrcv\_GetMacMethod of the corresponding Ethernet Transceiver Driver (EthIf-

155 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-154-3"></span>Transceiver Driver

Physical layer collision avoidance.

access with collicion detection. ETHTRCV\_MAC\_TYPE\_PLCA:

E\_NOT\_OK: transceiver request has not been accepted.

d

c

<span id="page-154-2"></span>**[SWS\_EthIf\_91021] Definition of API function EthIf\_TransceiverGetMacMethod**

<span id="page-155-0"></span>**8.4.8 Wireless(CC2x)**

*Service ID [hex]* 0x32

*Parameters (inout)* None

*Available via* EthIf.h

*Parameters (in)*

c

Driver.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-155-1"></span>**8.4.8.1 EthIf\_GetBufWRxParams**

*Service Name* EthIf\_GetBufWRxParams

)

*Syntax* Std\_ReturnType EthIf\_GetBufWRxParams ( uint8 CtrlIdx,

> uint32\* ParamValues, uint8 NumParams

*Parameters (out)* ParamValues Values of the Parameters requested

*Return value* Std\_ReturnType E\_OK: success

the configuration parameter: [EthIfEnableWEthApi](#page-205-2).c

<span id="page-155-3"></span>**[SWS\_EthIf\_91002] Definition of API function EthIf\_GetBufWRxParams** d

<span id="page-155-2"></span>const WEth\_BufWRxParamIdType\* RxParamIds,

Interface

RxParamIds IDs of the Parameters to read

*Description* Read out values related to the receive direction of the transceiver for a received packet. For

**[SWS\_EthIf\_00341]** dThe function [EthIf\\_GetBufWRxParams](#page-155-2) shall forward the call to function WEth\_GetBufWRxParams of the respective Wireless Ethernet Controller

**[SWS\_EthIf\_00342]** dThe function shall be pre compile time configurable On/Off by

156 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Note: The function requires previous reception ([EthIf\\_RxIndication](#page-166-2)).

example, this could be RSSI or Channel belonging to one single packet.

NumParams Number of Parameters

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

E\_NOT\_OK: failed reading parameters

<span id="page-156-0"></span>**8.4.8.2 EthIf\_GetBufWTxParams**

*Service Name* EthIf\_GetBufWTxParams

)

*Service ID [hex]* 0x31

*Parameters (inout)* None

*Available via* EthIf.h

*Parameters (in)*

c

Driver.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_GetBufWTxParams ( uint8 CtrlIdx,

> uint32\* ParamValues, uint8 NumParams

*Parameters (out)* ParamValues Values of the Parameters requested

*Return value* Std\_ReturnType E\_OK: success

the configuration parameter: [EthIfEnableWEthApi](#page-205-2).c

<span id="page-156-2"></span>**[SWS\_EthIf\_91054] Definition of API function EthIf\_GetBufWTxParams** d

<span id="page-156-1"></span>const WEth\_BufWTxParamIdType\* TxParamIds,

Interface TxParamIds IDs of the Parameter that are requested

*Description* Read out values related to the transmit direction of the transceiver for a transmitted packet.

**[SWS\_EthIf\_00347]** dThe function [EthIf\\_GetBufWTxParams](#page-156-1) shall forward the call to function WEth\_GetBufWTxParams of the respective Wireless Ethernet Controller

**[SWS\_EthIf\_00348]** dThe function shall be pre compile time configurable On/Off by

157 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Note: The function requires previous transmission ([EthIf\\_Transmit](#page-79-6)).

NumParams Number of Parameters that are requested

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

E\_NOT\_OK: failed reading parameters

<span id="page-157-0"></span>**8.4.8.3 EthIf\_SetBufWTxParams**

*Service Name* EthIf\_SetBufWTxParams

)

*Service ID [hex]* 0x33

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Parameters (in)*

c

Driver.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_SetBufWTxParams ( uint8 CtrlIdx,

uint8 NumParams

*Return value* Std\_ReturnType E\_OK: success

single packet.

the configuration parameter: [EthIfEnableWEthApi](#page-205-2).c

<span id="page-157-2"></span>**[SWS\_EthIf\_91017] Definition of API function EthIf\_SetBufWTxParams** d

const uint32\* ParamValues,

<span id="page-157-1"></span>const WEth\_BufWTxParamIdType\* TxParamIds,

Interface

*Description* Set values related to the transmit direction of the transceiver for a specific buffer (packet to be

**[SWS\_EthIf\_00353]** dThe function [EthIf\\_SetBufWTxParams](#page-157-1) shall forward the call to function WEth\_SetBufWTxParams of the respective Wireless Ethernet Controller

**[SWS\_EthIf\_00354]** dThe function shall be pre compile time configurable On/Off by

158 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

TxParamIds IDs of the Parameter that are provided to the transmit radio ParamValues Values of the Parameters that are provided to the transmit radio

NumParams Number of Parameters that are provided to the transmit radio

E\_NOT\_OK: failed setting parameter

sent). For example, this can be the desired transmit power or the channel belonging to one

<span id="page-158-0"></span>**8.4.8.4 EthIf\_SetRadioParams**

*Service Name* EthIf\_SetRadioParams

*Service ID [hex]* 0x34

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

Transceiver Driver.c

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType EthIf\_SetRadioParams ( uint8 TrcvId,

*Return value* Std\_ReturnType E\_OK: success

the configuration parameter: [EthIfEnableWEthApi](#page-205-2).c

the radio settings (channel, ...).

uint8 NumParams

<span id="page-158-2"></span>**[SWS\_EthIf\_91026] Definition of API function EthIf\_SetRadioParams** d

TrcvId Index of the transceiver ParamIds IDs of the Parameters to set ParamValue Values of the Parameters to set

NumParams Number of Parameters to set

*Description* Set values related to a transceiver's wireless radio. For example, this could be the selection of

**[SWS\_EthIf\_00360]** dThe function [EthIf\\_SetRadioParams](#page-158-1) shall forward the call to function WEthTrcv\_SetRadioParams of the respective Wireless Ethernet

**[SWS\_EthIf\_00361]** dThe function shall be pre compile time configurable On/Off by

159 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

E\_NOT\_OK: failed writing parameters

const uint32\* ParamValue,

<span id="page-158-1"></span>const WEthTrcv\_SetRadioParamIdType\* ParamIds,

<span id="page-159-0"></span>**8.4.8.5 EthIf\_SetChanRxParams**

*Service Name* EthIf\_SetChanRxParams

)

*Service ID [hex]* 0x35

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

Transceiver Driver.c

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_SetChanRxParams ( uint8 TrcvId, uint8 RadioId,

uint8 NumParams

*Return value* Std\_ReturnType E\_OK: success

<span id="page-159-2"></span>**[SWS\_EthIf\_91034] Definition of API function EthIf\_SetChanRxParams** d

TrcvId Index of the transceiver

ParamIds IDs of the Parameters to set ParamValues Values of the Parameters to set

NumParams Number of Parameters to set

*Description* Set values related to the receive direction of a transceiver's wireless channel. For example, this

**[SWS\_EthIf\_00366]** dThe function [EthIf\\_SetChanRxParams](#page-159-1) shall forward the call to function WEthTrcv\_SetChanRxParams of the respective Wireless Ethernet

**[SWS\_EthIf\_00367]** dThe function [EthIf\\_SetChanRxParams](#page-159-1) shall be pre compile time configurable On/Off by the configuration parameter: [EthIfEnableWEthApi](#page-205-2).c

160 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

could be a channel parameter like the frequency.

const uint32\* ParamValues,

<span id="page-159-1"></span>const WEthTrcv\_SetChanRxParamIdType\* ParamIds,

RadioId Index of the Transceiver's Radio (including channel)

E\_NOT\_OK: failed writing parameters

<span id="page-160-0"></span>**8.4.8.6 EthIf\_SetChanTxParams**

*Service Name* EthIf\_SetChanTxParams

)

*Service ID [hex]* 0x36

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

Transceiver Driver.c

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_SetChanTxParams ( uint8 TrcvId, uint8 RadioId,

uint8 NumParams

*Return value* Std\_ReturnType E\_OK: success

the configuration parameter: [EthIfEnableWEthApi](#page-205-2).c

this could be the bitrate of a channel.

<span id="page-160-2"></span>**[SWS\_EthIf\_91042] Definition of API function EthIf\_SetChanTxParams** d

TrcvId Index of the transceiver

TxParamIds IDs of the Parameters to set ParamValues Values of the Parameters to set

NumParams Number of Parameters to set

*Description* Set values related to the transmit direction of a transceiver's wireless channel. For example,

**[SWS\_EthIf\_00373]** dThe function [EthIf\\_SetChanTxParams](#page-160-1) shall forward the call to function WEthTrcv\_SetChanTxParams of the respective Wireless Ethernet

**[SWS\_EthIf\_00374]** dThe function shall be pre compile time configurable On/Off by

161 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

const uint32\* ParamValues,

<span id="page-160-1"></span>const WEthTrcv\_SetChanTxParamIdType\* TxParamIds,

RadioId Index of the Transceiver's Radio (including channel)

E\_NOT\_OK: failed writing parameters

<span id="page-161-0"></span>**8.4.8.7 EthIf\_GetChanRxParams**

*Service Name* EthIf\_GetChanRxParams

)

*Service ID [hex]* 0x37

*Parameters (inout)* None

*Available via* EthIf.h

Transceiver Driver.c

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_GetChanRxParams ( uint8 TrcvId, uint8 RadioId,

> uint32\* ParamValues, uint8 NumParams

*Parameters (out)* ParamValues Values of the requested Parameters

*Return value* Std\_ReturnType E\_OK: success

the configuration parameter: [EthIfEnableWEthApi](#page-205-2).c

<span id="page-161-2"></span>**[SWS\_EthIf\_91050] Definition of API function EthIf\_GetChanRxParams** d

TrcvId Index of the transceiver

ParamIds IDs of the Parameters to read

NumParams Number of Parameters to read

*Description* Read values related to the receive direction of the transceiver. For example, this could be a Channel Busy Ratio (CBR) or the average Channel Idle Time (CIT).

**[SWS\_EthIf\_00380]** dThe function [EthIf\\_GetChanRxParams](#page-161-1) shall forward the call to function WEthTrcv\_GetChanRxParams of the respective Wireless Ethernet

**[SWS\_EthIf\_00381]** dThe function shall be pre compile time configurable On/Off by

162 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-161-1"></span>const WEthTrcv\_GetChanRxParamIdType\* ParamIds,

RadioId Index of the Transceiver's Radio ( including channel)

E\_NOT\_OK: failed reading parameters

<span id="page-162-0"></span>**8.4.8.8 EthIf\_GetBufCV2xPC5RxParams**

*Service Name* EthIf\_GetBufCV2xPC5RxParams

)

*Service ID [hex]* 0x3a

*Parameters (inout)* None

*Available via* EthIf.h

<span id="page-162-3"></span>**[SWS\_EthIf\_00521]**

<span id="page-162-4"></span>**[SWS\_EthIf\_00522]**

*Status:* DRAFT

*Status:* DRAFT

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_GetBufCV2xPC5RxParams ( PduIdType PduId,

> uint16\* ParamValues, uint8 NumParams

*Parameters (out)* ParamValues Values of the Parameters requested

<span id="page-162-2"></span>**[SWS\_EthIf\_91201] Definition of API function EthIf\_GetBufCV2xPC5RxParams** d

<span id="page-162-1"></span>const CV2x\_BufCV2xPC5RxParamIdType\* RxParamIds,

PduId Ethernet Interface PDU ID RxParamIds IDs of the Parameters to read

NumParams Number of Parameters

*Return value* Std\_ReturnType E\_OK: success E\_NOT\_OK: failed reading parameter

*Description* Read out values related to the receive direction of the Cellular V2X for a received packet. For example, this could be CBR belonging to one single packet.

dThe function [EthIf\\_GetBufCV2xPC5RxParams](#page-162-1) shall forward the call to function

dThe function [EthIf\\_GetBufCV2xPC5RxParams](#page-162-1) shall be pre compile time config-

163 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

CV2x\_GetBufCV2xPC5RxParams of the respective Cellular V2X Driver.c

urable On/Off by the configuration parameter: [EthIfEnableCV2xApi](#page-203-1).c

Note: The function requires previous transmission ([EthIf\\_RxIndication](#page-166-2)).

<span id="page-163-0"></span>**8.4.8.9 EthIf\_GetBufCV2xPC5TxParams**

*Service Name* EthIf\_GetBufCV2xPC5TxParams

)

*Service ID [hex]* 0x3b

*Parameters (inout)* None

*Available via* EthIf.h

<span id="page-163-3"></span>**[SWS\_EthIf\_00531]**

<span id="page-163-4"></span>**[SWS\_EthIf\_00532]**

*Status:* DRAFT

*Status:* DRAFT

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_GetBufCV2xPC5TxParams ( PduIdType PduId,

> uint16\* ParamValues, uint8 NumParams

*Parameters (out)* ParamValues Values of the Parameters requested

<span id="page-163-2"></span>**[SWS\_EthIf\_91202] Definition of API function EthIf\_GetBufCV2xPC5TxParams** d

<span id="page-163-1"></span>const CV2x\_BufCV2xPC5TxParamIdType\* TxParamIds,

PduId Ethernet Interface PDU ID TxParamIds IDs of the Parameter to get

NumParams Number of Parameters

*Return value* Std\_ReturnType E\_OK: success E\_NOT\_OK: failed reading parameter

*Description* Read out values related to the transmit direction of the Cellular V2X for a transmitted packet.

dThe function [EthIf\\_GetBufCV2xPC5TxParams](#page-163-1) shall forward the call to function

dThe function [EthIf\\_GetBufCV2xPC5TxParams](#page-163-1) shall be pre compile time config-

164 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

CV2x\_GetBufCV2xPC5TxParams of the respective Cellular V2X Driver.c

urable On/Off by the configuration parameter: [EthIfEnableCV2xApi](#page-203-1).c

Note: The function requires previous transmission ([EthIf\\_Transmit](#page-79-6)).

For example, this could be transaction ID belonging to one single packet.

<span id="page-164-0"></span>**8.4.8.10 EthIf\_SetBufCV2xPC5TxParams**

*Service Name* EthIf\_SetBufCV2xPC5TxParams

)

packet.

*Service ID [hex]* 0x3c

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

<span id="page-164-3"></span>**[SWS\_EthIf\_00541]**

<span id="page-164-4"></span>**[SWS\_EthIf\_00542]**

*Status:* DRAFT

*Status:* DRAFT

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_SetBufCV2xPC5TxParams ( PduIdType PduId,

uint8 NumParams

const uint16\* ParamValues,

<span id="page-164-2"></span>**[SWS\_EthIf\_91203] Definition of API function EthIf\_SetBufCV2xPC5TxParams** d

<span id="page-164-1"></span>const CV2x\_BufCV2xPC5TxParamIdType\* TxParamIds,

PduId Ethernet Interface PDU ID TxParamIds IDs of the Parameter to set ParamValues Value of the Parameter to set

NumParams Number of Parameters

*Return value* Std\_ReturnType E\_OK: success E\_NOT\_OK: failed setting parameter

*Description* Set values related to the transmit direction of the Cellular V2X for a specific buffer (packet to be

dThe function [EthIf\\_SetBufCV2xPC5TxParams](#page-164-1) shall forward the call to function

dThe function [EthIf\\_SetBufCV2xPC5TxParams](#page-164-1) shall be pre compile time config-

165 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

CV2x\_SetBufCV2xPC5TxParams of the respective Cellular V2X Driver.c

urable On/Off by the configuration parameter: [EthIfEnableCV2xApi](#page-203-1).c

sent). For example, this can be the desired ProSe per-packet priority belonging to one single

<span id="page-165-0"></span>**8.4.8.11 EthIf\_GetChanCV2xPC5TxParams**

*Service Name* EthIf\_GetChanCV2xPC5TxParams

)

*Service ID [hex]* 0x3d

*Parameters (inout)* None

*Parameters (in)*

*Available via*

<span id="page-165-3"></span>**[SWS\_EthIf\_00551]**

<span id="page-165-4"></span>**[SWS\_EthIf\_00552]**

<span id="page-165-1"></span>**8.5 Callback notifications**

This is a list of functions provided for other modules.

*Status:* DRAFT

*Status:* DRAFT

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_GetChanCV2xPC5TxParams ( uint8 CtrlId, uint8 ChannelId,

> uint32\* ParamValues, uint8 NumParams

*Parameters (out)* ParamValues Value of the requested Parameters

Cv2x\_GetChanTxParams of the respective Cellular V2X Driver.c

urable On/Off by the configuration parameter: [EthIfEnableCV2xApi](#page-203-1).c

Channel Busy Ratio(CBR)

d

<span id="page-165-5"></span>**[SWS\_EthIf\_91204] Definition of API function EthIf\_GetChanCV2xPC5TxParams**

<span id="page-165-2"></span>const CV2x\_GetChanTxParamIdType\* ParamIds,

ChannelId Index of Transceiver's Radio Channel ParamIds IDs of the Parameters to read

dThe function [EthIf\\_GetChanCV2xPC5TxParams](#page-165-2) shall forward the call to function

dThe function [EthIf\\_GetChanCV2xPC5TxParams](#page-165-2) shall be pre compile time config-

166 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

NumParams Number of parameters to read

*Return value* Std\_ReturnType E\_OK: success E\_NOT\_OK: failed setting parameter *Description* Read values related to the receive direction of the channel. For example, this could be a

CtrlId Index of the controller within the context of the Cellular V2X Driver (Transceiver Id)

<span id="page-166-0"></span>**8.5.1 EthIf\_RxIndication**

d

*Upstream requirements:* [SRS\\_Eth\\_00169](#page-21-5)

*Syntax* void EthIf\_RxIndication (

)

<span id="page-166-2"></span>uint8 CtrlIdx,

uint16 DataLen,

*Service Name* EthIf\_RxIndication

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

parameter [IsBroadcast](#page-166-8) to the Ethernet Interface.c

the corresponding measurement data and filter the messagec

c

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-166-1"></span>**[SWS\_EthIf\_00085] Definition of API function EthIf\_RxIndication**

Eth\_FrameType FrameType, boolean IsBroadcast, const uint8\* PhysAddrPtr, const Eth\_DataType\* DataPtr,

Eth\_BufIdxType RxHandleId

TimeTupleType\* IngressTimeTuplePtr,

CtrlIdx Index of the physical Ethernet controller within the context of the

PhysAddrPtr Pointer to Physical source address (MAC address in network byte order) of received Ethernet frame

<span id="page-166-7"></span>RxHandleId Unique receive handle id provided by the Ethernet Driver, to

<span id="page-166-6"></span>identify the ingress queue element per physical Ethernet

Ethernet Interface

<span id="page-166-5"></span><span id="page-166-4"></span>DataPtr Pointer to payload of received Ethernet frame. DataLen Length (bytes) of the payload in received frame. IngressTimeTuplePtr Pointer to ingress timestamp provided as time tuple

<span id="page-166-8"></span><span id="page-166-3"></span>FrameType Frame type of received Ethernet frame IsBroadcast parameter to indicate a broadcast frame

controller

**[SWS\_EthIf\_00151]** dThe Ethernet Driver shall indicate broadcast message with the

**[SWS\_EthIf\_00145]** dIf the VLAN is not active the Ethernet Interface shall increment

167 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Description* Receive indication of an Ethernet frame which was received by the indexed controller

<span id="page-167-0"></span>**8.5.2 EthIf\_TxConfirmation**

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

<span id="page-167-1"></span>**8.5.3 EthIf\_CtrlModeIndication**

*Service Name* EthIf\_CtrlModeIndication

*Service ID [hex]* 0x0e

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous

)

*Syntax* void EthIf\_CtrlModeIndication (

<span id="page-167-2"></span>uint8 CtrlIdx, Eth\_ModeType CtrlMode

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

*Parameters (in)*

c

tion.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthIf\_TxConfirmation

*Syntax* void EthIf\_TxConfirmation (

)

<span id="page-167-4"></span>uint8 CtrlIdx,

*Description* Confirms frame transmission by the indexed controller

Eth\_BufIdxType BufIdx, Std\_ReturnType Result

<span id="page-167-7"></span>**[SWS\_EthIf\_00091] Definition of API function EthIf\_TxConfirmation** d

<span id="page-167-6"></span>CtrlIdx Index of the physical Ethernet controller within the context of the

Result E\_OK: The transmission was successful, E\_NOT\_OK: The transmission failed.

Ethernet Interface

<span id="page-167-5"></span>BufIdx Index of the transmitted buffer

**[SWS\_EthIf\_00255]** d[EthIf\\_TxConfirmation](#page-167-4) shall pass the Result received within [EthIf\\_TxConfirmation](#page-167-4) to the configured upper layer via <UL>\_TxConfirma-

<span id="page-167-8"></span>**[SWS\_EthIf\_00231] Definition of callback function EthIf\_CtrlModeIndication** d

<span id="page-167-3"></span>CtrlIdx Index of the physical Ethernet controller within the context of the

Ethernet Interface

CtrlMode Notified Ethernet controller mode

5

168 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

4

*Description* Called asynchronously when mode has been read out. Triggered by previous <EthDrv>\_Set ControllerMode call. Can directly be called within the trigger functions.

**[SWS\_EthIf\_00252]** dThe function shall call EthSM\_CtrlModeIndication.c

<span id="page-168-2"></span>**[SWS\_EthIf\_00232] Definition of callback function EthIf\_TrcvModeIndication** d

TrcvMode Notified Ethernet transceiver mode

*Description* Called asynchronously when a mode change has been read out. If the function is triggered by

169 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Interface

previous call of EthTrcv\_SetTransceiverMode it can directly be called within the trigger function.

*Parameters (out)* None *Return value* None

*Available via* EthIf.h

<span id="page-168-0"></span>**8.5.4 EthIf\_TrcvModeIndication**

*Service Name* EthIf\_TrcvModeIndication

*Service ID [hex]* 0x0f

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

*Parameters (in)*

c

*Sync/Async* Synchronous

)

*Syntax* void EthIf\_TrcvModeIndication (

<span id="page-168-1"></span>uint8 TrcvIdx, Eth\_ModeType TrcvMode

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

c

<span id="page-169-0"></span>**8.5.5 EthIf\_SwitchPortModeIndication**

*Service Name* EthIf\_SwitchPortModeIndication

<span id="page-169-3"></span>)

*Service ID [hex]* 0x46

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

<span id="page-169-1"></span>**8.5.6 EthIf\_SleepIndication**

*Status:* DRAFT

*Service ID [hex]* 0x68

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Upstream requirements:* [SRS\\_Eth\\_00156](#page-21-6)

*Service Name* EthIf\_SleepIndication (draft)

)

*Syntax* void EthIf\_SleepIndication (

uint8 TrcvIdx

*Parameters (in)*

c

d

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* void EthIf\_SwitchPortModeIndication ( uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_ModeType PortMode

<span id="page-169-4"></span>**[SWS\_EthIf\_91055] Definition of API function EthIf\_SwitchPortModeIndication** d

SwitchPortIdx Index of the port at the addressed switch.

PortMode Notified Ethernet Switch port mode.

*Description* The EthIf shall determine the expected notifications based on the EthSwtPort configuration. In

API EthIf\_SwitchPortModeIndication()

<span id="page-169-2"></span>**[SWS\_EthIf\_91006] Definition of API function EthIf\_SleepIndication**

*Parameters (in)* TrcvIdx Index of the Ethernet transceiver within the context of the

5

170 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Ethernet Interface

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

case the EthSwtPort references an EthTrcv the EthIf expects a notification from the EthTrcv via API EthIf\_TrcvModeIndication(). Otherwise the EthIf expects a notification from the EthSwt via

4

dThe function shall call EthSM\_SleepIndication with the corresponding EthIfCtrl.c

<span id="page-170-1"></span>**[SWS\_EthIf\_91024] Definition of callback function EthIf\_StreamStateIndication**

returned

inactive)

*Description* The function is called by the EthSwt driver module once it has successfully set the streams

171 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

network. This could be used e.g. for Ethernet hardware which is compliant to the OA TC10. In this case the Ethernet hardware (PHY) detect an Sleep.Indication which was triggered by a

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver StreamHandleIdxPtr Pointer to the StreamHandleIdx for which the current status is

StreamActivityStatus Activity status of the StreamHandleIdx (True = active, False =

activity status in the Ethernet switch given with SwitchIdx, triggered by a previous call of EthIf\_

*Description* This API is called by the corresponding EthTrcv, if a sleep indication was detected on the

Sleep.Request of the connected link partner.

**Tags:** atp.Status=draft

*Available via* EthIf.h

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Eth\\_00156](#page-21-6)

<span id="page-170-0"></span>**8.5.7 EthIf\_StreamStateIndication**

*Upstream requirements:* [FO\\_RS\\_Fw\\_00011](#page-19-20)

*Service Name* EthIf\_StreamStateIndication (draft)

)

*Syntax* void EthIf\_StreamStateIndication (

SetStreamState. **Tags:** atp.Status=draft

<span id="page-170-3"></span>uint8 SwitchIdx,

uint8 StreamHandleIdxPtr, boolean StreamActivityStatus

*Status:* DRAFT

*Service ID [hex]* 0x93

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf\_Cbk.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-170-2"></span>**[SWS\_EthIf\_00497]**

c

d

c

<span id="page-171-0"></span>**8.5.8 EthIf\_StreamStatisticsIndication**

*Upstream requirements:* [FO\\_RS\\_Fw\\_00011](#page-19-20)

*Service Name* EthIf\_StreamStatisticsIndication (draft)

)

*Syntax* void EthIf\_StreamStatisticsIndication ( uint8 SwitchIdx, uint8 NumberOfBuckets,

**Tags:** atp.Status=draft

<span id="page-171-1"></span>**8.5.9 EthIf\_SwitchMacSecGetMacSecStatisticsNotification**

*Service Name* EthIf\_SwitchMacSecGetMacSecStatisticsNotification (draft)

)

*Syntax* void EthIf\_SwitchMacSecGetMacSecStatisticsNotification (

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

const EthSwt\_MgmtInfoType\* MgmtInfoPtr

5

172 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Status:* DRAFT

*Service ID [hex]* 0x94

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf\_Cbk.h

**SecStatisticsNotification**

*Service ID [hex]* 0x7c

*Sync/Async* Asynchronous

*Status:* DRAFT

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

**tion**

d

c

d

<span id="page-171-2"></span>**[SWS\_EthIf\_91023] Definition of callback function EthIf\_StreamStatisticsIndica-**

<span id="page-171-3"></span>const Eth\_StreamStatisticCounterType\* ListOfBucketsPtr

NumberOfBuckets Number of counting buckets in the switch

ListOfBucketsPtr Pointer to the bucket counter values

*Description* The function is called by the lower layer once it has successfully retrieved the stream statistics (i.e. bucket counter values) from the EthSwt driver given with SwitchIdx.

<span id="page-171-4"></span>**[SWS\_EthIf\_91234] Definition of callback function EthIf\_SwitchMacSecGetMac**

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

Ethernet Switch Driver. SwitchIdx in context of the EthIf (EthIf Switch/EthIfSwitchIdx), PortIdx in context of EthSwt (EthSwtPort/

4

*Parameters (out)* MgmtInfoPtr Pointer to the management information within the context of an

*Description* Callback to notify that EthSwt\_MacSecGetMacSecStatistics has finished and provide the

<span id="page-172-2"></span>**[SWS\_EthIf\_91235] Definition of callback function EthIf\_MacSecGetMacSec**

*Parameters (in)* CtrlIdx Index of the Ethernet controller within the context of the Ethernet Interface

*Description* Callback to notify that EthTrcv\_MacSecGetMacSecStatistics has finished and provide the

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

173 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

requested statistics. **Tags:** atp.Status=draft

<span id="page-172-0"></span>**8.5.10 EthIf\_MacSecGetMacSecStatisticsNotification**

*Service Name* EthIf\_MacSecGetMacSecStatisticsNotification (draft)

uint8 CtrlIdx

requested statistics. **Tags:** atp.Status=draft

)

*Syntax* void EthIf\_MacSecGetMacSecStatisticsNotification (

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

EthSwtPortIdx).

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

*Available via* EthIf.h

**StatisticsNotification**

*Service ID [hex]* 0x7d

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

<span id="page-172-1"></span>**8.6 Scheduled functions**

*Sync/Async* Synchronous

*Status:* DRAFT

c

d

c

<span id="page-173-0"></span>**8.6.1 EthIf\_MainFunctionRx**

*Service ID [hex]* 0x20

c

d

c

*Available via* SchM\_EthIf.h

<span id="page-173-3"></span>*Service Name* EthIf\_MainFunctionRx

**Rx\_<PriorityProcessing ShortName>**

void )

*Status:* OBSOLETE

*Service ID [hex]* 0x42

*Available via* EthIf\_SchM.h

*Syntax* void EthIf\_MainFunctionRx ( void )

<span id="page-173-5"></span>**[SWS\_EthIf\_00097] Definition of scheduled function EthIf\_MainFunctionRx** d

*Description* The function checks for new received frames and issues reception indications in polling mode.

**[SWS\_EthIf\_00099]** dThe receive frame check shall be pre compile time configurable

<span id="page-173-4"></span>**[SWS\_EthIf\_91051] Definition of scheduled function EthIf\_MainFunction**

On/Off by the configuration parameter: [EthIfEnableRxInterrupt](#page-203-0).c

<span id="page-173-1"></span>**8.6.2 EthIf\_MainFunctionRx\_<PriorityProcessing ShortName>**

*Service Name* EthIf\_MainFunctionRx\_<PriorityProcessing ShortName> (obsolete)

**Tags:** atp.Status=obsolete

*Syntax* void EthIf\_MainFunctionRx\_<PriorityProcessing ShortName> (

EthIfPhysCtrlRxMainFunctionPriorityProcessing.

<span id="page-173-2"></span>**8.6.3 EthIf\_MainFunctionRx\_<IngressQueueProcessing ShortName>**

174 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Description* The function checks for new received frames at the related Ethernet controller or CanXL

controller and reception queue by calling <EthDrv>\_Receive() with the respective FifoIdx. Eth If\_MainFunctionRx shall receive frames from all FIFOs that are not assigned for processing via

<span id="page-174-1"></span>**[SWS\_EthIf\_91139] Definition of scheduled function EthIf\_MainFunction**

*Service Name* EthIf\_MainFunctionRx\_<IngressQueueProcessing ShortName> (draft)

*Syntax* void EthIf\_MainFunctionRx\_<IngressQueueProcessing ShortName> (

*Description* The function checks for new received Ethernet frames at the related Ethernet controller and the

XL controller calling CanXL\_Receive() with the respective FifoIdx.

<span id="page-174-4"></span>**[SWS\_EthIf\_00113] Definition of scheduled function EthIf\_MainFunctionTx** d

*Description* The function issues transmission confirmations in polling mode. It checks also for transceiver

**[SWS\_EthIf\_00100]** dThe transmission confirmation check shall be pre compile time configurable On/Off by the configuration parameter: [EthIfEnableTxInterrupt](#page-204-0).c

**[SWS\_EthIf\_00101]** dThe frequency of polling the transceiver state change shall be configurable by the configuration parameter: [EthIfTrcvLinkStateChgMain-](#page-214-0)

175 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

related ingress queue referenced via EthIfPhysCtrlRxIngressQueueRef, or at the related Can XL controller and the related ingress FIFO referenced via EthIfCanXLCtrlRxIngressFifoRef. In case of Ethernet controller calling Eth\_Receive() with the respective QueueIdx. In case of Can

**Rx\_<IngressQueueProcessing ShortName>**

<span id="page-174-3"></span>void )

**Tags:** atp.Status=draft

*Status:* DRAFT

*Service ID [hex]* 0x9c

*Available via* EthIf.h

<span id="page-174-0"></span>**8.6.4 EthIf\_MainFunctionTx**

*Service ID [hex]* 0x21

*Available via* SchM\_EthIf.h

*Service Name* EthIf\_MainFunctionTx

*Syntax* void EthIf\_MainFunctionTx ( void )

<span id="page-174-2"></span>state changes.

d

c

c

[Reload](#page-214-0).c

*Upstream requirements:* [SRS\\_Eth\\_00170](#page-21-1)

<span id="page-175-1"></span>**8.6.5 EthIf\_MainFunctionState**

*Service ID [hex]* 0x05

c

StatePeriod.c

*Available via* EthIf\_SchM.h

*Service Name* EthIf\_MainFunctionState

EthTrcv\_GetPhySignalQuality.c

with the obtained signal quality.c

running AND

ETH\_MODE\_ACTIVE

*Syntax* void EthIf\_MainFunctionState ( void )

<span id="page-175-3"></span>**[SWS\_EthIf\_91104] Definition of scheduled function EthIf\_MainFunctionState** d

*Description* The function is polling different communication hardware (Ethernet transceiver, Ethernet switch

**[SWS\_EthIf\_00407]** dThe function [EthIf\\_MainFunctionState](#page-175-2) shall poll Ethernet communication hardware related information with the period of EthIfMainFunction-

**[SWS\_EthIf\_00408]** dFor each Ethernet switch port where a link state ETHTRCV\_- LINK\_STATE\_ACTIVE is yielded and references an Ethernet Transceiver the function

**[SWS\_EthIf\_00409]** dFor each Ethernet transceiver where a link state of ETHTRCV\_- LINK\_STATE\_ACTIVE is yielded the function shall poll the signal quality by calling

**[SWS\_EthIf\_00410]** dThe obtained signal quality value shall be stored as type of [EthIf\\_SignalQualityResultType](#page-67-2). The value shall always be stored as [Actu](#page-67-3)[alSignalQuality](#page-67-3). If the obtained signal quality is higher than the stored highest signal quality ([HighestSignalQuality](#page-67-4)), then HighestSignalQuality shall be updated with the obtained signal quality. If the obtained signal quality is lower than the lowest signal quality ([LowestSignalQuality](#page-67-5)), then LowestSignalQuality shall be updated

<span id="page-175-0"></span>**[SWS\_EthIf\_00498]** dEthIf shall check its maintained Ethernet hardware (Ethernet switch port, Ethernet transceiver), if the Ethernet hardware has reached the requested

• the timer to switch off the EthSwtPort (see EthIfSwitchOffPortTimeDelay) is not

• the timer to keep the EthSwtPort in ETH\_MODE\_ACTIVE (see EthIfPortStartupActiveTime) is not running and the EthSwtPort has not been requested with

176 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

mode and requested link state under the following conditions:

shall poll the signal quality by calling EthSwt\_GetPortSignalQuality.c

<span id="page-175-2"></span>ports) related information, e.g. link state, signal quality.

If EthIf detects that the requested mode and / or requested link state has not reached,

1. This shall ensure to re-trigger a wake-up on the network, if e.g. OA TC10 compliant hardware is used (see [\[5,](#page-15-6) OPEN Sleep/Wake-up Specification for Automotive

2. Additionally, the check shall not try to re-establish a requested mode if the timer to switch off the EthSwtPort (requested via EthIfSwitchOffPortTimeDelay) or the timer to keep the EthSwtPort active (requested via EthIfPortStartupActiveTime) is running. Switching-off of the Ethernet hardware in an Ethernet switched network after EthIfSwitchOffPortTimeDelay expires, lead to a situation that an Ethernet switch port and the connected Ethernet hardware (PHY) of the link partner are not synchronized. Thus, first the connected PHY will be switched off and after EthIfSwitchOffPortTimeDelay the Ethernet switch port. This is acceptable since the network management has already confirmed to go to sleep. For example, if using OA TC10 compliant Ethernet hardware, the ECU which is connected to the Ethernet switch trigger a Sleep.Request on the network and bring the connected Ethernet switch ports and its own Ethernet hardware to sleep mode, due to the specified OA TC10 synchronized shutdown of the Ethernet hardware. Thus, the ECU that maintain the Ethernet switch may detect a link down on the affected Ethernet switch port, which should be ignored by the EthIf, if the switch-off of the Ethernet switch port was already triggered but not forwarded to the Ethernet

dFor EthIfTransceiver where the referenced EthTrcv is acting as a passive communication slave (EthTrcvActAsSlavePassiveEnabled set to TRUE), EthIf shall check for unexpected link down. If an unexpected link down (link state is requested with ETHTRCV\_LINK\_STATE\_ACTIVE, but current link state is ETHTRCV\_LINK\_STATE\_- DOWN) lasts as long as specified in EthIfQualifiedUnexptecedLinkDownTime, EthIf shall trigger to release the affected communication channel by calling EthSM\_SleepIndication. If an unexpected link down was detected, the EthSM shall immediatedly be indicated via EthSM\_TrcvLinkStateChg without considering EthIfQualifiedUn-

Note: [\[SWS\\_EthIf\\_00499\]](#page-176-0) should grant that a communication channel that act as an passive communication channel will shutdown even though the communiation master could not transmit a sleep over the network (e.g. hardware failure, unexpected shut-

177 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

down of the ECU that act as communication master, a.s.o).

EthIf shall re-trigger the requested mode and link state, respectively.c

Note:

Ethernet]).

switch.

<span id="page-176-0"></span>**[SWS\_EthIf\_00499]**

*Status:* DRAFT

expectedLinkDownTime.c

*Upstream requirements:* [SRS\\_Eth\\_00156](#page-21-6)

change of a certain Ethernet switch port group.

each upper layer a header part as element of a single linked list. All headers together with the payload form an entire Ethernet frame

reception buffer (ingress queue element) of the

<span id="page-177-0"></span>**8.7 Expected interfaces**

<span id="page-177-1"></span>**8.7.1 Mandatory interfaces**

ality of the module.

There are no mandatory interfaces.

<span id="page-177-2"></span>**8.7.2 Optional interfaces**

of the module.

d

c

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

*API Function Header File Description*

Note: This section defines all interfaces, which are required to fulfill the core function-

<span id="page-177-3"></span>**[SWS\_EthIf\_00102] Definition of mandatory interfaces required by module EthIf**

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-177-4"></span>**[SWS\_EthIf\_00103] Definition of optional interfaces requested by module EthIf** d

BswM\_EthIf\_PortGroupLinkStateChg BswM\_EthIf.h Function called by EthIf to indicate the link state

CanXL\_GetControllerMode CanXL.h Obtains the communication state of the indexed

CanXL\_GetPhysAddr CanXL.h Obtains the physical source address used by the

CanXL\_ImmediateTransmit (draft) CanXL.h Request transmission of an Ethernet frame, where

CanXL\_ProvideTxBuffer CanXL.h Provides access to a transmit buffer of the queue

CanXL\_SetControllerMode CanXL.h Enables / Disables Rx/Tx communication of the

5

178 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

CanXL\_Receive CanXL.h Receive a frame from the related queue. CanXL\_ReleaseRxBuffer (draft) CanXL.h Indication from the upper layer to release the

controller

indexed controller

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

indexed controller

related to the specified priority

given physical Ethernet controller.

4

CanXL\_Transmit CanXL.h Triggers transmission of a previously filled transmit

Eth\_GetControllerMode Eth.h Obtains the communication state of the indexed

Eth\_GetCurrentTimeTuple (draft) Eth.h Reads the time tuple of the current time of the

Eth\_GetPhcTime (draft) Eth.h Returns the current time value out of the HW

Eth\_GetPhysAddr Eth.h Obtains the physical source address used by the

Eth\_ImmediateTransmit (draft) EthIf.h Request transmission of an Ethernet frame, where

Eth\_ProvideTxBuffer Eth.h Provides access to a transmit buffer of the queue

Eth\_SetControllerMode Eth.h Enables / Disables Rx/Tx communication of the

5

179 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Eth\_Receive Eth.h Receive a frame from the related queue. Eth\_ReleaseRxBuffer (draft) EthIf.h Indication from the upper layer to release the

Eth\_ReadMii Eth.h Reads a transceiver register

CanXL\_TxConfirmation CanXL.h Triggers frame transmission confirmation CanXLTrcv\_GetLinkState CanXLTrcv.h Obtains the link state of the indexed transceiver CanXLTrcv\_GetTransceiverMode CanXLTrcv.h Obtains the state of the indexed transceiver CanXLTrcv\_SetTransceiverMode CanXLTrcv.h Enables / disables the indexed transceiver

buffer

CV2x.h Read out values related to a received packet. For

CV2x.h Read out values related to the receive direction for a

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

registers of the PHC. **Tags:** atp.Status=draft

indexed controller

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

indexed controller

related to the specified priority

given physical Ethernet controller.

CV2x.h Set values related to the transmit direction for a

CV2x.h Read values related to the receive direction of the

Ratio (CBR)

controller

value.

CV2x\_Receive **Tags:** atp.Status=draft

example, this could be CBR to one single packet.This API is valid only within the context of

transmitted packet. For example, this could be transaction ID to one single packet. This API is valid only within the context of CV2x\_TxConfirmation

channel. For example, this could be a Channel Busy

specific buffer (packet to be sent). For example, this can be PPPP belonging to one single packet.

timestamp clock and the current time of the PHC in an atomic operation. If no PHC is supported, the PHC value will be a copy of the timestamp clock

each upper layer a header part as element of a single linked list. All headers together with the payload form an entire Ethernet frame

reception buffer (ingress queue element) of the

*API Function Header File Description*

CV2x\_GetBufCV2xPC5RxParams

CV2x\_GetBufCV2xPC5TxParams

CV2x\_GetChanCV2xPC5TxParams

CV2x\_SetBufCV2xPC5TxParams

(draft)

(draft)

(draft)

(draft)

4

Eth\_SetPhcCorrection (draft) Eth.h Sets PHC parameters to adapt rate and offset of the

Eth\_SetPpsSignalMode (draft) Eth.h Enables/disables the generation of a PPS signal

Eth\_Transmit Eth.h Triggers transmission of a previously filled transmit

Eth\_TxConfirmation Eth.h Triggers frame transmission confirmation Eth\_WriteMii Eth.h Configures a transceiver register or triggers a

EthSM\_CtrlModeIndication EthSM.h Called when mode has been read out. Either

EthSM\_SleepIndication (draft) EthSM.h This API is called by the EthIf and indicate that a

EthSM\_TrcvLinkStateChg EthSM.h This service is called by the Ethernet Interface to

EthSwt\_GetStreamStatistics (draft) EthSwt.h Requests the statistics (bucket counter values) of an

EthSwt\_PortEnableTimeStamp EthSwt.h Activates egress time stamping on a dedicated

EthSwt\_SetMgmtInfo EthSwt.h Extends the Ethernet frame prepared previously by

5

180 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

EthSwt\_ExtractStreamHandleIdx

(draft)

Eth\_SetPhcTime (draft) Eth.h Sets the absolute time of the PHC.

PHC.

buffer

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

function offered by the receiver

within the trigger functions.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

EthSwt.h Extracts the StreamHandleIdx from the switch

report a transceiver link state change.

Ethernet switch of all configured streams.

"time stamped" by network design.

only on specific ports.

EthSwt\_EthTxPrepareFrame() with the

management information to achieve transmission

vendor specific part of the network packet header

message object on a dedicated port of a Switch if EthSwtPortTimeStampSupport is set to TRUE for this port. The selective activation of dedicated message objects for time stamping reduces the number of notification calls only to the required calls. Some HW does store once the egress time stamp marker and some HW needs it always before transmission. There will be no disabled functionality, due to the fact, that the message type is always

triggered by previous EthIf\_GetControllerMode or by EthIf\_SetControllerMode call. Can directly be called

sleep indication was detected on the network. This API is only called if the ECU is acting as a passive communication slave on the corresponding communication channel (the referenced EthTrcv of the affected EthIfTransceiver has set EthTrcvActAs SlavePassiveEnabled to TRUE). This could be used e.g. for Ethernet hardware which is compliant to the OA TC10. In this case the Ethernet hardware detect an Sleep.Indication which was triggered by a Sleep.Request of the connected link partner.

*API Function Header File Description*

(e.g. diagnostic application) via the EthIf module to control the activity status of a configured stream (given with StreamHandleIdx) within an dedicated

Ethernet switch (given with SwitchIdx).

parameters used by the indexed transceiver

successfully set the StreamHandleIdx in the switch.

successfully retrieved the stream statistics (i.e. bucket counter values) from the EthSwt driver given

security events with context data to the IdsM.

module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->Sdu Length. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->Sdu Length. If not, it returns E\_NOT\_OK without

confirms the transmission of a PDU, or the failure to

received packet. For example, this could be RSSI or Channel belonging to one single packet.This API is valid only within the context of WEth\_Receive

a transmitted packet. This API is valid only within

specific buffer (packet to be sent). For example, this can be the desired transmit power or the channel

the context of WEth\_TxConfirmation.

belonging to one single packet.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

security events to the IdsM. **Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

changing PduInfoPtr.

transmit a PDU.

communication interface module.

with SwitchIdx

IdsM.h This API is the application interface to report

4

EthSwt\_SetStreamState (draft) EthSwt.h This function is called by an upper layer application

EthTrcv\_GetBaudRate EthTrcv.h Obtains the baud rate of the indexed transceiver EthTrcv\_GetDuplexMode EthTrcv.h Obtains the duplex mode of the indexed transceiver EthTrcv\_GetLinkState EthTrcv.h Obtains the link state of the indexed transceiver EthTrcv\_GetTransceiverMode EthTrcv.h Obtains the state of the indexed transceiver EthTrcv\_SetTransceiverMode EthTrcv.h Enables / disables the indexed transceiver EthTrcv\_StartAutoNegotiation EthTrcv.h Restarts the negotiation of the transmission

Fw\_StreamStateIndication (draft) Fw\_Cbk.h The function is called by the EthIf once it has

IdsM\_SetSecurityEvent (obsolete) IdsM.h This API is the application interface to report

LSduR\_EthIfRxIndication (draft) LSduR\_EthIf.h Indication of a received PDU from a lower layer

LSduR\_EthIfTriggerTransmit (draft) LSduR\_EthIf.h Within this API, the upper layer module (called

LSduR\_EthIfTxConfirmation (draft) LSduR\_EthIf.h The lower layer communication interface module

WEth\_GetBufWRxParams WEth.h Read out values related to the receive direction for a

WEth\_GetBufWTxParams WEth.h Read out values related to the transmit direction for

5

181 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

WEth\_SetBufWTxParams WEth.h Set values related to the transmit direction for a

Fw\_StreamStatisticsIndication (draft) Fw\_Cbk.h The function is called by the lower layer once it has

*API Function Header File Description*

IdsM\_SetSecurityEventWithContext

Data (obsolete)

transceiver. For example, this could be a Channel Busy Ratio (CBR) or the average Channel Idle Time

transceiver's wireless channel.For example, this could be a channel parameter like the frequency.

transceiver's wireless channel. For example, this

For example, this could be the selection of the radio

could be the bitrate of a channel.

settings (channel, ...).

4

WEthTrcv\_GetChanRxParams WEthTrcv.h Read values related to the receive direction of the

WEthTrcv\_SetChanRxParams WEthTrcv.h Set values related to the receive direction of a

WEthTrcv\_SetChanTxParams WEthTrcv.h Set values related to the transmit direction of a

WEthTrcv\_SetRadioParams WEthTrcv.h Set values related to a transceiver's wireless radio.

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

**Don't care** reentrancy of interface not relevant for this module (in general it is in this

<span id="page-181-3"></span>**[SWS\_EthIf\_00108] Definition of configurable interface <User>\_TrcvLinkState**

Interface

5

182 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

ETHTRCV\_LINK\_STATE\_ACTIVE transceiver link is up

<span id="page-181-1"></span>TrcvLinkState ETHTRCV\_LINK\_STATE\_DOWN transceiver link is down

EthTrcv\_LinkStateType TrcvLinkState

(CIT).

*API Function Header File Description*

c

**Chg** d

*Parameters (in)*

<span id="page-181-0"></span>**8.7.3 Configurable interfaces**

**Reentrant** interface is reentrant

case not reentrant).

*Sync/Async* Synchronous *Reentrancy* Don't care

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Service Name* <User>\_TrcvLinkStateChg

)

*Syntax* void <User>\_TrcvLinkStateChg (

*Description* Indicates the change of a transceiver state

<span id="page-181-2"></span>uint8 CtrlIdx,

Terms and definitions:

are not fixed because they are configurable.

4

**[SWS\_EthIf\_00109]** dThe callback function shall be configurable by the configuration

**[SWS\_EthIf\_00230]** dUpon change of the physical link state [<User>\\_Tr-](#page-181-2)

Note: This means that [<User>\\_TrcvLinkStateChg](#page-181-2) can be called independent of the according EthIfController mode when more than one EthIfController is bound to

183 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

[cvLinkStateChg](#page-181-2) shall be invoked for every affected EthIfController.c

*Available via* configurable

the same physical channel.

parameter: [EthIfTrcvLinkStateChgFunction](#page-246-1).c

c

<span id="page-183-0"></span>**9 Sequence diagrams**

underlying Ethernet Controller Driver.

ease understanding of the specification.

EthIf\_Init(const EthIf\_ConfigType\*)

«module» :EthIf

Eth\_Init(const Eth\_ConfigType\*)

EthTrcv\_Init(const EthTrcv\_ConfigType\*)

**Figure 9.1: Initialization**

184 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-183-1"></span>**9.1 Initialization**

EthIf\_Initalization EthIf 1.0 fix0ec2

«module» :EcuM

Name: Package: Version: Author:

The sequence diagrams show the basic operations carried out during operation. They show the interaction of the Ethernet Interface with upper layer BSW module and the

Please note that the sequence diagrams are an extension for illustrational purposes to

«module» :Eth

uint8, uint16)

Eth\_WriteMii(Std\_ReturnType, uint8, uint8,

AUTOSAR CP R24-11

«module» :EthTrcv

«module» :Eth

EthTrcv\_SetTransceiverMode(TrcvIdx,

ETH\_MODE\_ACTIVE)

EthIf\_TrcvModeIndication(CtrlIdx, ETH\_MODE\_ACTIVE): int

**Figure 9.2: Communication Initialization**

185 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

EthTrcv\_TransceiverLinkStateRequest(TrcvIdx, ETHTRCV\_LINK\_STAT\_ACTIVE)

EthIf\_CtrlModeIndication(CtrlIdx, ETH\_MODE\_ACTIVE)

Eth\_SetControllerMode

(CtrlIdx, ETH\_MODE\_ACTIVE)

<span id="page-184-0"></span>**9.2 Communication Initialization**

EthIf\_SetControllerMode(CtrlIdx, ETH\_MODE\_ACTIVE)

EthIf\_CommunicationInitialization

EthSM\_CtrlModeIndication(CtrlIdx, ETH\_MODE\_ACTIVE)

«module» :EthIf

«module» :EthSM

Name: Package: Version: Author:

EthIf 1.0 fix0ec2 AUTOSAR CP R24-11

«module» :EthTrcv

«module» :Eth

Eth\_WriteMii(Std\_ReturnType, uint8, uint8,

uint8, uint16)

Eth\_TxConfirmation()

EthIf\_TxConfirmation()

Eth\_TxConfirmation()

Eth\_Transmit()

EthIf\_MainFunctionTx()

Eth\_ProvideTxBuffer()

«Module» :EthSwt

EthTrcv\_Init(const EthTrcv\_ConfigType\*)

Eth\_Init(const Eth\_ConfigType\*)

**Figure 9.3: Switch Initialization**

«module» EthIf

**Figure 9.4: Frame Transmission in Polling Mode with indirect data provision**

186 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-185-0"></span>**9.3 Switch Initialization**

EthIf\_SwitchInitalization

<span id="page-185-1"></span>**9.4 Data Transmission**

opt SduDataPtr == NULL\_PTR

LSduR\_EthIfTxConfirmation()

EthIf\_Transmit()

LSduR\_EthIfTriggerTransmit()

«module» LSduR

EthIf\_Init(const EthIf\_ConfigType\*)

«module» :EthIf

EthSwt\_Init(const EthSwt\_ConfigType\*)

«module» :EcuM

EthIf 1.0 fix0ec2

Name: Package: Version: Author:

AUTOSAR CP R24-11

«module» :EthTrcv

> «module» Eth

EthIf\_TxConfirmation()

EthIf\_TxConfirmation()

EthIf\_RxIndication() Eth\_Receive()

Eth\_Receive()

Eth\_ReleaseRxBuffer()

EthIf\_MainFunctionRx()

Eth\_ImmediateTransmit()

Eth\_Transmit()

Eth\_ProvideTxBuffer()

«module» EthIf

**Figure 9.5: Frame Transmission in Interrupt Mode with indirect data provision**

**Figure 9.6: Frame Transmission in Interrupt Mode with direct data provision**

«module» EthIf

**Figure 9.7: Frame Reception in Polling Mode**

187 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

«module» EthIf

«module» LSduR

> «module» LSduR

<span id="page-186-0"></span>**9.5 Data Reception**

opt Pdu.KeepLocalBuffer == True

«module» LSduR

opt SduDataPtr == NULL\_PTR

LSduR\_EthIfTxConfirmation()

LSduR\_EthIfTxConfirmation()

EthIf\_ReleaseRxBuffer()

LSduR\_EthIfRxIndication()

EthIf\_Transmit()

EthIf\_Transmit()

LSduR\_EthIfTriggerTransmit()

AUTOSAR CP R24-11

«module» Eth

Eth\_TxIrqHdlr\_<CtrlIdx>()

«module» Eth

Eth\_TxIrqHdlr\_<CtrlIdx>()

«module» Eth

Eth\_ReleaseRxBuffer()

EthIf\_RxIndication()

«module» EthIf

**Figure 9.8: Frame Reception in Interrupt Mode**

EthTrcv\_GetLinkState(Std\_ReturnType, uint8,

EthTrcv\_LinkStateType\*\*)

**Figure 9.9: Link State Change**

188 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

EthIf\_MainFunctionState()

EthIf\_MainFunctionRx()

«module» LSduR

opt Pdu.KeepLocalBuffer == True

<span id="page-187-0"></span>**9.6 Link State Change**

EthIf 1.0 fix0ec2

EthIf\_LinkStateChange

Name: Package: Version: Author:

alt

LSduR\_EthIfRxIndication()

EthIf\_ReleaseRxBuffer()

UL «module»

[EthIfMainFunctionStatePeriod NOT defined]

[EthIfMainFunctionStatePeriod defined]

UL\_LinkStateChange(CtrlIdx, LinkState)

:EthIf

AUTOSAR CP R24-11

«module» Eth

«module» :EthTrcv

Eth\_RxIrqHdlr\_<CtrlIdx>()

<span id="page-188-0"></span>**9.7 Link State Change without Port Groups**

EthIf\_EthSwt\_LinkStateChange\_NoPortGroup

«module» :EthSM

EthIf 1.0 fix0ec2

Name: Package: Version: Author:

> EthSM\_TrcvLinkStateChg(uint8, EthTrcv\_LinkStateType)

External Reference

EthIf\_MainFunctionRx()

EthIf\_MainFunctionState()

**Figure 9.10: Link State Change without Port Groups**

189 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

EthSwt\_GetLinkState(Std\_ReturnType, uint8, uint8, EthTrcv\_LinkStateType\*\*)

«module» :EthIf

AUTOSAR CP R24-11

«module» :EthTrcv

«Module» :EthSwt

EthTrcv\_GetLinkState(Std\_ReturnType, uint8, EthTrcv\_LinkStateType\*\*)

«module» :EthTrcv

«Module» :EthSwt

EthTrcv\_GetLinkState(Std\_ReturnType, uint8, EthTrcv\_LinkStateType\*\*)

<span id="page-189-0"></span>**9.8 Link State Change with Port Groups**

loop over all ports in goup

EthSwt\_GetLinkState(Std\_ReturnType, uint8, uint8, EthTrcv\_LinkStateType\*\*)

**Figure 9.11: Link State Change with Port Groups**

190 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

EthIf\_MainFunctionState()

EthIf\_MainFunctionRx()

«module» :EthSM

Name: Package: Version: Author:

alt

EthIf 1.0 fix0ec2

[EthIfMainFunctionStatePeriod NOT defined]

EthIf\_EthSwt\_LinkStateChangePortGroupControl

[EthIfMainFunctionStatePeriod defined]

EthSM\_TrcvLinkStateChg(uint8, EthTrcv\_LinkStateType)

«module» :EthIf

EthTrcv\_GetLinkState(Std\_ReturnType, uint8, EthTrcv\_LinkStateType\*\*)

«Module» :EthSwt

EthSwt\_GetLinkState(Std\_ReturnType, uint8, uint8, EthTrcv\_LinkStateType\*\*)

EthIf\_MainFunctionRx()

EthIf\_MainFunctionState()

<span id="page-190-0"></span>**9.9 Link State Change with Port Groups and Partial Network Clus-**

«module» :EthIf

**Figure 9.12: and Partial Network Cluster**

191 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

External Reference

loop over all ports in goup

EthSM\_TrcvLinkStateChg(uint8, EthTrcv\_LinkStateType)

«module» :EthSM

BswM\_EthIf\_PortGroupLinkStateChg(EthIf\_SwitchPortGroupIdxType,

EthTrcv\_LinkStateType)

**ter**

«module» BswM

AUTOSAR CP R24-11

«module» :EthTrcv

Eth Rx frame()

«Module» :Eth

<span id="page-191-0"></span>**9.10 Switch Management support**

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

**Figure 9.13: Switch Management support for transmission**

192 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

[(RxMgmtObject.Ownership ==

EthSwt\_MainFunction()

(Management Info Available)]:

Update Rx Managenment Info

RxMgmtObject.Ownership =

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_ETHSWT) &&

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_<UPPER\_LAYER>

AUTOSAR CP R24-11

EthRxFrame

-

 

«Module» :Eth

EthSwt\_EthTxAdaptBufferLength(uint16\*\*)

«Module» :EthIf

opt EthSt Tx Switch management info activation [EthSwtSwitchManagementSupport == ON]

> opt EthSwt Tx Switch management info processing [EthSwtSwitchManagementSupport == ON]

EthSwt\_EthTxProcessFrame(Std\_ReturnType, uint8, Eth\_BufIdxType, uint8\*\*\*, uint16\*\*)

EthSwt\_SetMgmtInfo(Std\_ReturnType, uint8, Eth\_BufIdxType, const EthSwt\_MgmtInfoType\*)

EthSwt\_EthTxFinishedIndication(Std\_ReturnType, uint8, Eth\_BufIdxType)

Eth\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType , boolean, uint16, const uint8\*)

EthSwt\_GetTxMgmtObject(Std\_ReturnType, uint8, Eth\_BufIdxType, EthSwt\_MgmtObjectType\*\*\*)

**Figure 9.14: Switch Management support for reception**

193 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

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

<span id="page-193-0"></span>**10 Configuration specification**

<span id="page-193-1"></span>**10.1 How to read this chapter**

Ethernet Interface.

SWS\_BSWGeneral [\[6\]](#page-15-7).

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-193-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-193-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

+container

+container

**Figure 10.1: Ethernet Interface**

194 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

EthIfConfigSet: EcucParamConfContainerDef

EthIfGeneral: EcucParamConfContainerDef

intend to leave Chapter [10.1](#page-193-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-250-0) specifies published information of the module Ethernet Interface.

<span id="page-193-2"></span>**10.2 Containers and configuration parameters**

EthIf: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

of the parameters describe Chapter [7](#page-22-0) and Chapter [8.](#page-63-0)

EthIfMaxTrcvsTotal: EcucIntegerParamDef min = 1

EthIfEnableRxInterrupt: EcucBooleanParamDef

EthIfVersionInfoApi: EcucBooleanParamDef

min = 1

EthIfPublicCddHeaderFile: EcucStringParamDef maxLength = 32 minLength = 1 lowerMultiplicity = 0 upperMultiplicity = \*

EthIfGetBaudRate: EcucBooleanParamDef

EthIfGetAndResetMeasurementDataApi: EcucBooleanParamDef defaultValue = false

EthIfGlobalTimeSupport: EcucBooleanParamDef

EcucIntegerParamDef

EthIfDevErrorDetect: max = 255

defaultValue = false EthIfVersionInfoApiMacro:

max = 255 EthIfMainFunctionPeriod:

defaultValue = false EthIfTrcvLinkStateChgMainReload:

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

EcucBooleanParamDef defaultValue = false

EthIfEnableTxInterrupt: EcucBooleanParamDef

EcucBooleanParamDef

EcucFloatParamDef min = 0 max = INF

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

EthIfGetCounterState: EcucBooleanParamDef

EthIfWakeUpSupport: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

**Figure 10.2: Ethernet Interface general configuration structure**

195 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

EthIfStartAutoNegotiation: EcucBooleanParamDef

EthIfRxIndicationIterations: EcucIntegerParamDef

EthIfGeneral: EcucParamConfContainerDef

EthIfPortStartupActiveTime: EcucFloatParamDef min = 0.001 max = 65.535 lowerMultiplicity = 0

EcucBooleanParamDef defaultValue = false

EthIfSwitchManagementSupport: EcucBooleanParamDef

EcucBooleanParamDef

EthIfEnableSignalQualityApi: EcucBooleanParamDef

EthIfEnableSecurityEventReporting: EcucBooleanParamDef defaultValue = false

EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

NO\_FIREWALL: EcucEnumerationLiteralDef

FIREWALL\_WITHOUT\_PERSTREAMFILTERING: EcucEnumerationLiteralDef FIREWALL\_WITH\_PERSTREAMFILTERING: EcucEnumerationLiteralDef

EthIfGeneral: EcucParamConfContainerDef EthIfSwitchOffPortTimeDelay: EcucFloatParamDef

EcucFloatParamDef

EthIfVerifyConfigApi: EcucBooleanParamDef defaultValue = false

> EthIfGetCtrlIdxList: EcucBooleanParamDef

EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

EthIfSignalQualityCheckPeriod: EcucFloatParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthIfSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0

EthIfFwSupport: EcucEnumerationParamDef

EthIfGetPortMacAddrVlanApi: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.3: Ethernet Interface general configuration structure (continued)**

196 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

+parameter

+parameter

+subContainer

+parameter

EthIfPhcSupport: EcucBooleanParamDef

upperMultiplicity = 1 EthIfMainFunctionStatePeriod:

upperMultiplicity = 1 EthIfSetForwardingModeApi:

+parameter

+parameter

defaultValue = false EthIfGetVlanIdSupport:

defaultValue = false EthIfEnableWEthApi:

upperMultiplicity = 1 EthIfEnableCV2xApi:

+parameter

+parameter

+parameter

+parameter

+parameter

+literal

+literal

+literal

min = 0.001 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

EthIfFrameType: EcucIntegerParamDef

EthIfRxIndicationFunction: EcucFunctionNameDef

+parameter

+subContainer

+parameter

+parameter

+parameter

EthIfFrameTxPool: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthIfTxConfirmationFunction: EcucFunctionNameDef

EthIfTrcvLinkStateChgFunction: EcucFunctionNameDef

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from EthSwt)

+destination

min = 0 max = 65535

EthIfFrameConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthIfRxIndicationConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthIfTxConfirmationConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+reference

+parameter

EthIfSwitch: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthIfTrcvLinkStateChgConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthIfController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthIfTransceiver: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthIfSwitch: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthIfSwitchPortGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.4: Ethernet Interface interface configuration structure**

EthIfSwitchIdx: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

EthIfSwitchRef: EcucReferenceDef requiresSymbolicNameValue = true

**Figure 10.5: Ethernet Interface Switch configuration structure**

197 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

EthIfPhysController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthIfConfigSet: EcucParamConfContainerDef

ETHIF\_SWITCH\_PORT\_GROUP\_LINK\_INFO: EcucEnumerationLiteralDef ETHIF\_SWITCH\_PORT\_GROUP\_CONTROL: EcucEnumerationLiteralDef

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from EthSwt)

EthIfSwitchPortGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthIfSwitchPortGroupIdx: EcucIntegerParamDef

EthIfSwitchPortGroupRefSemantics: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthIfPortRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

requiresSymbolicNameValue = true

**Figure 10.6: Ethernet Interface SwitchPortGroup configuration structure**

198 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

+literal

+destination

+literal

min = 0 max = 255 withAuto = true symbolicNameValue = true

+reference

+parameter

+parameter

EthIfPhysCtrlRxMainFunctionPeriod: EcucFloatParamDef

EthIfPhysCtrlRxIngressQueueRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

EthCtrlConfigIngressQueue: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from Eth)

EthIfPhysCtrlRxIndicationIterations: EcucIntegerParamDef

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+destination

CanXLEthIngressFifo: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from CanXLDrv)

EthIfCanXLCtrlRxIngressFifoRef: EcucReferenceDef

EthIfWEthCtrlRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+parameter

+parameter

+reference

+destination

WEthCtrlConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

(from WEth)

CanController: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 (from CanDrv)

CV2xCtrlConfig: EcucParamConfContainerDef

(from CellurarV2xDriver)

+destination

EthClkUnit: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from Eth)

+subContainer

EthIfClkUnitIdx: EcucIntegerParamDef

symbolicNameValue = true EthIfClkUnitRef: EcucReferenceDef requiresSymbolicNameValue = true

min = 0 max = 255

+destination

+destination

+parameter

+reference

**Figure 10.7: Ethernet Interface physical controller configuration structure**

199 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

+reference

EthIfPhysController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> EthIfPhysCtrlRxMainFunctionIngressQueueProcessing: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

EthIfPhysControllerIdx: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

+parameter

+subContainer

EthCtrlConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from Eth)

+destination

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+reference

+subContainer

EthIfCanXLCtrlRef: EcucReferenceDef

EthIfCV2xCtrlRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

EthIfClkUnit: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthIfEthCtrlRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

EthIfPhysController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

EthIfController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> EthIfCtrlIdx: EcucIntegerParamDef

EthIfVlanId: EcucIntegerParamDef

EthIfCtrlMtu: EcucIntegerParamDef

EthIfPhysControllerRef: EcucReferenceDef requiresSymbolicNameValue = true

EthIfEthTrcvRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

EthIfSwitchRefOrPortGroupRef: EcucChoiceReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

EthIfMacSecSupport: EcucEnumerationParamDef defaultValue = NO\_MACSEC lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+reference

+reference

EthIfPaeInstanceRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 254 requiresSymbolicNameValue = true

**Figure 10.8: Ethernet Interface controller configuration structure**

200 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

min = 0 max = 255 withAuto = true symbolicNameValue = true

min = 0 max = 4095 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+reference

+parameter

+reference

+parameter

min = 64 max = 9000

EthIfMaxTxBufsTotal: EcucIntegerParamDef min = 1 max = 4294967295

> MkaPaeInstance: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

+destination

+literal

+literal

+literal

+destination

+destination

+destination

EthIfSwitch: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthIfSwitchPortGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

NO\_MACSEC: EcucEnumerationLiteralDef

HW\_MACSEC: EcucEnumerationLiteralDef

SW\_MACSEC: EcucEnumerationLiteralDef

EthIfTransceiver: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthTrcvConfig: EcucParamConfContainerDef

(from EthTrcv)

CanTrcvChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 (from CanTrcv)

+destination

+destination

+destination

+destination

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

(from IdsM)

lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+destination

WEthTrcvConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from WEthTrcv)

EthIfTransceiver: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthIfGeneral: EcucParamConfContainerDef

EthIfSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

EthIfTransceiverIdx: EcucIntegerParamDef

EthIfEthTrcvRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

EthIfWEthTrcvRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

EthIfQualifiedUnexpectedLinkDownTime: EcucFloatParamDef

EthIfCanXLTrcvRef: EcucReferenceDef

**Figure 10.9: Ethernet Interface transceiver configuration structure**

SEV\_ETH\_DROP\_UNKNOWN\_ETHERTYPE: EcucReferenceDef

SEV\_ETH\_DROP\_VLAN\_DOUBLE\_TAG: EcucReferenceDef

SEV\_ETH\_DROP\_INV\_VLAN: EcucReferenceDef

SEV\_ETH\_DROP\_MAC\_COLLISION: EcucReferenceDef

**Figure 10.10: Ethernet security event ref**

201 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

EthIfEnableSecurityEventReporting: EcucBooleanParamDef defaultValue = false

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+reference

+parameter

+reference

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference +destination

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

min = 0 max = 255 withAuto = true symbolicNameValue = true

+reference

+parameter

+reference

+parameter

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-201-0"></span>**10.2.1 EthIf**

**Included Containers**

<span id="page-201-1"></span>**10.2.2 EthIfGeneral**

**Configuration Parameters**

**Included Parameters**

**Container Name** EthIfGeneral **Parent Container** [EthIf](#page-201-2)

c

**Module Name** EthIf

**Post-Build Variant Support** true

**[ECUC\_EthIf\_00049] Definition of EcucModuleDef EthIf** d

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration of the EthIf (Ethernet Interface) module.

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[EthIfConfigSet](#page-216-1) 1 Collecting container for all parameters with post-build

[EthIfGeneral](#page-201-3) 1 This container contains the general configuration parameters of

<span id="page-201-4"></span>**[ECUC\_EthIf\_00001] Definition of EcucParamConfContainerDef EthIfGeneral** d

**Description** This container contains the general configuration parameters of the Ethernet Interface.

5

202 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Parameter Name Multiplicity ECUC ID**

[EthIfDevErrorDetect](#page-202-0) 1 [\[ECUC\\_EthIf\\_00004\]](#page-202-1) [EthIfEnableCV2xApi](#page-203-1) 0..1 [\[ECUC\\_EthIf\\_00091\]](#page-203-2) [EthIfEnableRxInterrupt](#page-203-0) 1 [\[ECUC\\_EthIf\\_00005\]](#page-203-3) [EthIfEnableSecurityEventReporting](#page-204-1) 1 [\[ECUC\\_EthIf\\_00079\]](#page-204-2) [EthIfEnableSignalQualityApi](#page-204-3) 1 [\[ECUC\\_EthIf\\_00076\]](#page-204-4) [EthIfEnableTxInterrupt](#page-204-0) 1 [\[ECUC\\_EthIf\\_00006\]](#page-204-5) [EthIfEnableWEthApi](#page-205-2) 0..1 [\[ECUC\\_EthIf\\_00075\]](#page-205-3) [EthIfFwSupport](#page-205-0) 1 [\[ECUC\\_EthIf\\_00094\]](#page-205-4) [EthIfGetAndResetMeasurementDataApi](#page-206-1) 1 [\[ECUC\\_EthIf\\_00072\]](#page-206-2) [EthIfGetBaudRate](#page-206-3) 1 [\[ECUC\\_EthIf\\_00034\]](#page-206-4) [EthIfGetCounterState](#page-207-1) 1 [\[ECUC\\_EthIf\\_00035\]](#page-207-2) [EthIfGetCtrlIdxList](#page-207-3) 1 [\[ECUC\\_EthIf\\_00070\]](#page-207-4) [EthIfGetPortMacAddrVlanApi](#page-207-0) 0..1 [\[ECUC\\_EthIf\\_00108\]](#page-207-5) [EthIfGetVlanIdSupport](#page-208-1) 1 [\[ECUC\\_EthIf\\_00071\]](#page-208-2)

<span id="page-201-2"></span>configuration classes.

<span id="page-201-3"></span>the Ethernet Interface.

4

[EthIfSecurityEventRefs](#page-247-1) 0..1 Container for the references to IdsMEvent elements representing

<span id="page-202-1"></span>**[ECUC\_EthIf\_00004] Definition of EcucBooleanParamDef EthIfDevErrorDetect** d

<span id="page-202-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

5

203 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

the security events that the EthIf module shall report to the IdsM in case the coresponding security related event occurs (and if EthIfEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended

by vendor-specific security events.

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** EthIfDevErrorDetect **Parent Container** [EthIfGeneral](#page-201-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

[EthIfGlobalTimeSupport](#page-208-0) 1 [\[ECUC\\_EthIf\\_00039\]](#page-208-3) [EthIfMainFunctionPeriod](#page-209-0) 1 [\[ECUC\\_EthIf\\_00023\]](#page-209-1) [EthIfMainFunctionStatePeriod](#page-209-2) 0..1 [\[ECUC\\_EthIf\\_00056\]](#page-209-3) [EthIfMaxTrcvsTotal](#page-210-1) 1 [\[ECUC\\_EthIf\\_00003\]](#page-210-2) [EthIfPhcSupport](#page-210-0) 1 [\[ECUC\\_EthIf\\_00102\]](#page-210-3) [EthIfPortStartupActiveTime](#page-210-4) 0..1 [\[ECUC\\_EthIf\\_00055\]](#page-210-5) [EthIfPublicCddHeaderFile](#page-211-0) 0..\* [\[ECUC\\_EthIf\\_00024\]](#page-211-1) [EthIfRxIndicationIterations](#page-211-2) 0..1 [\[ECUC\\_EthIf\\_00030\]](#page-211-3) [EthIfSetForwardingModeApi](#page-212-0) 1 [\[ECUC\\_EthIf\\_00062\]](#page-212-1) [EthIfSignalQualityCheckPeriod](#page-212-2) 0..1 [\[ECUC\\_EthIf\\_00077\]](#page-212-3) [EthIfStartAutoNegotiation](#page-213-1) 1 [\[ECUC\\_EthIf\\_00033\]](#page-213-2) [EthIfSwitchManagementSupport](#page-213-0) 1 [\[ECUC\\_EthIf\\_00064\]](#page-213-3) [EthIfSwitchOffPortTimeDelay](#page-214-1) 0..1 [\[ECUC\\_EthIf\\_00054\]](#page-214-2) [EthIfTrcvLinkStateChgMainReload](#page-214-0) 1 [\[ECUC\\_EthIf\\_00009\]](#page-214-3) [EthIfVerifyConfigApi](#page-215-0) 1 [\[ECUC\\_EthIf\\_00063\]](#page-215-1) [EthIfVersionInfoApi](#page-215-2) 1 [\[ECUC\\_EthIf\\_00007\]](#page-215-3) [EthIfVersionInfoApiMacro](#page-215-4) 1 [\[ECUC\\_EthIf\\_00008\]](#page-215-5) [EthIfWakeUpSupport](#page-216-2) 1 [\[ECUC\\_EthIf\\_00040\]](#page-216-3)

**Included Parameters**

**Included Containers**

c

4

<span id="page-203-2"></span>**[ECUC\_EthIf\_00091] Definition of EcucBooleanParamDef EthIfEnableCV2xApi**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-203-3"></span>**[ECUC\_EthIf\_00005] Definition of EcucBooleanParamDef EthIfEnableRxInterrupt**

<span id="page-203-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

204 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Scope / Dependency** scope: local

**Parameter Name** EthIfEnableCV2xApi **Parent Container** [EthIfGeneral](#page-201-3)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthIfEnableRxInterrupt

**Type** EcucBooleanParamDef

**Description** Enables / Disables receive interrupt.

**Parent Container** [EthIfGeneral](#page-201-3)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Enables / Disables API's for CV2x

<span id="page-203-1"></span>**Tags:** atp.Status=draft

c

d

c

d

c

*Status:* DRAFT

<span id="page-204-2"></span>**[ECUC\_EthIf\_00079] Definition of EcucBooleanParamDef EthIfEnableSecurity**

**Description** Switches the reporting of security events to the IdsM: - true: reporting is enabled. -

**Link time** –

**Post-build time** –

<span id="page-204-4"></span>**[ECUC\_EthIf\_00076] Definition of EcucBooleanParamDef EthIfEnableSignal**

<span id="page-204-3"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-204-5"></span>**[ECUC\_EthIf\_00006] Definition of EcucBooleanParamDef EthIfEnableTxInterrupt**

<span id="page-204-0"></span>5

205 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Pre-compile time** X All Variants

<span id="page-204-1"></span>false: reporting is disabled. **Tags:** atp.Status=draft

**EventReporting** *Status:* DRAFT

**Parameter Name** EthIfEnableSecurityEventReporting

**Parent Container** [EthIfGeneral](#page-201-3)

**Type** EcucBooleanParamDef

**Parameter Name** EthIfEnableSignalQualityApi

**Type** EcucBooleanParamDef

**Parameter Name** EthIfEnableTxInterrupt

**Type** EcucBooleanParamDef

**Description** Enables / Disables the transmit interrupt.

**Parent Container** [EthIfGeneral](#page-201-3)

**Multiplicity** 1

**Description** Enable/disable the APIs read and clear the signal quality.

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [EthIfGeneral](#page-201-3)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

d

c

c

d

**QualityApi** d

Firewall is used. Network packet is forwarded to

Firewall module for inspection. **Tags:** atp.Status=draft

4

<span id="page-205-3"></span>**[ECUC\_EthIf\_00075] Definition of EcucBooleanParamDef EthIfEnableWEthApi** d

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-205-4"></span>**[ECUC\_EthIf\_00094] Definition of EcucEnumerationParamDef EthIfFwSupport**

<span id="page-205-1"></span>5

206 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Link time** –

<span id="page-205-2"></span>**Post-build time** –

**Pre-compile time** X All Variants

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthIfEnableWEthApi **Parent Container** [EthIfGeneral](#page-201-3)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthIfFwSupport **Parent Container** [EthIfGeneral](#page-201-3)

**Multiplicity** 1

**Description** Enables / Disables the Firewall usage.

**Type** EcucEnumerationParamDef **Range** FIREWALL\_WITHOUT\_

<span id="page-205-0"></span>**Tags:** atp.Status=draft

PERSTREAMFILTERING

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Description** Enables / Disables API's for WEth / WEthTrcv

**Value Configuration Class**

c

c

d

Firewall used with per stream filtering in switch core. Network packet will be forwarded to EthSwt Drv to extract the StreamHandleIdx and afterwards it is forwarded to the Firewall module.

**Tags:** atp.Status=draft

<span id="page-206-1"></span>**Tags:** atp.Status=draft

<span id="page-206-0"></span>4

NO\_FIREWALL No Firewall is used.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-206-2"></span>**[ECUC\_EthIf\_00072] Definition of EcucBooleanParamDef EthIfGetAndResetMea-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

<span id="page-206-3"></span>**Post-build time** –

<span id="page-206-4"></span>**[ECUC\_EthIf\_00034] Definition of EcucBooleanParamDef EthIfGetBaudRate** d

**Link time** –

**Post-build time** –

207 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

FIREWALL\_WITH\_ PERSTREAMFILTERING

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [EthIfGeneral](#page-201-3)

**Scope / Dependency** scope: local

**Parameter Name** EthIfGetBaudRate **Parent Container** [EthIfGeneral](#page-201-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Description** Enables / Disables GetBaudRate API.

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Parameter Name** EthIfGetAndResetMeasurementDataApi

**Description** Enables / Disables the Get and Reset Measurement Data API

**Value Configuration Class**

**surementDataApi** d

**Value Configuration Class**

c

c

c

<span id="page-207-2"></span>**[ECUC\_EthIf\_00035] Definition of EcucBooleanParamDef EthIfGetCounterState**

<span id="page-207-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-207-5"></span>**[ECUC\_EthIf\_00108] Definition of EcucBooleanParamDef EthIfGetPortMacAddr**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-207-0"></span>5

208 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Link time** –

<span id="page-207-3"></span>**Post-build time** –

<span id="page-207-4"></span>**[ECUC\_EthIf\_00070] Definition of EcucBooleanParamDef EthIfGetCtrlIdxList** d

d

c

c

**VlanApi** d

**Parameter Name** EthIfGetCounterState

**Type** EcucBooleanParamDef

**Description** Enables / Disables GetCounterState API.

**Parent Container** [EthIfGeneral](#page-201-3)

**Scope / Dependency** scope: local

**Parameter Name** EthIfGetCtrlIdxList **Parent Container** [EthIfGeneral](#page-201-3)

**Type** EcucBooleanParamDef

**Parameter Name** EthIfGetPortMacAddrVlanApi

**Type** EcucBooleanParamDef

**Description** Enables / Disables the GetPortMacAddrVlan API.

**Description** Enables / Disables GetCtrlIdxList API.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthIfGeneral](#page-201-3)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

4

<span id="page-208-2"></span>**[ECUC\_EthIf\_00071] Definition of EcucBooleanParamDef EthIfGetVlanIdSupport**

<span id="page-208-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Enables/Disables the Global Time APIs used amongst others by Global Time Synchronization over Ethernet.

**Link time** –

**Post-build time** –

209 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-208-3"></span>**[ECUC\_EthIf\_00039] Definition of EcucBooleanParamDef EthIfGlobalTimeSup-**

<span id="page-208-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Value Configuration Class**

c

d

c

c

**port** d

**Scope / Dependency** scope: local

**Parameter Name** EthIfGetVlanIdSupport

**Type** EcucBooleanParamDef

**Parameter Name** EthIfGlobalTimeSupport

**Type** EcucBooleanParamDef

**Parent Container** [EthIfGeneral](#page-201-3)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Description** Enables / Disables GetVlanId API.

**Parent Container** [EthIfGeneral](#page-201-3)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Pre-compile time** X All Variants

<span id="page-209-1"></span>**[ECUC\_EthIf\_00023] Definition of EcucFloatParamDef EthIfMainFunctionPeriod**

**Description** Specifies the period of main function EthIf\_MainFunctionRx and EthIf\_MainFunctionTx

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-209-3"></span>**[ECUC\_EthIf\_00056] Definition of EcucFloatParamDef EthIfMainFunctionState**

**Description** Specifies the period of main function EthIf\_MainFunctionState in seconds. Ethernet

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

210 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-209-2"></span>Interface does not require this information but the BSW scheduler.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: If parameter is defined, then EthIf\_MainFunctionState shall be generated.

<span id="page-209-0"></span>in seconds. Ethernet Interface does not require this information but the BSW scheduler.

**Parameter Name** EthIfMainFunctionPeriod

**Type** EcucFloatParamDef

**Parent Container** [EthIfGeneral](#page-201-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthIfGeneral](#page-201-3)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthIfMainFunctionStatePeriod

d

c

c

**Period** d

<span id="page-210-2"></span>**[ECUC\_EthIf\_00003] Definition of EcucIntegerParamDef EthIfMaxTrcvsTotal** d

<span id="page-210-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-210-5"></span>**[ECUC\_EthIf\_00055] Definition of EcucFloatParamDef EthIfPortStartupActive**

**Description** Denote the time delay after the mode "ETH\_MODE\_ACTIVE" of all EthIfSwitchPorts are requested via EthIf\_StartAllPorts.

<span id="page-210-4"></span>5

211 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

This is only used for ports in EthIfSwtPortGroups which are not referenced by any EthIf

**Link time** –

**Post-build time** –

<span id="page-210-3"></span>**[ECUC\_EthIf\_00102] Definition of EcucBooleanParamDef EthIfPhcSupport**

**Parameter Name** EthIfMaxTrcvsTotal **Parent Container** [EthIfGeneral](#page-201-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

*Status:* DRAFT

c

d

c

**Time** d

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthIfPhcSupport **Parent Container** [EthIfGeneral](#page-201-3)

**Type** EcucBooleanParamDef

**Parameter Name** EthIfPortStartupActiveTime

Controller.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthIfGeneral](#page-201-3)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Value Configuration Class**

**Description** Enables/Disables the PTP HW Clock (PHC).

<span id="page-210-0"></span>**Tags:** atp.Status=draft

**Description** Limits the total number of transceivers.

VARIANT-POST-BUILD

4

**Post-build time** –

<span id="page-211-1"></span>**[ECUC\_EthIf\_00024] Definition of EcucStringParamDef EthIfPublicCddHeader**

**Description** Defines header files for callback functions which shall be included in case of CDDs.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-211-3"></span>**[ECUC\_EthIf\_00030] Definition of EcucIntegerParamDef EthIfRxIndicationItera-**

**Description** Maximum number of Ethernet frames per Ethernet controller polled from the Ethernet

<span id="page-211-2"></span>5

212 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

driver within EthIf\_MainFunctionRx.

<span id="page-211-0"></span>Range of characters is 1.. 32.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Range** [0.001 .. 65.535]

**Scope / Dependency** scope: local

**Parent Container** [EthIfGeneral](#page-201-3)

**Scope / Dependency** scope: ECU

**Parent Container** [EthIfGeneral](#page-201-3)

**Parameter Name** EthIfRxIndicationIterations

**Multiplicity** 0..\*

**Default value** – **Length** 1-32 **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** EthIfPublicCddHeaderFile

**Type** EcucStringParamDef

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**tions** d

**File** d

4

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-212-1"></span>**[ECUC\_EthIf\_00062] Definition of EcucBooleanParamDef EthIfSetForwarding**

<span id="page-212-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-212-3"></span>**[ECUC\_EthIf\_00077] Definition of EcucFloatParamDef EthIfSignalQualityCheck**

**Description** Specifies the period in units of seconds in which the signal quality it polled in the

**Link time** –

**Post-build time** –

5

213 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Pre-compile time** X All Variants

FunctionStatePeriod.

<span id="page-212-2"></span>context of EthIf\_MainfunctionState. The value shall be an integral multiple of EthIfMain

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

**Period** d

**ModeApi** d

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [EthIfGeneral](#page-201-3)

**Scope / Dependency** scope: local

**Parent Container** [EthIfGeneral](#page-201-3)

**Type** EcucFloatParamDef **Range** [-INF .. INF]

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Parameter Name** EthIfSetForwardingModeApi

**Type** EcucBooleanParamDef

**Parameter Name** EthIfSignalQualityCheckPeriod

**Description** Enables /disables EthIf\_SetForwardingMode API.

**Type** EcucIntegerParamDef

4

<span id="page-213-2"></span>**[ECUC\_EthIf\_00033] Definition of EcucBooleanParamDef EthIfStartAutoNegotia-**

<span id="page-213-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-213-3"></span>**[ECUC\_EthIf\_00064] Definition of EcucBooleanParamDef EthIfSwitchManage-**

**Description** Enables/Disables the Switch management APIs to support a Switch-port specific

**Link time** –

**Post-build time** –

214 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Pre-compile time** X All Variants

<span id="page-213-0"></span>communication attribute access.

dependency: If this parameter is defined, the EthIf\_MainFunctionState shall be generated and parameter EthIfEnableSignalQualityApi shall be set to TRUE.

**Scope / Dependency** scope: local

**Parameter Name** EthIfStartAutoNegotiation

**Type** EcucBooleanParamDef

**Parameter Name** EthIfSwitchManagementSupport

**Description** Enables / Disables StartAutoNegotiation API.

**Parent Container** [EthIfGeneral](#page-201-3)

**Scope / Dependency** scope: local

**Parent Container** [EthIfGeneral](#page-201-3)

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**mentSupport** d

c

c

c

**tion** d

VARIANT-POST-BUILD

<span id="page-214-2"></span>**[ECUC\_EthIf\_00054] Definition of EcucFloatParamDef EthIfSwitchOffPortTime**

**Description** Denote the time delay after the mode "ETH\_MODE\_DOWN" of a EthIfSwitchPortGroup

This is only used for EthIfSwtPortGroups which are not referenced by any EthIf

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: EthIfSwitchOffPortTimeDelay > (UdpNmTimeoutTime + UdpNmWaitBus

**Post-build time** –

<span id="page-214-3"></span>**[ECUC\_EthIf\_00009] Definition of EcucIntegerParamDef EthIfTrcvLinkStateChg**

**Description** Specifies the frequency of transceiver link state change checks in each period of main

**Pre-compile time** X All Variants

<span id="page-214-0"></span>function EthIf\_MainFunctionTx.

**Link time** –

**Post-build time** –

215 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

The time delay shall be greater than the UdpNm timings, because UdpNm shall finish its shutdown handling. (Repeat Message State, Prepare Bus-Sleep state, Bus-Sleep

**Delay** d

**Parameter Name** EthIfSwitchOffPortTimeDelay

<span id="page-214-1"></span>will be executed.

Controller.

SleepTime)

**Parameter Name** EthIfTrcvLinkStateChgMainReload

state).

**Parent Container** [EthIfGeneral](#page-201-3)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [EthIfGeneral](#page-201-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**MainReload** d

**Type** EcucFloatParamDef **Range** [0.001 .. 65.535]

<span id="page-215-1"></span>**[ECUC\_EthIf\_00063] Definition of EcucBooleanParamDef EthIfVerifyConfigApi** d

<span id="page-215-0"></span>**Pre-compile time** X All Variants

**Link time** –

<span id="page-215-2"></span>**Post-build time** –

<span id="page-215-3"></span>**[ECUC\_EthIf\_00007] Definition of EcucBooleanParamDef EthIfVersionInfoApi** d

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Enables / Disables version info API macro implementation.

<span id="page-215-5"></span>**[ECUC\_EthIf\_00008] Definition of EcucBooleanParamDef EthIfVersionInfoApi**

<span id="page-215-4"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

216 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Parameter Name** EthIfVerifyConfigApi **Parent Container** [EthIfGeneral](#page-201-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

c

**Macro** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthIfVersionInfoApi **Parent Container** [EthIfGeneral](#page-201-3)

**Type** EcucBooleanParamDef

**Parameter Name** EthIfVersionInfoApiMacro

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthIfGeneral](#page-201-3)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Description** Enables / Disables version info API

**Description** Enables /disables EthIf\_VerifyConfig API.

<span id="page-216-3"></span>**[ECUC\_EthIf\_00040] Definition of EcucBooleanParamDef EthIfWakeUpSupport** d

This configuration parameter also enables particular other the API at

**Pre-compile time** X All Variants

<span id="page-216-2"></span>TRUE: wake-up handling is supported FALSE: wake-up handling is not supported

**Link time** –

**Post-build time** –

<span id="page-216-4"></span>**[ECUC\_EthIf\_00010] Definition of EcucParamConfContainerDef EthIfConfigSet** d

**Description** Collecting container for all parameters with post-build configuration classes.

[EthIfController](#page-217-1) 1..\* This container contains the configuration of EthIfController.

[EthIfSwitch](#page-239-1) 0..\* This container contains the configuration of EthIfSwitches. 5

217 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

[EthIfPhysController](#page-231-0) 1..\* This container contains the configuration of EthIfPhysController.

<span id="page-216-1"></span>**Tags:** atp.Status=draft

The usage of EthIfEthCtrlRef, EthIfCanXLCtrlRef, and EthIfWEth

CtrlRef and EthIfCV2xCtrlRef is exclusive OR.

**Container Name Multiplicity Scope / Dependency**

[EthIfFrameConfig](#page-222-2) 1..\* Configuration of an Ethernet frame.

[EthIfRxIndicationConfig](#page-238-2) 1..\* Configuration of receive callback functions.

Pre-Compile-Time, e.g. EthIf\_CheckWakeup.

**Parameter Name** EthIfWakeUpSupport

**Type** EcucBooleanParamDef

**Description** Configures if wake-up handling is supported or not:

**Parent Container** [EthIfGeneral](#page-201-3)

**Multiplicity** 1

**Value Configuration Class**

<span id="page-216-0"></span>**10.2.3 EthIfConfigSet**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** EthIfConfigSet

**Parent Container** [EthIf](#page-201-2)

If EthIfSwitchPortGroups are controlled by PNC one EthIfSwitch

The host port shall be part of all EthIfSwitchPortGroups. The up link port of a master switch and the up link port of the slave switch shall be part of all EthIfSwitchPortGroups that contain EthSwtPorts belonging to the slave switch.

The usage of EthIfEthTrcvRef, EthIfCanXLTrcvRef, and EthIf

PortGroup per PNC shall exist.

<span id="page-217-1"></span>WEthTrcvRef is exclusive OR.

4

[EthIfSwitchPortGroup](#page-241-0) 0..\* This container contains the configuration of EthIfSwitchPort Groups.

[EthIfTransceiver](#page-243-0) 0..\* This container contains the configuration of EthIfTransceiver.

<span id="page-217-2"></span>**[ECUC\_EthIf\_00025] Definition of EcucParamConfContainerDef EthIfController** d

218 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

[EthIfTrcvLinkStateChgConfig](#page-245-1) 1..\* Specifies link state change callback function

**Description** This container contains the configuration of EthIfController.

**Parameter Name Multiplicity ECUC ID**

[EthIfCtrlIdx](#page-218-0) 1 [\[ECUC\\_EthIf\\_00026\]](#page-218-1) [EthIfCtrlMtu](#page-218-2) 1 [\[ECUC\\_EthIf\\_00032\]](#page-218-3) [EthIfMacSecSupport](#page-219-0) 0..1 [\[ECUC\\_EthIf\\_00089\]](#page-219-1) [EthIfMaxTxBufsTotal](#page-219-2) 1 [\[ECUC\\_EthIf\\_00002\]](#page-219-3) [EthIfVlanId](#page-220-0) 0..1 [\[ECUC\\_EthIf\\_00029\]](#page-220-1) [EthIfEthTrcvRef](#page-220-2) 0..1 [\[ECUC\\_EthIf\\_00028\]](#page-220-3) [EthIfPaeInstanceRef](#page-221-0) 0..254 [\[ECUC\\_EthIf\\_00090\]](#page-221-1) [EthIfPhysControllerRef](#page-221-2) 1 [\[ECUC\\_EthIf\\_00027\]](#page-221-3) [EthIfSwitchRefOrPortGroupRef](#page-222-3) 0..1 [\[ECUC\\_EthIf\\_00048\]](#page-222-1)

[EthIfTxConfirmationConfig](#page-246-2) 0..\* Configuration of transmit indication callback functions.

**Container Name Multiplicity Scope / Dependency**

**Included Containers**

<span id="page-217-0"></span>**10.2.4 EthIfController**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** EthIfController **Parent Container** [EthIfConfigSet](#page-216-1)

c

<span id="page-218-1"></span>**[ECUC\_EthIf\_00026] Definition of EcucIntegerParamDef EthIfCtrlIdx** d

**Description** This parameter provides a zero-based consecutive index of the Ethernet

index to identify a Ethernet CC.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-218-3"></span>**[ECUC\_EthIf\_00032] Definition of EcucIntegerParamDef EthIfCtrlMtu** d

**Description** Specifies the maximum transmission unit (MTU) of the EthIfCtrl in [bytes].

frame will increase by 4 bytes.

then 1500).

withAuto = true

**Pre-compile time** X All Variants

<span id="page-218-0"></span>Communication Controllers. Upper layer BSW modules and the EthIf itself use this

<span id="page-218-2"></span>Note: In case a VLAN tag is used for the EthIfCtrl, the frame length of the Ethernet

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

219 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

dependency: 1) EthIfVlanId. 2) [Draft] If EthIfController.EthIfMacSecSupport is set to HW\_MACSEC or SW\_MACSEC then the Mtu will need a proper adaption of the MTU size (MTU size has to be decreased by 24 bytes to avoid packets with a greater size

**Parameter Name** EthIfCtrlIdx **Parent Container** [EthIfController](#page-217-1)

**Multiplicity** 1

**Value Configuration Class**

c

c

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** EthIfCtrlMtu **Parent Container** [EthIfController](#page-217-1)

**Range** 64 .. 9000

**Scope / Dependency** scope: ECU

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-219-2"></span>**Post-build time** X VARIANT-POST-BUILD

<span id="page-219-3"></span>**[ECUC\_EthIf\_00002] Definition of EcucIntegerParamDef EthIfMaxTxBufsTotal** d

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

220 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-219-1"></span>**[ECUC\_EthIf\_00089] Definition of EcucEnumerationParamDef EthIfMacSecSup-**

**port**

**Range**

c

c

d

*Status:* DRAFT

**Parameter Name** EthIfMacSecSupport **Parent Container** [EthIfController](#page-217-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Default value** [NO\\_MACSEC](#page-219-4)

**Scope / Dependency** scope: local

**Parameter Name** EthIfMaxTxBufsTotal **Parent Container** [EthIfController](#page-217-1)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Description** Limits the total number of transmit buffers.

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** MACsec support of the ethernet interface controller.

<span id="page-219-0"></span>**Tags:** atp.Status=draft

HW\_MACSEC –

<span id="page-219-4"></span>NO\_MACSEC –

SW\_MACSEC –

<span id="page-220-1"></span>**[ECUC\_EthIf\_00029] Definition of EcucIntegerParamDef EthIfVlanId** d

**Description** A virtual-LAN is identified by this attribute according to IEEE 802.1Q.

<span id="page-220-3"></span>**[ECUC\_EthIf\_00028] Definition of EcucReferenceDef EthIfEthTrcvRef** d

**Description** Reference to an Ethernet transceiver, which is handled by the Ethernet Interface.

<span id="page-220-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-220-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

221 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Parameter Name** EthIfVlanId **Parent Container** [EthIfController](#page-217-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Range** 0 .. 4095 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** EthIfEthTrcvRef **Parent Container** [EthIfController](#page-217-1)

**Type** Symbolic name reference to [EthIfTransceiver](#page-243-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-221-1"></span>**[ECUC\_EthIf\_00090] Definition of EcucReferenceDef EthIfPaeInstanceRef**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-221-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: If EthIfEthTrcvRef is configured for an EthIfController then all EthIf Controller which refer to the same physical controller via EthIfPhysControllerRef (ECUC\_EthIf\_00027) shall reference the same EthIfTrcv via EthIfEthTrcvRef.

<span id="page-221-3"></span>**[ECUC\_EthIf\_00027] Definition of EcucReferenceDef EthIfPhysControllerRef** d

**Description** Reference to a physical Ethernet controller, which is handled by the Ethernet Interface.

222 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-221-0"></span>**Tags:** atp.Status=draft

**Type** Symbolic name reference to MkaPaeInstance

*Status:* DRAFT

**Parameter Name** EthIfPaeInstanceRef **Parent Container** [EthIfController](#page-217-1)

**Multiplicity** 0..254

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthIfPhysControllerRef

**Type** Symbolic name reference to [EthIfPhysController](#page-231-0)

**Parent Container** [EthIfController](#page-217-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Reference to MkaPaeInstance

d

c

c

<span id="page-222-1"></span>**[ECUC\_EthIf\_00048] Definition of EcucChoiceReferenceDef EthIfSwitchRefOr**

**Description** The choice reference allows to configure that the EthIfController either references an EthIfSwitch or an EthIfSwitchPortGroup.

ETHIF\_SWITCH\_PORT\_GROUP\_CONTROL.

e.g. EthSwt\_GetSwitchPortWakeupReason).

<span id="page-222-4"></span>**[ECUC\_EthIf\_00109] Definition of EcucParamConfContainerDef EthIfFrameCon-**

<span id="page-222-2"></span>5

223 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Type** Choice reference to [ [EthIfSwitch,](#page-239-1) [EthIfSwitchPortGroup](#page-241-0) ]

<span id="page-222-3"></span>In case EhIfSwitchPortGroups are controlled by the BswM (e,g, according particular PNC requests), then EthIfSwitchPortGroupRefSemantics shall have the value ETHIF\_ SWITCH\_PORT\_GROUP\_LINK\_INFO. In case EhIfSwitchPortGroups are controlled by the EhtIfController, then EthIfSwitchPortGroupRefSemantics shall have the value

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: \* The configuration of EthIfSwitchRefOrPortGroupRef shall only be valid, if this EthIfController has no EthIfEthTrcvRef configured. \* If EthIfSwitchPortGroups are configured, then all EthIfController which refer to the same EthIfPhysController shall reference an EthIfSwitchPortGroup. \* If EthIfSwitchPortGroups are configured, then also EthIfSwitches shall be configured according to the corresponding EthSwtConfig. Those EthIfSwitches shall not be referenced by any EthIfController. (Please note: the EthIfSwitches are used to provide the according EthIfSwitchIdx in the context of EthIf module, which abstracts the underlying switch hardware and is needed in several APIs,

**PortGroupRef** d

**Parameter Name** EthIfSwitchRefOrPortGroupRef

**Parent Container** [EthIfController](#page-217-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-222-0"></span>**10.2.5 EthIfFrameConfig**

**Container Name** EthIfFrameConfig **Parent Container** [EthIfConfigSet](#page-216-1)

**Post-Build Variant Multiplicity** false

**Description** Configuration of an Ethernet frame.

**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**fig**

d

*Status:* DRAFT

Several container instances can be defined for different EthIf

Several container instances can be defined for different EthIf

Controllers or with different EthIfFrameTxPriority.

4

**Link time** –

**Post-build time** –

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[EthIfFrameType](#page-223-0) 1 [\[ECUC\\_EthIf\\_00122\]](#page-223-1)

[EthIfFrameRxPool](#page-224-1) 0..\* Pool of Rx PDUs for the upper layer modules.

[EthIfFrameTxPool](#page-227-1) 0..\* Pool of Tx PDUs for the upper layer modules.

<span id="page-223-1"></span>**[ECUC\_EthIf\_00122] Definition of EcucIntegerParamDef EthIfFrameType**

<span id="page-223-0"></span>**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

*Status:* DRAFT

**Parameter Name** EthIfFrameType **Parent Container** [EthIfFrameConfig](#page-222-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Description** Selects the Ethernet frame type.

c

d

c

**Pre-compile time** X All Variants

Controllers.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

224 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-224-4"></span>**[ECUC\_EthIf\_00116] Definition of EcucParamConfContainerDef EthIfFrameRx**

<span id="page-224-1"></span>Several container instances can be defined for different EthIfControllers.

the corresponding Ethernet frame. Supported MetaDataItemTypes: • TIMETUPLE\_TYPE\_PTR • ETHERNET\_MAC\_64 • BROADCAST\_8 **Tags:** atp.Status=draft

With this setup it is possible to define VLAN specific PDUs for dedicated EtherTypes.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[EthIfFrameRxPdu](#page-225-1) 0..\* PDU in the EthIfFrameRxPool to be used for the transport of a

<span id="page-224-3"></span>**[ECUC\_EthIf\_00120] Definition of EcucReferenceDef EthIfFrameRxControllerRef**

**Description** Optional reference to an EthIfController. If this reference is defined then only messages to/from that EthIfController are assigned to the Pdu.

<span id="page-224-2"></span>5

225 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Tags:** atp.Status=draft

<span id="page-224-0"></span>**10.2.5.1 EthIfFrameRxPool**

**Container Name** EthIfFrameRxPool **Parent Container** [EthIfFrameConfig](#page-222-2)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

*Status:* DRAFT

c

d

**Description** Pool of Rx PDUs for the upper layer modules.

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** EthIfFrameRxControllerRef

**Parent Container** [EthIfFrameRxPool](#page-224-1)

[EthIfFrameRxControllerRef](#page-224-2) 0..1 [\[ECUC\\_EthIf\\_00120\]](#page-224-3)

**Pool**

d

*Status:* DRAFT

4

**Link time** –

**Post-build time** –

<span id="page-225-2"></span>**[ECUC\_EthIf\_00117] Definition of EcucParamConfContainerDef EthIfFrameRx**

**Description** PDU in the EthIfFrameRxPool to be used for the transport of a the corresponding

**Link time** –

**Post-build time** –

226 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Pre-compile time** X All Variants

Supported MetaDataItemTypes: • TIMETUPLE\_TYPE\_PTR • ETHERNET\_MAC\_64 • BROADCAST\_8 **Tags:** atp.Status=draft

<span id="page-225-1"></span>Ethernet frame.

**Parameter Name Multiplicity ECUC ID**

[EthIfFrameRxPduId](#page-226-0) 1 [\[ECUC\\_EthIf\\_00119\]](#page-226-1) [EthIfFrameRxPduRef](#page-226-2) 1 [\[ECUC\\_EthIf\\_00118\]](#page-226-3)

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-225-0"></span>**10.2.5.2 EthIfFrameRxPdu**

**Container Name** EthIfFrameRxPdu **Parent Container** [EthIfFrameRxPool](#page-224-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Pdu**

d

*Status:* DRAFT

**Type** Reference to [EthIfController](#page-217-1)

<span id="page-226-1"></span>**[ECUC\_EthIf\_00119] Definition of EcucIntegerParamDef EthIfFrameRxPduId**

**Description** PDU ID used by the upper layer module to indicated completed asynchronous reception of the corresponding Ethernet frame.

<span id="page-226-3"></span>**[ECUC\_EthIf\_00118] Definition of EcucReferenceDef EthIfFrameRxPduRef**

**Description** Reference to the global PDU representing the Ethernet frame to the upper layer

227 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-226-0"></span>**Tags:** atp.Status=draft

withAuto = true

<span id="page-226-2"></span>module.

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Status:* DRAFT

**Parameter Name** EthIfFrameRxPduId **Parent Container** [EthIfFrameRxPdu](#page-225-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** EthIfFrameRxPduRef **Parent Container** [EthIfFrameRxPdu](#page-225-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

d

c

d

c

<span id="page-227-2"></span>**[ECUC\_EthIf\_00110] Definition of EcucParamConfContainerDef EthIfFrameTx**

<span id="page-227-1"></span>Several container instances can be defined for different EthIfControllers or with

**Pre-compile time** X All Variants

<span id="page-227-0"></span>**10.2.5.3 EthIfFrameTxPool**

**Container Name** EthIfFrameTxPool **Parent Container** [EthIfFrameConfig](#page-222-2)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Description** Pool of Tx PDUs for the upper layer modules.

different EthIfFrameTxPriority. **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[EthIfFrameTxPriority](#page-228-0) 0..1 [\[ECUC\\_EthIf\\_00114\]](#page-228-1) [EthIfFrameTxControllerRef](#page-228-2) 0..1 [\[ECUC\\_EthIf\\_00115\]](#page-228-3)

**Link time** –

**Post-build time** –

[EthIfFrameTxPdu](#page-229-1) 0..\* PDU in the EthIfFrameTxPool to be used for the transport of the

228 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

corresponding Ethernet frame. Supported MetaDataItemTypes: • ETHERNET\_MAC\_64 • TIMETUPLE\_TYPE\_PTR

• LISTELEM\_PTR • PRIORITY\_8 **Tags:** atp.Status=draft

**Pool**

d

*Status:* DRAFT

<span id="page-228-1"></span>**[ECUC\_EthIf\_00114] Definition of EcucIntegerParamDef EthIfFrameTxPriority**

<span id="page-228-0"></span>This priority shall only be configured if the EthIfController referenced by this EthIfFrame

If this parameter is configured, the TxPdus of this pool shall not use MetaDataItems of

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-228-3"></span>**[ECUC\_EthIf\_00115] Definition of EcucReferenceDef EthIfFrameTxControllerRef**

**Description** Optional reference to an EthIfController. If this reference is defined then only messages to/from that EthIfController are assigned to the Pdu.

**Pre-compile time** X All Variants

**Link time** X VARIANT-LINK-TIME

**Link time** –

**Post-build time** – **Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

229 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Tags:** atp.Status=draft

<span id="page-228-2"></span>With this setup it is possible to define VLAN specific PDUs for dedicated EtherTypes.

*Status:* DRAFT

**Parameter Name** EthIfFrameTxPriority **Parent Container** [EthIfFrameTxPool](#page-227-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthIfFrameTxControllerRef

**Type** Reference to [EthIfController](#page-217-1)

**Parent Container** [EthIfFrameTxPool](#page-227-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Description** Definition of a fixed VLAN priority of the pool.

TxPool has a EthIfVlanId.

type PRIORITY\_8. **Tags:** atp.Status=draft

d

c

d

4

<span id="page-229-2"></span>**[ECUC\_EthIf\_00111] Definition of EcucParamConfContainerDef EthIfFrameTx**

**Description** PDU in the EthIfFrameTxPool to be used for the transport of the corresponding

**Link time** –

**Post-build time** –

230 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Pre-compile time** X All Variants

Supported MetaDataItemTypes: • ETHERNET\_MAC\_64 • TIMETUPLE\_TYPE\_PTR

<span id="page-229-1"></span>Ethernet frame.

• LISTELEM\_PTR • PRIORITY\_8 **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[EthIfFrameTxPduId](#page-230-1) 1 [\[ECUC\\_EthIf\\_00113\]](#page-230-2) [EthIfFrameTxPduRef](#page-230-3) 1 [\[ECUC\\_EthIf\\_00112\]](#page-230-4)

**Scope / Dependency** scope: local

**Container Name** EthIfFrameTxPdu **Parent Container** [EthIfFrameTxPool](#page-227-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

<span id="page-229-0"></span>**10.2.5.4 EthIfFrameTxPdu**

c

**Pdu**

d

*Status:* DRAFT

**Post-build time** X VARIANT-POST-BUILD

<span id="page-230-2"></span>**[ECUC\_EthIf\_00113] Definition of EcucIntegerParamDef EthIfFrameTxPduId**

**Description** PDU ID used by the upper layer module to transmit the corresponding Ethernet frame.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-230-1"></span>**Tags:** atp.Status=draft

withAuto = true

<span id="page-230-3"></span>module.

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-230-4"></span>**[ECUC\_EthIf\_00112] Definition of EcucReferenceDef EthIfFrameTxPduRef**

**Description** Reference to the global PDU representing the Ethernet frame to the upper layer

**[ECUC\_EthIf\_00045] Definition of EcucParamConfContainerDef EthIfPhysCon-**

231 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Status:* DRAFT

**Parameter Name** EthIfFrameTxPduId **Parent Container** [EthIfFrameTxPdu](#page-229-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** EthIfFrameTxPduRef **Parent Container** [EthIfFrameTxPdu](#page-229-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-230-0"></span>**10.2.6 EthIfPhysController**

**Value Configuration Class**

d

c

d

c

**troller** d

<span id="page-231-0"></span>The usage of EthIfEthCtrlRef, EthIfCanXLCtrlRef, and EthIfWEthCtrlRef and EthIfCV2x

**Container Name** EthIfPhysController **Parent Container** [EthIfConfigSet](#page-216-1)

**Post-Build Variant Multiplicity** false

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

d

[EthIfPhysCtrlRxMainFunction](#page-234-1) [IngressQueueProcessing](#page-234-1)

**Description** This container contains the configuration of EthIfPhysController.

CtrlRef is exclusive OR.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** EthIfPhysControllerIdx **Parent Container** [EthIfPhysController](#page-231-0)

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

[EthIfPhysControllerIdx](#page-231-1) 1 [\[ECUC\\_EthIf\\_00046\]](#page-231-2) [EthIfCanXLCtrlRef](#page-232-0) 0..1 [\[ECUC\\_EthIf\\_00085\]](#page-232-1) [EthIfCV2xCtrlRef](#page-232-2) 0..1 [\[ECUC\\_EthIf\\_00093\]](#page-232-3) [EthIfEthCtrlRef](#page-233-0) 0..1 [\[ECUC\\_EthIf\\_00047\]](#page-233-1) [EthIfWEthCtrlRef](#page-233-2) 0..1 [\[ECUC\\_EthIf\\_00073\]](#page-233-3)

[EthIfClkUnit](#page-237-1) 0..\* This container contains the configuration of a HW clock unit in an

Ethernet Controller. **Tags:** atp.Status=draft

respective QueueIdx.

respective FifoIdx. **Tags:** atp.Status=draft

<span id="page-231-2"></span>**[ECUC\_EthIf\_00046] Definition of EcucIntegerParamDef EthIfPhysControllerIdx**

**Description** This parameter provides a zero-based consecutive index of the physical Ethernet

5

232 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

identify a physical Ethernet controller.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Value Configuration Class Pre-compile time** X All Variants

0..\* The function checks for new received Ethernet frames at the

<span id="page-231-1"></span>controllers. Upper layer BSW modules and the Ethernet Interface itself use this index to

related Ethernet controller and the related ingress queue referenced via EthIfPhysCtrlRxIngressQueueRef, or at the related CanXL controller and the related ingress FIFO referenced via EthIfCanXLCtrlRxIngressFifoRef.

In case of Ethernet controller calling Eth\_Receive() with the

In case of CanXL controller calling CanXL\_Receive() with the

4

**Link time** – **Post-build time** –

<span id="page-232-1"></span>**[ECUC\_EthIf\_00085] Definition of EcucReferenceDef EthIfCanXLCtrlRef** d

**Description** Reference to a physical CAN XL controller which is handled by a specific CAN XL

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-232-3"></span>**[ECUC\_EthIf\_00093] Definition of EcucReferenceDef EthIfCV2xCtrlRef**

<span id="page-232-2"></span>V2X controller driver **Tags:** atp.Status=draft

**Type** Symbolic name reference to CV2xCtrlConfig

**Description** Reference to physical Cellular V2X controller, which is handled by a specific Cellular

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

233 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: The referenced CanController has to contain a CanXLController.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

withAuto = true

<span id="page-232-0"></span>driver.

**Type** Symbolic name reference to CanController

**Scope / Dependency** scope: ECU

**Parameter Name** EthIfCanXLCtrlRef **Parent Container** [EthIfPhysController](#page-231-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** EthIfCV2xCtrlRef **Parent Container** [EthIfPhysController](#page-231-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

c

c

d

4

<span id="page-233-1"></span>**[ECUC\_EthIf\_00047] Definition of EcucReferenceDef EthIfEthCtrlRef** d

<span id="page-233-0"></span>controller driver.

**Type** Symbolic name reference to EthCtrlConfig

**Type** Symbolic name reference to WEthCtrlConfig

**Description** Reference to a physical Ethernet controller, which is handled by a specific Ethernet

<span id="page-233-3"></span>**[ECUC\_EthIf\_00073] Definition of EcucReferenceDef EthIfWEthCtrlRef** d

<span id="page-233-2"></span>Wireless Ethernet controller driver.

**Description** Reference to a physical Wireless Ethernet controller, which is handled by a specific

<span id="page-233-4"></span>**[SWS\_EthIf\_CONSTR\_00001]** dThe [EthIfPhysController](#page-231-0) and [EthIf-](#page-243-0)[Transceiver](#page-243-0) shall always refer to the same bus type: If [EthIfPhysCon](#page-231-0)[troller](#page-231-0) refers to an [EthIfEthCtrlRef](#page-233-0), [EthIfTransceiver](#page-243-0) shall refer to a [EthIfEthTrcvRef](#page-244-0). If [EthIfPhysController](#page-231-0) refers to an [EthIfWEthCtrlRef](#page-233-2), [EthIfTransceiver](#page-243-0) shall refer to a [EthIfWEthTrcvRef](#page-245-2). If [EthIfPhysCon](#page-231-0)[troller](#page-231-0) refers to an [EthIfCanXLCtrlRef](#page-232-0), [EthIfTransceiver](#page-243-0) shall refer to a

234 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Scope / Dependency** scope: ECU

**Parameter Name** EthIfEthCtrlRef **Parent Container** [EthIfPhysController](#page-231-0)

**Multiplicity** 0..1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** EthIfWEthCtrlRef **Parent Container** [EthIfPhysController](#page-231-0)

**Multiplicity** 0..1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

[EthIfCanXLTrcvRef](#page-244-1).c

**Value Configuration Class**

c

c

c

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-234-0"></span>**10.2.7 EthIfPhysCtrlRxMainFunctionIngressQueueProcessing**

**Container Name** EthIfPhysCtrlRxMainFunctionIngressQueueProcessing

XLCtrlRxIngressFifoRef.

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** EthIfPhysCtrlRxIndicationIterations

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parent Container** [EthIfPhysCtrlRxMainFunctionIngressQueueProcessing](#page-234-1)

**Description** Max number of Ethernet frames polled per main function invocation.

[EthIfPhysCtrlRxIndicationIterations](#page-234-2) 1 [\[ECUC\\_EthIf\\_00052\]](#page-234-3) [EthIfPhysCtrlRxMainFunctionPeriod](#page-235-1) 1 [\[ECUC\\_EthIf\\_00051\]](#page-235-2) [EthIfCanXLCtrlRxIngressFifoRef](#page-235-0) 0..1 [\[ECUC\\_EthIf\\_00087\]](#page-235-3) [EthIfPhysCtrlRxIngressFifoRef](#page-236-1) 0..1 [\[ECUC\\_EthIf\\_00053\]](#page-236-2) [EthIfPhysCtrlRxIngressQueueRef](#page-236-0) 0..1 [\[ECUC\\_EthIf\\_00107\]](#page-236-3)

**MainFunctionIngressQueueProcessing**

**Parent Container** [EthIfPhysController](#page-231-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**tionIterations** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

c

*Status:* DRAFT

d

**[ECUC\_EthIf\_00106] Definition of EcucParamConfContainerDef EthIfPhysCtrlRx**

**Description** The function checks for new received Ethernet frames at the related Ethernet controller

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-234-3"></span>**[ECUC\_EthIf\_00052] Definition of EcucIntegerParamDef EthIfPhysCtrlRxIndica-**

<span id="page-234-2"></span>5

235 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-234-1"></span>and the related ingress queue referenced via EthIfPhysCtrlRxIngressQueueRef, or at the related CanXL controller and the related ingress FIFO referenced via EthIfCan

In case of Ethernet controller calling Eth\_Receive() with the respective QueueIdx. In case of CanXL controller calling CanXL\_Receive() with the respective FifoIdx.

<span id="page-235-1"></span>4

<span id="page-235-2"></span>**[ECUC\_EthIf\_00051] Definition of EcucFloatParamDef EthIfPhysCtrlRxMain**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-235-3"></span>**[ECUC\_EthIf\_00087] Definition of EcucReferenceDef EthIfCanXLCtrlRxIngress**

<span id="page-235-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Mutually exclusive with EthIfPhysCtrlRxIngressQueueRef. One of the two

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

236 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

parameters is required.

**Link time** –

**Post-build time** –

**Value Configuration Class**

**FunctionPeriod** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**Type** EcucFloatParamDef **Range** [-INF .. INF]

c

c

c

**FifoRef** d

**Scope / Dependency** scope: local

**Parameter Name** EthIfPhysCtrlRxMainFunctionPeriod

**Parameter Name** EthIfCanXLCtrlRxIngressFifoRef

**Description** Reference to the reception FIFO.

**Parent Container** [EthIfPhysCtrlRxMainFunctionIngressQueueProcessing](#page-234-1)

**Type** Symbolic name reference to CanXLEthIngressFifo

**Parent Container** [EthIfPhysCtrlRxMainFunctionIngressQueueProcessing](#page-234-1) **Description** Specifies the period of main function in seconds.

**Pre-compile time** X All Variants

<span id="page-236-2"></span>**[ECUC\_EthIf\_00053] Definition of EcucReferenceDef EthIfPhysCtrlRxIngressFifo**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Mutually exclusive with EthIfCanXLCtrlRxIngressFifoRef. One of the two

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-236-3"></span>**[ECUC\_EthIf\_00107] Definition of EcucReferenceDef EthIfPhysCtrlRxIngress**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

237 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

parameters is required.

**Ref**

d

c

d

**QueueRef**

*Status:* DRAFT

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* OBSOLETE

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** EthIfPhysCtrlRxIngressFifoRef

**Description** Reference to the reception FIFO.

**Parameter Name** EthIfPhysCtrlRxIngressQueueRef

**Description** Reference to the ingress Queue.

**Parent Container** [EthIfPhysCtrlRxMainFunctionIngressQueueProcessing](#page-234-1)

<span id="page-236-0"></span>**Tags:** atp.Status=draft

**Type** Symbolic name reference to EthCtrlConfigIngressQueue

**Parent Container** [EthIfPhysCtrlRxMainFunctionIngressQueueProcessing](#page-234-1)

**Type** Symbolic name reference to EthCtrlConfigIngressFifo

<span id="page-236-1"></span>**Tags:** atp.Status=obsolete

4

**[ECUC\_EthIf\_00105] Definition of EcucParamConfContainerDef EthIfClkUnit**

**Description** This container contains the configuration of a HW clock unit in an Ethernet Controller.

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

<span id="page-237-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

Controller.

**Tags:** atp.Status=draft

[EthIfClkUnitIdx](#page-237-2) 1 [\[ECUC\\_EthIf\\_00104\]](#page-237-3) [EthIfClkUnitRef](#page-238-1) 1 [\[ECUC\\_EthIf\\_00103\]](#page-238-3)

<span id="page-237-3"></span>**[ECUC\_EthIf\_00104] Definition of EcucIntegerParamDef EthIfClkUnitIdx**

**Description** Zero-based consecutive index of the HW clock units in the Ethernet Controller. Upper

5

238 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-237-2"></span>layer BSW modules and the Eth itself use this index to identify a clock in the Ethernet

parameters is required.

dependency: Mutually exclusive with EthIfCanXLCtrlRxIngressFifoRef. One of the two

**Scope / Dependency** scope: local

**Container Name** EthIfClkUnit **Parent Container** [EthIfPhysController](#page-231-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Parameter Name** EthIfClkUnitIdx **Parent Container** [EthIfClkUnit](#page-237-1)

**Multiplicity** 1

<span id="page-237-0"></span>**10.2.8 EthIfClkUnit**

*Status:* DRAFT

c

d

c

d

4

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Reference to a HW clock unit which is provided by the Ethernet controller for ingress/

**Link time** –

<span id="page-238-2"></span>**Post-build time** –

**[ECUC\_EthIf\_00014] Definition of EcucParamConfContainerDef EthIfRxIndica-**

239 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-238-1"></span>egrees timestamping of frames and optionally to follow PTP time.

**Pre-compile time** X All Variants

<span id="page-238-3"></span>**[ECUC\_EthIf\_00103] Definition of EcucReferenceDef EthIfClkUnitRef**

**Tags:** atp.Status=draft

**Type** Symbolic name reference to EthClkUnit

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** EthIfClkUnitRef **Parent Container** [EthIfClkUnit](#page-237-1)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-238-0"></span>**10.2.9 EthIfRxIndicationConfig**

**Container Name** EthIfRxIndicationConfig

**Description** Configuration of receive callback functions.

**Parameter Name Multiplicity ECUC ID**

[EthIfRxIndicationFunction](#page-239-2) 1 [\[ECUC\\_EthIf\\_00015\]](#page-239-3)

**Parent Container** [EthIfConfigSet](#page-216-1)

**Value Configuration Class**

*Status:* DRAFT

c

d

c

**tionConfig** d

**Configuration Parameters**

**Included Parameters**

<span id="page-239-3"></span>**[ECUC\_EthIf\_00015] Definition of EcucFunctionNameDef EthIfRxIndicationFunc-**

**[ECUC\_EthIf\_00036] Definition of EcucParamConfContainerDef EthIfSwitch** d

**Description** This container contains the configuration of EthIfSwitches.

**Parameter Name Multiplicity ECUC ID**

[EthIfSwitchIdx](#page-240-1) 1 [\[ECUC\\_EthIf\\_00037\]](#page-240-2) [EthIfSwitchRef](#page-240-3) 1 [\[ECUC\\_EthIf\\_00038\]](#page-240-4)

240 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-239-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-239-1"></span>**Post-build time** X VARIANT-POST-BUILD

**No Included Containers**

**Parameter Name** EthIfRxIndicationFunction **Parent Container** [EthIfRxIndicationConfig](#page-238-2)

**Type** EcucFunctionNameDef

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name** EthIfSwitch **Parent Container** [EthIfConfigSet](#page-216-1)

**Value Configuration Class**

<span id="page-239-0"></span>**10.2.10 EthIfSwitch**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Description** Specifies receive indication callback function.

c

c

**tion** d

<span id="page-240-2"></span>**[ECUC\_EthIf\_00037] Definition of EcucIntegerParamDef EthIfSwitchIdx** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-240-4"></span>**[ECUC\_EthIf\_00038] Definition of EcucReferenceDef EthIfSwitchRef** d

**Description** Reference to a Ethernet Switch, which is handled by a specific Ethernet Switch driver.

**[ECUC\_EthIf\_00057] Definition of EcucParamConfContainerDef EthIfSwitchPort**

241 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Ethernet Switch.

<span id="page-240-3"></span>withAuto = true

**Type** Symbolic name reference to EthSwtConfig

**Description** This parameter provides a zero-based consecutive index of the Ethernet Interface

**Pre-compile time** X All Variants

<span id="page-240-1"></span>Switches. Upper layer BSW modules and the EthIf itself use this index to identify a

**Parameter Name** EthIfSwitchIdx **Parent Container** [EthIfSwitch](#page-239-1)

**Multiplicity** 1

**Value Configuration Class**

c

c

**Group** d

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** EthIfSwitchRef **Parent Container** [EthIfSwitch](#page-239-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

<span id="page-240-0"></span>**10.2.11 EthIfSwitchPortGroup**

**Value Configuration Class**

<span id="page-241-0"></span>If EthIfSwitchPortGroups are controlled by PNC one EthIfSwitchPortGroup per PNC

The up link port of a master switch and the up link port of the slave switch shall be part of all EthIfSwitchPortGroups that contain EthSwtPorts belonging to the slave switch.

<span id="page-241-1"></span>Groups. Upper layer BSW modules and the EthIf itself use this index to identify an

The host port shall be part of all EthIfSwitchPortGroups.

<span id="page-241-2"></span>**[ECUC\_EthIf\_00058] Definition of EcucIntegerParamDef EthIfSwitchPortGroup**

**Description** This parameter provides a zero-based consecutive index of the Ethernet Switch Port

**Pre-compile time** X All Variants

Ethernet Switch Port Group.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

242 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

withAuto = true

**Container Name** EthIfSwitchPortGroup **Parent Container** [EthIfConfigSet](#page-216-1)

**Parameter Name** EthIfSwitchPortGroupIdx **Parent Container** [EthIfSwitchPortGroup](#page-241-0)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Idx** d

**Description** This container contains the configuration of EthIfSwitchPortGroups.

shall exist.

**Parameter Name Multiplicity ECUC ID**

[EthIfSwitchPortGroupIdx](#page-241-1) 1 [\[ECUC\\_EthIf\\_00058\]](#page-241-2) [EthIfSwitchPortGroupRefSemantics](#page-242-1) 0..1 [\[ECUC\\_EthIf\\_00059\]](#page-242-2) [EthIfPortRef](#page-242-3) 1..\* [\[ECUC\\_EthIf\\_00060\]](#page-242-4)

<span id="page-242-1"></span>Used in case all ports in this group are controlled

Used in case all ports in this group are controlled by EthIf\_SwitchPortGroupRequestMode.

by the EthIf Controller.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_EthIf\_00042] Definition of EcucParamConfContainerDef EthIfTransceiver**

243 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

dependency: only valid if a EthIfSwitchRefOrPortGroupRef refers to the EthIfSwitch

<span id="page-242-2"></span>**[ECUC\_EthIf\_00059] Definition of EcucEnumerationParamDef EthIfSwitchPort**

**Description** Defines how the EthIfSwitchRefOrPortGroupRef refering to a EthIfSwitchPortGroup

**GroupRefSemantics** d

**Range**

c

c

d

**Multiplicity** 0..1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthIfPortRef

**Scope / Dependency** scope: local

**Multiplicity** 1..\*

**Post-Build Variant Value** true

<span id="page-242-0"></span>**10.2.12 EthIfTransceiver**

**Value Configuration Class**

**Parent Container** [EthIfSwitchPortGroup](#page-241-0)

**Description** Reference to an Ethernet Switch Port.

**Type** Symbolic name reference to EthSwtPort

**Value Configuration Class**

**Parameter Name** EthIfSwitchPortGroupRefSemantics

shall be interpreted.

ETHIF\_SWITCH\_PORT\_ GROUP\_CONTROL

ETHIF\_SWITCH\_PORT\_ GROUP\_LINK\_INFO

<span id="page-242-4"></span>**[ECUC\_EthIf\_00060] Definition of EcucReferenceDef EthIfPortRef** d

<span id="page-242-3"></span>PortGroup.

**Parent Container** [EthIfSwitchPortGroup](#page-241-0)

**Type** EcucEnumerationParamDef

<span id="page-243-0"></span>The usage of EthIfEthTrcvRef, EthIfCanXLTrcvRef, and EthIfWEthTrcvRef is exclusive

<span id="page-243-1"></span>only used for those Ethernet channels where the ECU act as a passive communication

slave (referenced EthTrcv set EthTrcvActAsSlavePassiveEnabled = TRUE).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: 1.) If this parameter is set, EthIf\_MainFunctionState has to be available 2.) Only applicable if the referenced EthTrcv has set EthTrcvActAsSlavePassive

The value shall be a multiple integral of EthIf\_MainFunctionState.

**Container Name** EthIfTransceiver **Parent Container** [EthIfConfigSet](#page-216-1)

**Post-Build Variant Multiplicity** false

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**LinkDownTime** d

c

c

**Description** This container contains the configuration of EthIfTransceiver.

**Parameter Name Multiplicity ECUC ID**

[EthIfQualifiedUnexpectedLinkDownTime](#page-243-1) 0..1 [\[ECUC\\_EthIf\\_00078\]](#page-243-2) [EthIfTransceiverIdx](#page-244-2) 1 [\[ECUC\\_EthIf\\_00043\]](#page-244-3) [EthIfCanXLTrcvRef](#page-244-1) 0..1 [\[ECUC\\_EthIf\\_00086\]](#page-244-4) [EthIfEthTrcvRef](#page-244-0) 0..1 [\[ECUC\\_EthIf\\_00044\]](#page-244-5) [EthIfWEthTrcvRef](#page-245-2) 0..1 [\[ECUC\\_EthIf\\_00074\]](#page-245-3)

<span id="page-243-2"></span>**[ECUC\_EthIf\_00078] Definition of EcucFloatParamDef EthIfQualifiedUnexpected**

**Description** Specifies the time in seconds an unexpected link down is qualified. This parameter is

244 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

OR.

**Parameter Name** EthIfQualifiedUnexpectedLinkDownTime

Enabled to TRUE.

**Parent Container** [EthIfTransceiver](#page-243-0)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-244-3"></span>**[ECUC\_EthIf\_00043] Definition of EcucIntegerParamDef EthIfTransceiverIdx** d

**Description** This parameter provides a zero-based consecutive index of the Ethernet transceivers.

**Pre-compile time** X All Variants

Ethernet tranceiver.

withAuto = true

<span id="page-244-1"></span>driver.

**Type** Symbolic name reference to CanTrcvChannel

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-244-4"></span>**[ECUC\_EthIf\_00086] Definition of EcucReferenceDef EthIfCanXLTrcvRef** d

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-244-5"></span>**[ECUC\_EthIf\_00044] Definition of EcucReferenceDef EthIfEthTrcvRef** d

**Description** Reference to an Ethernet transceiver, which is handled by a specific Ethernet

5

245 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-244-0"></span>transceiver driver.

**Type** Symbolic name reference to EthTrcvConfig

**Description** Reference to a CAN XL transceiver, which is handled by a specific CAN XL transceiver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: The referenced CanTrcvChannel has to contain a CanTrcvXLChannel.

<span id="page-244-2"></span>Upper layer BSW modules and the Ethernet Interface itself use this index to identify an

**Parameter Name** EthIfTransceiverIdx **Parent Container** [EthIfTransceiver](#page-243-0)

**Multiplicity** 1

**Value Configuration Class**

c

c

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** EthIfCanXLTrcvRef **Parent Container** [EthIfTransceiver](#page-243-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** EthIfEthTrcvRef **Parent Container** [EthIfTransceiver](#page-243-0)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

4

<span id="page-245-3"></span>**[ECUC\_EthIf\_00074] Definition of EcucReferenceDef EthIfWEthTrcvRef** d

<span id="page-245-2"></span>Ethernet transceiver driver.

**Type** Symbolic name reference to WEthTrcvConfig

**Description** Reference to an Wireless Ethernet transceiver, which is handled by a specific Wireless

**[ECUC\_EthIf\_00018] Definition of EcucParamConfContainerDef EthIfTrcvLink**

246 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-245-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** EthIfWEthTrcvRef **Parent Container** [EthIfTransceiver](#page-243-0)

**Multiplicity** 0..1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

<span id="page-245-0"></span>**10.2.13 EthIfTrcvLinkStateChgConfig**

**Container Name** EthIfTrcvLinkStateChgConfig

**Description** Specifies link state change callback function

**Parameter Name Multiplicity ECUC ID**

[EthIfTrcvLinkStateChgFunction](#page-246-1) 1 [\[ECUC\\_EthIf\\_00019\]](#page-246-3)

**Parent Container** [EthIfConfigSet](#page-216-1)

**Value Configuration Class**

**StateChgConfig** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Value Configuration Class**

c

c

<span id="page-246-3"></span>**[ECUC\_EthIf\_00019] Definition of EcucFunctionNameDef EthIfTrcvLinkStateChg**

**[ECUC\_EthIf\_00016] Definition of EcucParamConfContainerDef EthIfTxConfir-**

<span id="page-246-5"></span>**[ECUC\_EthIf\_00017] Definition of EcucFunctionNameDef EthIfTxConfirmation**

<span id="page-246-4"></span>5

247 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-246-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-246-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Function** d

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-246-0"></span>**10.2.14 EthIfTxConfirmationConfig**

**Parent Container** [EthIfConfigSet](#page-216-1)

**Container Name** EthIfTxConfirmationConfig

**Parameter Name** EthIfTxConfirmationFunction **Parent Container** [EthIfTxConfirmationConfig](#page-246-2)

**Description** Specifies transmit indication callback function

**Description** Configuration of transmit indication callback functions.

**Parameter Name Multiplicity ECUC ID**

[EthIfTxConfirmationFunction](#page-246-4) 1 [\[ECUC\\_EthIf\\_00017\]](#page-246-5)

**Value Configuration Class**

**mationConfig** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

c

**Function** d

c

**Parameter Name** EthIfTrcvLinkStateChgFunction **Parent Container** [EthIfTrcvLinkStateChgConfig](#page-245-1)

**Type** EcucFunctionNameDef

**Description** Specifies link state change callback function

4

**[ECUC\_EthIf\_00080] Definition of EcucParamConfContainerDef EthIfSecurity**

**Description** Container for the references to IdsMEvent elements representing the security events

**Link time** –

**Post-build time** –

248 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Pre-compile time** X All Variants

security events. **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[SEV\\_ETH\\_DROP\\_INV\\_VLAN](#page-248-0) 0..1 [\[ECUC\\_EthIf\\_00083\]](#page-248-1) [SEV\\_ETH\\_DROP\\_MAC\\_COLLISION](#page-248-2) 0..1 [\[ECUC\\_EthIf\\_00084\]](#page-248-3) [SEV\\_ETH\\_DROP\\_UNKNOWN\\_ETHERTYPE](#page-249-0) 0..1 [\[ECUC\\_EthIf\\_00081\]](#page-249-1) [SEV\\_ETH\\_DROP\\_VLAN\\_DOUBLE\\_TAG](#page-249-2) 0..1 [\[ECUC\\_EthIf\\_00082\]](#page-249-3)

<span id="page-247-1"></span>that the EthIf module shall report to the IdsM in case the coresponding security related

event occurs (and if EthIfEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended by vendor-specific

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Type** EcucFunctionNameDef

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-247-0"></span>**10.2.15 EthIfSecurityEventRefs**

**Container Name** EthIfSecurityEventRefs

**Parent Container** [EthIfGeneral](#page-201-3)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Value Configuration Class**

c

d

**EventRefs**

*Status:* DRAFT

<span id="page-248-1"></span>**[ECUC\_EthIf\_00083] Definition of EcucReferenceDef SEV\_ETH\_DROP\_INV\_**

<span id="page-248-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** An Ethernet datagram was dropped due to an invalid CrtlIdx/VLAN. **Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-248-3"></span>**[ECUC\_EthIf\_00084] Definition of EcucReferenceDef SEV\_ETH\_DROP\_MAC\_**

**Description** An Ethernet datagram was dropped because local MAC was same as source MAC in

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

249 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**VLAN**

d

c

d

c

**COLLISION**

*Status:* DRAFT

*Status:* DRAFT

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** SEV\_ETH\_DROP\_INV\_VLAN **Parent Container** [EthIfSecurityEventRefs](#page-247-1)

**Type** Symbolic name reference to IdsMEvent

**Parameter Name** SEV\_ETH\_DROP\_MAC\_COLLISION

**Type** Symbolic name reference to IdsMEvent

<span id="page-248-2"></span>an incoming frame. **Tags:** atp.Status=draft

**Parent Container** [EthIfSecurityEventRefs](#page-247-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-249-1"></span>**[ECUC\_EthIf\_00081] Definition of EcucReferenceDef SEV\_ETH\_DROP\_UN-**

<span id="page-249-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-249-3"></span>**[ECUC\_EthIf\_00082] Definition of EcucReferenceDef SEV\_ETH\_DROP\_VLAN\_**

<span id="page-249-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

250 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Parameter Name** SEV\_ETH\_DROP\_UNKNOWN\_ETHERTYPE

**Type** Symbolic name reference to IdsMEvent

**Parameter Name** SEV\_ETH\_DROP\_VLAN\_DOUBLE\_TAG

**Type** Symbolic name reference to IdsMEvent

**Description** An Ethernet datagram was dropped due to double VLAN tag. **Tags:** atp.Status=draft

**Parent Container** [EthIfSecurityEventRefs](#page-247-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** An Ethernet datagram was dropped due to an unknown Ethertype. **Tags:** atp.Status=draft

**Parent Container** [EthIfSecurityEventRefs](#page-247-1)

**KNOWN\_ETHERTYPE**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**DOUBLE\_TAG** *Status:* DRAFT

*Status:* DRAFT

d

c

d

c

Please note: It is possible to have an [EthIfController](#page-217-1) which do not reference any [EthIfTransceiver](#page-243-0) or [EthIfSwitch](#page-239-1) or [EthIfSwitchPortGroup](#page-241-0). This is used for a hardware topology where a PHY is controlled by e.g. hardware configuration (e.g. boot strap pins). In this case, the AUTOSAR communication stack would not access

<span id="page-250-1"></span>**[SWS\_EthIf\_CONSTR\_00006] [EthIfTransceiver](#page-243-0) reference configuration constraint for [EthIfController](#page-217-1)s that refer to the same [EthIfPhysController](#page-231-0)** dAll [EthIfController](#page-217-1) which refer to the same [EthIfPhysController](#page-231-0) where a <Eth|WEth|CanXL>CtrlDriver is referenced shall reference the same [EthIf-](#page-243-0)

<span id="page-250-2"></span>**[SWS\_EthIf\_CONSTR\_00007] [EthIfTransceiver](#page-243-0) reference configuration constraint for an EthIfController that refer to an [EthIfPhysController](#page-231-0) that reference a [CanXLCtrlDriver](#page-232-0)** dA [EthIfTransceiver](#page-243-0) which reference a [CanXL-](#page-244-0)[TransceiverDriver](#page-244-0) shall be referenced only by a [EthIfController](#page-217-1) which refer

<span id="page-250-3"></span>**[SWS\_EthIf\_CONSTR\_00008] [EthIfTransceiver](#page-243-0) reference configuration constraint for an [EthIfController](#page-217-1) that refer to an [EthIfPhysController](#page-231-0) that reference an [EthCtrlDriver](#page-233-0)** dA [EthIfTransceiver](#page-243-0) which reference a [Eth-](#page-244-0)[TransceiverDriver](#page-244-0) shall be referenced only by a [EthIfController](#page-217-1) which refer

<span id="page-250-4"></span>**[SWS\_EthIf\_CONSTR\_00009] [EthIfTransceiver](#page-243-0) reference configuration constraint for an [EthIfController](#page-217-1) that refer to an [EthIfPhysController](#page-231-0) that reference a [WEthCtrlDriver](#page-233-2)** dA [EthIfTransceiver](#page-243-0) which reference a [WEth-](#page-245-2)[TransceiverDriver](#page-245-2) shall be referenced only by a [EthIfController](#page-217-1) which refer

Note: A configuration which deviate from the constraints mentioned before shall be

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral [\[6\]](#page-15-7).

251 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

to [EthIfPhysController](#page-221-2) that reference a [CanXLCtrlDriver](#page-232-0)c

to [EthIfPhysController](#page-221-2) that reference a [EthCtrlDriver](#page-233-0)c

to [EthIfPhysController](#page-221-2) that reference a [WEthCtrlDriver](#page-233-2)c

the PHY. The PHY will transit to normal mode as soon as the ECU is powered.

[Transceiver](#page-243-0)c

rated as invalid

<span id="page-250-0"></span>**10.3 Published Information**

<span id="page-251-0"></span>**A Not applicable requirements**

dThese requirements are not applicable to this specification.c

252 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Upstream requirements:* [SRS\\_BSW\\_00170](#page-19-21)

<span id="page-251-1"></span>**[SWS\_EthIf\_00999]**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-252-1"></span>**B.1 Change History of this document according to AUTOSAR Re-**

[EthIfTransceiver](#page-243-0) reference configuration constraint for [EthIfController](#page-217-1)s

[EthIfTransceiver](#page-243-0) reference configuration constraint for an EthIfController that

[EthIfTransceiver](#page-243-0) reference configuration constraint for an [EthIfController](#page-217-1) that refer to an [EthIfPhysController](#page-231-0) that reference an [EthCtrlDriver](#page-233-0)

[EthIfTransceiver](#page-243-0) reference configuration constraint for an [EthIfController](#page-217-1) that refer to an [EthIfPhysController](#page-231-0) that reference a [WEthCtrlDriver](#page-233-2)

refer to an [EthIfPhysController](#page-231-0) that reference a [CanXLCtrlDriver](#page-232-0)

Same configuration of PDUs that belong to the same PDU pool for

**Table B.1: Added Constraints in R24-11**

5

253 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

specification items do not appear as hyperlinks in the document.

that refer to the same [EthIfPhysController](#page-231-0)

KeepLocalPduBuffer

<span id="page-252-3"></span>**B.1.2 Changed Constraints in R24-11**

**Number Heading**

<span id="page-252-0"></span>**B Change History**

**lease R24-11**

**Number Heading**

[\[SWS\\_EthIf\\_-](#page-250-1) [CONSTR\\_-](#page-250-1) [00006\]](#page-250-1)

[\[SWS\\_EthIf\\_-](#page-250-2) [CONSTR\\_-](#page-250-2) [00007\]](#page-250-2)

[\[SWS\\_EthIf\\_-](#page-250-3) [CONSTR\\_-](#page-250-3) [00008\]](#page-250-3)

[\[SWS\\_EthIf\\_-](#page-250-4) [CONSTR\\_-](#page-250-4) [00009\]](#page-250-4)

[\[SWS\\_EthIf\\_-](#page-37-1) [CONSTR\\_-](#page-37-1) [00010\]](#page-37-1)

[\[SWS\\_EthIf\\_-](#page-51-1) [CONSTR\\_-](#page-51-1) [00002\]](#page-51-1)

[\[SWS\\_EthIf\\_-](#page-51-2) [CONSTR\\_-](#page-51-2) [00003\]](#page-51-2)

<span id="page-252-2"></span>**B.1.1 Added Constraints in R24-11**

4

**Table B.2: Changed Constraints in R24-11**

[\[ECUC\\_EthIf\\_00108\]](#page-207-5) Definition of EcucBooleanParamDef EthIfGetPortMacAddrVlanApi [\[ECUC\\_EthIf\\_00109\]](#page-222-4) Definition of EcucParamConfContainerDef EthIfFrameConfig [\[ECUC\\_EthIf\\_00110\]](#page-227-2) Definition of EcucParamConfContainerDef EthIfFrameTxPool [\[ECUC\\_EthIf\\_00111\]](#page-229-2) Definition of EcucParamConfContainerDef EthIfFrameTxPdu

[\[ECUC\\_EthIf\\_00112\]](#page-230-4) Definition of EcucReferenceDef EthIfFrameTxPduRef [\[ECUC\\_EthIf\\_00113\]](#page-230-2) Definition of EcucIntegerParamDef EthIfFrameTxPduId [\[ECUC\\_EthIf\\_00114\]](#page-228-1) Definition of EcucIntegerParamDef EthIfFrameTxPriority [\[ECUC\\_EthIf\\_00115\]](#page-228-3) Definition of EcucReferenceDef EthIfFrameTxControllerRef [\[ECUC\\_EthIf\\_00116\]](#page-224-4) Definition of EcucParamConfContainerDef EthIfFrameRxPool [\[ECUC\\_EthIf\\_00117\]](#page-225-2) Definition of EcucParamConfContainerDef EthIfFrameRxPdu

[\[ECUC\\_EthIf\\_00118\]](#page-226-3) Definition of EcucReferenceDef EthIfFrameRxPduRef [\[ECUC\\_EthIf\\_00119\]](#page-226-1) Definition of EcucIntegerParamDef EthIfFrameRxPduId [\[ECUC\\_EthIf\\_00120\]](#page-224-3) Definition of EcucReferenceDef EthIfFrameRxControllerRef

[\[ECUC\\_EthIf\\_00122\]](#page-223-1) Definition of EcucIntegerParamDef EthIfFrameType

[\[SWS\\_EthIf\\_00652\]](#page-63-2) DET error reporting of [ETHIF\\_E\\_PARAM\\_POINTER](#page-61-4) [\[SWS\\_EthIf\\_00653\]](#page-63-3) DET error reporting of [ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-61-5)

[\[SWS\\_EthIf\\_00651\]](#page-24-2) DET error reporting of [ETHIF\\_E\\_UNINIT](#page-61-3)

Controller mode request ETH\_MODE\_ACTIVE or

is not referencing a transceiver, switch or switch port group

referencing a transceiver, switch or switch port group

5

254 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST for an EthIf controller which

Controller mode request ETH\_MODE\_DOWN for an EthIf controller which is not

**Number Heading**

<span id="page-253-0"></span>**B.1.3 Deleted Constraints in R24-11**

**Number Heading**

[\[SWS\\_EthIf\\_00649\]](#page-34-0)

[\[SWS\\_EthIf\\_00650\]](#page-34-1)

<span id="page-253-1"></span>**B.1.4 Added Specification Items in R24-11**

[\[SWS\\_EthIf\\_-](#page-52-0) [CONSTR\\_-](#page-52-0) [00004\]](#page-52-0)

[\[SWS\\_EthIf\\_-](#page-52-1) [CONSTR\\_-](#page-52-1) [00005\]](#page-52-1)

none

4

Setting of [TrcvLinkState](#page-181-1) in configured state change function when the referenced controller is not referencing a transceiver, nor a switch or switch

Return of Eth\_ProvideTxBuffer for transmission request with indirect

Return of LSduR\_EthIfTriggerTransmit for transmission request with

Eth\_Transmit return E\_NOT\_OK for transmission request with indirect data

Return of Eth\_ProvideTxBuffer for transmission request with direct data

Eth\_Transmit return E\_NOT\_OK for transmission request with direct data

[\[SWS\\_EthIf\\_00654\]](#page-63-4) DET error reporting of [ETHIF\\_E\\_INV\\_TRCV\\_IDX](#page-61-6) [\[SWS\\_EthIf\\_00655\]](#page-63-5) DET error reporting of [ETHIF\\_E\\_INV\\_SWT\\_IDX](#page-61-7)

[\[SWS\\_EthIf\\_00657\]](#page-63-7) DET error reporting of [ETHIF\\_E\\_INV\\_PORT\\_IDX](#page-62-5) [\[SWS\\_EthIf\\_00658\]](#page-64-1) DET error reporting of [ETHIF\\_E\\_INV\\_PARAM](#page-61-9)

[\[SWS\\_EthIf\\_00659\]](#page-72-1) Behaviour if function is called [\[SWS\\_EthIf\\_00660\]](#page-72-2) Pre compile configuration switch

port group

[\[SWS\\_EthIf\\_00665\]](#page-40-3) Abort of reception indication process

[\[SWS\\_EthIf\\_00656\]](#page-63-6) DET error reporting of [ETHIF\\_E\\_INV\\_PORT\\_GROUP\\_IDX](#page-61-8)

[\[SWS\\_EthIf\\_00662\]](#page-60-2) Forwarding of stream statistics indications to firewall module

[\[SWS\\_EthIf\\_00666\]](#page-42-0) Transmission request with direct data provision and immediate forwarding

[FIREWALL\\_WITHOUT\\_PERSTREAMFILTERING](#page-205-1)

[\[SWS\\_EthIf\\_00671\]](#page-44-0) Transmission request with direct data provision and deferred forwarding

[\[SWS\\_EthIf\\_00667\]](#page-43-0) Creation of a list-element-struct of type ListElemStructType

Handling if [EthIfFwSupport](#page-205-0) is set to

Handling if [EthIfFwSupport](#page-205-0) is set to [FIREWALL\\_WITH\\_PERSTREAMFILTERING](#page-206-0)

[\[SWS\\_EthIf\\_00670\]](#page-42-1) Evaluation of transmission request with direct data provision

[\[SWS\\_EthIf\\_00672\]](#page-46-0) Preparation for call Eth\_ProvideTxBuffer

indirect data provision

[\[SWS\\_EthIf\\_00676\]](#page-45-0) Transmission request with indirect data provision

provision and deferred forwarding

provision and deferred forwarding

**Table B.3: Added Specification Items in R24-11**

255 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

[\[SWS\\_EthIf\\_91140\]](#page-72-4) Definition of API function EthIf\_GetPortMacAddrVlan

data provision

provision

[\[SWS\\_EthIf\\_00663\]](#page-38-0) Reception handling with fixed [EthIfFrameRxPool](#page-224-1)s [\[SWS\\_EthIf\\_00664\]](#page-39-0) Reception handling with floating [EthIfFrameRxPool](#page-224-1)s

**Number Heading**

[\[SWS\\_EthIf\\_00661\]](#page-34-2)

[\[SWS\\_EthIf\\_00668\]](#page-59-3)

[\[SWS\\_EthIf\\_00669\]](#page-59-4)

[\[SWS\\_EthIf\\_00673\]](#page-46-1)

[\[SWS\\_EthIf\\_00674\]](#page-47-0)

[\[SWS\\_EthIf\\_00675\]](#page-48-3)

[\[SWS\\_EthIf\\_00677\]](#page-44-1)

[\[SWS\\_EthIf\\_00678\]](#page-45-1)

<span id="page-255-0"></span>**B.1.5 Changed Specification Items in R24-11**

[\[SWS\\_EthIf\\_00075\]](#page-79-3) Definition of API function EthIf\_Transmit

[\[SWS\\_EthIf\\_00503\]](#page-61-2) Security events for EthIf

[\[ECUC\\_EthIf\\_00001\]](#page-201-4) Definition of EcucParamConfContainerDef EthIfGeneral [\[ECUC\\_EthIf\\_00010\]](#page-216-4) Definition of EcucParamConfContainerDef EthIfConfigSet [\[ECUC\\_EthIf\\_00025\]](#page-217-2) Definition of EcucParamConfContainerDef EthIfController [\[ECUC\\_EthIf\\_00090\]](#page-221-1) Definition of EcucReferenceDef EthIfPaeInstanceRef [\[SWS\\_EthIf\\_00023\]](#page-64-2) Definition of imported datatypes of module EthIf

[\[SWS\\_EthIf\\_00160\]](#page-142-2) Definition of API function EthIf\_EnableEgressTimeStamp [\[SWS\\_EthIf\\_00166\]](#page-143-2) Definition of API function EthIf\_GetEgressTimeStamp [\[SWS\\_EthIf\\_00172\]](#page-143-3) Definition of API function EthIf\_GetIngressTimeStamp

[\[SWS\\_EthIf\\_00641\]](#page-41-1) Handling if [EthIf\\_ReleaseRxBuffer](#page-89-2) is called

[\[SWS\\_EthIf\\_91003\]](#page-119-2) Definition of API function EthIf\_SetSwitchMgmtInfo

[\[SWS\\_EthIf\\_91017\]](#page-157-2) Definition of API function EthIf\_SetBufWTxParams

[\[SWS\\_EthIf\\_91025\]](#page-82-3) Definition of API function EthIf\_SetStreamState [\[SWS\\_EthIf\\_91027\]](#page-82-4) Definition of API function EthIf\_GetStreamStatistics [\[SWS\\_EthIf\\_91105\]](#page-119-3) Definition of API function EthIf\_GetRxMgmtObject [\[SWS\\_EthIf\\_91106\]](#page-120-3) Definition of API function EthIf\_GetTxMgmtObject

[\[SWS\\_EthIf\\_91007\]](#page-138-2) Definition of API function EthIf\_SwitchEnableTimeStamping

[\[SWS\\_EthIf\\_91023\]](#page-171-2) Definition of callback function EthIf\_StreamStatisticsIndication [\[SWS\\_EthIf\\_91024\]](#page-170-1) Definition of callback function EthIf\_StreamStateIndication

[\[SWS\\_EthIf\\_91201\]](#page-162-2) Definition of API function EthIf\_GetBufCV2xPC5RxParams [\[SWS\\_EthIf\\_91202\]](#page-163-2) Definition of API function EthIf\_GetBufCV2xPC5TxParams [\[SWS\\_EthIf\\_91203\]](#page-164-2) Definition of API function EthIf\_SetBufCV2xPC5TxParams [\[SWS\\_EthIf\\_91209\]](#page-111-1) Definition of API function EthIf\_MacSecGetMacSecStatistics

[\[SWS\\_EthIf\\_91212\]](#page-112-3) Definition of API function EthIf\_MacSecOperational

[\[SWS\\_EthIf\\_91135\]](#page-137-4) Definition of API function EthIf\_SwitchPortGetMaxQueueBufferFillLevel

[\[SWS\\_EthIf\\_91217\]](#page-92-2) Definition of callback function EthIf\_SwitchMacSecUpdateSecYNotification

5

256 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

[\[SWS\\_EthIf\\_91218\]](#page-92-3) Definition of callback function EthIf\_MacSecUpdateSecYNotification

[\[SWS\\_EthIf\\_00600\]](#page-48-1) Finalization of transmission request with direct or indirect data provision [\[SWS\\_EthIf\\_00639\]](#page-40-1) Recpetion handling for PDUs with KeepLocalPduBuffer set to FALSE

**Number Heading**

[\[SWS\\_EthIf\\_00192\]](#page-71-2) [\[SWS\\_EthIf\\_00472\]](#page-138-4)

[\[SWS\\_EthIf\\_00592\]](#page-60-3) [\[SWS\\_EthIf\\_00593\]](#page-60-4)

[\[SWS\\_EthIf\\_00644\]](#page-48-2) [\[SWS\\_EthIf\\_00647\]](#page-50-1)

4

[\[SWS\\_EthIf\\_91223\]](#page-98-1) Definition of callback function EthIf\_SwitchMacSecAddTxSaNotification

[\[SWS\\_EthIf\\_91228\]](#page-104-1) Definition of callback function EthIf\_SwitchMacSecAddRxSaNotification

[\[SWS\\_EthIf\\_91235\]](#page-172-2) Definition of callback function EthIf\_MacSecGetMacSecStatisticsNotification

**Table B.4: Changed Specification Items in R24-11**

[ECUC\_EthIf\_00011] Definition of EcucParamConfContainerDef EthIfFrameOwnerConfig

[ECUC\_EthIf\_00095] Definition of EcucParamConfContainerDef EthIfFrameOwnerPdu

[ECUC\_EthIf\_00100] Definition of EcucIntegerParamDef EthIfFrameOwnerTxPriority [ECUC\_EthIf\_00101] Definition of EcucReferenceDef EthIfFrameOwnerControllerRef

[ECUC\_EthIf\_00097] Definition of EcucReferenceDef EthIfFrameOwnerPduRef [ECUC\_EthIf\_00098] Definition of EcucIntegerParamDef EthIfFrameOwnerPduId

[ECUC\_EthIf\_00096] Definition of EcucParamConfContainerDef EthIfFrameOwnerPduPoolEntry

[ECUC\_EthIf\_00099] Definition of EcucEnumerationParamDef EthIfFrameOwnerPduDirection

5

257 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

[ECUC\_EthIf\_00012] Definition of EcucIntegerParamDef EthIfFrameType [ECUC\_EthIf\_00013] Definition of EcucIntegerParamDef EthIfOwner

[SWS\_EthIf\_00067] Definition of API function EthIf\_ProvideTxBuffer

Definition of callback function EthIf\_SwitchMacSecGetMacSecStatistics

[\[SWS\\_EthIf\\_91224\]](#page-99-2) Definition of callback function EthIf\_MacSecAddTxSaNotification

[\[SWS\\_EthIf\\_91229\]](#page-105-1) Definition of callback function EthIf\_MacSecAddRxSaNotification [\[SWS\\_EthIf\\_91233\]](#page-110-2) Definition of API function EthIf\_SwitchMacSecGetMacSecStatistics

[\[SWS\\_EthIf\\_91236\]](#page-112-4) Definition of API function EthIf\_SwitchMacSecOperational

Notification

<span id="page-256-0"></span>**B.1.6 Deleted Specification Items in R24-11**

**Number Heading**

**Number Heading**

[\[SWS\\_EthIf\\_91234\]](#page-171-4)

[SWS\_EthIf\_00036] [SWS\_EthIf\_00037] [SWS\_EthIf\_00041] [SWS\_EthIf\_00042] [SWS\_EthIf\_00043] [SWS\_EthIf\_00063] [SWS\_EthIf\_00064] [SWS\_EthIf\_00065]

[SWS\_EthIf\_00068] [SWS\_EthIf\_00069] [SWS\_EthIf\_00070] [SWS\_EthIf\_00071]

4

[SWS\_EthIf\_00104] Definition of configurable interface <User>\_RxIndication

[SWS\_EthIf\_00106] Definition of configurable interface <UL>\_TxConfirmation

5

258 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Number Heading**

[SWS\_EthIf\_00072] [SWS\_EthIf\_00073] [SWS\_EthIf\_00077] [SWS\_EthIf\_00078] [SWS\_EthIf\_00079] [SWS\_EthIf\_00080] [SWS\_EthIf\_00086] [SWS\_EthIf\_00087] [SWS\_EthIf\_00088] [SWS\_EthIf\_00092] [SWS\_EthIf\_00093] [SWS\_EthIf\_00094]

[SWS\_EthIf\_00105]

[SWS\_EthIf\_00107] [SWS\_EthIf\_00125] [SWS\_EthIf\_00127] [SWS\_EthIf\_00135] [SWS\_EthIf\_00136] [SWS\_EthIf\_00137] [SWS\_EthIf\_00141] [SWS\_EthIf\_00142] [SWS\_EthIf\_00143] [SWS\_EthIf\_00146] [SWS\_EthIf\_00147] [SWS\_EthIf\_00156] [SWS\_EthIf\_00161] [SWS\_EthIf\_00162] [SWS\_EthIf\_00167] [SWS\_EthIf\_00168] [SWS\_EthIf\_00169] [SWS\_EthIf\_00173] [SWS\_EthIf\_00174] [SWS\_EthIf\_00175] [SWS\_EthIf\_00193] [SWS\_EthIf\_00194] [SWS\_EthIf\_00199] [SWS\_EthIf\_00200]

4

5

259 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Number Heading**

[SWS\_EthIf\_00217] [SWS\_EthIf\_00222] [SWS\_EthIf\_00229] [SWS\_EthIf\_00246] [SWS\_EthIf\_00247] [SWS\_EthIf\_00273] [SWS\_EthIf\_00274] [SWS\_EthIf\_00277] [SWS\_EthIf\_00280] [SWS\_EthIf\_00281] [SWS\_EthIf\_00282] [SWS\_EthIf\_00283] [SWS\_EthIf\_00286] [SWS\_EthIf\_00287] [SWS\_EthIf\_00288] [SWS\_EthIf\_00289] [SWS\_EthIf\_00290] [SWS\_EthIf\_00299] [SWS\_EthIf\_00300] [SWS\_EthIf\_00302] [SWS\_EthIf\_00303] [SWS\_EthIf\_00304] [SWS\_EthIf\_00306] [SWS\_EthIf\_00325] [SWS\_EthIf\_00326] [SWS\_EthIf\_00328] [SWS\_EthIf\_00329] [SWS\_EthIf\_00331] [SWS\_EthIf\_00332] [SWS\_EthIf\_00333] [SWS\_EthIf\_00335] [SWS\_EthIf\_00336] [SWS\_EthIf\_00337] [SWS\_EthIf\_00338] [SWS\_EthIf\_00339] [SWS\_EthIf\_00343] [SWS\_EthIf\_00344] [SWS\_EthIf\_00345] [SWS\_EthIf\_00346]

4

5

260 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Number Heading**

[SWS\_EthIf\_00349] [SWS\_EthIf\_00350] [SWS\_EthIf\_00351] [SWS\_EthIf\_00352] [SWS\_EthIf\_00355] [SWS\_EthIf\_00356] [SWS\_EthIf\_00357] [SWS\_EthIf\_00358] [SWS\_EthIf\_00359] [SWS\_EthIf\_00362] [SWS\_EthIf\_00363] [SWS\_EthIf\_00364] [SWS\_EthIf\_00365] [SWS\_EthIf\_00368] [SWS\_EthIf\_00369] [SWS\_EthIf\_00370] [SWS\_EthIf\_00371] [SWS\_EthIf\_00372] [SWS\_EthIf\_00375] [SWS\_EthIf\_00376] [SWS\_EthIf\_00377] [SWS\_EthIf\_00378] [SWS\_EthIf\_00379] [SWS\_EthIf\_00382] [SWS\_EthIf\_00383] [SWS\_EthIf\_00384] [SWS\_EthIf\_00385] [SWS\_EthIf\_00386] [SWS\_EthIf\_00389] [SWS\_EthIf\_00390] [SWS\_EthIf\_00392] [SWS\_EthIf\_00393] [SWS\_EthIf\_00394] [SWS\_EthIf\_00396] [SWS\_EthIf\_00397] [SWS\_EthIf\_00399] [SWS\_EthIf\_00401] [SWS\_EthIf\_00402] [SWS\_EthIf\_00405]

4

5

261 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Number Heading**

[SWS\_EthIf\_00406] [SWS\_EthIf\_00475] [SWS\_EthIf\_00476] [SWS\_EthIf\_00477] [SWS\_EthIf\_00487] [SWS\_EthIf\_00488] [SWS\_EthIf\_00489] [SWS\_EthIf\_00491] [SWS\_EthIf\_00492] [SWS\_EthIf\_00493] [SWS\_EthIf\_00494] [SWS\_EthIf\_00495] [SWS\_EthIf\_00496] [SWS\_EthIf\_00506] [SWS\_EthIf\_00507] [SWS\_EthIf\_00508] [SWS\_EthIf\_00523] [SWS\_EthIf\_00524] [SWS\_EthIf\_00525] [SWS\_EthIf\_00526] [SWS\_EthIf\_00533] [SWS\_EthIf\_00534] [SWS\_EthIf\_00535] [SWS\_EthIf\_00536] [SWS\_EthIf\_00543] [SWS\_EthIf\_00544] [SWS\_EthIf\_00545] [SWS\_EthIf\_00546] [SWS\_EthIf\_00547] [SWS\_EthIf\_00553] [SWS\_EthIf\_00554] [SWS\_EthIf\_00555] [SWS\_EthIf\_00556] [SWS\_EthIf\_00557] [SWS\_EthIf\_00587] [SWS\_EthIf\_00588] [SWS\_EthIf\_00589] [SWS\_EthIf\_00590] [SWS\_EthIf\_00591]

4

[SWS\_EthIf\_91137] Definition of API function EthIf\_ImmediateTransmit

[\[SWS\\_EthIf\\_00102\]](#page-177-3) Definition of mandatory interfaces in module EthIf

**Table B.5: Deleted Specification Items in R24-11**

<span id="page-261-0"></span>**B.2 Change History of this document according to AUTOSAR Re-**

5

262 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Number Heading**

**lease R23-11**

**Number Heading**

[\[SWS\\_EthIf\\_00585\]](#page-141-2) [\[SWS\\_EthIf\\_00586\]](#page-75-2) [SWS\_EthIf\_00587] [SWS\_EthIf\_00588]

<span id="page-261-1"></span>**B.2.1 Added Specification Items in R23-11**

[SWS\_EthIf\_00601] [SWS\_EthIf\_00602] [SWS\_EthIf\_00604] [SWS\_EthIf\_00607] [SWS\_EthIf\_00608] [SWS\_EthIf\_00612] [SWS\_EthIf\_00614] [SWS\_EthIf\_00615] [SWS\_EthIf\_00616] [SWS\_EthIf\_00617] [SWS\_EthIf\_00618] [SWS\_EthIf\_00619] [SWS\_EthIf\_00620] [SWS\_EthIf\_00621] [SWS\_EthIf\_00626] [SWS\_EthIf\_00628] [SWS\_EthIf\_00629] [SWS\_EthIf\_00633] [SWS\_EthIf\_00634] [SWS\_EthIf\_00637] [SWS\_EthIf\_00642] [SWS\_EthIf\_00643]

4

5

263 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Number Heading**

[SWS\_EthIf\_00589] [SWS\_EthIf\_00590] [SWS\_EthIf\_00591] [\[SWS\\_EthIf\\_00592\]](#page-60-3) [\[SWS\\_EthIf\\_00593\]](#page-60-4) [\[SWS\\_EthIf\\_00600\]](#page-48-1) [SWS\_EthIf\_00601] [SWS\_EthIf\_00602] [\[SWS\\_EthIf\\_00603\]](#page-141-1) [SWS\_EthIf\_00604] [\[SWS\\_EthIf\\_00605\]](#page-141-0) [\[SWS\\_EthIf\\_00606\]](#page-142-1) [SWS\_EthIf\_00607] [SWS\_EthIf\_00608] [\[SWS\\_EthIf\\_00609\]](#page-74-2) [\[SWS\\_EthIf\\_00610\]](#page-74-1) [\[SWS\\_EthIf\\_00611\]](#page-75-1) [SWS\_EthIf\_00612] [SWS\_EthIf\_00614] [SWS\_EthIf\_00615] [SWS\_EthIf\_00616] [SWS\_EthIf\_00617] [SWS\_EthIf\_00618] [SWS\_EthIf\_00619] [SWS\_EthIf\_00620] [SWS\_EthIf\_00621] [\[SWS\\_EthIf\\_00622\]](#page-76-1) [\[SWS\\_EthIf\\_00623\]](#page-76-0) [\[SWS\\_EthIf\\_00624\]](#page-76-3) [\[SWS\\_EthIf\\_00625\]](#page-76-2) [SWS\_EthIf\_00626] [\[SWS\\_EthIf\\_00627\]](#page-77-2) [SWS\_EthIf\_00628] [SWS\_EthIf\_00629] [\[SWS\\_EthIf\\_00630\]](#page-77-1) [\[SWS\\_EthIf\\_00631\]](#page-78-2) [\[SWS\\_EthIf\\_00632\]](#page-78-1) [SWS\_EthIf\_00633] [SWS\_EthIf\_00634]

4

[\[SWS\\_EthIf\\_91023\]](#page-171-2) Definition of callback function EthIf\_StreamHandleIdxStatistics [\[SWS\\_EthIf\\_91024\]](#page-170-1) Definition of callback function EthIf\_StreamHandleIdxConfiguration [\[SWS\\_EthIf\\_91025\]](#page-82-3) Definition of API function EthIf\_SetStreamHandleIdxConfiguration [\[SWS\\_EthIf\\_91027\]](#page-82-4) Definition of API function EthIf\_GetStreamHandleIdxStatistics

[\[SWS\\_EthIf\\_91062\]](#page-74-3) Definition of API function EthIf\_SetPhcTime [\[SWS\\_EthIf\\_91063\]](#page-75-3) Definition of API function EthIf\_SetPhcCorrection [\[SWS\\_EthIf\\_91064\]](#page-77-3) Definition of API function EthIf\_GetPhcTime

[\[SWS\\_EthIf\\_91136\]](#page-62-3) Definiton of runtime errors in module EthIf

<span id="page-263-0"></span>**B.2.2 Changed Specification Items in R23-11**

**Number Heading**

[\[SWS\\_EthIf\\_91065\]](#page-78-3) Definition of API function EthIf\_SetPpsSignalMode [\[SWS\\_EthIf\\_91066\]](#page-140-1) Definition of API function EthIf\_GetCurrentTimeTuple

[SWS\_EthIf\_91137] Definition of API function EthIf\_ImmediateTransmit [\[SWS\\_EthIf\\_91138\]](#page-89-1) Definition of API function EthIf\_ReleaseRxBuffer

Processing ShortName>

[\[SWS\\_EthIf\\_00023\]](#page-64-2) Definition of imported datatypes of module EthIf [\[SWS\\_EthIf\\_00085\]](#page-166-1) Definition of API function EthIf\_RxIndication [\[SWS\\_EthIf\\_00103\]](#page-177-4) Definition of optional interfaces in module EthIf

Definition of scheduled function EthIf\_MainFunctionRx\_<IngressQueue

**Table B.6: Added Specification Items in R23-11**

5

264 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Number Heading**

[\[SWS\\_EthIf\\_00635\]](#page-79-1) [\[SWS\\_EthIf\\_00636\]](#page-79-2) [SWS\_EthIf\_00637] [\[SWS\\_EthIf\\_00638\]](#page-40-0) [\[SWS\\_EthIf\\_00639\]](#page-40-1) [\[SWS\\_EthIf\\_00640\]](#page-40-2) [\[SWS\\_EthIf\\_00641\]](#page-41-1) [SWS\_EthIf\_00642] [SWS\_EthIf\_00643] [\[SWS\\_EthIf\\_00644\]](#page-48-2) [\[SWS\\_EthIf\\_00645\]](#page-49-1) [\[SWS\\_EthIf\\_00646\]](#page-49-2) [\[SWS\\_EthIf\\_00647\]](#page-50-1) [\[SWS\\_EthIf\\_00648\]](#page-53-2)

[\[SWS\\_EthIf\\_91139\]](#page-174-1)

4

Definition of scheduled function EthIf\_MainFunctionRx\_<PriorityProcessing

[\[SWS\\_EthIf\\_00154\]](#page-139-4) Definition of API function EthIf\_GetCurrentTime

[\[SWS\\_EthIf\\_91026\]](#page-158-2) Definition of API function EthIf\_SetRadioParams [\[SWS\\_EthIf\\_91034\]](#page-159-2) Definition of API function EthIf\_SetChanRxParams

[\[SWS\\_EthIf\\_91054\]](#page-156-2) Definition of API function EthIf\_GetBufWTxParams [\[SWS\\_EthIf\\_91107\]](#page-80-2) Definition of API function EthIf\_GetSwitchPortMode [\[SWS\\_EthIf\\_91109\]](#page-121-2) Definition of API function EthIf\_SwitchPortGetLinkState [\[SWS\\_EthIf\\_91111\]](#page-122-2) Definition of API function EthIf\_SwitchPortGetBaudRate [\[SWS\\_EthIf\\_91113\]](#page-123-4) Definition of API function EthIf\_SwitchPortGetDuplexMode [\[SWS\\_EthIf\\_91116\]](#page-124-2) Definition of API function EthIf\_SwitchPortGetRxStats

[\[SWS\\_EthIf\\_91119\]](#page-126-2) Definition of API function EthIf\_SwitchPortGetMacLearningMode [\[SWS\\_EthIf\\_91123\]](#page-129-2) Definition of API function EthIf\_ReadPortMirrorConfiguration [\[SWS\\_EthIf\\_91131\]](#page-135-2) Definition of API function EthIf\_RunPortCableDiagnostic [\[SWS\\_EthIf\\_91132\]](#page-153-2) Definition of API function EthIf\_RunCableDiagnostic

**Table B.7: Changed Specification Items in R23-11**

5

265 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

ShortName>

<span id="page-264-0"></span>**B.2.3 Deleted Specification Items in R23-11**

<span id="page-264-1"></span>**B.2.4 Added Constraints in R23-11**

**Number Heading**

[\[SWS\\_EthIf\\_-](#page-51-1) [CONSTR\\_-](#page-51-1) [00002\]](#page-51-1)

**Number Heading**

[\[SWS\\_EthIf\\_00503\]](#page-61-2) Security events for EthIf

[\[SWS\\_EthIf\\_00155\]](#page-140-3) [SWS\_EthIf\_00156] [\[SWS\\_EthIf\\_00157\]](#page-140-4) [\[SWS\\_EthIf\\_00158\]](#page-140-5) [\[SWS\\_EthIf\\_00245\]](#page-144-2) [\[SWS\\_EthIf\\_00473\]](#page-140-6) [\[SWS\\_EthIf\\_00500\]](#page-145-1)

[\[SWS\\_EthIf\\_91051\]](#page-173-4)

none

4

**Table B.8: Added Constraints in R23-11**

<span id="page-265-2"></span>**B.3 Change History of this document according to AUTOSAR Re-**

5

266 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Number Heading**

<span id="page-265-0"></span>**B.2.5 Changed Constraints in R23-11**

<span id="page-265-1"></span>**B.2.6 Deleted Constraints in R23-11**

<span id="page-265-3"></span>**B.3.1 Added Specification Items in R22-11**

**lease R22-11**

**Number Heading**

[\[SWS\\_EthIf\\_00520\]](#page-54-3) [\[SWS\\_EthIf\\_00521\]](#page-162-3) [\[SWS\\_EthIf\\_00522\]](#page-162-4) [SWS\_EthIf\_00523] [SWS\_EthIf\_00524] [SWS\_EthIf\_00525] [SWS\_EthIf\_00526] [\[SWS\\_EthIf\\_00531\]](#page-163-3) [\[SWS\\_EthIf\\_00532\]](#page-163-4) [SWS\_EthIf\_00533] [SWS\_EthIf\_00534]

[\[SWS\\_EthIf\\_-](#page-51-2) [CONSTR\\_-](#page-51-2) [00003\]](#page-51-2)

[\[SWS\\_EthIf\\_-](#page-52-0) [CONSTR\\_-](#page-52-0) [00004\]](#page-52-0)

[\[SWS\\_EthIf\\_-](#page-52-1) [CONSTR\\_-](#page-52-1) [00005\]](#page-52-1)

none

none

4

5

267 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Number Heading**

[SWS\_EthIf\_00535] [SWS\_EthIf\_00536] [\[SWS\\_EthIf\\_00541\]](#page-164-3) [\[SWS\\_EthIf\\_00542\]](#page-164-4) [SWS\_EthIf\_00543] [SWS\_EthIf\_00544] [SWS\_EthIf\_00545] [SWS\_EthIf\_00546] [SWS\_EthIf\_00547] [\[SWS\\_EthIf\\_00551\]](#page-165-3) [\[SWS\\_EthIf\\_00552\]](#page-165-4) [SWS\_EthIf\_00553] [SWS\_EthIf\_00554] [SWS\_EthIf\_00555] [SWS\_EthIf\_00556] [SWS\_EthIf\_00557] [\[SWS\\_EthIf\\_00560\]](#page-54-2) [\[SWS\\_EthIf\\_00561\]](#page-55-0) [\[SWS\\_EthIf\\_00562\]](#page-55-1) [\[SWS\\_EthIf\\_00563\]](#page-55-2) [\[SWS\\_EthIf\\_00564\]](#page-55-3) [\[SWS\\_EthIf\\_00565\]](#page-55-4) [\[SWS\\_EthIf\\_00566\]](#page-56-0) [\[SWS\\_EthIf\\_00567\]](#page-56-4) [\[SWS\\_EthIf\\_00568\]](#page-56-1) [\[SWS\\_EthIf\\_00569\]](#page-56-2) [\[SWS\\_EthIf\\_00570\]](#page-56-3) [\[SWS\\_EthIf\\_00571\]](#page-57-0) [\[SWS\\_EthIf\\_00572\]](#page-57-1) [\[SWS\\_EthIf\\_00573\]](#page-57-2) [\[SWS\\_EthIf\\_00574\]](#page-57-3) [\[SWS\\_EthIf\\_00575\]](#page-57-4) [\[SWS\\_EthIf\\_00576\]](#page-57-5) [\[SWS\\_EthIf\\_00577\]](#page-58-1) [\[SWS\\_EthIf\\_00578\]](#page-58-2) [\[SWS\\_EthIf\\_00579\]](#page-58-3) [\[SWS\\_EthIf\\_00580\]](#page-58-4) [\[SWS\\_EthIf\\_00581\]](#page-58-0) [\[SWS\\_EthIf\\_00582\]](#page-59-1)

4

5

268 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Number Heading**

[\[SWS\\_EthIf\\_00583\]](#page-59-2) [\[SWS\\_EthIf\\_00584\]](#page-59-5) [\[SWS\\_EthIf\\_91201\]](#page-162-2) [\[SWS\\_EthIf\\_91202\]](#page-163-2) [\[SWS\\_EthIf\\_91203\]](#page-164-2) [\[SWS\\_EthIf\\_91204\]](#page-165-5) [\[SWS\\_EthIf\\_91205\]](#page-103-1) [\[SWS\\_EthIf\\_91206\]](#page-97-1) [\[SWS\\_EthIf\\_91207\]](#page-108-2) [\[SWS\\_EthIf\\_91208\]](#page-102-2) [\[SWS\\_EthIf\\_91209\]](#page-111-1) [\[SWS\\_EthIf\\_91210\]](#page-110-3) [\[SWS\\_EthIf\\_91211\]](#page-94-1) [\[SWS\\_EthIf\\_91212\]](#page-112-3) [\[SWS\\_EthIf\\_91213\]](#page-95-2) [\[SWS\\_EthIf\\_91214\]](#page-107-1) [\[SWS\\_EthIf\\_91215\]](#page-91-1) [\[SWS\\_EthIf\\_91216\]](#page-100-1) [\[SWS\\_EthIf\\_91217\]](#page-92-2) [\[SWS\\_EthIf\\_91218\]](#page-92-3) [\[SWS\\_EthIf\\_91219\]](#page-90-4) [\[SWS\\_EthIf\\_91220\]](#page-93-1) [\[SWS\\_EthIf\\_91221\]](#page-95-3) [\[SWS\\_EthIf\\_91222\]](#page-96-1) [\[SWS\\_EthIf\\_91223\]](#page-98-1) [\[SWS\\_EthIf\\_91224\]](#page-99-2) [\[SWS\\_EthIf\\_91225\]](#page-99-3) [\[SWS\\_EthIf\\_91226\]](#page-101-1) [\[SWS\\_EthIf\\_91227\]](#page-102-3) [\[SWS\\_EthIf\\_91228\]](#page-104-1) [\[SWS\\_EthIf\\_91229\]](#page-105-1) [\[SWS\\_EthIf\\_91230\]](#page-106-1) [\[SWS\\_EthIf\\_91231\]](#page-108-3) [\[SWS\\_EthIf\\_91232\]](#page-109-1) [\[SWS\\_EthIf\\_91233\]](#page-110-2) [\[SWS\\_EthIf\\_91234\]](#page-171-4) [\[SWS\\_EthIf\\_91235\]](#page-172-2) [\[SWS\\_EthIf\\_91236\]](#page-112-4) [\[SWS\\_EthIf\\_91237\]](#page-113-1)

4

**Table B.9: Added Specification Items in R22-11**

5

269 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Number Heading**

**Number Heading**

<span id="page-268-0"></span>**B.3.2 Changed Specification Items in R22-11**

[\[SWS\\_EthIf\\_91238\]](#page-114-4)

[\[SWS\\_EthIf\\_00017\]](#page-61-10) [\[SWS\\_EthIf\\_00023\]](#page-64-2) [\[SWS\\_EthIf\\_00024\]](#page-83-4) [\[SWS\\_EthIf\\_00034\]](#page-68-5) [\[SWS\\_EthIf\\_00035\]](#page-30-3) [\[SWS\\_EthIf\\_00039\]](#page-68-6) [\[SWS\\_EthIf\\_00040\]](#page-69-2) [\[SWS\\_EthIf\\_00061\]](#page-69-3) [SWS\_EthIf\_00067] [SWS\_EthIf\_00068] [\[SWS\\_EthIf\\_00075\]](#page-79-3) [\[SWS\\_EthIf\\_00082\]](#page-90-5) [\[SWS\\_EthIf\\_00085\]](#page-166-1) [\[SWS\\_EthIf\\_00091\]](#page-167-7) [\[SWS\\_EthIf\\_00097\]](#page-173-5) [\[SWS\\_EthIf\\_00103\]](#page-177-4) [SWS\_EthIf\_00104] [SWS\_EthIf\_00106] [\[SWS\\_EthIf\\_00108\]](#page-181-3) [\[SWS\\_EthIf\\_00113\]](#page-174-4) [\[SWS\\_EthIf\\_00115\]](#page-49-3) [\[SWS\\_EthIf\\_00130\]](#page-26-3) [\[SWS\\_EthIf\\_00132\]](#page-70-4) [\[SWS\\_EthIf\\_00139\]](#page-70-5) [SWS\_EthIf\_00147] [\[SWS\\_EthIf\\_00149\]](#page-66-7) [\[SWS\\_EthIf\\_00154\]](#page-139-4) [\[SWS\\_EthIf\\_00160\]](#page-142-2) [\[SWS\\_EthIf\\_00166\]](#page-143-2)

[\[SWS\\_EthIf\\_-](#page-233-4) [CONSTR\\_00001\]](#page-233-4)

4

5

270 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Number Heading**

[\[SWS\\_EthIf\\_00503\]](#page-61-2) Security events for EthIf

[\[SWS\\_EthIf\\_00172\]](#page-143-3) [\[SWS\\_EthIf\\_00190\]](#page-71-3) [\[SWS\\_EthIf\\_00196\]](#page-73-2) [\[SWS\\_EthIf\\_00214\]](#page-115-3) [\[SWS\\_EthIf\\_00219\]](#page-116-2) [SWS\_EthIf\_00229] [\[SWS\\_EthIf\\_00231\]](#page-167-8) [\[SWS\\_EthIf\\_00232\]](#page-168-2) [\[SWS\\_EthIf\\_00244\]](#page-144-4) [\[SWS\\_EthIf\\_00245\]](#page-144-2) [\[SWS\\_EthIf\\_00250\]](#page-80-3) [\[SWS\\_EthIf\\_00263\]](#page-33-1) [\[SWS\\_EthIf\\_00266\]](#page-30-1) [\[SWS\\_EthIf\\_00275\]](#page-35-1) [\[SWS\\_EthIf\\_00417\]](#page-151-2) [\[SWS\\_EthIf\\_00421\]](#page-151-3) [\[SWS\\_EthIf\\_00479\]](#page-31-0) [\[SWS\\_EthIf\\_00484\]](#page-33-2) [\[SWS\\_EthIf\\_00497\]](#page-170-2) [\[SWS\\_EthIf\\_00498\]](#page-175-0)

[\[SWS\\_EthIf\\_00504\]](#page-36-0) [\[SWS\\_EthIf\\_91002\]](#page-155-3) [\[SWS\\_EthIf\\_91003\]](#page-119-2) [\[SWS\\_EthIf\\_91004\]](#page-145-2) [\[SWS\\_EthIf\\_91005\]](#page-114-5) [\[SWS\\_EthIf\\_91006\]](#page-169-2) [\[SWS\\_EthIf\\_91007\]](#page-138-2) [\[SWS\\_EthIf\\_91010\]](#page-66-8) [\[SWS\\_EthIf\\_91011\]](#page-85-3) [\[SWS\\_EthIf\\_91012\]](#page-86-1) [\[SWS\\_EthIf\\_91013\]](#page-87-1) [\[SWS\\_EthIf\\_91014\]](#page-149-1) [\[SWS\\_EthIf\\_91016\]](#page-147-2) [\[SWS\\_EthIf\\_91017\]](#page-157-2) [\[SWS\\_EthIf\\_91018\]](#page-147-3) [\[SWS\\_EthIf\\_91020\]](#page-150-2) [\[SWS\\_EthIf\\_91021\]](#page-154-2) [\[SWS\\_EthIf\\_91022\]](#page-81-3)

4

5

271 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Number Heading**

[\[SWS\\_EthIf\\_91026\]](#page-158-2) [\[SWS\\_EthIf\\_91034\]](#page-159-2) [\[SWS\\_EthIf\\_91042\]](#page-160-2) [\[SWS\\_EthIf\\_91050\]](#page-161-2) [\[SWS\\_EthIf\\_91051\]](#page-173-4) [\[SWS\\_EthIf\\_91052\]](#page-84-6) [\[SWS\\_EthIf\\_91053\]](#page-84-7) [\[SWS\\_EthIf\\_91054\]](#page-156-2) [\[SWS\\_EthIf\\_91055\]](#page-169-4) [\[SWS\\_EthIf\\_91056\]](#page-146-3) [\[SWS\\_EthIf\\_91057\]](#page-67-6) [\[SWS\\_EthIf\\_91058\]](#page-120-4) [\[SWS\\_EthIf\\_91059\]](#page-88-7) [\[SWS\\_EthIf\\_91060\]](#page-88-8) [\[SWS\\_EthIf\\_91061\]](#page-148-1) [\[SWS\\_EthIf\\_91101\]](#page-66-9) [\[SWS\\_EthIf\\_91102\]](#page-117-4) [\[SWS\\_EthIf\\_91103\]](#page-118-2) [\[SWS\\_EthIf\\_91104\]](#page-175-3) [\[SWS\\_EthIf\\_91105\]](#page-119-3) [\[SWS\\_EthIf\\_91106\]](#page-120-3) [\[SWS\\_EthIf\\_91107\]](#page-80-2) [\[SWS\\_EthIf\\_91108\]](#page-150-5) [\[SWS\\_EthIf\\_91109\]](#page-121-2) [\[SWS\\_EthIf\\_91110\]](#page-151-4) [\[SWS\\_EthIf\\_91111\]](#page-122-2) [\[SWS\\_EthIf\\_91112\]](#page-152-4) [\[SWS\\_EthIf\\_91113\]](#page-123-4) [\[SWS\\_EthIf\\_91114\]](#page-152-5) [\[SWS\\_EthIf\\_91115\]](#page-123-5) [\[SWS\\_EthIf\\_91116\]](#page-124-2) [\[SWS\\_EthIf\\_91117\]](#page-125-4) [\[SWS\\_EthIf\\_91118\]](#page-125-5) [\[SWS\\_EthIf\\_91119\]](#page-126-2) [\[SWS\\_EthIf\\_91120\]](#page-127-4) [\[SWS\\_EthIf\\_91121\]](#page-127-5) [\[SWS\\_EthIf\\_91122\]](#page-128-2) [\[SWS\\_EthIf\\_91123\]](#page-129-2) [\[SWS\\_EthIf\\_91124\]](#page-130-2)

4

**Table B.10: Changed Specification Items in R22-11**

272 of 272 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Number Heading**

<span id="page-271-0"></span>**B.3.3 Deleted Specification Items in R22-11**

<span id="page-271-1"></span>**B.3.4 Added Constraints in R22-11**

<span id="page-271-2"></span>**B.3.5 Changed Constraints in R22-11**

<span id="page-271-3"></span>**B.3.6 Deleted Constraints in R22-11**

[\[SWS\\_EthIf\\_91125\]](#page-131-4) [\[SWS\\_EthIf\\_91126\]](#page-131-5) [\[SWS\\_EthIf\\_91127\]](#page-132-2) [\[SWS\\_EthIf\\_91128\]](#page-133-2) [\[SWS\\_EthIf\\_91129\]](#page-134-4) [\[SWS\\_EthIf\\_91130\]](#page-134-5) [\[SWS\\_EthIf\\_91131\]](#page-135-2) [\[SWS\\_EthIf\\_91132\]](#page-153-2) [\[SWS\\_EthIf\\_91133\]](#page-136-2) [\[SWS\\_EthIf\\_91134\]](#page-137-5) [\[SWS\\_EthIf\\_91135\]](#page-137-4)

none

none

none

none