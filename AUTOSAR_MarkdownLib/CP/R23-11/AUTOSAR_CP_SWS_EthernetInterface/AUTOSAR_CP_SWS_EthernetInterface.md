**Document Title** Specification of Ethernet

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

**Document Identification No** 417

Interface

**Document Change History**

• New chapters for: **–** Firewall support **–** Communication

• Editorial changes

• New chapters for:

• Editorial changes

• Updates on 10BASE-T1S

items valid (no "Draft" tag)

**–** CAN-XL **–** MACSec

reporting

Concept

5

1 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

• Clarification on

MandNMhandling

• Migration from word document to LaTex

• EthenetWakeOnDataLine Specification

• Clarification on Return codes and error

• Updates on ReworkofPNCrelatedCom-

"Synchronous/Asynchronous" APIs 5

• Changed [\[SWS\\_EthIf\\_00498\]](#page-159-0) and [\[SWS\\_EthIf\\_00504\]](#page-33-0) to Valid

**–** CellularV2x (V2X for China)

4

EthIfSwitchTimeStampIndicationConfig

• Update uptraces of Security Event tables

• Introduction of Security Event reporting

EthernetWakeupOdDataline (DRAFT)

• Introduction of 10BASE-T1S (DRAFT)

• API Table for EthIf\_MainFunctionRx\_ <PriorityProcessing ShortName>

• EthSwt\_PortModeType introduced to explicitly distinguish between Port Mode

• Missing and duplicate service IDs

• Missing API of EthSwt and EthTrcv are

• "BSWDistribution" CONC\_643 added as

• Changed Document Status from Final to

• Explicite link control in Ethernet

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Improved transceiver tests (Signal

• Enhanced sequence charts (Ethernet

• Some empty pages removed

and Transceiver Mode

• Removed [SWS\_EthIf\_00248]

• Removed section

(DRAFT)

corrected

corrected

draft

published

transceiver

quality)

5

2 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

switch handling)

added in EthIf

• Introduction of

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

• Diagnostics access APIs added

• Ethernet Switch enhancements (Port

• Development Error Tracer renamed to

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

• 1000MBit Ethernet support

• Description of payload data in EthIf\_Cbk\_RxIndication adapted

• Editiorial changes

documentation

• VLAN support

case

5

3 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

• Introduction of Eth\_GeneralTypes.h

• Changes in API of EthIf\_ProvideTxBuffer

• Remove "Comercial Off The Shelf" use

• Editiorial changes

Groups)

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

• Further post-build configurable

• EthIf\_MainFunctionTx functional requirements improved (functionality

• Additional development error in EthIf\_GetVersionInfo API

• 'Instance ID' removed from Version Info (concerns EthIf\_GetVersionInfo API)

parameters

split)

4

Administration • Initial Release

4 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Adiministration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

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

[7.1 Ethernet BSW stack](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.1.1 Indexing scheme for Ethernet controller](#page-22-2) . . . . . . . . . . . . 23 [7.1.2 Indexing scheme for Ethernet switches](#page-23-0) . . . . . . . . . . . . 24 [7.1.3 Ethernet Interface main function](#page-23-1) . . . . . . . . . . . . . . . . 24 [7.1.4 Requirements](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.1.5 Configuration description](#page-24-0) . . . . . . . . . . . . . . . . . . . . 25 [7.1.6 VLAN support](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.1.7 Wake up support](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.1.8 Ethernet Switch Management support](#page-25-2) . . . . . . . . . . . . . 26 [7.1.9 Handling of maintained Ethernet hardware](#page-26-0) . . . . . . . . . . 27 [7.1.9.1 EthIfSwitchPortGroup](#page-27-0) . . . . . . . . . . . . . . . . . 28

[7.1.9.2 Switching of EthIfController and the corresponding](#page-28-0)

6 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

[7.1.9.3 Additional Ethernet switch port handling](#page-32-0) . . . . . . . 33 [7.1.10 Communication control](#page-33-1) . . . . . . . . . . . . . . . . . . . . . 34 [7.1.11 Communication](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.1.11.1 Frame-based communication](#page-34-1) . . . . . . . . . . . . . 35 [7.1.11.2 PDU-based communication](#page-34-2) . . . . . . . . . . . . . . 35 [7.1.11.3 State handling of PDUs](#page-39-0) . . . . . . . . . . . . . . . . 40 [7.1.11.4 Meta data handling](#page-40-0) . . . . . . . . . . . . . . . . . . . 41 [7.1.11.5 Ingress queue handling](#page-41-0) . . . . . . . . . . . . . . . . 42 [7.1.12 Global Time support](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . 43 [7.1.13 Wireless Ethernet Support](#page-42-1) . . . . . . . . . . . . . . . . . . . 43 [7.1.14 Cellular V2X Support](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . 44 [7.1.15 MACsec support](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.1.16 Firewall support](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . 47 [7.2 Security Events](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.3 Error Classification](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48

[Ethernet hardware](#page-28-0) . . . . . . . . . . . . . . . . . . . 29

[3.1 Input documents & related standards and norms](#page-15-1) . . . . . . . . . . . . 16 [3.2 Related specification](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[4.1 Limitations](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.2 Applicability to car domains](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . 18

**Contents**

[7.3.1 Development Errors](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . 49 [7.3.2 Runtime Errors](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.3.3 Transient Faults](#page-48-2) . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.3.4 Production Errors](#page-48-3) . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.3.5 Extended Production Errors](#page-49-0) . . . . . . . . . . . . . . . . . . . 50

[8 API specification](#page-50-0) 51

7 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

[8.1 Imported types](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [8.2 Type definitions](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.2.1 EthIf\\_ConfigType](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.2.2 EthIf\\_SwitchPortGroupIdxType](#page-52-0) . . . . . . . . . . . . . . . . . 53 [8.2.3 EthIf\\_MeasurementIdxType](#page-52-1) . . . . . . . . . . . . . . . . . . . 53 [8.2.4 EthIf\\_SignalQualityResultType](#page-52-2) . . . . . . . . . . . . . . . . . 53 [8.3 Function definitions](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.3.1 EthIf\\_Init](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.3.2 EthIf\\_SetControllerMode](#page-54-0) . . . . . . . . . . . . . . . . . . . . 55 [8.3.3 EthIf\\_GetControllerMode](#page-54-1) . . . . . . . . . . . . . . . . . . . . 55 [8.3.4 EthIf\\_CheckWakeup](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . 56 [8.3.5 EthIf\\_GetPhyWakeupReason](#page-56-0) . . . . . . . . . . . . . . . . . . 57 [8.3.6 EthIf\\_GetSwitchPortWakeupReason](#page-57-0) . . . . . . . . . . . . . . 58 [8.3.7 EthIf\\_GetPhysAddr](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . 59 [8.3.8 EthIf\\_SetPhysAddr](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . 60 [8.3.9 EthIf\\_UpdatePhysAddrFilter](#page-60-0) . . . . . . . . . . . . . . . . . . 61 [8.3.10 EthIf\\_GetPortMacAddr](#page-61-0) . . . . . . . . . . . . . . . . . . . . . 62 [8.3.11 EthIf\\_GetArlTable](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . 63 [8.3.12 EthIf\\_GetCtrlIdxList](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . 64 [8.3.13 EthIf\\_GetVlanId](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . . 64 [8.3.14 EthIf\\_GetAndResetMeasurementData](#page-64-0) . . . . . . . . . . . . . 65 [8.3.15 EthIf\\_StoreConfiguration](#page-65-0) . . . . . . . . . . . . . . . . . . . . 66 [8.3.16 EthIf\\_ResetConfiguration](#page-66-0) . . . . . . . . . . . . . . . . . . . . 67 [8.3.17 EthIf\\_GetCurrentTime](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . 68 [8.3.18 EthIf\\_GetCurrentTimeTuple](#page-68-0) . . . . . . . . . . . . . . . . . . . 69 [8.3.19 EthIf\\_SetPhcTime](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . 70 [8.3.20 EthIf\\_SetPhcCorrection](#page-70-0) . . . . . . . . . . . . . . . . . . . . . 71 [8.3.21 EthIf\\_GetPhcTime](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.3.22 EthIf\\_SetPpsSignalMode](#page-72-0) . . . . . . . . . . . . . . . . . . . . 73 [8.3.23 EthIf\\_EnableEgressTimeStamp](#page-74-0) . . . . . . . . . . . . . . . . 75 [8.3.24 EthIf\\_GetEgressTimeStamp](#page-74-1) . . . . . . . . . . . . . . . . . . 75 [8.3.25 EthIf\\_GetIngressTimeStamp](#page-75-0) . . . . . . . . . . . . . . . . . . 76 [8.3.26 EthIf\\_SwitchPortGroupRequestMode](#page-76-0) . . . . . . . . . . . . . 77 [8.3.27 EthIf\\_StartAllPorts](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.3.28 EthIf\\_SetSwitchMgmtInfo](#page-78-1) . . . . . . . . . . . . . . . . . . . . 79 [8.3.29 EthIf\\_GetRxMgmtObject](#page-79-0) . . . . . . . . . . . . . . . . . . . . 80 [8.3.30 EthIf\\_GetTxMgmtObject](#page-80-0) . . . . . . . . . . . . . . . . . . . . . 81 [8.3.31 EthIf\\_SwitchEnableTimeStamping](#page-80-1) . . . . . . . . . . . . . . . 81 [8.3.32 EthIf\\_VerifyConfig](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . 82

[8.3.33 EthIf\\_SetForwardingMode](#page-82-0) . . . . . . . . . . . . . . . . . . . 83 [8.3.34 EthIf\\_GetTrcvSignalQuality](#page-83-0) . . . . . . . . . . . . . . . . . . . 84 [8.3.35 EthIf\\_GetSwitchPortSignalQuality](#page-84-0) . . . . . . . . . . . . . . . 85 [8.3.36 EthIf\\_ClearTrcvSignalQuality](#page-85-0) . . . . . . . . . . . . . . . . . . 86 [8.3.37 EthIf\\_ClearSwitchPortSignalQuality](#page-85-1) . . . . . . . . . . . . . . 86 [8.3.38 EthIf\\_SetPhyTestMode](#page-86-0) . . . . . . . . . . . . . . . . . . . . . 87 [8.3.39 EthIf\\_SetPhyLoopbackMode](#page-87-0) . . . . . . . . . . . . . . . . . . 88 [8.3.40 EthIf\\_SetPhyTxMode](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . 89 [8.3.41 EthIf\\_GetCableDiagnosticsResult](#page-89-0) . . . . . . . . . . . . . . . 90 [8.3.42 EthIf\\_GetPhyIdentifier](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . 91 [8.3.43 EthIf\\_GetBufWRxParams](#page-91-0) . . . . . . . . . . . . . . . . . . . . 92 [8.3.44 EthIf\\_GetBufWTxParams](#page-92-0) . . . . . . . . . . . . . . . . . . . . 93 [8.3.45 EthIf\\_SetBufWTxParams](#page-93-0) . . . . . . . . . . . . . . . . . . . . 94 [8.3.46 EthIf\\_SetRadioParams](#page-94-0) . . . . . . . . . . . . . . . . . . . . . 95 [8.3.47 EthIf\\_SetChanRxParams](#page-95-0) . . . . . . . . . . . . . . . . . . . . 96 [8.3.48 EthIf\\_SetChanTxParams](#page-96-0) . . . . . . . . . . . . . . . . . . . . 97 [8.3.49 EthIf\\_GetChanRxParams](#page-97-0) . . . . . . . . . . . . . . . . . . . . 98 [8.3.50 EthIf\\_ProvideTxBuffer](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . 99 [8.3.51 EthIf\\_Transmit](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [8.3.52 EthIf\\_ImmediateTransmit](#page-101-0) . . . . . . . . . . . . . . . . . . . . 102 [8.3.53 EthIf\\_ReleaseRxBuffer](#page-101-1) . . . . . . . . . . . . . . . . . . . . . 102 [8.3.54 EthIf\\_GetVersionInfo](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . 103 [8.3.55 EthIf\\_GetSwitchPortMode](#page-103-0) . . . . . . . . . . . . . . . . . . . . 104 [8.3.56 EthIf\\_GetTransceiverMode](#page-103-1) . . . . . . . . . . . . . . . . . . . 104 [8.3.57 EthIf\\_SwitchPortGetLinkState](#page-104-0) . . . . . . . . . . . . . . . . . 105 [8.3.58 EthIf\\_TransceiverGetLinkState](#page-105-0) . . . . . . . . . . . . . . . . . 106 [8.3.59 EthIf\\_SwitchPortGetBaudRate](#page-105-1) . . . . . . . . . . . . . . . . . 106 [8.3.60 EthIf\\_TransceiverGetBaudRate](#page-106-0) . . . . . . . . . . . . . . . . . 107 [8.3.61 EthIf\\_SwitchPortGetDuplexMode](#page-107-0) . . . . . . . . . . . . . . . . 108 [8.3.62 EthIf\\_TransceiverGetDuplexMode](#page-107-1) . . . . . . . . . . . . . . . 108 [8.3.63 EthIf\\_SwitchPortGetCounterValues](#page-108-0) . . . . . . . . . . . . . . 109 [8.3.64 EthIf\\_SwitchPortGetRxStats](#page-109-0) . . . . . . . . . . . . . . . . . . 110 [8.3.65 EthIf\\_SwitchPortGetTxStats](#page-109-1) . . . . . . . . . . . . . . . . . . 110 [8.3.66 EthIf\\_SwitchPortGetTxErrorCounterValues](#page-110-0) . . . . . . . . . . 111 [8.3.67 EthIf\\_SwitchPortGetMacLearningMode](#page-110-1) . . . . . . . . . . . . 111 [8.3.68 EthIf\\_GetSwitchPortIdentifier](#page-111-0) . . . . . . . . . . . . . . . . . . 112 [8.3.69 EthIf\\_GetSwitchIdentifier](#page-112-0) . . . . . . . . . . . . . . . . . . . . 113 [8.3.70 EthIf\\_WritePortMirrorConfiguration](#page-112-1) . . . . . . . . . . . . . . . 113 [8.3.71 EthIf\\_ReadPortMirrorConfiguration](#page-113-0) . . . . . . . . . . . . . . . 114 [8.3.72 EthIf\\_DeletePortMirrorConfiguration](#page-114-0) . . . . . . . . . . . . . . 115 [8.3.73 EthIf\\_GetPortMirrorState](#page-115-0) . . . . . . . . . . . . . . . . . . . . 116 [8.3.74 EthIf\\_SetPortMirrorState](#page-115-1) . . . . . . . . . . . . . . . . . . . . 116 [8.3.75 EthIf\\_SetPortTestMode](#page-116-0) . . . . . . . . . . . . . . . . . . . . . 117 [8.3.76 EthIf\\_SetPortLoopbackMode](#page-117-0) . . . . . . . . . . . . . . . . . . 118 [8.3.77 EthIf\\_SetPortTxMode](#page-117-1) . . . . . . . . . . . . . . . . . . . . . . 118 [8.3.78 EthIf\\_GetPortCableDiagnosticsResult](#page-118-0) . . . . . . . . . . . . . 119

8 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

[8.3.79 EthIf\\_RunPortCableDiagnostic](#page-119-0) . . . . . . . . . . . . . . . . . 120 [8.3.80 EthIf\\_RunCableDiagnostic](#page-119-1) . . . . . . . . . . . . . . . . . . . 120 [8.3.81 EthIf\\_SwitchGetCfgDataRaw](#page-120-0) . . . . . . . . . . . . . . . . . . 121 [8.3.82 EthIf\\_SwitchGetCfgDataInfo](#page-121-0) . . . . . . . . . . . . . . . . . . 122 [8.3.83 EthIf\\_SwitchPortGetMaxFIFOBufferFillLevel](#page-121-1) . . . . . . . . . 122 [8.3.84 EthIf\\_TransceiverGetMacMethod](#page-122-0) . . . . . . . . . . . . . . . . 123 [8.3.85 EthIf\\_EthGetSpiStatus](#page-123-0) . . . . . . . . . . . . . . . . . . . . . 124 [8.3.86 EthIf\\_GetBufCV2xPC5RxParams](#page-124-0) . . . . . . . . . . . . . . . 125 [8.3.87 EthIf\\_GetBufCV2xPC5TxParams](#page-125-0) . . . . . . . . . . . . . . . . 126 [8.3.88 EthIf\\_SetBufCV2xPC5TxParams](#page-126-0) . . . . . . . . . . . . . . . . 127 [8.3.89 EthIf\\_GetChanCV2xPC5TxParams](#page-127-0) . . . . . . . . . . . . . . 128 [8.3.90 EthIf\\_SwitchMacSecUpdateSecY](#page-128-0) . . . . . . . . . . . . . . . 129 [8.3.91 EthIf\\_MacSecUpdateSecY](#page-129-0) . . . . . . . . . . . . . . . . . . . 130 [8.3.92 EthIf\\_SwitchMacSecUpdateSecYNotification](#page-129-1) . . . . . . . . . 130 [8.3.93 EthIf\\_MacSecUpdateSecYNotification](#page-130-0) . . . . . . . . . . . . . 131 [8.3.94 EthIf\\_SwitchMacSecInitRxSc](#page-130-1) . . . . . . . . . . . . . . . . . . 131 [8.3.95 EthIf\\_MacSecInitRxSc](#page-131-0) . . . . . . . . . . . . . . . . . . . . . . 132 [8.3.96 EthIf\\_SwitchMacSecResetRxSc](#page-132-0) . . . . . . . . . . . . . . . . 133 [8.3.97 EthIf\\_MacSecResetRxSc](#page-132-1) . . . . . . . . . . . . . . . . . . . . 133 [8.3.98 EthIf\\_SwitchMacSecAddTxSa](#page-133-0) . . . . . . . . . . . . . . . . . 134 [8.3.99 EthIf\\_MacSecAddTxSa](#page-134-0) . . . . . . . . . . . . . . . . . . . . . 135 [8.3.100 EthIf\\_SwitchMacSecAddTxSaNotification](#page-134-1) . . . . . . . . . . . 135 [8.3.101 EthIf\\_MacSecAddTxSaNotification](#page-135-0) . . . . . . . . . . . . . . . 136 [8.3.102 EthIf\\_SwitchMacSecUpdateTxSa](#page-136-0) . . . . . . . . . . . . . . . 137 [8.3.103 EthIf\\_MacSecUpdateTxSa](#page-136-1) . . . . . . . . . . . . . . . . . . . 137 [8.3.104 EthIf\\_SwitchMacSecDeleteTxSa](#page-137-0) . . . . . . . . . . . . . . . . 138 [8.3.105 EthIf\\_MacSecDeleteTxSa](#page-138-0) . . . . . . . . . . . . . . . . . . . . 139 [8.3.106 EthIf\\_SwitchMacSecAddRxSa](#page-138-1) . . . . . . . . . . . . . . . . . 139 [8.3.107 EthIf\\_MacSecAddRxSa](#page-139-0) . . . . . . . . . . . . . . . . . . . . . 140 [8.3.108 EthIf\\_SwitchMacSecAddRxSaNotification](#page-140-0) . . . . . . . . . . . 141 [8.3.109 EthIf\\_MacSecAddRxSaNotification](#page-140-1) . . . . . . . . . . . . . . . 141 [8.3.110 EthIf\\_SwitchMacSecUpdateRxSa](#page-141-0) . . . . . . . . . . . . . . . 142 [8.3.111 EthIf\\_MacSecUpdateRxSa](#page-142-0) . . . . . . . . . . . . . . . . . . . 143 [8.3.112 EthIf\\_SwitchMacSecDeleteRxSa](#page-142-1) . . . . . . . . . . . . . . . . 143 [8.3.113 EthIf\\_MacSecDeleteRxSa](#page-143-0) . . . . . . . . . . . . . . . . . . . 144 [8.3.114 EthIf\\_SwitchMacSecGetTxSaNextPn](#page-144-0) . . . . . . . . . . . . . 145 [8.3.115 EthIf\\_MacSecGetTxSaNextPn](#page-144-1) . . . . . . . . . . . . . . . . . 145 [8.3.116 EthIf\\_SwitchMacSecGetMacSecStats](#page-145-0) . . . . . . . . . . . . . 146 [8.3.117 EthIf\\_MacSecGetMacSecStats](#page-146-0) . . . . . . . . . . . . . . . . . 147 [8.3.118 EthIf\\_SwitchMacSecGetMacSecStatsNotification](#page-146-1) . . . . . . . 147 [8.3.119 EthIf\\_MacSecGetMacSecStatsNotification](#page-147-0) . . . . . . . . . . 148 [8.3.120 EthIf\\_SwitchMacSecOperational](#page-147-1) . . . . . . . . . . . . . . . . 148 [8.3.121 EthIf\\_MacSecOperational](#page-148-0) . . . . . . . . . . . . . . . . . . . . 149 [8.3.122 EthIf\\_SwitchMacSecSetControlledPortEnabled](#page-148-1) . . . . . . . . 149 [8.3.123 EthIf\\_MacSecSetControlledPortEnabled](#page-149-0) . . . . . . . . . . . 150 [8.3.124 EthIf\\_GetStreamHandleIdxStatistics](#page-150-0) . . . . . . . . . . . . . . 151

9 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

[8.3.125 EthIf\\_SetStreamHandleIdxConfiguration](#page-150-1) . . . . . . . . . . . 151 [8.4 Callback notifications](#page-151-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 152 [8.4.1 EthIf\\_RxIndication](#page-151-1) . . . . . . . . . . . . . . . . . . . . . . . . 152 [8.4.2 EthIf\\_TxConfirmation](#page-152-0) . . . . . . . . . . . . . . . . . . . . . . 153 [8.4.3 EthIf\\_CtrlModeIndication](#page-153-0) . . . . . . . . . . . . . . . . . . . . 154 [8.4.4 EthIf\\_TrcvModeIndication](#page-153-1) . . . . . . . . . . . . . . . . . . . . 154 [8.4.5 EthIf\\_SwitchPortModeIndication](#page-154-0) . . . . . . . . . . . . . . . . 155 [8.4.6 EthIf\\_SleepIndication](#page-154-1) . . . . . . . . . . . . . . . . . . . . . . 155 [8.4.7 EthIf\\_StreamHandleIdxConfiguration](#page-155-0) . . . . . . . . . . . . . 156 [8.4.8 EthIf\\_StreamHandleIdxStatistics](#page-155-1) . . . . . . . . . . . . . . . . 156 [8.5 Scheduled functions](#page-156-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 157 [8.5.1 EthIf\\_MainFunctionRx](#page-156-1) . . . . . . . . . . . . . . . . . . . . . . 157 [8.5.2 EthIf\\_MainFunctionRx\\_<PriorityProcessing ShortName>](#page-157-0) . . 158

[8.5.3 EthIf\\_MainFunctionRx\\_<IngressQueueProcessing Short-](#page-157-1)

[9 Sequence diagrams](#page-167-0) 168

[10 Configuration specification](#page-179-0) 180

10 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

[10.1 How to read this chapter](#page-179-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 180 [10.2 Containers and configuration parameters](#page-179-2) . . . . . . . . . . . . . . . . . 180 [10.2.1 EthIf](#page-187-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 188 [10.2.2 EthIfGeneral](#page-187-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 188 [10.2.3 EthIfConfigSet](#page-198-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 199 [10.2.4 EthIfController](#page-198-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 199 [10.2.5 EthIfFrameOwnerConfig](#page-202-0) . . . . . . . . . . . . . . . . . . . . . 203 [10.2.5.1 EthIfFrameOwnerPdu](#page-204-0) . . . . . . . . . . . . . . . . . 205 [10.2.6 EthIfPhysController](#page-208-0) . . . . . . . . . . . . . . . . . . . . . . . 209 [10.2.7 EthIfPhysCtrlRxMainFunctionIngressQueueProcessing](#page-211-0) . . . 212 [10.2.8 EthIfClkUnit](#page-213-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 214 [10.2.9 EthIfRxIndicationConfig](#page-214-0) . . . . . . . . . . . . . . . . . . . . . 215

[9.1 Initialization](#page-167-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 168 [9.2 Communication Initialization](#page-168-0) . . . . . . . . . . . . . . . . . . . . . . . . 169 [9.3 Switch Initialization](#page-169-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 170 [9.4 Data Transmission](#page-170-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 171 [9.5 Data Reception](#page-172-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 173 [9.6 Link State Change](#page-173-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 174 [9.7 Link State Change without Port Groups](#page-174-0) . . . . . . . . . . . . . . . . . . 175 [9.8 Link State Change with Port Groups](#page-175-0) . . . . . . . . . . . . . . . . . . . 176 [9.9 Link State Change with Port Groups and Partial Network Cluster](#page-176-0) . . . 177 [9.10 Switch Management support](#page-177-0) . . . . . . . . . . . . . . . . . . . . . . . . 178

[8.5.4 EthIf\\_MainFunctionTx](#page-158-0) . . . . . . . . . . . . . . . . . . . . . . 159 [8.5.5 EthIf\\_MainFunctionState](#page-158-1) . . . . . . . . . . . . . . . . . . . . 159 [8.6 Expected interfaces](#page-160-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 161 [8.6.1 Mandatory interfaces](#page-160-1) . . . . . . . . . . . . . . . . . . . . . . 161 [8.6.2 Optional interfaces](#page-160-2) . . . . . . . . . . . . . . . . . . . . . . . . 161 [8.6.3 Configurable interfaces](#page-164-0) . . . . . . . . . . . . . . . . . . . . . 165

[Name>](#page-157-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 158

[10.2.10 EthIfSwitch](#page-215-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 216 [10.2.11 EthIfSwitchPortGroup](#page-215-1) . . . . . . . . . . . . . . . . . . . . . . 216 [10.2.12 EthIfTransceiver](#page-217-0) . . . . . . . . . . . . . . . . . . . . . . . . . 218 [10.2.13 EthIfTrcvLinkStateChgConfig](#page-219-0) . . . . . . . . . . . . . . . . . . 220 [10.2.14 EthIfTxConfirmationConfig](#page-219-1) . . . . . . . . . . . . . . . . . . . 220 [10.2.15 EthIfSecurityEventRefs](#page-220-0) . . . . . . . . . . . . . . . . . . . . . 221 [10.3 Published Information](#page-222-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 223

[A Not applicable requirements](#page-223-0) 224

[B Change History](#page-224-0) 225

[R22-11](#page-224-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 225 [B.1.1 Added Specification Items in R22-11](#page-224-2) . . . . . . . . . . . . . . 225 [B.1.2 Changed Specification Items in R22-11](#page-226-0) . . . . . . . . . . . . 227 [B.1.3 Deleted Specification Items in R22-11](#page-230-0) . . . . . . . . . . . . . 231 [B.1.4 Added Constraints in R22-11](#page-230-1) . . . . . . . . . . . . . . . . . . 231 [B.1.5 Changed Constraints in R22-11](#page-230-2) . . . . . . . . . . . . . . . . 231 [B.1.6 Deleted Constraints in R22-11](#page-230-3) . . . . . . . . . . . . . . . . . 231

[R23-11](#page-230-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 231 [B.2.1 Added Specification Items in R23-11](#page-230-5) . . . . . . . . . . . . . . 231 [B.2.2 Changed Specification Items in R23-11](#page-232-0) . . . . . . . . . . . . 233 [B.2.3 Deleted Specification Items in R23-11](#page-233-0) . . . . . . . . . . . . . 234 [B.2.4 Added Constraints in R23-11](#page-233-1) . . . . . . . . . . . . . . . . . . 234 [B.2.5 Changed Constraints in R23-11](#page-234-0) . . . . . . . . . . . . . . . . 235 [B.2.6 Deleted Constraints in R23-11](#page-234-1) . . . . . . . . . . . . . . . . . 235

[B.1 Change History of this document according to AUTOSAR Release](#page-224-1)

[B.2 Change History of this document according to AUTOSAR Release](#page-230-4)

11 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Currently, chapter [5](#page-18-0) Dependencies to other modules does not describe the versions of

12 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

dependent modules. Thus, a version check will extend the chapter.

**Known Limitations**

<span id="page-12-0"></span>**1 Introduction and functional overview**

Basic Software module Ethernet Interface.

hardware-specific driver modules.

Communication Controller(s).c*()*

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

**Figure 1.1: Ethernet stack module overview**

13 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

the specific features and interfaces of the respective Ethernet transceiver(s).c*()*

features and interfaces of the respective Ethernet controller(s).c*()*

features and interfaces of the respective Ethernet switch(es).c*()*

Note: The Ethernet Interface is specified in a way that allows for object code delivery of the code module, following the "one-fits-all" principle, i.e. the entire configuration of the Ethernet Interface can be carried out without modifying any source code. Thus, the configuration of the Ethernet Interface can be carried out largely without detailed

14 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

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

15 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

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

AUTOSAR\_CP\_SRS\_BSWGeneral

AUTOSAR\_CP\_SRS\_Ethernet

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

16 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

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

17 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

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

18 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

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

19 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Driver [\[10\]](#page-15-11) but requires its preceding initialization and configuration.

[\[SWS\\_EthIf\\_91023\]](#page-155-2) [\[SWS\\_EthIf\\_91024\]](#page-155-3) [\[SWS\\_EthIf\\_91025\]](#page-150-2) [\[SWS\\_EthIf\\_91027\]](#page-150-3)

[\[SWS\\_EthIf\\_00581\]](#page-46-1) [\[SWS\\_EthIf\\_00582\]](#page-46-2)

[\[SWS\\_EthIf\\_00561\]](#page-44-2) [\[SWS\\_EthIf\\_00562\]](#page-44-3)

[\[SWS\\_EthIf\\_00569\]](#page-45-1) [\[SWS\\_EthIf\\_00570\]](#page-45-2)

[\[SWS\\_EthIf\\_00563\]](#page-44-4)

[\[SWS\\_EthIf\\_00571\]](#page-45-3)

[\[SWS\\_EthIf\\_00572\]](#page-45-4)

[\[SWS\\_EthIf\\_00577\]](#page-45-9)

[\[SWS\\_EthIf\\_00578\]](#page-45-10)

[\[SWS\\_EthIf\\_00304\]](#page-82-1) [\[SWS\\_EthIf\\_00306\]](#page-82-2)

<span id="page-19-0"></span>**6 Requirements Tracing**

<span id="page-19-21"></span>**[FO\_RS\_Fw\_00011]** Hardware-Accelerated Filtering Support

support

MACsec

(XPN)

solution

suites

<span id="page-19-20"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

**Requirement Description Satisfied by**

MACsec Key Agreement Protocol

Configure which Ethernet ports use

Configuration of unprotected traffic (for Software-based MACsec)

Support of Extended Packet Number

Validation function in software

List of minimal supported cipher

able to initialize variables and hardware in a separate initialization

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

MACsec Protocol support [\[SWS\\_EthIf\\_00560\]](#page-44-1)

MACsec Security Events [\[SWS\\_EthIf\\_00564\]](#page-44-5)

Support of integrity and confidentiality [\[SWS\\_EthIf\\_00565\]](#page-44-6)

MACsec EtherType [\[SWS\\_EthIf\\_00567\]](#page-44-8)

Secure Channel Identifier (SCI) [\[SWS\\_EthIf\\_00573\]](#page-45-5)

Secure Data [\[SWS\\_EthIf\\_00574\]](#page-45-6)

Integrity Check Value (ICV) [\[SWS\\_EthIf\\_00575\]](#page-45-7)

Protect function in software solution [\[SWS\\_EthIf\\_00576\]](#page-45-8)

Support of MKA Packets [\[SWS\\_EthIf\\_00583\]](#page-46-3)

Validation function for ICVs [\[SWS\\_EthIf\\_00579\]](#page-45-11)

Generation function for ICVs [\[SWS\\_EthIf\\_00580\]](#page-46-4)

5

20 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-19-19"></span>**[RS\_Ids\_00810]** Basic SW security events [\[SWS\\_EthIf\\_00502\]](#page-47-2) [\[SWS\\_EthIf\\_00503\]](#page-47-3)

MAC Security TAG [\[SWS\\_EthIf\\_00566\]](#page-44-7) [\[SWS\\_EthIf\\_00568\]](#page-45-0)

4

[\[SWS\\_EthIf\\_00999\]](#page-223-1)

[\[SWS\\_EthIf\\_00635\]](#page-73-0)

[\[SWS\\_EthIf\\_00647\]](#page-40-2)

[\[SWS\\_EthIf\\_91004\]](#page-56-3)

[\[SWS\\_EthIf\\_91061\]](#page-88-1)

[\[SWS\\_EthIf\\_91006\]](#page-154-2)

[\[SWS\\_EthIf\\_CONSTR\\_00002\]](#page-40-1) [\[SWS\\_EthIf\\_CONSTR\\_00003\]](#page-41-1)

[\[SWS\\_EthIf\\_00605\]](#page-69-1) [\[SWS\\_EthIf\\_00610\]](#page-70-1) [\[SWS\\_EthIf\\_00623\]](#page-71-1) [\[SWS\\_EthIf\\_00630\]](#page-72-1)

[\[SWS\\_EthIf\\_00600\]](#page-39-1) [\[SWS\\_EthIf\\_00637\]](#page-35-0) [\[SWS\\_EthIf\\_00638\]](#page-36-0) [\[SWS\\_EthIf\\_00639\]](#page-36-1) [\[SWS\\_EthIf\\_00640\]](#page-36-2) [\[SWS\\_EthIf\\_00641\]](#page-37-0) [\[SWS\\_EthIf\\_00642\]](#page-37-1) [\[SWS\\_EthIf\\_00643\]](#page-38-0) [\[SWS\\_EthIf\\_00644\]](#page-39-2) [\[SWS\\_EthIf\\_00645\]](#page-39-3) [\[SWS\\_EthIf\\_00646\]](#page-39-4) [\[SWS\\_EthIf\\_00647\]](#page-40-2)

[\[SWS\\_EthIf\\_00304\]](#page-82-1) [\[SWS\\_EthIf\\_00306\]](#page-82-2)

[\[SWS\\_EthIf\\_00600\]](#page-39-1) [\[SWS\\_EthIf\\_00601\]](#page-68-1) [\[SWS\\_EthIf\\_00602\]](#page-68-2) [\[SWS\\_EthIf\\_00603\]](#page-68-3) [\[SWS\\_EthIf\\_00604\]](#page-68-4) [\[SWS\\_EthIf\\_00607\]](#page-69-2) [\[SWS\\_EthIf\\_00608\]](#page-69-3) [\[SWS\\_EthIf\\_00609\]](#page-70-2) [\[SWS\\_EthIf\\_00612\]](#page-72-2) [\[SWS\\_EthIf\\_00620\]](#page-71-2) [\[SWS\\_EthIf\\_00621\]](#page-71-3) [\[SWS\\_EthIf\\_00622\]](#page-71-4) [\[SWS\\_EthIf\\_00626\]](#page-72-3) [\[SWS\\_EthIf\\_00627\]](#page-72-4) [\[SWS\\_EthIf\\_00628\]](#page-72-5) [\[SWS\\_EthIf\\_00629\]](#page-72-6) [\[SWS\\_EthIf\\_00633\]](#page-73-1) [\[SWS\\_EthIf\\_00634\]](#page-73-2) [\[SWS\\_EthIf\\_00637\]](#page-35-0) [\[SWS\\_EthIf\\_00638\]](#page-36-0) [\[SWS\\_EthIf\\_00639\]](#page-36-1) [\[SWS\\_EthIf\\_00640\]](#page-36-2) [\[SWS\\_EthIf\\_00641\]](#page-37-0) [\[SWS\\_EthIf\\_00642\]](#page-37-1) [\[SWS\\_EthIf\\_00643\]](#page-38-0) [\[SWS\\_EthIf\\_00644\]](#page-39-2) [\[SWS\\_EthIf\\_00645\]](#page-39-3) [\[SWS\\_EthIf\\_00646\]](#page-39-4)

[\[SWS\\_EthIf\\_00606\]](#page-69-4) [\[SWS\\_EthIf\\_00611\]](#page-70-3) [\[SWS\\_EthIf\\_00625\]](#page-71-5) [\[SWS\\_EthIf\\_00632\]](#page-72-7)

[\[SWS\\_EthIf\\_00245\]](#page-56-1) [\[SWS\\_EthIf\\_00500\]](#page-56-2)

[\[SWS\\_EthIf\\_00486\]](#page-57-1) [\[SWS\\_EthIf\\_00490\]](#page-58-1)

[\[SWS\\_EthIf\\_00474\]](#page-122-1) [\[SWS\\_EthIf\\_91014\]](#page-89-1) [\[SWS\\_EthIf\\_91016\]](#page-86-1) [\[SWS\\_EthIf\\_91018\]](#page-87-1) [\[SWS\\_EthIf\\_91020\]](#page-90-1) [\[SWS\\_EthIf\\_91021\]](#page-122-2)

[\[SWS\\_EthIf\\_91003\]](#page-78-2) [\[SWS\\_EthIf\\_91007\]](#page-80-2)

[\[SWS\\_EthIf\\_00497\]](#page-155-4) [\[SWS\\_EthIf\\_00499\]](#page-160-3)

**Requirement Description Satisfied by**

shall provide information about their dependency from faults, signal qualities, driver demands

component that is not required in the ECU shall be configurable at

provide an XML file that contains the

Modules shall allow the enabling/ disabling of detection and reporting of

Modules shall not return specific development error codes via the API

<span id="page-20-3"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_EthIf\\_91136\]](#page-48-4)

configuration and conditions for

execute a service offered by a BSW module in different partitions

switch on/off wake up functionality at

support access to the wake up

provide access to standardized

support switch frame management

5

21 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

indication for a received sleep

<span id="page-20-12"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components

<span id="page-20-6"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-20-2"></span>**[SRS\_BSW\_00334]** All Basic Software Modules shall

<span id="page-20-0"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-20-9"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-20-1"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-20-7"></span>**[SRS\_BSW\_00459]** It shall be possible to concurrently

<span id="page-20-4"></span>**[SRS\_Eth\_00106]** The Ethernet Transceiver Driver shall

<span id="page-20-5"></span>**[SRS\_Eth\_00107]** The Ethernet Transceiver Driver shall

reason.

<span id="page-20-10"></span>**[SRS\_Eth\_00117]** The Ethernet Transceiver Driver shall

<span id="page-20-8"></span>**[SRS\_Eth\_00125]** The Ethernet Switch Driver shall

<span id="page-20-11"></span>**[SRS\_Eth\_00156]** The Ethernet Interface shall provide

request.

pre compile time.

hardware features

meta data

pre-compile-time

development errors.

detecting an error

[\[SWS\\_EthIf\\_00264\]](#page-29-0) [\[SWS\\_EthIf\\_00266\]](#page-29-1) [\[SWS\\_EthIf\\_00478\]](#page-29-2) [\[SWS\\_EthIf\\_00479\]](#page-30-0) [\[SWS\\_EthIf\\_00480\]](#page-30-1) [\[SWS\\_EthIf\\_00481\]](#page-30-2) [\[SWS\\_EthIf\\_00482\]](#page-31-0) [\[SWS\\_EthIf\\_00483\]](#page-31-1)

[\[SWS\\_EthIf\\_00085\]](#page-151-2) [\[SWS\\_EthIf\\_91137\]](#page-101-2)

[\[SWS\\_EthIf\\_00648\]](#page-42-2) [\[SWS\\_EthIf\\_91139\]](#page-157-2) [\[SWS\\_EthIf\\_CONSTR\\_00004\]](#page-42-3) [\[SWS\\_EthIf\\_CONSTR\\_00005\]](#page-42-4)

[\[SWS\\_EthIf\\_00585\]](#page-68-5) [\[SWS\\_EthIf\\_00586\]](#page-70-4) [\[SWS\\_EthIf\\_00624\]](#page-71-6) [\[SWS\\_EthIf\\_00631\]](#page-72-8) [\[SWS\\_EthIf\\_00636\]](#page-73-3) [\[SWS\\_EthIf\\_91062\]](#page-69-5) [\[SWS\\_EthIf\\_91063\]](#page-70-5) [\[SWS\\_EthIf\\_91064\]](#page-71-7)

[\[SWS\\_EthIf\\_CONSTR\\_00003\]](#page-41-1)

[\[SWS\\_EthIf\\_91138\]](#page-102-1) [\[SWS\\_EthIf\\_CONSTR\\_00002\]](#page-40-1)

[\[SWS\\_EthIf\\_00504\]](#page-33-0)

[\[SWS\\_EthIf\\_91066\]](#page-68-6)

[\[SWS\\_EthIf\\_91065\]](#page-73-4)

4

**Table 6.1: RequirementsTracing**

22 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Requirement Description Satisfied by**

based communication

subset of ingress queues

access to PTP Physical Clocks

control of pulse per second signal

requested modes for Ethernet hardware with wake-up capability even if the requested mode has already been reached.

<span id="page-21-0"></span>**[SRS\_Eth\_00157]** The Ethernet Interface shall trigger

<span id="page-21-1"></span>**[SRS\_Eth\_00169]** Ethernet Interface upper layer PDU

<span id="page-21-3"></span>**[SRS\_Eth\_00175]** The Ethernet Interface shall support

<span id="page-21-4"></span>**[SRS\_Eth\_00176]** The Ethernet Interface shall support

generation

<span id="page-21-2"></span>**[SRS\_Eth\_00170]** Ethernet Interface scheduling a

<span id="page-22-0"></span>**7 Functional specification**

<span id="page-22-2"></span>**7.1.1 Indexing scheme for Ethernet controller**

be called as CanXLTrcv\_Yyy, otherwise EthTrcv\_Yyy.

scheme as depicted in Figure [7.2.](#page-23-3)

As part of the AUTOSAR Layered Software Architecture [\[1\]](#page-15-2), the Ethernet BSW modules also form a layered software stack. Figure [7.1](#page-22-3) depicts the basic structure of this Ethernet BSW stack. The Ethernet Interface module accesses several Ethernet controllers using the Ethernet Driver layer, which can be made up of several Ethernet

<span id="page-22-3"></span>**Figure 7.1: Basic Structure of the Enthernet BSW Stack**

In case CAN XL is used as physical medium, the configuration will contain an EthIfEth-CanXLCtrlRef instead of an EthIfEthCtrlRef and an EthIfCanXLTrcvRef instead of an EthIfEthTrcvRef. In this case, APIs denoted as <EthDrv>\_Xxx will be called as CanXL\_Xxx, otherwise as Eth\_Xxx, and likewise APIs denoted as <EthTrcv>\_Yyy will

Users of the Ethernet Interface identify Ethernet controller resources using an indexing

23 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-22-1"></span>**7.1 Ethernet BSW stack**

Drivers modules.

<span id="page-23-3"></span>**Figure 7.2: Ethernet Interface controller indexing scheme**

**[SWS\_EthIf\_00003]** dThe Ethernet Interface is using an index (EthIfCtrlIdx) to abstract the access to VLANs from the underlying communication system compromised of Eth-

Therefore the Ethernet Interface shall implement a mapping from Ethernet Interface controllers (EthIfCtrlIdx) to respective hardware ressource controllers (EthCtrlId

Since the EthIf is not concerned with the individual EthSwtPorts which belong to the individual EthSwtes there is no indexing scheme for EthSwtPorts required in the EthIf. Any BSW module which interacts with EthSwtPorts can directly refer to the ECU con-

**[SWS\_EthIf\_00224]** dThe EthIf shall dispatch all accesses by the EthIfSwitchIdx index

**[SWS\_EthIf\_00004]** dThe Ethernet Interface shall implement main functions to be used for frame transmission confirmation and frame reception in polling mode with

This chapter lists requirements that shall be fulfilled by Ethernet Interface module im-

24 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

to the respective EthSwt driver module with the EthSwtIdx valuec*()*

a calling period configurable at system configuration time.c*()*

ernet Controller and Ethernet Transceiver.

<span id="page-23-0"></span>**7.1.2 Indexing scheme for Ethernet switches**

figuration of the EthSwtPort for the indexing.

<span id="page-23-1"></span>**7.1.3 Ethernet Interface main function**

<span id="page-23-2"></span>**7.1.4 Requirements**

plementations.

+ EthTrcvId).c*()*

The Ethernet Interface module environment comprises all modules which are calling

**[SWS\_EthIf\_00005]** dThe Ethernet Interface module shall support pre-compile time,

**[SWS\_EthIf\_00006]** dThe header file EthIf.h shall include a software and specification

**[SWS\_EthIf\_00007]** dThe Ethernet Interface module shall perform a consistency check between code files and header files based on pre-process-checking the version

**[SWS\_EthIf\_00008]** dIn case development error detection is enabled for the Ethernet Interface module: The Ethernet Interface module shall check API parameters for

**[SWS\_EthIf\_00010]** dThe Ethernet Interface module shall implement the API functions specified by the Ethernet Interface SWS as real C-code functions and shall not

**[SWS\_EthIf\_00011]** dNone of the Ethernet Interface module header files shall define

**[SWS\_EthIf\_00012]** dThe Ethernet Interface module shall provide an XML file that contains the data, which is required for the SW identification (it shall contain the vendor identification, module ID and software version information), configuration and integration process. This file should describe vendor specific configuration parameters as well

**[SWS\_EthIf\_00117]** dThe MCG shall read the ECU configuration description of the Ethernet Driver and the Ethernet Interface module(s). While cluster related configuration parameters are contained in the Ethernet Interface module configuration description, Ethernet Driver related configuration data is contained in the Ethernet Driver module configuration description. The Ethernet Interface module specific configuration tool shall read both ECU module descriptions to derive the configuration data for all

**[SWS\_EthIf\_00118]** dThe MCG shall ensure the consistency of the generated config-

**[SWS\_EthIf\_00013]** dThe configuration of the Ethernet Interface module shall be configured at ECU configuration time. None of the communication parameters shall be

25 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

as it should contain recommended configuration parameter values.c*()*

Ethernet Drivers mapped to the Ethernet Interface module.c*()*

DET API functions are specified in [\[14,](#page-15-15) Specification of Default Error Tracer].

interfaces of the Ethernet Interface module.

link time and post-build time configuration.c*()*

numbers of related code files and header files.c*()*

validity and report detected errors to the DET.c*()*

implement the API as macros for object code deliveries.c*()*

version number.c*()*

global variables.c*()*

uration data.c*()*

configured at runtime.c*()*

<span id="page-24-0"></span>**7.1.5 Configuration description**

**[SWS\_EthIf\_00014]** dThe start address of post-build time configuration data shall be

An assignment of those configuration classes to configuration parameters can be found

A detailed description of all Ethernet Interface related configuration parameters can be found in chapter [10](#page-179-0) of this document. Additionally, the configuration description of the Ethernet Driver (see chapter 10 of [\[10,](#page-15-11) Specification of Ethernet Driver]) shall be

**[SWS\_EthIf\_00128]** dThe Ethernet Interface shall support Virtual Local Area Networks

**[SWS\_EthIf\_00129]** dThe Ethernet Interface shall encapsulate Virtual Local Area Networks (VLAN) into virtual controllers (Ethernet Interface controller) representing a ded-

All BSW modules above the Ethernet Interface shall interact based on those virtual

The Ethernet Driver and Transceiver deal only with real controllers and are not aware

Caveat: the virtual controller represents the untagged VLAN if no VLAN ID is set.c*()*

<span id="page-25-3"></span>**[SWS\_EthIf\_00130]** dThe Ethernet Interface shall use the buffers provided by the Ethernet Driver for VLAN support. If Can XL is used the Ethernet Interface shall use the

The Ethernet Interface supports wake up depending on the parameter EthIfWakeUp-

Note: Enabling wake-up support in EthIf makes only sense if the underlying EthTrcv

Ethernet switch management enables the possibility to control an Ethernet frame regarding an Ethernet switch port specific ingress and egress handling as well as providing a Ethernet switch port specific timestamp. This functionality is essential for other

26 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

passed during module initialization.c*()*

of the existence of virtual controllers.

buffers provided by the Can XL Driver.c*()*

<span id="page-25-2"></span>**7.1.8 Ethernet Switch Management support**

<span id="page-25-1"></span>**7.1.7 Wake up support**

supports also wake up.

evaluated for Ethernet Interface module configuration.

in chapter [10.](#page-179-0)

(VLAN).c*()*

icated VLAN.

controllers.

Support.

<span id="page-25-0"></span>**7.1.6 VLAN support**

BSW modules, in particular for EthTSyn, which requires Port specific information as-

For an introduction of the basic HW architecture and interaction, please refer to [\[10,](#page-15-11)

For more details regarding functional sequences, please refer to [\[16,](#page-15-17) Specification of

Note: Ethernet switch management API's supporting the <Upper Layer> to gather /

The Ethernet Interface handle the maintained Ethernet hardware due to its configura-

• EthIfController (representing virtual Ethernet controller to support VLANs)

At least one EthIfPhysController should be present in the configuration to interact with the Ethernet driver. EthIfController represent the connection between the physical Ethernet controller and used Ethernet hardware to communicate on and Ethernet network. This could be either an EthIfTransceiver or an EthIfSwitch or an EthIfSwitchPortGroup. If an upper layer wants to control the communication on a particular Ethernet network, it calls the corresponding EthIfController via [EthIf\\_SetControllerMode](#page-54-2). The Ethernet Interface handle a communication request, such that it takes care to forward the

For EthIfController with reference of type "link-information" to an EthIfSwitchPort-Group, the Ethernet Interface supervise the link state of all EthSwtPorts within a EthIf-SwitchPortGroup and signal the accumulated link state to the corresponding upper layer (EthSM [\[3\]](#page-15-4)). Those EthIfSwitchPortGroups are controlled via a call of [EthIf\\_-](#page-76-1) [SwitchPortGroupRequestMode](#page-76-1). This is used if EthIfSwitchPortGroups are controlled according to partial network requests. Partial network requests are forwarded to BswM and a particular rule in the BswM lead to an action to control the corresponding EthIfSwitchPortGroup. Thus the upper layer of the Ethernet Interface to control the communication is EthSM and the BswM, if EthIfSwitchPortGroup switching

27 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

sociated to a time synchronization [\[15\]](#page-15-16) or path-delay measurement frame.

modify Ethernet switch port specific communication attributes.

• EthIfPhysController (representing physical Ethernet controller)

• EthIfSwitchPortGroups (representing groups of EthSwtPorts)

<span id="page-26-0"></span>**7.1.9 Handling of maintained Ethernet hardware**

• EthIfTransceiver (representing PHYs)

request to the corresponding Ethernet hardware:

• EthIfSwitchPortGroup with reference of type "control"

• EthIfTransceiver

• EthIfSwitch

• EthIfSwitch (representation of an Ethernet switch)

Specification of Ethernet Driver].

Wireless Ethernet Driver].

tion:

is used. Independent if an EthIfController or an EthIfSwitchPortGroup are addressed for a communication request, the upper layer request the Ethernet Connection to be ACTIVE (ETH\_MODE\_ACTIVE or ETH\_MODE\_WITH\_WAKEUP\_REQUEST) or DOWN ( ETH\_MODE\_DOWN). The Ethernet Inteface requests the corresponding lower layer to switch on the corresponding Ethernet hardware for an ACITVE-request or switch off

The Ethernet Interface supports the grouping of Ethernet switch ports (EthIfSwitch-PortGroup). The request (either ACITVE or DOWN) will be handled and rated by the Ethernet Interface. The Ethernet Interface has to decide either to put the EthifSwitch-PotGroup to DOWN or ACTIVE state. ACTIVE-request for EthIfSwitchPortGroup will always overrule DOWN-request for EthIfSwitchPortGroups. If a DOWN-request for an EthIfSwitchPortGroup is ready for execution, the EthIf will check the EthSwtPorts which are referenced by the EthIfSwitchPortGroup and decide if the EthSwtPort can be set to DOWN state. If this is valid, the EthSwtPort is set to DOWN state after the configured

Note: Further requirements for switching of EthIfSwitchPortGroups are available in

The Ethernet Interface need to know the actual link state of the EthIfSwitchPortGroups. The link state for an EthIfSwitchPortGroup is computed over all link states of the Eth-SwtPorts which are referenced by the EthIfSwitchPortGroup. The execution of the computation is called "link state accumulation" and the result is called "accumulated link state". The accumulated link state of the EthIfSwitchPortGroup is the actual state of the EthIfSwitchPortGroup. The actual state of the EthIfSwitchPortGroup. The actual state of EthIfSwitchPortGroups referenced by an EthIfController is reported to the EthSM by calling EthSM\_TrcvLinkStateChg. The actual state of EthIfSwitchPort-Groups which are not referenced by any EthIfController is reported to the BswM by

<span id="page-27-1"></span>**[SWS\_EthIf\_00259]** dThe link state for an EthIfSwitchPortGroup is computed over all link states of the EthSwtPorts which are referenced by the EthIfSwitchPortGroup. Its status is ETHTRCV\_LINK\_STATE\_DOWN (link down) if one of the following conditions

• Referenced EthSwtPort with the role "host port" or the role "up link port" has link

Otherwise its accumulated link state is ETHTRCV\_LINK\_STATE\_ACTIVE (link up).c*()*

28 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

• All referenced EthSwtPort without a role have link down state

the corresponding Ethernet Hardware for a DOWN-request.

**7.1.9.1.1 Link state accumulation of EthIfSwitchPortGroup**

calling BswM\_EthIf\_PortGroupLinkStateChg.

<span id="page-27-0"></span>**7.1.9.1 EthIfSwitchPortGroup**

switch off delay timer has expired.

chapter [7.1.9.2](#page-28-0) and [8.3.26.](#page-76-0)

is met:

down state

**[SWS\_EthIf\_00260]** dIf the EthIfCtrl references a EthIfSwitch but no port group is configured, the EthIf shall indicate the link state of the host port to the EthSM by calling EthSM\_TrcvLinkStateChg for the EthIfController when the link state changes.c*()*

**[SWS\_EthIf\_00261]** dIn case a EthIfSwitchPortGroup is not connected to any EthIf-Controller, the EthIf shall indicate the accumulated link state of the EthIfSwitchPort-Group to the BswM by calling BswM\_EthIf\_PortGroupLinkStateChg for the EthIf-SwitchPortGroup when the link state changes (refer to [\[SWS\\_EthIf\\_00259\]](#page-27-1) for link

**[SWS\_EthIf\_00262]** dIn case a EthIfSwitchPortGroup is connected to a EthIfController, the EthIf shall indicate the accumulated link state of the EthIfSwitchPortGroup to the EthSM by calling EthSM\_TrcvLinkStateChg for the EthIfController when the link

<span id="page-28-0"></span>**7.1.9.2 Switching of EthIfController and the corresponding Ethernet hardware**

Switching of an EthIfController is triggered via a call of [EthIf\\_SetControllerMode](#page-54-2). Switching of an EthIfController implicitly include the switching of the corresponding Ethernet hardware (PHY, Ethernet switch, Ethernet switch port). The Ethernet Interface interact with the lower layer via asynchronous callback notification (e.g. [EthIf\\_Trcv-](#page-153-2)[ModeIndication](#page-153-2)). The chapter describe the interaction of the APIs used to switch

1. A call of the [EthIf\\_SetControllerMode](#page-54-2) causes an asynchronous indication by calling [EthIf\\_CtrlModeIndication](#page-153-3), if the mode of the referenced EthIf-

2. The requirements assume that Ethernet Controller (EthIfPhysControllerIdx) and the referenced Ethernet hardware (e.g. PHY, Ethernet Switch) are controlled independent from each other. For example, if ETH\_MODE\_ACITVE or ETH\_MODE\_- ACTIVE\_WITH\_WAKEUP\_REQUEST has been requested and Ethernet Controller Driver of the affected Ethernet Controller (EthIfPhysControllerIdx) has NOT indicated ETH\_MODE\_ACITVE yet, then those requests can be forwarded directly to the corresponding lower layers of the referenced Ethernet hardware. An imple-

• ETH\_MODE\_ACTIVE and ETH\_MODE\_DOWN are activating and de-activiating the communication capability of an Ethernet Controller, but not the control

• The implementation has to ensure, that the control capabilities via an Ethernet controller are always available, if needed by the driver modules (e.g.

3. EthIf has to ensure that a request with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_- REQUEST is not overwritten by another call of [EthIf\\_SetControllerMode](#page-54-2) with

29 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

capability of connected Ethernet hardware (e.g. MDIO).

state changes (refer to [\[SWS\\_EthIf\\_00259\]](#page-27-1) for link state accumulation).c*()*

the EthIfController and the corresponding Ethernet hardware.

mentation has to consider the following points:

PhysController has changed.

Ethernet switch driver)

state accumulation).c*()*

Note:

ETH\_MODE\_ACTIVE, if the request is deferred due to the EthIfPhysController has

<span id="page-29-3"></span>**[SWS\_EthIf\_00035]** dThe function [EthIf\\_SetControllerMode](#page-54-2) shall forward the call to function <EthDrv>\_SetControllerMode of the corresponding Ethernet Controller Driver (EthIfPhysControllerIdx) with ETH\_MODE\_ACTIVE, if mode ETH\_MODE\_- ACTIVE or ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST has been requested and the corresponding Ethernet Controller Driver (EthIfPhysControllerIdx) has NOT already

<span id="page-29-1"></span>**[SWS\_EthIf\_00266]** dIf [EthIf\\_SetControllerMode](#page-54-2) has been called for an EthIf-Controller with ETH\_MODE\_ACTIVE and this EthIfController has a reference to an EthIf-Transceiver, then EthIf shall forward the call to the following functions in the given order,

2. <EthTrcv>\_TransceiverLinkStateRequest with ETHTRCV\_LINK\_-

<span id="page-29-2"></span>**[SWS\_EthIf\_00478]** dIf [EthIf\\_SetControllerMode](#page-54-2) has been called for an EthIf-Controller with ETH\_MODE\_ACTIVE and this EthIfController has a reference to an EthIf-Switch, then EthIf shall forward the call to the following functions in the given order for all EthSwtPorts of the referenced switch if mode ETH\_MODE\_ACTIVE has been re-

2. EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_ACTIVE

<span id="page-29-0"></span>**[SWS\_EthIf\_00264]** dIf [EthIf\\_SetControllerMode](#page-54-2) has been called for an EthIf-Controller with ETH\_MODE\_ACTIVE and this EthIfController has a reference to an EthIf-SwitchPortGroup of type "control", then EthIf shall forward the call to the following functions in the given order for all EthSwtPorts of the respective EthIfSwitchPortGroup if the mode ETH\_MODE\_ACTIVE has been requested for the first EthIfSwitchPortGroup referencing the EthSwtPort and the current EthSwtPort mode is ETH\_MODE\_DOWN:

2. EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_ACTIVE

Note: EthIfController that reference EthIfSwitfhPortGroups and the reference is of type "link-information" (see [\[ECUC\\_EthIf\\_00048\]](#page-201-0)), then those EthIfSwitchPortGroups could be switched according to PNC states via a dedicatd rules in the BswM. The BswM rule can be configured via the BswMEthIfSwitchPortGroupRequestMode action. The BswM

30 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

not already indicated ETH\_MODE\_ACTIVE.

if the current mode of the EthIfTransceiver is ETH\_MODE\_DOWN:

quested and the current EthSwtPort mode is ETH\_MODE\_DOWN:

1. EthSwt\_SetSwitchPortMode with ETH\_MODE\_ACTIVE

1. EthSwt\_SetSwitchPortMode with ETH\_MODE\_ACTIVE

1. <EthTrcv>\_SetTransceiverMode with ETH\_MODE\_ACTIVE

indicated ETH\_MODE\_ACTIVE.c*()*

STATE\_ACTIVE

c*[\(SRS\\_Eth\\_00157\)](#page-21-0)*

c*[\(SRS\\_Eth\\_00157\)](#page-21-0)*

c*[\(SRS\\_Eth\\_00157\)](#page-21-0)*

call the API [EthIf\\_SwitchPortGroupRequestMode](#page-76-1) to switch the corresponding

**[SWS\_EthIf\_00272]** dIf [EthIf\\_SwitchPortGroupRequestMode](#page-76-1) has been called with ETH\_MODE\_ACTIVE, EthIf shall forward the call to the following functions in the

1. Call EthSwt\_SetSwitchPortMode with ETH\_MODE\_ACTIVE, if the current

2. Call EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_AC-

<span id="page-30-0"></span>**[SWS\_EthIf\_00479]** dEverytime [EthIf\\_SetControllerMode](#page-54-2) has been called for an EthIfController with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST and this EthIf-Controller has a reference to an EthIfTransceiver, then EthIf shall forward the call to the

1. <EthTrcv>\_SetTransceiverMode with ETH\_MODE\_ACTIVE\_WITH\_-

2. <EthTrcv>\_TransceiverLinkStateRequest with ETHTRCV\_LINK\_- STATE\_ACTIVE, only if the current state is ETHTRCV\_LINK\_STATE\_DOWN

<span id="page-30-1"></span>**[SWS\_EthIf\_00480]** dEverytime [EthIf\\_SetControllerMode](#page-54-2) has been called for an EthIfController with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST and this EthIf-Controller has a reference to an EthIfSwitch, then EthIf shall forward the call to the following functions in the given order for all EthSwtPorts of the respective EthIfSwitch-

1. EthSwt\_SetSwitchPortMode with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_RE-

2. EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_ACTIVE, if

<span id="page-30-2"></span>**[SWS\_EthIf\_00481]** dEverytime [EthIf\\_SetControllerMode](#page-54-2) has been called for an EthIfController with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST and this EthIf-Controller has a reference to an EthIfSwitchPortGroup of type "control", then EthIf shall forward the call to the following functions in the given order for all EthSwtPorts of the

1. EthSwt\_SetSwitchPortMode with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_RE-

2. EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_ACTIVE, if

31 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

given order for all EthSwtPorts of the respective EthIfSwitchPortGroup:

TIVE, if the current link state is ETHTRCV\_LINK\_STATE\_DOWN

following functions in the given order, independent of the current mode:

EthIfSwitchPortGroup.

c*()*

mode is ETH\_MODE\_DOWN.

WAKEUP\_REQUEST

PortGroup, independ of the current mode:

the current mode is ETHTRCV\_LINK\_STATE\_DOWN

respective EthIfSwitchPortGroup, independent of the current mode:

the current mode is ETHTRCV\_LINK\_STATE\_DOWN

c*[\(SRS\\_Eth\\_00157\)](#page-21-0)*

QUEST

c*[\(SRS\\_Eth\\_00157\)](#page-21-0)*

QUEST

<span id="page-31-0"></span>**[SWS\_EthIf\_00482]** dEverytime [EthIf\\_SwitchPortGroupRequestMode](#page-76-1) has been called with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST, EthIf shall forward the call for all EthSwtPorts of the respective EthIfSwitchPortGroup to the following functions in

1. EthSwt\_SetSwitchPortMode with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_RE-

2. EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_ACTIVE,

Rational for [\[SWS\\_EthIf\\_00479\]](#page-30-0), [\[SWS\\_EthIf\\_00480\]](#page-30-1), [\[SWS\\_EthIf\\_00481\]](#page-30-2) and [\[SWS\\_EthIf\\_00482\]](#page-31-0): A wake-up request has always to be forwarded to the lower layer independent of the current mode to ensure that a wake-up is triggered on the network. This could be used for e.g. communication channels where the Ethernet hardware is compliant to OA TC10 (see [\[5,](#page-15-6) OPEN Sleep/Wake-up Specification for Automotive

<span id="page-31-1"></span>**[SWS\_EthIf\_00483]** dIf [EthIf\\_SwitchPortGroupRequestMode](#page-76-1) is called with ETH\_MODE\_ACTIVE or ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST, then a running timer to delay the switch off all ports of the respective EthIfSwitchPortGroup [\(](#page-76-2)

<span id="page-31-2"></span>**[SWS\_EthIf\_00263]** dEthIf shall call the function <EthDrv>\_SetControllerMode of the corresponding Ethernet Controller Driver (EthIfPhysControllerIdx) with ETH\_- MODE\_DOWN, if [EthIf\\_SetControllerMode](#page-54-2) has been called with mode ETH\_- MODE\_DOWN for all Ethernet Interface Controller referencing the Ethernet Controller.c

• In case of VLAN support, EthIf has to store internally the state of each EthIfController in order to filter out the requests from upper layers and disable the callouts

<span id="page-31-3"></span>**[SWS\_EthIf\_00484]** dIf [EthIf\\_SetControllerMode](#page-54-2) is called for an EthIfController with ETH\_MODE\_DOWN and this EthIfController has a reference to an EthIfTransceiver, then EthIf shall forward the call to the following functions in the given order, if the current

2. <EthTrcv>\_TransceiverLinkStateRequest with ETHTRCV\_LINK\_-

32 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

the given order independent of the current EthSwtPort mode:

[PortGroupIdx](#page-76-2)) shall be canceled.c*[\(SRS\\_Eth\\_00157\)](#page-21-0)*

to upper layers when the EthIfController is disabled.

1. <EthTrcv>\_SetTransceiverMode with ETH\_MODE\_DOWN

mode of the EthIfTransceiver is ETH\_MODE\_ACTIVE:

STATE\_DOWN

only if current link state is ETHTRCV\_LINK\_STATE\_DOWN

c*[\(SRS\\_Eth\\_00157\)](#page-21-0)*

QUEST

c*[\(SRS\\_Eth\\_00157\)](#page-21-0)*

Ethernet])

*()*

c*()*

Note:

**[SWS\_EthIf\_00485]** dIf [EthIf\\_SetControllerMode](#page-54-2) is called for an EthIfController with ETH\_MODE\_DOWN and this EthIfController has a reference to an EthIfSwitch, then EthIf shall forward the call to the following functions in the given order for all EthSwt-

1. EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_DOWN

**[SWS\_EthIf\_00265]** dIf [EthIf\\_SetControllerMode](#page-54-2) is called for an EthIfController with ETH\_MODE\_DOWN and this EthIfController has a reference to an EthIfSwitchPort-Group of type "control", then EthIf shall forward the call to the following functions in the given order for all EthSwtPorts of the respective EthIf\_SwitchPortGroup, but only for those EthSwtPorts where all referencing EthIfSwitchPortGroups has been requested with ETH\_MODE\_DOWN and the current mode of the EthSwtPort is ETH\_MODE\_ACTIVE:

1. EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_DOWN

Rationale: In case the respective EthIfController has no reference to an EthIf\_SwitchPortGroup or the reference is of type "link information" the requested modes are not forwarded. This EthIf\_SwitchPortGroups will be requested by an up-

The following additional Ethernet switch port handling has been introduced to support a use case for a passive wake up of an ECU where all Ethernet switch ports of the corresponding Ethernet switches shall be switched on immediately. E.g. after a wakeup occurred. Afterwards it is checked if a PN request is received via NM frames within EthIfPortStartupActiveTime. If a PN request is received, then the corresponding EthIfSwitchPortGroups are requested with ETH\_MODE\_ACTIVE and corresponding Ethernet switch ports stay active. All Ethernet switch ports where the corresponding EthIfSwitchPortGroups are not requested (due to no according PN request received

<span id="page-32-1"></span>**[SWS\_EthIf\_00275]** dIf [EthIf\\_StartAllPorts](#page-78-3) has been called, then EthIf shall forward the call to the following functions in the given order to all EthSwtPorts of all con-

1. Call EthSwt\_SetSwitchPortMode with ETH\_MODE\_ACTIVE, if the current

2. Call EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_AC-

33 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

TIVE, if the current link state is ETHTRCV\_LINK\_STATE\_DOWN

per layer (e.g. BswM) with API [EthIf\\_SwitchPortGroupRequestMode](#page-76-1).

Ports, where the current mode of the EthSwtPort is ETH\_MODE\_ACTIVE:

2. EthSwt\_SetSwitchPortMode with ETH\_MODE\_DOWN

2. EthSwt\_SetSwitchPortMode with ETH\_MODE\_DOWN

<span id="page-32-0"></span>**7.1.9.3 Additional Ethernet switch port handling**

within EthIfPortStartupActiveTime) are switched off.

figured EthIfSwitches:

mode is ETH\_MODE\_DOWN.

c*()*

c*()*

and start a timer with EthIfPortStartupActiveTime for all these ports.c*()*

PortStartupActiveTime by calling the following functions in the given order:

2. EthSwt\_SetSwitchPortMode with ETH\_MODE\_DOWN

ing an EthIfSwitch are available in chapter [7.1.9.2.](#page-28-0)

PNC information are received and the requested PNCs are activated.

c*()*

Note:

starting a PNC.

<span id="page-33-1"></span>**7.1.10 Communication control**

with E\_NOT\_OK.c*[\(SRS\\_Eth\\_00157\)](#page-21-0)*

1. EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_DOWN

Rational: Delaying with EthIfPortStartTime is needed to ensure that NM messages with

1. [EthIf\\_StartAllPorts](#page-78-3) could be called in context of BswM\_EcuM\_Current-Wakeup. After a wakeup occurred on the wakeup line, all EthIfSwitchPortgroups shall be activated to enable communication stack to receive NM messages (PNC information). With this it is possible to start the EthIfSwitchPortGroups without

2. Further requirements for switching of EthSwtPorts, if an EthIfController referenc-

The Ethernet Interface has to provide a kind of communication control to support the so-called "silent communication". Silent communication is used for mode management to support a communication mode where the transmission path for a particular EthIfController is disabled, while the reception path is still enabled (see COMM\_SILENT\_COMMUNICATION). Disabling of the transmission path is exclusively introduced in the Ethernet Interface and has no impact on the used Ethernet hardware.

<span id="page-33-0"></span>**[SWS\_EthIf\_00504]** dIf [EthIf\\_SetControllerMode](#page-54-2) is called for an EthIfController with ETH\_MODE\_ACTIVE\_TX\_OFFLINE and the latest accepted controller mode for this EthIfController is ETH\_MODE\_ACTIVE or ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_- REQUEST, then ETH\_MODE\_TX\_OFFLINE shall be stored as current controller mode. Otherwise the requested controller mode shall be rejected and function shall return

Note: The transmission related APIs (see [\[SWS\\_EthIf\\_00075\]](#page-100-1) and [\[SWS\\_EthIf\\_00067\]](#page-98-1)) will only forward transmission requests, if the stored communication mode is ETH\_MODE\_ACTIVE or ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST.

34 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**[SWS\_EthIf\_00276]** dAfter [EthIf\\_StartAllPorts](#page-78-3) has been called, EthIf shall deactivate all those ports activated due to [EthIf\\_StartAllPorts](#page-78-3) (see [\[SWS\\_EthIf\\_00275\]](#page-32-1)) which are not requested with ETH\_MODE\_ACTIVE within EthIf-

The Ethernet Interface support two approaches to transfer data from the lower layer the upper layer and vice versa. The first is a frame-based and the second is a PDU-based

The frame-based communication approach interchanges frame-specific information

1. Upper layer call [EthIf\\_ProvideTxBuffer](#page-98-2) to request an egress buffer at the Ethernet driver according the given priority. After return, the upper layer copy

2. Upper layer call [EthIf\\_Transmit](#page-100-2) to request the Ethernet driver to transmit the

Specification for transmission can be found in [subsection](#page-100-0) [8.3.51](#page-100-0) and [subsection](#page-98-0) [8.3.50](#page-98-0)

For reception the [EthIf\\_RxIndication](#page-151-3) is used and forwarded to the configured upper layer via the upper layer provided RxIndication API (e.g. TcpIp\_RxIndication).

In both cases the EthIf module act as path-through module. This approach is used to

The PDU-based approach interchanges frame-specific information via specific PDUs. The APIs carries PduId and PduInfoPtr. PduId identifies the according PDU. PduInfoPtr contains SduDataPtr, which addresses the location of buffer where data is provided and SduDataLength which denotes the length of the provided data. Optionally, meta data can be used to transfer additional frame specific information (see

Note: The EthIf module interchange PDUs with the upper layers (e.g. [\[17,](#page-15-18) SWS

For frame-based communication it is sufficient to configure [EthIfFrameOwnerCon](#page-202-1)[fig](#page-202-1)s, where each owner is assigned to a [EthIfFrameType](#page-202-2). [EthIfFrameType](#page-202-2) denote a specific type of frame (e.g. 0x22F01 (AVTP EtherType)). The neighboring parameter [EthIfOwner](#page-203-0) defines the RxIndication functions. The EthIf module provide the possibility to configure additionally [EthIfFrameOwnerPdu](#page-205-0)s to denote PDU-based communication. One [EthIfFrameOwnerPdu](#page-205-0) could aggregate multiple [EthIfFrameOwnerPduPoolEntry](#page-207-0)s. Multiple [EthIfFrameOwnerPduPoolEntry](#page-207-0)s [EthIfFrameOwnerPdu](#page-205-0) form a so-called "PDU-pool". A [EthIfFrameOwnerPdu](#page-205-0)

35 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

serve [\[2,](#page-15-3) SWS TcpIp module] and [\[15,](#page-15-16) SWS TimeSyncOverEthernet module].

with specific API parameters. For transmission a two-way API call is used :

<span id="page-34-0"></span>**7.1.11 Communication**

communication approach.

<span id="page-34-1"></span>**7.1.11.1 Frame-based communication**

data to the provided buffer

content of the egress buffer

<span id="page-34-2"></span>**7.1.11.2 PDU-based communication**

[subsubsection](#page-40-0) [7.1.11.4\)](#page-40-0)

Specification for reception can be found in [subsection](#page-151-1) [8.4.1.](#page-151-1)

IEEE1722Tp module]) via the [\[18,](#page-16-1) SWS L-SDU router module].

could either have [EthIfFrameOwnerPduDirection](#page-205-1) set to [RX](#page-205-2) or [TX](#page-206-0). [RX](#page-205-2) define the communication direction from the EthIf module to the upper layer. [TX](#page-206-0) define the com-

If EthIf is indicated via a call of [EthIf\\_RxIndication](#page-151-3) to receive an Ethernet frame, then EthIf need to check if the frame type of the received Ethernet frame matches to one or multiple [EthIfFrameType](#page-202-2) of the config. If the matches have [EthIfFrame-](#page-205-0)[OwnerPdu](#page-205-0)s configured, then EthIf has to search for an available [EthIfFrameOwn](#page-207-0)[erPduPoolEntry](#page-207-0), and if one [EthIfFrameOwnerPduPoolEntry](#page-207-0) is available, then this [EthIfFrameOwnerPduPoolEntry](#page-207-0) is used to perform the receive processing. The reception is indicated and forwarded to the destination upper layer. The destination upper layer receive an indication. The destination upper layer perform an reception processing. Optionally, if the reception processing is finalized, the upper layer could explicitly indicate to release [EthIfFrameOwnerPduPoolEntry](#page-207-0) with a call of [EthIf\\_ReleaseRxBuffer](#page-101-3). This behaviour is configurable and used to support hardware supported data transfer (e.g. via DMA) from the lower layer buffers to the upper layers destination receive buffer. As long as the asynchronous data transfer is not finalized, the EthCtrlConfigInressQueue element is locked, and consequently also the used [EthIfFrameOwnerPduPoolEntry](#page-207-0). For further receptions another [EthIfFrameOwnerPduPoolEntry](#page-207-0) of the corresponding PDU-pool has to be used. A call of [EthIf\\_ReleaseRxBuffer](#page-101-3) is only expected by the EthIf, if a global PDU is configured with KeepLocalPduBuffer set to TRUE. KeepLocalPduBuffer set to TRUE indicate, that the destination upper layer may trigger a hardware supported data transfer. Therefore the EthCtrlConfigInressQueue element need to be locked until the upper layer indicate to release EthCtrlConfigInressQueue element. If a global PDU is configured with KeepLocalPduBuffer set to FALSE, the EthIf module

call directly Eth\_ReleaseRxBuffer after the RxIndication function call returns.

cific API parameter via [EthIf\\_RxIndication](#page-151-3).

[EthIfFrameOwnerConfig](#page-202-1)

condition are true:

figured

Please note: since the Eth driver is not PDU-aware, the Eth driver provide frame spe-

<span id="page-35-0"></span>**[SWS\_EthIf\_00637]**{DRAFT} dIf [EthIf\\_RxIndication](#page-151-3) is called and the following

• the given [FrameType](#page-151-4) match to [EthIfFrameType](#page-202-2) of a configured

• the matching [EthIfFrameOwnerConfig](#page-202-1) has an [EthIfFrameOwnerPdu](#page-205-0) con-

• this [EthIfFrameOwnerPdu](#page-205-0) has at least one [EthIfFrameOwnerPduPoolEn-](#page-207-0)

36 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

[try](#page-207-0) configured with [EthIfFrameOwnerPduDirection](#page-205-1) set to [RX](#page-205-2)

• this [EthIfFrameOwnerPduPoolEntry](#page-207-0) is in state [PDU\\_AVAILABLE](#page-51-2)

munication direction from the upper layer to the EthIf module.

**Reception**

• the VLAN-ID of the given Ethernet frame match to the referenced [EthIfCon-](#page-198-2)

then the EthIf shall perform the following action. Otherwise EthIf shall abort processing

• set the RxPduId to the PDU-ID of the PDU, which is referenced by the

• transfer the given [DataPtr](#page-151-5) and [DataLen](#page-151-6) to the PduInfoPtr of the used

• if MetaDataItem TIMETUPLE\_TYPE\_PTR is configured at the used PDU, which

**–** produce MetaDataItem TIMETUPLE\_TYPE\_PTR and transfer the given [IngressTimeTuplePtr](#page-151-7) to the producedMetaDataItem TIMETUPLE\_-

**–** add a pointer of the produced MetaDataItem to the PduInfoPtr of the

• store a mapping of the given [RxHandleId](#page-151-8) with the PDU-ID of the used

• call LSduR\_EthIfRxIndication with created PduInfoPtr and RxPduId of

<span id="page-36-0"></span>**[SWS\_EthIf\_00638]**{DRAFT} dIf a reception indication processing is aborted, then EthIf shall call Eth\_ReleaseRxBuffer with the given RxHandleId.c*[\(SRS\\_BSW\\_-](#page-20-0)*

<span id="page-36-1"></span>**[SWS\_EthIf\_00639]**{DRAFT} dIf LSduR\_EthIfRxIndication returns and the used PDU-ID refer to a global PDU which has KeepLocalPduBuffer set to FALSE, then

• set the affected [EthIfFrameOwnerPduPoolEntry](#page-207-0) to state [PDU\\_AVAILABLE](#page-51-2)

• remove the mapping between the [RxHandleId](#page-151-8) and the PDU-ID of the used

• call Eth\_ReleaseRxBuffer with RxHandleId mapped to the given [RxPduId](#page-102-2)

<span id="page-36-2"></span>**[SWS\_EthIf\_00640]**{DRAFT} dIf LSduR\_EthIfRxIndication returns and the used PDU-ID refer to a global PDU which has KeepLocalPduBuffer set to TRUE, then [t](#page-101-3)he EthIf shall keep the local buffer and the state of the used PDU, until [EthIf\\_-](#page-101-3)

37 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

is referenced by the [EthIfFrameOwnerPduPoolEntry](#page-207-0):

used [EthIfFrameOwnerPduPoolEntry](#page-207-0)

• set the [EthIfFrameOwnerPduPoolEntry](#page-207-0) to state [PDU\\_IN\\_USE](#page-51-3)

[troller](#page-198-2)

of the reception indication:

TYPE\_PTR

[EthIfFrameOwnerPduPoolEntry](#page-207-0)

[EthIfFrameOwnerPduPoolEntry](#page-207-0)

[EthIfFrameOwnerPduPoolEntry](#page-207-0)

c*[\(SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386\)](#page-20-1)*

the EthIf shall perform the following actions:

• release the local buffer produced for this PDU

[EthIfFrameOwnerPduPoolEntry](#page-207-0)

c*[\(SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386\)](#page-20-1)*

*[00350,](#page-20-0) [SRS\\_BSW\\_00386\)](#page-20-1)*

the used [EthIfFrameOwnerPduPoolEntry](#page-207-0)

[ReleaseRxBuffer](#page-101-3) for the used PDU-ID is called.c*[\(SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_-](#page-20-1)*

<span id="page-37-0"></span>**[SWS\_EthIf\_00641]**{DRAFT} dIf [EthIf\\_ReleaseRxBuffer](#page-101-3) is called and the follow-

then the EthIf shall perform the following actions. Otherwise the function shall return

• set the affected [EthIfFrameOwnerPduPoolEntry](#page-207-0) to state [PDU\\_AVAILABLE](#page-51-2)

• remove the mapping between the [RxHandleId](#page-151-8) and the PDU-ID of the used

• call Eth\_ReleaseRxBuffer with RxHandleId mapped to the given [RxPduId](#page-102-2)

If EthIf is requested via a call of [EthIf\\_ImmediateTransmit](#page-101-4) to transmit data, the EthIf need to check if given [TxPduId](#page-101-5) is available and ,if so, transform the given PduInfoPtr together with the given meta data to a frame-based API call of Eth\_ImmediateTransmit. A call of [EthIf\\_TxConfirmation](#page-152-1) would release the [EthIfFrame-](#page-207-0)[OwnerPduPoolEntry](#page-207-0) with [TxPduId](#page-101-5) and forward the confirmation to the upper layer.

<span id="page-37-1"></span>**[SWS\_EthIf\_00642]**{DRAFT} dIf [EthIf\\_ImmediateTransmit](#page-101-4) is called and the fol-

• the given [TxPduId](#page-101-5) match to a [EthIfFrameOwnerPduId](#page-207-1) aggregated by a [EthIfFrameOwnerPduPoolEntry](#page-207-0) of a configured [EthIfFrameOwnerPdu](#page-205-0)

• this [EthIfFrameOwnerPduPoolEntry](#page-207-0) belongs to an [EthIfFrameOwnerPdu](#page-205-0)

• the referenced PDU of the matching [EthIfFrameOwnerPduId](#page-207-1) is in state [PDU\\_-](#page-51-2)

• set the CtrlIdx parameter to the corresponding physical EthCtrl which belongs

then the EthIf shall perform the following actions as preparation for a call of Eth\_-

38 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

ImmediateTransmit. Otherwise the function shall return with E\_NOT\_OK:

with [EthIfFrameOwnerPduDirection](#page-205-1) set to [TX](#page-206-0)

to the referencing [EthIfController](#page-198-2)

• the [EthIfFrameOwnerPduPoolEntry](#page-207-0) is in state [PDU\\_IN\\_USE](#page-51-3)

• release the local buffer produced for this PDU

[EthIfFrameOwnerPduPoolEntry](#page-207-0)

c*[\(SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386\)](#page-20-1)*

• the given PduId refer to a PDU-ID, where a mapping is stored to a corresponding

*[00386\)](#page-20-1)*

ing conditions are true:

[RxHandleId](#page-151-8)

with E\_NOT\_OK:

**Transmission**

lowing conditions are true:

[AVAILABLE](#page-51-2)

• set the TxHandleId parameter to the matching [EthIfFrameOwnerPduId](#page-207-1) of

• set priority to configured value of [EthIfFrameOwnerTxPriority](#page-206-1) of the [EthIfFrameOwnerPdu](#page-205-0) which aggregates the used [EthIfFrameOwner-](#page-207-0)

• create a list-element-struct of type ListElemStructType according to [\[SWS\\_EthIf\\_00643\]](#page-38-0) and set the HeaderListPtr parameter to the address of

• set the PayloadPtr to the SduDataPtr given with the received PduInfoPtr and the PayloadLength to the SduDataLength given with the received

• call Eth\_ImmediateTransmit with CtrlIdx, TxHandleId, priority, HeaderListPtr, PayloadPtr and PayloadLength set to values as de-

<span id="page-38-0"></span>**[SWS\_EthIf\_00643]**{DRAFT} dIf EthIf has to create a list-element-struct of type ListElemStructType due to a immediate transmission request and the given [TxP](#page-101-5)[duId](#page-101-5) match to [EthIfFrameOwnerPduId](#page-207-1) which reference a PDU that has Meta-DataItemType ETHERNET\_MAC\_64 configured, then EthIf shall consider the follow-

• consume destination MAC address from the MetaDataItem ETHERNET\_MAC\_-

• derive the source MAC address from the EthCtrl which corresponds to the [EthIfPhysController](#page-208-1) that is referenced by the according [EthIfFrameOwn-](#page-205-0)

• use the [EthIfFrameType](#page-202-2) of the [EthIfFrameOwnerConfig](#page-202-1) which aggregates the [EthIfFrameOwnerPdu](#page-205-0) that refers to the used [EthIfFrameOwner-](#page-207-0)

• derive the VLAN-ID of the [EthIfController](#page-198-2) which is referenced by the [EthIfFrameOwnerPdu](#page-205-0) of the used [EthIfFrameOwnerPduPoolEntry](#page-207-0)

• use the configured priority value of [EthIfFrameOwnerTxPriority](#page-206-1) of [EthIfFrameOwnerPdu](#page-205-0) which aggregates the used [EthIfFrameOwner-](#page-207-0)

• create an Ethernet header according the [\[19,](#page-16-2) IEEE 802.3 Std 2022] ( Dst-MacAdr;SrcMacAdr;QTag;EtherType) and use the pointer to the constructed header for DataPtr and length of the Ethernet header for DataLength of the

• If the referenced PDU has MetaDataItemType LISTELEM\_PTR configured, then consume the HeaderListPtr from MetaDataItem LISTELEM\_PTR and

39 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

ing points to create a list-element-struct of type ListElemStructType:

the used [EthIfFrameOwnerPduPoolEntry](#page-207-0)

[PduPoolEntry](#page-207-0)

PduInfoPtr

64

[erPdu](#page-205-0)

[PduPoolEntry](#page-207-0)

[PduPoolEntry](#page-207-0)

create a list-element-struct

the created list-element-struct

scribed by the previous steps

c*[\(SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386\)](#page-20-1)*

set NextListElemPtr of the created list-element-struct to the address of the consumed HeaderListPtr. Otherwise set NextListElemPtr of the created

<span id="page-39-1"></span>**[SWS\_EthIf\_00600]**{DRAFT} dIf Eth\_ImmediateTransmit returns with E\_OK and the used PDU-ID refer to a global PDU which has KeepLocalPduBuffer set to TRUE, then the EthIf shall keep the local buffer and the state of the used PDU, until [EthIf\\_-](#page-152-1) [TxConfirmation](#page-152-1) for the used PDU-ID is called. In all other cases, where EthIf calls Eth\_ImmediateTransmit, the buffer for local produced data of the affected PDU

<span id="page-39-2"></span>**[SWS\_EthIf\_00644]**{DRAFT} dIf [EthIf\\_TxConfirmation](#page-152-1) is called and the following

(given in previous call of Eth\_ImmediateTransmit as TxHandleId)

• the affected [EthIfFrameOwnerPduPoolEntry](#page-207-0) is in state [PDU\\_IN\\_USE](#page-51-3)

then the EthIf shall perform the following action, otherwise abort transmission process-

• set the affected PDU of [EthIfFrameOwnerPduPoolEntry](#page-207-0) to state [PDU\\_-](#page-51-2)

• call LSduR\_EthIfTxConfirmation with TxPduId set to PDU-ID referenced

The EthIf module has to maintain the usage-state of PDUs from the according PDU-

Note: The definition of [PDU\\_IN\\_USE](#page-51-3) or [PDU\\_AVAILABLE](#page-51-2) represents only the functional behavior, but not the implementation, since the state of a PDU is kept locally and is not propagated to other modules. Therefore, no type definition for the PDU state is

<span id="page-39-3"></span>**[SWS\_EthIf\_00645]**{DRAFT} dThe EthIf module shall maintain for each PDU of all configured [EthIfFrameOwnerPduPoolEntry](#page-207-0)s two states: state [PDU\\_AVAILABLE](#page-51-2)

<span id="page-39-4"></span>**[SWS\_EthIf\_00646]**{DRAFT} dIf the EthIf module is requested to transmit data or is indicated to receive data, or if transmission confirmation or release reception buffer is indicated, then the EthIf module shall check the state of the PDU according the given

40 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

pool. Therefore PDUs have two states [PDU\\_IN\\_USE](#page-51-3) or [PDU\\_AVAILABLE](#page-51-2).

and state [PDU\\_IN\\_USE](#page-51-3)c*[\(SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386\)](#page-20-1)*

• the given [BufIdx](#page-152-2) and [CtrlIdx](#page-152-3) refer to a [EthIfFrameOwnerPduPoolEntry](#page-207-0)

list-element-struct to NUL\_PTR.

c*[\(SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386\)](#page-20-1)*

conditions are true:

ing and return:

specified.

PDU-ID:

[AVAILABLE](#page-51-2)

shall be released.c*[\(SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386\)](#page-20-1)*

[EthIfFrameOwnerPduPoolEntry](#page-207-0)

c*[\(SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386\)](#page-20-1)*

<span id="page-39-0"></span>**7.1.11.3 State handling of PDUs**

• If the PDU of the given PDU-ID is in state [PDU\\_AVAILABLE](#page-51-2) and requested to be transmitted or indicated to be received, then the EthIf module shall set the state of this PDU to [PDU\\_IN\\_USE](#page-51-3). Otherwise the EthIf module shall abort further handling, report a runtime error [ETHIF\\_E\\_PDU\\_STATE\\_TRANSITION\\_FAILED](#page-48-5)

• If the PDU of the given PDU-ID is in state [PDU\\_IN\\_USE](#page-51-3) and transmission confirmation or release reception buffer is indicated, then the EthIf module shall set the state of this PDU to [PDU\\_AVAILABLE](#page-51-2). Otherwise the EthIf module shall abort further handling, report an runtime error [ETHIF\\_E\\_PDU\\_STATE\\_TRANSITION\\_-](#page-48-5)

<span id="page-40-2"></span>**[SWS\_EthIf\_00647]**{DRAFT} dIf the EthIf module is requested to transmit data and the function call Eth\_ImmediateTransmit returns with E\_NOT\_OK, then the IEEE1722Tp module shall set the state of the affected PDU to [PDU\\_AVAILABLE](#page-51-2).c

The EthIf module uses meta data as specified in [\[6,](#page-15-7) CP-SWS-BSWGeneral]. Meta data are addressed with the MetaDataPtr, which is part of the PduInfoPtr. Basically, the EthIf module act as intermediate layer to transfer provided (frame-based) data from the Ethernet driver to the upper layer as PDUs, and to transfer PDUs from the upper layer communication stack to Ethernet driver as frame-related API call. In both directions the EthIf module need to translate between the frame-based approach and the PDUbased approach and vice versa. The following communication scenarios have to be

• UpperLayer-To-LowerLayer-TxData: upper layer (e.g. IEEE1722Tp) data trans-

• LowerLayer-To-UpperLayer-RxData: EthIf reception indication of Ethernet frame, transformation of data PDU-based approach and forwarding of data to upper layer

This sub chapter describe the expected meta data types, which are produces or con-

<span id="page-40-1"></span>**[SWS\_EthIf\_CONSTR\_00002]**{DRAFT} dA PDU which refer to an [EthIfFrameOwn](#page-205-0)[erPdu](#page-205-0) where the [EthIfFrameOwnerPduDirection](#page-205-1) is set to [RX](#page-205-2), shall have no other

41 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

and, if possible return with E\_NOT\_OK.

[FAILED](#page-48-5) and return.

<span id="page-40-0"></span>**7.1.11.4 Meta data handling**

considered:

c*[\(SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386\)](#page-20-1)*

*[\(SRS\\_BSW\\_00350,](#page-20-0) [SRS\\_BSW\\_00386\)](#page-20-1)*

mission via the LSduR module to EthIf

MetaDataItem of MetaDataItemType configured than:

(e.g. IEEE1722Tp) via LSduR

**7.1.11.4.1 Meta data types**

• TIMETUPLE\_TYPE\_PTR

sumed by EthIf.

c*[\(SRS\\_Eth\\_00169,](#page-21-1) [SRS\\_BSW\\_00334\)](#page-20-2)*

• ETHERNET\_MAC\_64

• LISTELEM\_PTR

approaches:

ingress queue:

• TIMETUPLE\_TYPE\_PTR

c*[\(SRS\\_Eth\\_00169,](#page-21-1) [SRS\\_BSW\\_00334\)](#page-20-2)*

<span id="page-41-0"></span>**7.1.11.5 Ingress queue handling**

cessing ShortName>)

an CDD or mapped to an Os task)

MetaDataItem of MetaDataItemType configured than:

and the remaing ingress queues in polling mode

<span id="page-41-1"></span>**[SWS\_EthIf\_CONSTR\_00003]**{DRAFT} dA PDU which refer to an [EthIfFrameOwn](#page-205-0)[erPdu](#page-205-0) where the [EthIfFrameOwnerPduDirection](#page-205-1) is set to [TX](#page-206-0), shall have no other

The Ethernet interface module support different approaches for ingress queue handling. Ingress queue handlng higly depends on the configured ingress queue processing in context of the Ethernet driver. The Ethernet driver support the following

• all ingress queues of an specific Ethernet controller are handled in interrupt mode

• all ingress queues of an specific Ethernet controller are handled in polling mode

• specific ingress queue of an specific Ethernet controller handled in interrupt mode

The polling mode need to destinguish which function is reponsible for polling a specific

1. If an [EthIfPhysController](#page-208-1) reference multiple ingress queues via EthIfPhysCtrlRxMainFunctionIngressProcessing, then the referenced queues handled in a specific EthIf\_MainFunctionRx\_<IngressQueuePro-

2. If the corresponding EthController of an [EthIfPhysController](#page-208-1) have ingress queues configured with an EthCtrlConfigIngressQueueHandlerFunction, then this ingress queue is handled within an specific ingress queue handler function. The scheduling of this function is integration specific (e.g. scheduled by

3. All ingress queues which have no specific ingress queue handler function config-

The Ethernet driver support to handle specific ingress queues in interrput mode A [EthIfPhysController](#page-208-1)could configure multiple Rx mainfunctions to handle specific ingress queues by using EthIfPhysCtrlRxMainFunctionIngressProcessing. A EthIfPhysCtrlRxMainFunctionIngressProcessing could reference one ingress queue via EthIfCanXLCtrlRxIngressFifoRef or EthIfPhysCtrl-RxIngressQueueRef. Along with this reference a specific main function is gener-

42 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

ured, are handled in the context of the [EthIf\\_MainFunctionRx](#page-156-2)

ated (see EthIf\_MainFunctionRx\_<IngressQueueProcessing ShortName>),

<span id="page-42-3"></span>**[SWS\_EthIf\_CONSTR\_00004]**{DRAFT} dIf a [EthIfPhysController](#page-208-1) have EthIf-PhysCtrlRxMainFunctionIngressProcessing configured and reference ingress queues via EthIfPhysCtrlRxIngressQueueRef or EthIfCanXLCtrl-RxIngressFifoRef, then the configuration shall be qualified as valid, if the referenced ingress queues have neither EthCtrlConfigIngressQueueHandler-Function nor EthCtrlEnableIngressQueueInterrupt set to TRUE configuredc

<span id="page-42-4"></span>**[SWS\_EthIf\_CONSTR\_00005]**{DRAFT} dIf a [EthIfPhysController](#page-208-1) have EthIf-PhysCtrlRxMainFunctionIngressProcessing configured, then the referenced ingress queues via EthIfPhysCtrlRxIngressQueueRef or EthIfCanXLCtrl-RxIngressFifoRef shall be handled by the corresponding EthIf\_MainFunc-

The generic [EthIf\\_MainFunctionRx](#page-156-2) could perform a polling for all ingress queues, which are not handled by other ingress handler functions. Other ingress queue handler functions could be provided by the EthIf or by the Eth driver. The existence of other handler functions influences the ingress queue handling of [EthIf\\_MainFunctionRx](#page-156-2).

<span id="page-42-2"></span>**[SWS\_EthIf\_00648]**{DRAFT} dIf EthIf has EthIfEnableRxInterrupt is set to FALSE, then the [EthIf\\_MainFunctionRx](#page-156-2) shall perform the polling for ingress

• an ingress queue is neither referenced by EthIfPhysCtrlRxIn-

• an ingress queue at the Ethernet driver has EthCtrlEnableIn-

• an ingress queue at the Ethernet driver has no EthCtrlConfigIn-

For more details regarding time measurement with Switches, please refer to [\[20,](#page-16-3) Spec-

**[SWS\_EthIf\_00340]** dThe Ethernet Interface shall support Wireless Ethernet specific

43 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

functionality, depending on the parameter EthIfEnableWEthApi.c*()*

gressQueueRef nor by EthIfCanXLCtrlRxIngressFifoRef

tionRx\_<IngressQueueProcessing ShortName>c*[\(SRS\\_Eth\\_00170\)](#page-21-2)*

where the ingress queue handler is implemented.

queues where all following conditions apply:

gressQueueInterrupt set to FALSE

gressQueueHandlerFunction configured

*[\(SRS\\_Eth\\_00170\)](#page-21-2)*

c*[\(SRS\\_Eth\\_00170\)](#page-21-2)*

<span id="page-42-0"></span>**7.1.12 Global Time support**

ification of Ethernet Switch Driver].

<span id="page-42-1"></span>**7.1.13 Wireless Ethernet Support**

The Wireless functions are divided in controller and transceiver specific functionality. Mainly, transmission and reception parameters are being exchanged with the EthIf

The controller is being called only for buffer specific transmission and reception param-

The Transceiver is being called for general configuration of the wireless radio and the

The parameter values are requested or transmitted by unique parameter identifiers.

<span id="page-43-1"></span>**[SWS\_EthIf\_00520]**{DRAFT} dThe Ethernet Interface shall support Cellular V2X spe-

Transmission and reception parameters are being exchanged with the EthIf upper module and the controller. The controller is being called only for buffer specific transmission

The controller is being called for general configuration of the Cellular V2X radio and

The parameter values are requested or transmitted by unique parameter identifiers.

44 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

They are defined within the controller and transceiver specification [\[16\]](#page-15-17) [\[21\]](#page-16-4).

cific functionality, depending on the parameter EthIfEnableCV2xApic*()*

upper module and the controller/transceiver.

• [EthIf\\_GetBufWRxParams](#page-91-1)

• [EthIf\\_GetBufWTxParams](#page-92-1)

• [EthIf\\_SetBufWTxParams](#page-93-1)

• [EthIf\\_SetRadioParams](#page-94-1)

• [EthIf\\_SetChanRxParams](#page-95-1)

• [EthIf\\_SetChanTxParams](#page-96-1)

• [EthIf\\_GetChanRxParams](#page-97-1)

<span id="page-43-0"></span>**7.1.14 Cellular V2X Support**

and reception parameters by the APIs:

the Cellular V2X radio's channel by:

• [EthIf\\_GetBufCV2xPC5RxParams](#page-124-1)

• [EthIf\\_GetBufCV2xPC5TxParams](#page-125-1)

• [EthIf\\_SetBufCV2xPC5TxParams](#page-126-1)

• [EthIf\\_GetChanCV2xPC5TxParams](#page-127-1)

They are defined within the controller specification [\[22\]](#page-16-5).

wireless radio's channel by:

eters by the APIs:

<span id="page-44-1"></span>**[SWS\_EthIf\_00560]**{DRAFT} dThe Ethernet Interface shall support MACsec as a SW

<span id="page-44-2"></span>**[SWS\_EthIf\_00561]**{DRAFT} dThe Ethernet Interface shall support configuring which Ethernet Interface Controllers are MACsec protected.c*[\(FO\\_RS\\_MACsec\\_00004\)](#page-19-2)*

<span id="page-44-3"></span>**[SWS\_EthIf\_00562]**{DRAFT} dThe Ethernet Interface shall support configuring per Ethernet Interface Controller the MACsec Entity to use (per SW or HW i.e., offloaded).c

**Note:** This is included per configuration with the parameter [EthIfMacSecSupport](#page-199-0).

<span id="page-44-4"></span>**[SWS\_EthIf\_00563]**{DRAFT} dThe MACsec Entity per SW of the Ethernet Interface shall provide a mechanism to configure rules to bypass MACsec for incoming and outgoing traffic based on EtherType and/or VLAN-ID. All traffic not configured as bypassed traffic shall be processed by the MACsec entity or dropped. This configuration shall be

<span id="page-44-5"></span>**[SWS\_EthIf\_00564]**{DRAFT} dThe MACsec entity per SW of the Ethernet Interface shall support status counters for the following information, which may be attached to

<span id="page-44-6"></span>**[SWS\_EthIf\_00565]**{DRAFT} dThe MACsec entity per SW of the Ethernet Interface shall support "Integrity only" as well as "Integrity with Confidentiality" for all supported

<span id="page-44-7"></span>**[SWS\_EthIf\_00566]**{DRAFT} dThe MACsec entity per SW of the Ethernet Interface shall support MAC Security TAG (SecTAG) as defined in [\[23\]](#page-16-6). The SecTAG shall con-

<span id="page-44-8"></span>**[SWS\_EthIf\_00567]**{DRAFT} dThe MACsec entity per SW of the Ethernet Interface

45 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

shall support MACsec EtherType as defined in [\[23\]](#page-16-6).c*[\(FO\\_RS\\_MACsec\\_00012\)](#page-19-7)*

supported at initial configuration time of the Ports.c*[\(FO\\_RS\\_MACsec\\_00007\)](#page-19-3)*

• Dropped frames because of incorrect ICV per port.

• Additionally, all the port statistics required by [\[23\]](#page-16-6).

• Unsuccessful MKA sequence per peer.

implementation as specified in [\[23\]](#page-16-6).c*[\(FO\\_RS\\_MACsec\\_00001\)](#page-19-1)*

<span id="page-44-0"></span>**7.1.15 MACsec support**

*[\(FO\\_RS\\_MACsec\\_00004\)](#page-19-2)*

IDSM functionality:

vey:

c*[\(FO\\_RS\\_MACsec\\_00009\)](#page-19-4)*

ciphers.c*[\(FO\\_RS\\_MACsec\\_00010\)](#page-19-5)*

• TAG Control Information (TCI)

• Secure Channel Identifier (SCI) - Optional

• Association Number (AN)

• Short Length (SL)

• Packet Number (PN)

c*[\(FO\\_RS\\_MACsec\\_00011\)](#page-19-6)*

<span id="page-45-0"></span>**[SWS\_EthIf\_00568]**{DRAFT} dThe MACsec entity per SW of the Ethernet Interface shall support TAG Control Information (TCI) as defined in [\[23\]](#page-16-6). The TCI shall be en-

<span id="page-45-1"></span>**[SWS\_EthIf\_00569]**{DRAFT} dThe MACsec entity per SW of the Ethernet Interface shall support Association Number (AN) as defined in [\[23\]](#page-16-6). The AN shall be encoded in

<span id="page-45-2"></span>**[SWS\_EthIf\_00570]**{DRAFT} dThe MACsec entity per SW of the Ethernet Interface shall support Short Length (SL) as defined in [\[23\]](#page-16-6). The SL shall be encoded in the

<span id="page-45-3"></span>**[SWS\_EthIf\_00571]**{DRAFT} dThe MACsec entity per SW of the Ethernet Interface shall support Packet Number (PN) with 32 least significant bits, as defined in [\[23\]](#page-16-6). The

<span id="page-45-4"></span>**[SWS\_EthIf\_00572]**{DRAFT} dThe MACsec entity per SW of the Ethernet Interface shall support Extended Packet Number (XPN) as defined in [\[23\]](#page-16-6). The XPN extends the

<span id="page-45-5"></span>**[SWS\_EthIf\_00573]**{DRAFT} dThe MACsec entity per SW of the Ethernet Interface shall support Secure Channel Identifier (SCI), as defined in [\[23\]](#page-16-6). The SCI may be

<span id="page-45-6"></span>**[SWS\_EthIf\_00574]**{DRAFT} dThe MACsec entity per SW of the Ethernet Interface

<span id="page-45-7"></span>**[SWS\_EthIf\_00575]**{DRAFT} dThe MACsec entity per SW of the Ethernet Interface shall support Integrity check value (ICV) as defined in [\[23\]](#page-16-6). The ICV length depends on the used cipher suite but is not less than 8 octets and not more than 16 octets. The

<span id="page-45-8"></span>**[SWS\_EthIf\_00576]**{DRAFT} dThe MACsec entity per SW of the Ethernet Interface

<span id="page-45-9"></span>**[SWS\_EthIf\_00577]**{DRAFT} dThe MACsec entity per SW of the Ethernet Interface shall support a validation function as specified in [\[23\]](#page-16-6).c*[\(FO\\_RS\\_MACsec\\_00022\)](#page-19-13)*

<span id="page-45-10"></span>**[SWS\_EthIf\_00578]**{DRAFT} dThe MACsec entity per SW of the Ethernet Interface

<span id="page-45-11"></span>**[SWS\_EthIf\_00579]**{DRAFT} dThe MACsec entity per SW of the Ethernet Interface

46 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

shall support a validation function for MACsec ICV.c*[\(FO\\_RS\\_MACsec\\_00033\)](#page-19-15)*

shall support a protect function as specified in [\[23\]](#page-16-6).c*[\(FO\\_RS\\_MACsec\\_00021\)](#page-19-12)*

encoded in the SecTAG if SCI is required to be sent.c*[\(FO\\_RS\\_MACsec\\_00018\)](#page-19-9)*

shall support Secure Data as defined in [\[23\]](#page-16-6).c*[\(FO\\_RS\\_MACsec\\_00019\)](#page-19-10)*

transmitted ICV is always 16 octets.c*[\(FO\\_RS\\_MACsec\\_00020\)](#page-19-11)*

PN shall be encoded in the SecTAG.c*[\(FO\\_RS\\_MACsec\\_00011\)](#page-19-6)*

coded in the SecTAG.c*[\(FO\\_RS\\_MACsec\\_00011\)](#page-19-6)*

the SecTAG.c*[\(FO\\_RS\\_MACsec\\_00011\)](#page-19-6)*

SecTAG.c*[\(FO\\_RS\\_MACsec\\_00011\)](#page-19-6)*

PN to 64 bits.c*[\(FO\\_RS\\_MACsec\\_00017\)](#page-19-8)*

shall support the following ciphers suites:

• GCM-AES-128

• GCM-AES-256

• GCM-AES-XPN-128

• GCM-AES-XPN-256

c*[\(FO\\_RS\\_MACsec\\_00032\)](#page-19-14)*

<span id="page-46-4"></span>**[SWS\_EthIf\_00580]**{DRAFT} dThe MACsec entity per SW of the Ethernet Interface

<span id="page-46-1"></span>**[SWS\_EthIf\_00581]**{DRAFT} dThe Ethernet Interface Module shall share the MACsec Operational status between Ethernet Interface Controllers sharing a physical or virtual controlled port. An Ethernet Interface controller shall trigger the MKA Module to start the MKA sequence in a port with MKA\_LinkStateChange after receiving the "Mode Indication" from the Switch or Transceiver with the corresponding function [EthIf\\_-](#page-154-3) [SwitchPortModeIndication](#page-154-3) or [EthIf\\_TrcvModeIndication](#page-153-2).c*[\(FO\\_RS\\_MAC-](#page-19-17)*

<span id="page-46-2"></span>**[SWS\_EthIf\_00582]**{DRAFT} dOnce the physical or virtual port can generate and validate MACsec traffic (signaled by [EthIf\\_MacSecOperational](#page-148-2)), all Controllers using the virtual or physical port shall immediately communicate the MacSecOperational status to the upper layers with EthSM\_TrcvLinkStateChg.c*[\(FO\\_RS\\_MACsec\\_00002\)](#page-19-17)*

<span id="page-46-3"></span>**[SWS\_EthIf\_00583]**{DRAFT} dThe Ethernet Interface module shall support the MKA

<span id="page-46-5"></span>**[SWS\_EthIf\_00584]**{DRAFT} dThe Ethernet Interface module shall allow forwarding the received Ethernet frames of a specific EtherType to multiple frame owners if con-

The Ethernet stack supports firewalling of network packets by means of the firewall

<span id="page-46-6"></span>**[SWS\_EthIf\_00587]**{DRAFT} dIf [EthIfFwSupport](#page-189-0) is set to FIRE-WALL\_WITHOUT\_PERSTREAMFILTERING, EthIf shall call Fw\_InspectPacket for every network packet it receives. The StreamHandleIdxPtrs shall be set to NULL.c

<span id="page-46-7"></span>**[SWS\_EthIf\_00588]**{DRAFT} dIf [EthIfFwSupport](#page-189-0) is set to FIRE-WALL\_WITH\_PERSTREAMFILTERING, EthIf shall call EthSwt\_Extract-StreamHandleIdx to set the StreamHandleIdxPtrs before calling Fw\_In-

<span id="page-46-8"></span>**[SWS\_EthIf\_00589]**{DRAFT} dEthIf shall call EthSwt\_ExtractStreamHandleIdx before carrying out the checks for raising SEvs specified in [\[SWS\\_EthIf\\_00503\]](#page-47-3).c*()*

<span id="page-46-9"></span>**[SWS\_EthIf\_00590]**{DRAFT} dIf Fw\_InspectPacket is returned with E\_OK and the InspectionResultPtr is set to FW\_BLOCK\_NETWORK\_PACKET, the EthIf mod-

<span id="page-46-10"></span>**[SWS\_EthIf\_00591]**{DRAFT} dIf Fw\_InspectPacket is returned with E\_OK and the InspectionResultPtr is set to FW\_ALLOW\_NETWORK\_PACKET, the EthIf mod-

47 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

ule shall drop the network packet without any further notice.c*()*

ule shall forward the network packet to the next layer.c*()*

module. The firewall support is managed by the parameter [EthIfFwSupport](#page-189-0)

related EtherTypes as defined in [\[23\]](#page-16-6).c*[\(FO\\_RS\\_MACsec\\_00023\)](#page-19-18)*

shall support a generation function for MACsec ICV.c*[\(FO\\_RS\\_MACsec\\_00034\)](#page-19-16)*

*[sec\\_00002\)](#page-19-17)*

figured.c*()*

*()*

<span id="page-46-0"></span>**7.1.16 Firewall support**

spectPacket.c*()*

**Call forwarding to the switch**

<span id="page-47-0"></span>**7.2 Security Events**

gether with their trigger conditions:

c*[\(RS\\_Ids\\_00810\)](#page-19-19)*

<span id="page-47-1"></span>**7.3 Error Classification**

The EthIf module has thus to forward these calls.

TOSAR\_SWS\_BSWGeneral [\[6\]](#page-15-7).c*[\(RS\\_Ids\\_00810\)](#page-19-19)*

<span id="page-47-3"></span>**[SWS\_EthIf\_00503] Security events for EthIf** d

tatistics with the same parameters.c*()*

The firewall has some interactions with the Ethernet Switch Driver for some use-cases.

<span id="page-47-4"></span>**[SWS\_EthIf\_00592]**{DRAFT} dIf [EthIf\\_GetStreamHandleIdxStatistics](#page-150-4) is called, the Ethif module shall call EthSwt\_GetStreamHandleIdxStatistics with the same parameters. When the respective callback function [EthIf\\_StreamHan](#page-155-5)[dleIdxStatistics](#page-155-5) is called, the EthIf module shall call Fw\_StreamHandleIdxS-

<span id="page-47-5"></span>**[SWS\_EthIf\_00593]**{DRAFT} dIf [EthIf\\_SetStreamHandleIdxConfiguration](#page-150-5) is called, the Ethif module shall call EthSwt\_SetStreamHandleIdxConfiguration with the same parameters. When the respective callback function [EthIf\\_-](#page-155-6) [StreamHandleIdxConfiguration](#page-155-6) is called, the EthIf module shall call Fw\_-

<span id="page-47-2"></span>**[SWS\_EthIf\_00502]**{DRAFT} dIf security event reporting has been enabled for the EthIf module ( EthIfEnableSecurityEventReporting = true) the respective security events shall be reported to the IdsM via the interfaces defined in AU-

The following table lists the security events which are standardized for the EthIf to-

*Name Description ID*

SEV\_ETH\_DROP\_UNKNOWN\_ETHERTYPE An ethernet datagram was dropped due the Ethertype is not known.

SEV\_ETH\_DROP\_VLAN\_DOUBLE\_TAG An ethernet datagram was dropped due to double VLAN tag.

SEV\_ETH\_DROP\_INV\_VLAN An ethernet datagram was dropped due to an invalid Crtl Idx/VLAN.

SEV\_ETH\_DROP\_MAC\_COLLISION Ethernet datagram was dropped because local MAC was

Section "Error Handling" of the document [\[6\]](#page-15-7) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it

48 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Context data is not provided by the EthIf for the security events.

same as source MAC in an incoming frame.

StreamHandleIdxConfiguration with the same parameters.c*()*

AUTOSAR CP R23-11

15

16

17

18

constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-48-15"></span>**[SWS\_EthIf\_00017] Definiton of development errors in module EthIf** d

*Type of error Related error code Error value* API service called with invalid controller index ETHIF\_E\_INV\_CTRL\_IDX 0x01 API service called with invalid transceiver index ETHIF\_E\_INV\_TRCV\_IDX 0x02 API service called with invalid switch index ETHIF\_E\_INV\_SWT\_IDX 0x03 API service called with invalid port group index ETHIF\_E\_INV\_PORT\_GROUP\_IDX 0x04

API service called with invalid parameter ETHIF\_E\_INV\_PARAM 0x07

Invalid port index ETHIF\_E\_INV\_PORT\_IDX 0x09

*Type of error Related error code Error value*

49 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-48-4"></span>**[SWS\_EthIf\_91136] Definiton of runtime errors in module EthIf** d

<span id="page-48-14"></span><span id="page-48-12"></span><span id="page-48-11"></span><span id="page-48-8"></span><span id="page-48-7"></span>ETHIF\_E\_UNINIT 0x05

<span id="page-48-10"></span><span id="page-48-9"></span>ETHIF\_E\_PARAM\_POINTER 0x06

<span id="page-48-13"></span><span id="page-48-6"></span>ETHIF\_E\_INIT\_FAILED 0x08

<span id="page-48-5"></span>ETHIF\_E\_PDU\_STATE\_TRANSITION\_FAILED 0x01

BSW modules.

initialized

list

c*()*

pointer

the respective subsections below.

API service called when EthIf module was not

EthIf\_Init called with an invalid configuration

A PDU is requested to be used while it is already in use or requested to be available while it is

<span id="page-48-1"></span>**7.3.2 Runtime Errors**

already availalbe **Tags:** atp.Status=draft

c*[\(SRS\\_BSW\\_00385\)](#page-20-3)*

<span id="page-48-2"></span>**7.3.3 Transient Faults**

There are no transient faults.

<span id="page-48-3"></span>**7.3.4 Production Errors**

There are no production errors.

API service called with invalid pointer in parameter

<span id="page-48-0"></span>**7.3.1 Development Errors**

<span id="page-49-0"></span>**7.3.5 Extended Production Errors**

There are no extended production errors.

50 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-50-0"></span>**8 API specification**

This chapter lists all types included from the following module:

EcuM EcuM.h EcuM\_WakeupSourceType

*Module Header File Imported Type*

<span id="page-50-2"></span>**[SWS\_EthIf\_00023] Definition of imported datatypes of module EthIf** d

ComStack\_Types.h BufReq\_ReturnType ComStack\_Types.h ListElemStructType (draft)

ComStackTypes.h TimeStampQualType (draft) ComStackTypes.h TimeStampType (draft)

CV2x\_GeneralTypes.h CV2x\_BufCV2xPC5RxParamIdType (draft) CV2x\_GeneralTypes.h CV2x\_BufCV2xPC5TxParamIdType (draft)

CV2x\_GeneralTypes.h CV2x\_GetChanTxParamIdType (draft)

Eth\_GeneralTypes.h Eth\_TimeStampQualType (obsolete) Eth\_GeneralTypes.h Eth\_TimeStampType (obsolete) Eth\_GeneralTypes.h Eth\_TxErrorCounterValuesType

ComStackTypes.h TimeTupleType (draft)

Eth.h Eth\_SpiStatusType (draft)

Eth\_GeneralTypes.h Eth\_BufIdxType Eth\_GeneralTypes.h Eth\_CounterType Eth\_GeneralTypes.h Eth\_DataType Eth\_GeneralTypes.h Eth\_FilterActionType Eth\_GeneralTypes.h Eth\_FrameType Eth\_GeneralTypes.h Eth\_MacVlanType Eth\_GeneralTypes.h Eth\_ModeType Eth\_GeneralTypes.h Eth\_RxStatsType Eth\_GeneralTypes.h Eth\_RxStatusType

Eth\_GeneralTypes.h Eth\_TxStatsType

Eth\_GeneralTypes.h EthSwt\_MgmtOwner Eth\_GeneralTypes.h EthSwt\_PortMirrorCfgType

EthTrcv Eth\_GeneralTypes.h EthTrcv\_BaudRateType

Eth\_GeneralTypes.h EthSwt\_PortMirrorStateType

Eth\_GeneralTypes.h EthTrcv\_CableDiagResultType 5

51 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Eth\_GeneralTypes.h EthSwt\_MacLearningType Eth\_GeneralTypes.h EthSwt\_MgmtInfoType Eth\_GeneralTypes.h EthSwt\_MgmtObjectType Eth\_GeneralTypes.h EthSwt\_MgmtObjectValidType

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType

<span id="page-50-1"></span>**8.1 Imported types**

ComStack\_Types

CV2x

Eth

EthSwt

4

Eth\_GeneralTypes.h EthTrcv\_DuplexModeType Eth\_GeneralTypes.h EthTrcv\_LinkStateType

Eth\_GeneralTypes.h EthTrcv\_MacMethodType (draft) Eth\_GeneralTypes.h EthTrcv\_PhyLoopbackModeType Eth\_GeneralTypes.h EthTrcv\_PhyTestModeType Eth\_GeneralTypes.h EthTrcv\_PhyTxModeType Eth\_GeneralTypes.h EthTrcv\_WakeupReasonType

Mka.h Mka\_ConfidentialityOffsetType (DRAFT) Mka.h Mka\_MacSecConfigType (DRAFT) Mka.h Mka\_SakKeyPtrType (DRAFT) Mka.h Mka\_Stats\_Rx\_ScType (DRAFT) Mka.h Mka\_Stats\_Rx\_SecYType (DRAFT) Mka.h Mka\_Stats\_SecYType (DRAFT) Mka.h Mka\_Stats\_Tx\_ScType (DRAFT) Mka.h Mka\_Stats\_Tx\_SecYType (DRAFT)

Mka.h Mka\_ValidateFramesType (DRAFT)

Std\_Types.h Std\_VersionInfoType

WEth\_GeneralTypes.h WEth\_BufWTxParamIdType WEth\_GeneralTypes.h WEthTrcv\_GetChanRxParamIdType WEth\_GeneralTypes.h WEthTrcv\_SetChanRxParamIdType WEth\_GeneralTypes.h WEthTrcv\_SetChanTxParamIdType

WEth\_GeneralTypes.h WEthTrcv\_SetRadioParamIdType

52 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

WEth WEth\_GeneralTypes.h WEth\_BufWRxParamIdType

<span id="page-51-5"></span>**[SWS\_EthIf\_00149] Definition of datatype EthIf\_ConfigType** d

*Description* Implementation specific structure of the post build configuration

Mka

WEthTrcv

<span id="page-51-0"></span>**8.2 Type definitions**

<span id="page-51-1"></span>**8.2.1 EthIf\_ConfigType**

*Available via* EthIf.h

<span id="page-51-4"></span>*Name* EthIf\_ConfigType *Kind* Structure

<span id="page-51-3"></span><span id="page-51-2"></span>c*()*

c*()*

Fw Fw\_Types.h Fw\_InspectionResultType (draft) IdsM IdsM\_Types.h IdsM\_SecurityEventIdType

<span id="page-52-3"></span>0x01 Measurement index of dropped

0xF0-0xFE reserved by AUTOSAR (future use)

0x02-0x7F reserved by AUTOSAR

0x80-0xEF Vendor specific range

ETHIF\_MEAS\_ALL 0xFF represents all measurement

Idx/VLAN

indexes

datagrams caused by invalid Crtl

<span id="page-52-0"></span>**8.2.2 EthIf\_SwitchPortGroupIdxType**

*Name* EthIf\_SwitchPortGroupIdxType

<span id="page-52-1"></span>**8.2.3 EthIf\_MeasurementIdxType**

*Name* EthIf\_MeasurementIdxType

CRTLIDX

ETHIF\_MEAS\_ RESERVED\_1

ETHIF\_MEAS\_ RESERVED\_2

ETHIF\_MEAS\_ RESERVED\_3

*Description* Index to select specific measurement data

<span id="page-52-2"></span>**8.2.4 EthIf\_SignalQualityResultType**

*Name* EthIf\_SignalQualityResultType

<span id="page-52-6"></span><span id="page-52-5"></span>HighestSignalQuality

*Type* uint32

ETHIF\_MEAS\_DROP\_

*Kind* Type *Derived from* uint8

*Available via* EthIf.h

*Kind* Type *Derived from* uint8

*Available via* EthIf.h

*Kind* Structure

c*()*

*Range*

c*()*

*Elements*

<span id="page-52-9"></span>**[SWS\_EthIf\_91101] Definition of datatype EthIf\_SwitchPortGroupIdxType** d

*Description* Data Type that represents the Ethernet interface switch port group index. The index is zero based

*Range* 0..255 – –

<span id="page-52-4"></span>and unique for every configured switch port group.

<span id="page-52-7"></span>**[SWS\_EthIf\_91010] Definition of datatype EthIf\_MeasurementIdxType** d

<span id="page-52-8"></span>**[SWS\_EthIf\_91057] Definition of datatype EthIf\_SignalQualityResultType** d

*Comment* the highest signal quality of a link since last clear 5

53 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-53-5"></span>4

Note: All functions in this chapter requires previous initialization ([EthIf\\_Init](#page-53-2)), except

*Comment* the lowest link signal quality of a link since last clear

LowestSignalQuality

<span id="page-53-4"></span>ActualSignalQuality

*Description* – *Available via* EthIf.h

<span id="page-53-1"></span>**8.3.1 EthIf\_Init**

*Service Name* EthIf\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

for subsequent API calls.c*()*

tialized to initialized.c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void EthIf\_Init (

<span id="page-53-3"></span>)

*Description* Initializes the Ethernet Interface

<span id="page-53-0"></span>**8.3 Function definitions**

c*()*

*Type* uint32

*Type* uint32

This is a list of functions provided for upper layer modules.

the following ones: [EthIf\\_Init](#page-53-2), [EthIf\\_GetVersionInfo](#page-102-3)

<span id="page-53-6"></span>**[SWS\_EthIf\_00024] Definition of API function EthIf\_Init** d

<span id="page-53-2"></span>[const EthIf\\_ConfigType\\*](#page-51-4) CfgPtr

*Parameters (in)* CfgPtr Points to the implementation specific structure

**[SWS\_EthIf\_00025]** dThe function shall store the access to the configuration structure

**[SWS\_EthIf\_00114]** dThe function shall change the state of the component from unini-

**[SWS\_EthIf\_00116]** dIf development error detection is enabled: the function shall check the parameter [CfgPtr](#page-53-3) for containing a valid configuration. If the check fails,

54 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

the function shall raise the development error [ETHIF\\_E\\_INIT\\_FAILED](#page-48-6).c*()*

*Comment* the actual signal quality

<span id="page-54-0"></span>**8.3.2 EthIf\_SetControllerMode**

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Parameters (in)*

c*()*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service Name* EthIf\_SetControllerMode

<span id="page-54-2"></span>)

*Syntax* Std\_ReturnType EthIf\_SetControllerMode ( uint8 CtrlIdx, Eth\_ModeType CtrlMode

*Return value* Std\_ReturnType E\_OK: success

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-48-8).c*()*

*Syntax* Std\_ReturnType EthIf\_GetControllerMode ( uint8 CtrlIdx,

Eth\_ModeType\* CtrlModePtr

*Description* Enables / disables the indexed controller

described in chapter [7.1.9.2](#page-28-0) and [7.1.10.](#page-33-1)

<span id="page-54-1"></span>**8.3.3 EthIf\_GetControllerMode**

*Service Name* EthIf\_GetControllerMode

)

<span id="page-54-5"></span>**[SWS\_EthIf\_00034] Definition of API function EthIf\_SetControllerMode** d

<span id="page-54-3"></span>CtrlIdx Index of the Ethernet controller within the context of the Ethernet

ETH\_MODE\_ACTIVE: enable the controller

controller and request a wake-up on the network.

E\_NOT\_OK: controller mode could not be changed

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST: enable the

ETH\_MODE\_TX\_OFFLINE: disable transmission handling in Eth If. Please note, the according Ethernet controller is not affected

Interface

Note: Further requirements regarding the call of [EthIf\\_SetControllerMode](#page-54-2) are

**[SWS\_EthIf\_00036]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00037]** dIf development error detection is enabled: the function shall check the parameter [CtrlIdx](#page-54-3) for being valid. If the check fails, the function shall

<span id="page-54-4"></span>5

55 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-54-6"></span>**[SWS\_EthIf\_00039] Definition of API function EthIf\_GetControllerMode** d

CtrlMode ETH\_MODE\_DOWN: disable the controller

4

*Parameters (in)* CtrlIdx Index of the Ethernet controller within the context of the Ethernet Interface

*Parameters (out)* CtrlModePtr ETH\_MODE\_DOWN: the controller is disabled ETH\_MODE\_

<span id="page-55-5"></span>**[SWS\_EthIf\_00040]** dThe function [EthIf\\_GetControllerMode](#page-54-4) shall forward the call to function <EthDrv>\_GetControllerMode of the corresponding Ethernet Con-

**[SWS\_EthIf\_00041]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00042]** dIf development error detection is enabled: the function shall check the parameter [CtrlIdx](#page-55-1) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00043]** dIf development error detection is enabled: the function shall check the parameter [CtrlModePtr](#page-55-2) for being valid. If the check fails, the function

<span id="page-55-2"></span><span id="page-55-1"></span>ACTIVE: the controller is enabled

E\_NOT\_OK: controller could not be initialized

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* EthIf.h

<span id="page-55-0"></span>**8.3.4 EthIf\_CheckWakeup**

*Service ID [hex]* 0x30

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Service Name* EthIf\_CheckWakeup

)

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Return value* Std\_ReturnType E\_OK: success

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-48-8).c*()*

*Syntax* Std\_ReturnType EthIf\_CheckWakeup (

shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

<span id="page-55-6"></span>**[SWS\_EthIf\_00244] Definition of API function EthIf\_CheckWakeup** d

<span id="page-55-3"></span>EcuM\_WakeupSourceType WakeupSource

*Parameters (in)* WakeupSource Source device which initiated the wake up event. The source

5

56 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-55-4"></span>device could either be a Ethernet switch or a Ethernet transceiver

*Description* Obtains the state of the indexed controller

troller Driver (EthIfPhysControllerIdx).c*()*

Ethernet hardware (e.g. PHY) has been accepted. E\_NOT\_OK when the request to check for a wake-up of the

affected Ethernet hardware is rejected.

Ethernet hardware could be an Ethernet switch or Ethernet transceiver (PHY). This is used e.g. for Ethernet hardware which is compliant to the specification of Open Alliance TC10. This API is called by the integration code. The function could be called in context of the interrupt or on

4 *Return value* Std\_ReturnType E\_OK when the request to check for a wake-up of the affected

*Description* This API request the affected Ethernet hardware to check for a signaled wake-up. The used

<span id="page-56-1"></span>**[SWS\_EthIf\_00245]** dFor all affected Ethernet transceivers (either referenced by EthIf-Transceiver or by EthIfSwitchPortGroups) the function [EthIf\\_CheckWakeup](#page-55-3) shall forward the call to function <EthTrcv>\_CheckWakeup of the respective Ethernet Transceiver Driver. The call shall be forwarded to each Ethernet transceiver only oncec

Note:[\[SWS\\_EthIf\\_00245\]](#page-56-1) avoids multiple calls if multiple EthIfSwitchPortGroups and/or

<span id="page-56-2"></span>**[SWS\_EthIf\_00500]** dFor all affected Ethernet switches (referenced by EthIfSwitch) the function [EthIf\\_CheckWakeup](#page-55-3) shall forward the call to function EthSwt\_- SwitchCheckWakeup of the respective Ethernet Switch Driver. The call shall be

Note:[\[SWS\\_EthIf\\_00500\]](#page-56-2) avoids multiple calls if multiple EthIfControllers reference the

**[SWS\_EthIf\_00246]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00247]** dIf development error detection is enabled: the function shall check the parameter [WakeupSource](#page-55-4) for being valid. If the check fails, the function

<span id="page-56-3"></span>**[SWS\_EthIf\_91004] Definition of API function EthIf\_GetPhyWakeupReason** d

EthTrcv\_WakeupReasonType\* WakeupReasonPtr

<span id="page-56-4"></span>5

57 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

task level.

multiple EthIfControllers reference the same EthIfTransceiver.

forwarded to each Ethernet switch only once.c*[\(SRS\\_Eth\\_00106\)](#page-20-4)*

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

shall raise the development error [ETHIF\\_E\\_INV\\_PARAM](#page-48-10).c*()*

*Syntax* Std\_ReturnType EthIf\_GetPhyWakeupReason ( uint8 TrcvIdx,

<span id="page-56-0"></span>**8.3.5 EthIf\_GetPhyWakeupReason**

*Service Name* EthIf\_GetPhyWakeupReason

)

*Service ID [hex]* 0x69

*Sync/Async* Synchronous

*Available via* EthIf.h

*[\(SRS\\_Eth\\_00106\)](#page-20-4)*

same EthIfSwitch.

c*()*

4

<span id="page-57-2"></span>Interface

been accepted.

been accepted.

*Description* This function obtains the wake up reasons of the indexed Ethernet Transceiver (PHY) by calling

<span id="page-57-1"></span>**[SWS\_EthIf\_00486]** dThe function [EthIf\\_GetPhyWakeupReason](#page-56-4) shall forward the call to function EthTrcv\_GetBusWuReason of the corresponding Ethernet

**[SWS\_EthIf\_00487]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00488]** dIf development error detection is enabled: the function shall check the parameter [TrcvIdx](#page-57-2) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00489]** dIf development error detection is enabled: the function shall check the parameter [WakeupReasonPtr](#page-57-3) for being valid. If the check fails, the function

<span id="page-57-6"></span>**[SWS\_EthIf\_91005] Definition of API function EthIf\_GetSwitchPortWakeupRea-**

<span id="page-57-4"></span>EthTrcv\_WakeupReasonType\* WakeupReasonPtr

*Parameters (in)* SwitchIdx Index of the Ethernet switch within the context of the Ethernet Interface 5

58 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-57-3"></span>detected by the Ethernet PHY

E\_NOT\_OK: PHY wake up reason request has not

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Parameters (out)* WakeupReasonPtr Pointer to structure of least recent wakeup event, which was

*Return value* Std\_ReturnType E\_OK: PHY wake up reason request has

EthTrcv\_GetBusWuReason(...)

Transceiver Driver (EthIfTransceiverIdx).c*[\(SRS\\_Eth\\_00107\)](#page-20-5)*

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_INV\\_TRCV\\_IDX](#page-48-11).c*()*

<span id="page-57-0"></span>**8.3.6 EthIf\_GetSwitchPortWakeupReason**

*Service Name* EthIf\_GetSwitchPortWakeupReason

<span id="page-57-5"></span>)

*Service ID [hex]* 0x67

*Sync/Async* Synchronous *Reentrancy* Reentrant

shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

*Syntax* Std\_ReturnType EthIf\_GetSwitchPortWakeupReason ( uint8 SwitchIdx, uint8 SwitchPortIdx,

*Reentrancy* Reentrant

*Parameters (inout)* None

*Available via* EthIf.h

c*[\(SRS\\_Eth\\_00107\)](#page-20-5)*

**son** d

4

*Parameters (out)* WakeupReasonPtr Pointer to structure of least recent wakeup event, which was

*Description* This function obtains the wake up reasons of the indexed Ethernet switch port by calling Eth

<span id="page-58-1"></span>**[SWS\_EthIf\_00490]** dThe function [EthIf\\_GetSwitchPortWakeupReason](#page-57-4) shall forward the call to function EthSwt\_GetSwitchPortWakeupReason of the corre-

**[SWS\_EthIf\_00491]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the function shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7) otherwise (if DET is disabled)

**[SWS\_EthIf\_00492]** dIf development error detection is enabled: the function shall check the parameter [SwitchIdx](#page-57-5) for being valid. If the check fails, the function shall raise the development error [ETHIF\\_E\\_INV\\_SWT\\_IDX](#page-48-12) otherwise (if DET is disabled)

**[SWS\_EthIf\_00493]** dIf development error detection is enabled: the function shall check the parameter [SwitchPortIdx](#page-58-2) for being valid. If the check fails, the function shall raise the development error [ETHIF\\_E\\_INV\\_PORT\\_IDX](#page-48-13) otherwise (if DET is

**[SWS\_EthIf\_00494]** dIf development error detection is enabled: the function shall check the parameter [WakeupReasonPtr](#page-58-3) for being valid. If the check fails, the function

5

59 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

been accepted.

been accepted.

*Return value* Std\_ReturnType E\_OK: Ethernet switch port wake up reason request has

Swt\_GetSwitchPortWakeupReason().

sponding Ethernet Switch Driver (EthIfSwitchIdx).c*[\(SRS\\_Eth\\_00107\)](#page-20-5)*

shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

<span id="page-58-5"></span>**[SWS\_EthIf\_00061] Definition of API function EthIf\_GetPhysAddr** d

*Parameters (inout)* None

*Available via* EthIf.h

return E\_NOT\_OK.c*()*

return E\_NOT\_OK.c*()*

disabled) return E\_NOT\_OK.c*()*

<span id="page-58-0"></span>**8.3.7 EthIf\_GetPhysAddr**

*Service ID [hex]* 0x08

*Service Name* EthIf\_GetPhysAddr

*Syntax* void EthIf\_GetPhysAddr (

)

<span id="page-58-4"></span>uint8 CtrlIdx, uint8\* PhysAddrPtr

c*()*

<span id="page-58-2"></span>SwitchPortIdx Index of the Ethernet switch port index in the context of the Ethernet switch driver

<span id="page-58-3"></span>detected by the Ethernet switch port

E\_NOT\_OK: Ethernet switch port wake up reason request has not

<span id="page-59-2"></span><span id="page-59-1"></span>4

*Parameters (in)* CtrlIdx Index of the Ethernet controller within the context of the Ethernet Interface

*Parameters (out)* PhysAddrPtr Physical source address (MAC address) in network byte order.

**[SWS\_EthIf\_00062]** dThe function [EthIf\\_GetPhysAddr](#page-58-4) shall forward the call to the

**[SWS\_EthIf\_00063]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00064]** dIf development error detection is enabled: the function shall check the parameter [CtrlIdx](#page-59-1) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00065]** dIf development error detection is enabled: the function shall check the parameter [PhysAddrPtr](#page-59-2) for being valid. If the check fails, the function

Driver.

60 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-59-4"></span>CtrlIdx Index of the Ethernet controller within the context of the Ethernet

<span id="page-59-5"></span>PhysAddrPtr Pointer to memory containing the physical source address (MAC address) in network byte order.

*Description* Obtains the physical source address used by the indexed controller

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-48-8).c*()*

<span id="page-59-3"></span>uint8 CtrlIdx,

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

*Description* Sets the physical source address used by the indexed controller.

shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

<span id="page-59-6"></span>**[SWS\_EthIf\_00132] Definition of API function EthIf\_SetPhysAddr** d

const uint8\* PhysAddrPtr

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None

*Return value* None

*Available via* EthIf.h

<span id="page-59-0"></span>**8.3.8 EthIf\_SetPhysAddr**

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

*Service Name* EthIf\_SetPhysAddr

*Syntax* void EthIf\_SetPhysAddr (

)

respective Ethernet Controller Driver.c*()*

c*()*

**[SWS\_EthIf\_00134]** dThe function [EthIf\\_SetPhysAddr](#page-59-3) shall forward the call to the

**[SWS\_EthIf\_00135]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00136]** dIf development error detection is enabled: the function shall check the parameter [CtrlIdx](#page-59-4) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00137]** dIf development error detection is enabled: the function shall check the parameter [PhysAddrPtr](#page-59-5) for being valid. If the check fails, the function

<span id="page-60-3"></span>**[SWS\_EthIf\_00139] Definition of API function EthIf\_UpdatePhysAddrFilter** d

Driver.

<span id="page-60-1"></span>CtrlIdx Index of the Ethernet controller within the context of the Ethernet

<span id="page-60-2"></span>PhysAddrPtr Pointer to memory containing the physical destination address

Action Add or remove the address from the Ethernet controllers filter.

E\_NOT\_OK: filter could not be changed

(MAC address) in network byte order. This is the multicast destination address of the layer 2 Ethernet packet.

respective Ethernet Controller Driver.c*()*

<span id="page-60-0"></span>**8.3.9 EthIf\_UpdatePhysAddrFilter**

*Service Name* EthIf\_UpdatePhysAddrFilter

)

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-48-8).c*()*

shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

*Syntax* Std\_ReturnType EthIf\_UpdatePhysAddrFilter ( uint8 CtrlIdx,

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

const uint8\* PhysAddrPtr, Eth\_FilterActionType Action

*Return value* Std\_ReturnType E\_OK: filter was successfully changed

call to the respective Ethernet Controller Driver.c*()*

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

*Description* Update the physical source address to/from the indexed controller filter. If the Ethernet

Controller is not capable to do the filtering, the software has to do this.

**[SWS\_EthIf\_00140]** dThe function EthIf\_SetPhysAddrFilter shall forward the

**[SWS\_EthIf\_00141]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

61 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**[SWS\_EthIf\_00142]** dIf development error detection is enabled: the function shall check the parameter [CtrlIdx](#page-60-1) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00143]** dIf development error detection is enabled: the function shall check the parameter [PhysAddrPtr](#page-60-2) for being valid. If the check fails, the function

*Parameters (in)* MacAddrPtr MAC-address for which a switch port is searched over which the

**[SWS\_EthIf\_00191]** dThe function [EthIf\\_GetPortMacAddr](#page-61-1) shall return the switch and port index over which the given MAC-address is reachable. If multiple or no ports are possible, this API call will return E\_NOT\_OK. EthSwt\_GetPortMacAddr will be

**[SWS\_EthIf\_00192]** dThe function shall be pre compile time configurable On/Off by

**[SWS\_EthIf\_00193]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00194]** dIf development error detection is enabled: the function shall check the parameter [MacAddrPtr](#page-61-2), [SwitchIdxPtr](#page-61-3) and [PortIdxPtr](#page-61-4) for being valid. If the check fails, the function shall raise the development error [ETHIF\\_E\\_PARAM\\_-](#page-48-9)

62 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-61-4"></span><span id="page-61-3"></span>PortIdxPtr Pointer to the port index

node with this MAC-address can be reached.

E\_NOT\_OK: an error occurred, e.g. multiple ports were found

raise the development error [ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-48-8).c*()*

*Syntax* Std\_ReturnType EthIf\_GetPortMacAddr (

*Parameters (out)* SwitchIdxPtr Pointer to the switch index

*Description* Obtains the port over which this MAC-address can be reached

the configuration parameter: EthIfGetPortMacAddrApi.c*()*

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

*Return value* Std\_ReturnType E\_OK: success

<span id="page-61-0"></span>**8.3.10 EthIf\_GetPortMacAddr**

*Service ID [hex]* 0x28

*Parameters (inout)* None

*Available via* EthIf.h

called for all Ethernet Switch drivers.c*()*

c*()*

[POINTER](#page-48-9).c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthIf\_GetPortMacAddr

<span id="page-61-2"></span>)

shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

<span id="page-61-5"></span>**[SWS\_EthIf\_00190] Definition of API function EthIf\_GetPortMacAddr** d

<span id="page-61-1"></span>const uint8\* MacAddrPtr, uint8\* SwitchIdxPtr, uint8\* PortIdxPtr

arlTable Out: Number of elements which are currently available in

switch consisting of a list of structs with MAC-address, VLAN-ID

E\_NOT\_OK: requested switchIdx is not valid or inactive

<span id="page-62-0"></span>**8.3.11 EthIf\_GetArlTable**

*Service ID [hex]* 0x29

*Available via* EthIf.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthIf\_GetArlTable

)

<span id="page-62-3"></span>**[SWS\_EthIf\_00196] Definition of API function EthIf\_GetArlTable** d

uint16\* numberOfElements,

Eth\_MacVlanType\* arlTableListPointer

*Parameters (in)* switchIdx Index of the switch within the context of the Ethernet Switch Driver *Parameters (inout)* numberOfElements In: Maximum number of elements which can be written into the

*Parameters (out)* arlTableListPointer Returns a pointer to the memory where the ARL table of the

*Description* Obtains the address resolution table of a switch and copies the list into a user provided buffer.

the cache. arlTableListPointer may be NULL\_PTR in this case.

**[SWS\_EthIf\_00197]** dThe function [EthIf\\_GetArlTable](#page-62-1) shall return a list of structs

**[SWS\_EthIf\_00254]** dThe function [EthIf\\_GetArlTable](#page-62-1) shall forward the call to

**[SWS\_EthIf\_00198]** dThe function shall be pre compile time configurable On/Off by

**[SWS\_EthIf\_00199]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00200]** dIf development error detection is enabled: the function shall check the parameter [arlTableListPointer](#page-62-2) for being valid. If the check fails, the

63 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

function EthSwt\_GetArlTable of the respective Ethernet Switch Driver.c*()*

function shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

<span id="page-62-2"></span>the EthSwitch module.

and port shall be stored.

The function will copy all or numberOfElements into the output list. If input value of numberOf Elements is 0 the function will not copy any data but only return the number of valid entries in

*Syntax* Std\_ReturnType EthIf\_GetArlTable (

*Return value* Std\_ReturnType E\_OK: success

with MAC-address, VLAN-ID and port for the indexed switch.c*()*

the configuration parameter: EthIfGetArlTable.c*()*

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

<span id="page-62-1"></span>uint8 switchIdx,

<span id="page-63-3"></span>the number of controllers but without filling CtrlIdxListPtr. out:

<span id="page-63-0"></span>**8.3.12 EthIf\_GetCtrlIdxList**

*Service ID [hex]* 0x44

*Parameters (in)* None

*Available via* EthIf.h

<span id="page-63-1"></span>**8.3.13 EthIf\_GetVlanId**

*Service ID [hex]* 0x43

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthIf\_GetVlanId

c*()*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service Name* EthIf\_GetCtrlIdxList

)

<span id="page-63-7"></span>**[SWS\_EthIf\_91053] Definition of API function EthIf\_GetCtrlIdxList** d

*Parameters (inout)* NumberOfCtrlIdx in: maximum number of controllers in CtrlIdxListPtr, 0 to return

**[SWS\_EthIf\_00298]** dThe optional [EthIf\\_GetCtrlIdxList](#page-63-2) API shall return only

**[SWS\_EthIf\_00299]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00300]** dIf development error detection is enabled: the function shall check the OUT parameter [CtrlIdxListPtr](#page-63-4) for being valid only if the the OUT parameter [NumberOfCtrlIdx](#page-63-3) is greater 0x00. If the check fails, the function shall raise

5

64 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-63-4"></span>number of active controllers.

E\_NOT\_OK: failure

<span id="page-63-2"></span>uint8\* NumberOfCtrlIdx, uint8\* CtrlIdxListPtr

*Parameters (out)* CtrlIdxListPtr List of active controller indexes

*Description* Returns the number and index of all active Ethernet controllers.

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

<span id="page-63-6"></span>**[SWS\_EthIf\_91052] Definition of API function EthIf\_GetVlanId** d

the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

*Syntax* Std\_ReturnType EthIf\_GetVlanId (

)

<span id="page-63-5"></span>uint8 CtrlIdx, uint16\* VlanIdPtr

*Return value* Std\_ReturnType E\_OK: success

the [NumberOfCtrlIdx](#page-63-3) which are active.c*()*

*Syntax* Std\_ReturnType EthIf\_GetCtrlIdxList (

<span id="page-64-2"></span><span id="page-64-1"></span>controller. 0 if the the Ethernet controller represents no virtual

4 *Parameters (in)* CtrlIdx Index of the Ethernet controller within the context of the Ethernet Interface

**[SWS\_EthIf\_00301]** dThe optional [EthIf\\_GetVlanId](#page-63-5) API shall return the VlanId of

**[SWS\_EthIf\_00302]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00303]** dIf development error detection is enabled: the function shall check the parameter [VlanIdPtr](#page-64-2) for being valid. If the check fails, the function shall

<span id="page-64-5"></span>**[SWS\_EthIf\_91011] Definition of API function EthIf\_GetAndResetMeasurement**

<span id="page-64-3"></span>[EthIf\\_MeasurementIdxType](#page-52-3) MeasurementIdx,

*Parameters (out)* MeasurementDataPtr Reference to data buffer, where to copy measurement data

65 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Description* Allows to read and reset detailed measurement data for diagnostic purposes. Get all

E\_NOT\_OK: failed

MeasurementIdx's at once is not supported. ETHIF\_MEAS\_ALL shall only be used to reset all MeasurementIdx's at once. A NULL\_PTR shall be provided for MeasurementDataPtr in this

Flag to trigger a reset of the measurement data

network (VLAN).

E\_NOT\_OK: failure

*Parameters (out)* VlanIdPtr Pointer to store the VLAN identifier (VID) of the Ethernet

*Parameters (inout)* None

*Available via* EthIf.h

the requested [CtrlIdx](#page-64-1).c*()*

c*()*

**Data** d

c*()*

*Return value* Std\_ReturnType E\_OK: success

*Description* Returns the VLAN identifier of the requested Ethernet controller.

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

*Syntax* Std\_ReturnType EthIf\_GetAndResetMeasurementData (

*Parameters (in)* MeasurementIdx Data index of measurement data

<span id="page-64-4"></span>MeasurementReset

*Return value* Std\_ReturnType E\_OK: successful

Needed

case.

boolean MeasurementResetNeeded, uint32\* MeasurementDataPtr

<span id="page-64-0"></span>**8.3.14 EthIf\_GetAndResetMeasurementData**

*Service Name* EthIf\_GetAndResetMeasurementData

)

*Service ID [hex]* 0x45

*Parameters (inout)* None

*Available via* EthIf.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

**[SWS\_EthIf\_00308]** d[EthIf\\_GetAndResetMeasurementData](#page-64-3) shall return mea-

**[SWS\_EthIf\_00309]** dFor measurement index ETHIF\_MEAS\_DROP\_CRTLIDX the function shall return the number of all dropped datagrams, caused by invalid CrtlIdx/VLAN. If the VLAN is not enabled, all received VLAN tagged datagrams are

**[SWS\_EthIf\_00310]** dThe function shall return E\_NOT\_OK if the requested measure-

**[SWS\_EthIf\_00312]** dThe function shall reset all existing measurement data to 0, if [MeasurementResetNeeded](#page-64-4) is true and measurement index is set to

**[SWS\_EthIf\_00313]** dAll measurement data which counts data shall not overrun.c*()*

**[SWS\_EthIf\_00314]** dThe function shall accept NULL\_PTR. In this case the measure-

**[SWS\_EthIf\_00316]** dThe function shall be pre compile time configurable On/Off by

**[SWS\_EthIf\_00317]** dIf the VLAN is not active the Ethernet Interface shall increment

**[SWS\_EthIf\_00319]** dIf development error detection is enabled: The function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

*Description* Trigger the storage/reset of the configuration of the learned MAC/Port tables of a switch in a

66 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

E\_NOT\_OK: Storage/Reset request not accepted

the configuration parameter: [EthIfGetAndResetMeasurementDataApi](#page-190-0).c*()*

<span id="page-65-2"></span>**[SWS\_EthIf\_00214] Definition of API function EthIf\_StoreConfiguration** d

the corresponding measurement data and filter the message.c*()*

tion shall raise the development error ETHIF\_E\_NOTINIT.c*()*

*Syntax* Std\_ReturnType EthIf\_StoreConfiguration ( uint8 SwitchIdx

*Return value* Std\_ReturnType E\_OK: Storage/Reset request accepted

persistent manner and will be used by e.g. CDD.

surement data for selected measurement index.c*()*

invalid and shall be counted also.c*()*

ment index is not supported.c*()*

ment data shall not be copied.c*()*

<span id="page-65-0"></span>**8.3.15 EthIf\_StoreConfiguration**

*Service Name* EthIf\_StoreConfiguration

*Service ID [hex]* 0x2c

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-65-1"></span>)

ETHIF\_MEAS\_ALL.c*()*

E\_NOT\_OK: Request to persistently reset the MAC/Port table was

**[SWS\_EthIf\_00215]** dThe function [EthIf\\_StoreConfiguration](#page-65-1) shall trigger to

**[SWS\_EthIf\_00216]** dThe function shall be pre compile time configurable On/Off by

**[SWS\_EthIf\_00217]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

not accepted

Ethernet switch in a persistent manner. This could be used by e.g. a CDD. The statically

*Return value* Std\_ReturnType E\_OK: Request to persistently reset the MAC/Port table was accepted

*Description* The function shall request to reset the configuration of the learned MAC/Port tables of a

**[SWS\_EthIf\_00220]** dThe function [EthIf\\_ResetConfiguration](#page-66-1) shall trigger to re-

**[SWS\_EthIf\_00221]** dThe function shall be pre compile time configurable On/Off by

**[SWS\_EthIf\_00222]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

67 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

configured entries shall still remain.

the configuration parameter: EthIfResetConfigurationApi.c*()*

set the learned MAC/Port tables of a Ethernet switch.c*()*

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

<span id="page-66-2"></span>**[SWS\_EthIf\_00219] Definition of API function EthIf\_ResetConfiguration** d

store the learned MAC/Port tables of a Ethernet switch.c*()*

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

*Syntax* Std\_ReturnType EthIf\_ResetConfiguration ( uint8 SwitchIdx

<span id="page-66-0"></span>**8.3.16 EthIf\_ResetConfiguration**

*Service Name* EthIf\_ResetConfiguration

*Service ID [hex]* 0x2d

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-66-1"></span>)

the configuration parameter: EthIfStoreConfigurationApi.c*()*

<span id="page-67-0"></span>**8.3.17 EthIf\_GetCurrentTime**

*Service ID [hex]* 0x22

*Parameters (inout)* None

*Available via* EthIf.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthIf\_GetCurrentTime (obsolete)

<span id="page-67-1"></span>)

*Syntax* Std\_ReturnType EthIf\_GetCurrentTime ( uint8 CtrlIdx,

*Return value* Std\_ReturnType E\_OK: successful

be filled with 0.

**Tags:** atp.Status=obsolete

the function shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

shall raise the development error [ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-48-8).c*()*

main function, e.g. by providing an EthIf satellite.c*()*

d

c*()*

[POINTER](#page-48-9).c*()*

<span id="page-67-5"></span>**[SWS\_EthIf\_00154]**{OBSOLETE} **Definition of API function EthIf\_GetCurrentTime**

<span id="page-67-4"></span>Eth\_TimeStampQualType\* timeQualPtr, Eth\_TimeStampType\* timeStampPtr

*Parameters (out)* timeQualPtr quality of HW time stamp, e.g. based on current drift timeStampPtr current time stamp

<span id="page-67-3"></span><span id="page-67-2"></span>E\_NOT\_OK: failed

Important Note: EthIf\_GetCurrentTime may be called within an exclusive area.

resolution is lower than the Eth\_TimeStampType resolution resp. range, the remaining bits will

*Description* Returns a time value out of the HW registers according to the capability of the HW. Is the HW

<span id="page-67-6"></span>**[SWS\_EthIf\_00155]**{OBSOLETE} dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails,

<span id="page-67-7"></span>**[SWS\_EthIf\_00156]**{OBSOLETE} dIf development error detection is enabled: the function shall check the parameter [CtrlIdx](#page-67-1) for being valid. If the check fails, the function

<span id="page-67-8"></span>**[SWS\_EthIf\_00157]**{OBSOLETE} dIf development error detection is enabled: the function shall check the parameter [timeQualPtr](#page-67-2) and [timeStampPtr](#page-67-3) for being valid. If the check fails, the function shall raise the development error [ETHIF\\_E\\_PARAM\\_-](#page-48-9)

<span id="page-67-9"></span>**[SWS\_EthIf\_00158]**{OBSOLETE} dThe function shall be pre compile time configurable

<span id="page-67-10"></span>**[SWS\_EthIf\_00473]**{OBSOLETE} dThe EthIf module shall apply appropriate mechanisms to allow calls of [EthIf\\_GetCurrentTime](#page-67-4) API from other partitions than its

68 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

On/Off by the configuration parameter: [EthIfGlobalTimeSupport](#page-191-0).c*()*

*Parameters (in)* CtrlIdx Index of the addresses ETH controller.

<span id="page-68-7"></span><span id="page-68-0"></span>**8.3.18 EthIf\_GetCurrentTimeTuple**

*Service Name* EthIf\_GetCurrentTimeTuple (draft)

)

*Service ID [hex]* 0x95

*Parameters (inout)* None

*Available via* EthIf.h

c*[\(SRS\\_Eth\\_00175\)](#page-21-3)*

*[BSW\\_00386\)](#page-20-1)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_GetCurrentTimeTuple ( uint8 CtrlIdx, uint8 ClkUnitIdx,

*Parameters (out)* currentTimeTuplePtr Current time tuple with the

**Tags:** atp.Status=draft

operation.

*Return value* Std\_ReturnType E\_OK: Current time successfully retrieved

*Description* Reads the current time of the timestamp clock and the current time of the PHC in an atomic

<span id="page-68-1"></span>**[SWS\_EthIf\_00601]**{DRAFT} dIf development error detection is enabled: the function shall check that the service EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT.c*[\(SRS\\_BSW\\_00386\)](#page-20-1)*

<span id="page-68-2"></span>**[SWS\_EthIf\_00602]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-68-3"></span>**[SWS\_EthIf\_00603]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter ClkUnitIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_CLKUNIT\_IDX.c*[\(SRS\\_BSW\\_00386\)](#page-20-1)*

<span id="page-68-4"></span>**[SWS\_EthIf\_00604]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter currentTimeTuplePtr for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_PARAM\_POINTER.c*[\(SRS\\_-](#page-20-1)*

<span id="page-68-5"></span>**[SWS\_EthIf\_00585]**{DRAFT} dThe function [EthIf\\_GetCurrentTimeTuple](#page-68-7) shall forward the call to function <EthDrv>\_GetCurrentTimeTuple by setting the CtrlIdx to the Ethernet controller which is referenced via [EthIfEthCtrlRef](#page-210-0) of the correspond-

69 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

raise the development error ETHIF\_E\_INV\_CTRL\_IDX.c*[\(SRS\\_BSW\\_00386\)](#page-20-1)*

**ple** d

<span id="page-68-6"></span>**[SWS\_EthIf\_91066]**{DRAFT} **Definition of API function EthIf\_GetCurrentTimeTu-**

CtrlIdx Index of Ethernet Controller within the context of the Ethernet Interface which owns the clock unit

• value of the adjustable PHC

to provide the time tuple

<span id="page-68-8"></span>ClkUnitIdx Index of the Clock Unit within the context of the Ethernet Interface

• value of the free-running clock used for timestamping

E\_NOT\_OK: Current time could not be retrieved

TimeTupleType\* currentTimeTuplePtr

ing [EthIfPhysController](#page-208-1) and ClkUnitIdx to Ethernet controller clock unit which is referenced via [EthIfClkUnitRef](#page-213-1) of the given [ClkUnitIdx](#page-68-8).c*[\(SRS\\_Eth\\_00175\)](#page-21-3)*

<span id="page-69-1"></span>**[SWS\_EthIf\_00605]**{DRAFT} dThe function shall be pre compile time configurable On/Off by the configuration parameter: [EthIfGlobalTimeSupport](#page-191-0).c*[\(SRS\\_BSW\\_-](#page-20-6)*

<span id="page-69-4"></span>**[SWS\_EthIf\_00606]**{DRAFT} dThe EthIf module shall apply appropriate mechanisms to allow calls of EthIf\_GetCurrentTimeTuple API from other partitions than its main

<span id="page-69-5"></span>**[SWS\_EthIf\_91062]**{DRAFT} **Definition of API function EthIf\_SetPhcTime** d

const TimeStampType\* timeStampPtr

<span id="page-69-7"></span>CtrlIdx Index of Ethernet Controller within the context of the Ethernet Interface which owns the clock unit ClkUnitIdx Index of the Clock Unit within the context of the Ethernet Interface

E\_NOT\_OK: PHC could not be set

to provide the time tuple

timeStampPtr Time value to which the PHC shall be set

<span id="page-69-2"></span>**[SWS\_EthIf\_00607]**{DRAFT} dIf development error detection is enabled: the function shall check that the service EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT.c*[\(SRS\\_BSW\\_00386\)](#page-20-1)*

<span id="page-69-3"></span>**[SWS\_EthIf\_00608]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

70 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

raise the development error ETHIF\_E\_INV\_CTRL\_IDX.c*[\(SRS\\_BSW\\_00386\)](#page-20-1)*

function, e.g. by providing an EthIf satellite.c*[\(SRS\\_BSW\\_00459\)](#page-20-7)*

*[00171\)](#page-20-6)*

<span id="page-69-6"></span><span id="page-69-0"></span>**8.3.19 EthIf\_SetPhcTime**

*Service ID [hex]* 0x96

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

c*[\(SRS\\_Eth\\_00175\)](#page-21-3)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthIf\_SetPhcTime (draft)

)

*Description* Sets the absolute time of the PHC.

*Syntax* Std\_ReturnType EthIf\_SetPhcTime ( uint8 CtrlIdx, uint8 ClkUnitIdx,

*Return value* Std\_ReturnType E\_OK: PHC successfully set

**Tags:** atp.Status=draft

<span id="page-70-2"></span>**[SWS\_EthIf\_00609]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter ClkUnitIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_CLKUNIT\_IDX.c*[\(SRS\\_BSW\\_00386\)](#page-20-1)*

<span id="page-70-1"></span>**[SWS\_EthIf\_00610]**{DRAFT} dThe function shall be pre compile time configurable On/

<span id="page-70-4"></span>**[SWS\_EthIf\_00586]**{DRAFT} dThe function [EthIf\\_SetPhcTime](#page-69-6) shall forward the call to function <EthDrv>\_SetPhcTime by setting the CtrlIdx to the Ethernet controller which is referenced via [EthIfEthCtrlRef](#page-210-0) of the corresponding [EthIf-](#page-208-1)[PhysController](#page-208-1) and ClkUnitIdx to Ethernet controller clock unit which is refer-

<span id="page-70-3"></span>**[SWS\_EthIf\_00611]**{DRAFT} dThe EthIf module shall apply appropriate mechanisms to allow calls of EthIf\_SetPhcTime API from other partitions than its main function, e.g.

<span id="page-70-5"></span>**[SWS\_EthIf\_91063]**{DRAFT} **Definition of API function EthIf\_SetPhcCorrection** d

<span id="page-70-7"></span>CtrlIdx Index of Ethernet Controller within the context of the Ethernet Interface which owns the clock unit ClkUnitIdx Index of the Clock Unit within the context of the Ethernet Interface

rateDeviation Rate deviation (resolution: 2-41), by which the PHC is requested

E\_NOT\_OK: PHC could not be set

offset Time offset, by which the PHC is requested to be updated.

to provide the time tuple

to be corrected

71 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Off by the configuration parameter: [EthIfPhcSupport](#page-193-0).c*[\(SRS\\_BSW\\_00171\)](#page-20-6)*

enced via [EthIfClkUnitRef](#page-213-1) of the given [ClkUnitIdx](#page-69-7).c*[\(SRS\\_Eth\\_00175\)](#page-21-3)*

by providing an EthIf satellite.c*[\(SRS\\_BSW\\_00459\)](#page-20-7)*

<span id="page-70-6"></span><span id="page-70-0"></span>**8.3.20 EthIf\_SetPhcCorrection**

*Service Name* EthIf\_SetPhcCorrection (draft)

)

*Service ID [hex]* 0x97

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

c*[\(SRS\\_Eth\\_00175\)](#page-21-3)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_SetPhcCorrection ( uint8 CtrlIdx, uint8 ClkUnitIdx, sint32 rateDeviation,

sint32 offset

*Return value* Std\_ReturnType E\_OK: PHC successfully set

*Description* Sets PHC parameters to adapt rate and offset of the PHC. **Tags:** atp.Status=draft

<span id="page-71-2"></span>**[SWS\_EthIf\_00620]**{DRAFT} dIf development error detection is enabled: the function shall check that the service EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT.c*[\(SRS\\_BSW\\_00386\)](#page-20-1)*

<span id="page-71-3"></span>**[SWS\_EthIf\_00621]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-71-4"></span>**[SWS\_EthIf\_00622]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter ClkUnitIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_CLKUNIT\_IDX.c*[\(SRS\\_BSW\\_00386\)](#page-20-1)*

<span id="page-71-1"></span>**[SWS\_EthIf\_00623]**{DRAFT} dThe function shall be pre compile time configurable On/

<span id="page-71-6"></span>**[SWS\_EthIf\_00624]**{DRAFT} dThe function [EthIf\\_SetPhcCorrection](#page-70-6) shall forward the call to function <EthDrv>\_SetPhcTime by setting the CtrlIdx to the Ethernet controller which is referenced via [EthIfEthCtrlRef](#page-210-0) of the corresponding [EthIf-](#page-208-1)[PhysController](#page-208-1) and ClkUnitIdx to Ethernet controller clock unit which is refer-

<span id="page-71-5"></span>**[SWS\_EthIf\_00625]**{DRAFT} dThe EthIf module shall apply appropriate mechanisms to allow calls of EthIf\_SetPhcTime API from other partitions than its main function, e.g.

raise the development error ETHIF\_E\_INV\_CTRL\_IDX.c*[\(SRS\\_BSW\\_00386\)](#page-20-1)*

Off by the configuration parameter: [EthIfPhcSupport](#page-193-0).c*[\(SRS\\_BSW\\_00171\)](#page-20-6)*

enced via [EthIfClkUnitRef](#page-213-1) of the given [ClkUnitIdx](#page-70-7).c*[\(SRS\\_Eth\\_00175\)](#page-21-3)*

<span id="page-71-7"></span>**[SWS\_EthIf\_91064]**{DRAFT} **Definition of API function EthIf\_GetPhcTime** d

CtrlIdx Index of Ethernet Controller within the context of the Ethernet Interface which owns the clock unit ClkUnitIdx Index of the Clock Unit within the context of the Ethernet Interface

<span id="page-71-9"></span>to provide the time tuple timeQualPtr quality of HW time stamp, e.g. based on current drift

TimeStampQualType timeQualPtr, TimeStampType timeStampPtr

timeStampPtr current time stamp

5

72 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

by providing an EthIf satellite.c*[\(SRS\\_BSW\\_00459\)](#page-20-7)*

*Syntax* Std\_ReturnType EthIf\_GetPhcTime ( uint8 CtrlIdx, uint8 ClkUnitIdx,

<span id="page-71-8"></span><span id="page-71-0"></span>**8.3.21 EthIf\_GetPhcTime**

*Service ID [hex]* 0x98

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthIf\_GetPhcTime (draft)

)

4

<span id="page-72-2"></span>**[SWS\_EthIf\_00612]**{DRAFT} dIf development error detection is enabled: the function shall check that the service EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT.c*[\(SRS\\_BSW\\_00386\)](#page-20-1)*

<span id="page-72-3"></span>**[SWS\_EthIf\_00626]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-72-4"></span>**[SWS\_EthIf\_00627]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter ClkUnitIdx for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_CLKUNIT\_IDX.c*[\(SRS\\_BSW\\_00386\)](#page-20-1)*

<span id="page-72-5"></span>**[SWS\_EthIf\_00628]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter timeQualPtr and timeStampPtr for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_PARAM\_POINTER.c

<span id="page-72-6"></span>**[SWS\_EthIf\_00629]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter timeStampPtr and timeStampPtr for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_PARAM\_POINTER.c

<span id="page-72-1"></span>**[SWS\_EthIf\_00630]**{DRAFT} dThe function shall be pre compile time configurable On/

<span id="page-72-8"></span>**[SWS\_EthIf\_00631]**{DRAFT} dThe function [EthIf\\_GetPhcTime](#page-71-8) shall forward the call to function <EthDrv>\_GetPhcTime by setting the CtrlIdx to the Ethernet controller which is referenced via [EthIfEthCtrlRef](#page-210-0) of the corresponding [EthIf-](#page-208-1)[PhysController](#page-208-1) and ClkUnitIdx to Ethernet controller clock unit which is refer-

<span id="page-72-7"></span>**[SWS\_EthIf\_00632]**{DRAFT} dThe EthIf module shall apply appropriate mechanisms to allow calls of EthIf\_GetPhcTime API from other partitions than its main function, e.g.

73 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Off by the configuration parameter: [EthIfPhcSupport](#page-193-0).c*[\(SRS\\_BSW\\_00171\)](#page-20-6)*

enced via [EthIfClkUnitRef](#page-213-1) of the given [ClkUnitIdx](#page-71-9).c*[\(SRS\\_Eth\\_00175\)](#page-21-3)*

by providing an EthIf satellite.c*[\(SRS\\_BSW\\_00459\)](#page-20-7)*

<span id="page-72-9"></span><span id="page-72-0"></span>**8.3.22 EthIf\_SetPpsSignalMode**

raise the development error ETHIF\_E\_INV\_CTRL\_IDX.c*[\(SRS\\_BSW\\_00386\)](#page-20-1)*

E\_NOT\_OK: PHC value could not be retrieved

*Return value* Std\_ReturnType E\_OK: PHC value successfully retrieved

*Description* Returns the current time value out of the HW registers of the PHC

**Tags:** atp.Status=draft

*Available via* EthIf.h

c*[\(SRS\\_Eth\\_00175\)](#page-21-3)*

*[\(SRS\\_BSW\\_00386\)](#page-20-1)*

*[\(SRS\\_BSW\\_00386\)](#page-20-1)*

<span id="page-73-4"></span>**[SWS\_EthIf\_91065]**{DRAFT} **Definition of API function EthIf\_SetPpsSignalMode** d

<span id="page-73-5"></span>CtrlIdx Index of Ethernet Controller within the context of the Ethernet Interface which owns the clock unit ClkUnitIdx Index of the Clock Unit within the context of the Ethernet Interface

FALSE: PPS signal generation is disabled

E\_NOT\_OK: Failed to enable/disable PPS signal generation

to provide the time tuple

signalMode TRUE: PPS signal generation is enabled

*Return value* Std\_ReturnType E\_OK: PPS signal generation successfully enabled/disabled

<span id="page-73-1"></span>**[SWS\_EthIf\_00633]**{DRAFT} dIf development error detection is enabled: the function shall check that the service EthIf\_Init was previously called. If the check fails, the function shall raise the development error ETHIF\_E\_UNINIT.c*[\(SRS\\_BSW\\_00386\)](#page-20-1)*

<span id="page-73-2"></span>**[SWS\_EthIf\_00634]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-73-0"></span>**[SWS\_EthIf\_00635]**{DRAFT} dThe function shall be pre compile time configurable On/

<span id="page-73-3"></span>**[SWS\_EthIf\_00636]**{DRAFT} dThe function [EthIf\\_SetPpsSignalMode](#page-72-9) shall forward the call to function <EthDrv>\_SetPpsSignalMode by setting the CtrlIdx to the Ethernet controller which is referenced via [EthIfEthCtrlRef](#page-210-0) of the corresponding [EthIfPhysController](#page-208-1) and ClkUnitIdx to Ethernet controller clock unit which is referenced via [EthIfClkUnitRef](#page-213-1) of the given [ClkUnitIdx](#page-73-5).c*[\(SRS\\_Eth\\_00175\)](#page-21-3)*

74 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

raise the development error ETHIF\_E\_INV\_CTRL\_IDX.c*[\(SRS\\_BSW\\_00386\)](#page-20-1)*

Off by the configuration parameter: [EthIfPhcSupport](#page-193-0).c*[\(SRS\\_BSW\\_00171\)](#page-20-6)*

*Service Name* EthIf\_SetPpsSignalMode (draft)

)

*Service ID [hex]* 0x99

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

c*[\(SRS\\_Eth\\_00176\)](#page-21-4)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_SetPpsSignalMode ( uint8 CtrlIdx, uint8 ClkUnitIdx, boolean signalMode

*Description* Enables/disables the generation of a PPS signal **Tags:** atp.Status=draft

<span id="page-74-0"></span>**8.3.23 EthIf\_EnableEgressTimeStamp**

*Service Name* EthIf\_EnableEgressTimeStamp

)

*Service ID [hex]* 0x23

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void EthIf\_EnableEgressTimeStamp ( uint8 CtrlIdx, Eth\_BufIdxType BufIdx

network design.

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-48-8).c*()*

<span id="page-74-1"></span>**8.3.24 EthIf\_GetEgressTimeStamp**

*Service Name* EthIf\_GetEgressTimeStamp

)

*Service ID [hex]* 0x24

*Sync/Async* Synchronous

the configuration parameter: [EthIfGlobalTimeSupport](#page-191-0).c*()*

*Syntax* Std\_ReturnType EthIf\_GetEgressTimeStamp ( uint8 CtrlIdx,

Eth\_BufIdxType BufIdx,

*Parameters (in)* CtrlIdx Index of the addresses ETH controller.

<span id="page-74-3"></span>**[SWS\_EthIf\_00160] Definition of API function EthIf\_EnableEgressTimeStamp** d

<span id="page-74-2"></span>BufIdx Index of the message buffer, where Application expects egress

egress time stamp marker and some HW needs it always before transmission. There will be no "disable" functionality, due to the fact, that the message type is always "time stamped" by

time stamping

*Description* Activates egress time stamping on a dedicated message object. Some HW does store once the

**[SWS\_EthIf\_00161]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00162]** dIf development error detection is enabled: the function shall check the parameter [CtrlIdx](#page-74-2) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00164]** dThe function shall be pre compile time configurable On/Off by

<span id="page-74-4"></span>**[SWS\_EthIf\_00166] Definition of API function EthIf\_GetEgressTimeStamp** d

Eth\_TimeStampQualType\* timeQualPtr, Eth\_TimeStampType\* timeStampPtr

5

75 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

4

*Description* Reads back the egress time stamp on a dedicated message object. It must be called within the

**[SWS\_EthIf\_00167]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00168]** dIf development error detection is enabled: the function shall check the parameter [CtrlIdx](#page-75-1) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00169]** dIf development error detection is enabled: the function shall check the parameter [timeQualPtr](#page-75-2) and [timeStampPtr](#page-75-3) for being valid. If the check fails, the function shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

**[SWS\_EthIf\_00170]** dThe function shall be pre compile time configurable On/Off by

<span id="page-75-6"></span>**[SWS\_EthIf\_00172] Definition of API function EthIf\_GetIngressTimeStamp** d

<span id="page-75-5"></span><span id="page-75-4"></span>DataPtr Pointer to the message buffer, where Application expects ingress

time stamping

5

76 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-75-2"></span><span id="page-75-1"></span>BufIdx Index of the message buffer, where the Upper Layer expects egress time stamping

<span id="page-75-3"></span>E\_NOT\_OK: failed to read time stamp.

*Parameters (in)* CtrlIdx Index of the address ETH controller.

*Return value* Std\_ReturnType E\_OK: success

TxConfirmation() function.

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-48-8).c*()*

the configuration parameter: [EthIfGlobalTimeSupport](#page-191-0).c*()*

*Syntax* Std\_ReturnType EthIf\_GetIngressTimeStamp ( uint8 CtrlIdx,

> const Eth\_DataType\* DataPtr, Eth\_TimeStampQualType\* timeQualPtr, Eth\_TimeStampType\* timeStampPtr

*Parameters (in)* CtrlIdx Index of the addresses ETH controller.

<span id="page-75-0"></span>**8.3.25 EthIf\_GetIngressTimeStamp**

*Service Name* EthIf\_GetIngressTimeStamp

)

*Service ID [hex]* 0x25

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (out)* timeQualPtr quality of HW time stamp, e.g. based on current drift timeStampPtr current time stamp

*Reentrancy* Non Reentrant

*Parameters (inout)* None

*Available via* EthIf.h

c*()*

<span id="page-76-3"></span>4

*Description* Reads back the ingress time stamp on a dedicated message object. It must be called within the

**[SWS\_EthIf\_00173]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00174]** dIf development error detection is enabled: the function shall check the parameter [CtrlIdx](#page-75-4) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00175]** dIf development error detection is enabled: the function shall check the parameter [DataPtr](#page-75-5), [timeQualPtr](#page-76-3) and [timeStampPtr](#page-76-4) for being valid. If the check fails, the function shall raise the development error [ETHIF\\_E\\_PARAM\\_-](#page-48-9)

**[SWS\_EthIf\_00176]** dThe function shall be pre compile time configurable On/Off by

<span id="page-76-5"></span>**[SWS\_EthIf\_91102] Definition of API function EthIf\_SwitchPortGroupRequest**

<span id="page-76-1"></span>[EthIf\\_SwitchPortGroupIdxType](#page-52-4) PortGroupIdx,

*Parameters (in)* PortGroupIdx Index of the port group within the context of the Ethernet Interface

5

77 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-76-2"></span>PortMode ETH\_MODE\_DOWN: disable the Ethernet switch port group

ETH\_MODE\_ACTIVE: enable the Ethernet switch port group ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST: enable the

port group and request for a wake-up on the network

<span id="page-76-4"></span>E\_NOT\_OK: failed to read time stamp.

*Parameters (out)* timeQualPtr quality of HW time stamp, e.g. based on current drift timeStampPtr current time stamp

*Return value* Std\_ReturnType E\_OK: success

*Available via* EthIf.h

c*()*

[POINTER](#page-48-9).c*()*

**Mode** d

RxIndication() function.

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-48-8).c*()*

the configuration parameter: [EthIfGlobalTimeSupport](#page-191-0).c*()*

*Syntax* Std\_ReturnType EthIf\_SwitchPortGroupRequestMode (

Eth\_ModeType PortMode

<span id="page-76-0"></span>**8.3.26 EthIf\_SwitchPortGroupRequestMode**

*Service Name* EthIf\_SwitchPortGroupRequestMode

)

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

E\_NOT\_OK: port group mode could not be changed

4

*Description* Request a mode for the EthIfSwtPortGroup. The call shall be forwarded to EthSwt by calling

<span id="page-77-0"></span>**[SWS\_EthIf\_00270]** dIf [EthIf\\_SwitchPortGroupRequestMode](#page-76-1) is called with ETH\_MODE\_DOWN EthIf shall start a timer with EthIfSwitchOffPortTimedelay for all ports of the respective EthIf\_SwitchPortGroup if the mode ETH\_MODE\_DOWN has been requested for all EthIfSwitchPortGroups referencing the port and the current mode is

**[SWS\_EthIf\_00271]** dIf the timer to switch off ports (see [\[SWS\\_EthIf\\_00270\]](#page-77-0)) elapses for a port, EthIf shall call the following functions in the given order for the corresponding

Note: The implementation has to ensure that EthSwtPorts within EthIfSwitchPort-Groups are only disabled if all prior activation request have been withdrawn. This

Rationale: Delaying to switch off EthSwtPorts by EthIfSwitchOffPortTimedelay is needed to ensure a simultaneous switch-off of the Ethernet switch port and the Ethernet hardware (PHY or another Ethernet switch) of the connected communication

1. If the Ethernet hardware of the connected communication partner is an PHY, then the EthIfSwitchOffPortTimedelay cover the time which is needed until the PHY of the connected communication partner will be switched off, due to the NM

2. If the Ethernet hardware of the connected communication partner is an Ethernet switch, then both EthSwtPorts should be switched off in the same point in time to

**[SWS\_EthIf\_00273]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00274]** dIf development error detection is enabled: the function shall check that the provided parameter [PortGroupIdx](#page-76-2) addresses a port group not referenced by any EthIfController. If the check fails, the function shall raise the development

78 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

1. EthSwt\_PortLinkStateRequest with ETHTRCV\_LINK\_STATE\_DOWN

2. EthSwt\_SetSwitchPortMode with ETH\_MODE\_DOWN

could be realized e.g. by a counter mechanism.

EthSwt\_SetSwitchPortMode for all EthSwtPorts referenced by the port group.

*Return value* Std\_ReturnType E\_OK: success

*Available via* EthIf.h

ETH\_MODE\_ACTIVE.c*()*

EthSwtPort:

c*()*

partner:

handling.

avoid link down recognition.

error [ETHIF\\_E\\_INV\\_PORT\\_GROUP\\_IDX](#page-48-14).c*()*

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

c*()*

Rationale: Avoid that a EthIfSwitchPortGroup which shall be controlled by EthIfCon-

<span id="page-78-3"></span>E\_NOT\_OK: Request was rejected

<span id="page-78-7"></span>**[SWS\_EthIf\_91103] Definition of API function EthIf\_StartAllPorts** d

*Syntax* Std\_ReturnType EthIf\_StartAllPorts ( void )

*Return value* Std\_ReturnType E\_OK: Request was accepted

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

*Syntax* Std\_ReturnType EthIf\_SetSwitchMgmtInfo ( uint8 CtrlIdx,

Eth\_BufIdxType BufIdx,

*Description* Request to set all configured and affected EthSwtPorts to ETH\_MODE\_ACTIVE

<span id="page-78-2"></span>**[SWS\_EthIf\_91003] Definition of API function EthIf\_SetSwitchMgmtInfo** d

EthSwt\_MgmtInfoType\* MgmtInfoPtr

<span id="page-78-5"></span>BufIdx Ethernet Tx Buffer index

<span id="page-78-4"></span>CtrlIdx Index of an Ethernet Interface controller

<span id="page-78-6"></span>MgmtInfoPtr Pointer to the management information

5

79 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**[SWS\_EthIf\_00277]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

troller is incidentally called by BswM

*Service Name* EthIf\_StartAllPorts

*Sync/Async* Asynchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

<span id="page-78-0"></span>**8.3.27 EthIf\_StartAllPorts**

*Service ID [hex]* 0x07

*Available via* EthIf.h

<span id="page-78-1"></span>**8.3.28 EthIf\_SetSwitchMgmtInfo**

*Service Name* EthIf\_SetSwitchMgmtInfo

)

*Service ID [hex]* 0x38

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*()*

4

*Description* Provides additional management information along to an Ethernet frame that requires special

**[SWS\_EthIf\_00279]** dThe function shall be pre compile time configurable ON/OFF by

**[SWS\_EthIf\_00280]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2)() was previously called. If the check fails, the

**[SWS\_EthIf\_00281]** dIf development error detection is enabled: the function shall check the parameter [CtrlIdx](#page-78-4) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00282]** dIf development error detection is enabled: the function shall check the parameter [BufIdx](#page-78-5) for being valid. If the check fails, the function shall raise

**[SWS\_EthIf\_00283]** dIf development error detection is enabled: the function shall check the parameter [MgmtInfoPtr](#page-78-6) for being valid. If the check fails, the function

<span id="page-79-1"></span>**[SWS\_EthIf\_91105] Definition of API function EthIf\_GetRxMgmtObject** d

EthSwt\_MgmtObjectType \*\*MgmtObjectPtr

E\_NOT\_OK: Setting of management infos failed

treatment within the Switch. It has to be called between EthIf\_ProvideTxBuffer() and EthIf\_

*Return value* Std\_ReturnType E\_OK: Management infos successfully set

the configuration parameter: [EthIfSwitchManagementSupport](#page-195-0).c*()*

function shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

*Syntax* Std\_ReturnType EthIf\_GetRxMgmtObject ( uint8 CtrlIdx,

*Return value* Std\_ReturnType E\_OK: success

Eth\_DataType\* DataPtr,

*Parameters (in)* CtrlIdx Index of an Ethernet Interface controller

*Description* Request the MgmtObject of the (in this context) unique DataPtr.

DataPtr Ethernet data pointer

*Parameters (out)* \*\*MgmtObjectPtr MgmtObjectPtr Pointer to the management object

80 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

E\_NOT\_OK: management object could not be obtained

raise the development error [ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-48-8).c*()*

the development error [ETHIF\\_E\\_INV\\_PARAM](#page-48-10).c*()*

<span id="page-79-0"></span>**8.3.29 EthIf\_GetRxMgmtObject**

*Service ID [hex]* 0x47

*Parameters (inout)* None

*Available via* EthIf.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* EthIf\_GetRxMgmtObject

)

Transmit() of the related frame.

*Available via* EthIf.h

c*[\(SRS\\_Eth\\_00125\)](#page-20-8)*

c*()*

c*()*

d

<span id="page-80-0"></span>**8.3.30 EthIf\_GetTxMgmtObject**

*Service ID [hex]* 0x48

*Parameters (inout)* None

*Available via* EthIf.h

*Service ID [hex]* 0x39

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* EthIf\_GetTxMgmtObject

)

*Syntax* Std\_ReturnType EthIf\_GetTxMgmtObject ( uint8 CtrlIdx,

Eth\_BufIdxType BufIdx,

*Parameters (in)* CtrlIdx Index of an Ethernet Interface controller

*Parameters (out)* \*\*MgmtObjectPtr Pointer to the management object

*Description* Request the MgmtObject of the (in this context) unique BufIdx.

*Syntax* Std\_ReturnType EthIf\_SwitchEnableTimeStamping ( uint8 CtrlIdx,

> <span id="page-80-3"></span>Eth\_BufIdxType BufIdx, EthSwt\_MgmtInfoType\* MgmtInfo

*Parameters (out)* MgmtInfo Management information

*Return value* Std\_ReturnType E\_OK: success

<span id="page-80-1"></span>**8.3.31 EthIf\_SwitchEnableTimeStamping**

*Service Name* EthIf\_SwitchEnableTimeStamping

)

<span id="page-80-6"></span>**[SWS\_EthIf\_91106] Definition of API function EthIf\_GetTxMgmtObject** d

EthSwt\_MgmtObjectType \*\*MgmtObjectPtr

BufIdx Ethernet Rx Buffer index

<span id="page-80-2"></span>**[SWS\_EthIf\_91007] Definition of API function EthIf\_SwitchEnableTimeStamping**

Interface

5

81 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

time stamping

<span id="page-80-4"></span>CtrlIdx Index of the Ethernet controller within the context of the Ethernet

<span id="page-80-5"></span>BufIdx Index of the message buffer, where Application expects egress

E\_NOT\_OK: management object could not be obtained

E\_NOT\_OK: Enabling of time stamping on egress has been failed

4

*Description* Activates egress time stamping on a dedicated message object, addressed by CtrlIdx and Buf

**[SWS\_EthIf\_00387]** dIf [EthIf\\_SwitchEnableTimeStamping](#page-80-3) is called, the EthIf

**[SWS\_EthIf\_00285]** dThe function shall be pre compile time configurable ON/OFF by

**[SWS\_EthIf\_00286]** dIf development error detection is enabled: the function shall check that the service Eth\_Init was previously called. If the check fails, the func-

**[SWS\_EthIf\_00287]** dIf development error detection is enabled: the function shall check the parameter [CtrlIdx](#page-80-4) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00288]** dIf development error detection is enabled: the function shall check the parameter [BufIdx](#page-80-5) for being valid. If the check fails, the function shall raise

**[SWS\_EthIf\_00289]** dIf development error detection is enabled: the function shall check the parameter [BufIdx](#page-80-5) for being valid. If the check fails, the function shall raise

**[SWS\_EthIf\_00290]** dIf development error detection is enabled: the function shall check the parameter [BufIdx](#page-80-5) for being valid. If the check fails, the function shall raise

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Interface

5

82 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-81-1"></span>**[SWS\_EthIf\_91012] Definition of API function EthIf\_VerifyConfig** d

*Return value* Std\_ReturnType E\_OK: Time stamping on egress successfully enabled

shall call EthSwt\_PortEnableTimeStamp for every port in the group.c*()*

the configuration parameter: [EthIfGlobalTimeSupport](#page-191-0).c*()*

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-48-8).c*()*

the development error [ETHIF\\_E\\_INV\\_PARAM](#page-48-10).c*()*

the development error [ETHIF\\_E\\_INV\\_PARAM](#page-48-10).c*()*

the development error [ETHIF\\_E\\_INV\\_PARAM](#page-48-10).c*()*

*Syntax* Std\_ReturnType EthIf\_VerifyConfig ( uint8 SwitchIdx, boolean\* Result

<span id="page-81-0"></span>**8.3.32 EthIf\_VerifyConfig**

*Service ID [hex]* 0x40

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthIf\_VerifyConfig

)

Idx.

*Available via* EthIf.h

c*[\(SRS\\_Eth\\_00125\)](#page-20-8)*

4 *Parameters (out)* Result Result of verification, TRUE: configureation verified ok, FALSE:

*Description* Forwarded to EthSwt\_VerifyConfig. EthSwt\_VerifyConfig verifies the Switch Configuration

<span id="page-82-1"></span>**[SWS\_EthIf\_00304]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the function shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*[\(SRS\\_BSW\\_00101,](#page-19-20) [SRS\\_-](#page-20-9)*

**[SWS\_EthIf\_00305]** dThe function shall be compile time configurable On/Off by the

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

<span id="page-82-2"></span>**[SWS\_EthIf\_00306]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the function shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*[\(SRS\\_BSW\\_00101,](#page-19-20) [SRS\\_-](#page-20-9)*

**[SWS\_EthIf\_00307]** dThe function shall be compile time configurable On/Off by the

83 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Return value* Std\_ReturnType E\_OK: stopping of frame forwarding succeeded,

configuration parameter: [EthIfSetForwardingModeApi](#page-194-0).c*()*

*Description* Verifies the Switch Configuration. If Configuration is not valid, Switch is reconfigured.

mode True Forwarding enabled, False Forwarding disabled

E\_NOT\_OK: stopping of frame forwarding not succeeded.

<span id="page-82-3"></span>**[SWS\_EthIf\_91013] Definition of API function EthIf\_SetForwardingMode** d

*Return value* Std\_ReturnType E\_OK: Configuration verificaton succeeded,

configuration parameter: [EthIfVerifyConfigApi](#page-196-0).c*()*

*Syntax* Std\_ReturnType EthIf\_SetForwardingMode ( uint8 SwitchIdx, boolean mode

<span id="page-82-0"></span>**8.3.33 EthIf\_SetForwardingMode**

*Service Name* EthIf\_SetForwardingMode

*Service ID [hex]* 0x41

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

c*()*

*[BSW\\_00369\)](#page-20-9)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Available via* EthIf.h

c*()*

*[BSW\\_00369\)](#page-20-9)*

configuraton values found corrupted

depending on the HW-Architecture, HW-capability and the intended accuracy of this verification.

E\_NOT\_OK: Configuration verification not succeeded.

<span id="page-83-0"></span>**8.3.34 EthIf\_GetTrcvSignalQuality**

*Service Name* EthIf\_GetTrcvSignalQuality

<span id="page-83-2"></span>)

Transceiver Driver (EthIfTransceiverIdx).c*()*

*Service ID [hex]* 0x18

*Parameters (inout)* None

*Available via* EthIf.h

c*()*

*Sync/Async* Synchronous

<span id="page-83-4"></span>**[SWS\_EthIf\_91056] Definition of API function EthIf\_GetTrcvSignalQuality** d

<span id="page-83-1"></span>[EthIf\\_SignalQualityResultType\\*](#page-52-5) ResultPtr

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Return value* Std\_ReturnType E\_OK: The signal quality retrieved successfully

*Description* Retrieves the signal quality of the link of the given Ethernet transceiver

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_INV\\_TRCV\\_IDX](#page-48-11).c*()*

raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

<span id="page-83-3"></span>Interface

*Parameters (out)* ResultPtr Pointer to the memory where the signal quality in percent shall be stored.

**[SWS\_EthIf\_00391]** dThe function [EthIf\\_GetTrcvSignalQuality](#page-83-1) shall forward the call to function EthTrcv\_GetPhySignalQuality of the corresponding Ethernet

**[SWS\_EthIf\_00392]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00393]** dIf development error detection is enabled: the function shall check the parameter [TrcvIdx](#page-83-2) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00394]** dIf development error detection is enabled: the function shall check the parameter [ResultPtr](#page-83-3) for being valid. If the check fails, the function shall

84 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

E\_NOT\_OK: The signal quality not retrieved successfully

*Syntax* Std\_ReturnType EthIf\_GetTrcvSignalQuality ( uint8 TrcvIdx,

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

<span id="page-84-0"></span>**8.3.35 EthIf\_GetSwitchPortSignalQuality**

*Service Name* EthIf\_GetSwitchPortSignalQuality

)

Ethernet Switch Driver (EthIfSwitchIdx).c*()*

*Service ID [hex]* 0x1a

*Parameters (inout)* None

*Available via* EthIf.h

disabled) return E\_NOT\_OK.c*()*

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType EthIf\_GetSwitchPortSignalQuality ( uint8 SwitchIdx, uint8 SwitchPortIdx,

for the same SwitchPortIdx.

d

<span id="page-84-5"></span>**[SWS\_EthIf\_91058] Definition of API function EthIf\_GetSwitchPortSignalQuality**

<span id="page-84-1"></span>[EthIf\\_SignalQualityResultType\\*](#page-52-5) ResultPtr

*Reentrancy* Reentrant for different Ethernet switch indexes and Ethernet Switch port indexes. Non reentrant

Interface

*Parameters (out)* ResultPtr Pointer to the memory where the signal quality in percent shall be stored.

**[SWS\_EthIf\_00395]** dThe function [EthIf\\_GetSwitchPortSignalQuality](#page-84-1) shall forward the call to function EthSwt\_GetPortSignalQuality of the corresponding

**[SWS\_EthIf\_00396]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00397]** dIf development error detection is enabled: the function shall check the parameter [SwitchIdx](#page-84-2) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00495]** dIf development error detection is enabled: the function shall check the parameter [SwitchPortIdx](#page-84-3) for being valid. If the check fails, the function shall raise the development error ETHIF\_E\_INV\_PORT\_IDX otherwise (if DET is

**[SWS\_EthIf\_00399]** dIf development error detection is enabled: the function shall check the parameter [ResultPtr](#page-84-4) for being valid. If the check fails, the function shall

85 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Return value* Std\_ReturnType E\_OK: The signal quality retrieved successfully

*Description* Retrieves the signal quality of the link of the given Ethernet switch port

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error ETHIF\_E\_INV\_SWT\_IDX.c*()*

raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

<span id="page-84-2"></span>SwitchIdx Index of the Ethernet switch within the context of the Ethernet

E\_NOT\_OK: The signal quality not retrieved successfully

<span id="page-84-4"></span><span id="page-84-3"></span>SwitchPortIdx Index of the Ethernet switch port within the context of the Ethernet Interface

<span id="page-85-0"></span>**8.3.36 EthIf\_ClearTrcvSignalQuality**

*Service Name* EthIf\_ClearTrcvSignalQuality

<span id="page-85-3"></span>)

*Service ID [hex]* 0x19

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

EthIfTransceiver given by [TrcvIdx](#page-85-3).c*()*

c*()*

**ity** d

*Sync/Async* Synchronous

<span id="page-85-5"></span>**[SWS\_EthIf\_91059] Definition of API function EthIf\_ClearTrcvSignalQuality** d

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

<span id="page-85-2"></span>Interface

**[SWS\_EthIf\_00400]** dThe function [EthIf\\_ClearTrcvSignalQuality](#page-85-2) shall clear the stored signal quality values (see [EthIf\\_SignalQualityResultType](#page-52-5)) of the

**[SWS\_EthIf\_00401]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00402]** dIf development error detection is enabled: the function shall check the parameter [TrcvIdx](#page-85-3) for being valid. If the check fails, the function shall

<span id="page-85-6"></span>**[SWS\_EthIf\_91060] Definition of API function EthIf\_ClearSwitchPortSignalQual-**

*Reentrancy* Reentrant for different Ethernet switch indexes and Ethernet Switch port indexes. Non reentrant

<span id="page-85-4"></span>5

86 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

E\_NOT\_OK: The signal quality cleared not successfully

*Syntax* Std\_ReturnType EthIf\_ClearTrcvSignalQuality ( uint8 TrcvIdx

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value* Std\_ReturnType E\_OK: The signal quality cleared successfully

*Description* Clear the stored signal quality of the link of the given Ethernet transceiver

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_INV\\_TRCV\\_IDX](#page-48-11).c*()*

*Syntax* Std\_ReturnType EthIf\_ClearSwitchPortSignalQuality (

uint8 SwitchIdx, uint8 SwitchPortIdx

for the same SwitchPortIdx.

<span id="page-85-1"></span>**8.3.37 EthIf\_ClearSwitchPortSignalQuality**

*Service Name* EthIf\_ClearSwitchPortSignalQuality

)

*Service ID [hex]* 0x1b

*Sync/Async* Synchronous

4

*Parameters (in)*

c*()*

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

disabled) return E\_NOT\_OK.c*()*

<span id="page-86-0"></span>**8.3.38 EthIf\_SetPhyTestMode**

*Service ID [hex]* 0x17

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous

*Service Name* EthIf\_SetPhyTestMode

)

Interface

**[SWS\_EthIf\_00404]** dThe function [EthIf\\_ClearSwitchPortSignalQuality](#page-85-4) shall clear the stored signal quality values (see [EthIf\\_SignalQualityResult-](#page-52-5)

**[SWS\_EthIf\_00405]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00406]** dIf development error detection is enabled: the function shall check the parameter [SwitchIdx](#page-86-2) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00496]** dIf development error detection is enabled: the function shall check the parameter [SwitchPortIdx](#page-86-3) for being valid. If the check fails, the function shall raise the development error [ETHIF\\_E\\_INV\\_PORT\\_IDX](#page-48-13) otherwise (if DET is

<span id="page-86-5"></span>TrcvIdx Index of the transceiver within the context of the Ethernet

Interface

5

87 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Mode Test mode to be activated

<span id="page-86-1"></span>**[SWS\_EthIf\_91016] Definition of API function EthIf\_SetPhyTestMode** d

<span id="page-86-4"></span>EthTrcv\_PhyTestModeType Mode

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value* Std\_ReturnType E\_OK: The signal quality cleared successfully

*Description* Clear the stored signal quality of the link of the given Ethernet switch port

[Type](#page-52-5)) of the EthSwtPort given by [SwitchIdx](#page-86-2) and [SwitchPortIdx](#page-86-3).c*()*

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_INV\\_SWT\\_IDX](#page-48-12).c*()*

*Syntax* Std\_ReturnType EthIf\_SetPhyTestMode ( uint8 TrcvIdx,

<span id="page-86-2"></span>SwitchIdx Index of the Ethernet switch within the context of the Ethernet

E\_NOT\_OK: The signal quality cleared not successfully

<span id="page-86-3"></span>SwitchPortIdx Index of the Ethernet switch port within the context of the Ethernet Interface

E\_NOT\_OK: The request has not been accepted.

4

**[SWS\_EthIf\_00324]** dThe function [EthIf\\_SetPhyTestMode](#page-86-4) shall forward the call to function EthTrcv\_SetPhyTestMode of the corresponding Ethernet Transceiver

**[SWS\_EthIf\_00325]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00326]** dIf development error detection is enabled: the function shall check the parameter [TrcvIdx](#page-86-5) for being valid. If the check fails, the function shall

<span id="page-87-1"></span>**[SWS\_EthIf\_91018] Definition of API function EthIf\_SetPhyLoopbackMode** d

<span id="page-87-3"></span>TrcvIdx Index of the transceiver within the context of the Ethernet

E\_NOT\_OK: The request has not been accepted.

Interface

**[SWS\_EthIf\_00327]** dThe function [EthIf\\_SetPhyLoopbackMode](#page-87-2) shall forward the call to function EthTrcv\_SetPhyLoopbackMode of the corresponding Ethernet

**[SWS\_EthIf\_00328]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

88 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Mode Loopback mode to be activated

<span id="page-87-2"></span>EthTrcv\_PhyLoopbackModeType Mode

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

*Return value* Std\_ReturnType E\_OK: The request has been accepted

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_INV\\_TRCV\\_IDX](#page-48-11).c*()*

*Syntax* Std\_ReturnType EthIf\_SetPhyLoopbackMode ( uint8 TrcvIdx,

*Description* Activates a given test mode.

*Available via* EthIf.h

Driver (EthIfTransceiverIdx).c*()*

<span id="page-87-0"></span>**8.3.39 EthIf\_SetPhyLoopbackMode**

*Service Name* EthIf\_SetPhyLoopbackMode

)

*Description* Activates a given loopback mode.

Transceiver Driver (EthIfTransceiverIdx).c*()*

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

c*[\(SRS\\_Eth\\_00117\)](#page-20-10)*

*Parameters (in)*

*Sync/Async* Synchronous

c*[\(SRS\\_Eth\\_00117\)](#page-20-10)*

**[SWS\_EthIf\_00329]** dIf development error detection is enabled: the function shall check the parameter [TrcvIdx](#page-87-3) for being valid. If the check fails, the function shall

<span id="page-88-3"></span>TrcvIdx Index of the transceiver within the context of the Ethernet

E\_NOT\_OK: The request has not been accepted

Interface

Mode Transmission mode to be activated

**[SWS\_EthIf\_00388]** dThe function [EthIf\\_SetPhyTxMode](#page-88-2) shall forward the call to function EthTrcv\_SetPhyTxMode of the corresponding Ethernet Transceiver Driver

**[SWS\_EthIf\_00389]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00390]** dIf development error detection is enabled: the function shall check the parameter [TrcvIdx](#page-88-3) for being valid. If the check fails, the function shall

89 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

raise the development error [ETHIF\\_E\\_INV\\_TRCV\\_IDX](#page-48-11).c*()*

*Syntax* Std\_ReturnType EthIf\_SetPhyTxMode ( uint8 TrcvIdx,

<span id="page-88-1"></span>**[SWS\_EthIf\_91061] Definition of API function EthIf\_SetPhyTxMode** d

<span id="page-88-2"></span>EthTrcv\_PhyTxModeType Mode

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_INV\\_TRCV\\_IDX](#page-48-11).c*()*

<span id="page-88-0"></span>**8.3.40 EthIf\_SetPhyTxMode**

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

c*[\(SRS\\_Eth\\_00117\)](#page-20-10)*

(EthIfTransceiverIdx).c*()*

*Parameters (in)*

*Sync/Async* Synchronous

*Service Name* EthIf\_SetPhyTxMode

)

*Description* Activates a given transmission mode.

<span id="page-89-0"></span>**8.3.41 EthIf\_GetCableDiagnosticsResult**

*Service Name* EthIf\_GetCableDiagnosticsResult

<span id="page-89-3"></span>)

*Service ID [hex]* 0x14

*Parameters (inout)* None

*Available via* EthIf.h

c*[\(SRS\\_Eth\\_00117\)](#page-20-10)*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType EthIf\_GetCableDiagnosticsResult (

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

*Description* Retrieves the cable diagnostics result of a given transceiver.

sponding Ethernet Transceiver Driver (EthIfTransceiverIdx).c*()*

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_INV\\_TRCV\\_IDX](#page-48-11).c*()*

raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

<span id="page-89-2"></span>uint8 TrcvIdx,

d

<span id="page-89-1"></span>**[SWS\_EthIf\_91014] Definition of API function EthIf\_GetCableDiagnosticsResult**

EthTrcv\_CableDiagResultType\* ResultPtr

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

<span id="page-89-4"></span>Interface

E\_NOT\_OK: The request has not been accepted

*Parameters (out)* ResultPtr Pointer to the location where the cable diagnostics result shall be stored

**[SWS\_EthIf\_00330]** dThe function [EthIf\\_GetCableDiagnosticsResult](#page-89-2) shall forward the call to function EthTrcv\_GetCableDiagnosticsResult of the corre-

**[SWS\_EthIf\_00331]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00332]** dIf development error detection is enabled: the function shall check the parameter [TrcvIdx](#page-89-3) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00333]** dIf development error detection is enabled: the function shall check the parameter [ResultPtr](#page-89-4) for being valid. If the check fails, the function shall

90 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-90-0"></span>**8.3.42 EthIf\_GetPhyIdentifier**

*Service ID [hex]* 0x15

*Parameters (inout)* None

*Available via* EthIf.h

Driver (EthIfTransceiverIdx).c*()*

c*[\(SRS\\_Eth\\_00117\)](#page-20-10)*

*Parameters (out)*

*Sync/Async* Synchronous

*Service Name* EthIf\_GetPhyIdentifier

)

<span id="page-90-1"></span>**[SWS\_EthIf\_91020] Definition of API function EthIf\_GetPhyIdentifier** d

*Syntax* Std\_ReturnType EthIf\_GetPhyIdentifier ( uint8 TrcvIdx,

> <span id="page-90-2"></span>uint32\* OrgUniqueIdPtr, uint8\* ModelNrPtr, uint8\* RevisionNrPtr

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value* Std\_ReturnType E\_OK: The request has been accepted

22.2.4.3.1 PHY Identifer.

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_INV\\_TRCV\\_IDX](#page-48-11).c*()*

raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

tion shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

<span id="page-90-4"></span>Interface

shall be stored.

stored.

**[SWS\_EthIf\_00334]** dThe function [EthIf\\_GetPhyIdentifier](#page-90-2) shall forward the call to function EthTrcv\_GetPhyIdentifier of the corresponding Ethernet Transceiver

**[SWS\_EthIf\_00335]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00336]** dIf development error detection is enabled: the function shall check the parameter [TrcvIdx](#page-90-3) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00337]** dIf development error detection is enabled: the function shall check the parameter [OrgUniqueIdPtr](#page-90-4) for being valid. If the check fails, the func-

**[SWS\_EthIf\_00338]** dIf development error detection is enabled: the function shall check the parameter [ModelNrPtr](#page-90-5) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00339]** dIf development error detection is enabled: the function shall check the parameter [RevisionNrPtr](#page-90-6) for being valid. If the check fails, the function

91 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Description* Obtains the PHY identifier of the Ethernet Interface according to IEEE 802.3-2015 chapter

<span id="page-90-3"></span>OrgUniqueIdPtr Pointer to the memory where the Organizationally Unique Identifier shall be stored.

<span id="page-90-6"></span>RevisionNrPtr Pointer to the memory where the Revision Number shall be

<span id="page-90-5"></span>ModelNrPtr Pointer to the memory where the Manufacturer's Model Number

E\_NOT\_OK: The request has not been accepted

<span id="page-91-0"></span>**8.3.43 EthIf\_GetBufWRxParams**

*Service Name* EthIf\_GetBufWRxParams

)

*Service ID [hex]* 0x32

*Parameters (inout)* None

*Available via* EthIf.h

*Parameters (in)*

c*()*

Driver.c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_GetBufWRxParams ( uint8 CtrlIdx,

> uint32\* ParamValues, uint8 NumParams

*Parameters (out)* ParamValues Values of the Parameters requested

*Return value* Std\_ReturnType E\_OK: success

the configuration parameter: [EthIfEnableWEthApi](#page-189-1).c*()*

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-48-8).c*()*

raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

Note: The function requires previous reception ([EthIf\\_RxIndication](#page-151-3)).

<span id="page-91-5"></span>**[SWS\_EthIf\_91002] Definition of API function EthIf\_GetBufWRxParams** d

<span id="page-91-1"></span>const WEth\_BufWRxParamIdType\* RxParamIds,

Interface

<span id="page-91-3"></span>RxParamIds IDs of the Parameters to read

*Description* Read out values related to the receive direction of the transceiver for a received packet. For

**[SWS\_EthIf\_00341]** dThe function [EthIf\\_GetBufWRxParams](#page-91-1) shall forward the call to function WEth\_GetBufWRxParams of the respective Wireless Ethernet Controller

**[SWS\_EthIf\_00342]** dThe function shall be pre compile time configurable On/Off by

**[SWS\_EthIf\_00343]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00344]** dIf development error detection is enabled: the function shall check the parameter [CtrlIdx](#page-91-2) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00345]** dIf development error detection is enabled: the function shall check the parameter [RxParamIds](#page-91-3) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00346]** dIf development error detection is enabled: the function shall check the parameter [ParamValues](#page-91-4) for being valid. If the check fails, the function

92 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

example, this could be RSSI or Channel belonging to one single packet.

<span id="page-91-4"></span>NumParams Number of Parameters

<span id="page-91-2"></span>CtrlIdx Index of the Ethernet controller within the context of the Ethernet

E\_NOT\_OK: failed reading parameters

<span id="page-92-0"></span>**8.3.44 EthIf\_GetBufWTxParams**

*Service Name* EthIf\_GetBufWTxParams

)

*Service ID [hex]* 0x31

*Parameters (inout)* None

*Available via* EthIf.h

*Parameters (in)*

c*()*

Driver.c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_GetBufWTxParams ( uint8 CtrlIdx,

> uint32\* ParamValues, uint8 NumParams

*Parameters (out)* ParamValues Values of the Parameters requested

*Return value* Std\_ReturnType E\_OK: success

the configuration parameter: [EthIfEnableWEthApi](#page-189-1).c*()*

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-48-8).c*()*

raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

Note: The function requires previous transmission ([EthIf\\_Transmit](#page-100-2)).

<span id="page-92-5"></span>**[SWS\_EthIf\_91054] Definition of API function EthIf\_GetBufWTxParams** d

<span id="page-92-1"></span>const WEth\_BufWTxParamIdType\* TxParamIds,

<span id="page-92-3"></span>Interface TxParamIds IDs of the Parameter that are requested

*Description* Read out values related to the transmit direction of the transceiver for a transmitted packet.

**[SWS\_EthIf\_00347]** dThe function [EthIf\\_GetBufWTxParams](#page-92-1) shall forward the call to function WEth\_GetBufWTxParams of the respective Wireless Ethernet Controller

**[SWS\_EthIf\_00348]** dThe function shall be pre compile time configurable On/Off by

**[SWS\_EthIf\_00349]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00350]** dIf development error detection is enabled: the function shall check the parameter [CtrlIdx](#page-92-2) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00351]** dIf development error detection is enabled: the function shall check the parameter [TxParamIds](#page-92-3) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00352]** dIf development error detection is enabled: the function shall check the parameter [ParamValues](#page-92-4) for being valid. If the check fails, the function

93 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-92-4"></span>NumParams Number of Parameters that are requested

<span id="page-92-2"></span>CtrlIdx Index of the Ethernet controller within the context of the Ethernet

E\_NOT\_OK: failed reading parameters

<span id="page-93-0"></span>**8.3.45 EthIf\_SetBufWTxParams**

*Service Name* EthIf\_SetBufWTxParams

)

*Service ID [hex]* 0x33

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Parameters (in)*

c*()*

Driver.c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_SetBufWTxParams ( uint8 CtrlIdx,

uint8 NumParams

*Return value* Std\_ReturnType E\_OK: success

single packet.

the configuration parameter: [EthIfEnableWEthApi](#page-189-1).c*()*

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-48-8).c*()*

raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

the development error [ETHIF\\_E\\_INV\\_PARAM](#page-48-10).c*()*

<span id="page-93-1"></span>Eth\_BufIdxType BufIdx,

const uint32\* ParamValues,

<span id="page-93-6"></span>**[SWS\_EthIf\_91017] Definition of API function EthIf\_SetBufWTxParams** d

const WEth\_BufWTxParamIdType\* TxParamIds,

Interface

*Description* Set values related to the transmit direction of the transceiver for a specific buffer (packet to be

**[SWS\_EthIf\_00353]** dThe function [EthIf\\_SetBufWTxParams](#page-93-1) shall forward the call to function WEth\_SetBufWTxParams of the respective Wireless Ethernet Controller

**[SWS\_EthIf\_00354]** dThe function shall be pre compile time configurable On/Off by

**[SWS\_EthIf\_00355]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00356]** dIf development error detection is enabled: the function shall check the parameter [CtrlIdx](#page-93-2) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00357]** dIf development error detection is enabled: the function shall check the parameter [BufIdx](#page-93-3) for being valid. If the check fails, the function shall raise

**[SWS\_EthIf\_00358]** dIf development error detection is enabled: the function shall check the parameter [TxParamIds](#page-93-4) for being valid. If the check fails, the function shall

94 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-93-3"></span>BufIdx Index of the buffer resource

<span id="page-93-2"></span>CtrlIdx Index of the Ethernet controller within the context of the Ethernet

<span id="page-93-5"></span><span id="page-93-4"></span>TxParamIds IDs of the Parameter that are provided to the transmit radio ParamValues Values of the Parameters that are provided to the transmit radio

NumParams Number of Parameters that are provided to the transmit radio

E\_NOT\_OK: failed setting parameter

sent). For example, this can be the desired transmit power or the channel belonging to one

**[SWS\_EthIf\_00359]** dIf development error detection is enabled: the function shall check the parameter [ParamValues](#page-93-5) for being valid. If the check fails, the function

Note: The function requires previous buffer request ([EthIf\\_ProvideTxBuffer](#page-98-2)).

<span id="page-94-1"></span>const WEthTrcv\_SetRadioParamIdType\* ParamIds,

<span id="page-94-5"></span>**[SWS\_EthIf\_91026] Definition of API function EthIf\_SetRadioParams** d

<span id="page-94-3"></span><span id="page-94-2"></span>TrcvId Index of the transceiver ParamIds IDs of the Parameters to set ParamValue Values of the Parameters to set

<span id="page-94-4"></span>NumParams Number of Parameters to set

*Description* Set values related to a transceiver's wireless radio. For example, this could be the selection of

**[SWS\_EthIf\_00360]** dThe function [EthIf\\_SetRadioParams](#page-94-1) shall forward the call to function WEthTrcv\_SetRadioParams of the respective Wireless Ethernet

**[SWS\_EthIf\_00361]** dThe function shall be pre compile time configurable On/Off by

**[SWS\_EthIf\_00362]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00363]** dIf development error detection is enabled: the function shall check the parameter [TrcvId](#page-94-2) for being valid. If the check fails, the function shall raise

**[SWS\_EthIf\_00364]** dIf development error detection is enabled: the function shall check the parameter [ParamIds](#page-94-3) for being valid. If the check fails, the function shall

95 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

E\_NOT\_OK: failed writing parameters

const uint32\* ParamValue,

shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

<span id="page-94-0"></span>**8.3.46 EthIf\_SetRadioParams**

*Service ID [hex]* 0x34

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

Transceiver Driver.c*()*

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthIf\_SetRadioParams

)

*Syntax* Std\_ReturnType EthIf\_SetRadioParams ( uint8 TrcvId,

*Return value* Std\_ReturnType E\_OK: success

the radio settings (channel, ...).

the configuration parameter: [EthIfEnableWEthApi](#page-189-1).c*()*

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

the development error [ETHIF\\_E\\_INV\\_TRCV\\_IDX](#page-48-11).c*()*

uint8 NumParams

**[SWS\_EthIf\_00365]** dIf development error detection is enabled: the function shall check the parameter [ParamValue](#page-94-4) for being valid. If the check fails, the function shall

<span id="page-95-1"></span>const WEthTrcv\_SetChanRxParamIdType\* ParamIds,

<span id="page-95-3"></span>RadioId Index of the Transceiver's Radio (including channel)

E\_NOT\_OK: failed writing parameters

<span id="page-95-6"></span>**[SWS\_EthIf\_91034] Definition of API function EthIf\_SetChanRxParams** d

<span id="page-95-2"></span>TrcvId Index of the transceiver

<span id="page-95-5"></span><span id="page-95-4"></span>ParamIds IDs of the Parameters to set ParamValues Values of the Parameters to set

NumParams Number of Parameters to set

*Description* Set values related to the receive direction of a transceiver's wireless channel. For example, this

**[SWS\_EthIf\_00366]** dThe function [EthIf\\_SetChanRxParams](#page-95-1) shall forward the call to function WEthTrcv\_SetChanRxParams of the respective Wireless Ethernet

**[SWS\_EthIf\_00367]** dThe function [EthIf\\_SetChanRxParams](#page-95-1) shall be pre compile time configurable On/Off by the configuration parameter: [EthIfEnableWEthApi](#page-189-1).c*()*

**[SWS\_EthIf\_00368]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00369]** dIf development error detection is enabled: the function shall check the parameter [TrcvId](#page-95-2) for being valid. If the check fails, the function shall raise

**[SWS\_EthIf\_00370]** dIf development error detection is enabled: the function shall check the parameter [RadioId](#page-95-3) for being valid. If the check fails, the function shall

96 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

could be a channel parameter like the frequency.

const uint32\* ParamValues,

raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

*Syntax* Std\_ReturnType EthIf\_SetChanRxParams ( uint8 TrcvId, uint8 RadioId,

uint8 NumParams

*Return value* Std\_ReturnType E\_OK: success

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

the development error [ETHIF\\_E\\_INV\\_TRCV\\_IDX](#page-48-11).c*()*

raise the development error [ETHIF\\_E\\_INV\\_PARAM](#page-48-10).c*()*

<span id="page-95-0"></span>**8.3.47 EthIf\_SetChanRxParams**

*Service Name* EthIf\_SetChanRxParams

)

*Service ID [hex]* 0x35

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

Transceiver Driver.c*()*

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**[SWS\_EthIf\_00371]** dIf development error detection is enabled: the function shall check the parameter [ParamIds](#page-95-4) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00372]** dIf development error detection is enabled: the function shall check the parameter [ParamValues](#page-95-5) for being valid. If the check fails, the function

<span id="page-96-1"></span>const WEthTrcv\_SetChanTxParamIdType\* TxParamIds,

<span id="page-96-3"></span>RadioId Index of the Transceiver's Radio (including channel)

E\_NOT\_OK: failed writing parameters

<span id="page-96-6"></span>**[SWS\_EthIf\_91042] Definition of API function EthIf\_SetChanTxParams** d

<span id="page-96-2"></span>TrcvId Index of the transceiver

<span id="page-96-5"></span><span id="page-96-4"></span>TxParamIds IDs of the Parameters to set ParamValues Values of the Parameters to set

NumParams Number of Parameters to set

*Description* Set values related to the transmit direction of a transceiver's wireless channel. For example,

**[SWS\_EthIf\_00373]** dThe function [EthIf\\_SetChanTxParams](#page-96-1) shall forward the call to function WEthTrcv\_SetChanTxParams of the respective Wireless Ethernet

**[SWS\_EthIf\_00374]** dThe function shall be pre compile time configurable On/Off by

**[SWS\_EthIf\_00375]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00376]** dIf development error detection is enabled: the function shall check the parameter [TrcvId](#page-96-2) for being valid. If the check fails, the function shall raise

97 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

const uint32\* ParamValues,

raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

*Syntax* Std\_ReturnType EthIf\_SetChanTxParams ( uint8 TrcvId, uint8 RadioId,

uint8 NumParams

*Return value* Std\_ReturnType E\_OK: success

the configuration parameter: [EthIfEnableWEthApi](#page-189-1).c*()*

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

the development error [ETHIF\\_E\\_INV\\_TRCV\\_IDX](#page-48-11).c*()*

this could be the bitrate of a channel.

<span id="page-96-0"></span>**8.3.48 EthIf\_SetChanTxParams**

*Service Name* EthIf\_SetChanTxParams

)

*Service ID [hex]* 0x36

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

Transceiver Driver.c*()*

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

**[SWS\_EthIf\_00377]** dIf development error detection is enabled: the function shall check the parameter [RadioId](#page-96-3) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00378]** dIf development error detection is enabled: the function shall check the parameter [TxParamIds](#page-96-4) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00379]** dIf development error detection is enabled: the function shall check the parameter [ParamValues](#page-96-5) for being valid. If the check fails, the function

<span id="page-97-1"></span>const WEthTrcv\_GetChanRxParamIdType\* ParamIds,

<span id="page-97-3"></span>RadioId Index of the Transceiver's Radio ( including channel)

E\_NOT\_OK: failed reading parameters

<span id="page-97-6"></span>**[SWS\_EthIf\_91050] Definition of API function EthIf\_GetChanRxParams** d

<span id="page-97-2"></span>TrcvId Index of the transceiver

<span id="page-97-4"></span>ParamIds IDs of the Parameters to read

<span id="page-97-5"></span>NumParams Number of Parameters to read

*Description* Read values related to the receive direction of the transceiver. For example, this could be a Channel Busy Ratio (CBR) or the average Channel Idle Time (CIT).

**[SWS\_EthIf\_00380]** dThe function [EthIf\\_GetChanRxParams](#page-97-1) shall forward the call to function WEthTrcv\_GetChanRxParams of the respective Wireless Ethernet

**[SWS\_EthIf\_00381]** dThe function shall be pre compile time configurable On/Off by

**[SWS\_EthIf\_00382]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

98 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

raise the development error [ETHIF\\_E\\_INV\\_PARAM](#page-48-10).c*()*

<span id="page-97-0"></span>**8.3.49 EthIf\_GetChanRxParams**

*Service Name* EthIf\_GetChanRxParams

)

*Service ID [hex]* 0x37

*Parameters (inout)* None

*Available via* EthIf.h

Transceiver Driver.c*()*

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

*Syntax* Std\_ReturnType EthIf\_GetChanRxParams ( uint8 TrcvId, uint8 RadioId,

> uint32\* ParamValues, uint8 NumParams

*Parameters (out)* ParamValues Values of the requested Parameters

*Return value* Std\_ReturnType E\_OK: success

the configuration parameter: [EthIfEnableWEthApi](#page-189-1).c*()*

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

**[SWS\_EthIf\_00383]** dIf development error detection is enabled: the function shall check the parameter [TrcvId](#page-97-2) for being valid. If the check fails, the function shall raise

**[SWS\_EthIf\_00384]** dIf development error detection is enabled: the function shall check the parameter [RadioId](#page-97-3) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00385]** dIf development error detection is enabled: the function shall check the parameter [ParamIds](#page-97-4) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00386]** dIf development error detection is enabled: the function shall check the parameter [ParamValues](#page-97-5) for being valid. If the check fails, the function

<span id="page-98-3"></span>CtrlIdx Index of the Ethernet controller within the context of the Ethernet

<span id="page-98-4"></span>Priority Priority value which shall be used for the 3-bit PCP field of the

<span id="page-98-8"></span><span id="page-98-7"></span>BufIdxPtr Index to the granted buffer resource. To be used for subsequent

BUFREQ\_E\_BUSY: all buffers in use BUFREQ\_E\_OVFL: requested buffer too large

BUFREQ\_E\_NOT\_OK: development error detected

<span id="page-98-5"></span>Interface FrameType Ethernet Frame Type (EtherType)

VLAN tag

requests

**[SWS\_EthIf\_00146]** dIf [CtrlIdx](#page-98-3) refers to an EthIfCtrl where no EthIfVlanID is config-

99 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Parameters (inout)* LenBytePtr in: desired length in bytes, out: granted length in bytes

<span id="page-98-6"></span>BufPtr Pointer to the granted buffer

*Description* Provides access to a transmit buffer of the specified Ethernet controller.

the development error [ETHIF\\_E\\_INV\\_TRCV\\_IDX](#page-48-11).c*()*

raise the development error [ETHIF\\_E\\_INV\\_PARAM](#page-48-10).c*()*

<span id="page-98-0"></span>**8.3.50 EthIf\_ProvideTxBuffer**

*Service ID [hex]* 0x09

*Available via* EthIf.h

*Parameters (in)*

*Parameters (out)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* EthIf\_ProvideTxBuffer

)

raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

*Syntax* BufReq\_ReturnType EthIf\_ProvideTxBuffer ( uint8 CtrlIdx,

uint8 Priority,

uint8\*\* BufPtr, uint16\* LenBytePtr

*Return value* BufReq\_ReturnType BUFREQ\_OK: success

ured, the parameters FrameType and Priority are not used.c*()*

<span id="page-98-2"></span>Eth\_FrameType FrameType,

Eth\_BufIdxType\* BufIdxPtr,

shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

<span id="page-98-1"></span>**[SWS\_EthIf\_00067] Definition of API function EthIf\_ProvideTxBuffer** d

<span id="page-99-1"></span>**[SWS\_EthIf\_00147]** dIf VLAN is used

received from <EthDrv>\_ProvideTxBuffer).

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-48-8).c*()*

raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

• EthIf shall decrement the output granted length by 4 bytes

reject the request for a transmission buffer and return with E\_NOT\_OK.c*()*

net Driver module

c*()*

• EthIf shall increment the input desired length by 4 bytes before calling the Ether-

• EthIf shall store the PCP ([Priority](#page-98-4) parameter), CFI (always 0), VID (configured VLAN ID) and value of the [FrameType](#page-98-5) parameter at the beginning of the buffer

• EthIf shall increment the [BufPtr](#page-98-6) by 4 bytes when returning the granted buffer

<span id="page-99-0"></span>**[SWS\_EthIf\_00068]** dIf the latest accepted controller mode is equal to ETH\_MODE\_AC-TIVE or ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST for the given EthIfController, then the function [EthIf\\_ProvideTxBuffer](#page-98-2) shall forward the call to the respective Ethernet Controller Driver or CanXL Controller Driver. Otherwise the function shall

**[SWS\_EthIf\_00069]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00070]** dIf development error detection is enabled: the function shall check the parameter [CtrlIdx](#page-98-3) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00071]** dIf development error detection is enabled: the function shall check the parameter [BufIdxPtr](#page-98-7) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00072]** dIf development error detection is enabled: the function shall check the parameter [BufPtr](#page-98-6) for being valid. If the check fails, the function shall raise

**[SWS\_EthIf\_00073]** dIf development error detection is enabled: the function shall check the parameter [LenBytePtr](#page-98-8) for being valid. If the check fails, the function shall

100 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-100-0"></span>**8.3.51 EthIf\_Transmit**

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

\_Transmit instead.c*()*

return with E\_NOT\_OK.c*()*

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

*Service Name* EthIf\_Transmit

<span id="page-100-1"></span>**[SWS\_EthIf\_00075] Definition of API function EthIf\_Transmit** d

Eth\_BufIdxType BufIdx, Eth\_FrameType FrameType, boolean TxConfirmation,

const uint8\* PhysAddrPtr

<span id="page-100-3"></span>CtrlIdx Index of the Ethernet controller within the context of the Ethernet

<span id="page-100-5"></span>PhysAddrPtr Physical target address (MAC address) in network byte order

E\_NOT\_OK: transmission failed

Interface

TxConfirmation Activates transmission confirmation

<span id="page-100-6"></span>**[SWS\_EthIf\_00250]** dIf [CtrlIdx](#page-100-3) refers to an EthIfCtrl where an EthIfVlanID is configured, the parameters FrameType is not used, and 0x8100 is provided to <EthDrv>

**[SWS\_EthIf\_00076]** dIf the latest accepted controller mode is equal to ETH\_MODE\_AC-TIVE or ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST for the given EthIfController, then the function [EthIf\\_Transmit](#page-100-2) shall forward the call to the respective Ethernet Controller Driver. Otherwise the function shall reject the request for a transmission and

**[SWS\_EthIf\_00077]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00078]** dIf development error detection is enabled: the function shall check the parameter [CtrlIdx](#page-100-3) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00079]** dIf development error detection is enabled: the function shall check the parameter [BufIdx](#page-100-4) for being valid. If the check fails, the function shall raise

101 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-100-4"></span>BufIdx Index of the buffer resource FrameType Ethernet frame type

LenByte Data length in byte

*Syntax* Std\_ReturnType EthIf\_Transmit (

)

<span id="page-100-2"></span>uint8 CtrlIdx,

uint16 LenByte,

*Reentrancy* Reentrant for different buffer indexes and Ctrl indexes

*Return value* Std\_ReturnType E\_OK: success

*Description* Triggers transmission of a previously filled transmit buffer

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-48-8).c*()*

the development error [ETHIF\\_E\\_INV\\_PARAM](#page-48-10).c*()*

**[SWS\_EthIf\_00080]** dIf development error detection is enabled: the function shall check the parameter [PhysAddrPtr](#page-100-5) for being valid. If the check fails, the function

<span id="page-101-2"></span>**[SWS\_EthIf\_91137]**{DRAFT} **Definition of API function EthIf\_ImmediateTransmit**

<span id="page-101-6"></span>**[SWS\_EthIf\_00614]**{DRAFT} dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the

<span id="page-101-7"></span>**[SWS\_EthIf\_00615]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-101-8"></span>**[SWS\_EthIf\_00616]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter DataPtr for being valid. If the check fails, the function shall

102 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-101-5"></span>PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK:Transmit request has been rejected.

shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

<span id="page-101-4"></span><span id="page-101-0"></span>**8.3.52 EthIf\_ImmediateTransmit**

*Service Name* EthIf\_ImmediateTransmit (draft)

)

*Description* Request transmission of a PDU.

**Tags:** atp.Status=draft

function shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-48-8).c*()*

raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

*Service ID [hex]* 0x9a

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

<span id="page-101-3"></span><span id="page-101-1"></span>**8.3.53 EthIf\_ReleaseRxBuffer**

c*[\(SRS\\_Eth\\_00169\)](#page-21-1)*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType EthIf\_ImmediateTransmit ( PduIdType TxPduId,

const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

d

<span id="page-102-1"></span>**[SWS\_EthIf\_91138]**{DRAFT} **Definition of API function EthIf\_ReleaseRxBuffer** d

<span id="page-102-6"></span>**[SWS\_EthIf\_00617]**{DRAFT} dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the

<span id="page-102-7"></span>**[SWS\_EthIf\_00618]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-102-8"></span>**[SWS\_EthIf\_00619]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter DataPtr for being valid. If the check fails, the function shall

*Service Name* EthIf\_ReleaseRxBuffer (draft)

<span id="page-102-2"></span>)

*Service ID [hex]* 0x9b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

<span id="page-102-0"></span>**8.3.54 EthIf\_GetVersionInfo**

*Service ID [hex]* 0x0b

*Return value* None

*Available via* EthIf.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* EthIf\_GetVersionInfo

*Syntax* void EthIf\_GetVersionInfo (

<span id="page-102-4"></span>)

c*[\(SRS\\_Eth\\_00169\)](#page-21-1)*

*Sync/Async* Synchronous

*Syntax* void EthIf\_ReleaseRxBuffer (

PduIdType RxPduId

**Tags:** atp.Status=draft

function shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-48-8).c*()*

raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

<span id="page-102-5"></span>**[SWS\_EthIf\_00082] Definition of API function EthIf\_GetVersionInfo** d

*Parameters (out)* VersionInfoPtr Version information of this module

*Description* Returns the version information of this module

<span id="page-102-3"></span>Std\_VersionInfoType\* VersionInfoPtr

103 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId *Parameters (in)* RxPduId Identifier of the received PDU.

*Description* Indication from the upper layer to release the lower layer reception buffer.

Ethernet switch is disabled ETH\_MODE\_ACTIVE: The Ethernet

E\_NOT\_OK: The mode of the indexed switch port could not be

switch port of the given Ethernet switch is enabled

ETHSWT\_STATE\_UNINIT or ETHSWT\_STATE\_INIT.

obtained, or the function is called in state

**[SWS\_EthIf\_00127]** dIf development error detection is enabled: the function shall check the parameter [VersionInfoPtr](#page-102-4) for being valid. If the check fails, the func-

tion shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

*Syntax* Std\_ReturnType EthIf\_GetSwitchPortMode ( uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_ModeType\* PortModePtr

<span id="page-103-4"></span>**[SWS\_EthIf\_91107] Definition of API function EthIf\_GetSwitchPortMode** d

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

**[SWS\_EthIf\_00415]** dThe function [EthIf\\_GetSwitchPortMode](#page-103-2) shall forward the call to function EthSwt\_GetSwitchPortMode of the corresponding Ethernet Switch

<span id="page-103-5"></span>**[SWS\_EthIf\_91108] Definition of API function EthIf\_GetTransceiverMode** d

5

104 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Parameters (out)* PortModePtr ETH\_MODE\_DOWN: The Ethernet switch port of the given

<span id="page-103-0"></span>**8.3.55 EthIf\_GetSwitchPortMode**

*Service Name* EthIf\_GetSwitchPortMode

<span id="page-103-2"></span>)

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the mode of the indexed switch port

*Service ID [hex]* 0x49

*Parameters (inout)* None

*Available via* EthIf.h

Driver (EthIfSwitchIdx).c*()*

*Service ID [hex]* 0x4a

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-103-1"></span>**8.3.56 EthIf\_GetTransceiverMode**

*Service Name* EthIf\_GetTransceiverMode

)

*Syntax* Std\_ReturnType EthIf\_GetTransceiverMode ( uint8 TrcvIdx,

<span id="page-103-3"></span>Eth\_ModeType\* TrcvModePtr

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

4

*Parameters (out)* TrcvModePtr ETH\_MODE\_DOWN: the transceiver is disabled ETH\_MODE\_

<span id="page-104-2"></span>**[SWS\_EthIf\_00417]** dThe function [EthIf\\_GetTransceiverMode](#page-103-3) shall forward the call to function <EthTrcv>\_GetTransceiverMode of the corresponding Ethernet

<span id="page-104-3"></span>**[SWS\_EthIf\_91109] Definition of API function EthIf\_SwitchPortGetLinkState** d

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

*Parameters (out)* LinkStatePtr ETHTRCV\_LINK\_STATE\_DOWN: Switch port is disconnected

**[SWS\_EthIf\_00419]** dThe function [EthIf\\_SwitchPortGetLinkState](#page-104-1) shall forward the call to function EthSwt\_GetLinkState of the corresponding Ethernet

105 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-104-1"></span>EthTrcv\_LinkStateType\* LinkStatePtr

Transceiver Driver

ACTIVE: the transceiver is enable

E\_NOT\_OK: transceiver could not be initialized

ETHTRCV\_LINK\_STATE\_ACTIVE: Switch port is connected

E\_NOT\_OK: Link state of the indexed switch port could not be

ETHSWT\_STATE\_UNINIT or ETHSWT\_STATE\_INIT.

obtained, or the function is called in state

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Parameters (inout)* None

*Available via* EthIf.h

c*()*

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the state of the indexed transceiver

Transceiver Driver (EthIfTransceiverIdx).c*()*

<span id="page-104-0"></span>**8.3.57 EthIf\_SwitchPortGetLinkState**

*Service Name* EthIf\_SwitchPortGetLinkState

)

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the link state of the indexed switch port

*Service ID [hex]* 0x4b

*Parameters (inout)* None

*Available via* EthIf.h

Switch Driver (EthIfSwitchIdx).c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_SwitchPortGetLinkState ( uint8 SwitchIdx, uint8 SwitchPortIdx,

<span id="page-105-0"></span>**8.3.58 EthIf\_TransceiverGetLinkState**

*Service Name* EthIf\_TransceiverGetLinkState

)

Transceiver Driver (EthIfTransceiverIdx).c*()*

<span id="page-105-1"></span>**8.3.59 EthIf\_SwitchPortGetBaudRate**

*Service Name* EthIf\_SwitchPortGetBaudRate

)

*Service ID [hex]* 0x4d

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_SwitchPortGetBaudRate ( uint8 SwitchIdx, uint8 SwitchPortIdx,

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the link state of the indexed transceiver

*Service ID [hex]* 0x4c

*Parameters (inout)* None

*Available via* EthIf.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-105-5"></span>**[SWS\_EthIf\_91110] Definition of API function EthIf\_TransceiverGetLinkState** d

<span id="page-105-2"></span>EthTrcv\_LinkStateType\* LinkStatePtr

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Parameters (out)* LinkStatePtr ETHTRCV\_LINK\_STATE\_DOWN: transceiver is disconnected

<span id="page-105-4"></span>**[SWS\_EthIf\_00421]** dThe function [EthIf\\_TransceiverGetLinkState](#page-105-2) shall forward the call to function <EthTrcv>\_GetLinkState of the corresponding Ethernet

<span id="page-105-6"></span>**[SWS\_EthIf\_91111] Definition of API function EthIf\_SwitchPortGetBaudRate** d

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

5

106 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-105-3"></span>EthTrcv\_BaudRateType\* BaudRatePtr

*Parameters (out)* BaudRatePtr ETHTRCV\_BAUD\_RATE\_10MBIT: 10MBit connection

Transceiver Driver

ETHTRCV\_LINK\_STATE\_ACTIVE: transceiver is connected

ETHTRCV\_BAUD\_RATE\_100MBIT: 100MBit connection ETHTRCV\_BAUD\_RATE\_1000MBIT: 1000MBit connection ETHTRCV\_BAUD\_RATE\_2500MBIT: 2500MBit connection

E\_NOT\_OK: transceiver could not be initialized

*Syntax* Std\_ReturnType EthIf\_TransceiverGetLinkState ( uint8 TrcvIdx,

E\_NOT\_OK: Baud rate of the indexed switch port could not be

ETHSWT\_STATE\_UNINIT or ETHSWT\_STATE\_INIT.

obtained, or the function is called in state

4

**[SWS\_EthIf\_00423]** dThe function [EthIf\\_SwitchPortGetBaudRate](#page-105-3) shall forward the call to function EthSwt\_GetBaudRate of the corresponding Ethernet Switch

<span id="page-106-2"></span>**[SWS\_EthIf\_91112] Definition of API function EthIf\_TransceiverGetBaudRate** d

<span id="page-106-1"></span>EthTrcv\_BaudRateType\* BaudRatePtr

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Parameters (out)* BaudRatePtr ETHTRCV\_BAUD\_RATE\_10MBIT: 10MBit connection

**[SWS\_EthIf\_00426]** dThe function [EthIf\\_TransceiverGetBaudRate](#page-106-1) shall forward the call to function EthTrcv\_GetBaudRate of the corresponding Ethernet

107 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Transceiver Driver

ETHTRCV\_BAUD\_RATE\_100MBIT: 100MBit connection ETHTRCV\_BAUD\_RATE\_1000MBIT: 1000MBit connection ETHTRCV\_BAUD\_RATE\_2500MBIT: 2500MBit connection

E\_NOT\_OK: transceiver could not be initialized

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the baud rate of the indexed switch port

*Available via* EthIf.h

Driver (EthIfSwitchIdx).c*()*

*Service ID [hex]* 0x4e

*Parameters (inout)* None

*Available via* EthIf.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-106-0"></span>**8.3.60 EthIf\_TransceiverGetBaudRate**

*Service Name* EthIf\_TransceiverGetBaudRate

)

*Return value* Std\_ReturnType E\_OK: success

Transceiver Driver (EthIfTransceiverIdx).c*()*

*Description* Obtains the baud rate of the indexed transceiver

*Syntax* Std\_ReturnType EthIf\_TransceiverGetBaudRate ( uint8 TrcvIdx,

c*()*

ETHTRCV\_DUPLEXMODE\_FULL: full duplex connection

ETHSWT\_STATE\_UNINIT or ETHSWT\_STATE\_INIT.

obtained, or the function is called in state

E\_NOT\_OK: duplex mode of the indexed switch port could not be

<span id="page-107-0"></span>**8.3.61 EthIf\_SwitchPortGetDuplexMode**

*Service Name* EthIf\_SwitchPortGetDuplexMode

)

*Return value* Std\_ReturnType E\_OK: success

*Description* Obtains the duplex mode of the indexed switch port

*Service ID [hex]* 0x4f

*Parameters (inout)* None

*Available via* EthIf.h

Switch Driver (EthIfSwitchIdx).c*()*

<span id="page-107-1"></span>**8.3.62 EthIf\_TransceiverGetDuplexMode**

*Service Name* EthIf\_TransceiverGetDuplexMode

)

*Service ID [hex]* 0x50

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_TransceiverGetDuplexMode ( uint8 TrcvIdx,

c*()*

d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_SwitchPortGetDuplexMode ( uint8 SwitchIdx, uint8 SwitchPortIdx,

<span id="page-107-4"></span>**[SWS\_EthIf\_91113] Definition of API function EthIf\_SwitchPortGetDuplexMode** d

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

**[SWS\_EthIf\_00428]** dThe function [EthIf\\_SwitchPortGetDuplexMode](#page-107-2) shall forward the call to function EthSwt\_GetDuplexMode of the corresponding Ethernet

<span id="page-107-5"></span>**[SWS\_EthIf\_91114] Definition of API function EthIf\_TransceiverGetDuplexMode**

EthTrcv\_DuplexModeType\* DuplexModePtr

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Parameters (out)* DuplexModePtr ETHTRCV\_DUPLEX\_MODE\_HALF: half duplex connections

5

108 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-107-3"></span>Transceiver Driver

ETHTRCV\_DUPLEX\_MODE\_FULL: full duplex connection

*Parameters (out)* DuplexModePtr ETHTRCV\_DUPLEX\_MODE\_HALF: half duplex connections

<span id="page-107-2"></span>EthTrcv\_DuplexModeType\* DuplexModePtr

4

**[SWS\_EthIf\_00430]** dThe function [EthIf\\_TransceiverGetDuplexMode](#page-107-3) shall forward the call to function EthTrcv\_GetDuplexMode of the corresponding Ethernet

<span id="page-108-2"></span>**[SWS\_EthIf\_91115] Definition of API function EthIf\_SwitchPortGetCounterValues**

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

*Parameters (out)* CounterPtr counter values according to IETF RFC 1757, RFC 1643 and RFC 2233.

*Description* Reads a list with drop counter values of the corresponding port of the switch. The meaning of

**[SWS\_EthIf\_00432]** dThe function [EthIf\\_SwitchPortGetCounterValues](#page-108-1) shall forward the call to function EthSwt\_GetCounterValues of the corresponding Ether-

109 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

these values is described at Eth\_CounterType.

E\_NOT\_OK: counter values read failure

E\_NOT\_OK: transceiver could not be initialized

*Return value* Std\_ReturnType E\_OK: success

Transceiver Driver (EthIfTransceiverIdx).c*()*

<span id="page-108-0"></span>**8.3.63 EthIf\_SwitchPortGetCounterValues**

*Service Name* EthIf\_SwitchPortGetCounterValues

<span id="page-108-1"></span>)

*Return value* Std\_ReturnType E\_OK: success

*Service ID [hex]* 0x51

*Parameters (inout)* None

*Available via* EthIf.h

net Switch Driver (EthIfSwitchIdx).c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_SwitchPortGetCounterValues ( uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_CounterType\* CounterPtr

*Available via* EthIf.h

c*()*

d

c*()*

*Description* Obtains the duplex mode of the indexed transceiver

<span id="page-109-0"></span>**8.3.64 EthIf\_SwitchPortGetRxStats**

*Service Name* EthIf\_SwitchPortGetRxStats

<span id="page-109-2"></span>)

*Return value* Std\_ReturnType E\_OK: success

are derived from the IETF RFC2819.

*Syntax* Std\_ReturnType EthIf\_SwitchPortGetTxStats ( uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_TxStatsType\* TxStatsPtr

*Service ID [hex]* 0x52

*Parameters (inout)* None

*Available via* EthIf.h

<span id="page-109-1"></span>**8.3.65 EthIf\_SwitchPortGetTxStats**

*Service Name* EthIf\_SwitchPortGetTxStats

<span id="page-109-3"></span>)

*Parameters (in)* SwitchIdx –

*Return value* Std\_ReturnType E\_OK: success

*Description* List of values to read statistic values for transmission.

*Service ID [hex]* 0x53

*Parameters (inout)* None

*Available via* EthIf.h

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

(EthIfSwitchIdx).c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_SwitchPortGetRxStats ( uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_RxStatsType\* RxStatsPtr

<span id="page-109-4"></span>**[SWS\_EthIf\_91116] Definition of API function EthIf\_SwitchPortGetRxStats** d

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

Monitoring Management Information Base)

E\_NOT\_OK: drop counter could not be obtained

*Parameters (out)* RxStatsPtr List of values according to IETF RFC 2819 (Remote Network

*Description* Returns a list of statistic counters defined with Eth\_RxTatsType. The majority of these Counters

**[SWS\_EthIf\_00434]** dThe function [EthIf\\_SwitchPortGetRxStats](#page-109-2) shall forward the call to function EthSwt\_GetRxStats of the corresponding Ethernet Switch Driver

<span id="page-109-5"></span>**[SWS\_EthIf\_91117] Definition of API function EthIf\_SwitchPortGetTxStats** d

SwitchPortIdx Index of the port at the addressed switch

110 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

E\_NOTOK: Tx-statistics could not be obtained

*Parameters (out)* TxStatsPtr List of values to read statistic values for transmission.

**[SWS\_EthIf\_00436]** dThe function [EthIf\\_SwitchPortGetTxStats](#page-109-3) shall forward the call to function EthSwt\_GetTxStats of the corresponding Ethernet Switch Driver

<span id="page-110-4"></span>**[SWS\_EthIf\_91118] Definition of API function EthIf\_SwitchPortGetTxError**

Eth\_TxErrorCounterValuesType\* TxStatsPtr

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Drive SwitchPortIdx Index of the port at the addressed switch

**[SWS\_EthIf\_00438]** dThe function [EthIf\\_SwitchPortGetTxErrorCounterVal](#page-110-2)[ues](#page-110-2) shall forward the call to function EthSwt\_GetTxErrorCounterValues of the

<span id="page-110-5"></span>**[SWS\_EthIf\_91119] Definition of API function EthIf\_SwitchPortGetMacLearning**

EthSwt\_MacLearningType\* MacLearningModePtr

<span id="page-110-3"></span>5

111 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

transmission.

E\_NOTOK: Tx-statistics could not be obtained

*Parameters (out)* TxStatsPtr List of values to read statistic error counter values for

*Description* List of values to read statistic error counter values for transmission from.

*Syntax* Std\_ReturnType EthIf\_SwitchPortGetMacLearningMode (

uint8 SwitchIdx, uint8 SwitchPortIdx,

*Syntax* Std\_ReturnType EthIf\_SwitchPortGetTxErrorCounterValues (

<span id="page-110-0"></span>**8.3.66 EthIf\_SwitchPortGetTxErrorCounterValues**

*Service Name* EthIf\_SwitchPortGetTxErrorCounterValues

*Return value* Std\_ReturnType E\_OK: success,

corresponding Ethernet Switch Driver (EthIfSwitchIdx).c*()*

<span id="page-110-1"></span>**8.3.67 EthIf\_SwitchPortGetMacLearningMode**

*Service Name* EthIf\_SwitchPortGetMacLearningMode

)

*Service ID [hex]* 0x55

)

<span id="page-110-2"></span>uint8 SwitchIdx, uint8 SwitchPortIdx,

c*()*

(EthIfSwitchIdx).c*()*

**CounterValues** d

*Service ID [hex]* 0x54

*Parameters (inout)* None

*Available via* EthIf.h

c*()*

**Mode** d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

4

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

shall be learned in software or hardware.

3.) Software learning enabled. Note: This feature is hardware dependent, i.e. the switch

E\_NOT\_OK: configuration could be persistently reset

*Parameters (out)* MacLearningModePtr Defines whether MAC addresses shall be learned and if they

*Description* Returns the MAC learning mode, i.e. 1.) HW learning enabled, 2.) Hardware learning disabled,

**[SWS\_EthIf\_00440]** dThe function [EthIf\\_SwitchPortGetMacLearningMode](#page-110-3) shall forward the call to function EthSwt\_GetMacLearningMode of the correspond-

<span id="page-111-2"></span>**[SWS\_EthIf\_91120] Definition of API function EthIf\_GetSwitchPortIdentifier** d

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver SwitchPortIdx Index of the port at the addressed switch

> OrgUniqueIdPtr Pointer to the memory where the Organizationally Unique Identifier (OUI) shall be stored. ModelNrPtr Pointer to the memory where the Manufacturer's Model Number

RevisionNrPtr Pointer to the memory where the Revision Number shall be

transceiver could be read.

E\_NOT\_OK: organizationally unique identifier of the Ethernet transceiver could not be obtained (i.e. OUI is not available).

shall be stored.

stored.

112 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Return value* Std\_ReturnType E\_OK: organizationally unique identifier of the Ethernet

*Description* This function retrieves the OUI (24 bit) of the indexed Ethernet switch port.

*Syntax* Std\_ReturnType EthIf\_GetSwitchPortIdentifier ( uint8 SwitchIdx, uint8 SwitchPortIdx, uint32\* OrgUniqueIdPtr, uint8\* ModelNrPtr, uint8\* RevisionNrPtr

hardware needs to support the different learning modes

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Return value* Std\_ReturnType E\_OK: success

ing Ethernet Switch Driver (EthIfSwitchIdx).c*()*

<span id="page-111-0"></span>**8.3.68 EthIf\_GetSwitchPortIdentifier**

*Service Name* EthIf\_GetSwitchPortIdentifier

<span id="page-111-1"></span>)

*Service ID [hex]* 0x56

*Parameters (inout)* None

*Available via* EthIf.h

*Parameters (out)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None

*Available via* EthIf.h

c*()*

**[SWS\_EthIf\_00442]** dThe function [EthIf\\_GetSwitchPortIdentifier](#page-111-1) shall forward the call to function EthSwt\_GetPortIdentifier of the corresponding Eth-

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

Identifier shall be stored.

switch. This function shall provide the OUI of Ethernet switch. The OUI has a size of 24 bit. If a ethernet switch can provide the OUI the 8 most significant bits of the OUI shall be set to 0x00xxxxxx. If a Ethernet switch can not provide the OUI the 8 most significant bits of the OUI

E\_NOT\_OK: organizationally unique identifier of the Ethernet switch could not be read (i.e. no OUI is available for this Ethernet

could be read.

*Parameters (out)* OrgUniqueIdPtr Pointer to the memory where the Organizationally Unique

*Return value* Std\_ReturnType E\_OK: organizationally unique identifier of the Ethernet switch

switch) *Description* Obtain the Organizationally Unique Identifier that is given by the IEEE of the indexed Ethernet

**[SWS\_EthIf\_00444]** dThe function [EthIf\\_GetSwitchIdentifier](#page-112-2) shall forward the call to function EthSwt\_GetSwitchIdentifier of the corresponding Ethernet

<span id="page-112-5"></span>**[SWS\_EthIf\_91122] Definition of API function EthIf\_WritePortMirrorConfiguration**

<span id="page-112-3"></span>5

113 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

const EthSwt\_PortMirrorCfgType\* PortMirrorConfigurationPtr

*Syntax* Std\_ReturnType EthIf\_WritePortMirrorConfiguration ( uint8 MirroredSwitchIdx,

<span id="page-112-4"></span>**[SWS\_EthIf\_91121] Definition of API function EthIf\_GetSwitchIdentifier** d

*Syntax* Std\_ReturnType EthIf\_GetSwitchIdentifier ( uint8 SwitchIdx, uint32\* OrgUniqueIdPtr

shall be set to 0xFFxxxxxx.

ernet Switch Driver (EthIfSwitchIdx).c*()*

<span id="page-112-0"></span>**8.3.69 EthIf\_GetSwitchIdentifier**

*Service Name* EthIf\_GetSwitchIdentifier

*Service ID [hex]* 0x57

*Parameters (inout)* None

*Available via* EthIf.h

Switch Driver (EthIfSwitchIdx).c*()*

<span id="page-112-1"></span>**8.3.70 EthIf\_WritePortMirrorConfiguration**

*Service Name* EthIf\_WritePortMirrorConfiguration

)

*Service ID [hex]* 0x58

c*()*

d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-112-2"></span>)

Driver, where the Ethernet switch port is located, that has to be

E\_NOT\_OK: the port mirror configuration for the indexed Ethernet switch port was not written. (i.e. indexed ethernet switch is not

<span id="page-113-1"></span>Switch Driver, where the Ethernet switch ports are located, that

Pointer to the memory where the port configuration shall be

E\_NOT\_OK: the port mirror configuration for the indexed Ethernet switch was not red successfully. (i.e. indexed Ethernet switch is

ETHSWT\_PORT\_MIRRORING\_CONFIGURATION\_NOT\_- SUPPORTED: port mirroring configuration is not supported by Ethernet switch driver or by the Ethernet switch hardware

4

mirrored

available)

*Description* Store the given port mirror configuration in a shadow buffer in the Ethernet switch driver for the

**[SWS\_EthIf\_00446]** dThe function [EthIf\\_WritePortMirrorConfiguration](#page-112-3) shall forward the call to function EthSwt\_WritePortMirrorConfiguration of the

<span id="page-113-2"></span>**[SWS\_EthIf\_91123] Definition of API function EthIf\_ReadPortMirrorConfiguration**

*Parameters (in)* MirroredSwitchIdx Index of the Ethernet switch within the context of the Ethernet

stored. *Return value* Std\_ReturnType E\_OK: the port mirror configuration for the indexed Ethernet

114 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

not available) 5

EthSwt\_PortMirrorCfgType\* PortMirrorConfigurationPtr

have to be mirrored

switch port was red successfully.

–

*Return value* Std\_ReturnType E\_OK: the port mirror configuration for the indexed Ethernet

PortMirrorConfiguration

given MirroredSwitchIdx.

corresponding Ethernet Switch Driver (EthIfSwitchIdx).c*()*

*Syntax* Std\_ReturnType EthIf\_ReadPortMirrorConfiguration ( uint8 MirroredSwitchIdx,

<span id="page-113-0"></span>**8.3.71 EthIf\_ReadPortMirrorConfiguration**

*Service Name* EthIf\_ReadPortMirrorConfiguration

)

*Service ID [hex]* 0x59

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (out)* PortMirrorConfiguration Ptr

Ptr

MirroredSwitchIdx Index of the switch within the context of the Ethernet Switch

switch port was written.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

c*()*

d

*Parameters (in)*

4

**[SWS\_EthIf\_00448]** dThe function [EthIf\\_ReadPortMirrorConfiguration](#page-113-1) shall forward the call to function EthSwt\_ReadPortMirrorConfiguration of the corre-

<span id="page-114-2"></span>**[SWS\_EthIf\_91124] Definition of API function EthIf\_DeletePortMirrorConfigura-**

*Reentrancy* Reentrant Reentrant for different MirroredSwitchIdx. Non reentrant for the same SwitchIdx. *Parameters (in)* MirroredSwitchIdx Index of the switch within the context of the Ethernet Switch Driver.

*Return value* Std\_ReturnType E\_OK: Port mirror configuration was deleted successfully

*Description* Delete the stored port mirror configuration of the given MirroredSwitchIdx. If no port mirror

**[SWS\_EthIf\_00450]** dThe function [EthIf\\_DeletePortMirrorConfiguration](#page-114-1) shall forward the call to function EthSwt\_DeletePortMirrorConfiguration of

115 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

the corresponding Ethernet Switch Driver (EthIfSwitchIdx).c*()*

E\_NOT\_OK: Port mirror configuration was not deleted successfully. (e.g. the port mirroring is enabled)

configuration was found for the given MirroredSwitchIdx, the return value shall be E\_OK.

*Syntax* Std\_ReturnType EthIf\_DeletePortMirrorConfiguration ( uint8 MirroredSwitchIdx

*Description* Obtain the port mirror configuration of the given Ethernet switch.

sponding Ethernet Switch Driver (EthIfSwitchIdx).c*()*

<span id="page-114-0"></span>**8.3.72 EthIf\_DeletePortMirrorConfiguration**

*Service Name* EthIf\_DeletePortMirrorConfiguration

<span id="page-114-1"></span>)

*Service ID [hex]* 0x5a

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Sync/Async* Synchronous

*Available via* EthIf.h

c*()*

**tion** d

c*()*

PORT\_MIRRORING\_ENABLED or PORT\_MIRRORING\_ DISABLED)of the given Ethernet switch port shall be stored.

E\_NOT\_OK: the port mirror configuration for the indexed Ethernet switch returned not successfully. (i.e. indexed ethernet switch

<span id="page-115-0"></span>**8.3.73 EthIf\_GetPortMirrorState**

*Service Name* EthIf\_GetPortMirrorState

*Service ID [hex]* 0x5b

*Parameters (inout)* None

*Available via* EthIf.h

Driver (EthIfSwitchIdx).c*()*

*Service ID [hex]* 0x5c

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-115-1"></span>**8.3.74 EthIf\_SetPortMirrorState**

*Service Name* EthIf\_SetPortMirrorState

)

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

<span id="page-115-4"></span>**[SWS\_EthIf\_91125] Definition of API function EthIf\_GetPortMirrorState** d

<span id="page-115-2"></span>EthSwt\_PortMirrorStateType\* PortMirrorStatePtr

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

*Return value* Std\_ReturnType E\_OK: the port mirroring state for the indexed Ethernet switch port

**[SWS\_EthIf\_00452]** dThe function [EthIf\\_GetPortMirrorState](#page-115-2) shall forward the call to function EthSwt\_GetPortMirrorState of the corresponding Ethernet Switch

returned successfully.

port is not available)

*Parameters (out)* PortMirrorStatePtr Pointer to the memory where the port mirroring state (either

*Description* Obtain the current status of the port mirroring for the indexed Ethernet switch port

<span id="page-115-5"></span>**[SWS\_EthIf\_91126] Definition of API function EthIf\_SetPortMirrorState** d

EthSwt\_PortMirrorStateType PortMirrorState

PortIdx Index of the port at the addressed switch 5

116 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

MirroredSwitchIdx Index of the Ethernet switch within the context of the Ethernet

Switch Driver, where the port mirroring configuration is located

that has to be enabled and disabled, repectively.

*Syntax* Std\_ReturnType EthIf\_SetPortMirrorState (

uint8 PortIdx,

<span id="page-115-3"></span>uint8 MirroredSwitchIdx,

*Syntax* Std\_ReturnType EthIf\_GetPortMirrorState ( uint8 SwitchIdx, uint8 PortIdx,

MIRRORING\_ENABLED or PORT\_MIRRORING\_DISABLED

E\_NOT\_OK: the requested port mirroring state for the indexed Ethernet switch was not set successfully. (i.e. indexed Ethernet switch is not available, no port mirrior configuration is available)

indexed Ethernet switch port was set successfully.

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

E\_NOT\_OK: the port test mode for the indexed Ethernet switch was not set successfully. (i.e. indexed Ethernet switch port is not

PortIdx Index of the port at the addressed switch

*Return value* Std\_ReturnType E\_OK: the port test mode for the indexed Ethernet switch port was

available)

**[SWS\_EthIf\_00456]** dThe function [EthIf\\_SetPortTestMode](#page-116-1) shall forward the call to function EthSwt\_SetPortTestMode of the corresponding Ethernet Switch Driver

117 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

set successfully.

Mode Test mode to be activated

4

*Return value* Std\_ReturnType Std\_ReturnType E\_OK: the requested port mirroring state for the

*Description* Request to set the given port mirroring state of the port mirror configuration for the given

**[SWS\_EthIf\_00454]** dThe function [EthIf\\_SetPortMirrorState](#page-115-3) shall forward the call to function EthSwt\_SetPortMirrorState of the corresponding Ethernet Switch

<span id="page-116-2"></span>**[SWS\_EthIf\_91127] Definition of API function EthIf\_SetPortTestMode** d

<span id="page-116-1"></span>EthTrcv\_PhyTestModeType Mode

*Description* Activates a given test mode of the indexed Ethernet switch port.

Ethernet switch.

*Syntax* Std\_ReturnType EthIf\_SetPortTestMode ( uint8 SwitchIdx, uint8 PortIdx,

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

Driver (EthIfSwitchIdx).c*()*

*Service ID [hex]* 0x5d

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

(EthIfSwitchIdx).c*()*

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-116-0"></span>**8.3.75 EthIf\_SetPortTestMode**

*Service Name* EthIf\_SetPortTestMode

)

c*()*

PortMirrorState Contain the requested port mirroring state either PORT\_

<span id="page-117-0"></span>**8.3.76 EthIf\_SetPortLoopbackMode**

*Service Name* EthIf\_SetPortLoopbackMode

)

*Service ID [hex]* 0x5e

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

Switch Driver (EthIfSwitchIdx).c*()*

<span id="page-117-1"></span>**8.3.77 EthIf\_SetPortTxMode**

*Service ID [hex]* 0x5f

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthIf\_SetPortTxMode

)

*Syntax* Std\_ReturnType EthIf\_SetPortTxMode ( uint8 SwitchIdx, uint8 PortIdx,

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_SetPortLoopbackMode ( uint8 SwitchIdx, uint8 PortIdx,

<span id="page-117-4"></span>**[SWS\_EthIf\_91128] Definition of API function EthIf\_SetPortLoopbackMode** d

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

Ethernet switch port was activated successfully.

indexed Ethernet switch port is not available)

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

PortIdx Index of the port at the addressed switch

Mode Transmission mode to be activated

5

118 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

E\_NOT\_OK: the port mirroring loop-back back mode for the indexed Ethernet switch port was not activated successfully. (i.e.

PortIdx Index of the port at the addressed switch

Mode Loop-back mode to be activated

*Return value* Std\_ReturnType E\_OK: the port mirroring loop-back back mode for the indexed

**[SWS\_EthIf\_00458]** dThe function [EthIf\\_SetPortLoopbackMode](#page-117-2) shall forward the call to function EthSwt\_SetPortLoopbackMode of the corresponding Ethernet

*Description* Activates a given test loop-back mode of the indexed Ethernet switch port.

<span id="page-117-5"></span>**[SWS\_EthIf\_91129] Definition of API function EthIf\_SetPortTxMode** d

<span id="page-117-3"></span>EthTrcv\_PhyTxModeType Mode

<span id="page-117-2"></span>EthTrcv\_PhyLoopbackModeType Mode

E\_NOT\_OK: the port Tx mode for the indexed Ethernet switch port was not activated successfully. (i.e. indexed Ethernet switch port

4 *Return value* Std\_ReturnType E\_OK: the port Tx mode for the indexed Ethernet switch port was

**[SWS\_EthIf\_00460]** dThe function [EthIf\\_SetPortTxMode](#page-117-3) shall forward the call to function EthSwt\_SetPortTxMode of the corresponding Ethernet Switch Driver (EthIf-

<span id="page-118-2"></span>**[SWS\_EthIf\_91130] Definition of API function EthIf\_GetPortCableDiagnosticsRe-**

EthTrcv\_CableDiagResultType\* ResultPtr

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

*Parameters (out)* ResultPtr Pointer to the location where the cable diagnostics result shall be stored *Return value* Std\_ReturnType E\_OK:the port cable diagnostic result for the indexed Ethernet

*Description* Retrieves the cable diagnostics result of the indexed Ethernet switch port respectively the

**[SWS\_EthIf\_00462]** dThe function [EthIf\\_GetPortCableDiagnosticsResult](#page-118-1) shall forward the call to function EthSwt\_GetPortCableDiagnosticsResult of

119 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

referenced Ethernet Transceiver Driver.

the corresponding Ethernet Switch Driver (EthIfSwitchIdx).c*()*

switch port was obtained successfully.

Ethernet switch port is not available)

E\_NOT\_OK: the port cable diagnostic result for the indexed Ethernet switch port was not obtained successfully. (i.e. indexed

*Description* Activates a given transmission mode of the indexed Ethernet switch port.

*Syntax* Std\_ReturnType EthIf\_GetPortCableDiagnosticsResult (

<span id="page-118-1"></span>uint8 SwitchIdx, uint8 PortIdx,

*Available via* EthIf.h

<span id="page-118-0"></span>**8.3.78 EthIf\_GetPortCableDiagnosticsResult**

*Service Name* EthIf\_GetPortCableDiagnosticsResult

)

*Service ID [hex]* 0x60

*Parameters (inout)* None

*Available via* EthIf.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*()*

**sult** d

c*()*

SwitchIdx).c*()*

activated successfully.

is not available)

<span id="page-119-0"></span>**8.3.79 EthIf\_RunPortCableDiagnostic**

*Service Name* EthIf\_RunPortCableDiagnostic

<span id="page-119-2"></span>)

and PortIdx.

corresponding Ethernet Switch Driver (EthIfSwitchIdx).c*()*

*Syntax* Std\_ReturnType EthIf\_RunCableDiagnostic ( uint8 TrcvIdx

*Service ID [hex]* 0x61

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

<span id="page-119-1"></span>**8.3.80 EthIf\_RunCableDiagnostic**

*Service Name* EthIf\_RunCableDiagnostic

*Service ID [hex]* 0x62

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Sync/Async* Synchronous

<span id="page-119-3"></span>)

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType EthIf\_RunPortCableDiagnostic ( uint8 SwitchIdx, uint8 PortIdx

<span id="page-119-4"></span>**[SWS\_EthIf\_91131] Definition of API function EthIf\_RunPortCableDiagnostic** d

*Reentrancy* Reentrant Reentrant for different SwitchIdx and PortIdx. Non reentrant for the same SwitchIdx

Driver.

*Return value* Std\_ReturnType E\_OK: The trigger to run the cable diagnostic has been accepted

accepted *Description* Trigger the cable diagnostics of the given Ethernet Switch port (PortIdx) by calling EthTrcv\_Run CableDiagnostic of the referenced Ethernet transceiver.

**[SWS\_EthIf\_00464]** dIf the function [EthIf\\_RunPortCableDiagnostic](#page-119-2) is called, EthIf shall ensure that the corresponding EthIfController is in mode ETH\_MODE\_AC-TIVE and forward the call to function EthSwt\_RunPortCableDiagnostic of the

<span id="page-119-5"></span>**[SWS\_EthIf\_91132] Definition of API function EthIf\_RunCableDiagnostic** d

*Reentrancy* Reentrant Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value* Std\_ReturnType E\_OK: The trigger has been accepted.

*Description* Trigger the cable diagnostics for the given Ethernet transceiver.

*Parameters (in)* TrcvIdx Index of the Ethernet transceiver within the context of the

120 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Ethernet Transceiver Driver.

E\_NOT\_OK: The trigger has not been accepted.

PortIdx Index of the port at the addressed switch.

SwitchIdx Index of the switch within the context of the Ethernet Switch

E\_NOT\_OK: The trigger to run the cable diagnostic has not been

**[SWS\_EthIf\_00466]** dIf the function [EthIf\\_RunCableDiagnostic](#page-119-3) is called, EthIf shall ensure that the corresponding EthIfController is in mode ETH\_MODE\_ACTIVE and forward the call to function EthTrcv\_RunCableDiagnostic of the corresponding

<span id="page-120-2"></span>**[SWS\_EthIf\_91133] Definition of API function EthIf\_SwitchGetCfgDataRaw** d

SwitchIdx Index of the Ethernet switch within the context of the Ethernet

Offset Offset of the Ethernet switch memory from where the reading

indexed Ethernet switch is not available)

E\_NOT\_OK: the data read was not triggered successfully (i.e.

Switch Driver

Length Length of data in bytes that shall be copied

starts

**[SWS\_EthIf\_00468]** dThe function [EthIf\\_SwitchGetCfgDataRaw](#page-120-1) shall forward the call to function EthSwt\_GetCfgDataRaw of the corresponding Ethernet Switch Driver

121 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Parameters (out)* BufferPtr Pointer to the location where the data shall be copied *Return value* Std\_ReturnType E\_OK: the data read was triggered successfully

*Description* Retrieves the data in memory of the indexed Ethernet switch in variable length

Ethernet Transceiver Driver (EthIfTransceiverIdx).c*()*

*Syntax* Std\_ReturnType EthIf\_SwitchGetCfgDataRaw ( uint8 SwitchIdx, uint32 Offset, uint16 Length, uint8\* BufferPtr

<span id="page-120-0"></span>**8.3.81 EthIf\_SwitchGetCfgDataRaw**

*Service Name* EthIf\_SwitchGetCfgDataRaw

<span id="page-120-1"></span>)

*Service ID [hex]* 0x63

*Parameters (inout)* None

*Available via* EthIf.h

(EthIfSwitchIdx).c*()*

*Parameters (in)*

c*()*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

c*()*

<span id="page-121-0"></span>**8.3.82 EthIf\_SwitchGetCfgDataInfo**

*Service Name* EthIf\_SwitchGetCfgDataInfo

<span id="page-121-2"></span>)

*Service ID [hex]* 0x64

*Parameters (inout)* None

*Available via* EthIf.h

Driver (EthIfSwitchIdx).c*()*

**FOBufferFillLevel** d

*Service ID [hex]* 0x65

*Sync/Async* Asynchronous

*Parameters (out)*

c*()*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType EthIf\_SwitchGetCfgDataInfo ( uint8 SwitchIdx, uint32\* DataSizePtr, uint32\* DataAdressPtr

<span id="page-121-4"></span>**[SWS\_EthIf\_91134] Definition of API function EthIf\_SwitchGetCfgDataInfo** d

*Parameters (in)* SwitchIdx Index of the Ethernet switch within the context of the Ethernet

*Description* Retrieves the total size of data and the memory start address of the indexed Ethernet Switch.

**[SWS\_EthIf\_00470]** dThe function [EthIf\\_SwitchGetCfgDataInfo](#page-121-2) shall forward the call to function EthSwt\_GetCfgDataInfo of the corresponding Ethernet Switch

<span id="page-121-5"></span>**[SWS\_EthIf\_91135] Definition of API function EthIf\_SwitchPortGetMaxFI-**

uint32\* SwitchPortEgressFifoBufferLevelPtr

*Reentrancy* Reentrant Reentrant for different SwitchIdx and PortIdx. Non reentrant for the same SwitchIdx

122 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-121-3"></span>Switch Driver. 5

*Parameters (in)* SwitchPortIdx Index of the Ethernet switch within the context of the Ethernet

*Syntax* Std\_ReturnType EthIf\_SwitchPortGetMaxFIFOBufferFillLevel (

uint8 SwitchPortEgressFifoIdx,

uint8 SwitchPortIdx, uint8 PortIdx,

*Return value* Std\_ReturnType E\_OK: the data was obtained successfully

<span id="page-121-1"></span>**8.3.83 EthIf\_SwitchPortGetMaxFIFOBufferFillLevel**

*Service Name* EthIf\_SwitchPortGetMaxFIFOBufferFillLevel

and PortIdx.

)

Switch Driver

data shall be copied

DataAdressPtr Pointer to the location where the start address of the

DataSizePtr Pointer to the location where the total size of the configuration

Ethernet switch is not available)

configuration registers shall be copied

E\_NOT\_OK: the data was not obtained successfully. (i.e. indexed

4

stored

*Description* The function retrieves the maximum amount of allocated FIFO buffer of the indexed Ethernet

**[SWS\_EthIf\_00472]** dThe function [EthIf\\_SwitchPortGetMaxFIFOBufferFil](#page-121-3)[lLevel](#page-121-3) shall forward the call to function EthSwt\_GetMaxFIFOBufferFillLevel

<span id="page-122-2"></span>**[SWS\_EthIf\_91021] Definition of API function EthIf\_TransceiverGetMacMethod** d

set to 0xFFFFFFFF. This API may be called by e.g. a CDD.

*Parameters (inout)* None

*Available via* EthIf.h

c*()*

*Parameters (out)* SwitchPortEgressFifo

BufferLevelPtr

*Return value* Std\_ReturnType E\_OK: success

<span id="page-122-0"></span>**8.3.84 EthIf\_TransceiverGetMacMethod**

*Service Name* EthIf\_TransceiverGetMacMethod

<span id="page-122-4"></span>)

*Return value* Std\_ReturnType E\_OK: success.

*Description* Obtains the media access mode of the transceiver.

Transceiver Driver (EthIfTransceiverIdx).c*[\(SRS\\_Eth\\_00117\)](#page-20-10)*

*Service ID [hex]* 0x66

*Parameters (inout)* None

*Available via* EthIf.h

c*[\(SRS\\_Eth\\_00117\)](#page-20-10)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

of the corresponding Ethernet Switch Driver (EthIfSwitchIdx).c*()*

*Syntax* Std\_ReturnType EthIf\_TransceiverGetMacMethod ( uint8\* TrcvIdx,

EthTrcv\_MacMethodType\* MacModePtr

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet

*Parameters (out)* MacModePtr ETHTRCV\_MAC\_TYPE\_CSMA\_CD: Carrier-sense multiple

<span id="page-122-1"></span>**[SWS\_EthIf\_00474]** dThe function [EthIf\\_TransceiverGetMacMethod](#page-122-3) shall forward the call to function EthTrcv\_GetMacMethod of the corresponding Ethernet

123 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-122-3"></span>Transceiver Driver

Physical layer collision avoidance.

PortIdx Index of the Ethernet switch egress port at the addressed

SwitchPortEgressFifoIdx Index of the egress FIFO of the addressed Ethernet switch port

switch egress port. If the Ethernet switch hardware does not support Ethernet switch port based maximal FIFO buffer level, the content of SwitchPortEgressFifoBufferLevelPtr shall be

Pointer to a memory location, where the maximum amount of allocated FIFO buffer (in bytes) since the last read out shall be

E\_NOT\_OK: The maximal FIFO buffer level could not be obtained

<span id="page-122-5"></span>access with collicion detection. ETHTRCV\_MAC\_TYPE\_PLCA:

E\_NOT\_OK: transceiver request has not been accepted.

Ethernet switch.

**[SWS\_EthIf\_00475]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00476]** dIf development error detection is enabled: the function shall check the parameter [TrcvIdx](#page-122-4) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00477]** dIf development error detection is enabled: the function shall check the parameter [MacModePtr](#page-122-5) for being valid. If the check fails, the function shall

<span id="page-123-4"></span>**[SWS\_EthIf\_91022]**{DRAFT} **Definition of API function EthIf\_EthGetSpiStatus** d

*Parameters (in)* CtrlIdx Index of the controller within the context of the Ethernet controller Driver

**[SWS\_EthIf\_00505]**{DRAFT} dThe function [EthIf\\_EthGetSpiStatus](#page-123-1) shall forward the call to function Eth\_GetSpiStatus of the corresponding Ethernet Driver ([Ctr-](#page-123-2)

**[SWS\_EthIf\_00506]**{DRAFT} dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the

**[SWS\_EthIf\_00507]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter [CtrlIdx](#page-123-2) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00508]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter [SpiStatusPtr](#page-123-3) for being valid. If the check fails, the func-

124 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-123-3"></span>E\_NOT\_OK: Controller request has not been accepted.

<span id="page-123-1"></span>Eth\_SpiStatusType\* SpiStatusPtr

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-48-8).c*()*

raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

*Syntax* Std\_ReturnType EthIf\_EthGetSpiStatus ( uint8\* CtrlIdx,

*Parameters (out)* SpiStatusPtr Status of the SPI interface

**Tags:** atp.Status=draft

*Description* When MACPHY controller are used, obtains the SPI interface status.

function shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

tion shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

raise the development error [ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-48-8).c*()*

*Return value* Std\_ReturnType E\_OK: success.

<span id="page-123-0"></span>**8.3.85 EthIf\_EthGetSpiStatus**

*Service ID [hex]* 0x6a

*Parameters (inout)* None

*Available via* EthIf.h

c*()*

[lIdx](#page-123-2)).c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthIf\_EthGetSpiStatus (draft)

<span id="page-123-2"></span>)

<span id="page-124-0"></span>**8.3.86 EthIf\_GetBufCV2xPC5RxParams**

*Service Name* EthIf\_GetBufCV2xPC5RxParams

)

*Service ID [hex]* 0x60

*Parameters (inout)* None

*Available via* EthIf.h

lar V2X Driver.c*()*

[ableCV2xApi](#page-187-2).c*()*

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_GetBufCV2xPC5RxParams ( uint8 CtrlId,

> uint16\* ParamValues, uint8 NumParams

*Parameters (out)* ParamValues Values of the Parameters requested

function shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

raise the development error [ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-48-8).c*()*

requires previous transmission ([EthIf\\_RxIndication](#page-151-3)).

<span id="page-124-10"></span>**[SWS\_EthIf\_91201] Definition of API function EthIf\_GetBufCV2xPC5RxParams** d

<span id="page-124-1"></span>const CV2x\_BufCV2xPC5RxParamIdType\* RxParamIds,

Interface

<span id="page-124-2"></span>RxParamIds IDs of the Parameters to read

*Description* Read out values related to the receive direction of the Cellular V2X for a received packet. For example, this could be CBR belonging to one single packet.

<span id="page-124-4"></span>**[SWS\_EthIf\_00521]**{DRAFT} dThe function [EthIf\\_GetBufCV2xPC5RxParams](#page-124-1) shall forward the call to function CV2x\_GetBufCV2xPC5RxParams of the respective Cellu-

<span id="page-124-5"></span>**[SWS\_EthIf\_00522]**{DRAFT} dThe function [EthIf\\_GetBufCV2xPC5RxParams](#page-124-1) shall be pre compile time configurable On/Off by the configuration parameter: [EthIfEn-](#page-187-2)

<span id="page-124-6"></span>**[SWS\_EthIf\_00523]**{DRAFT} dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the

<span id="page-124-7"></span>**[SWS\_EthIf\_00524]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-124-8"></span>**[SWS\_EthIf\_00525]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter [RxParamIds](#page-124-2) for being valid. If the check fails, the function

<span id="page-124-9"></span>**[SWS\_EthIf\_00526]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter [ParamValues](#page-124-3) for being valid. If the check fails, the function shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()* Note: The function

125 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-124-3"></span>NumParams Number of Parameters

*Return value* Std\_ReturnType E\_OK: success E\_NOT\_OK: failed reading parameter

CtrlId Index of the Ethernet controller within the context of the Ethernet

<span id="page-125-0"></span>**8.3.87 EthIf\_GetBufCV2xPC5TxParams**

*Service Name* EthIf\_GetBufCV2xPC5TxParams

)

*Service ID [hex]* 0x61

*Parameters (inout)* None

*Available via* EthIf.h

lar V2X Driver.c*()*

[ableCV2xApi](#page-187-2).c*()*

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_GetBufCV2xPC5TxParams ( uint8 CtrlId,

> uint16\* ParamValues, uint8 NumParams

*Parameters (out)* ParamValues Values of the Parameters requested

function shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

raise the development error [ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-48-8).c*()*

requires previous transmission ([EthIf\\_Transmit](#page-100-2)).

<span id="page-125-10"></span>**[SWS\_EthIf\_91202] Definition of API function EthIf\_GetBufCV2xPC5TxParams** d

<span id="page-125-1"></span>const CV2x\_BufCV2xPC5TxParamIdType\* TxParamIds,

Interface

<span id="page-125-2"></span>TxParamIds IDs of the Parameter to get

<span id="page-125-3"></span>NumParams Number of Parameters

*Return value* Std\_ReturnType E\_OK: success E\_NOT\_OK: failed reading parameter

*Description* Read out values related to the transmit direction of the Cellular V2X for a transmitted packet.

<span id="page-125-4"></span>**[SWS\_EthIf\_00531]**{DRAFT} dThe function [EthIf\\_GetBufCV2xPC5TxParams](#page-125-1) shall forward the call to function CV2x\_GetBufCV2xPC5TxParams of the respective Cellu-

<span id="page-125-5"></span>**[SWS\_EthIf\_00532]**{DRAFT} dThe function [EthIf\\_GetBufCV2xPC5TxParams](#page-125-1) shall be pre compile time configurable On/Off by the configuration parameter: [EthIfEn-](#page-187-2)

<span id="page-125-6"></span>**[SWS\_EthIf\_00533]**{DRAFT} dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the

<span id="page-125-7"></span>**[SWS\_EthIf\_00534]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-125-8"></span>**[SWS\_EthIf\_00535]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter [TxParamIds](#page-125-2) for being valid. If the check fails, the function

<span id="page-125-9"></span>**[SWS\_EthIf\_00536]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter [ParamValues](#page-125-3) for being valid. If the check fails, the function shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()* Note: The function

126 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

For example, this could be transaction ID belonging to one single packet.

CtrlId Index of the Ethernet controller within the context of the Ethernet

<span id="page-126-0"></span>**8.3.88 EthIf\_SetBufCV2xPC5TxParams**

*Service Name* EthIf\_SetBufCV2xPC5TxParams

)

packet.

*Service ID [hex]* 0x62

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

lar V2X Driver.c*()*

[ableCV2xApi](#page-187-2).c*()*

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthIf\_SetBufCV2xPC5TxParams ( uint8 CtrlId, uint8 BufIdx,

uint8 NumParams

const uint16\* ParamValues,

<span id="page-126-11"></span>**[SWS\_EthIf\_91203] Definition of API function EthIf\_SetBufCV2xPC5TxParams** d

<span id="page-126-1"></span>const CV2x\_BufCV2xPC5TxParamIdType\* TxParamIds,

Interface

*Description* Set values related to the transmit direction of the Cellular V2X for a specific buffer (packet to be

<span id="page-126-5"></span>**[SWS\_EthIf\_00541]**{DRAFT} dThe function [EthIf\\_SetBufCV2xPC5TxParams](#page-126-1) shall forward the call to function CV2x\_SetBufCV2xPC5TxParams of the respective Cellu-

<span id="page-126-6"></span>**[SWS\_EthIf\_00542]**{DRAFT} dThe function [EthIf\\_SetBufCV2xPC5TxParams](#page-126-1) shall be pre compile time configurable On/Off by the configuration parameter: [EthIfEn-](#page-187-2)

<span id="page-126-7"></span>**[SWS\_EthIf\_00543]**{DRAFT} dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the

<span id="page-126-8"></span>**[SWS\_EthIf\_00544]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

<span id="page-126-9"></span>**[SWS\_EthIf\_00545]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter [BufIdx](#page-126-2) for being valid. If the check fails, the function shall

<span id="page-126-10"></span>**[SWS\_EthIf\_00546]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter [TxParamIds](#page-126-3) for being valid. If the check fails, the function

127 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

function shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-48-8).c*()*

raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

<span id="page-126-3"></span><span id="page-126-2"></span>BufIdx Index of the buffer resource TxParamIds IDs of the Parameter to set ParamValues Value of the Parameter to set

<span id="page-126-4"></span>NumParams Number of Parameters

*Return value* Std\_ReturnType E\_OK: success E\_NOT\_OK: failed setting parameter

CtrlId Index of the Ethernet controller within the context of the Ethernet

sent). For example, this can be the desired ProSe per-packet priority belonging to one single

<span id="page-127-5"></span>**[SWS\_EthIf\_00547]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter [ParamValues](#page-126-4) for being valid. If the check fails, the function

<span id="page-127-10"></span>**[SWS\_EthIf\_91204] Definition of API function EthIf\_GetChanCV2xPC5TxParams**

<span id="page-127-1"></span>const CV2x\_GetChanTxParamIdType\* ParamIds,

<span id="page-127-3"></span><span id="page-127-2"></span>ChannelId Index of Transceiver's Radio Channel ParamIds IDs of the Parameters to read

<span id="page-127-6"></span>**[SWS\_EthIf\_00551]**{DRAFT} dThe function [EthIf\\_GetChanCV2xPC5TxParams](#page-127-1) shall forward the call to function Cv2x\_GetChanTxParams of the respective Cellu-

<span id="page-127-7"></span>**[SWS\_EthIf\_00552]**{DRAFT} dThe function [EthIf\\_GetChanCV2xPC5TxParams](#page-127-1) shall be pre compile time configurable On/Off by the configuration parameter:

<span id="page-127-8"></span>**[SWS\_EthIf\_00553]**{DRAFT} dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the

<span id="page-127-9"></span>**[SWS\_EthIf\_00554]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter CtrlIdx for being valid. If the check fails, the function shall

128 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-127-4"></span>NumParams Number of parameters to read

*Return value* Std\_ReturnType E\_OK: success E\_NOT\_OK: failed setting parameter *Description* Read values related to the receive direction of the channel. For example, this could be a

CtrlId Index of the controller within the context of the Cellular V2X Driver (Transceiver Id)

Note: The function requires previous transmission ([EthIf\\_ProvideTxBuffer](#page-98-2)).

shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

*Syntax* Std\_ReturnType EthIf\_GetChanCV2xPC5TxParams ( uint8 CtrlId, uint8 ChannelId,

> uint32\* ParamValues, uint8 NumParams

*Parameters (out)* ParamValues Value of the requested Parameters

function shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-48-8).c*()*

Channel Busy Ratio(CBR)

<span id="page-127-0"></span>**8.3.89 EthIf\_GetChanCV2xPC5TxParams**

*Service Name* EthIf\_GetChanCV2xPC5TxParams

)

*Service ID [hex]* 0x63

*Parameters (inout)* None

*Parameters (in)*

*Available via*

lar V2X Driver.c*()*

[EthIfEnableCV2xApi](#page-187-2).c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

d

<span id="page-128-1"></span>**[SWS\_EthIf\_00555]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter [ChannelId](#page-127-2) for being valid. If the check fails, the function

<span id="page-128-2"></span>**[SWS\_EthIf\_00556]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter [ParamIds](#page-127-3) for being valid. If the check fails, the function

<span id="page-128-3"></span>**[SWS\_EthIf\_00557]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter [ParamValues](#page-127-4) for being valid. If the check fails, the function

<span id="page-128-4"></span>**[SWS\_EthIf\_91219]**{DRAFT} **Definition of API function EthIf\_SwitchMacSecUp-**

MgmtInfoPtr Pointer to the management information within the context of an

MACsecCfgPtr Pointer to the structure to configure a MACsec Entity (SecY)

TxSci Secure Channel Identifier for the MACsec's Transmission Secure

configured during the first call. A pointer to a MACsec Basic Parameters Configuration file shall

context of EthSwt.

has not been accepted

provided parameters. A Transmission Secure Channel with the provided SCI shall be

channel

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

129 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Description* Requests the Ethernet Switch to update the SecY/PAC of the the provided port with the

be provided to create the Secure Channel.

**Tags:** atp.Status=DRAFT

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

const EthSwt\_MgmtInfoType\* MgmtInfoPtr, const Mka\_MacSecConfigType\* MACsecCfgPtr,

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

shall raise the development error [ETHIF\\_E\\_INV\\_PARAM](#page-48-10).c*()*

shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

shall raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

*Syntax* Std\_ReturnType EthIf\_SwitchMacSecUpdateSecY (

uint64 TxSci

<span id="page-128-0"></span>**8.3.90 EthIf\_SwitchMacSecUpdateSecY**

)

*Service ID [hex]* 0x6d

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Sync/Async* Asynchronous

*Service Name* EthIf\_SwitchMacSecUpdateSecY (DRAFT)

**dateSecY** d

*Parameters (in)*

c*()*

<span id="page-129-0"></span>**8.3.91 EthIf\_MacSecUpdateSecY**

*Service Name* EthIf\_MacSecUpdateSecY (DRAFT)

)

*Service ID [hex]* 0x88

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

**UpdateSecYNotification** d

*Service ID [hex]* 0x6b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous

*Parameters (in)*

c*()*

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType EthIf\_MacSecUpdateSecY ( uint8 CtrlIdx,

uint64 TxSci

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

**Tags:** atp.Status=DRAFT

<span id="page-129-1"></span>**8.3.92 EthIf\_SwitchMacSecUpdateSecYNotification**

*Service Name* EthIf\_SwitchMacSecUpdateSecYNotification (DRAFT)

)

*Syntax* void EthIf\_SwitchMacSecUpdateSecYNotification (

d

<span id="page-129-2"></span>**[SWS\_EthIf\_91215]**{DRAFT} **Definition of API function EthIf\_MacSecUpdateSecY**

const Mka\_MacSecConfigType\* MACsecCfgPtr,

Interface

channel

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Requests the Ethernet Inferface (MACsec per SW) or the Ethernet Transceiver to update the

Configuration file shall be provided to create the Secure Channel.

<span id="page-129-3"></span>**[SWS\_EthIf\_91217]**{DRAFT} **Definition of callback function EthIf\_SwitchMacSec**

const EthSwt\_MgmtInfoType\* MgmtInfoPtr

*Parameters (in)* MgmtInfoPtr Pointer to the management information within the context of an

5

130 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

context of EthSwt.

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

TxSci Secure Channel Identifier for the MACsec's Transmission Secure

SecY/PAC of the PHY with the provided parameters. A Transmission Secure Channel with the provided SCI shall be configured during the first call. A pointer to a MACsec Basic Parameters

MACsecCfgPtr Pointer to the structure to configure a MACsec Entity (SecY)

has not been accepted

4

<span id="page-130-2"></span>**[SWS\_EthIf\_91218]**{DRAFT} **Definition of callback function EthIf\_MacSecUpdate**

*Parameters (in)* CtrlIdx Index of the Ethernet controller within the context of the Ethernet Interface

<span id="page-130-3"></span>**[SWS\_EthIf\_91220]**{DRAFT} **Definition of API function EthIf\_SwitchMacSecInitRx**

const EthSwt\_MgmtInfoType\* MgmtInfoPtr,

*Parameters (in)* MgmtInfoPtr Pointer to the management information within the context of an

5

131 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

context of EthSwt.

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

*Description* Callback to notify that EhtIf\_SwitchMacSecUpdateSecY finished.

**Tags:** atp.Status=DRAFT

<span id="page-130-0"></span>**8.3.93 EthIf\_MacSecUpdateSecYNotification**

)

*Service Name* EthIf\_MacSecUpdateSecYNotification (DRAFT) *Syntax* void EthIf\_MacSecUpdateSecYNotification ( uint8 CtrlIdx

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

*Description* Callback to notify that EhtIf\_SwitchMacSecUpdateSecY finished.

**Tags:** atp.Status=DRAFT

*Available via* EthIf.h

**SecYNotification** d

*Service ID [hex]* 0x6c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

*Service ID [hex]* 0x6e

*Sync/Async* Synchronous

<span id="page-130-1"></span>**8.3.94 EthIf\_SwitchMacSecInitRxSc**

*Service Name* EthIf\_SwitchMacSecInitRxSc (DRAFT)

)

*Syntax* Std\_ReturnType EthIf\_SwitchMacSecInitRxSc (

uint64 Sci

*Sync/Async* Synchronous

c*()*

c*()*

**Sc** d

4

channel

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Requests the Ethernet Switch Driver to configure a Reception Secure Channel for the given

<span id="page-131-1"></span>**[SWS\_EthIf\_91211]**{DRAFT} **Definition of API function EthIf\_MacSecInitRxSc** d

Interface

channel

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

132 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Description* Requests the Ethernet Inferface (MACsec per SW) or the Ethernet Transceiver Driver to

Secure Channel Identifier. **Tags:** atp.Status=DRAFT

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Service ID [hex]* 0x87

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

<span id="page-131-0"></span>**8.3.95 EthIf\_MacSecInitRxSc**

*Service Name* EthIf\_MacSecInitRxSc (DRAFT)

)

*Syntax* Std\_ReturnType EthIf\_MacSecInitRxSc ( uint8 CtrlIdx, uint64 Sci

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

**Tags:** atp.Status=DRAFT

c*()*

Sci Secure Channel Identifier for the MACsec's Reception Secure

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

Sci Secure Channel Identifier for the MACsec's Reception Secure

has not been accepted

configure a Reception Secure Channel for the given Secure Channel Identifier.

has not been accepted

<span id="page-132-0"></span>**8.3.96 EthIf\_SwitchMacSecResetRxSc**

)

*Service ID [hex]* 0x6f

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Service ID [hex]* 0x86

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous

<span id="page-132-1"></span>**8.3.97 EthIf\_MacSecResetRxSc**

*Service Name* EthIf\_MacSecResetRxSc (DRAFT)

)

*Syntax* Std\_ReturnType EthIf\_MacSecResetRxSc ( uint8 CtrlIdx, uint64 Sci

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

*Service Name* EthIf\_SwitchMacSecResetRxSc (DRAFT)

uint64 Sci

*Syntax* Std\_ReturnType EthIf\_SwitchMacSecResetRxSc (

**Tags:** atp.Status=DRAFT

**RxSc** d

<span id="page-132-3"></span>**[SWS\_EthIf\_91221]**{DRAFT} **Definition of API function EthIf\_SwitchMacSecReset**

MgmtInfoPtr Pointer to the management information within the context of an

Sci Secure Channel Identifier for the MACsec's Reception Secure

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

Sci Secure Channel Identifier for the MACsec's Reception Secure

has not been accepted

context of EthSwt.

has not been accepted

channel

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Requests the Ethernet Switch Driver to reset to default the MACsec values of the Reception Secure Channel for the given Secure Channel Identifier.

<span id="page-132-2"></span>**[SWS\_EthIf\_91213]**{DRAFT} **Definition of API function EthIf\_MacSecResetRxSc** d

Interface

channel

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

5

133 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

const EthSwt\_MgmtInfoType\* MgmtInfoPtr,

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

4 *Description* Requests the Ethernet Inferface (MACsec per SW) or the Ethernet Transceiver Driver to reset

<span id="page-133-1"></span>**[SWS\_EthIf\_91222]**{DRAFT} **Definition of API function EthIf\_SwitchMacSecAdd**

const EthSwt\_MgmtInfoType\* MgmtInfoPtr,

const Mka\_SakKeyPtrType\* KeysPtr,

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

Identifier.

*Service Name* EthIf\_SwitchMacSecAddTxSa (DRAFT)

)

*Service ID [hex]* 0x70

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

c*()*

*Parameters (in)*

*Sync/Async* Asynchronous

uint8 An, uint64 NextPn, uint32 Ssci,

*Syntax* Std\_ReturnType EthIf\_SwitchMacSecAddTxSa (

boolean Active

**Tags:** atp.Status=DRAFT

<span id="page-133-0"></span>**8.3.98 EthIf\_SwitchMacSecAddTxSa**

*Available via* EthIf.h

c*()*

**TxSa** d

**Tags:** atp.Status=DRAFT

to default the MACsec values of the Reception Secure Channel for the given Secure Channel

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's transmission secure

the MACsec's transmission secure association

NextPn Next accepted Packet Number in the MACsec's transmission

Active Boolean to enable/disable the MACsec's transmission secure

provided port. The Short Secure Channel Identifier is included to support XPN configurations.

has not been accepted

context of EthSwt.

secure association Ssci Short Secure Channel Identifiert used in the MACsec's transmission secure association KeysPtr Pointer to the SAKs Key (and needed Key information) to use in

association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

134 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Description* Requests the Ethernet Switch Driver to create a Transmission Secure Association in the

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

<span id="page-134-0"></span>**8.3.99 EthIf\_MacSecAddTxSa**

*Service Name* EthIf\_MacSecAddTxSa (DRAFT)

)

*Service ID [hex]* 0x85

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

**AddTxSaNotification** d

*Service ID [hex]* 0x71

*Sync/Async* Synchronous

c*()*

*Parameters (in)*

*Sync/Async* Asynchronous

*Syntax* Std\_ReturnType EthIf\_MacSecAddTxSa ( uint8 CtrlIdx, uint8 An, uint64 NextPn, uint32 Ssci,

boolean Active

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

<span id="page-134-2"></span>**[SWS\_EthIf\_91206]**{DRAFT} **Definition of API function EthIf\_MacSecAddTxSa** d

Interface

association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Requests the Ethernet Inferface (MACsec per SW) or the Ethernet Transceiver Driver to create

<span id="page-134-3"></span>**[SWS\_EthIf\_91223]**{DRAFT} **Definition of callback function EthIf\_SwitchMacSec**

5

135 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

const EthSwt\_MgmtInfoType\* MgmtInfoPtr

included to support XPN configurations.

**Tags:** atp.Status=DRAFT

<span id="page-134-1"></span>**8.3.100 EthIf\_SwitchMacSecAddTxSaNotification**

*Service Name* EthIf\_SwitchMacSecAddTxSaNotification (DRAFT)

)

*Syntax* void EthIf\_SwitchMacSecAddTxSaNotification (

secure association Ssci Short Secure Channel Identifiert used in the MACsec's transmission secure association KeysPtr Pointer to the SAKs Key (and needed Key information) to use in

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

An Association Number to use in the MACsec's transmission secure

the MACsec's transmission secure association

NextPn Next accepted Packet Number in the MACsec's transmission

Active Boolean to enable/disable the MACsec's transmission secure

a Transmission Secure Association in the Transceiver. The Short Secure Channel Identifier is

has not been accepted

const Mka\_SakKeyPtrType\* KeysPtr,

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

4

*Parameters (in)* MgmtInfoPtr Pointer to the management information within the context of an

<span id="page-135-1"></span>**[SWS\_EthIf\_91224]**{DRAFT} **Definition of callback function EthIf\_MacSecAddTx**

*Parameters (in)* CtrlIdx Index of the Ethernet controller within the context of the Ethernet Interface

136 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

context of EthSwt.

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

*Description* Callback to notify that EthIf\_SwitchMacSecAddTxSa finished. **Tags:** atp.Status=DRAFT

<span id="page-135-0"></span>**8.3.101 EthIf\_MacSecAddTxSaNotification**

*Service Name* EthIf\_MacSecAddTxSaNotification (DRAFT) *Syntax* void EthIf\_MacSecAddTxSaNotification ( uint8 CtrlIdx

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

*Description* Callback to notify that EthIf\_MacSecAddTxSa finished. **Tags:** atp.Status=DRAFT

)

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

**SaNotification** d

*Service ID [hex]* 0x72

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

*Sync/Async* Synchronous

c*()*

c*()*

<span id="page-136-0"></span>**8.3.102 EthIf\_SwitchMacSecUpdateTxSa**

)

*Service ID [hex]* 0x73

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Service ID [hex]* 0x84

*Sync/Async* Synchronous

<span id="page-136-1"></span>**8.3.103 EthIf\_MacSecUpdateTxSa**

*Service Name* EthIf\_MacSecUpdateTxSa (DRAFT)

)

*Syntax* Std\_ReturnType EthIf\_MacSecUpdateTxSa ( uint8 CtrlIdx, uint8 An, uint64 NextPn, boolean Active

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

c*()*

d

*Sync/Async* Synchronous

*Service Name* EthIf\_SwitchMacSecUpdateTxSa (DRAFT)

uint8 An, uint64 NextPn, boolean Active

*Syntax* Std\_ReturnType EthIf\_SwitchMacSecUpdateTxSa (

**Tags:** atp.Status=DRAFT

**dateTxSa** d

*Parameters (in)*

<span id="page-136-3"></span>**[SWS\_EthIf\_91225]**{DRAFT} **Definition of API function EthIf\_SwitchMacSecUp-**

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

<span id="page-136-2"></span>**[SWS\_EthIf\_91216]**{DRAFT} **Definition of API function EthIf\_MacSecUpdateTxSa**

5

137 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

const EthSwt\_MgmtInfoType\* MgmtInfoPtr,

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

4

*Parameters (in)*

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Service ID [hex]* 0x74

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

c*()*

**TxSa** d

Interface

association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Requests the Ethernet Inferface (MACsec per SW) or the Ethernet Transceiver Driver to update

<span id="page-137-1"></span>**[SWS\_EthIf\_91226]**{DRAFT}**Definition of API function EthIf\_SwitchMacSecDelete**

const EthSwt\_MgmtInfoType\* MgmtInfoPtr,

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

by the provided Association Number.

**Tags:** atp.Status=DRAFT

included to change the specified AN status.

**Tags:** atp.Status=DRAFT

<span id="page-137-0"></span>**8.3.104 EthIf\_SwitchMacSecDeleteTxSa**

)

*Service Name* EthIf\_SwitchMacSecDeleteTxSa (DRAFT)

uint8 An

*Syntax* Std\_ReturnType EthIf\_SwitchMacSecDeleteTxSa (

secure association

has not been accepted

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

An Association Number to use in the MACsec's transmission secure

NextPn Next accepted Packet Number in the MACsec's transmission

Active Boolean to enable/disable the MACsec's transmission secure

the Transmission Secure Association with the given Packet Number. The Active parameter is

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's transmission secure

context of EthSwt.

has not been accepted

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Switch Driver to remove the Transmission Secure Association identified

138 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

<span id="page-138-0"></span>**8.3.105 EthIf\_MacSecDeleteTxSa**

*Service Name* EthIf\_MacSecDeleteTxSa (DRAFT)

)

*Service ID [hex]* 0x16

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

<span id="page-138-1"></span>**8.3.106 EthIf\_SwitchMacSecAddRxSa**

*Service Name* EthIf\_SwitchMacSecAddRxSa (DRAFT)

)

*Service ID [hex]* 0x75

*Parameters (in)*

*Sync/Async* Asynchronous

uint8 An, uint64 LowestPn, uint32 Ssci,

*Syntax* Std\_ReturnType EthIf\_SwitchMacSecAddRxSa (

boolean Active

*Parameters (in)*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType EthIf\_MacSecDeleteTxSa ( uint8 CtrlIdx, uint8 An

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

**Tags:** atp.Status=DRAFT

d

c*()*

**RxSa** d

<span id="page-138-2"></span>**[SWS\_EthIf\_91208]**{DRAFT} **Definition of API function EthIf\_MacSecDeleteTxSa**

Interface

association

has not been accepted

the Transmission Secure Association identified by the provided Association Number.

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's reception secure

context of EthSwt.

association 5

139 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Inferface (MACsec per SW) or the Ethernet Transceiver Driver to remove

<span id="page-138-3"></span>**[SWS\_EthIf\_91227]**{DRAFT} **Definition of API function EthIf\_SwitchMacSecAdd**

const EthSwt\_MgmtInfoType\* MgmtInfoPtr,

const Mka\_SakKeyPtrType\* KeysPtr,

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

An Association Number to use in the MACsec's transmission secure

4

LowestPn Lowest accepted Packet Number in the MACsec's reception

Ssci Short Secure Channel Identifiert used in the MACsec's reception

KeysPtr Pointer to the SAKs Key (and needed Key information) to use in the MACsec's reception secure association

Active Boolean to enable/disable the MACsec's reception secure

has not been accepted

Port. The Short Secure Channel Identifier is included to support XPN configurations.

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

An Association Number to use in the MACsec's reception secure

LowestPn Lowest accepted Packet Number in the MACsec's reception

Ssci Short Secure Channel Identifiert used in the MACsec's reception

KeysPtr Pointer to the SAKs Key (and needed Key information) to use in the MACsec's reception secure association

Active Boolean to enable/disable the MACsec's reception secure

secure association

secure association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Switch Driver to create a Reception Secure Association in the provided

<span id="page-139-1"></span>**[SWS\_EthIf\_91205]**{DRAFT} **Definition of API function EthIf\_MacSecAddRxSa** d

Interface

association

association

5

140 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

secure association

secure association

const Mka\_SakKeyPtrType\* KeysPtr,

**Tags:** atp.Status=DRAFT

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Service ID [hex]* 0x83

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Asynchronous

<span id="page-139-0"></span>**8.3.107 EthIf\_MacSecAddRxSa**

*Service Name* EthIf\_MacSecAddRxSa (DRAFT)

)

*Syntax* Std\_ReturnType EthIf\_MacSecAddRxSa ( uint8 CtrlIdx, uint8 An, uint64 LowestPn, uint32 Ssci,

boolean Active

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

c*()*

4 *Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Inferface (MACsec per SW) or the Ethernet Transceiver Driver to create a

<span id="page-140-2"></span>**[SWS\_EthIf\_91228]**{DRAFT} **Definition of callback function EthIf\_SwitchMacSec**

const EthSwt\_MgmtInfoType\* MgmtInfoPtr

*Parameters (in)* MgmtInfoPtr Pointer to the management information within the context of an

<span id="page-140-3"></span>**[SWS\_EthIf\_91229]**{DRAFT} **Definition of callback function EthIf\_MacSecAddRx**

5

141 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

context of EthSwt.

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

included to support XPN configurations.

**Tags:** atp.Status=DRAFT

<span id="page-140-0"></span>**8.3.108 EthIf\_SwitchMacSecAddRxSaNotification**

*Service Name* EthIf\_SwitchMacSecAddRxSaNotification (DRAFT)

)

<span id="page-140-1"></span>**8.3.109 EthIf\_MacSecAddRxSaNotification**

*Service Name* EthIf\_MacSecAddRxSaNotification (DRAFT) *Syntax* void EthIf\_MacSecAddRxSaNotification ( uint8 CtrlIdx

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

)

*Syntax* void EthIf\_SwitchMacSecAddRxSaNotification (

*Description* Callback to notify that EthIf\_SwitchMacSecAddRxSa finished. **Tags:** atp.Status=DRAFT

*Available via* EthIf.h

**AddRxSaNotification** d

*Service ID [hex]* 0x76

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

**SaNotification** d

*Service ID [hex]* 0x77

*Sync/Async* Synchronous

*Sync/Async* Synchronous

c*()*

c*()*

has not been accepted

Reception Secure Association in the Transceiver. The Short Secure Channel Identifier is

4 *Parameters (in)* CtrlIdx Index of the Ethernet controller within the context of the Ethernet Interface

<span id="page-141-1"></span>**[SWS\_EthIf\_91230]**{DRAFT} **Definition of API function EthIf\_SwitchMacSecUp-**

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

142 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

const EthSwt\_MgmtInfoType\* MgmtInfoPtr,

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

*Description* Callback to notify that EthIf\_MacSecAddRxSa finished. **Tags:** atp.Status=DRAFT

<span id="page-141-0"></span>**8.3.110 EthIf\_SwitchMacSecUpdateRxSa**

)

*Service Name* EthIf\_SwitchMacSecUpdateRxSa (DRAFT)

uint8 An, uint64 LowestPn, boolean Active

*Syntax* Std\_ReturnType EthIf\_SwitchMacSecUpdateRxSa (

**Tags:** atp.Status=DRAFT

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

*Service ID [hex]* 0x78

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

c*()*

*Sync/Async* Synchronous

c*()*

**dateRxSa** d

*Parameters (in)*

<span id="page-142-0"></span>**8.3.111 EthIf\_MacSecUpdateRxSa**

*Service Name* EthIf\_MacSecUpdateRxSa (DRAFT)

)

*Service ID [hex]* 0x82

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Service ID [hex]* 0x79

*Sync/Async* Synchronous

c*()*

**RxSa** d

*Parameters (in)*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType EthIf\_MacSecUpdateRxSa ( uint8 CtrlIdx, uint8 An, uint64 LowestPn, boolean Active

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

d

<span id="page-142-2"></span>**[SWS\_EthIf\_91214]**{DRAFT} **Definition of API function EthIf\_MacSecUpdateRxSa**

Interface

association

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Inferface (MACsec per SW) or the Ethernet Transceiver Driver to update

<span id="page-142-3"></span>**[SWS\_EthIf\_91231]**{DRAFT}**Definition of API function EthIf\_SwitchMacSecDelete**

const EthSwt\_MgmtInfoType\* MgmtInfoPtr,

*Parameters (in)* MgmtInfoPtr Pointer to the management information within the context of an

5

143 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

context of EthSwt.

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

included to change the specified AN status.

**Tags:** atp.Status=DRAFT

<span id="page-142-1"></span>**8.3.112 EthIf\_SwitchMacSecDeleteRxSa**

)

*Service Name* EthIf\_SwitchMacSecDeleteRxSa (DRAFT)

uint8 An

*Syntax* Std\_ReturnType EthIf\_SwitchMacSecDeleteRxSa (

secure association

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

An Association Number to use in the MACsec's reception secure

LowestPn Lowest accepted Packet Number in the MACsec's reception

Active Boolean to enable/disable the MACsec's reception secure

has not been accepted

the Reception Secure Association with the given Packet Number. The Active parameter is

4

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Switch Driver to remove the Reception Secure Association identified by

<span id="page-143-1"></span>**[SWS\_EthIf\_91207]**{DRAFT} **Definition of API function EthIf\_MacSecDeleteRxSa**

Interface

association

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Inferface (MACsec per SW) or the Ethernet Transceiver Driver to remove

144 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

the provided Association Number.

**Tags:** atp.Status=DRAFT

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Service ID [hex]* 0x81

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Parameters (in)*

*Sync/Async* Synchronous

<span id="page-143-0"></span>**8.3.113 EthIf\_MacSecDeleteRxSa**

*Service Name* EthIf\_MacSecDeleteRxSa (DRAFT)

)

*Syntax* Std\_ReturnType EthIf\_MacSecDeleteRxSa ( uint8 CtrlIdx, uint8 An

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

**Tags:** atp.Status=DRAFT

c*()*

d

c*()*

association

An Association Number to use in the MACsec's reception secure

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

An Association Number to use in the MACsec's reception secure

has not been accepted

the Reception Secure Association identified by the provided Association Number.

has not been accepted

<span id="page-144-0"></span>**8.3.114 EthIf\_SwitchMacSecGetTxSaNextPn**

*Service Name* EthIf\_SwitchMacSecGetTxSaNextPn (DRAFT)

uint8 An,

)

*Service ID [hex]* 0x7a

*Parameters (inout)* None

*Available via* EthIf.h

*Service ID [hex]* 0x90

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous

<span id="page-144-1"></span>**8.3.115 EthIf\_MacSecGetTxSaNextPn**

*Service Name* EthIf\_MacSecGetTxSaNextPn (DRAFT)

)

*Syntax* Std\_ReturnType EthIf\_MacSecGetTxSaNextPn ( uint8 CtrlIdx, uint8 An,

uint64\* NextPnPtr

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType EthIf\_SwitchMacSecGetTxSaNextPn (

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

in the given Transmission Secure Association.

**Tags:** atp.Status=DRAFT

uint64\* NextPnPtr

**SaNextPn** d

*Parameters (in)*

c*()*

**Pn** d

<span id="page-144-3"></span>**[SWS\_EthIf\_91232]**{DRAFT} **Definition of API function EthIf\_SwitchMacSecGetTx**

MgmtInfoPtr Pointer to the management information within the context of an

An Association Number to use in the MACsec's reception secure

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

An Association Number to use in the MACsec's reception secure

context of EthSwt.

association

Entity (SecY)

has not been accepted

*Parameters (out)* NextPnPtr Pointer to the Next Packet Number read out from the MACsec

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Switch Driver to return the Packet Number that is used for the next packet

<span id="page-144-2"></span>**[SWS\_EthIf\_91210]**{DRAFT}**Definition of API function EthIf\_MacSecGetTxSaNext**

Interface

association

5

145 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

const EthSwt\_MgmtInfoType\* MgmtInfoPtr,

4 *Parameters (out)* NextPnPtr Pointer to the Next Packet Number read out from the MACsec

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Inferface (MACsec per SW) or the Ethernet Transceiver Driver to return

<span id="page-145-1"></span>**[SWS\_EthIf\_91233]**{DRAFT} **Definition of API function EthIf\_SwitchMacSecGet**

const EthSwt\_MgmtInfoType\* MgmtInfoPtr

*Parameters (in)* MgmtInfoPtr Pointer to the management information within the context of an

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet switch Driver to provide MACsec statistics. The result is returned through

146 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

context of EthSwt.

has not been accepted

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

Association.

<span id="page-145-0"></span>**8.3.116 EthIf\_SwitchMacSecGetMacSecStats**

*Service Name* EthIf\_SwitchMacSecGetMacSecStats (DRAFT)

)

*Syntax* Std\_ReturnType EthIf\_SwitchMacSecGetMacSecStats (

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

EthIf\_SwitchMacSecGetMacSecStatsNotification.

**Tags:** atp.Status=DRAFT

*Available via* EthIf.h

*Service ID [hex]* 0x7b

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

c*()*

*Sync/Async* Asynchronous

**MacSecStats** d

c*()*

**Tags:** atp.Status=DRAFT

Entity (SecY)

has not been accepted

the Packet Number that is used for the next packet in the given Transmission Secure

<span id="page-146-0"></span>**8.3.117 EthIf\_MacSecGetMacSecStats**

)

*Service ID [hex]* 0x89

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

**GetMacSecStatsNotification** d

*Service ID [hex]* 0x7c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

)

statistics.

**Tags:** atp.Status=DRAFT

*Sync/Async* Asynchronous

*Service Name* EthIf\_MacSecGetMacSecStats (DRAFT)

*Syntax* Std\_ReturnType EthIf\_MacSecGetMacSecStats ( uint8 CtrlIdx

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

**Tags:** atp.Status=DRAFT

<span id="page-146-1"></span>**8.3.118 EthIf\_SwitchMacSecGetMacSecStatsNotification**

*Service Name* EthIf\_SwitchMacSecGetMacSecStatsNotification (DRAFT)

*Syntax* void EthIf\_SwitchMacSecGetMacSecStatsNotification (

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

**Stats** d

c*()*

<span id="page-146-2"></span>**[SWS\_EthIf\_91209]**{DRAFT} **Definition of API function EthIf\_MacSecGetMacSec**

*Parameters (in)* CtrlIdx Index of the Ethernet controller within the context of the Ethernet Interface

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* Request the Ethernet Inferface (MACsec per SW) or the Ethernet Transceiver Driver to provide

<span id="page-146-3"></span>**[SWS\_EthIf\_91234]**{DRAFT} **Definition of callback function EthIf\_SwitchMacSec**

const EthSwt\_MgmtInfoType\* MgmtInfoPtr, const Mka\_Stats\_SecYType\* MacSecStatsPtr

has not been accepted

MACsec statistics. The result is returned through EthIf\_MacSecGetMacSecStatsNotification

MgmtInfoPtr Pointer to the management information within the context of an

MacSecStatsPtr Pointer to a structure including the MACsec statistics of an MKA

context of EthSwt.

participant

*Description* Callback to notify that EthIf\_SwitchMacSecGetMacSecStats finished and provide the requested

147 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

<span id="page-147-0"></span>**8.3.119 EthIf\_MacSecGetMacSecStatsNotification**

*Service Name* EthIf\_MacSecGetMacSecStatsNotification (DRAFT)

)

statistics.

<span id="page-147-1"></span>**8.3.120 EthIf\_SwitchMacSecOperational**

)

*Service Name* EthIf\_SwitchMacSecOperational (DRAFT)

*Syntax* Std\_ReturnType EthIf\_SwitchMacSecOperational (

boolean MacSecOperational

**Tags:** atp.Status=DRAFT

*Syntax* void EthIf\_MacSecGetMacSecStatsNotification ( uint8 CtrlIdx,

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

**SecStatsNotification** d

*Service ID [hex]* 0x7d

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

*Service ID [hex]* 0x7e

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (in)*

c*()*

**ational** d

*Parameters (in)*

*Sync/Async* Synchronous

<span id="page-147-2"></span>**[SWS\_EthIf\_91235]**{DRAFT} **Definition of callback function EthIf\_MacSecGetMac**

const Mka\_Stats\_SecYType\* MacSecStatsPtr

Interface

participant

*Description* Callback to notify that EthIf\_MacSecGetMacSecStats finished and provide the requested

<span id="page-147-3"></span>**[SWS\_EthIf\_91236]**{DRAFT} **Definition of API function EthIf\_SwitchMacSecOper-**

const EthSwt\_MgmtInfoType\* MgmtInfoPtr,

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

MacSecStatsPtr Pointer to a structure including the MACsec statistics of an MKA

MgmtInfoPtr Pointer to the management information within the context of an

context of EthSwt.

has not been accepted

MacSecOperational Boolean to notify if MACsec is operational

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

5

148 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

4

<span id="page-148-3"></span>**[SWS\_EthIf\_91212]**{DRAFT} **Definition of API function EthIf\_MacSecOperational**

<span id="page-148-2"></span>Interface

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

*Description* To inform EthIf that MacSec is operational and that EthSM can be informed. (Ethernet Inferface

<span id="page-148-4"></span>**[SWS\_EthIf\_91237]**{DRAFT} **Definition of API function EthIf\_SwitchMacSecSet**

5

149 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Syntax* Std\_ReturnType EthIf\_SwitchMacSecSetControlledPortEnabled ( const EthSwt\_MgmtInfoType\* MgmtInfoPtr,

boolean ControlledPortEnabled

*Reentrancy* Reentrant for different MgmtInfoPtr, Non reentrant for the same MgmtInfoPtr

(MACsec per SW) or the Ethernet Transceiver Driver)

MacSecOperational Boolean to notify if MACsec is operational

has not been accepted

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

*Description* To inform EthIf that MacSec is operational and that EthSM can be notified. (Switch case)

**Tags:** atp.Status=DRAFT

*Syntax* Std\_ReturnType EthIf\_MacSecOperational ( uint8 CtrlIdx,

**Tags:** atp.Status=DRAFT

<span id="page-148-1"></span>**8.3.122 EthIf\_SwitchMacSecSetControlledPortEnabled**

*Service Name* EthIf\_SwitchMacSecSetControlledPortEnabled (DRAFT)

)

boolean MacSecOperational

*Available via* EthIf.h

*Service ID [hex]* 0x1c

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

**ControlledPortEnabled** d

*Service ID [hex]* 0x7f

*Sync/Async* Synchronous

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-148-0"></span>**8.3.121 EthIf\_MacSecOperational**

*Service Name* EthIf\_MacSecOperational (DRAFT)

)

c*()*

d

c*()*

Ethernet Switch Driver. SwitchIdx in context of EthIf, PortIdx in

4

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

<span id="page-149-1"></span>**[SWS\_EthIf\_91238]**{DRAFT} **Definition of API function EthIf\_MacSecSetCon-**

Interface

*Return value* Std\_ReturnType E\_OK: The request has been accepted E\_NOT\_OK: The request

150 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

ControlledPortEnabled Boolean to activate the Controlled Port of the PAE

has not been accepted

*Description* Requests to set the Controlled Port enabled parameter of a PAE.

**Tags:** atp.Status=DRAFT

<span id="page-149-0"></span>**8.3.123 EthIf\_MacSecSetControlledPortEnabled**

*Service Name* EthIf\_MacSecSetControlledPortEnabled (DRAFT)

)

uint8 CtrlIdx,

*Syntax* Std\_ReturnType EthIf\_MacSecSetControlledPortEnabled (

*Reentrancy* Reentrant for different CtrlIdx, Non reentrant for the same CtrlIdx

*Description* Requests to set the Controlled Port enabled parameter of a PAE.

**Tags:** atp.Status=DRAFT

boolean ControlledPortEnabled

*Parameters (in)*

c*()*

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

**trolledPortEnabled** d

*Service ID [hex]* 0x80

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthIf.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

context of EthSwt.

ControlledPortEnabled Boolean to activate the Controlled Port of the PAE

has not been accepted

MgmtInfoPtr Pointer to the management information within the context of an

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

<span id="page-150-0"></span>**8.3.124 EthIf\_GetStreamHandleIdxStatistics**

*Service Name* EthIf\_GetStreamHandleIdxStatistics (draft)

<span id="page-150-4"></span>)

*Service ID [hex]* 0x91

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

c*[\(FO\\_RS\\_Fw\\_00011\)](#page-19-21)*

**Configuration** d

*Parameters (in)*

*Service ID [hex]* 0x92

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

c*[\(FO\\_RS\\_Fw\\_00011\)](#page-19-21)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void EthIf\_GetStreamHandleIdxStatistics ( uint8 SwitchIdx

**Tags:** atp.Status=draft

<span id="page-150-1"></span>**8.3.125 EthIf\_SetStreamHandleIdxConfiguration**

*Service Name* EthIf\_SetStreamHandleIdxConfiguration (draft)

)

Status

in the switch.

**Tags:** atp.Status=draft

*Syntax* void EthIf\_SetStreamHandleIdxConfiguration ( uint8 SwitchIdx,

StreamHandleIdxActivity

uint8 StreamHandleIdxPtr,

boolean StreamHandleIdxActivityStatus

**Statistics** d

<span id="page-150-3"></span>**[SWS\_EthIf\_91027]**{DRAFT} **Definition of API function EthIf\_GetStreamHandleIdx**

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

*Description* This function is called by the Firewall module to get bucket counter statistics from the switch.

<span id="page-150-2"></span>**[SWS\_EthIf\_91025]**{DRAFT} **Definition of API function EthIf\_SetStreamHandleIdx**

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver StreamHandleIdxPtr Pointer to the StreamHandleIdx for which the status shall be set

inactive) to be set

*Description* This function is called by the Firewall module to control the activity status of a StreamHandleIdx

151 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-150-5"></span>Activity status of the StreamHandleIdx (True = active, False =

<span id="page-151-0"></span>**8.4 Callback notifications**

*Service Name* EthIf\_RxIndication

*Syntax* void EthIf\_RxIndication (

)

uint8 CtrlIdx,

uint16 DataLen,

<span id="page-151-3"></span><span id="page-151-1"></span>**8.4.1 EthIf\_RxIndication**

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

c*[\(SRS\\_Eth\\_00169\)](#page-21-1)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

This is a list of functions provided for other modules.

<span id="page-151-2"></span>**[SWS\_EthIf\_00085] Definition of API function EthIf\_RxIndication** d

Eth\_FrameType FrameType, boolean IsBroadcast, const uint8\* PhysAddrPtr, const Eth\_DataType\* DataPtr,

Eth\_BufIdxType RxHandleId

TimeTupleType\* IngressTimeTuplePtr,

<span id="page-151-9"></span>CtrlIdx Index of the physical Ethernet controller within the context of the

PhysAddrPtr Pointer to Physical source address (MAC address in network byte order) of received Ethernet frame

<span id="page-151-8"></span>RxHandleId Unique receive handle id provided by the Ethernet Driver, to

<span id="page-151-7"></span>identify the ingress queue element per physical Ethernet

Ethernet Interface

<span id="page-151-6"></span><span id="page-151-5"></span>DataPtr Pointer to payload of received Ethernet frame. DataLen Length (bytes) of the payload in received frame. IngressTimeTuplePtr Pointer to ingress timestamp provided as time tuple

<span id="page-151-10"></span><span id="page-151-4"></span>FrameType Frame type of received Ethernet frame IsBroadcast parameter to indicate a broadcast frame

controller

**[SWS\_EthIf\_00086]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00087]** dIf development error detection is enabled: the function shall check the parameter [CtrlIdx](#page-151-9) for being valid. If the check fails, the function shall

152 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*Description* Receive indication of an Ethernet frame which was received by the indexed controller

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-48-8).c*()*

**[SWS\_EthIf\_00088]** dIf development error detection is enabled: the function shall check the parameter [DataPtr](#page-151-5) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00151]** dThe Ethernet Driver shall indicate broadcast message with the

**[SWS\_EthIf\_00145]** dIf the VLAN is not active the Ethernet Interface shall increment

<span id="page-152-3"></span>CtrlIdx Index of the physical Ethernet controller within the context of the

Result E\_OK: The transmission was successful, E\_NOT\_OK: The transmission failed.

Ethernet Interface

<span id="page-152-2"></span>BufIdx Index of the transmitted buffer

**[SWS\_EthIf\_00255]** d[EthIf\\_TxConfirmation](#page-152-1) shall pass the Result received within [EthIf\\_TxConfirmation](#page-152-1) to the configured upper layer via [<UL>\\_TxConfirma-](#page-165-0)

**[SWS\_EthIf\_00092]** dIf development error detection is enabled: the function shall check that the service [EthIf\\_Init](#page-53-2) was previously called. If the check fails, the func-

**[SWS\_EthIf\_00093]** dIf development error detection is enabled: the function shall check the parameter [CtrlIdx](#page-152-3) for being valid. If the check fails, the function shall

**[SWS\_EthIf\_00094]** dIf development error detection is enabled: the function shall check the parameter [BufIdx](#page-152-2) for being valid. If the check fails, the function shall raise

153 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

raise the development error [ETHIF\\_E\\_PARAM\\_POINTER](#page-48-9).c*()*

the corresponding measurement data and filter the messagec*()*

<span id="page-152-4"></span>**[SWS\_EthIf\_00091] Definition of API function EthIf\_TxConfirmation** d

parameter [IsBroadcast](#page-151-10) to the Ethernet Interface.c*()*

<span id="page-152-0"></span>**8.4.2 EthIf\_TxConfirmation**

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

*Parameters (in)*

c*()*

[tion](#page-165-0).c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthIf\_TxConfirmation

*Syntax* void EthIf\_TxConfirmation (

)

<span id="page-152-1"></span>uint8 CtrlIdx,

*Description* Confirms frame transmission by the indexed controller

tion shall raise the development error [ETHIF\\_E\\_UNINIT](#page-48-7).c*()*

raise the development error [ETHIF\\_E\\_INV\\_CTRL\\_IDX](#page-48-8).c*()*

the development error [ETHIF\\_E\\_INV\\_PARAM](#page-48-10).c*()*

Eth\_BufIdxType BufIdx, Std\_ReturnType Result

<span id="page-153-0"></span>**8.4.3 EthIf\_CtrlModeIndication**

*Service ID [hex]* 0x0e

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

*Service ID [hex]* 0x0f

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

<span id="page-153-1"></span>**8.4.4 EthIf\_TrcvModeIndication**

*Service Name* EthIf\_TrcvModeIndication

)

*Syntax* void EthIf\_TrcvModeIndication (

<span id="page-153-2"></span>uint8 TrcvIdx, Eth\_ModeType TrcvMode

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

*Service Name* EthIf\_CtrlModeIndication

)

*Syntax* void EthIf\_CtrlModeIndication (

<span id="page-153-3"></span>uint8 CtrlIdx, Eth\_ModeType CtrlMode

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

<span id="page-153-4"></span>**[SWS\_EthIf\_00231] Definition of callback function EthIf\_CtrlModeIndication** d

CtrlIdx Index of the physical Ethernet controller within the context of the

Ethernet Interface

CtrlMode Notified Ethernet controller mode

*Description* Called asynchronously when mode has been read out. Triggered by previous <EthDrv>\_Set ControllerMode call. Can directly be called within the trigger functions.

**[SWS\_EthIf\_00252]** dThe function shall call EthSM\_CtrlModeIndication.c*()*

<span id="page-153-5"></span>**[SWS\_EthIf\_00232] Definition of callback function EthIf\_TrcvModeIndication** d

TrcvMode Notified Ethernet transceiver mode

*Description* Called asynchronously when a mode change has been read out. If the function is triggered by

154 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Interface

previous call of EthTrcv\_SetTransceiverMode it can directly be called within the trigger function.

<span id="page-154-0"></span>**8.4.5 EthIf\_SwitchPortModeIndication**

*Service Name* EthIf\_SwitchPortModeIndication

<span id="page-154-3"></span>)

*Service ID [hex]* 0x46

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

<span id="page-154-1"></span>**8.4.6 EthIf\_SleepIndication**

*Service ID [hex]* 0x68

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf.h

c*[\(SRS\\_Eth\\_00156\)](#page-20-11)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* EthIf\_SleepIndication (draft)

)

*Syntax* void EthIf\_SleepIndication (

uint8 TrcvIdx

**Tags:** atp.Status=draft

*Parameters (in)*

c*()*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* void EthIf\_SwitchPortModeIndication ( uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_ModeType PortMode

<span id="page-154-4"></span>**[SWS\_EthIf\_91055] Definition of API function EthIf\_SwitchPortModeIndication** d

SwitchPortIdx Index of the port at the addressed switch.

PortMode Notified Ethernet Switch port mode.

*Description* The EthIf shall determine the expected notifications based on the EthSwtPort configuration. In

<span id="page-154-2"></span>**[SWS\_EthIf\_91006]**{DRAFT} **Definition of API function EthIf\_SleepIndication** d

*Parameters (in)* TrcvIdx Index of the Ethernet transceiver within the context of the

*Description* This API is called by the corresponding EthTrcv, if a sleep indication was detected on the

155 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Sleep.Request of the connected link partner.

Ethernet Interface

network. This could be used e.g. for Ethernet hardware which is compliant to the OA TC10. In this case the Ethernet hardware (PHY) detect an Sleep.Indication which was triggered by a

API EthIf\_SwitchPortModeIndication()

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver

case the EthSwtPort references an EthTrcv the EthIf expects a notification from the EthTrcv via API EthIf\_TrcvModeIndication(). Otherwise the EthIf expects a notification from the EthSwt via

<span id="page-155-4"></span>**[SWS\_EthIf\_00497]**{DRAFT} dThe function shall call EthSM\_SleepIndication with

<span id="page-155-3"></span>**[SWS\_EthIf\_91024]**{DRAFT} **Definition of callback function EthIf\_StreamHandle**

<span id="page-155-6"></span>returned

inactive)

*Description* The function is called by the EthSwtDrv once it has successfully set the StreamHandleIdx

<span id="page-155-2"></span>**[SWS\_EthIf\_91023]**{DRAFT} **Definition of callback function EthIf\_StreamHandle**

<span id="page-155-5"></span>const uint8\* StreamHandleIdxStatisticsPtr

*Parameters (in)* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver 5

156 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

SwitchIdx Index of the switch within the context of the Ethernet Switch Driver StreamHandleIdxPtr Pointer to the StreamHandleIdx for which the current status is

Activity status of the StreamHandleIdx (True = active, False =

the corresponding EthIfCtrl.c*[\(SRS\\_Eth\\_00156\)](#page-20-11)*

<span id="page-155-0"></span>**8.4.7 EthIf\_StreamHandleIdxConfiguration**

*Service Name* EthIf\_StreamHandleIdxConfiguration (draft)

)

Status

<span id="page-155-1"></span>**8.4.8 EthIf\_StreamHandleIdxStatistics**

*Service Name* EthIf\_StreamHandleIdxStatistics (draft)

)

*Syntax* void EthIf\_StreamHandleIdxStatistics ( uint8 SwitchIdx, uint8 NumberOfBuckets,

*Syntax* void EthIf\_StreamHandleIdxConfiguration ( uint8 SwitchIdx,

StreamHandleIdxActivity

activity status in the switch. **Tags:** atp.Status=draft

uint8 StreamHandleIdxPtr,

boolean StreamHandleIdxActivityStatus

**IdxConfiguration** d

*Service ID [hex]* 0x93

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf\_Cbk.h

c*[\(FO\\_RS\\_Fw\\_00011\)](#page-19-21)*

*Service ID [hex]* 0x94

*Sync/Async* Synchronous *Reentrancy* Reentrant

**IdxStatistics** d

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

4 NumberOfBuckets Number of counting buckets in the switch

*Description* The function is called by the EthSwtDrv once it has successfully retrieved the bucket counter

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

<span id="page-156-3"></span>**[SWS\_EthIf\_00097] Definition of scheduled function EthIf\_MainFunctionRx** d

*Description* The function checks for new received frames and issues reception indications in polling mode.

**[SWS\_EthIf\_00099]** dThe receive frame check shall be pre compile time configurable

157 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

On/Off by the configuration parameter: [EthIfEnableRxInterrupt](#page-188-0).c*()*

Pointer to the bucket counter values

StreamHandleIdx StatisticsPtr

values from the switch. **Tags:** atp.Status=draft

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthIf\_Cbk.h

<span id="page-156-0"></span>**8.5 Scheduled functions**

<span id="page-156-1"></span>**8.5.1 EthIf\_MainFunctionRx**

*Service ID [hex]* 0x20

c*()*

*Available via* SchM\_EthIf.h

<span id="page-156-2"></span>*Service Name* EthIf\_MainFunctionRx

*Syntax* void EthIf\_MainFunctionRx ( void )

c*[\(FO\\_RS\\_Fw\\_00011\)](#page-19-21)*

<span id="page-157-0"></span>**8.5.2 EthIf\_MainFunctionRx\_<PriorityProcessing ShortName>**

*Service Name* EthIf\_MainFunctionRx\_<PriorityProcessing ShortName> (obsolete)

**Tags:** atp.Status=obsolete

*Syntax* void EthIf\_MainFunctionRx\_<PriorityProcessing ShortName> (

EthIfPhysCtrlRxMainFunctionPriorityProcessing.

<span id="page-157-1"></span>**8.5.3 EthIf\_MainFunctionRx\_<IngressQueueProcessing ShortName>**

*Service Name* EthIf\_MainFunctionRx\_<IngressQueueProcessing ShortName> (draft)

*Syntax* void EthIf\_MainFunctionRx\_<IngressQueueProcessing ShortName> (

<span id="page-157-2"></span>**[SWS\_EthIf\_91139]**{DRAFT} **Definition of scheduled function EthIf\_MainFunction**

*Description* The function checks for new received Ethernet frames at the related Ethernet controller and the

XL controller calling CanXL\_Receive() with the respective FifoIdx.

158 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

related ingress queue referenced via EthIfPhysCtrlRxIngressQueueRef, or at the related Can XL controller and the related ingress FIFO referenced via EthIfCanXLCtrlRxIngressFifoRef. In case of Ethernet controller calling Eth\_Receive() with the respective QueueIdx. In case of Can

*Description* The function checks for new received frames at the related Ethernet controller or CanXL

controller and reception queue by calling <EthDrv>\_Receive() with the respective FifoIdx. Eth If\_MainFunctionRx shall receive frames from all FIFOs that are not assigned for processing via

**FunctionRx\_<PriorityProcessing ShortName>** d

void )

**Rx\_<IngressQueueProcessing ShortName>** d

void )

**Tags:** atp.Status=draft

*Service ID [hex]* 0x42

*Service ID [hex]* 0x9c

*Available via* EthIf.h

c*[\(SRS\\_Eth\\_00170\)](#page-21-2)*

c*()*

*Available via* EthIf\_SchM.h

<span id="page-157-3"></span>**[SWS\_EthIf\_91051]**{OBSOLETE} **Definition of scheduled function EthIf\_Main**

<span id="page-158-0"></span>**8.5.4 EthIf\_MainFunctionTx**

*Service ID [hex]* 0x21

c*()*

c*()*

StatePeriod.c*()*

[Reload](#page-196-1).c*()*

*Available via* SchM\_EthIf.h

<span id="page-158-1"></span>**8.5.5 EthIf\_MainFunctionState**

*Service ID [hex]* 0x05

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Available via* EthIf\_SchM.h

*Service Name* EthIf\_MainFunctionState

*Syntax* void EthIf\_MainFunctionState ( void )

*Service Name* EthIf\_MainFunctionTx

*Syntax* void EthIf\_MainFunctionTx ( void )

<span id="page-158-3"></span>state changes.

<span id="page-158-4"></span>**[SWS\_EthIf\_00113] Definition of scheduled function EthIf\_MainFunctionTx** d

*Description* The function issues transmission confirmations in polling mode. It checks also for transceiver

**[SWS\_EthIf\_00100]** dThe transmission confirmation check shall be pre compile time configurable On/Off by the configuration parameter: [EthIfEnableTxInterrupt](#page-189-2).c*()*

**[SWS\_EthIf\_00101]** dThe frequency of polling the transceiver state change shall be configurable by the configuration parameter: [EthIfTrcvLinkStateChgMain-](#page-196-1)

*Description* The function is polling different communication hardware (Ethernet transceiver, Ethernet switch

**[SWS\_EthIf\_00407]** dThe function [EthIf\\_MainFunctionState](#page-158-2) shall poll Ethernet communication hardware related information with the period of EthIfMainFunction-

**[SWS\_EthIf\_00408]** dFor each Ethernet switch port where a link state ETHTRCV\_- LINK\_STATE\_ACTIVE is yielded and references an Ethernet Transceiver the function

159 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

shall poll the signal quality by calling EthSwt\_GetPortSignalQuality.c*()*

<span id="page-158-2"></span>ports) related information, e.g. link state, signal quality.

<span id="page-158-5"></span>**[SWS\_EthIf\_91104] Definition of API function EthIf\_MainFunctionState** d

**[SWS\_EthIf\_00409]** dFor each Ethernet transceiver where a link state of ETHTRCV\_- LINK\_STATE\_ACTIVE is yielded the function shall poll the signal quality by calling

**[SWS\_EthIf\_00410]** dThe obtained signal quality value shall be stored as type of [EthIf\\_SignalQualityResultType](#page-52-5). The value shall always be stored as [Actu](#page-53-4)[alSignalQuality](#page-53-4). If the obtained signal quality is higher than the stored highest signal quality ([HighestSignalQuality](#page-52-6)), then HighestSignalQuality shall be updated with the obtained signal quality. If the obtained signal quality is lower than the lowest signal quality ([LowestSignalQuality](#page-53-5)), then LowestSignalQuality shall be updated

<span id="page-159-0"></span>**[SWS\_EthIf\_00498]** dEthIf shall check its maintained Ethernet hardware (Ethernet switch port, Ethernet transceiver), if the Ethernet hardware has reached the requested

• the timer to switch off the EthSwtPort (see EthIfSwitchOffPortTimeDelay) is not

• the timer to keep the EthSwtPort in ETH\_MODE\_ACTIVE (see EthIfPortStartupActiveTime) is not running and the EthSwtPort has not been requested with

If EthIf detects that the requested mode and / or requested link state has not reached,

1. This shall ensure to re-trigger a wake-up on the network, if e.g. OA TC10 compliant hardware is used (see [\[5,](#page-15-6) OPEN Sleep/Wake-up Specification for Automotive

2. Additionally, the check shall not try to re-establish a requested mode if the timer to switch off the EthSwtPort (requested via EthIfSwitchOffPortTimeDelay) or the timer to keep the EthSwtPort active (requested via EthIfPortStartupActiveTime) is running. Switching-off of the Ethernet hardware in an Ethernet switched network after EthIfSwitchOffPortTimeDelay expires, lead to a situation that an Ethernet switch port and the connected Ethernet hardware (PHY) of the link partner are not synchronized. Thus, first the connected PHY will be switched off and after EthIfSwitchOffPortTimeDelay the Ethernet switch port. This is acceptable since the network management has already confirmed to go to sleep. For example, if using OA TC10 compliant Ethernet hardware, the ECU which is connected to the Ethernet switch trigger a Sleep.Request on the network and bring the connected Ethernet switch ports and its own Ethernet hardware to sleep mode, due to the specified OA TC10 synchronized shutdown of the Ethernet hardware. Thus, the ECU that maintain the Ethernet switch may detect a link down on the affected Ethernet switch port, which should be ignored by the EthIf, if the switch-off of the Ethernet switch port was already triggered but not forwarded to the Ethernet

160 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

EthIf shall re-trigger the requested mode and link state, respectively.c*()*

mode and requested link state under the following conditions:

EthTrcv\_GetPhySignalQuality.c*()*

with the obtained signal quality.c*()*

running AND

Ethernet]).

switch.

Note:

ETH\_MODE\_ACTIVE

<span id="page-160-3"></span>**[SWS\_EthIf\_00499]**{DRAFT} dFor EthIfTransceiver where the referenced EthTrcv is acting as a passive communication slave (EthTrcvActAsSlavePassiveEnabled set to TRUE), EthIf shall check for unexpected link down. If an unexpected link down (link state is requested with ETHTRCV\_LINK\_STATE\_ACTIVE, but current link state is ETHTRCV\_LINK\_STATE\_DOWN) lasts as long as specified in EthIfQualifiedUnexptecedLinkDownTime, EthIf shall trigger to release the affected communication channel by calling EthSM\_SleepIndication. If an unexpected link down was detected, the EthSM shall immediatedly be indicated via EthSM\_TrcvLinkStateChg without con-

Note: [\[SWS\\_EthIf\\_00499\]](#page-160-3) should grant that a communication channel that act as an passive communication channel will shutdown even though the communiation master could not transmit a sleep over the network (e.g. hardware failure, unexpected shut-

Note: This section defines all interfaces, which are required to fulfill the core function-

This section defines all interfaces, which are required to fulfill an optional functionality

BswM\_EthIf\_PortGroupLinkStateChg BswM\_EthIf.h Function called by EthIf to indicate the link state

CanXL\_GetControllerMode CanXL.h Obtains the communication state of the indexed

5

161 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

controller

change of a certain Ethernet switch port group.

<span id="page-160-4"></span>**[SWS\_EthIf\_00103] Definition of optional interfaces in module EthIf** d

<span id="page-160-5"></span>**[SWS\_EthIf\_00102] Definition of mandatory interfaces in module EthIf** d

sidering EthIfQualifiedUnexpectedLinkDownTime.c*[\(SRS\\_Eth\\_00156\)](#page-20-11)*

In this chapter all interfaces required from other modules are listed.

down of the ECU that act as communication master, a.s.o).

*API Function Header File Description*

*API Function Header File Description*

<span id="page-160-0"></span>**8.6 Expected interfaces**

<span id="page-160-1"></span>**8.6.1 Mandatory interfaces**

ality of the module.

c*()*

There are no mandatory interfaces.

<span id="page-160-2"></span>**8.6.2 Optional interfaces**

of the module.

4

indexed controller

indexed controller

CV2x.h Read out values related to a received packet. For

CV2x.h Read out values related to the receive direction for a

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

registers of the PHC. **Tags:** atp.Status=draft

indexed controller

**Tags:** atp.Status=draft

related to the specified priority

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

buffer

related to the specified priority

CanXL\_GetPhysAddr CanXL.h Obtains the physical source address used by the

CanXL\_ProvideTxBuffer CanXL.h Provides access to a transmit buffer of the queue

CanXL\_Transmit CanXL.h Triggers transmission of a previously filled transmit

Eth\_GetControllerMode Eth.h Obtains the communication state of the indexed

Eth\_GetCurrentTimeTuple (draft) Eth.h Reads the time tuple of the current time of the

Eth\_GetPhcTime (draft) Eth.h Returns the current time value out of the HW

Eth\_GetPhysAddr Eth.h Obtains the physical source address used by the

Eth\_ImmediateTransmit (draft) EthIf.h Request transmission of an Ethernet frame, where

Eth\_ProvideTxBuffer Eth.h Provides access to a transmit buffer of the queue

5

162 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Eth\_ReadMii Eth.h Reads a transceiver register

CanXL\_Receive CanXL.h Receive a frame from the related queue. CanXL\_SetControllerMode CanXL.h Enables / Disables Rx/Tx communication of the

CanXL\_TxConfirmation CanXL.h Triggers frame transmission confirmation CanXLTrcv\_GetLinkState CanXLTrcv.h Obtains the link state of the indexed transceiver CanXLTrcv\_GetTransceiverMode CanXLTrcv.h Obtains the state of the indexed transceiver CanXLTrcv\_SetTransceiverMode CanXLTrcv.h Enables / disables the indexed transceiver

*API Function Header File Description*

CV2x\_GetBufCV2xPC5RxParams

CV2x\_GetBufCV2xPC5TxParams

CV2x\_GetChanCV2xPC5TxParams

CV2x\_SetBufCV2xPC5TxParams

(draft)

(draft)

(draft)

(draft)

reception buffer (ingress queue element) of the

given physical Ethernet controller.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

function offered by the receiver

within the trigger functions.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

EthSwt.h Requests the bucket counter values from the switch **Tags:** atp.Status=draft

EthSwt.h Extracts the StreamHandleIdx from the switch

report a transceiver link state change.

"time stamped" by network design.

vendor specific part of the network packet header

message object on a dedicated port of a Switch if EthSwtPortTimeStampSupport is set to TRUE for this port. The selective activation of dedicated message objects for time stamping reduces the number of notification calls only to the required calls. Some HW does store once the egress time stamp marker and some HW needs it always before transmission. There will be no disabled functionality, due to the fact, that the message type is always

triggered by previous EthIf\_GetControllerMode or by EthIf\_SetControllerMode call. Can directly be called

sleep indication was detected on the network. This API is only called if the ECU is acting as a passive communication slave on the corresponding communication channel (the referenced EthTrcv of the affected EthIfTransceiver has set EthTrcvActAs SlavePassiveEnabled to TRUE). This could be used e.g. for Ethernet hardware which is compliant to the OA TC10. In this case the Ethernet hardware detect an Sleep.Indication which was triggered by a Sleep.Request of the connected link partner.

indexed controller

PHC.

buffer

4

Eth\_Receive Eth.h Receive a frame from the related queue. Eth\_ReleaseRxBuffer (draft) EthIf.h Indication from the upper layer to release the

Eth\_SetControllerMode Eth.h Enables / Disables Rx/Tx communication of the

Eth\_SetPpsSignalMode (draft) Eth.h Enables/disables the generation of a PPS signal

Eth\_Transmit Eth.h Triggers transmission of a previously filled transmit

Eth\_TxConfirmation Eth.h Triggers frame transmission confirmation Eth\_WriteMii Eth.h Configures a transceiver register or triggers a

EthSM\_CtrlModeIndication EthSM.h Called when mode has been read out. Either

EthSM\_SleepIndication (draft) EthSM.h This API is called by the EthIf and indicate that a

EthSM\_TrcvLinkStateChg EthSM.h This service is called by the Ethernet Interface to

EthSwt\_PortEnableTimeStamp EthSwt.h Activates egress time stamping on a dedicated

5

163 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

EthSwt\_ExtractStreamHandleIdx

EthSwt\_GetStreamHandleIdxStatistics

(draft)

(draft)

Eth\_SetPhcTime (draft) Eth.h Sets the absolute time of the PHC.

Eth\_SetPhcCorrection (draft) Eth.h Sets PHC parameters to adapt rate and offset of the

*API Function Header File Description*

EthSwt\_EthTxPrepareFrame() with the

only on specific ports.

EthSwt.h This function is called by the EthIf module to control

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

security events to the IdsM.

Fw\_Cbk.h The function is called by the EthIf once it has

from the switch. **Tags:** atp.Status=draft

IdsM.h This API is the application interface to report

(CIT).

switch.

management information to achieve transmission

the activity status of a StreamHandleIdx in the

parameters used by the indexed transceiver

the list of pre-defined firewall rules and returns the inspection result within the InspectionResultPtr.

successfully set the StreamHandleIdx in the switch.

successfully retrieved the bucket counter values

security events with context data to the IdsM.

received packet. For example, this could be RSSI or Channel belonging to one single packet.This API is valid only within the context of WEth\_Receive

a transmitted packet. This API is valid only within

specific buffer (packet to be sent). For example, this can be the desired transmit power or the channel

transceiver. For example, this could be a Channel Busy Ratio (CBR) or the average Channel Idle Time

transceiver's wireless channel.For example, this could be a channel parameter like the frequency.

transceiver's wireless channel. For example, this

the context of WEth\_TxConfirmation.

belonging to one single packet.

could be the bitrate of a channel.

4

EthSwt\_SetMgmtInfo EthSwt.h Extends the Ethernet frame prepared previously by

EthTrcv\_GetBaudRate EthTrcv.h Obtains the baud rate of the indexed transceiver EthTrcv\_GetDuplexMode EthTrcv.h Obtains the duplex mode of the indexed transceiver EthTrcv\_GetLinkState EthTrcv.h Obtains the link state of the indexed transceiver EthTrcv\_GetTransceiverMode EthTrcv.h Obtains the state of the indexed transceiver EthTrcv\_SetTransceiverMode EthTrcv.h Enables / disables the indexed transceiver EthTrcv\_StartAutoNegotiation EthTrcv.h Restarts the negotiation of the transmission

Fw\_InspectPacket (draft) Fw.h This function inspects the network packet against

Fw\_StreamHandleIdxStatistics (draft) Fw\_Cbk.h The function is called by the EthIf once it has

IdsM\_SetSecurityEvent IdsM.h This API is the application interface to report

WEth\_GetBufWRxParams WEth.h Read out values related to the receive direction for a

WEth\_GetBufWTxParams WEth.h Read out values related to the transmit direction for

WEth\_SetBufWTxParams WEth.h Set values related to the transmit direction for a

WEthTrcv\_GetChanRxParams WEthTrcv.h Read values related to the receive direction of the

WEthTrcv\_SetChanRxParams WEthTrcv.h Set values related to the receive direction of a

WEthTrcv\_SetChanTxParams WEthTrcv.h Set values related to the transmit direction of a

5

164 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*API Function Header File Description*

EthSwt\_SetStreamHandleIdx Configuration (draft)

Fw\_StreamHandleIdxConfiguration

IdsM\_SetSecurityEventWithContext

(draft)

Data

For example, this could be the selection of the radio

settings (channel, ...).

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

PhysAddrPtr pointer to Physical source address (MAC address in network byte order) of received Ethernet frame DataPtr Pointer to payload of the received Ethernet frame (i.e. Ethernet header is not provided).

4

WEthTrcv\_SetRadioParams WEthTrcv.h Set values related to a transceiver's wireless radio.

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

<span id="page-164-1"></span>**[SWS\_EthIf\_00104] Definition of configurable interface <User>\_RxIndication** d

Interface FrameType frame type of received Ethernet frame IsBroadcast parameter to indicate a broadcast frame

LenByte Length of received data.

**[SWS\_EthIf\_00105]** dThe callback function shall be configurable by the configuration

165 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

*API Function Header File Description*

c*()*

<span id="page-164-0"></span>**8.6.3 Configurable interfaces**

are not fixed because they are configurable.

*Syntax* void <User>\_RxIndication (

)

*Description* Indicates the reception of an Ethernet frame

parameter: [EthIfRxIndicationFunction](#page-214-1).c*()*

uint8 CtrlIdx,

Eth\_FrameType FrameType, boolean IsBroadcast, const uint8\* PhysAddrPtr, const uint8\* DataPtr, uint16 LenByte

*Service Name* <User>\_RxIndication

*Sync/Async* Synchronous *Reentrancy* Dont care

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* configurable

*Parameters (in)*

c*()*

<span id="page-165-2"></span>**[SWS\_EthIf\_00106] Definition of configurable interface <UL>\_TxConfirmation** d

Interface

**[SWS\_EthIf\_00107]** dThe callback function shall be configurable by the configuration

<span id="page-165-3"></span>**[SWS\_EthIf\_00108] Definition of configurable interface <User>\_TrcvLinkState**

Interface

**[SWS\_EthIf\_00109]** dThe callback function shall be configurable by the configuration

<span id="page-165-4"></span>**[SWS\_EthIf\_00229]** dEthIfControllers not referring to an Ethernet Transceiver, i.e. no valid [EthIfEthTrcvRef](#page-200-0) or [EthIfCanXLTrcvRef](#page-218-0) is configured, shall act as if the transceiver was present and the transceiver status was ETHTRCV\_LINK\_STATE\_AC-

166 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

EthTrcv\_LinkStateType TrcvLinkState

BufIdx Index of the buffer resource

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

ETHTRCV\_LINK\_STATE\_ACTIVE transceiver link is up

TrcvLinkState ETHTRCV\_LINK\_STATE\_DOWN transceiver link is down

*Service Name* <UL>\_TxConfirmation

*Sync/Async* Synchronous *Reentrancy* Dont care

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* configurable

*Parameters (in)*

c*()*

**Chg** d

*Parameters (in)*

c*()*

TIVE.c*()*

*Syntax* void <UL>\_TxConfirmation (

)

<span id="page-165-0"></span>uint8 CtrlIdx,

Eth\_BufIdxType BufIdx, Std\_ReturnType Result

Result –

*Description* Confirms the transmission of an Ethernet frame

parameter: [EthIfTxConfirmationFunction](#page-220-1).c*()*

*Syntax* void <User>\_TrcvLinkStateChg (

*Description* Indicates the change of a transceiver state

parameter: [EthIfTrcvLinkStateChgFunction](#page-219-2).c*()*

<span id="page-165-1"></span>uint8 CtrlIdx,

*Service Name* <User>\_TrcvLinkStateChg

)

*Sync/Async* Synchronous *Reentrancy* Don't care

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* configurable

**[SWS\_EthIf\_00230]** dUpon change of link state [<User>\\_TrcvLinkStateChg](#page-165-1) shall

**Don't care** reentrancy of interface not relevant for this module (in general it is in this

167 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

be invoked for every affected EthIfController.c*()*

Terms and definitions:

**Reentrant** interface is reentrant

case not reentrant).

<span id="page-167-0"></span>**9 Sequence diagrams**

underlying Ethernet Controller Driver.

ease understanding of the specification.

EthIf\_Init(const EthIf\_ConfigType\*)

«module» :EthIf

<span id="page-167-1"></span>**9.1 Initialization**

EthIf\_Initalization EthIf 1.0 fix0ec2

«module» :EcuM

Name: Package: Version: Author:

The sequence diagrams show the basic operations carried out during operation. They show the interaction of the Ethernet Interface with upper layer BSW module and the

Please note that the sequence diagrams are an extension for illustrational purposes to

EthTrcv\_Init(const EthTrcv\_ConfigType\*)

**Figure 9.1: Initialization**

168 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Eth\_Init(const Eth\_ConfigType\*)

«module» :Eth

uint8, uint16)

Eth\_WriteMii(Std\_ReturnType, uint8, uint8,

AUTOSAR CP R23-11

«module» :Eth

EthIf\_CtrlModeIndication(CtrlIdx, ETH\_MODE\_ACTIVE)

Eth\_SetControllerMode

(CtrlIdx, ETH\_MODE\_ACTIVE)

EthTrcv\_TransceiverLinkStateRequest(TrcvIdx, ETHTRCV\_LINK\_STAT\_ACTIVE)

> EthIf\_TrcvModeIndication(CtrlIdx, ETH\_MODE\_ACTIVE): int

**Figure 9.2: Communication Initialization**

169 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

ETH\_MODE\_ACTIVE)

EthTrcv\_SetTransceiverMode(TrcvIdx,

<span id="page-168-0"></span>**9.2 Communication Initialization**

EthSM\_CtrlModeIndication(CtrlIdx, ETH\_MODE\_ACTIVE)

EthIf\_SetControllerMode(CtrlIdx, ETH\_MODE\_ACTIVE)

EthIf\_CommunicationInitialization

«module» :EthIf

«module» :EthSM

Name: Package: Version: Author:

EthIf 1.0 fix0ec2 AUTOSAR CP R23-11

«module» :Eth

Eth\_WriteMii(Std\_ReturnType, uint8, uint8,

uint8, uint16)

«Module» :EthSwt

Eth\_Init(const Eth\_ConfigType\*)

**Figure 9.3: Switch Initialization**

170 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

EthTrcv\_Init(const EthTrcv\_ConfigType\*)

<span id="page-169-0"></span>**9.3 Switch Initialization**

EthIf\_SwitchInitalization

EthIf\_Init(const EthIf\_ConfigType\*)

«module» :EthIf

EthSwt\_Init(const EthSwt\_ConfigType\*)

«module» :EcuM

EthIf 1.0 fix0ec2

Name: Package: Version: Author:

AUTOSAR CP R23-11

<span id="page-170-0"></span>**9.4 Data Transmission**

EthIf\_DataTransmission

UL «module»

UL\_TxConfirmation(CtrlIdx,

Bufidx)

[mation](#page-152-1).c*()*

EthIf\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType, boolean,

uint16, const uint8\*)

EthIf\_ProvideTxBuffer (BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*,

EthIf 1.0 fix0ec2

uint8\*\*\*, uint16\*\*)

Name: Package: Version: Author:

:EthIf

Eth\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType , boolean, uint16, const uint8\*)

uint16\*\*)

Eth\_ProvideTxBuffer(BufReq\_ReturnType, uint8, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*,

EthIf\_MainFunctionTx()

EthIf\_TxConfirmation(uint8, Eth\_BufIdxType, Std\_ReturnType)

**Figure 9.4: Frame Transmission in Polling Mode**

<span id="page-170-1"></span>**[SWS\_EthIf\_00115]** dIn each call of [EthIf\\_MainFunctionTx](#page-158-3) the component shall

Note: The Ethernet Interface expects that each Ethernet Controller Driver issues confirmations for all transmitted frames using the call-back function [EthIf\\_TxConfir-](#page-152-1)

**[SWS\_EthIf\_00125]** d[EthIf\\_TxConfirmation](#page-152-1) shall forward the confirmation to the registered call-back functions <User>\_TxConfirmation.c*()*

171 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

call <EthDrv>\_TxConfirmation for all Ethernet Controller Drivers.

uint8)

Eth\_TxConfirmation(void,

AUTOSAR CP R23-11

«module» :Eth

UL «module»

UL\_TxConfirmation(CtrlIdx,

BufIdx)

EthIf\_TransmissionInterrupt

EthIf\_ProvideTxBuffer (BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*,

EthIf 1.0 fix0ec2

Name: Package: Version: Author:

:EthIf

uint8\*\*\*, uint16\*\*) Eth\_ProvideTxBuffer(BufReq\_ReturnType,

EthIf\_TxConfirmation(uint8, Eth\_BufIdxType, Std\_ReturnType)

**Figure 9.5: Frame Transmission in Interrupt Mode**

172 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

uint16\*\*)

uint8, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*,

AUTOSAR CP R23-11

«module» :Eth

Eth\_TxIrqHdlr\_

<span id="page-172-0"></span>**9.5 Data Reception**

EthIf 1.0 fix0ec2

EthIf\_DataReception

Name: Package: Version: Author:

Name: Package: Version: Author:

EthIf\_ReceptionInterrupt

EthIf 1.0 fix0ec2

UL «module»

UL\_RxIndication(CtrlIdx, DataPtr, LenByte)

UL «module»

UL\_RxIndication(CtrlIdx, DataPtr, LenByte)

:EthIf

EthIf\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*, const Eth\_DataType\*, uint16, TimeTupleType\*, Eth\_BufIdxType)

**Figure 9.6: Frame Reception in Polling Mode**

:EthIf

**Figure 9.7: Frame Reception in Interrupt Mode**

173 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Eth\_Receive(uint8, uint8,

EthIf\_MainFunctionRx()

Eth\_RxStatusType\*\*)

AUTOSAR CP R23-11

«module» :Eth

«module» :Eth

EthIf\_RxIndication(uint8, Eth\_FrameType, boolean, Eth\_RxIrqHdlr\_<Ct

const uint8\*, const Eth\_DataType\*, uint16, TimeTupleType\*, Eth\_BufIdxType)

<span id="page-173-0"></span>**9.6 Link State Change**

EthIf\_LinkStateChange

Name: Package: Version: Author:

alt

EthIf 1.0 fix0ec2

UL «module»

[EthIfMainFunctionStatePeriod NOT defined]

[EthIfMainFunctionStatePeriod defined]

UL\_LinkStateChange(CtrlIdx, LinkState)

:EthIf

EthIf\_MainFunctionRx()

EthIf\_MainFunctionState()

EthTrcv\_LinkStateType\*\*)

**Figure 9.8: Link State Change**

174 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

EthTrcv\_GetLinkState(Std\_ReturnType, uint8,

AUTOSAR CP R23-11

<span id="page-174-0"></span>**9.7 Link State Change without Port Groups**

EthIf\_EthSwt\_LinkStateChange\_NoPortGroup

«module» :EthSM

EthIf 1.0 fix0ec2

Name: Package: Version: Author:

> EthSM\_TrcvLinkStateChg(uint8, EthTrcv\_LinkStateType)

External Reference

EthIf\_MainFunctionRx()

EthIf\_MainFunctionState()

**Figure 9.9: Link State Change without Port Groups**

175 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

EthSwt\_GetLinkState(Std\_ReturnType, uint8, uint8, EthTrcv\_LinkStateType\*\*)

«module» :EthIf

AUTOSAR CP R23-11

«module» :EthTrcv

«Module» :EthSwt

EthTrcv\_GetLinkState(Std\_ReturnType, uint8, EthTrcv\_LinkStateType\*\*)

«module» :EthTrcv

«Module» :EthSwt

EthTrcv\_GetLinkState(Std\_ReturnType, uint8, EthTrcv\_LinkStateType\*\*)

<span id="page-175-0"></span>**9.8 Link State Change with Port Groups**

loop over all ports in goup

«module» :EthSM

Name: Package: Version: Author:

alt

EthIf 1.0 fix0ec2

[EthIfMainFunctionStatePeriod NOT defined]

EthIf\_EthSwt\_LinkStateChangePortGroupControl

[EthIfMainFunctionStatePeriod defined]

EthSM\_TrcvLinkStateChg(uint8, EthTrcv\_LinkStateType)

«module» :EthIf

EthIf\_MainFunctionState()

EthIf\_MainFunctionRx()

EthSwt\_GetLinkState(Std\_ReturnType, uint8, uint8, EthTrcv\_LinkStateType\*\*)

**Figure 9.10: Link State Change with Port Groups**

176 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

<span id="page-176-0"></span>**9.9 Link State Change with Port Groups and Partial Network Clus-**

«module» :EthIf

External Reference

loop over all ports in goup

EthSM\_TrcvLinkStateChg(uint8, EthTrcv\_LinkStateType)

«module» :EthSM

EthIf\_EthSwt\_LinkStateChangePortGroupPNC

BswM\_EthIf\_PortGroupLinkStateChg(EthIf\_SwitchPortGroupIdxType,

EthTrcv\_LinkStateType)

**ter**

EthIf 1.0 fix0ec2

«module» BswM

Name: Package: Version: Author:

AUTOSAR CP R23-11

«module» :EthTrcv

«Module» :EthSwt

EthTrcv\_GetLinkState(Std\_ReturnType, uint8, EthTrcv\_LinkStateType\*\*)

EthSwt\_GetLinkState(Std\_ReturnType, uint8, uint8, EthTrcv\_LinkStateType\*\*)

**Figure 9.11: and Partial Network Cluster**

177 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

EthIf\_MainFunctionState()

EthIf\_MainFunctionRx()

Eth Rx frame()

«Module» :Eth

<span id="page-177-0"></span>**9.10 Switch Management support**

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

**Figure 9.12: Switch Management support for transmission**

178 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Update Rx Managenment Info

[(RxMgmtObject.Ownership ==

(Management Info Available)]:

EthSwt\_MainFunction()

RxMgmtObject.Ownership =

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_<UPPER\_LAYER>

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_ETHSWT) &&

AUTOSAR CP R23-11

EthRxFrame

-

 

«Module» :Eth

EthSwt\_EthTxAdaptBufferLength(uint16\*\*)

«Module» :EthIf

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

**Figure 9.13: Switch Management support for reception**

179 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

opt EthSwt Tx Switch management info preparation [EthSwtSwitchManagementSupport == ON]

<span id="page-179-0"></span>**10 Configuration specification**

<span id="page-179-1"></span>**10.1 How to read this chapter**

Ethernet Interface.

SWS\_BSWGeneral [\[6\]](#page-15-7).

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-179-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-179-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

+container

+container

**Figure 10.1: Ethernet Interface**

180 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

EthIfConfigSet: EcucParamConfContainerDef

EthIfGeneral: EcucParamConfContainerDef

intend to leave Chapter [10.1](#page-179-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-222-0) specifies published information of the module Ethernet Interface.

<span id="page-179-2"></span>**10.2 Containers and configuration parameters**

EthIf: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

of the parameters describe Chapter [7](#page-22-0) and Chapter [8.](#page-50-0)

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

+parameter

+parameter

+parameter

+parameter

EthIfEnableTxInterrupt: EcucBooleanParamDef

EcucBooleanParamDef

EcucFloatParamDef min = 0 max = INF

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

EthIfGetCounterState: EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

EthIfWakeUpSupport: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

**Figure 10.2: Ethernet Interface general configuration structure**

181 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

EthIfStartAutoNegotiation: EcucBooleanParamDef

EthIfRxIndicationIterations: EcucIntegerParamDef

EthIfGeneral: EcucParamConfContainerDef

EthIfPortStartupActiveTime: EcucFloatParamDef min = 0.001 max = 65.535 lowerMultiplicity = 0

> EcucBooleanParamDef defaultValue = false

EthIfSwitchManagementSupport: EcucBooleanParamDef

> EcucBooleanParamDef defaultValue = false

EthIfEnableSignalQualityApi: EcucBooleanParamDef

EthIfEnableSecurityEventReporting: EcucBooleanParamDef defaultValue = false

EthIfEnableCV2xApi: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

NO\_FIREWALL: EcucEnumerationLiteralDef

FIREWALL\_WITHOUT\_PERSTREAMFILTERING: EcucEnumerationLiteralDef

FIREWALL\_WITH\_PERSTREAMFILTERING: EcucEnumerationLiteralDef

EthIfGeneral: EcucParamConfContainerDef

EthIfSwitchOffPortTimeDelay: EcucFloatParamDef min = 0.001 max = 65.535 lowerMultiplicity = 0 upperMultiplicity = 1

EcucFloatParamDef

EthIfVerifyConfigApi: EcucBooleanParamDef defaultValue = false

EthIfGetCtrlIdxList: EcucBooleanParamDef

EthIfEnableWEthApi: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

EthIfSignalQualityCheckPeriod: EcucFloatParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthIfSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthIfFwSupport: EcucEnumerationParamDef

**Figure 10.3: Ethernet Interface general configuration structure (continued)**

182 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

EthIfPhcSupport: EcucBooleanParamDef

min = 0 max = INF lowerMultiplicity = 0

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

+parameter

EthIfMainFunctionStatePeriod: upperMultiplicity = 1

upperMultiplicity = 1 EthIfSetForwardingModeApi:

+parameter

+parameter

+parameter

defaultValue = false EthIfGetVlanIdSupport:

+parameter

+parameter

+parameter

+parameter

+literal

+literal

+literal

EthIfFrameType: EcucIntegerParamDef

EthIfOwner: EcucIntegerParamDef

EthIfFrameOwnerPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthIfRxIndicationFunction: EcucFunctionNameDef

EthIfTxConfirmationFunction: EcucFunctionNameDef

EthIfTrcvLinkStateChgFunction: EcucFunctionNameDef

min = 0 max = 65535

min = 0 max = 255

+parameter

+parameter

+parameter

+parameter

+subContainer

+parameter

EthIfFrameOwnerConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthIfRxIndicationConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthIfTxConfirmationConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthIfTrcvLinkStateChgConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

EthIfController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthIfTransceiver: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthIfSwitch: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthIfSwitchPortGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.4: Ethernet Interface interface configuration structure**

183 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

EthIfPhysController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthIfConfigSet: EcucParamConfContainerDef

EthSwtConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from EthSwt)

ETHIF\_SWITCH\_PORT\_GROUP\_LINK\_INFO: EcucEnumerationLiteralDef ETHIF\_SWITCH\_PORT\_GROUP\_CONTROL: EcucEnumerationLiteralDef

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from EthSwt)

+destination

+literal

+literal

+destination

EthIfSwitchRef: EcucReferenceDef requiresSymbolicNameValue = true

**Figure 10.5: Ethernet Interface Switch configuration structure**

EthIfSwitchPortGroupIdx: EcucIntegerParamDef

EthIfSwitchPortGroupRefSemantics: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthIfPortRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

requiresSymbolicNameValue = true

**Figure 10.6: Ethernet Interface SwitchPortGroup configuration structure**

184 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

min = 0 max = 255 withAuto = true symbolicNameValue = true

EthIfSwitchIdx: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

+reference

+parameter

+reference

+parameter

+parameter

EthIfSwitch: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthIfSwitchPortGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthIfPhysCtrlRxMainFunctionPeriod: EcucFloatParamDef

EthIfPhysCtrlRxIngressQueueRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

EthCtrlConfigIngressQueue: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* +destination (from Eth)

> EthIfPhysCtrlRxIndicationIterations: EcucIntegerParamDef

> > lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+destination

CanXLEthIngressFifo: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from CanXLDrv)

EthIfCanXLCtrlRxIngressFifoRef: EcucReferenceDef

EthIfWEthCtrlRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

WEthCtrlConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+parameter

+reference

+parameter

+reference

+reference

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

+reference

**Figure 10.7: Ethernet Interface physical controller configuration structure**

185 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

+parameter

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

EthIfCanXLCtrlRef: EcucReferenceDef

EthIfCV2xCtrlRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

EthIfClkUnit: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthIfEthCtrlRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+reference

+subContainer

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

EthIfPaeInstanceRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

**Figure 10.8: Ethernet Interface controller configuration structure**

186 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

+reference

+parameter

+reference

min = 0 max = 255 withAuto = true symbolicNameValue = true

min = 0 max = 4095 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+reference

+parameter

+parameter

+reference

min = 64 max = 9000

EthIfMaxTxBufsTotal: EcucIntegerParamDef min = 1 max = 4294967295

> MkaPaeInstance: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

EthIfSwitch: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthIfSwitchPortGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

NO\_MACSEC: EcucEnumerationLiteralDef

HW\_MACSEC: EcucEnumerationLiteralDef

SW\_MACSEC: EcucEnumerationLiteralDef

+literal

+destination

+literal

+literal

EthIfTransceiver: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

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

WEthTrcvConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from WEthTrcv)

+destination

+destination

EthIfTransceiver: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthIfGeneral: EcucParamConfContainerDef

EthIfSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

EthIfTransceiverIdx: EcucIntegerParamDef

EthIfEthTrcvRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference +destination

EthIfWEthTrcvRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

EthIfQualifiedUnexpectedLinkDownTime: EcucFloatParamDef

EthIfCanXLTrcvRef: EcucReferenceDef

**Figure 10.9: Ethernet Interface transceiver configuration structure**

SEV\_ETH\_DROP\_UNKNOWN\_ETHERTYPE: EcucReferenceDef

SEV\_ETH\_DROP\_VLAN\_DOUBLE\_TAG: EcucReferenceDef

SEV\_ETH\_DROP\_INV\_VLAN: EcucReferenceDef

SEV\_ETH\_DROP\_MAC\_COLLISION: EcucReferenceDef

**Figure 10.10: Ethernet security event ref**

187 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

EthIfEnableSecurityEventReporting: EcucBooleanParamDef defaultValue = false

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+reference

+reference

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

min = 0 max = 255 withAuto = true symbolicNameValue = true

+parameter

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

+reference

<span id="page-187-0"></span>**10.2.1 EthIf**

**Included Containers**

<span id="page-187-1"></span>**10.2.2 EthIfGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**SWS Item [ECUC\_EthIf\_00091] Parameter Name** EthIfEnableCV2xApi **Parent Container** [EthIfGeneral](#page-187-3)

**Type** EcucBooleanParamDef

**Description** Enables / Disables API's for CV2x

**SWS Item [ECUC\_EthIf\_00049]**

**SWS Item [ECUC\_EthIf\_00001]**

**SWS Item [ECUC\_EthIf\_00004] Parameter Name** EthIfDevErrorDetect **Parent Container** [EthIfGeneral](#page-187-3)

**Type** EcucBooleanParamDef

**Container Name** EthIfGeneral **Parent Container** [EthIf](#page-187-4)

**Description** Configuration of the EthIf (Ethernet Interface) module.

**Container Name Multiplicity Scope / Dependency**

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[EthIfConfigSet](#page-198-3) 1 Collecting container for all parameters with post-build

[EthIfGeneral](#page-187-3) 1 This container contains the general configuration parameters of

**Description** This container contains the general configuration parameters of the Ethernet Interface.

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-187-2"></span>5

188 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

<span id="page-187-4"></span>configuration classes.

<span id="page-187-3"></span>the Ethernet Interface.

**Module Name** EthIf

**Post-Build Variant Support** true

4

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-188-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Switches the reporting of security events to the IdsM: - true: reporting is enabled. -

**Link time** –

**Post-build time** –

5

189 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Description** Enable/disable the APIs read and clear the signal quality.

false: reporting is disabled. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthIfGeneral](#page-187-3)

**Scope / Dependency** scope: local

**Parent Container** [EthIfGeneral](#page-187-3)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [EthIfGeneral](#page-187-3)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**SWS Item [ECUC\_EthIf\_00076] Parameter Name** EthIfEnableSignalQualityApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthIf\_00079]**

**Type** EcucBooleanParamDef

**Parameter Name** EthIfEnableSecurityEventReporting

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_EthIf\_00005] Parameter Name** EthIfEnableRxInterrupt

**Type** EcucBooleanParamDef

**Description** Enables / Disables receive interrupt.

**Multiplicity Configuration Class**

**Value Configuration Class**

Firewall is used. Network packet is forwarded to

Firewall module for inspection. **Tags:** atp.Status=draft

4

**Link time** –

<span id="page-189-2"></span>**Post-build time** –

**Link time** –

<span id="page-189-1"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [EthIfGeneral](#page-187-3)

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item [ECUC\_EthIf\_00094] Parameter Name** EthIfFwSupport **Parent Container** [EthIfGeneral](#page-187-3)

**Description** Enables / Disables the Firewall usage.

**Type** EcucEnumerationParamDef **Range** FIREWALL\_WITHOUT\_

<span id="page-189-0"></span>**Tags:** atp.Status=draft

PERSTREAMFILTERING

5

190 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthIf\_00075] Parameter Name** EthIfEnableWEthApi **Parent Container** [EthIfGeneral](#page-187-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_EthIf\_00006] Parameter Name** EthIfEnableTxInterrupt

**Type** EcucBooleanParamDef

**Description** Enables / Disables the transmit interrupt.

**Description** Enables / Disables API's for WEth / WEthTrcv

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Firewall used with per stream filtering in switch core. Network packet will be forwarded to EthSwt Drv to extract the StreamHandleIdx and afterwards it is forwarded to the Firewall module.

**Tags:** atp.Status=draft

<span id="page-190-0"></span>**Tags:** atp.Status=draft

4

NO\_FIREWALL No Firewall is used.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

191 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Description** Enables / Disables the Get and Reset Measurement Data API

FIREWALL\_WITH\_ PERSTREAMFILTERING

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [EthIfGeneral](#page-187-3)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthIf\_00034] Parameter Name** EthIfGetBaudRate **Parent Container** [EthIfGeneral](#page-187-3)

**Type** EcucBooleanParamDef

**Description** Enables / Disables GetBaudRate API.

**Description** Enables / Disables GetCounterState API.

**Value Configuration Class Pre-compile time** X All Variants

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthIfGeneral](#page-187-3)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**SWS Item [ECUC\_EthIf\_00035] Parameter Name** EthIfGetCounterState

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**SWS Item [ECUC\_EthIf\_00072]**

**Type** EcucBooleanParamDef

**Parameter Name** EthIfGetAndResetMeasurementDataApi

**Value Configuration Class**

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-191-0"></span>**Post-build time** –

**Description** Enables/Disables the Global Time APIs used amongst others by Global Time Synchronization over Ethernet.

**Link time** –

**Post-build time** –

5

192 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthIfGeneral](#page-187-3)

**Scope / Dependency** scope: local

**Parent Container** [EthIfGeneral](#page-187-3)

**Scope / Dependency** scope: local

**Parent Container** [EthIfGeneral](#page-187-3)

**SWS Item [ECUC\_EthIf\_00023] Parameter Name** EthIfMainFunctionPeriod

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_EthIf\_00039] Parameter Name** EthIfGlobalTimeSupport

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**SWS Item [ECUC\_EthIf\_00071] Parameter Name** EthIfGetVlanIdSupport

**Type** EcucBooleanParamDef

**Description** Enables / Disables GetVlanId API.

**SWS Item [ECUC\_EthIf\_00070] Parameter Name** EthIfGetCtrlIdxList **Parent Container** [EthIfGeneral](#page-187-3)

**Type** EcucBooleanParamDef

**Description** Enables / Disables GetCtrlIdxList API.

4 **Description** Specifies the period of main function EthIf\_MainFunctionRx and EthIf\_MainFunctionTx

**Pre-compile time** X All Variants

Interface does not require this information but the BSW scheduler.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

193 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

dependency: If parameter is defined, then EthIf\_MainFunctionState shall be generated.

**Link time** –

**Post-build time** –

**Description** Specifies the period of main function EthIf\_MainFunctionState in seconds. Ethernet

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthIfGeneral](#page-187-3)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthIf\_00003] Parameter Name** EthIfMaxTrcvsTotal **Parent Container** [EthIfGeneral](#page-187-3)

**Type** EcucIntegerParamDef

**Description** Limits the total number of transceivers.

**SWS Item [ECUC\_EthIf\_00056] Parameter Name** EthIfMainFunctionStatePeriod

**Type** EcucFloatParamDef

**Type** EcucFloatParamDef

in seconds. Ethernet Interface does not require this information but the BSW scheduler.

**SWS Item [ECUC\_EthIf\_00102] Parameter Name** EthIfPhcSupport **Parent Container** [EthIfGeneral](#page-187-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthIfGeneral](#page-187-3)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [EthIfGeneral](#page-187-3)

**Multiplicity** 0..\*

**Default value** – **Length** 1-32 **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_EthIf\_00024] Parameter Name** EthIfPublicCddHeaderFile

**Type** EcucStringParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthIf\_00055] Parameter Name** EthIfPortStartupActiveTime

**Type** EcucFloatParamDef **Range** [0.001 .. 65.535]

**Value Configuration Class**

**Description** Enables/Disables the PTP HW Clock (PHC).

Controller.

<span id="page-193-0"></span>**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

This is only used for ports in EthIfSwtPortGroups which are not referenced by any EthIf

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Link time** –

**Post-build time** –

**Description** Denote the time delay after the mode "ETH\_MODE\_ACTIVE" of all EthIfSwitchPorts are requested via EthIf\_StartAllPorts.

**Post-build time** –

**Description** Defines header files for callback functions which shall be included in case of CDDs.

5

194 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Range of characters is 1.. 32.

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Maximum number of Ethernet frames per Ethernet controller polled from the Ethernet

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

context of EthIf\_MainfunctionState. The value shall be an integral multiple of EthIfMain

driver within EthIf\_MainFunctionRx.

**Link time** –

<span id="page-194-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Specifies the period in units of seconds in which the signal quality it polled in the

5

195 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

FunctionStatePeriod.

**Value Configuration Class Pre-compile time** X All Variants

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Parent Container** [EthIfGeneral](#page-187-3)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [EthIfGeneral](#page-187-3)

**Scope / Dependency** scope: local

**Parent Container** [EthIfGeneral](#page-187-3)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**SWS Item [ECUC\_EthIf\_00077]**

**Type** EcucFloatParamDef **Range** [-INF .. INF]

**Parameter Name** EthIfSignalQualityCheckPeriod

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**SWS Item [ECUC\_EthIf\_00062] Parameter Name** EthIfSetForwardingModeApi

**Type** EcucBooleanParamDef

**Description** Enables /disables EthIf\_SetForwardingMode API.

**SWS Item [ECUC\_EthIf\_00030] Parameter Name** EthIfRxIndicationIterations

**Type** EcucIntegerParamDef

**Value Configuration Class**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Enables/Disables the Switch management APIs to support a Switch-port specific

**Link time** –

**Post-build time** –

will be executed.

Controller.

state).

**Description** Denote the time delay after the mode "ETH\_MODE\_DOWN" of a EthIfSwitchPortGroup

5

196 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

This is only used for EthIfSwtPortGroups which are not referenced by any EthIf

The time delay shall be greater than the UdpNm timings, because UdpNm shall finish its shutdown handling. (Repeat Message State, Prepare Bus-Sleep state, Bus-Sleep

<span id="page-195-0"></span>communication attribute access.

dependency: If this parameter is defined, the EthIf\_MainFunctionState shall be generated and parameter EthIfEnableSignalQualityApi shall be set to TRUE.

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

**Parent Container** [EthIfGeneral](#page-187-3)

**Scope / Dependency** scope: local

**Parent Container** [EthIfGeneral](#page-187-3)

**Scope / Dependency** scope: local

**Parent Container** [EthIfGeneral](#page-187-3)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true

**SWS Item [ECUC\_EthIf\_00054] Parameter Name** EthIfSwitchOffPortTimeDelay

**Type** EcucFloatParamDef **Range** [0.001 .. 65.535]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_EthIf\_00064]**

**Type** EcucBooleanParamDef

**Parameter Name** EthIfSwitchManagementSupport

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_EthIf\_00033] Parameter Name** EthIfStartAutoNegotiation

**Type** EcucBooleanParamDef

**Description** Enables / Disables StartAutoNegotiation API.

<span id="page-196-1"></span>VARIANT-POST-BUILD

4

**Post-build time** –

**Description** Specifies the frequency of transceiver link state change checks in each period of main

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

function EthIf\_MainFunctionTx.

**Link time** –

<span id="page-196-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

5

197 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

SleepTime)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: EthIfSwitchOffPortTimeDelay > (UdpNmTimeoutTime + UdpNmWaitBus

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [EthIfGeneral](#page-187-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity** 1

**Default value** false

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthIf\_00007] Parameter Name** EthIfVersionInfoApi **Parent Container** [EthIfGeneral](#page-187-3)

**Type** EcucBooleanParamDef

**Description** Enables / Disables version info API

**SWS Item [ECUC\_EthIf\_00063] Parameter Name** EthIfVerifyConfigApi **Parent Container** [EthIfGeneral](#page-187-3)

**Type** EcucBooleanParamDef

**Description** Enables /disables EthIf\_VerifyConfig API.

**SWS Item [ECUC\_EthIf\_00009]**

**Type** EcucIntegerParamDef

**Parameter Name** EthIfTrcvLinkStateChgMainReload

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

TRUE: wake-up handling is supported FALSE: wake-up handling is not supported

**Link time** –

**Post-build time** –

[EthIfSecurityEventRefs](#page-220-2) 0..1 Container for the references to IdsMEvent elements representing

198 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Pre-Compile-Time, e.g. EthIf\_CheckWakeup.

**Description** Enables / Disables version info API macro implementation.

**Description** Configures if wake-up handling is supported or not:

**Container Name Multiplicity Scope / Dependency**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

This configuration parameter also enables particular other the API at

the security events that the EthIf module shall report to the IdsM in case the coresponding security related event occurs (and if EthIfEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended

by vendor-specific security events.

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthIfGeneral](#page-187-3)

**Scope / Dependency** scope: local

**Parent Container** [EthIfGeneral](#page-187-3)

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthIf\_00040] Parameter Name** EthIfWakeUpSupport

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**SWS Item [ECUC\_EthIf\_00008] Parameter Name** EthIfVersionInfoApiMacro

**Type** EcucBooleanParamDef

**Value Configuration Class**

<span id="page-198-3"></span>The usage of EthIfEthCtrlRef, EthIfCanXLCtrlRef, and EthIfWEth

If EthIfSwitchPortGroups are controlled by PNC one EthIfSwitch

The host port shall be part of all EthIfSwitchPortGroups. The up link port of a master switch and the up link port of the slave switch shall be part of all EthIfSwitchPortGroups that contain EthSwtPorts belonging to the slave switch.

The usage of EthIfEthTrcvRef, EthIfCanXLTrcvRef, and EthIf

CtrlRef and EthIfCV2xCtrlRef is exclusive OR.

PortGroup per PNC shall exist.

<span id="page-198-2"></span>WEthTrcvRef is exclusive OR.

Communication Controllers. Upper layer BSW modules and the EthIf itself use this

<span id="page-198-0"></span>**10.2.3 EthIfConfigSet**

**Configuration Parameters**

<span id="page-198-1"></span>**10.2.4 EthIfController**

**Configuration Parameters**

**SWS Item [ECUC\_EthIf\_00025] Container Name** EthIfController **Parent Container** [EthIfConfigSet](#page-198-3)

**SWS Item [ECUC\_EthIf\_00026]**

**Parameter Name** EthIfCtrlIdx **Parent Container** [EthIfController](#page-198-2)

**Multiplicity** 1

**Included Containers**

**Parent Container** [EthIf](#page-187-4)

**SWS Item [ECUC\_EthIf\_00010] Container Name** EthIfConfigSet

**Container Name Multiplicity Scope / Dependency**

[EthIfFrameOwnerConfig](#page-202-1) 1..\* Configuration of Ethernet frame owner

[EthIfRxIndicationConfig](#page-214-2) 1..\* Configuration of receive callback functions.

[EthIfTrcvLinkStateChgConfig](#page-219-3) 1..\* Specifies link state change callback function

**Description** This container contains the configuration of EthIfController.

**Description** This parameter provides a zero-based consecutive index of the Ethernet

5

199 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

index to identify a Ethernet CC.

[EthIfTxConfirmationConfig](#page-219-4) 0..\* Configuration of transmit indication callback functions.

**Description** Collecting container for all parameters with post-build configuration classes.

[EthIfController](#page-198-2) 1..\* This container contains the configuration of EthIfController.

[EthIfSwitch](#page-215-2) 0..\* This container contains the configuration of EthIfSwitches. [EthIfSwitchPortGroup](#page-215-3) 0..\* This container contains the configuration of EthIfSwitchPort Groups.

[EthIfTransceiver](#page-217-1) 0..\* This container contains the configuration of EthIfTransceiver.

[EthIfPhysController](#page-208-1) 1..\* This container contains the configuration of EthIfPhysController.

4

**Pre-compile time** X All Variants

Note: In case a VLAN tag is used for the EthIfCtrl, the frame length of the Ethernet

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: 1) EthIfVlanId. 2) [Draft] If EthIfController.EthIfMacSecSupport is set to HW\_MACSEC or SW\_MACSEC then the Mtu will need a proper adaption of the MTU size (MTU size has to be decreased by 24 bytes to avoid packets with a greater size

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Specifies the maximum transmission unit (MTU) of the EthIfCtrl in [bytes].

frame will increase by 4 bytes.

withAuto = true

<span id="page-199-0"></span>then 1500).

**Description** MACsec support of the ethernet interface controller.

**Tags:** atp.Status=draft

HW\_MACSEC –

<span id="page-199-1"></span>NO\_MACSEC –

SW\_MACSEC –

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

200 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** EthIfCtrlMtu **Parent Container** [EthIfController](#page-198-2)

**Range** 64 .. 9000

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Default value** [NO\\_MACSEC](#page-199-1)

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Range**

**SWS Item [ECUC\_EthIf\_00089] Parameter Name** EthIfMacSecSupport **Parent Container** [EthIfController](#page-198-2)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**SWS Item [ECUC\_EthIf\_00032]**

**Type** EcucIntegerParamDef

**Value Configuration Class**

4

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthIfVlanId **Parent Container** [EthIfController](#page-198-2)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 4095 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**SWS Item [ECUC\_EthIf\_00028] Parameter Name** EthIfEthTrcvRef **Parent Container** [EthIfController](#page-198-2)

**Type** Symbolic name reference to [EthIfTransceiver](#page-217-1)

**SWS Item [ECUC\_EthIf\_00029]**

**Type** EcucIntegerParamDef

**Value Configuration Class**

**SWS Item [ECUC\_EthIf\_00002] Parameter Name** EthIfMaxTxBufsTotal **Parent Container** [EthIfController](#page-198-2)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Description** Limits the total number of transmit buffers.

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-200-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Description** Reference to an Ethernet transceiver, which is handled by the Ethernet Interface.

5

201 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Link time** –

**Post-build time** –

**Description** A virtual-LAN is identified by this attribute according to IEEE 802.1Q.

4

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [EthIfController](#page-198-2)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_EthIf\_00048]**

**Parent Container** [EthIfController](#page-198-2)

**Parameter Name** EthIfSwitchRefOrPortGroupRef

**Value Configuration Class**

**SWS Item [ECUC\_EthIf\_00027] Parameter Name** EthIfPhysControllerRef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthIf\_00090] Parameter Name** EthIfPaeInstanceRef **Parent Container** [EthIfController](#page-198-2)

**Description** Reference to MkaPaeInstance

**Tags:** atp.Status=draft

**Type** Symbolic name reference to MkaPaeInstance

**Type** Symbolic name reference to [EthIfPhysController](#page-208-1)

**Value Configuration Class**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-201-0"></span>dependency: If EthIfEthTrcvRef is configured for an EthIfController then all EthIf Controller which refer to the same physical controller via EthIfPhysControllerRef (ECUC\_EthIf\_00027) shall reference the same EthIfTrcv via EthIfEthTrcvRef.

**Description** Reference to a physical Ethernet controller, which is handled by the Ethernet Interface.

5

202 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

4 **Description** The choice reference allows to configure that the EthIfController either references an EthIfSwitch or an EthIfSwitchPortGroup.

ETHIF\_SWITCH\_PORT\_GROUP\_CONTROL.

<span id="page-202-1"></span>e.g. EthSwt\_GetSwitchPortWakeupReason).

<span id="page-202-2"></span>5

203 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Type** Choice reference to [ [EthIfSwitch,](#page-215-2) [EthIfSwitchPortGroup](#page-215-3) ]

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-202-0"></span>**10.2.5 EthIfFrameOwnerConfig**

**SWS Item [ECUC\_EthIf\_00011] Container Name** EthIfFrameOwnerConfig

**SWS Item [ECUC\_EthIf\_00012] Parameter Name** EthIfFrameType

**Parent Container** [EthIfFrameOwnerConfig](#page-202-1)

**Type** EcucIntegerParamDef

**Description** Selects the Ethernet frame type.

**Description** Configuration of Ethernet frame owner

**Parent Container** [EthIfConfigSet](#page-198-3)

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Range** 0 .. 65535

In case EhIfSwitchPortGroups are controlled by the BswM (e,g, according particular PNC requests), then EthIfSwitchPortGroupRefSemantics shall have the value ETHIF\_ SWITCH\_PORT\_GROUP\_LINK\_INFO. In case EhIfSwitchPortGroups are controlled by the EhtIfController, then EthIfSwitchPortGroupRefSemantics shall have the value

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: \* The configuration of EthIfSwitchRefOrPortGroupRef shall only be valid, if this EthIfController has no EthIfEthTrcvRef configured. \* If EthIfSwitchPortGroups are configured, then all EthIfController which refer to the same EthIfPhysController shall reference an EthIfSwitchPortGroup. \* If EthIfSwitchPortGroups are configured, then also EthIfSwitches shall be configured according to the corresponding EthSwtConfig. Those EthIfSwitches shall not be referenced by any EthIfController. (Please note: the EthIfSwitches are used to provide the according EthIfSwitchIdx in the context of EthIf module, which abstracts the underlying switch hardware and is needed in several APIs,

4

**Description** Selects the owner of an Ethernet frame type. The owner is a zero based index into the

[EthIfFrameOwnerPdu](#page-205-0) 0..\* This container optionally defines the EcuC Pdu representing the

criteria:

204 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

IndicationConfig'.

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** EthIfOwner

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthIf\_00013]**

**Parent Container** [EthIfFrameOwnerConfig](#page-202-1)

**Type** EcucIntegerParamDef

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

• Tx and Rx PDU definition

Pdu based API (e.g. LSduR). **Tags:** atp.Status=draft

<span id="page-203-0"></span>callback function configuration 'EthIfRxIndicationConfig'. I.e. an Ethernet frame of type IPv4 (0x800) at index 0 will call the first callback function configured in 'EthIfRx

> specific EthIfFrameType Pdus for the upper layer module. Several container instances can be defined due to the following

> This definition is only required if the upper layer module uses a

• Optionally different EthIfPhysController relation

EthIfFrameType: EcucIntegerParamDef min = 0 max = 65535

EthIfOwner: EcucIntegerParamDef min = 0 max = 255

EthIfFrameOwnerControllerRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

EthIfFrameOwnerPduDirection: EcucEnumerationParamDef

> EthIfFrameOwnerTxPriority: EcucIntegerParamDef

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

EthIfFrameOwnerPduPoolEntry: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

+parameter

<span id="page-204-0"></span>**10.2.5.1 EthIfFrameOwnerPdu**

EthIfConfigSet: EcucParamConfContainerDef

EthIfFrameOwnerConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+parameter

+parameter

EthIfController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

**Figure 10.11: EthIfFrameOwnerPdu**

In order to configure the Pdu based APIs for specific EtherTypes the container [EthIfFrameOwnerPdu](#page-205-0) has been added to the [EthIfFrameOwnerConfig](#page-202-1). This is an optional extensions and allows to associate Frames of a specifc EtherType [\(](#page-202-2)

205 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

+reference

EthIfVlanId: EcucIntegerParamDef

min = 0 max = 4095 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

[EthIfFrameType](#page-202-2)) to a dedicated Pdu.

EthIfFrameOwnerPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

AUTOSAR CP R23-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthIfFrameOwnerPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

EthIfFrameOwnerPduId: EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+destination

TX: EcucEnumerationLiteralDef RX: EcucEnumerationLiteralDef

+literal

+literal

+reference

+parameter

The parameter [EthIfFrameOwnerPduDirection](#page-205-1) defines the direction of the respective Pdu assignment.[EthIfFrameOwnerPduDirection](#page-205-1) defines the direction of

The reference [EthIfFrameOwnerControllerRef](#page-206-2) optionally defines a dedicated

If no [EthIfFrameOwnerControllerRef](#page-206-2) is defined, then all messages matching the [EthIfFrameType](#page-202-2) will be forwarded via that one Pdu defined in EthIfFrameOwnerPduRef. With this approach all messages, regardless of their origin network or VLAN, are uniformly handled by one Pdu (pair if [EthIfFrameOwnerPduDirection](#page-205-1)

If a [EthIfFrameOwnerControllerRef](#page-206-2) is defined, then only messages which match that referenced [EthIfController](#page-198-2) are handled by that one Pdu (pair if [EthIfFrameOwnerPduDirection](#page-205-1) is considered). With this approach also VLAN

**Description** This container optionally defines the EcuC Pdu representing the specific EthIfFrame Type Pdus for the upper layer module.

• Optionally different EthIfPhysController relation

**Link time** –

**Post-build time** –

**Range** RX Frame is received with the defined EthIfFrame

5

206 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Pre-compile time** X All Variants

• Tx and Rx PDU definition

**Tags:** atp.Status=draft

<span id="page-205-0"></span>Several container instances can be defined due to the following criteria:

This definition is only required if the upper layer module uses a Pdu based API (e.g.

<span id="page-205-1"></span>Type and forwarded to the upper layer as Pdu.

**Tags:** atp.Status=draft

the respective Pdu assignment.

is considered).

[EthIfController](#page-198-2) to be considered in the evaluation.

specific handling of [EthIfFrameType](#page-202-2)s can be defined.

LSduR).

**Description** Defines whether the Pdu is received or transmitted.

<span id="page-205-2"></span>**Tags:** atp.Status=draft

**SWS Item [ECUC\_EthIf\_00095] Container Name** EthIfFrameOwnerPdu **Parent Container** [EthIfFrameOwnerConfig](#page-202-1)

**SWS Item [ECUC\_EthIf\_00099]**

**Parent Container** [EthIfFrameOwnerPdu](#page-205-0)

**Parameter Name** EthIfFrameOwnerPduDirection

**Type** EcucEnumerationParamDef

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Configuration Parameters**

transmitted as a frame with the defined EthIf

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-206-2"></span>**Post-build time** –

**Tags:** atp.Status=draft

**Description** Optional reference to an EthIfController. If this reference is defined then only messages to/from that EthIfController are assigned to the Pdu.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

207 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

With this setup it is possible to define VLAN specific PDUs for dedicated EtherTypes.

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-206-1"></span>**Post-build time** –

**Description** Definition of the VLAN Priority to be used for transmission. **Tags:** atp.Status=draft

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**SWS Item [ECUC\_EthIf\_00101]**

**Parent Container** [EthIfFrameOwnerPdu](#page-205-0)

**Parameter Name** EthIfFrameOwnerControllerRef

**Type** Reference to [EthIfController](#page-198-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthIf\_00100] Parameter Name** EthIfFrameOwnerTxPriority **Parent Container** [EthIfFrameOwnerPdu](#page-205-0)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-206-0"></span>TX Pdu is handed over from the upper layer and

FrameType.

**Tags:** atp.Status=draft

of Pdus to be used for the transport of a dedicated EthIfFrame

4

[EthIfFrameOwnerPduPoolEntry](#page-207-0) 0..\* The container defines one entry in the EthIfFrameOwnerPduPool

**Description** The container defines one entry in the EthIfFrameOwnerPduPool of Pdus to be used

Supported MetaData entry Rx: • TIMETUPLE\_TYPE\_PTR Supported MetaData entries Tx: • ETHERNET\_MAC\_64 • TIMETUPLE\_TYPE\_PTR

• LISTELEM\_PTR **Tags:** atp.Status=draft

<span id="page-207-1"></span>upper layer module. **Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

for the transport of a dedicated EthIfFrameOwnerPdu frame.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Definition of the Handle Pdu Id representing the specific EthIfFrameType Pdu for the

5

208 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

OwnerPdu frame.

<span id="page-207-0"></span>• LISTELEM\_PTR **Tags:** atp.Status=draft

Supported MetaData entry Rx: • TIMETUPLE\_TYPE\_PTR Supported MetaData entries Tx: • ETHERNET\_MAC\_64 • TIMETUPLE\_TYPE\_PTR

**Value Configuration Class**

**Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthIf\_00096]**

**Parent Container** [EthIfFrameOwnerPdu](#page-205-0)

**SWS Item [ECUC\_EthIf\_00098] Parameter Name** EthIfFrameOwnerPduId **Parent Container** [EthIfFrameOwnerPduPoolEntry](#page-207-0)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Default value** –

**Range** 0 .. 65535

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name** EthIfFrameOwnerPduPoolEntry

**Container Name Multiplicity Scope / Dependency**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

**Description** Reference to the EcuC Pdu representing the specific EthIfFrameType Pdu for the upper

**Link time** –

**Post-build time** –

withAuto = true

layer module.

**Tags:** atp.Status=draft

**Description** This container contains the configuration of EthIfPhysController.

CtrlRef is exclusive OR.

**Description** This parameter provides a zero-based consecutive index of the physical Ethernet

5

209 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

identify a physical Ethernet controller.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-208-1"></span>The usage of EthIfEthCtrlRef, EthIfCanXLCtrlRef, and EthIfWEthCtrlRef and EthIfCV2x

controllers. Upper layer BSW modules and the Ethernet Interface itself use this index to

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-208-0"></span>**10.2.6 EthIfPhysController**

**Post-Build Variant Multiplicity** false

**Multiplicity** 1

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_EthIf\_00097] Parameter Name** EthIfFrameOwnerPduRef **Parent Container** [EthIfFrameOwnerPduPoolEntry](#page-207-0)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_EthIf\_00045] Container Name** EthIfPhysController **Parent Container** [EthIfConfigSet](#page-198-3)

**SWS Item [ECUC\_EthIf\_00046] Parameter Name** EthIfPhysControllerIdx **Parent Container** [EthIfPhysController](#page-208-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: The referenced CanController has to contain a CanXLController.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

210 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Reference to a physical CAN XL controller which is handled by a specific CAN XL

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to physical Cellular V2X controller, which is handled by a specific Cellular

V2X controller driver **Tags:** atp.Status=draft

**Type** Symbolic name reference to CV2xCtrlConfig

withAuto = true

driver.

**Type** Symbolic name reference to CanController

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthIf\_00093] Parameter Name** EthIfCV2xCtrlRef **Parent Container** [EthIfPhysController](#page-208-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthIf\_00085] Parameter Name** EthIfCanXLCtrlRef **Parent Container** [EthIfPhysController](#page-208-1)

**Value Configuration Class**

**SWS Item [ECUC\_EthIf\_00047] Parameter Name** EthIfEthCtrlRef **Parent Container** [EthIfPhysController](#page-208-1)

**Multiplicity** 0..1

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Included Containers**

[EthIfPhysCtrlRxMainFunction](#page-211-1) [IngressQueueProcessing](#page-211-1)

EthIfCanXLTrcvRef.c*()*

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_EthIf\_00073] Parameter Name** EthIfWEthCtrlRef **Parent Container** [EthIfPhysController](#page-208-1)

**Value Configuration Class**

**Description** Reference to a physical Ethernet controller, which is handled by a specific Ethernet

**Description** Reference to a physical Wireless Ethernet controller, which is handled by a specific

[EthIfClkUnit](#page-213-2) 0..\* This container contains the configuration of a HW clock unit in an

Wireless Ethernet controller driver.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Ethernet Controller. **Tags:** atp.Status=draft

respective QueueIdx.

respective FifoIdx. **Tags:** atp.Status=draft

<span id="page-210-1"></span>**[SWS\_EthIf\_CONSTR\_00001]** dThe EthIfPhysController and EthIf-Transceiver shall always refer to the same bus type: If EthIfPhysController refers to an EthIfEthCtrlRef, EthIfTransceiver shall refer to a EthIfEthTrcvRef. If EthIfPhysController refers to an EthIfWEthCtrlRef, EthIfTransceiver shall refer to a EthIfWEthTrcvRef. If EthIfPhysController refers to an EthIfCanXLCtrlRef, EthIfTransceiver shall refer to a

211 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

0..\* The function checks for new received Ethernet frames at the

related Ethernet controller and the related ingress queue referenced via EthIfPhysCtrlRxIngressQueueRef, or at the related CanXL controller and the related ingress FIFO referenced via EthIfCanXLCtrlRxIngressFifoRef.

In case of Ethernet controller calling Eth\_Receive() with the

In case of CanXL controller calling CanXL\_Receive() with the

<span id="page-210-0"></span>controller driver.

**Type** Symbolic name reference to EthCtrlConfig

**Type** Symbolic name reference to WEthCtrlConfig

**Container Name Multiplicity Scope / Dependency**

<span id="page-211-0"></span>**10.2.7 EthIfPhysCtrlRxMainFunctionIngressQueueProcessing**

**Container Name** EthIfPhysCtrlRxMainFunctionIngressQueueProcessing

XLCtrlRxIngressFifoRef.

**Tags:** atp.Status=draft

**Parent Container** [EthIfPhysCtrlRxMainFunctionIngressQueueProcessing](#page-211-1)

**Description** Max number of Ethernet frames polled per main function invocation.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

212 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Description** The function checks for new received Ethernet frames at the related Ethernet controller

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-211-1"></span>and the related ingress queue referenced via EthIfPhysCtrlRxIngressQueueRef, or at the related CanXL controller and the related ingress FIFO referenced via EthIfCan

In case of Ethernet controller calling Eth\_Receive() with the respective QueueIdx. In case of CanXL controller calling CanXL\_Receive() with the respective FifoIdx.

**SWS Item [ECUC\_EthIf\_00106]**

**Parent Container** [EthIfPhysController](#page-208-1)

**SWS Item [ECUC\_EthIf\_00052]**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parameter Name** EthIfPhysCtrlRxIndicationIterations

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthIf\_00051]**

**Type** EcucFloatParamDef **Range** [-INF .. INF]

**Parameter Name** EthIfPhysCtrlRxMainFunctionPeriod

**Parent Container** [EthIfPhysCtrlRxMainFunctionIngressQueueProcessing](#page-211-1) **Description** Specifies the period of main function in seconds.

**Value Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_EthIf\_00087]**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_EthIf\_00107]**

**Parameter Name** EthIfPhysCtrlRxIngressQueueRef

**Description** Reference to the ingress Queue.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** EthIfCanXLCtrlRxIngressFifoRef

**Description** Reference to the reception FIFO.

**SWS Item [ECUC\_EthIf\_00053]** (Obsolete) **Parameter Name** EthIfPhysCtrlRxIngressFifoRef

**Description** Reference to the reception FIFO.

**Parent Container** [EthIfPhysCtrlRxMainFunctionIngressQueueProcessing](#page-211-1)

**Type** Symbolic name reference to CanXLEthIngressFifo

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

parameters is required.

**Parent Container** [EthIfPhysCtrlRxMainFunctionIngressQueueProcessing](#page-211-1)

**Tags:** atp.Status=draft

**Type** Symbolic name reference to EthCtrlConfigIngressQueue

**Multiplicity Configuration Class Pre-compile time** X All Variants

5

213 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

dependency: Mutually exclusive with EthIfPhysCtrlRxIngressQueueRef. One of the two

dependency: Mutually exclusive with EthIfCanXLCtrlRxIngressFifoRef. One of the two

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

parameters is required.

**Tags:** atp.Status=obsolete

**Parent Container** [EthIfPhysCtrlRxMainFunctionIngressQueueProcessing](#page-211-1)

**Type** Symbolic name reference to EthCtrlConfigIngressFifo

4

**Pre-compile time** X All Variants

dependency: Mutually exclusive with EthIfCanXLCtrlRxIngressFifoRef. One of the two

layer BSW modules and the Eth itself use this index to identify a clock in the Ethernet

**Link time** – **Post-build time** –

**Link time** –

**Post-build time** –

**Description** This container contains the configuration of a HW clock unit in an Ethernet Controller.

**Description** Zero-based consecutive index of the HW clock units in the Ethernet Controller. Upper

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

parameters is required.

<span id="page-213-2"></span>**Tags:** atp.Status=draft

Controller.

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-213-1"></span>5

214 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Value Configuration Class**

**No Included Containers**

<span id="page-213-0"></span>**10.2.8 EthIfClkUnit**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthIf\_00105]**

**SWS Item [ECUC\_EthIf\_00104] Parameter Name** EthIfClkUnitIdx **Parent Container** [EthIfClkUnit](#page-213-2)

**Container Name** EthIfClkUnit **Parent Container** [EthIfPhysController](#page-208-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_EthIf\_00103] Parameter Name** EthIfClkUnitRef **Parent Container** [EthIfClkUnit](#page-213-2)

**Configuration Parameters**

4 **Description** Reference to a HW clock unit which is provided by the Ethernet controller for ingress/

**Tags:** atp.Status=draft

**Type** Symbolic name reference to EthClkUnit

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-214-0"></span>**10.2.9 EthIfRxIndicationConfig**

**SWS Item [ECUC\_EthIf\_00014] Container Name** EthIfRxIndicationConfig

**SWS Item [ECUC\_EthIf\_00015] Parameter Name** EthIfRxIndicationFunction **Parent Container** [EthIfRxIndicationConfig](#page-214-2)

**Type** EcucFunctionNameDef

**Description** Configuration of receive callback functions.

**Description** Specifies receive indication callback function.

**Parent Container** [EthIfConfigSet](#page-198-3)

egrees timestamping of frames and optionally to follow PTP time.

**Pre-compile time** X All Variants

<span id="page-214-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

215 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Link time** –

<span id="page-214-2"></span>**Post-build time** –

<span id="page-215-0"></span>**10.2.10 EthIfSwitch**

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

<span id="page-215-1"></span>**10.2.11 EthIfSwitchPortGroup**

**SWS Item [ECUC\_EthIf\_00057] Container Name** EthIfSwitchPortGroup **Parent Container** [EthIfConfigSet](#page-198-3)

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_EthIf\_00038] Parameter Name** EthIfSwitchRef **Parent Container** [EthIfSwitch](#page-215-2)

**SWS Item [ECUC\_EthIf\_00036]**

**SWS Item [ECUC\_EthIf\_00037] Parameter Name** EthIfSwitchIdx **Parent Container** [EthIfSwitch](#page-215-2)

**Description** This container contains the configuration of EthIfSwitches.

Ethernet Switch.

withAuto = true

**Type** Symbolic name reference to EthSwtConfig

**Description** This parameter provides a zero-based consecutive index of the Ethernet Interface

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Reference to a Ethernet Switch, which is handled by a specific Ethernet Switch driver.

<span id="page-215-3"></span>5

216 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-215-2"></span>Switches. Upper layer BSW modules and the EthIf itself use this index to identify a

**Container Name** EthIfSwitch **Parent Container** [EthIfConfigSet](#page-198-3)

Used in case all ports in this group are controlled

Used in case all ports in this group are controlled by EthIf\_SwitchPortGroupRequestMode.

by the EthIf Controller.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: only valid if a EthIfSwitchRefOrPortGroupRef refers to the EthIfSwitch

4

**Description** This parameter provides a zero-based consecutive index of the Ethernet Switch Port

**Pre-compile time** X All Variants

The host port shall be part of all EthIfSwitchPortGroups.

If EthIfSwitchPortGroups are controlled by PNC one EthIfSwitchPortGroup per PNC

The up link port of a master switch and the up link port of the slave switch shall be part of all EthIfSwitchPortGroups that contain EthSwtPorts belonging to the slave switch.

Groups. Upper layer BSW modules and the EthIf itself use this index to identify an

**Description** This container contains the configuration of EthIfSwitchPortGroups.

Ethernet Switch Port Group.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Defines how the EthIfSwitchRefOrPortGroupRef refering to a EthIfSwitchPortGroup

5

217 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

withAuto = true

shall be interpreted.

ETHIF\_SWITCH\_PORT\_ GROUP\_CONTROL

ETHIF\_SWITCH\_PORT\_ GROUP\_LINK\_INFO

PortGroup.

shall exist.

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthIfPortRef

**SWS Item [ECUC\_EthIf\_00060]**

**Parent Container** [EthIfSwitchPortGroup](#page-215-3)

**Description** Reference to an Ethernet Switch Port.

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_EthIf\_00059]**

**Parent Container** [EthIfSwitchPortGroup](#page-215-3)

**Type** EcucEnumerationParamDef

**Parameter Name** EthIfSwitchPortGroupRefSemantics

**SWS Item [ECUC\_EthIf\_00058] Parameter Name** EthIfSwitchPortGroupIdx **Parent Container** [EthIfSwitchPortGroup](#page-215-3)

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-217-1"></span>The usage of EthIfEthTrcvRef, EthIfCanXLTrcvRef, and EthIfWEthTrcvRef is exclusive

only used for those Ethernet channels where the ECU act as a passive communication

slave (referenced EthTrcv set EthTrcvActAsSlavePassiveEnabled = TRUE).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: 1.) If this parameter is set, EthIf\_MainFunctionState has to be available 2.) Only applicable if the referenced EthTrcv has set EthTrcvActAsSlavePassive

The value shall be a multiple integral of EthIf\_MainFunctionState.

**Multiplicity** 1..\*

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthIf\_00042] Container Name** EthIfTransceiver **Parent Container** [EthIfConfigSet](#page-198-3)

**SWS Item [ECUC\_EthIf\_00078]**

**Parent Container** [EthIfTransceiver](#page-217-1)

**Type** EcucFloatParamDef

**Description** This container contains the configuration of EthIfTransceiver.

Enabled to TRUE.

**Description** Specifies the time in seconds an unexpected link down is qualified. This parameter is

5

218 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

OR.

**Parameter Name** EthIfQualifiedUnexpectedLinkDownTime

**Value Configuration Class**

**No Included Containers**

<span id="page-217-0"></span>**10.2.12 EthIfTransceiver**

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_EthIf\_00043] Parameter Name** EthIfTransceiverIdx **Parent Container** [EthIfTransceiver](#page-217-1)

**Configuration Parameters**

**Value Configuration Class**

**Type** Symbolic name reference to EthSwtPort

4 **Description** This parameter provides a zero-based consecutive index of the Ethernet transceivers.

**Pre-compile time** X All Variants

Ethernet tranceiver.

<span id="page-218-0"></span>withAuto = true

driver.

**Type** Symbolic name reference to CanTrcvChannel

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Reference to a CAN XL transceiver, which is handled by a specific CAN XL transceiver

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to an Ethernet transceiver, which is handled by a specific Ethernet

5

219 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

transceiver driver.

**Type** Symbolic name reference to EthTrcvConfig

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: The referenced CanTrcvChannel has to contain a CanTrcvXLChannel.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_EthIf\_00074] Parameter Name** EthIfWEthTrcvRef **Parent Container** [EthIfTransceiver](#page-217-1)

**Value Configuration Class**

**SWS Item [ECUC\_EthIf\_00044] Parameter Name** EthIfEthTrcvRef **Parent Container** [EthIfTransceiver](#page-217-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthIf\_00086] Parameter Name** EthIfCanXLTrcvRef **Parent Container** [EthIfTransceiver](#page-217-1)

Upper layer BSW modules and the Ethernet Interface itself use this index to identify an

4 **Description** Reference to an Wireless Ethernet transceiver, which is handled by a specific Wireless

> **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-219-3"></span>**Post-build time** X VARIANT-POST-BUILD

<span id="page-219-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-219-4"></span>5

220 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Ethernet transceiver driver.

**Type** Symbolic name reference to WEthTrcvConfig

**Description** Specifies link state change callback function

**Description** Specifies link state change callback function

**Multiplicity** 0..1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

<span id="page-219-0"></span>**10.2.13 EthIfTrcvLinkStateChgConfig**

**SWS Item [ECUC\_EthIf\_00018] Container Name** EthIfTrcvLinkStateChgConfig

**SWS Item [ECUC\_EthIf\_00019]**

**Type** EcucFunctionNameDef

**Parameter Name** EthIfTrcvLinkStateChgFunction **Parent Container** [EthIfTrcvLinkStateChgConfig](#page-219-3)

**Parent Container** [EthIfConfigSet](#page-198-3)

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-219-1"></span>**10.2.14 EthIfTxConfirmationConfig**

**Parent Container** [EthIfConfigSet](#page-198-3)

**SWS Item [ECUC\_EthIf\_00016] Container Name** EthIfTxConfirmationConfig

**Value Configuration Class**

**No Included Containers**

<span id="page-220-1"></span>4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-220-2"></span>that the EthIf module shall report to the IdsM in case the coresponding security related

event occurs (and if EthIfEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended by vendor-specific

**Description** Container for the references to IdsMEvent elements representing the security events

**Link time** –

**Post-build time** –

5

221 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Description** An Ethernet datagram was dropped due to an invalid CrtlIdx/VLAN. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

security events. **Tags:** atp.Status=draft

**Description** Configuration of transmit indication callback functions.

**Description** Specifies transmit indication callback function

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-220-0"></span>**10.2.15 EthIfSecurityEventRefs**

**Parent Container** [EthIfGeneral](#page-187-3)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_EthIf\_00080] Container Name** EthIfSecurityEventRefs

**SWS Item [ECUC\_EthIf\_00083]**

**Parameter Name** SEV\_ETH\_DROP\_INV\_VLAN **Parent Container** [EthIfSecurityEventRefs](#page-220-2)

**Type** Symbolic name reference to IdsMEvent

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_EthIf\_00017] Parameter Name** EthIfTxConfirmationFunction **Parent Container** [EthIfTxConfirmationConfig](#page-219-4)

**Type** EcucFunctionNameDef

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** An Ethernet datagram was dropped because local MAC was same as source MAC in

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

222 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Description** An Ethernet datagram was dropped due to an unknown Ethertype. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthIf\_00082]**

**Parent Container** [EthIfSecurityEventRefs](#page-220-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthIf\_00081]**

**Parent Container** [EthIfSecurityEventRefs](#page-220-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthIf\_00084]**

**Parent Container** [EthIfSecurityEventRefs](#page-220-2)

**Parameter Name** SEV\_ETH\_DROP\_MAC\_COLLISION

**Type** Symbolic name reference to IdsMEvent

**Parameter Name** SEV\_ETH\_DROP\_UNKNOWN\_ETHERTYPE

**Type** Symbolic name reference to IdsMEvent

**Parameter Name** SEV\_ETH\_DROP\_VLAN\_DOUBLE\_TAG

an incoming frame. **Tags:** atp.Status=draft

**Value Configuration Class**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral [\[6\]](#page-15-7).

223 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Description** An Ethernet datagram was dropped due to double VLAN tag. **Tags:** atp.Status=draft

**Type** Symbolic name reference to IdsMEvent

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-222-0"></span>**10.3 Published Information**

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

<span id="page-223-0"></span>**A Not applicable requirements**

*[\(SRS\\_BSW\\_00170\)](#page-20-12)*

<span id="page-223-1"></span>**[SWS\_EthIf\_00999]** dThese requirements are not applicable to this specification.c

224 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-224-1"></span>**B.1 Change History of this document according to AUTOSAR Re-**

5

225 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

specification items do not appear as hyperlinks in the document.

<span id="page-224-0"></span>**B Change History**

**lease R22-11**

**Number Heading**

[\[SWS\\_EthIf\\_00520\]](#page-43-1) [\[SWS\\_EthIf\\_00521\]](#page-124-4) [\[SWS\\_EthIf\\_00522\]](#page-124-5) [\[SWS\\_EthIf\\_00523\]](#page-124-6) [\[SWS\\_EthIf\\_00524\]](#page-124-7) [\[SWS\\_EthIf\\_00525\]](#page-124-8) [\[SWS\\_EthIf\\_00526\]](#page-124-9) [\[SWS\\_EthIf\\_00531\]](#page-125-4) [\[SWS\\_EthIf\\_00532\]](#page-125-5) [\[SWS\\_EthIf\\_00533\]](#page-125-6) [\[SWS\\_EthIf\\_00534\]](#page-125-7) [\[SWS\\_EthIf\\_00535\]](#page-125-8) [\[SWS\\_EthIf\\_00536\]](#page-125-9) [\[SWS\\_EthIf\\_00541\]](#page-126-5) [\[SWS\\_EthIf\\_00542\]](#page-126-6) [\[SWS\\_EthIf\\_00543\]](#page-126-7) [\[SWS\\_EthIf\\_00544\]](#page-126-8) [\[SWS\\_EthIf\\_00545\]](#page-126-9) [\[SWS\\_EthIf\\_00546\]](#page-126-10) [\[SWS\\_EthIf\\_00547\]](#page-127-5) [\[SWS\\_EthIf\\_00551\]](#page-127-6) [\[SWS\\_EthIf\\_00552\]](#page-127-7) [\[SWS\\_EthIf\\_00553\]](#page-127-8) [\[SWS\\_EthIf\\_00554\]](#page-127-9) [\[SWS\\_EthIf\\_00555\]](#page-128-1) [\[SWS\\_EthIf\\_00556\]](#page-128-2) [\[SWS\\_EthIf\\_00557\]](#page-128-3)

<span id="page-224-2"></span>**B.1.1 Added Specification Items in R22-11**

4

5

226 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Number Heading**

[\[SWS\\_EthIf\\_00560\]](#page-44-1) [\[SWS\\_EthIf\\_00561\]](#page-44-2) [\[SWS\\_EthIf\\_00562\]](#page-44-3) [\[SWS\\_EthIf\\_00563\]](#page-44-4) [\[SWS\\_EthIf\\_00564\]](#page-44-5) [\[SWS\\_EthIf\\_00565\]](#page-44-6) [\[SWS\\_EthIf\\_00566\]](#page-44-7) [\[SWS\\_EthIf\\_00567\]](#page-44-8) [\[SWS\\_EthIf\\_00568\]](#page-45-0) [\[SWS\\_EthIf\\_00569\]](#page-45-1) [\[SWS\\_EthIf\\_00570\]](#page-45-2) [\[SWS\\_EthIf\\_00571\]](#page-45-3) [\[SWS\\_EthIf\\_00572\]](#page-45-4) [\[SWS\\_EthIf\\_00573\]](#page-45-5) [\[SWS\\_EthIf\\_00574\]](#page-45-6) [\[SWS\\_EthIf\\_00575\]](#page-45-7) [\[SWS\\_EthIf\\_00576\]](#page-45-8) [\[SWS\\_EthIf\\_00577\]](#page-45-9) [\[SWS\\_EthIf\\_00578\]](#page-45-10) [\[SWS\\_EthIf\\_00579\]](#page-45-11) [\[SWS\\_EthIf\\_00580\]](#page-46-4) [\[SWS\\_EthIf\\_00581\]](#page-46-1) [\[SWS\\_EthIf\\_00582\]](#page-46-2) [\[SWS\\_EthIf\\_00583\]](#page-46-3) [\[SWS\\_EthIf\\_00584\]](#page-46-5) [\[SWS\\_EthIf\\_91201\]](#page-124-10) [\[SWS\\_EthIf\\_91202\]](#page-125-10) [\[SWS\\_EthIf\\_91203\]](#page-126-11) [\[SWS\\_EthIf\\_91204\]](#page-127-10) [\[SWS\\_EthIf\\_91205\]](#page-139-1) [\[SWS\\_EthIf\\_91206\]](#page-134-2) [\[SWS\\_EthIf\\_91207\]](#page-143-1) [\[SWS\\_EthIf\\_91208\]](#page-138-2) [\[SWS\\_EthIf\\_91209\]](#page-146-2) [\[SWS\\_EthIf\\_91210\]](#page-144-2) [\[SWS\\_EthIf\\_91211\]](#page-131-1) [\[SWS\\_EthIf\\_91212\]](#page-148-3) [\[SWS\\_EthIf\\_91213\]](#page-132-2) [\[SWS\\_EthIf\\_91214\]](#page-142-2)

4

**Table B.1: Added Specification Items in R22-11**

5

227 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Number Heading**

[\[SWS\\_EthIf\\_91215\]](#page-129-2) [\[SWS\\_EthIf\\_91216\]](#page-136-2) [\[SWS\\_EthIf\\_91217\]](#page-129-3) [\[SWS\\_EthIf\\_91218\]](#page-130-2) [\[SWS\\_EthIf\\_91219\]](#page-128-4) [\[SWS\\_EthIf\\_91220\]](#page-130-3) [\[SWS\\_EthIf\\_91221\]](#page-132-3) [\[SWS\\_EthIf\\_91222\]](#page-133-1) [\[SWS\\_EthIf\\_91223\]](#page-134-3) [\[SWS\\_EthIf\\_91224\]](#page-135-1) [\[SWS\\_EthIf\\_91225\]](#page-136-3) [\[SWS\\_EthIf\\_91226\]](#page-137-1) [\[SWS\\_EthIf\\_91227\]](#page-138-3) [\[SWS\\_EthIf\\_91228\]](#page-140-2) [\[SWS\\_EthIf\\_91229\]](#page-140-3) [\[SWS\\_EthIf\\_91230\]](#page-141-1) [\[SWS\\_EthIf\\_91231\]](#page-142-3) [\[SWS\\_EthIf\\_91232\]](#page-144-3) [\[SWS\\_EthIf\\_91233\]](#page-145-1) [\[SWS\\_EthIf\\_91234\]](#page-146-3) [\[SWS\\_EthIf\\_91235\]](#page-147-2) [\[SWS\\_EthIf\\_91236\]](#page-147-3) [\[SWS\\_EthIf\\_91237\]](#page-148-4) [\[SWS\\_EthIf\\_91238\]](#page-149-1)

[\[SWS\\_EthIf\\_-](#page-210-1) [CONSTR\\_00001\]](#page-210-1)

<span id="page-226-0"></span>**B.1.2 Changed Specification Items in R22-11**

**Number Heading**

[\[SWS\\_EthIf\\_00017\]](#page-48-15) [\[SWS\\_EthIf\\_00023\]](#page-50-2) [\[SWS\\_EthIf\\_00024\]](#page-53-6) [\[SWS\\_EthIf\\_00034\]](#page-54-5) [\[SWS\\_EthIf\\_00035\]](#page-29-3)

4

5

228 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Number Heading**

[\[SWS\\_EthIf\\_00039\]](#page-54-6) [\[SWS\\_EthIf\\_00040\]](#page-55-5) [\[SWS\\_EthIf\\_00061\]](#page-58-5) [\[SWS\\_EthIf\\_00067\]](#page-98-1) [\[SWS\\_EthIf\\_00068\]](#page-99-0) [\[SWS\\_EthIf\\_00075\]](#page-100-1) [\[SWS\\_EthIf\\_00082\]](#page-102-5) [\[SWS\\_EthIf\\_00085\]](#page-151-2) [\[SWS\\_EthIf\\_00091\]](#page-152-4) [\[SWS\\_EthIf\\_00097\]](#page-156-3) [\[SWS\\_EthIf\\_00103\]](#page-160-4) [\[SWS\\_EthIf\\_00104\]](#page-164-1) [\[SWS\\_EthIf\\_00106\]](#page-165-2) [\[SWS\\_EthIf\\_00108\]](#page-165-3) [\[SWS\\_EthIf\\_00113\]](#page-158-4) [\[SWS\\_EthIf\\_00115\]](#page-170-1) [\[SWS\\_EthIf\\_00130\]](#page-25-3) [\[SWS\\_EthIf\\_00132\]](#page-59-6) [\[SWS\\_EthIf\\_00139\]](#page-60-3) [\[SWS\\_EthIf\\_00147\]](#page-99-1) [\[SWS\\_EthIf\\_00149\]](#page-51-5) [\[SWS\\_EthIf\\_00154\]](#page-67-5) [\[SWS\\_EthIf\\_00160\]](#page-74-3) [\[SWS\\_EthIf\\_00166\]](#page-74-4) [\[SWS\\_EthIf\\_00172\]](#page-75-6) [\[SWS\\_EthIf\\_00190\]](#page-61-5) [\[SWS\\_EthIf\\_00196\]](#page-62-3) [\[SWS\\_EthIf\\_00214\]](#page-65-2) [\[SWS\\_EthIf\\_00219\]](#page-66-2) [\[SWS\\_EthIf\\_00229\]](#page-165-4) [\[SWS\\_EthIf\\_00231\]](#page-153-4) [\[SWS\\_EthIf\\_00232\]](#page-153-5) [\[SWS\\_EthIf\\_00244\]](#page-55-6) [\[SWS\\_EthIf\\_00245\]](#page-56-1) [\[SWS\\_EthIf\\_00250\]](#page-100-6) [\[SWS\\_EthIf\\_00263\]](#page-31-2) [\[SWS\\_EthIf\\_00266\]](#page-29-1) [\[SWS\\_EthIf\\_00275\]](#page-32-1) [\[SWS\\_EthIf\\_00417\]](#page-104-2)

4

5

229 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Number Heading**

[\[SWS\\_EthIf\\_00503\]](#page-47-3) Security events for EthIf

[\[SWS\\_EthIf\\_00421\]](#page-105-4) [\[SWS\\_EthIf\\_00479\]](#page-30-0) [\[SWS\\_EthIf\\_00484\]](#page-31-3) [\[SWS\\_EthIf\\_00497\]](#page-155-4) [\[SWS\\_EthIf\\_00498\]](#page-159-0)

[\[SWS\\_EthIf\\_00504\]](#page-33-0) [\[SWS\\_EthIf\\_91002\]](#page-91-5) [\[SWS\\_EthIf\\_91003\]](#page-78-2) [\[SWS\\_EthIf\\_91004\]](#page-56-3) [\[SWS\\_EthIf\\_91005\]](#page-57-6) [\[SWS\\_EthIf\\_91006\]](#page-154-2) [\[SWS\\_EthIf\\_91007\]](#page-80-2) [\[SWS\\_EthIf\\_91010\]](#page-52-7) [\[SWS\\_EthIf\\_91011\]](#page-64-5) [\[SWS\\_EthIf\\_91012\]](#page-81-1) [\[SWS\\_EthIf\\_91013\]](#page-82-3) [\[SWS\\_EthIf\\_91014\]](#page-89-1) [\[SWS\\_EthIf\\_91016\]](#page-86-1) [\[SWS\\_EthIf\\_91017\]](#page-93-6) [\[SWS\\_EthIf\\_91018\]](#page-87-1) [\[SWS\\_EthIf\\_91020\]](#page-90-1) [\[SWS\\_EthIf\\_91021\]](#page-122-2) [\[SWS\\_EthIf\\_91022\]](#page-123-4) [\[SWS\\_EthIf\\_91026\]](#page-94-5) [\[SWS\\_EthIf\\_91034\]](#page-95-6) [\[SWS\\_EthIf\\_91042\]](#page-96-6) [\[SWS\\_EthIf\\_91050\]](#page-97-6) [\[SWS\\_EthIf\\_91051\]](#page-157-3) [\[SWS\\_EthIf\\_91052\]](#page-63-6) [\[SWS\\_EthIf\\_91053\]](#page-63-7) [\[SWS\\_EthIf\\_91054\]](#page-92-5) [\[SWS\\_EthIf\\_91055\]](#page-154-4) [\[SWS\\_EthIf\\_91056\]](#page-83-4) [\[SWS\\_EthIf\\_91057\]](#page-52-8) [\[SWS\\_EthIf\\_91058\]](#page-84-5) [\[SWS\\_EthIf\\_91059\]](#page-85-5) [\[SWS\\_EthIf\\_91060\]](#page-85-6) [\[SWS\\_EthIf\\_91061\]](#page-88-1)

4

**Table B.2: Changed Specification Items in R22-11**

230 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Number Heading**

[\[SWS\\_EthIf\\_91101\]](#page-52-9) [\[SWS\\_EthIf\\_91102\]](#page-76-5) [\[SWS\\_EthIf\\_91103\]](#page-78-7) [\[SWS\\_EthIf\\_91104\]](#page-158-5) [\[SWS\\_EthIf\\_91105\]](#page-79-1) [\[SWS\\_EthIf\\_91106\]](#page-80-6) [\[SWS\\_EthIf\\_91107\]](#page-103-4) [\[SWS\\_EthIf\\_91108\]](#page-103-5) [\[SWS\\_EthIf\\_91109\]](#page-104-3) [\[SWS\\_EthIf\\_91110\]](#page-105-5) [\[SWS\\_EthIf\\_91111\]](#page-105-6) [\[SWS\\_EthIf\\_91112\]](#page-106-2) [\[SWS\\_EthIf\\_91113\]](#page-107-4) [\[SWS\\_EthIf\\_91114\]](#page-107-5) [\[SWS\\_EthIf\\_91115\]](#page-108-2) [\[SWS\\_EthIf\\_91116\]](#page-109-4) [\[SWS\\_EthIf\\_91117\]](#page-109-5) [\[SWS\\_EthIf\\_91118\]](#page-110-4) [\[SWS\\_EthIf\\_91119\]](#page-110-5) [\[SWS\\_EthIf\\_91120\]](#page-111-2) [\[SWS\\_EthIf\\_91121\]](#page-112-4) [\[SWS\\_EthIf\\_91122\]](#page-112-5) [\[SWS\\_EthIf\\_91123\]](#page-113-2) [\[SWS\\_EthIf\\_91124\]](#page-114-2) [\[SWS\\_EthIf\\_91125\]](#page-115-4) [\[SWS\\_EthIf\\_91126\]](#page-115-5) [\[SWS\\_EthIf\\_91127\]](#page-116-2) [\[SWS\\_EthIf\\_91128\]](#page-117-4) [\[SWS\\_EthIf\\_91129\]](#page-117-5) [\[SWS\\_EthIf\\_91130\]](#page-118-2) [\[SWS\\_EthIf\\_91131\]](#page-119-4) [\[SWS\\_EthIf\\_91132\]](#page-119-5) [\[SWS\\_EthIf\\_91133\]](#page-120-2) [\[SWS\\_EthIf\\_91134\]](#page-121-4) [\[SWS\\_EthIf\\_91135\]](#page-121-5)

<span id="page-230-0"></span>**B.1.3 Deleted Specification Items in R22-11**

<span id="page-230-1"></span>**B.1.4 Added Constraints in R22-11**

<span id="page-230-2"></span>**B.1.5 Changed Constraints in R22-11**

<span id="page-230-3"></span>**B.1.6 Deleted Constraints in R22-11**

<span id="page-230-5"></span>**B.2.1 Added Specification Items in R23-11**

[\[SWS\\_EthIf\\_00102\]](#page-160-5) Definition of mandatory interfaces in module EthIf

**lease R23-11**

**Number Heading**

[\[SWS\\_EthIf\\_00585\]](#page-68-5) [\[SWS\\_EthIf\\_00586\]](#page-70-4) [\[SWS\\_EthIf\\_00587\]](#page-46-6) [\[SWS\\_EthIf\\_00588\]](#page-46-7) [\[SWS\\_EthIf\\_00589\]](#page-46-8) [\[SWS\\_EthIf\\_00590\]](#page-46-9) [\[SWS\\_EthIf\\_00591\]](#page-46-10) [\[SWS\\_EthIf\\_00592\]](#page-47-4) [\[SWS\\_EthIf\\_00593\]](#page-47-5) [\[SWS\\_EthIf\\_00600\]](#page-39-1) [\[SWS\\_EthIf\\_00601\]](#page-68-1) [\[SWS\\_EthIf\\_00602\]](#page-68-2) [\[SWS\\_EthIf\\_00603\]](#page-68-3) [\[SWS\\_EthIf\\_00604\]](#page-68-4)

<span id="page-230-4"></span>**B.2 Change History of this document according to AUTOSAR Re-**

5

231 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

none

none

none

none

4

5

232 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

**Number Heading**

[\[SWS\\_EthIf\\_00605\]](#page-69-1) [\[SWS\\_EthIf\\_00606\]](#page-69-4) [\[SWS\\_EthIf\\_00607\]](#page-69-2) [\[SWS\\_EthIf\\_00608\]](#page-69-3) [\[SWS\\_EthIf\\_00609\]](#page-70-2) [\[SWS\\_EthIf\\_00610\]](#page-70-1) [\[SWS\\_EthIf\\_00611\]](#page-70-3) [\[SWS\\_EthIf\\_00612\]](#page-72-2) [\[SWS\\_EthIf\\_00614\]](#page-101-6) [\[SWS\\_EthIf\\_00615\]](#page-101-7) [\[SWS\\_EthIf\\_00616\]](#page-101-8) [\[SWS\\_EthIf\\_00617\]](#page-102-6) [\[SWS\\_EthIf\\_00618\]](#page-102-7) [\[SWS\\_EthIf\\_00619\]](#page-102-8) [\[SWS\\_EthIf\\_00620\]](#page-71-2) [\[SWS\\_EthIf\\_00621\]](#page-71-3) [\[SWS\\_EthIf\\_00622\]](#page-71-4) [\[SWS\\_EthIf\\_00623\]](#page-71-1) [\[SWS\\_EthIf\\_00624\]](#page-71-6) [\[SWS\\_EthIf\\_00625\]](#page-71-5) [\[SWS\\_EthIf\\_00626\]](#page-72-3) [\[SWS\\_EthIf\\_00627\]](#page-72-4) [\[SWS\\_EthIf\\_00628\]](#page-72-5) [\[SWS\\_EthIf\\_00629\]](#page-72-6) [\[SWS\\_EthIf\\_00630\]](#page-72-1) [\[SWS\\_EthIf\\_00631\]](#page-72-8) [\[SWS\\_EthIf\\_00632\]](#page-72-7) [\[SWS\\_EthIf\\_00633\]](#page-73-1) [\[SWS\\_EthIf\\_00634\]](#page-73-2) [\[SWS\\_EthIf\\_00635\]](#page-73-0) [\[SWS\\_EthIf\\_00636\]](#page-73-3) [\[SWS\\_EthIf\\_00637\]](#page-35-0) [\[SWS\\_EthIf\\_00638\]](#page-36-0) [\[SWS\\_EthIf\\_00639\]](#page-36-1) [\[SWS\\_EthIf\\_00640\]](#page-36-2) [\[SWS\\_EthIf\\_00641\]](#page-37-0) [\[SWS\\_EthIf\\_00642\]](#page-37-1) [\[SWS\\_EthIf\\_00643\]](#page-38-0) [\[SWS\\_EthIf\\_00644\]](#page-39-2)

4

Definition of scheduled function EthIf\_MainFunctionRx\_<IngressQueue

**Table B.3: Added Specification Items in R23-11**

5

233 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

[\[SWS\\_EthIf\\_91023\]](#page-155-2) Definition of callback function EthIf\_StreamHandleIdxStatistics [\[SWS\\_EthIf\\_91024\]](#page-155-3) Definition of callback function EthIf\_StreamHandleIdxConfiguration [\[SWS\\_EthIf\\_91025\]](#page-150-2) Definition of API function EthIf\_SetStreamHandleIdxConfiguration [\[SWS\\_EthIf\\_91027\]](#page-150-3) Definition of API function EthIf\_GetStreamHandleIdxStatistics

[\[SWS\\_EthIf\\_91062\]](#page-69-5) Definition of API function EthIf\_SetPhcTime [\[SWS\\_EthIf\\_91063\]](#page-70-5) Definition of API function EthIf\_SetPhcCorrection [\[SWS\\_EthIf\\_91064\]](#page-71-7) Definition of API function EthIf\_GetPhcTime

[\[SWS\\_EthIf\\_91136\]](#page-48-4) Definiton of runtime errors in module EthIf

<span id="page-232-0"></span>**B.2.2 Changed Specification Items in R23-11**

[\[SWS\\_EthIf\\_00503\]](#page-47-3) Security events for EthIf

**Number Heading**

[\[SWS\\_EthIf\\_91065\]](#page-73-4) Definition of API function EthIf\_SetPpsSignalMode [\[SWS\\_EthIf\\_91066\]](#page-68-6) Definition of API function EthIf\_GetCurrentTimeTuple

[\[SWS\\_EthIf\\_91137\]](#page-101-2) Definition of API function EthIf\_ImmediateTransmit [\[SWS\\_EthIf\\_91138\]](#page-102-1) Definition of API function EthIf\_ReleaseRxBuffer

Processing ShortName>

[\[SWS\\_EthIf\\_00023\]](#page-50-2) Definition of imported datatypes of module EthIf [\[SWS\\_EthIf\\_00085\]](#page-151-2) Definition of API function EthIf\_RxIndication [\[SWS\\_EthIf\\_00103\]](#page-160-4) Definition of optional interfaces in module EthIf [\[SWS\\_EthIf\\_00154\]](#page-67-5) Definition of API function EthIf\_GetCurrentTime

[\[SWS\\_EthIf\\_91026\]](#page-94-5) Definition of API function EthIf\_SetRadioParams

**Number Heading**

[\[SWS\\_EthIf\\_00645\]](#page-39-3) [\[SWS\\_EthIf\\_00646\]](#page-39-4) [\[SWS\\_EthIf\\_00647\]](#page-40-2) [\[SWS\\_EthIf\\_00648\]](#page-42-2)

[\[SWS\\_EthIf\\_91139\]](#page-157-2)

[\[SWS\\_EthIf\\_00155\]](#page-67-6) [\[SWS\\_EthIf\\_00156\]](#page-67-7) [\[SWS\\_EthIf\\_00157\]](#page-67-8) [\[SWS\\_EthIf\\_00158\]](#page-67-9) [\[SWS\\_EthIf\\_00245\]](#page-56-1) [\[SWS\\_EthIf\\_00473\]](#page-67-10) [\[SWS\\_EthIf\\_00500\]](#page-56-2)

4

Definition of scheduled function EthIf\_MainFunctionRx\_<PriorityProcessing

[\[SWS\\_EthIf\\_91034\]](#page-95-6) Definition of API function EthIf\_SetChanRxParams

[\[SWS\\_EthIf\\_91054\]](#page-92-5) Definition of API function EthIf\_GetBufWTxParams [\[SWS\\_EthIf\\_91107\]](#page-103-4) Definition of API function EthIf\_GetSwitchPortMode [\[SWS\\_EthIf\\_91109\]](#page-104-3) Definition of API function EthIf\_SwitchPortGetLinkState [\[SWS\\_EthIf\\_91111\]](#page-105-6) Definition of API function EthIf\_SwitchPortGetBaudRate [\[SWS\\_EthIf\\_91113\]](#page-107-4) Definition of API function EthIf\_SwitchPortGetDuplexMode [\[SWS\\_EthIf\\_91116\]](#page-109-4) Definition of API function EthIf\_SwitchPortGetRxStats

[\[SWS\\_EthIf\\_91119\]](#page-110-5) Definition of API function EthIf\_SwitchPortGetMacLearningMode [\[SWS\\_EthIf\\_91123\]](#page-113-2) Definition of API function EthIf\_ReadPortMirrorConfiguration [\[SWS\\_EthIf\\_91131\]](#page-119-4) Definition of API function EthIf\_RunPortCableDiagnostic [\[SWS\\_EthIf\\_91132\]](#page-119-5) Definition of API function EthIf\_RunCableDiagnostic

**Table B.4: Changed Specification Items in R23-11**

**Table B.5: Added Constraints in R23-11**

234 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

ShortName>

<span id="page-233-0"></span>**B.2.3 Deleted Specification Items in R23-11**

<span id="page-233-1"></span>**B.2.4 Added Constraints in R23-11**

**Number Heading**

[\[SWS\\_EthIf\\_-](#page-40-1) [CONSTR\\_-](#page-40-1) [00002\]](#page-40-1)

[\[SWS\\_EthIf\\_-](#page-41-1) [CONSTR\\_-](#page-41-1) [00003\]](#page-41-1)

[\[SWS\\_EthIf\\_-](#page-42-3) [CONSTR\\_-](#page-42-3) [00004\]](#page-42-3)

[\[SWS\\_EthIf\\_-](#page-42-4) [CONSTR\\_-](#page-42-4) [00005\]](#page-42-4)

**Number Heading**

[\[SWS\\_EthIf\\_91051\]](#page-157-3)

none

<span id="page-234-0"></span>**B.2.5 Changed Constraints in R23-11**

<span id="page-234-1"></span>**B.2.6 Deleted Constraints in R23-11**

235 of 235 Document ID 417: AUTOSAR\_CP\_SWS\_EthernetInterface

none

none