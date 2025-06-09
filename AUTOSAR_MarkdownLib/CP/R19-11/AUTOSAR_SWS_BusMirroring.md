**Document Title** Specification of Bus Mirroring

**Document Change History**

— AUTOSAR CONFIDENTIAL —

• Added multi-partition support

references to sections

Final to published

• Initial release

• Fixed configurable number of PDUs • Reworked requirements to avoid

Document ID 873: AUTOSAR\_SWS\_BusMirroring

• Changed Document Status from

{DRAFT}

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2018-10-31 4.4.0

1 of 117

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 873

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 117

writing from the publisher.

**Table of Contents**

3 of 117

[1 Introduction and Functional Overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related Documentation](#page-9-0) 10

[4 Constraints and Assumptions](#page-10-0) 11

[5 Dependencies to Other Modules](#page-12-0) 13

[6 Requirements Tracing](#page-13-0) 14

[7 Functional Specification](#page-18-0) 19

[7.1 Overview](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2 Module Handling](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.1 Initialization](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.2 Timing Related Functionality](#page-20-0) . . . . . . . . . . . . . . . . . . 21 [7.2.3 Selection of Active Source Buses](#page-20-1) . . . . . . . . . . . . . . . 21 [7.2.4 Switching the Destination Bus](#page-20-2) . . . . . . . . . . . . . . . . . 21 [7.2.5 Controlling Frame Filters](#page-21-0) . . . . . . . . . . . . . . . . . . . . 22 [7.3 Access to Source Buses](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.1 Access to CAN](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.3.1.1 CAN Source Bus Activation](#page-22-1) . . . . . . . . . . . . . . 23 [7.3.1.2 CAN Frame Acquisition](#page-22-2) . . . . . . . . . . . . . . . . 23 [7.3.1.3 CAN Frame Filters](#page-23-0) . . . . . . . . . . . . . . . . . . . 24 [7.3.1.4 CAN Status Acquisition](#page-23-1) . . . . . . . . . . . . . . . . 24 [7.3.2 Access to LIN](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.3.2.1 LIN Source Bus Activation](#page-24-1) . . . . . . . . . . . . . . . 25 [7.3.2.2 LIN Frame Acquisition](#page-24-2) . . . . . . . . . . . . . . . . . 25 [7.3.2.3 LIN Frame Filters](#page-25-0) . . . . . . . . . . . . . . . . . . . . 26 [7.3.2.4 LIN Status Acquisition](#page-25-1) . . . . . . . . . . . . . . . . . 26 [7.3.3 Access to FlexRay](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.3.3.1 FlexRay Source Bus Activation](#page-26-1) . . . . . . . . . . . . 27 [7.3.3.2 FlexRay Frame Acquisition](#page-26-2) . . . . . . . . . . . . . . 27 [7.3.3.3 FlexRay Frame Filters](#page-27-0) . . . . . . . . . . . . . . . . . 28 [7.3.3.4 FlexRay Status Acquisition](#page-27-1) . . . . . . . . . . . . . . 28

[7.4 Mirroring to FlexRay, IP, and CDD](#page-28-0) . . . . . . . . . . . . . . . . . . . . . 29 [7.4.1 Handling of Destination Frames](#page-29-0) . . . . . . . . . . . . . . . . 30

Document ID 873: AUTOSAR\_SWS\_BusMirroring

— AUTOSAR CONFIDENTIAL —

[3.1 Input Documents & Related Standards and Norms](#page-9-1) . . . . . . . . . . . 10 [3.2 Related Specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to Car Domains](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 File Structure](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.1 Code File Structure](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.2 Header File Structure](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . 13

[7.4.1.1 Creation](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.4.1.2 Queueing](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.4.1.3 Transmission](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . 32 [7.4.2 Mirroring Protocol](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.4.2.1 Header Layout](#page-33-0) . . . . . . . . . . . . . . . . . . . . . 34

[7.4.2.2 Data Item Layout](#page-35-0) . . . . . . . . . . . . . . . . . . . . 36

[7.5 Mirroring to CAN](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.5.1 Handling of Source Frames](#page-44-0) . . . . . . . . . . . . . . . . . . . 45 [7.5.1.1 ID Mapping](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . 45

[7.4.2.1.1 ProtocolVersion](#page-33-1) . . . . . . . . . . . . . . . . . 34 [7.4.2.1.2 SequenceNumber](#page-34-0) . . . . . . . . . . . . . . . . 35 [7.4.2.1.3 HeaderTimestamp](#page-34-1) . . . . . . . . . . . . . . . . 35 [7.4.2.1.4 DataLength](#page-34-2) . . . . . . . . . . . . . . . . . . . . 35

[7.4.2.2.1 Timestamp](#page-35-1) . . . . . . . . . . . . . . . . . . . . 36 [7.4.2.2.2 NetworkStateAvailable](#page-36-0) . . . . . . . . . . . . . 37 [7.4.2.2.3 FrameIDAvailable](#page-36-1) . . . . . . . . . . . . . . . . 37 [7.4.2.2.4 PayloadAvailable](#page-36-2) . . . . . . . . . . . . . . . . . 37 [7.4.2.2.5 NetworkType](#page-36-3) . . . . . . . . . . . . . . . . . . . 37 [7.4.2.2.6 NetworkID](#page-37-0) . . . . . . . . . . . . . . . . . . . . 38 [7.4.2.2.7 NetworkState](#page-37-1) . . . . . . . . . . . . . . . . . . 38 [7.4.2.2.7.1 NetworkStateCAN](#page-38-0) . . . . . . . . . . . . 39 [7.4.2.2.7.2 NetworkStateLIN](#page-38-1) . . . . . . . . . . . . . 39 [7.4.2.2.7.3 NetworkStateFlexRay](#page-39-0) . . . . . . . . . . 40 [7.4.2.2.8 FrameID](#page-41-0) . . . . . . . . . . . . . . . . . . . . . 42 [7.4.2.2.8.1 FrameIDCAN](#page-41-1) . . . . . . . . . . . . . . . 42 [7.4.2.2.8.2 FrameIDLIN](#page-41-2) . . . . . . . . . . . . . . . 42 [7.4.2.2.8.3 FrameIDFlexRay](#page-42-0) . . . . . . . . . . . . . 43 [7.4.2.2.9 PayloadLength](#page-43-0) . . . . . . . . . . . . . . . . . . 44 [7.4.2.2.10 Payload](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . 44

[7.5.1.1.1 ID Mapping on CAN](#page-44-2) . . . . . . . . . . . . . . . 45 [7.5.1.1.2 ID Mapping on LIN](#page-44-3) . . . . . . . . . . . . . . . . 45

[7.5.3.1.1 SHProtocolVersion](#page-48-0) . . . . . . . . . . . . . . . 49

[7.5.3.2.1 SINetworkStateAvailable](#page-49-0) . . . . . . . . . . . . 50 [7.5.3.2.2 SIFrameIDAvailable](#page-49-1) . . . . . . . . . . . . . . . 50 [7.5.3.2.3 SINetworkType](#page-49-2) . . . . . . . . . . . . . . . . . . 50 [7.5.3.2.4 SINetworkID](#page-49-3) . . . . . . . . . . . . . . . . . . . 50 [7.5.3.2.5 SINetworkState](#page-49-4) . . . . . . . . . . . . . . . . . 50 [7.5.3.2.6 SIFrameID](#page-50-0) . . . . . . . . . . . . . . . . . . . . 51

Document ID 873: AUTOSAR\_SWS\_BusMirroring

[7.5.1.2 Queuing](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.5.1.3 Transmission](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . 46 [7.5.2 Creation of Status Frames](#page-46-0) . . . . . . . . . . . . . . . . . . . 47 [7.5.3 Status Protocol](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.5.3.1 Status Header Layout](#page-47-1) . . . . . . . . . . . . . . . . . 48

[7.5.3.2 Status Item Layout](#page-48-1) . . . . . . . . . . . . . . . . . . . 49

[7.6 Error Classification](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.6.1 Development Errors](#page-50-2) . . . . . . . . . . . . . . . . . . . . . . . 51

— AUTOSAR CONFIDENTIAL —

4 of 117

[7.6.2 Runtime Errors](#page-50-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.6.3 Transient Faults](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.6.4 Production Errors](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.6.5 Extended Production Errors](#page-51-2) . . . . . . . . . . . . . . . . . . . 52 [7.7 Api Parameter Checking](#page-51-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 52

[8 API Specification](#page-52-0) 53

[8.1 Imported Types](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.2 Type Definitions](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.2.1 Mirror\\_ConfigType](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.2.2 MIRROR\\_INVALID\\_NETWORK](#page-53-2) . . . . . . . . . . . . . . . . 54 [8.3 Function Definitions](#page-53-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.3.1 Generic Functions](#page-53-4) . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.3.1.1 Mirror\\_Init](#page-53-5) . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.3.1.2 Mirror\\_DeInit](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . 55 [8.3.1.3 Mirror\\_GetVersionInfo](#page-54-1) . . . . . . . . . . . . . . . . . 55 [8.3.2 Filter Handling](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.3.2.1 Mirror\\_GetStaticFilterState](#page-55-1) . . . . . . . . . . . . . . 56 [8.3.2.2 Mirror\\_SetStaticFilterState](#page-55-2) . . . . . . . . . . . . . . . 56 [8.3.2.3 Mirror\\_AddCanRangeFilter](#page-56-0) . . . . . . . . . . . . . . 57 [8.3.2.4 Mirror\\_AddCanMaskFilter](#page-57-0) . . . . . . . . . . . . . . . 58 [8.3.2.5 Mirror\\_AddLinRangeFilter](#page-57-1) . . . . . . . . . . . . . . . 58 [8.3.2.6 Mirror\\_AddLinMaskFilter](#page-58-0) . . . . . . . . . . . . . . . . 59 [8.3.2.7 Mirror\\_AddFlexRayFilter](#page-59-0) . . . . . . . . . . . . . . . . 60 [8.3.2.8 Mirror\\_RemoveFilter](#page-59-1) . . . . . . . . . . . . . . . . . . 60 [8.3.3 State Handling](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [8.3.3.1 Mirror\\_IsMirrorActive](#page-60-1) . . . . . . . . . . . . . . . . . . 61 [8.3.3.2 Mirror\\_Offline](#page-60-2) . . . . . . . . . . . . . . . . . . . . . . 61 [8.3.3.3 Mirror\\_GetDestNetwork](#page-61-0) . . . . . . . . . . . . . . . . 62 [8.3.3.4 Mirror\\_SwitchDestNetwork](#page-61-1) . . . . . . . . . . . . . . 62 [8.3.3.5 Mirror\\_IsSourceNetworkStarted](#page-62-0) . . . . . . . . . . . . 63 [8.3.3.6 Mirror\\_StartSourceNetwork](#page-62-1) . . . . . . . . . . . . . . 63 [8.3.3.7 Mirror\\_StopSourceNetwork](#page-63-0) . . . . . . . . . . . . . . 64 [8.3.4 Support Functions](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . 64 [8.3.4.1 Mirror\\_GetNetworkType](#page-63-2) . . . . . . . . . . . . . . . . 64 [8.3.4.2 Mirror\\_GetNetworkId](#page-64-0) . . . . . . . . . . . . . . . . . . 65 [8.3.4.3 Mirror\\_GetNetworkHandle](#page-64-1) . . . . . . . . . . . . . . . 65

[8.4 Callback Notifications](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [8.4.1 Mirror\\_ReportCanFrame](#page-65-1) . . . . . . . . . . . . . . . . . . . . 66 [8.4.2 Mirror\\_ReportLinFrame](#page-66-0) . . . . . . . . . . . . . . . . . . . . . 67 [8.4.3 Mirror\\_ReportFlexRayFrame](#page-66-1) . . . . . . . . . . . . . . . . . . 67 [8.4.4 Mirror\\_ReportFlexRayChannelStatus](#page-67-0) . . . . . . . . . . . . . 68 [8.4.5 Mirror\\_TxConfirmation](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . 69 [8.4.6 Mirror\\_TriggerTransmit](#page-68-1) . . . . . . . . . . . . . . . . . . . . . 69 [8.5 Scheduled Functions](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [8.5.1 Mirror\\_MainFunction](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . 70

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

5 of 117

[8.6 Expected Interfaces](#page-69-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [8.6.1 Mandatory Interfaces](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . 71 [8.6.2 Optional Interfaces](#page-70-1) . . . . . . . . . . . . . . . . . . . . . . . . 71 [8.7 Service Interfaces](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.7.1 Implementation Data Types](#page-71-1) . . . . . . . . . . . . . . . . . . . 72 [8.7.1.1 Mirror\\_NetworkType](#page-71-2) . . . . . . . . . . . . . . . . . . 72 [8.7.1.2 Mirror\\_FlexRayChannelType](#page-71-3) . . . . . . . . . . . . . 72 [8.7.1.3 Mirror\\_CanIdType](#page-72-0) . . . . . . . . . . . . . . . . . . . 73 [8.7.2 Client-Server Interfaces](#page-72-1) . . . . . . . . . . . . . . . . . . . . . 73 [8.7.2.1 MirrorControl](#page-72-2) . . . . . . . . . . . . . . . . . . . . . . 73 [8.7.3 Provided Ports](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [8.7.3.1 MirrorControl](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . 82

[9 Sequence Diagrams](#page-82-0) 83

[10 Configuration Specification](#page-83-0) 84

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

6 of 117

[10.1 Containers and Configuration Parameters](#page-83-1) . . . . . . . . . . . . . . . . 84 [10.1.1 Mirror](#page-83-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [10.1.2 MirrorGeneral](#page-83-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [10.1.3 MirrorMainFunction](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . 86 [10.1.4 MirrorConfigSet](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . . . 87 [10.1.5 MirrorSourceNetwork](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . 88 [10.1.6 MirrorSourceNetworkCan](#page-87-1) . . . . . . . . . . . . . . . . . . . . 88 [10.1.7 MirrorSourceCanFilter](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . 90 [10.1.8 MirrorSourceCanFilterRange](#page-89-1) . . . . . . . . . . . . . . . . . . 90 [10.1.9 MirrorSourceCanFilterMask](#page-91-0) . . . . . . . . . . . . . . . . . . . 92 [10.1.10 MirrorSourceCanSingleIdMapping](#page-92-0) . . . . . . . . . . . . . . . 93 [10.1.11 MirrorSourceCanMaskBasedIdMapping](#page-93-0) . . . . . . . . . . . . 94 [10.1.12 MirrorSourceNetworkLin](#page-95-0) . . . . . . . . . . . . . . . . . . . . 96 [10.1.13 MirrorSourceLinFilter](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . 97 [10.1.14 MirrorSourceLinFilterRange](#page-97-0) . . . . . . . . . . . . . . . . . . . 98 [10.1.15 MirrorSourceLinFilterMask](#page-98-0) . . . . . . . . . . . . . . . . . . . 99 [10.1.16 MirrorSourceLinToCanIdMapping](#page-99-0) . . . . . . . . . . . . . . . 100 [10.1.17 MirrorSourceNetworkFlexRay](#page-100-0) . . . . . . . . . . . . . . . . . . 101 [10.1.18 MirrorSourceFlexRayFilter](#page-102-0) . . . . . . . . . . . . . . . . . . . 103 [10.1.19 MirrorDestNetwork](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . 106 [10.1.20 MirrorDestNetworkCan](#page-105-1) . . . . . . . . . . . . . . . . . . . . . 106 [10.1.21 MirrorDestNetworkFlexRay](#page-107-0) . . . . . . . . . . . . . . . . . . . 108 [10.1.22 MirrorDestNetworkIp](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . 110 [10.1.23 MirrorDestNetworkCdd](#page-110-0) . . . . . . . . . . . . . . . . . . . . . 111 [10.1.24 MirrorDestPdu](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 113 [10.1.25 MirrorDestPduFlexRay](#page-114-0) . . . . . . . . . . . . . . . . . . . . . 115 [10.2 Configuration Constraints](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . . 116 [10.2.1 CAN Destination Bus](#page-115-1) . . . . . . . . . . . . . . . . . . . . . . 116 [10.2.2 FlexRay Destination Bus](#page-115-2) . . . . . . . . . . . . . . . . . . . . 116 [10.2.3 Mirroring of Serialized Frames](#page-116-0) . . . . . . . . . . . . . . . . . 117 [10.3 Published Information](#page-116-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 117

**Known Limitations of the Current Document**

*model, wherefore* [chapter](#page-82-0) [9](#page-82-0) *is still empty.*

7 of 117

*Sequence diagrams and other diagrams have not yet been modeled in the BSW UML*

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-7-0"></span>**1 Introduction and Functional Overview**

AUTOSAR Basic Software module Bus Mirroring.

can monitor internal buses for debugging purposes.

8 of 117

This specification describes the functionality, the API, and the configuration for the

The purpose of the Bus Mirroring module is the replication of the traffic and the state of internal buses to an external bus, such that a tester connected to that external bus

The monitored traffic can be configured by the tester using diagnostic commands to the intermediate ECUs (gateways, controllers of sub-buses). Using the diagnostics protocol ensures that mirroring cannot be enabled without passing security checks.

The terms Bus and Network are used as synonyms within this specification. In most AUTOSAR specifications, the term Network is preferred, and therefore it is used when referring to API parameters, to the configuration, or to the protocol layout. On the other hand, the module is called Bus Mirroring, and because of this the term Bus is used when the mirroring direction is considered, like in "source bus" or "destination bus".

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

9 of 117

terms that are not defined in the [\[1,](#page-9-3) AUTOSAR glossary].

Currently, the Bus Mirroring module does not define any acronyms, abbreviations, or

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-9-0"></span>**3 Related Documentation**

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SRS\_BSWGeneral

<span id="page-9-2"></span>**3.2 Related Specification**

<span id="page-9-5"></span>[3] Requirements on Bus Mirroring AUTOSAR\_SRS\_BusMirroring

<span id="page-9-3"></span>[1] Glossary

10 of 117

<span id="page-9-1"></span>**3.1 Input Documents & Related Standards and Norms**

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-9-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-9-4"></span>[2] General Specification of Basic Software Modules

<span id="page-9-6"></span>[4] General Requirements on Basic Software Modules

General], which is also valid for the Bus Mirroring module.

quired specification for the Bus Mirroring module.

<span id="page-10-0"></span>**4 Constraints and Assumptions**

control messages on the destination bus.

shall be routed directly to the destination bus.

The Bus Mirroring module does not fragment mirrored frames.

The Bus Mirroring module cannot be used to influence the traffic on one of the buses configured as a source bus. To ensure this and to avoid loop-back of messages leading to bus overload, the generation tool shall ensure that no bus is connected to the Bus Mirroring module both as source and destination bus (see [\[SWS\\_Mirror\\_00001\]](#page-18-2)).

The Bus Mirroring module is controlled by a diagnostic control application through the dedicated (service) API listed in chapter [8.](#page-52-0) The control functionality is made accessible to a diagnostic tester by special diagnostic services, which are handled by the DCM and implemented by the diagnostic control application. The DCM provides the necessary security to exclude inadvertent activation of the Bus Mirroring. The Bus Mirroring module does not provide another control interface, and it does not receive

In general, the Bus Mirroring module does not support source buses that have a larger frame size or more additional information than the destination bus can carry, e.g. CAN-FD to CAN, CAN to LIN, FlexRay to CAN, Ethernet to CAN, or Ethernet to FlexRay.

The Bus Mirroring module will only mirror traffic that is actually received or transmitted by the bus interface modules. For CAN this means that besides the transmitted frames only those data frames that pass the hardware filter will be mirrored, and that remote frames and error frames will not be mirrored. For LIN, slave-to-slave communication will not be mirrored by a LIN master. And for FlexRay, only transmitted frames and those received frames for which reception buffers are assigned (possibly as a FIFO)

Another limitation of the mirroring from a FlexRay source bus concerns the reported time stamps and cycles. The [Timestamp](#page-35-2) reported for a FlexRay frame contains the time when the corresponding job list entry was executed. The actual transmission time has to be calculated from the slot ID contained in the reported [FrameID](#page-41-3). The cycle contained in the reported [FrameID](#page-41-3) is accurate only for received frames and frames transmitted in the static segment. For frames transmitted in the dynamic segment, the reported cycle can be inaccurate because it can happen that a frame cannot be

A re-serialization of received serialized frames shall not be done by the Bus Mirroring module, because that would require too much resources. Instead, the serialized PDUs

The Bus Mirroring module will also not support the forwarding from Ethernet to Ethernet. This use case is already covered by the Port Mirroring feature of the AUTOSAR

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

transmitted in the expected cycle, it is then deferred to the next suitable cycle.

<span id="page-10-1"></span>**4.1 Limitations**

will be mirrored.

Ethernet Switch Driver.

11 of 117

<span id="page-11-0"></span>**4.2 Applicability to Car Domains**

12 of 117

CAN and/or Ethernet connectors, e.g. a Diagnostic connector.

The Bus Mirroring module can be used in all kinds of vehicles that feature external

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-12-0"></span>**5 Dependencies to Other Modules**

of the Bus Mirroring module.

<span id="page-12-1"></span>**5.1 File Structure**

<span id="page-12-2"></span>**5.1.1 Code File Structure**

<span id="page-12-3"></span>**5.1.2 Header File Structure**

and the RTE.

13 of 117

The Bus Mirroring module has interfaces towards the CAN Interface (CanIf), the LIN Interface (LinIf), the FlexRay Interface (FrIf), the PDU Router (PduR), the Default Error Tracer (DET), and the diagnostic application, which accesses either the service port API via the AUTOSAR Runtime Environment (RTE) or the Complex Drivers (CDD) API

The Bus Mirroring module includes header files of CanIf, LinIf, FrIf, PduR, DET, StbM,

For details, refer to the section 5.1.6 "Code file structure" in [\[2,](#page-9-4) SWS BSW General].

Besides the files defined in section 5.1.7 "Header file structure" in [\[2,](#page-9-4) SWS BSW Gen-

<span id="page-12-4"></span>**[SWS\_Mirror\_00142]** dThe Bus Mirroring module shall include the header file CanIf.h

<span id="page-12-5"></span>**[SWS\_Mirror\_00143]** dThe Bus Mirroring module shall include the header file LinIf.h

<span id="page-12-6"></span>**[SWS\_Mirror\_00144]** dThe Bus Mirroring module shall include the header file FrIf.h if at least one [MirrorSourceNetworkFlexRay](#page-100-1) is configured.c*[\(SRS\\_Mirror\\_00001\)](#page-13-1)*

<span id="page-12-7"></span>**[SWS\_Mirror\_00147]** dThe Bus Mirroring module shall include the header file StbM.h if at least one [MirrorDestNetworkFlexRay](#page-107-1), [MirrorDestNetworkIp](#page-109-1), or [Mir-](#page-110-1)

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

if at least one [MirrorSourceNetworkCan](#page-87-2) is configured.c*[\(SRS\\_Mirror\\_00001\)](#page-13-1)*

if at least one [MirrorSourceNetworkLin](#page-95-1) is configured.c*[\(SRS\\_Mirror\\_00001\)](#page-13-1)*

eral], the Bus Mirroring module needs to include the files defined below.

[rorDestNetworkCdd](#page-110-1) is configured.c*[\(SRS\\_Mirror\\_00001\)](#page-13-1)*

This section explains the file structure of the Bus Mirroring module.

[\[SWS\\_Mirror\\_00004\]](#page-19-2) [\[SWS\\_Mirror\\_00005\]](#page-19-3)

[\[SWS\\_Mirror\\_00008\]](#page-50-5)

[\[SWS\\_Mirror\\_00002\]](#page-19-4)

[\[SWS\\_Mirror\\_00004\]](#page-19-2)

[\[SWS\\_Mirror\\_00166\]](#page-21-2) [\[SWS\\_Mirror\\_00167\]](#page-22-3) [\[SWS\\_Mirror\\_00168\]](#page-24-3) [\[SWS\\_Mirror\\_00169\]](#page-26-3)

[\[SWS\\_Mirror\\_00001\]](#page-18-2) [\[SWS\\_Mirror\\_00142\]](#page-12-4) [\[SWS\\_Mirror\\_00143\]](#page-12-5) [\[SWS\\_Mirror\\_00144\]](#page-12-6) [\[SWS\\_Mirror\\_00147\]](#page-12-7)

[\[SWS\\_Mirror\\_00002\]](#page-19-4) [\[SWS\\_Mirror\\_00009\]](#page-20-4) [\[SWS\\_Mirror\\_00013\]](#page-20-5) [\[SWS\\_Mirror\\_00016\]](#page-21-3)

[\[SWS\\_Mirror\\_00021\]](#page-23-2) [\[SWS\\_Mirror\\_00029\]](#page-25-2) [\[SWS\\_Mirror\\_00038\]](#page-27-2)

[\[SWS\\_Mirror\\_CONSTR\\_00001\]](#page-115-3) [\[SWS\\_Mirror\\_CONSTR\\_00002\]](#page-115-4) [\[SWS\\_Mirror\\_CONSTR\\_00003\]](#page-116-2) [\[SWS\\_Mirror\\_CONSTR\\_00004\]](#page-115-5)

Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-13-0"></span>**6 Requirements Tracing**

<span id="page-13-4"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

errors.

<span id="page-13-3"></span>**[SRS\_BSW\_00406]** A static status variable denoting

<span id="page-13-5"></span>**[SRS\_BSW\_00450]** A Main function of a

<span id="page-13-7"></span>**[SRS\_BSW\_00459]** It shall be possible to

<span id="page-13-1"></span>**[SRS\_Mirror\_-**

<span id="page-13-2"></span>**[SRS\_Mirror\_-**

<span id="page-13-8"></span>**[SRS\_Mirror\_-**

**00005]**

**00006]**

14 of 117

**00001]**

module is called

different partitions

immediately

initialization

is not fulfilled by this document.

The following table references the requirements specified in [\[3,](#page-9-5) SRS Bus Mirroring] and [\[4,](#page-9-6) SRS BSW General] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement

**Requirement Description Satisfied by**

Modules shall allow the enabling/disabling of detection and reporting of development

<span id="page-13-9"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_Mirror\\_00007\]](#page-50-4)

if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW

un-initialized module shall return

concurrently execute a service offered by a BSW module in

<span id="page-13-6"></span>**[SRS\_BSW\_00478]** Timing limits of main functions [\[SWS\\_Mirror\\_00006\]](#page-20-3)

The Bus Mirroring module shall provide an interface for module

The Bus Mirroring module shall

— AUTOSAR CONFIDENTIAL —

collect incoming frames

The source and destination buses shall be configurable

[\[SWS\\_Mirror\\_00017\]](#page-21-4) [\[SWS\\_Mirror\\_00018\]](#page-21-5) [\[SWS\\_Mirror\\_00021\]](#page-23-2) [\[SWS\\_Mirror\\_00022\]](#page-23-3) [\[SWS\\_Mirror\\_00023\]](#page-23-4) [\[SWS\\_Mirror\\_00024\]](#page-23-5) [\[SWS\\_Mirror\\_00025\]](#page-23-6) [\[SWS\\_Mirror\\_00029\]](#page-25-2) [\[SWS\\_Mirror\\_00030\]](#page-25-3) [\[SWS\\_Mirror\\_00031\]](#page-25-4) [\[SWS\\_Mirror\\_00032\]](#page-25-5) [\[SWS\\_Mirror\\_00033\]](#page-25-6) [\[SWS\\_Mirror\\_00038\]](#page-27-2) [\[SWS\\_Mirror\\_00039\]](#page-27-3) [\[SWS\\_Mirror\\_00040\]](#page-27-4)

[\[SWS\\_Mirror\\_00026\]](#page-23-7) [\[SWS\\_Mirror\\_00034\]](#page-25-7) [\[SWS\\_Mirror\\_00035\]](#page-25-8) [\[SWS\\_Mirror\\_00041\]](#page-27-5) [\[SWS\\_Mirror\\_00042\]](#page-28-1) [\[SWS\\_Mirror\\_00043\]](#page-29-2) [\[SWS\\_Mirror\\_00044\]](#page-29-3) [\[SWS\\_Mirror\\_00045\]](#page-29-4) [\[SWS\\_Mirror\\_00046\]](#page-29-5) [\[SWS\\_Mirror\\_00047\]](#page-30-1) [\[SWS\\_Mirror\\_00048\]](#page-30-2) [\[SWS\\_Mirror\\_00049\]](#page-30-3) [\[SWS\\_Mirror\\_00050\]](#page-31-1) [\[SWS\\_Mirror\\_00055\]](#page-33-2) [\[SWS\\_Mirror\\_00056\]](#page-33-3) [\[SWS\\_Mirror\\_00057\]](#page-34-3) [\[SWS\\_Mirror\\_00058\]](#page-34-4) [\[SWS\\_Mirror\\_00059\]](#page-34-5) [\[SWS\\_Mirror\\_00060\]](#page-34-6) [\[SWS\\_Mirror\\_00061\]](#page-34-7) [\[SWS\\_Mirror\\_00062\]](#page-34-8) [\[SWS\\_Mirror\\_00063\]](#page-34-9) [\[SWS\\_Mirror\\_00064\]](#page-35-3) [\[SWS\\_Mirror\\_00065\]](#page-35-4)

**Requirement Description Satisfied by**

filter incoming frames

The Bus Mirroring module shall

The Bus Mirroring module shall serialize incoming frames and

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

bus states

<span id="page-14-0"></span>**[SRS\_Mirror\_-**

<span id="page-14-1"></span>**[SRS\_Mirror\_-**

**00008]**

15 of 117

**00007]**

[\[SWS\\_Mirror\\_00066\]](#page-36-4) [\[SWS\\_Mirror\\_00067\]](#page-36-5) [\[SWS\\_Mirror\\_00068\]](#page-36-6) [\[SWS\\_Mirror\\_00069\]](#page-36-7) [\[SWS\\_Mirror\\_00070\]](#page-36-8) [\[SWS\\_Mirror\\_00071\]](#page-36-9) [\[SWS\\_Mirror\\_00072\]](#page-36-10) [\[SWS\\_Mirror\\_00073\]](#page-36-11) [\[SWS\\_Mirror\\_00074\]](#page-36-12) [\[SWS\\_Mirror\\_00075\]](#page-37-2) [\[SWS\\_Mirror\\_00076\]](#page-37-3) [\[SWS\\_Mirror\\_00077\]](#page-37-4) [\[SWS\\_Mirror\\_00078\]](#page-37-5) [\[SWS\\_Mirror\\_00079\]](#page-37-6) [\[SWS\\_Mirror\\_00080\]](#page-37-7) [\[SWS\\_Mirror\\_00081\]](#page-38-2) [\[SWS\\_Mirror\\_00082\]](#page-38-3) [\[SWS\\_Mirror\\_00083\]](#page-38-4) [\[SWS\\_Mirror\\_00084\]](#page-38-5) [\[SWS\\_Mirror\\_00085\]](#page-38-6) [\[SWS\\_Mirror\\_00086\]](#page-39-1) [\[SWS\\_Mirror\\_00087\]](#page-39-2) [\[SWS\\_Mirror\\_00088\]](#page-39-3) [\[SWS\\_Mirror\\_00089\]](#page-39-4) [\[SWS\\_Mirror\\_00090\]](#page-39-5) [\[SWS\\_Mirror\\_00091\]](#page-40-0) [\[SWS\\_Mirror\\_00092\]](#page-40-1) [\[SWS\\_Mirror\\_00093\]](#page-40-2) [\[SWS\\_Mirror\\_00094\]](#page-40-3) [\[SWS\\_Mirror\\_00095\]](#page-41-4) [\[SWS\\_Mirror\\_00096\]](#page-41-5) [\[SWS\\_Mirror\\_00097\]](#page-41-6) [\[SWS\\_Mirror\\_00098\]](#page-41-7) [\[SWS\\_Mirror\\_00099\]](#page-41-8) [\[SWS\\_Mirror\\_00100\]](#page-41-9) [\[SWS\\_Mirror\\_00101\]](#page-41-10) [\[SWS\\_Mirror\\_00102\]](#page-42-1) [\[SWS\\_Mirror\\_00103\]](#page-42-2) [\[SWS\\_Mirror\\_00104\]](#page-42-3) [\[SWS\\_Mirror\\_00105\]](#page-42-4) [\[SWS\\_Mirror\\_00106\]](#page-42-5) [\[SWS\\_Mirror\\_00107\]](#page-42-6) [\[SWS\\_Mirror\\_00108\]](#page-43-3) [\[SWS\\_Mirror\\_00109\]](#page-43-4) [\[SWS\\_Mirror\\_00110\]](#page-43-5) [\[SWS\\_Mirror\\_00111\]](#page-43-6) [\[SWS\\_Mirror\\_00112\]](#page-43-7) [\[SWS\\_Mirror\\_00146\]](#page-28-2) [\[SWS\\_Mirror\\_00159\]](#page-42-7)

**Requirement Description Satisfied by**

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

16 of 117

[\[SWS\\_Mirror\\_00026\]](#page-23-7) [\[SWS\\_Mirror\\_00034\]](#page-25-7) [\[SWS\\_Mirror\\_00035\]](#page-25-8) [\[SWS\\_Mirror\\_00041\]](#page-27-5) [\[SWS\\_Mirror\\_00042\]](#page-28-1) [\[SWS\\_Mirror\\_00123\]](#page-46-1) [\[SWS\\_Mirror\\_00124\]](#page-46-2) [\[SWS\\_Mirror\\_00125\]](#page-47-2) [\[SWS\\_Mirror\\_00126\]](#page-47-3) [\[SWS\\_Mirror\\_00127\]](#page-47-4) [\[SWS\\_Mirror\\_00128\]](#page-48-2) [\[SWS\\_Mirror\\_00129\]](#page-48-3) [\[SWS\\_Mirror\\_00131\]](#page-49-5) [\[SWS\\_Mirror\\_00132\]](#page-48-4) [\[SWS\\_Mirror\\_00133\]](#page-49-6) [\[SWS\\_Mirror\\_00134\]](#page-49-7) [\[SWS\\_Mirror\\_00135\]](#page-49-8) [\[SWS\\_Mirror\\_00136\]](#page-50-6) [\[SWS\\_Mirror\\_00146\]](#page-28-2) [\[SWS\\_Mirror\\_00149\]](#page-49-9)

[\[SWS\\_Mirror\\_00012\]](#page-20-6) [\[SWS\\_Mirror\\_00014\]](#page-20-7) [\[SWS\\_Mirror\\_00015\]](#page-20-8) [\[SWS\\_Mirror\\_00019\]](#page-22-4) [\[SWS\\_Mirror\\_00020\]](#page-22-5) [\[SWS\\_Mirror\\_00027\]](#page-24-4) [\[SWS\\_Mirror\\_00028\]](#page-24-5) [\[SWS\\_Mirror\\_00036\]](#page-26-4) [\[SWS\\_Mirror\\_00037\]](#page-26-5) [\[SWS\\_Mirror\\_00138\]](#page-51-4)

[\[SWS\\_Mirror\\_00138\]](#page-51-4)

[\[SWS\\_Mirror\\_00003\]](#page-19-5)

Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Requirement Description Satisfied by**

create a status frame

The Bus Mirroring module shall

The Bus Mirroring module shall provide an interface to control

The Bus Mirroring module shall provide an interface to control

The Bus Mirroring module shall provide an interface for module

— AUTOSAR CONFIDENTIAL —

the mirroring state

the active filters

shutdown

<span id="page-16-2"></span>**[SRS\_Mirror\_-**

<span id="page-16-1"></span>**[SRS\_Mirror\_-**

<span id="page-16-3"></span>**[SRS\_Mirror\_-**

<span id="page-16-0"></span>**[SRS\_Mirror\_-**

**00011]**

**00012]**

17 of 117

**00010]**

**00009]**

[\[SWS\\_Mirror\\_00011\]](#page-20-9) [\[SWS\\_Mirror\\_00048\]](#page-30-2) [\[SWS\\_Mirror\\_00049\]](#page-30-3) [\[SWS\\_Mirror\\_00050\]](#page-31-1) [\[SWS\\_Mirror\\_00051\]](#page-31-2) [\[SWS\\_Mirror\\_00052\]](#page-32-1) [\[SWS\\_Mirror\\_00053\]](#page-31-3) [\[SWS\\_Mirror\\_00054\]](#page-32-2) [\[SWS\\_Mirror\\_00113\]](#page-31-4) [\[SWS\\_Mirror\\_00119\]](#page-45-2) [\[SWS\\_Mirror\\_00120\]](#page-45-3) [\[SWS\\_Mirror\\_00121\]](#page-45-4) [\[SWS\\_Mirror\\_00122\]](#page-46-3) [\[SWS\\_Mirror\\_00125\]](#page-47-2) [\[SWS\\_Mirror\\_00126\]](#page-47-3) [\[SWS\\_Mirror\\_00137\]](#page-51-5) [\[SWS\\_Mirror\\_00150\]](#page-31-5) [\[SWS\\_Mirror\\_00151\]](#page-32-3) [\[SWS\\_Mirror\\_00152\]](#page-32-4) [\[SWS\\_Mirror\\_00153\]](#page-32-5) [\[SWS\\_Mirror\\_00154\]](#page-45-5) [\[SWS\\_Mirror\\_00155\]](#page-45-6) [\[SWS\\_Mirror\\_00156\]](#page-46-4) [\[SWS\\_Mirror\\_00157\]](#page-46-5) [\[SWS\\_Mirror\\_00158\]](#page-46-6) [\[SWS\\_Mirror\\_00160\]](#page-31-6) [\[SWS\\_Mirror\\_00161\]](#page-32-6)

[\[SWS\\_Mirror\\_00115\]](#page-44-5) [\[SWS\\_Mirror\\_00116\]](#page-44-6) [\[SWS\\_Mirror\\_00117\]](#page-44-7) [\[SWS\\_Mirror\\_00118\]](#page-44-8)

Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Requirement Description Satisfied by**

queue output frames

The Bus Mirroring module shall

No description [\[SWS\\_Mirror\\_00114\]](#page-44-4)

— AUTOSAR CONFIDENTIAL —

<span id="page-17-0"></span>**[SRS\_Mirror\_-**

<span id="page-17-1"></span>**[SRS\_Mirror\_-**

**00015]**

18 of 117

**00013]**

<span id="page-18-0"></span>**7 Functional Specification**

<span id="page-18-1"></span>**7.1 Overview**

*[Mirror\\_00001\)](#page-13-1)*

communication stack:

• CAN and LIN ⇒ CAN

19 of 117

• CAN, CAN-FD, and LIN ⇒ CAN-FD

• CAN, CAN-FD, LIN, and FlexRay ⇒ IP

• CAN, CAN-FD, LIN, and FlexRay ⇒ FlexRay

• CAN, CAN-FD, LIN, and FlexRay ⇒ Proprietary (CDD)

This chapter defines the behavior of the Bus Mirroring module. The API of the module

The Bus Mirroring module's task is the collection of frames from several source buses, which are then forwarded to a destination bus. The forwarding is strictly unidirectional

**[SWS\_Mirror\_00001]** dThe generation tool shall ensure that no ComMChannel is referenced both from a [MirrorSourceNetwork](#page-87-3) and a [MirrorDestNetwork](#page-105-2).c*[\(SRS\\_-](#page-13-1)*

The following figure shows how the Bus Mirroring is integrated in the AUTOSAR BSW

**Figure 7.1: AUTOSAR BSW architecture showing the Bus Mirroring module**

To avoid overloading the destination bus, the messages received on each source bus are filtered. The filters are configured separately for each bus, either by configu-

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

The following mirroring scenarios are supported by the Bus Mirroring module:

is defined in chapter [8,](#page-52-0) while the configuration is defined in chapter [10.](#page-83-0)

<span id="page-18-2"></span>to avoid message loops and to prevent intrusion scenarios.

ration (see [MirrorSourceCanFilter](#page-89-2), [MirrorSourceLinFilter](#page-96-1), and [Mirror-](#page-102-1)

LIN and CAN(-FD) frames mirrored to a CAN(-FD) bus are sent directly with identical data. In case of CAN(-FD), the CAN ID is preserved, but can be remapped to avoid ID conflicts on the destination bus. LIN PIDs, on the other hand, always need to be mapped to appropriate CAN IDs. To avoid ID conflicts, mirrored frames could use

When frames are mirrored to a FlexRay bus, an IP bus (Ethernet), or a proprietary bus connected as CDD, the source frames are packed into a larger frame using the protocol specified in section [7.4.2.](#page-32-0) When routing to a FlexRay bus, only those FlexRay frames can be routed that are small enough to fit into the destination FlexRay frame reduced

This section contains description of auxiliary functionality of the Bus Mirroring module.

The Bus Mirroring module is initialized via [Mirror\\_Init](#page-54-2), and de-initialized via [Mir](#page-54-3)[ror\\_DeInit](#page-54-3). Except for [Mirror\\_GetVersionInfo](#page-55-3) and [Mirror\\_Init](#page-54-2), the API functions of the Bus Mirroring module may only be called after the module has been

**[SWS\_Mirror\_00002]** dA call to [Mirror\\_Init](#page-54-2) initializes all internal variables and sets the Bus Mirroring module to the initialized state.c*[\(SRS\\_Mirror\\_00005,](#page-13-2) [SRS\\_BSW\\_-](#page-13-3)*

<span id="page-19-5"></span>**[SWS\_Mirror\_00003]** dA call to [Mirror\\_DeInit](#page-54-3) sets the Bus Mirroring module back

<span id="page-19-2"></span>**[SWS\_Mirror\_00004]** dIf development error reporting is enabled via [MirrorDev-](#page-84-0)[ErrorDetect](#page-84-0), the Bus Mirroring module shall call Det\_ReportError with the error code [MIRROR\\_E\\_UNINIT](#page-50-7) when any API other than [Mirror\\_Init](#page-54-2) or [Mirror\\_-](#page-55-3) [GetVersionInfo](#page-55-3) is called in uninitialized state.c*[\(SRS\\_BSW\\_00350,](#page-13-4) [SRS\\_BSW\\_-](#page-13-5)*

**[SWS\_Mirror\_00005]** dWhen [Mirror\\_Init](#page-54-2) is called in initialized state, the Bus Mirroring module shall not re-initialize its internal variables. It shall instead call Det\_ReportError with the error code [MIRROR\\_E\\_REINIT](#page-50-8) if development error reporting is

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

enabled (see [MirrorDevErrorDetect](#page-84-0)).c*[\(SRS\\_BSW\\_00350\)](#page-13-4)*

[SourceFlexRayFilter](#page-102-1)) or at runtime (see chapter [8\)](#page-52-0).

ranges of extended CAN IDs.

by the protocol overhead.

<span id="page-19-0"></span>**7.2 Module Handling**

<span id="page-19-1"></span>**7.2.1 Initialization**

<span id="page-19-4"></span>properly initialized.

to the uninitialized state.c*[\(SRS\\_Mirror\\_00012\)](#page-16-0)*

*[00406\)](#page-13-3)*

<span id="page-19-3"></span>*[00450\)](#page-13-5)*

20 of 117

<span id="page-20-0"></span>**7.2.2 Timing Related Functionality**

<span id="page-20-1"></span>**7.2.3 Selection of Active Source Buses**

<span id="page-20-7"></span>information from this source bus.

*[\(SRS\\_Mirror\\_00010\)](#page-16-1)*

[\[SWS\\_Mirror\\_00011\]](#page-20-9)).

<span id="page-20-9"></span>(see [\[SWS\\_Mirror\\_00014\]](#page-20-7)).

*[00005\)](#page-13-2)*

21 of 117

<span id="page-20-2"></span>**7.2.4 Switching the Destination Bus**

No source bus is enabled.c*[\(SRS\\_Mirror\\_00005\)](#page-13-2)*

been updated for the first time.c*[\(SRS\\_Mirror\\_00010\)](#page-16-1)*

[tion](#page-69-3) for timing related purposes.c*[\(SRS\\_BSW\\_00478\)](#page-13-6)*

<span id="page-20-3"></span>[Mirror\\_MainFunction](#page-69-3).

To be able to measure times, the Bus Mirroring module is triggered cyclically via the

**[SWS\_Mirror\_00006]** dThe Bus Mirroring module shall use the [Mirror\\_MainFunc-](#page-69-3)

<span id="page-20-5"></span>**[SWS\_Mirror\_00013]** dUpon initialization, the Bus Mirroring module shall be inactive.

To start the Bus Mirroring module, one of the configured source buses (see [Mirror-](#page-87-3)[SourceNetwork](#page-87-3)) has to be activated. This will start collection of frames and status

**[SWS\_Mirror\_00014]** dWhen a source bus is enabled using [Mirror\\_Start-](#page-63-3)[SourceNetwork](#page-63-3), frame and status acquisition from that bus shall be started, and the state of the source bus shall be reset such that it is reported directly after it has

<span id="page-20-8"></span>**[SWS\_Mirror\_00015]** dWhen a source bus is disabled using [Mirror\\_Stop-](#page-63-4)[SourceNetwork](#page-63-4), frame and status acquisition from that bus shall be stopped. Already collected frames shall still be transmitted to the destination bus.c*[\(SRS\\_Mirror\\_00010\)](#page-16-1)*

<span id="page-20-6"></span>**[SWS\_Mirror\_00012]** dWhen [Mirror\\_Offline](#page-61-2) is called, all sources buses shall be deactivated, the destination bus shall be reset to the MirrorInitialDestNetworkRef, all statically configured filters shall be disabled, and all other filters shall be removed. Any mirrored frames still waiting for transmission shall be discarded.c

Source buses are also disabled when the destination network is changed (see

<span id="page-20-4"></span>**[SWS\_Mirror\_00009]** dUpon initialization, the destination bus ([MirrorDestNet](#page-105-2)[work](#page-105-2)) referenced by MirrorInitialDestNetworkRef is selected.c*[\(SRS\\_Mirror\\_-](#page-13-2)*

Destination frames and status information will not be sent before the mirroring is started

**[SWS\_Mirror\_00011]** dWhen the destination bus is changed using [Mirror\\_-](#page-62-2) [SwitchDestNetwork](#page-62-2), all source buses shall be disabled, all statically configured

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

To stop the mirroring, the application may call [Mirror\\_Offline](#page-61-2) at any time.

filters shall be disabled, and all other filters shall be removed. Mirrored frames that

This ensures that the selection of information sent to a destination bus has to be chosen specifically for that bus type. Otherwise, switching to a different destination bus could

The destination bus is reset when the mirroring is stopped (see [\[SWS\\_Mirror\\_00012\]](#page-20-6)).

Frame filters can be configured statically (see [MirrorSourceCanFilter](#page-89-2), [Mirror-](#page-96-1)[SourceLinFilter](#page-96-1), and [MirrorSourceFlexRayFilter](#page-102-1)) or added dynamically at

**[SWS\_Mirror\_00016]** dUpon initialization, all statically configured filters of the Bus Mirroring module are disabled, and no dynamic filters are available.c*[\(SRS\\_Mirror\\_00005\)](#page-13-2)*

Statically configured filters can be explicitly activated and deactivated using [Mirror\\_-](#page-56-1) [SetStaticFilterState](#page-56-1). Dynamic filters can be added at run-time, using one of the bus specific Mirror\_Add...Filter services (e.g. [Mirror\\_AddCanMaskFil](#page-57-2)[ter](#page-57-2)), and removed again by calling [Mirror\\_RemoveFilter](#page-60-3) with the filter ID returned by the Mirror\_Add...Filter service. Filters are also deactivated/removed when mirroring is stopped (see [\[SWS\\_Mirror\\_00012\]](#page-20-6)) or when the destination network is

**[SWS\_Mirror\_00017]** dWhile a filter is active (statically configured and activated by [Mirror\\_SetStaticFilterState](#page-56-1) or dynamically added using one of the bus specific Mirror\_Add...Filter services), all frames from the corresponding source bus

This means that no frames from a source bus are mirrored as long as no filters are

**[SWS\_Mirror\_00018]** dWhen a statically configured filter is deactivated by [Mirror\\_-](#page-56-1) [SetStaticFilterState](#page-56-1) or a dynamically added filter is removed by [Mirror\\_Re](#page-60-3)[moveFilter](#page-60-3), frames that have been accepted before the deactivation/removal shall

The Bus Mirroring module supports CAN, LIN, and FlexRay as source buses. To acquire frames and state information of these buses, the Bus Mirroring module interacts with the corresponding bus interface modules. Reported frames are then filtered before

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

are still waiting for transmission shall be discarded.c*[\(SRS\\_Mirror\\_00013\)](#page-17-0)*

easily overload that bus, especially if it is another internal bus.

<span id="page-21-0"></span>**7.2.5 Controlling Frame Filters**

<span id="page-21-3"></span>run-time separately for each source bus.

<span id="page-21-4"></span>changed (see [\[SWS\\_Mirror\\_00011\]](#page-20-9)).

<span id="page-21-1"></span>**7.3 Access to Source Buses**

<span id="page-21-2"></span>they are mirrored to the destination bus.

<span id="page-21-5"></span>active.

22 of 117

that match the filter shall be mirrored.c*[\(SRS\\_Mirror\\_00007\)](#page-14-0)*

still be mirrored to the destination bus.c*[\(SRS\\_Mirror\\_00007\)](#page-14-0)*

**[SWS\_Mirror\_00166]**{DRAFT} dThe Bus Mirroring module shall call interfaces of the CAN, LIN, and FlexRay Interface modules only from within the same partition, to which the ComMChannel referenced by [MirrorSourceNetwork](#page-87-3) is assigned to.c*[\(SRS\\_-](#page-13-7)*

The Bus Mirroring module accesses the CAN bus through the CAN Interface module (CanIf). After the Bus Mirroring module starts the mirroring of a CAN bus, the CAN Interface module reports received and transmitted CAN frames to the Bus Mirroring module. The CAN bus state is polled cyclically from the [Mirror\\_MainFunction](#page-69-3).

After initialization, the CAN Interface module does not report any frames to the Bus

**[SWS\_Mirror\_00019]** dWhen [Mirror\\_StartSourceNetwork](#page-63-3) is called to start a CAN source bus, the Bus Mirroring module shall call CanIf\_EnableBusMirroring with MirroringActive set to TRUE to start reporting of received and transmitted

[Mirror\\_StartSourceNetwork](#page-63-3) receives a ComMChannelId as [network](#page-63-5), while CanIf\_EnableBusMirroring expects a CanIfCtrlId as ControllerId. The translation of the one to the other can be determined at generation time by following the references from the ComMChannelId to the CanIfCtrlId through the ECU

**[SWS\_Mirror\_00020]** dWhen [Mirror\\_StopSourceNetwork](#page-63-4) is called to stop a CAN source bus, the Bus Mirroring module shall call CanIf\_EnableBusMirroring with MirroringActive set to FALSE to stop reporting of received and transmitted CAN

The CAN Interface module reports both received and transmitted CAN frames with a call to [Mirror\\_ReportCanFrame](#page-65-2). Received frames are reported from the reception interrupt or task, while transmitted frames are reported from the transmission confir-

<span id="page-22-3"></span>**[SWS\_Mirror\_00167]**{DRAFT} dThe Bus Mirroring module shall apply appropriate mechanisms to allow calls of [Mirror\\_ReportCanFrame](#page-65-2) from the partition to which the ComMChannel referenced by [MirrorComMNetworkHandleRef](#page-89-3) is assigned to,

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

CAN frames from the corresponding CAN controller.c*[\(SRS\\_Mirror\\_00010\)](#page-16-1)*

frames from the corresponding CAN controller.c*[\(SRS\\_Mirror\\_00010\)](#page-16-1)*

e.g. by providing a satellite in this partition.c*[\(SRS\\_BSW\\_00459\)](#page-13-7)*

*[BSW\\_00459\)](#page-13-7)*

<span id="page-22-0"></span>**7.3.1 Access to CAN**

<span id="page-22-4"></span>Mirroring module.

<span id="page-22-5"></span>configuration.

<span id="page-22-1"></span>**7.3.1.1 CAN Source Bus Activation**

<span id="page-22-2"></span>**7.3.1.2 CAN Frame Acquisition**

mation interrupt or task.

23 of 117

For each reported CAN frame, the CAN Interface module provides information about the receiving CAN controller, about the CAN ID, the CAN ID type (extended or standard), and the CAN frame type (CAN-FD or CAN 2.0), and the length and the actual

<span id="page-23-2"></span>**[SWS\_Mirror\_00021]** dWhen [Mirror\\_ReportCanFrame](#page-65-2) is called to report a received or transmitted CAN frame, the Bus Mirroring module shall match the [canId](#page-65-3) containing the actual CAN ID, the ID type, and the frame type against all active statically configured and dynamically added filters of the corresponding source bus. If the CAN frame matches at least one filter, it is accepted by the Bus Mirroring module.c

When mirroring to a FlexRay, an IP, or a proprietary destination bus, the source bus is identified by a network ID, but [Mirror\\_ReportCanFrame](#page-65-2) reports the [control](#page-65-4)[lerId](#page-65-4). The translation of the one to the other can be determined at generation time by following the references from the CanIfCtrlId to the [MirrorNetworkId](#page-88-0) through

<span id="page-23-3"></span>**[SWS\_Mirror\_00022]** dA CAN mask filter statically configured as [MirrorSource-](#page-91-1)[CanFilterMask](#page-91-1) matches the reported [canId](#page-65-3), if this [canId](#page-65-3) masked by the [Mir](#page-91-2)[rorSourceCanFilterCanIdMask](#page-91-2) equals the MirrorSourceCanFilterCanId.c

<span id="page-23-4"></span>**[SWS\_Mirror\_00023]** dA CAN mask filter dynamically added by a call to [Mirror\\_-](#page-57-2) [AddCanMaskFilter](#page-57-2) matches the reported [canId](#page-65-3), if this [canId](#page-65-3) masked by the [mask](#page-57-3)

<span id="page-23-5"></span>**[SWS\_Mirror\_00024]** dA CAN range filter statically configured as [MirrorSource-](#page-89-4)[CanFilterRange](#page-89-4) matches the reported [canId](#page-65-3), if the value of this [canId](#page-65-3) is greater than or equal to the [MirrorSourceCanFilterLower](#page-90-0) and smaller than or equal to

<span id="page-23-6"></span>**[SWS\_Mirror\_00025]** dA CAN range filter dynamically added by a call to [Mirror\\_Ad](#page-56-2)[dCanRangeFilter](#page-56-2) matches the reported [canId](#page-65-3), if the value of this [canId](#page-65-3) is greater than or equal to the [lowerId](#page-56-3) and smaller than or equal to the [upperId](#page-56-4).c*[\(SRS\\_Mir-](#page-14-0)*

<span id="page-23-7"></span>**[SWS\_Mirror\_00026]** dThe Bus Mirroring module shall poll the status of each active CAN source bus by cyclically calling CanIf\_GetControllerMode and CanIf\_Get-TrcvMode from the [Mirror\\_MainFunction](#page-69-3). If the returned ControllerModePtr is CAN\_CS\_STARTED and the returned TransceiverModePtr is CANTRCV\_TRCV-MODE\_NORMAL, the reported CAN source bus state shall be set to online, otherwise

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

payload of the frame.

*[\(SRS\\_Mirror\\_00006,](#page-13-8) [SRS\\_Mirror\\_00007\)](#page-14-0)*

<span id="page-23-0"></span>**7.3.1.3 CAN Frame Filters**

equals the [id](#page-57-4).c*[\(SRS\\_Mirror\\_00007\)](#page-14-0)*

<span id="page-23-1"></span>**7.3.1.4 CAN Status Acquisition**

*[\(SRS\\_Mirror\\_00007\)](#page-14-0)*

*[ror\\_00007\)](#page-14-0)*

24 of 117

the ECU configuration via [MirrorComMNetworkHandleRef](#page-89-3).

the [MirrorSourceCanFilterUpper](#page-90-1).c*[\(SRS\\_Mirror\\_00007\)](#page-14-0)*

to offline. If the bus is online, the Bus Mirroring module shall call CanIf\_GetControllerErrorState, and if the returned ErrorStatePtr is CAN\_ERRORSTATE\_- PASSIVE or CAN\_ERRORSTATE\_BUSOFF, the reported CAN source bus state shall be set to error passive or bus-off, respectively. Additionally, if the bus is online, the Bus Mirroring module shall also call CanIf\_GetControllerTxErrorCounter, and add the returned TxErrorCounterPtr to the reported CAN source bus state.c*[\(SRS\\_Mir-](#page-14-1)*

The APIs CanIf\_GetControllerMode and CanIf\_GetControllerErrorState expect a ControllerId, and CanIf\_GetTrcvMode expects a TransceiverId, but a network ID is required to report the status to the output bus. The translation of the ones to the other can be determined at generation time by following the references from the CanIfCtrlId and CanTrcvChannelId, respectively, to the [MirrorNetworkId](#page-88-0)

The Bus Mirroring module accesses the LIN bus through the LIN Interface module (LinIf). After the Bus Mirroring module starts the mirroring of a LIN bus, the LIN Interface module reports received and transmitted LIN frames to the Bus Mirroring module. The LIN bus state is partially reported together with the LIN frames, and partially polled

After initialization, the LIN Interface module does not report any frames to the Bus

**[SWS\_Mirror\_00027]** dWhen [Mirror\\_StartSourceNetwork](#page-63-3) is called to start a LIN source bus, the Bus Mirroring module shall call LinIf\_EnableBusMirroring with MirroringActive set to TRUE to start reporting of received and transmitted LIN

<span id="page-24-5"></span>**[SWS\_Mirror\_00028]** dWhen [Mirror\\_StopSourceNetwork](#page-63-4) is called to stop a LIN source bus, the Bus Mirroring module shall call LinIf\_EnableBusMirroring with MirroringActive set to FALSE to stop reporting of received and transmitted LIN

<span id="page-24-3"></span>The LIN Interface module reports both received and transmitted LIN frames with a call to [Mirror\\_ReportLinFrame](#page-66-2). Received and transmitted frames are reported from the LIN schedule processing after the corresponding status check has been executed.

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

through the ECU configuration via [MirrorComMNetworkHandleRef](#page-89-3).

*[ror\\_00008,](#page-14-1) [SRS\\_Mirror\\_00009\)](#page-16-2)*

<span id="page-24-0"></span>**7.3.2 Access to LIN**

<span id="page-24-4"></span>Mirroring module.

25 of 117

cyclically from the [Mirror\\_MainFunction](#page-69-3).

frames from that bus.c*[\(SRS\\_Mirror\\_00010\)](#page-16-1)*

frames from that bus.c*[\(SRS\\_Mirror\\_00010\)](#page-16-1)*

<span id="page-24-2"></span>**7.3.2.2 LIN Frame Acquisition**

<span id="page-24-1"></span>**7.3.2.1 LIN Source Bus Activation**

**[SWS\_Mirror\_00168]**{DRAFT} dThe Bus Mirroring module shall apply appropriate mechanisms to allow calls of [Mirror\\_ReportLinFrame](#page-66-2) from the partition to which the ComMChannel referenced by [MirrorComMNetworkHandleRef](#page-96-2) is assigned to,

For each reported LIN frame, the LIN Interface module provides information about the receiving bus, about the protected ID (PID), the length, and the actual payload of the

**[SWS\_Mirror\_00029]** dWhen [Mirror\\_ReportLinFrame](#page-66-2) is called to report a received or transmitted LIN frame, the Bus Mirroring module shall extract the frame ID from the reported [pid](#page-66-3) and match it against all active statically configured and dynamically added filters of the corresponding source bus. If the LIN frame matches at least one filter, it is accepted by the Bus Mirroring module.c*[\(SRS\\_Mirror\\_00006,](#page-13-8) [SRS\\_Mir-](#page-14-0)*

The frame ID of a LIN frame is calculated from the PID by removing the two most

<span id="page-25-3"></span>**[SWS\_Mirror\_00030]** dA LIN mask filter statically configured as [MirrorSourceLin-](#page-98-1)[FilterMask](#page-98-1) matches the reported frame ID, if this ID masked by the [Mir](#page-99-1)[rorSourceLinFilterLinIdMask](#page-99-1) equals the MirrorSourceLinFilterLinId.c

<span id="page-25-4"></span>**[SWS\_Mirror\_00031]** dA LIN mask filter dynamically added by a call to [Mirror\\_-](#page-58-1) [AddLinMaskFilter](#page-58-1) matches the reported frame ID, if this ID masked by the [mask](#page-58-2)

<span id="page-25-5"></span>**[SWS\_Mirror\_00032]** dA LIN range filter statically configured as [MirrorSourceLin-](#page-97-1)[FilterRange](#page-97-1) matches the reported frame ID, if the value of this ID is greater than or equal to the [MirrorSourceLinFilterLower](#page-97-2) and smaller than or equal to the

<span id="page-25-6"></span>**[SWS\_Mirror\_00033]** dA LIN range filter dynamically added by a call to [Mirror\\_-](#page-57-5) [AddLinRangeFilter](#page-57-5) matches the reported frame ID, if the value of this ID is greater than or equal to the [lowerId](#page-58-4) and smaller than or equal to the [upperId](#page-58-5).c*[\(SRS\\_-](#page-14-0)*

<span id="page-25-7"></span>**[SWS\_Mirror\_00034]** dThe Bus Mirroring module shall evaluate the [status](#page-66-4) reported by [Mirror\\_ReportLinFrame](#page-66-2). If it is LIN\_TX\_HEADER\_ERROR, LIN\_TX\_ERROR, LIN\_RX\_ERROR, or LIN\_RX\_NO\_RESPONSE, the reported LIN source bus state shall be set to header transmission error, transmission error, reception error, or no re-

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

e.g. by providing a satellite in this partition.c*[\(SRS\\_BSW\\_00459\)](#page-13-7)*

<span id="page-25-2"></span>frame, and about the reception or transmission status.

*[ror\\_00007\)](#page-14-0)*

significant bits.

<span id="page-25-0"></span>**7.3.2.3 LIN Frame Filters**

equals the [id](#page-58-3).c*[\(SRS\\_Mirror\\_00007\)](#page-14-0)*

<span id="page-25-1"></span>**7.3.2.4 LIN Status Acquisition**

[MirrorSourceLinFilterUpper](#page-98-2).c*[\(SRS\\_Mirror\\_00007\)](#page-14-0)*

<span id="page-25-8"></span>sponse.c*[\(SRS\\_Mirror\\_00008,](#page-14-1) [SRS\\_Mirror\\_00009\)](#page-16-2)*

*[\(SRS\\_Mirror\\_00007\)](#page-14-0)*

*[Mirror\\_00007\)](#page-14-0)*

26 of 117

**[SWS\_Mirror\_00035]** dThe Bus Mirroring module shall poll the status of each active LIN source bus by cyclically calling LinIf\_GetTrcvMode from the [Mirror\\_Main-](#page-69-3)[Function](#page-69-3). If the returned TransceiverModePtr is LINTRCV\_TRCV\_MODE\_NOR-MAL, the reported LIN source bus state shall be set to online, otherwise to offline.c

The Bus Mirroring module accesses the FlexRay bus through the FlexRay Interface module (FrIf). After the Bus Mirroring module starts the mirroring of a FlexRay bus, the FlexRay Interface module reports received and transmitted FlexRay frames to the Bus Mirroring module. The FlexRay bus state is polled cyclically from the [Mirror\\_-](#page-69-3) [MainFunction](#page-69-3). A FlexRay source bus corresponds to a FlexRay cluster, which can

After initialization, the FlexRay Interface module does not report any frames to the Bus

**[SWS\_Mirror\_00036]** dWhen [Mirror\\_StartSourceNetwork](#page-63-3) is called to start a FlexRay source bus, the Bus Mirroring module shall call FrIf\_EnableBusMirroring with FrIf\_MirroringActive set to TRUE to start reporting of received and transmitted FlexRay frames from the corresponding FlexRay cluster.c*[\(SRS\\_Mirror\\_-](#page-16-1)*

[Mirror\\_StartSourceNetwork](#page-63-3) receives a ComMChannelId as [network](#page-63-5), while FrIf\_EnableBusMirroring expects a FrIfClstIdx as FrIf\_ClstIdx. The translation of the one to the other can be determined at generation time by following the references from the ComMChannelId to the the related FrIfClstIdx through the

<span id="page-26-5"></span>**[SWS\_Mirror\_00037]** dWhen [Mirror\\_StopSourceNetwork](#page-63-4) is called to stop a FlexRay source bus, the Bus Mirroring module shall call FrIf\_EnableBusMirroring with FrIf\_MirroringActive set to FALSE to stop reporting of received and transmitted FlexRay frames from the corresponding FlexRay cluster.c*[\(SRS\\_Mirror\\_-](#page-16-1)*

The FlexRay Interface module reports both received and transmitted FlexRay frames with a call to [Mirror\\_ReportFlexRayFrame](#page-67-1). Received and transmitted frames are reported from the job list execution function or the transmit function of the FlexRay

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

*[\(SRS\\_Mirror\\_00008,](#page-14-1) [SRS\\_Mirror\\_00009\)](#page-16-2)*

<span id="page-26-0"></span>**7.3.3 Access to FlexRay**

<span id="page-26-4"></span>Mirroring module.

ECU configuration.

<span id="page-26-2"></span>**7.3.3.2 FlexRay Frame Acquisition**

*[00010\)](#page-16-1)*

*[00010\)](#page-16-1)*

<span id="page-26-3"></span>Interface.

27 of 117

be connected to several controllers.

<span id="page-26-1"></span>**7.3.3.1 FlexRay Source Bus Activation**

**[SWS\_Mirror\_00169]**{DRAFT} dThe Bus Mirroring module shall apply appropriate mechanisms to allow calls of [Mirror\\_ReportFlexRayFrame](#page-67-1) from the partition to which the ComMChannel referenced by [MirrorComMNetworkHandleRef](#page-102-2) is as-

For each reported FlexRay frame, the FlexRay Interface module provides information about the receiving FlexRay controller and about the slot ID and cycle, the length and

**[SWS\_Mirror\_00038]** dWhen [Mirror\\_ReportFlexRayFrame](#page-67-1) is called to report a received or transmitted FlexRay frame ([txConflict](#page-67-2) is reported as FALSE), the Bus Mirroring module shall match the [slotId](#page-67-3) and [cycle](#page-67-4) against all active statically configured and dynamically added filters of the corresponding source bus. If the FlexRay frame matches at least one filter, it is accepted by the Bus Mirroring module.c*[\(SRS\\_-](#page-13-8)*

On the destination bus, the source bus is identified by a network ID, but [Mirror\\_-](#page-67-1) [ReportFlexRayFrame](#page-67-1) reports the [controllerId](#page-67-5). The translation of the one to the other can be determined at generation time by following the references from the FrIfCtrlIdx to the [MirrorNetworkId](#page-101-0) through the ECU configuration via [Mirror-](#page-102-2)

<span id="page-27-3"></span>**[SWS\_Mirror\_00039]** dA FlexRay filter statically configured as [MirrorSource-](#page-102-1)[FlexRayFilter](#page-102-1) matches the reported [slotId](#page-67-3) and [cycle](#page-67-4) if the [slotId](#page-67-3) is greater than or equal to the [MirrorSourceFlexRayFilterLowerSlot](#page-104-0) and smaller than or equal to the [MirrorSourceFlexRayFilterUpperSlot](#page-104-1) and if the [cycle](#page-67-4) modulo [MirrorSourceFlexRayFilterCycleRepetition](#page-103-0) is greater than or equal to the [MirrorSourceFlexRayFilterLowerBaseCycle](#page-103-1) and smaller than or equal to the

<span id="page-27-4"></span>**[SWS\_Mirror\_00040]** dA FlexRay filter dynamically added by a call to [Mirror\\_-](#page-59-2) [AddFlexRayFilter](#page-59-2) matches the reported [slotId](#page-67-3) and [cycle](#page-67-4) if the [slotId](#page-67-3) is greater than or equal to the [lowerSlotId](#page-59-3) and smaller than or equal to the [upper-](#page-59-4)[SlotId](#page-59-4) and if the [cycle](#page-67-4) modulo [cycleRepetition](#page-59-5) is greater than or equal to the [lowerBaseCycle](#page-59-6) and smaller than or equal to the [upperBaseCycle](#page-59-7).c*[\(SRS\\_Mir-](#page-14-0)*

<span id="page-27-5"></span>**[SWS\_Mirror\_00041]** dWhen [Mirror\\_ReportFlexRayFrame](#page-67-1) is called to report a transmission conflict ([txConflict](#page-67-2) is reported as TRUE), the Bus Mirroring module shall match the [slotId](#page-67-3) and [cycle](#page-67-4) against all active statically configured and dynamically added filters. If it matches at least one filter, the reported FlexRay source bus

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

[MirrorSourceFlexRayFilterUpperBaseCycle](#page-104-2).c*[\(SRS\\_Mirror\\_00007\)](#page-14-0)*

signed to, e.g. by providing a satellite in this partition.c*[\(SRS\\_BSW\\_00459\)](#page-13-7)*

<span id="page-27-2"></span>the actual payload of the frame, and information about transmission conflicts.

*[Mirror\\_00006,](#page-13-8) [SRS\\_Mirror\\_00007\)](#page-14-0)*

[ComMNetworkHandleRef](#page-102-2).

*[ror\\_00007\)](#page-14-0)*

28 of 117

<span id="page-27-0"></span>**7.3.3.3 FlexRay Frame Filters**

<span id="page-27-1"></span>**7.3.3.4 FlexRay Status Acquisition**

state for that frame shall be set to transmission conflict.c*[\(SRS\\_Mirror\\_00008,](#page-14-1) [SRS\\_-](#page-16-2)*

The callback [Mirror\\_ReportFlexRayFrame](#page-67-1) reports a [controllerId](#page-67-5) and the API FrIf\_GetPOCStatus expects a FrIf\_CtrlIdx, but a network ID is required to report the status to the output bus. The translation of the one to the other can be determined at generation time by following the references from the FrIfCtrlIdx to the [MirrorNetworkId](#page-88-0) through the ECU configuration via [MirrorComMNetworkHan-](#page-89-3)

**[SWS\_Mirror\_00146]** dWhen [Mirror\\_ReportFlexRayChannelStatus](#page-67-6) is called to report the FlexRay channel state, the Bus Mirroring module shall compare the reported states with the previously reported states. It the states differ in Bit 1 (vSS!SyntaxError), Bit 2 (vSS!ContentError), and/or Bit 4 (vSS!Bviolation), the Bus Mirroring module shall update the reported FlexRay source bus state accordingly.c*[\(SRS\\_Mirror\\_00008,](#page-14-1)*

The callback [Mirror\\_ReportFlexRayChannelStatus](#page-67-6) reports a [clusterId](#page-67-7) and the API FrIf\_GetState expects a FrIf\_ClstIdx, but a network ID is required to report the status to the output bus. The translation of the one to the other can be determined at generation time by following the references from the FrIfClstIdx to the [MirrorNetworkId](#page-101-0) through the ECU configuration via [MirrorComMNetworkHan-](#page-102-2)

**[SWS\_Mirror\_00042]** dThe Bus Mirroring module shall poll the status of each active FlexRay source bus by cyclically calling FrIf\_GetState from the [Mirror\\_Main-](#page-69-3)[Function](#page-69-3). If the returned FrIf\_StatePtr is FRIF\_STATE\_ONLINE, the reported FlexRay source bus state shall be set to online, otherwise to offline. If the bus is online, the Bus Mirroring module shall also call FrIf\_GetPOCStatus for each controller connected to the FlexRay cluster. If the returned Fr\_POCStateType is FR\_POC-STATE\_NORMAL\_ACTIVE for all controllers, the reported source bus state shall be synchronous and normal active; if Fr\_POCStateType is FR\_POCSTATE\_NORMAL\_- PASSIVE for at least one controller, the reported source bus state shall be synchronous but not normal active; if Fr\_POCStateType is in any other state for at least one controller, the reported source bus state shall be neither synchronous nor normal active.c

When mirroring to a FlexRay destination bus, an IP destination bus like Ethernet, or a proprietary network connected as CDD, the Bus Mirroring module applies a protocol to

The first section of this chapter (section [7.4.1\)](#page-29-0) defines how the Bus Mirroring module places the source frames onto a destination frame using the mirroring protocol, and

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

pack several smaller frames into one large frame of the destination bus.

how the queueing is applied before transmitting a destination frames.

*[Mirror\\_00009\)](#page-16-2)*

<span id="page-28-2"></span>[dleRef](#page-89-3).

<span id="page-28-1"></span>[dleRef](#page-102-2).

29 of 117

*[SRS\\_Mirror\\_00009\)](#page-16-2)*

*[\(SRS\\_Mirror\\_00008,](#page-14-1) [SRS\\_Mirror\\_00009\)](#page-16-2)*

<span id="page-28-0"></span>**7.4 Mirroring to FlexRay, IP, and CDD**

The second section (section [7.4.2\)](#page-32-0) shows the exact layout of the protocol and the

This section describes how to handle the mirroring protocol, which is defined in section

<span id="page-29-2"></span>**[SWS\_Mirror\_00043]** dWhen the Bus Mirroring module is initialized or when [Mir](#page-62-2)[ror\\_SwitchDestNetwork](#page-62-2) is called to activate a FlexRay ([MirrorDestNetwork-](#page-107-1)[FlexRay](#page-107-1)), IP ([MirrorDestNetworkIp](#page-109-1)), or proprietary ([MirrorDestNetworkCdd](#page-110-1)) destination bus, the Bus Mirroring module shall activate a new destination frame buffer

<span id="page-29-3"></span>**[SWS\_Mirror\_00044]** dWhen the first data item is added to an empty destination frame buffer (as described in [\[SWS\\_Mirror\\_00045\]](#page-29-4), [\[SWS\\_Mirror\\_00046\]](#page-29-5), or [\[SWS\\_Mirror\\_00047\]](#page-30-1)) the Bus Mirroring module shall first write the header to the buffer

The [ProtocolVersion](#page-33-4) field shall be set to 1, the [SequenceNumber](#page-34-10) to the incremented [SequenceNumber](#page-34-10) of the last destination frame, the [HeaderTimestamp](#page-34-11) shall be filled with the information returned by StbM\_GetCurrentTime, and the [DataL-](#page-34-12)

If the optional configuration parameter [MirrorDestTransmissionDeadline](#page-109-2) is configured, the Bus Mirroring module shall start the transmission timeout timer.c*[\(SRS\\_Mir-](#page-14-1)*

**[SWS\_Mirror\_00045]** dWhen a source frame has been received as described in [\[SWS\\_Mirror\\_00021\]](#page-23-2), [\[SWS\\_Mirror\\_00029\]](#page-25-2), or [\[SWS\\_Mirror\\_00038\]](#page-27-2), the Bus Mirroring module shall create a new data item and place it as at the end of the currently active destination frame buffer in the layout defined by [\[SWS\\_Mirror\\_00064\]](#page-35-3), and it shall add

The [Timestamp](#page-35-2) field of the new data item shall be set to the difference between the time stamp contained in the header and the current time acquired using StbM\_- GetCurrentTime expressed in multiples of 10 µs, the [FrameIDAvailable](#page-36-13) and [PayloadAvailable](#page-36-14) bits shall be set to 1, and the fields [NetworkType](#page-36-15), [NetworkID](#page-37-8), [FrameID](#page-41-3), [PayloadLength](#page-43-8), and [Payload](#page-43-9) shall be set according to the received

If the reported source bus state changed since the last transmission of a source frame, the [NetworkStateAvailable](#page-36-16) bit shall be set to 1 and the [NetworkState](#page-37-9) field to the reported source bus state. Otherwise, the [NetworkStateAvailable](#page-36-16) bit shall be

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-29-5"></span>set to 0 and the [NetworkState](#page-37-9) field shall be omitted.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

meaning and usage of the fields in the protocol.

and reset the [SequenceNumber](#page-34-10) to 0.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

the size of the new data item to the header field [DataLength](#page-34-12).

in the layout defined by [\[SWS\\_Mirror\\_00055\]](#page-33-2).

[ength](#page-34-12) field shall be set to 0.

<span id="page-29-4"></span>*[ror\\_00008\)](#page-14-1)*

source frame.

30 of 117

<span id="page-29-0"></span>**7.4.1 Handling of Destination Frames**

[7.4.2.](#page-32-0)

<span id="page-29-1"></span>**7.4.1.1 Creation**

**[SWS\_Mirror\_00046]** dWhen a new FlexRay transmission conflict was reported as described in [\[SWS\\_Mirror\\_00041\]](#page-27-5), the Bus Mirroring module shall create a new data item and place it at the end of the currently active destination frame buffer in the layout defined by [\[SWS\\_Mirror\\_00064\]](#page-35-3), and it shall add the size of the new data item to the

The [Timestamp](#page-35-2) field of the data item shall be set to the difference between the time stamp contained in the header and the current time acquired using StbM\_GetCurrentTime expressed in multiples of 10 µs, the [FrameIDAvailable](#page-36-13) and [Network-](#page-36-16)[StateAvailable](#page-36-16) bits shall be set to 1, and the fields [NetworkType](#page-36-15), [NetworkID](#page-37-8), and [FrameID](#page-41-3) shall be set according to the reported transmission conflict. The [Net-](#page-37-9)

The [PayloadAvailable](#page-36-14) bit shall be set to 0, and the fields [PayloadLength](#page-43-8) and

Each reported FlexRay transmission conflict invalidates a preceding FlexRay frame. The invalidated FlexRay frame could be located in another destination frame than the

**[SWS\_Mirror\_00047]** dWhen the reported source bus state has changed and if no source frame is received from the same source bus within one main function cycle, the Bus Mirroring module shall create a new data item and place it at the end of the currently active destination frame buffer in the layout defined by [\[SWS\\_Mirror\\_00064\]](#page-35-3),

The [Timestamp](#page-35-2) field of the data item shall be set to the difference between the time stamp contained in the header and the current time acquired using StbM\_GetCurrentTime expressed in multiples of 10 µs. The [NetworkStateAvailable](#page-36-16) bit shall be set to 1, the fields [NetworkType](#page-36-15) and [NetworkID](#page-37-8) shall be set according to the reported source bus, and the [NetworkState](#page-37-9) field shall be set to the reported source

Depending on the currently reported source bus state, the [FrameIDAvailable](#page-36-13) shall be set to 1 or 0. In the first case, the [FrameID](#page-41-3) shall be set according to the reported

The [PayloadAvailable](#page-36-14) bit shall be set to 0, and the fields [PayloadLength](#page-43-8) and

Section [7.4.2.2.7](#page-37-1) lists the error codes that can be reported in the [NetworkState](#page-37-9) field

<span id="page-30-2"></span>**[SWS\_Mirror\_00048]** dWhen a data item does not fit in the remaining space of the currently active destination frame buffer, the Bus Mirroring module shall place this buffer in the queue and activate a new destination frame buffer. The data item shall then be

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

source bus, and in the latter case the [FrameID](#page-41-3) shall be omitted.

<span id="page-30-3"></span>placed in the new buffer.c*[\(SRS\\_Mirror\\_00008,](#page-14-1) [SRS\\_Mirror\\_00013\)](#page-17-0)*

[Payload](#page-43-9) shall be omitted.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

and describes the necessity to provide the [FrameID](#page-41-3).

and it shall add the size of the new data item to the header field [DataLength](#page-34-12).

[workState](#page-37-9) field shall be set to the reported source bus state.

[Payload](#page-43-9) shall be omitted.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

<span id="page-30-1"></span>corresponding transmission conflict.

bus state.

<span id="page-30-0"></span>**7.4.1.2 Queueing**

31 of 117

header field [DataLength](#page-34-12).

**[SWS\_Mirror\_00049]** dWhen the relative time stamp of a data item exceeds 655.35 ms, the Bus Mirroring module shall place the currently active destination frame buffer in the queue and activate a new destination frame buffer. The data item shall then be placed

<span id="page-31-1"></span>**[SWS\_Mirror\_00050]** dIf the optional configuration parameter [MirrorDestTrans](#page-109-2)[missionDeadline](#page-109-2) is configured and the transmission timeout expires, the Bus Mirroring module shall place the currently active destination frame buffer in the queue and

The size of the queue for the serialized destination frames is determined by the configuration parameter [MirrorDestQueueSize](#page-109-3), the size of the queue elements by the

<span id="page-31-4"></span>**[SWS\_Mirror\_00113]** dIf a destination frame cannot be placed in the queue because the queue is already full, the Bus Mirroring module shall drop that destination frame, report the runtime error [MIRROR\\_E\\_QUEUE\\_OVERRUN](#page-50-9), and shall set (to 1) the Frames Lost bit of the [NetworkState](#page-37-9) of the next data item created in the currently active

<span id="page-31-2"></span>**[SWS\_Mirror\_00051]** dTo initiate the transmission of a queued serialized destination frame, the Bus Mirroring module shall call PduR\_MirrorTransmit with PduInfoPtr->MetaDataPtr set to the NULL\_PTR and PduInfoPtr->SduLength set to the actually written part of the destination frame. If [MirrorDestPduUsesTrigger-](#page-113-1)[Transmit](#page-113-1) is enabled, PduInfoPtr->SduDataPtr shall be set to the NULL\_PTR, otherwise to the used part of the queued destination frame.c*[\(SRS\\_Mirror\\_00013\)](#page-17-0)*

A NULL\_PTR for PduInfoPtr->SduDataPtr ensures that the destination bus interface module (FrIf, SoAd, or a CDD) fetches the destination frame using [Mirror\\_-](#page-68-2)

**[SWS\_Mirror\_00150]** dIf the PduR\_MirrorTransmit returns E\_NOT\_OK, the Bus Mirroring module shall immediately remove the destination frame from the queue, shall report the runtime error [MIRROR\\_E\\_TRANSMIT\\_FAILED](#page-50-10), and shall set (to 1) the Frames Lost bit of the [NetworkState](#page-37-9) of the next data item created in the currently

<span id="page-31-3"></span>**[SWS\_Mirror\_00053]** dThe Bus Mirroring module shall initiate the transmission of queued serialized destination frames from the [Mirror\\_MainFunction](#page-69-3) and from the

To enable a suitable throughput on a FlexRay destination bus, the [MirrorDestNet-](#page-107-1)

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

This ensures that queued destination frames are transmitted as fast as possible.

active a new destination frame buffer.c*[\(SRS\\_Mirror\\_00008,](#page-14-1) [SRS\\_Mirror\\_00013\)](#page-17-0)*

in the new buffer.c*[\(SRS\\_Mirror\\_00008,](#page-14-1) [SRS\\_Mirror\\_00013\)](#page-17-0)*

PduLength of the Pdu referenced by [MirrorDestPduRef](#page-113-0).

destination frame buffer.c*[\(SRS\\_Mirror\\_00013\)](#page-17-0)*

active destination frame buffer.c*[\(SRS\\_Mirror\\_00013\)](#page-17-0)*

[Mirror\\_TxConfirmation](#page-68-3) callback.c*[\(SRS\\_Mirror\\_00013\)](#page-17-0)*

<span id="page-31-6"></span>[workFlexRay](#page-107-1) may contain a set of [MirrorDestPdu](#page-112-1)s.

<span id="page-31-0"></span>**7.4.1.3 Transmission**

<span id="page-31-5"></span>[TriggerTransmit](#page-68-2).

32 of 117

**[SWS\_Mirror\_00160]** dIf a set of [MirrorDestPdu](#page-112-1)s is configured for a [MirrorDest-](#page-107-1)[NetworkFlexRay](#page-107-1), the Bus Mirroring module shall use the PDUs of this set in arbitrary

The [SequenceNumber](#page-34-10) together with the [Timestamp](#page-35-2) of the data items will ensure that

**[SWS\_Mirror\_00052]** dIn case the active destination channel is [MirrorDestNet](#page-109-1)[workIp](#page-109-1) or [MirrorDestNetworkCdd](#page-110-1), the Bus Mirroring module shall not transmit the next serialized destination frame before the previous destination frame has been

<span id="page-32-6"></span>**[SWS\_Mirror\_00161]** dIn case the active destination channel is [MirrorDestNet](#page-107-1)[workFlexRay](#page-107-1), the Bus Mirroring module shall not transmit the next serialized destination frame using the same [MirrorDestPdu](#page-112-1) before the previous transmission of that [MirrorDestPdu](#page-112-1) has been confirmed by a call to [Mirror\\_TxConfirmation](#page-68-3).c

**[SWS\_Mirror\_00054]** dWhen [Mirror\\_TriggerTransmit](#page-68-2) is called for a serialized destination frame, the Mirror module shall copy the used part of the queued destination frame to [PduInfoPtr-](#page-69-4)>SduDataPtr and update [PduInfoPtr-](#page-69-4)>SduLength

<span id="page-32-3"></span>**[SWS\_Mirror\_00151]** dIf the [PduInfoPtr-](#page-69-4)>SduLength provided by [Mirror\\_-](#page-68-2) [TriggerTransmit](#page-68-2) is too small for the currently transmitted serialized destination frame, the Bus Mirroring module shall remove the destination frame from the queue, shall report the runtime error [MIRROR\\_E\\_TRANSMIT\\_FAILED](#page-50-10), shall set (to 1) the Frames Lost bit of the [NetworkState](#page-37-9) of the next data item created in the currently active serialized destination frame buffer, and shall return E\_NOT\_OK to stop this trans-

<span id="page-32-4"></span>**[SWS\_Mirror\_00152]** dWhen [Mirror\\_TxConfirmation](#page-68-3) is called to report the successful or failed transmission of a serialized destination frame, the Bus Mirroring mod-

<span id="page-32-5"></span>**[SWS\_Mirror\_00153]** dIf the [Mirror\\_TxConfirmation](#page-68-3) reports the failed transmission of a serialized destination frame ([result](#page-68-4) is E\_NOT\_OK), the Bus Mirroring module shall report the runtime error [MIRROR\\_E\\_TRANSMIT\\_FAILED](#page-50-10), and shall set (to 1) the Frames Lost bit of the [NetworkState](#page-37-9) of the next data item created in the currently

The protocol that is applied by the Bus Mirroring module for IP, FlexRay, and proprietary destination buses is shown in [Figure](#page-33-5) [7.2,](#page-33-5) in this example for an Ethernet destination

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

ule shall remove the destination frame from the queue.c*[\(SRS\\_Mirror\\_00013\)](#page-17-0)*

active destination frame buffer.c*[\(SRS\\_Mirror\\_00013\)](#page-17-0)*

confirmed by a call to [Mirror\\_TxConfirmation](#page-68-3).c*[\(SRS\\_Mirror\\_00013\)](#page-17-0)*

order.c*[\(SRS\\_Mirror\\_00013\)](#page-17-0)*

<span id="page-32-2"></span>*[\(SRS\\_Mirror\\_00013\)](#page-17-0)*

accordingly.c*[\(SRS\\_Mirror\\_00013\)](#page-17-0)*

mission.c*[\(SRS\\_Mirror\\_00013\)](#page-17-0)*

<span id="page-32-0"></span>**7.4.2 Mirroring Protocol**

bus.

33 of 117

<span id="page-32-1"></span>a tester can sort them correctly.

<span id="page-33-5"></span>**Figure 7.2: Bus Mirroring Serialization Protocol**

The protocol consists of a header (see section [7.4.2.1\)](#page-33-0) followed by several data items

In the tables and descriptions of this section, the byte numbers increase in the same sequence as the bytes are transmitted on the destination bus, starting from 0. The bit numbers decrease, the most significant bit of a byte being bit 7 and the least significant

<span id="page-33-6"></span>**Figure 7.3: Bus Mirroring Protocol Header**

<span id="page-33-2"></span>**[SWS\_Mirror\_00055]** dThe header of a Bus Mirroring destination frame shall contain

The fields of the header are described in detail in the following subsections.

<span id="page-33-3"></span>**[SWS\_Mirror\_00056]** dThe [ProtocolVersion](#page-33-4) shall indicate the layout of the header and the data items. The layout currently defined in this section is identified by [Proto](#page-33-4)[colVersion](#page-33-4) 1. The range [2 . . 127] is reserved for future extensions of the AUTOSAR

<span id="page-33-4"></span>— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

Every destination frame starts with a header, which is shown in [Figure](#page-33-6) [7.3.](#page-33-6)

(see section [7.4.2.2\)](#page-35-0).

<span id="page-33-0"></span>**7.4.2.1 Header Layout**

the following fields in this order:

1. [ProtocolVersion](#page-33-4)

2. [SequenceNumber](#page-34-10)

3. [HeaderTimestamp](#page-34-11)

<span id="page-33-1"></span>**7.4.2.1.1 ProtocolVersion**

4. [DataLength](#page-34-12)

c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

34 of 117

bit 0.

defined protocol, the range [128 . . 255] is available for customer specific protocols.c

The protocol version allows the tester tool to interpret the protocol correctly, and to

<span id="page-34-3"></span>**[SWS\_Mirror\_00057]** dThe width of the [ProtocolVersion](#page-33-4) field shall be 8 bits.c

<span id="page-34-4"></span>**[SWS\_Mirror\_00058]** dThe [SequenceNumber](#page-34-10) shall increase with each transmission of a destination frame. After initialization or after switching the destination bus with

<span id="page-34-5"></span>**[SWS\_Mirror\_00059]** dThe width of the [SequenceNumber](#page-34-10) field shall be 8 bits.c

This means that the [SequenceNumber](#page-34-10) will wrap around to 0 after it reached 255. A

<span id="page-34-6"></span>**[SWS\_Mirror\_00060]** dThe [HeaderTimestamp](#page-34-11) shall reflect the time when collection of data items into the destination frame started. This time shall be given as the absolute number of seconds and nanoseconds since January 1st of 1970.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

<span id="page-34-7"></span>**[SWS\_Mirror\_00061]** dThe width of the [HeaderTimestamp](#page-34-11) field shall be 10 bytes, the layout is shown in [Table](#page-34-13) [7.1.](#page-34-13) The elements of the the [HeaderTimestamp](#page-34-11) field

<span id="page-34-11"></span>**HeaderTimestamp**

<span id="page-34-12"></span>**Table 7.1: Layout of [HeaderTimestamp](#page-34-11)**

<span id="page-34-8"></span>**[SWS\_Mirror\_00062]** dThe [DataLength](#page-34-12) shall give the number of bytes following the header. It is the sum of the length of all data items in the destination frame.c*[\(SRS\\_-](#page-14-1)*

— AUTOSAR CONFIDENTIAL —

**Byte 5**

Seconds (48 bits, MSB first) Nanoseconds (32 bits, MSB first)

**Byte 6**

**Byte 7**

Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Byte 8**

**Byte 9**

[Mirror\\_SwitchDestNetwork](#page-62-2), it shall start from 0.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

tester has to cope with this behavior and still sort the frames correctly.

shall be encoded in network byte order (MSB first).c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

**Byte 4**

**Byte 3**

The sequence number allows the tester tool to identify lost destination frames.

*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

<span id="page-34-13"></span>**Byte 0**

<span id="page-34-10"></span><span id="page-34-0"></span>**7.4.2.1.2 SequenceNumber**

<span id="page-34-1"></span>**7.4.2.1.3 HeaderTimestamp**

**Byte 1**

<span id="page-34-2"></span>**7.4.2.1.4 DataLength**

<span id="page-34-9"></span>*[Mirror\\_00008\)](#page-14-1)*

35 of 117

**Byte 2**

enable different layouts of the protocol.

**[SWS\_Mirror\_00063]** dThe width of the [DataLength](#page-34-12) field shall be 16 bits. It shall be

<span id="page-35-5"></span>**Figure 7.4: Bus Mirroring Protocol Data Item**

<span id="page-35-3"></span>**[SWS\_Mirror\_00064]** dData items of a Bus Mirroring destination frame shall contain

The fields of the data item are described in detail in the following subsections.

<span id="page-35-4"></span>**[SWS\_Mirror\_00065]** dThe [Timestamp](#page-35-2) shall reflect the temporal offset of the source frame reception from the [HeaderTimestamp](#page-34-11), i.e. the time that passed since collection

<span id="page-35-2"></span>— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

encoded in network byte order (MSB first).c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

Every source frame is placed in a data item, which is shown in [Figure](#page-35-5) [7.4.](#page-35-5)

<span id="page-35-0"></span>**7.4.2.2 Data Item Layout**

the following fields in this order:

3. [FrameIDAvailable](#page-36-13)

4. [PayloadAvailable](#page-36-14)

7. [NetworkState](#page-37-9) (optional)

9. [PayloadLength](#page-43-8) (optional)

8. [FrameID](#page-41-3) (optional)

10. [Payload](#page-43-9) (optional)

c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

<span id="page-35-1"></span>**7.4.2.2.1 Timestamp**

36 of 117

5. [NetworkType](#page-36-15)

6. [NetworkID](#page-37-8)

2. [NetworkStateAvailable](#page-36-16)

1. [Timestamp](#page-35-2)

of data items into the destination frame started. It shall be given in multiples of 10 µs.c

**[SWS\_Mirror\_00066]** dThe width of the [Timestamp](#page-35-2) field shall be 16 bits. It shall be

<span id="page-36-5"></span>**[SWS\_Mirror\_00067]** dThe [NetworkStateAvailable](#page-36-16) shall indicate whether the field [NetworkState](#page-37-9) is present in the data item. If [NetworkStateAvailable](#page-36-16) is 1, that field shall be present. If it is 0, that field shall be omitted.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

<span id="page-36-6"></span>**[SWS\_Mirror\_00068]** dThe width of the [NetworkStateAvailable](#page-36-16) field shall be 1

<span id="page-36-7"></span>**[SWS\_Mirror\_00069]** dThe [FrameIDAvailable](#page-36-13) shall indicate whether the field [FrameID](#page-41-3) is present in the data item. If [FrameIDAvailable](#page-36-13) is 1, that field shall

<span id="page-36-8"></span>**[SWS\_Mirror\_00070]** dThe width of the [FrameIDAvailable](#page-36-13) field shall be 1 bit.c

<span id="page-36-9"></span>**[SWS\_Mirror\_00071]** dThe [PayloadAvailable](#page-36-14) shall indicate whether the fields [PayloadLength](#page-43-8) and [Payload](#page-43-9) are present in the data item. If [PayloadAvailable](#page-36-14) is 1, these fields shall be present. If it is 0, these fields shall be omitted.c*[\(SRS\\_Mirror\\_-](#page-14-1)*

<span id="page-36-10"></span>**[SWS\_Mirror\_00072]** dThe width of the [PayloadAvailable](#page-36-14) field shall be 1 bit.c

<span id="page-36-11"></span>**[SWS\_Mirror\_00073]** dThe [NetworkType](#page-36-15) shall indicate the type of the source bus.c

<span id="page-36-12"></span>**[SWS\_Mirror\_00074]** dThe width of the [NetworkType](#page-36-15) field shall be 5 bits, the possible values are shown in [Table](#page-37-10) [7.2.](#page-37-10) The range [5 . . 15] is reserved for future extensions of the AUTOSAR defined protocol, the range [16 . . 31] is available for customer specific

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

be present. If it is 0, that field shall be omitted.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

encoded in network byte order (MSB first).c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

<span id="page-36-4"></span>*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

bit.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

<span id="page-36-15"></span><span id="page-36-3"></span>**7.4.2.2.5 NetworkType**

bus types.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

*[00008\)](#page-14-1)*

37 of 117

<span id="page-36-13"></span><span id="page-36-1"></span>**7.4.2.2.3 FrameIDAvailable**

<span id="page-36-14"></span><span id="page-36-2"></span>**7.4.2.2.4 PayloadAvailable**

<span id="page-36-16"></span><span id="page-36-0"></span>**7.4.2.2.2 NetworkStateAvailable**

<span id="page-37-10"></span>*Invalid* 0 **Network Type Numeri-**

CAN 1 LIN 2 FlexRay 3 Ethernet 4 **Table 7.2: Values of [NetworkType](#page-36-15)**

<span id="page-37-2"></span>**[SWS\_Mirror\_00075]** dThe [NetworkID](#page-37-8) shall identify a bus of a certain [NetworkType](#page-36-15) uniquely, i.e. the same [NetworkID](#page-37-8) can appear on different [NetworkTypes](#page-36-15), but not

<span id="page-37-3"></span>**[SWS\_Mirror\_00076]** dThe width of the [NetworkID](#page-37-8) field shall be 8 bits.c*[\(SRS\\_Mir-](#page-14-1)*

<span id="page-37-4"></span>**[SWS\_Mirror\_00077]** dThe [NetworkState](#page-37-9) shall provide information about the source bus state. It shall only be present when the source bus state has changed since the last time it was reported, the presence shall be indicated by [Network-](#page-36-16)

<span id="page-37-5"></span>**[SWS\_Mirror\_00078]** dThe width of the [NetworkState](#page-37-9) field shall be 8 bits, the layout is bus specific and is defined separately for each bus as [NetworkStateCAN](#page-38-7),

**[SWS\_Mirror\_00079]** dBit 7 (the most significant bit) of the [NetworkState](#page-37-9) shall always contain the Frames Lost state. This is a sporadic error that is not related to the source frame that is reported in the same data item, but shall not be reported in a separate data item. The Frames Lost state shall be set once to 1 after one or more source frames that passed the filters were lost because the queue of the destination bus was full or the transmission failed. Afterwards it shall be set to 0 again.c*[\(SRS\\_Mir-](#page-14-1)*

**[SWS\_Mirror\_00080]** dBit 6 of the [NetworkState](#page-37-9) shall always contain the Bus Online state. This is a continuous state that is not related to the source frame that is reported in the same data item, and may also be reported in a data item where the [FrameIDA](#page-36-13)[vailable](#page-36-13) and [PayloadAvailable](#page-36-14) fields are set to 0. The Bus Online state shall be set to 1 when the source bus is online, i.e. when both the controller and the transceiver

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

are able to communicate. Otherwise it shall be set to 0.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

<span id="page-37-6"></span>[NetworkStateLIN](#page-38-8), and [NetworkStateFlexRay](#page-39-6).c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

<span id="page-37-8"></span><span id="page-37-0"></span>**7.4.2.2.6 NetworkID**

<span id="page-37-9"></span><span id="page-37-1"></span>**7.4.2.2.7 NetworkState**

*[ror\\_00008\)](#page-14-1)*

<span id="page-37-7"></span>*[ror\\_00008\)](#page-14-1)*

38 of 117

on the same [NetworkType](#page-36-15).c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

[StateAvailable](#page-36-16).c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

**cal**

<span id="page-38-0"></span>**7.4.2.2.7.1 NetworkStateCAN**

Bus Online

to 0.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

Frames Lost

39 of 117

<span id="page-38-1"></span>**7.4.2.2.7.2 NetworkStateLIN**

Bus Online

<span id="page-38-6"></span>They shall always be set to 0.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

Frames Lost

<span id="page-38-9"></span>The layout of the [NetworkState](#page-37-9) for a CAN bus is shown in [Table](#page-38-9) [7.3.](#page-38-9)

Error-Passive

[vailable](#page-36-13) and [PayloadAvailable](#page-36-14) fields are set to 0.

[able](#page-36-13) and [PayloadAvailable](#page-36-14) fields are set to 0.

**NetworkState Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

**Table 7.3: Layout of CAN [NetworkState](#page-37-9)**

<span id="page-38-2"></span>**[SWS\_Mirror\_00081]** dBit 5 of the [NetworkStateCAN](#page-38-7) shall contain the Error-Passive state. This is a continuous state that is not related to the source frame that is reported in the same data item, and may also be reported in a data item where the [FrameIDA-](#page-36-13)

The Error-Passive state shall be set to 1 when the CAN controller is in the Error-Passive state, and to 0 when it is in the Error-Active or Bus-Off state.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

<span id="page-38-3"></span>**[SWS\_Mirror\_00082]** dBit 4 of the [NetworkStateCAN](#page-38-7) shall contain the Bus-Off state. This is a continuous state that is not related to the source frame that is reported in the same data item, and may also be reported in a data item where the [FrameIDAvail-](#page-36-13)

The Bus-Off state shall be set to 1 when the CAN controller is in the Bus-Off state, and

<span id="page-38-4"></span>**[SWS\_Mirror\_00083]** dBits 3 – 0 of the [NetworkStateCAN](#page-38-7) shall contain the Tx error counter of the can controller divided by 8. This is a continuous state that is not related to the source frame that is reported in the same data item, and may also be reported in a data item where the [FrameIDAvailable](#page-36-13) and [PayloadAvailable](#page-36-14) fields are set

<span id="page-38-10"></span>**NetworkState Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

Tx Error

**Table 7.4: Layout of LIN [NetworkState](#page-37-9)**

<span id="page-38-5"></span>**[SWS\_Mirror\_00084]** dBits 5 and 4 of the [NetworkStateLIN](#page-38-8) are currently reserved.

— AUTOSAR CONFIDENTIAL —

Tx Error Rx Error Rx No

Document ID 873: AUTOSAR\_SWS\_BusMirroring

Response

to 0 when it is in the Error-Active or Error-Passive state.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

The layout of the [NetworkState](#page-37-9) for a LIN bus is shown in [Table](#page-38-10) [7.4.](#page-38-10)

<span id="page-38-8"></span>*reserved* Header

<span id="page-38-7"></span>Bus-Off Tx error counter, divided by 8

**[SWS\_Mirror\_00085]** dBit 3 of the [NetworkStateLIN](#page-38-8) shall contain the Header Tx Error state. This is an error that is related to the source frame that is reported in the

The Header Tx Error state shall be set to 1 when the LIN controller detected an error during transmission of a LIN header. Otherwise it shall be set to 0.c*[\(SRS\\_Mirror\\_-](#page-14-1)*

<span id="page-39-1"></span>**[SWS\_Mirror\_00086]** dBit 2 of the [NetworkStateLIN](#page-38-8) shall contain the Tx Error state. This is an error that is related to the source frame that is reported in the same data item.

The Tx Error state shall be set to 1 when the LIN controller detected an error during

<span id="page-39-2"></span>**[SWS\_Mirror\_00087]** dBit 1 of the [NetworkStateLIN](#page-38-8) shall contain the Rx Error state. This is an error that is related to the source frame that is reported in the same

The Rx Error state shall be set to 1 when the LIN controller detected an error during

<span id="page-39-3"></span>**[SWS\_Mirror\_00088]** dBit 0 of the [NetworkStateLIN](#page-38-8) shall contain the Header Rx No Response state. This is an error that is related to the source frame that is reported

The Rx No Response state shall be set to 1 when the LIN controller did not receive the expected LIN frame after transmission of a LIN header. Otherwise it shall be set to 0.c

<span id="page-39-7"></span>**NetworkState Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

**Table 7.5: Layout of FlexRay [NetworkState](#page-37-9)**

<span id="page-39-4"></span>**[SWS\_Mirror\_00089]** dBit 5 of the [NetworkStateFlexRay](#page-39-6) shall contain the Bus Synchronous state. This is a continuous state that is not related to the source frame that is reported in the same data item, and may also be reported in a data item where

The Bus Synchronous state shall be set to 1 when all FlexRay controllers connected to that bus are synchronous to the network time. Otherwise it shall be set to 0.c*[\(SRS\\_-](#page-14-1)*

— AUTOSAR CONFIDENTIAL —

Syntax Error

Content Error

Boundary Violation

Document ID 873: AUTOSAR\_SWS\_BusMirroring

Tx Conflict

transmission of a LIN frame. Otherwise it shall be set to 0.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

reception of a LIN frame. Otherwise it shall be set to 0.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

The layout of the [NetworkState](#page-37-9) for a FlexRay bus is shown in [Table](#page-39-7) [7.5.](#page-39-7)

<span id="page-39-6"></span>Normal Active

the [FrameIDAvailable](#page-36-13) and [PayloadAvailable](#page-36-14) fields are set to 0.

same data item.

*[00008\)](#page-14-1)*

data item.

in the same data item.

*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

Frames Lost

<span id="page-39-5"></span>*[Mirror\\_00008\)](#page-14-1)*

40 of 117

<span id="page-39-0"></span>**7.4.2.2.7.3 NetworkStateFlexRay**

Bus Online Bus Synchronous

**[SWS\_Mirror\_00090]** dBit 4 of the [NetworkStateFlexRay](#page-39-6) shall contain the Normal Active state. This is a continuous state that is not related to the source frame that is reported in the same data item, and may also be reported in a data item where the

The Normal Active state shall be set to 1 when all FlexRay controllers connected to that bus are synchronous and in the normal active state. Otherwise it shall be set to

**[SWS\_Mirror\_00091]** dBit 3 of the [NetworkStateFlexRay](#page-39-6) shall contain the Syntax Error state. This is an aggregated error flag of the FlexRay channels that is related to the channel assignment of the [FrameID](#page-41-3), but not to a source frame and its [FrameID](#page-41-3) that is reported in the same data item. It may also be reported in a data item where the [PayloadAvailable](#page-36-14) field is set to 0 and the [FrameIDAvailable](#page-36-13) is set to 1 with the

The Syntax Error state shall be set to 1 once after a FlexRay controller detected a

<span id="page-40-1"></span>**[SWS\_Mirror\_00092]** dBit 2 of the [NetworkStateFlexRay](#page-39-6) shall contain the Content Error state. This is an aggregated error flag of the FlexRay channels that is related to the channel assignment of the [FrameID](#page-41-3), but not to a source frame and its [FrameID](#page-41-3) that is reported in the same data item. It may also be reported in a data item where the [PayloadAvailable](#page-36-14) field is set to 0 and the [FrameIDAvailable](#page-36-13) is set to 1 with the

The Content Error state shall be set to 1 once after a FlexRay controller detected a

**[SWS\_Mirror\_00093]** dBit 1 of the [NetworkStateFlexRay](#page-39-6) shall contain the Boundary Violation state. This is an aggregated error flag of the FlexRay channels that is related to the channel assignment of the [FrameID](#page-41-3), but not to a source frame and its [FrameID](#page-41-3) that is reported in the same data item. It may also be reported in a data item where the [PayloadAvailable](#page-36-14) field is set to 0 and the [FrameIDAvailable](#page-36-13) is set to

The Boundary Violation state shall be set to 1 once after a FlexRay controller detected

<span id="page-40-3"></span>**[SWS\_Mirror\_00094]** dBit 0 of the [NetworkStateFlexRay](#page-39-6) shall contain the Tx Conflict state. This is an error that is related to the previous source frame that was reported with the same [FrameID](#page-41-3) and is always reported in a data item where the [FrameIDA-](#page-36-13)

The Tx Conflict state shall be set to 1 when a FlexRay controller detected a transmis-

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

a boundary violation. Otherwise it shall be set to 0.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

[vailable](#page-36-13) field is set to 1 and the [PayloadAvailable](#page-36-14) field is set to 0.

sion conflict. Otherwise it shall be set to 0.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

[FrameIDAvailable](#page-36-13) and [PayloadAvailable](#page-36-14) fields are set to 0.

syntax error. Otherwise it shall be set to 0.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

<span id="page-40-2"></span>content error. Otherwise it shall be set to 0.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

<span id="page-40-0"></span>0.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

slot valid flag of the [FrameID](#page-41-3) set to 0.

slot valid flag of the [FrameID](#page-41-3) set to 0.

41 of 117

1 with the slot valid flag of the [FrameID](#page-41-3) set to 0.

**Byte 1 Byte 2 Byte 3**

CAN ID (Bits 15 .. 8)

Document ID 873: AUTOSAR\_SWS\_BusMirroring

CAN ID (Bits 7 .. 0)

<span id="page-41-4"></span>**[SWS\_Mirror\_00095]** dThe [FrameID](#page-41-3) shall provide the identification of the source frame. This identification shall be unique for one source bus identified by [Network-](#page-36-15)[Type](#page-36-15) and [NetworkID](#page-37-8). The [FrameID](#page-41-3) may be omitted when reporting a source bus state change, the presence shall be indicated by [FrameIDAvailable](#page-36-13).c*[\(SRS\\_Mir-](#page-14-1)*

**[SWS\_Mirror\_00096]** dThe width and layout of the [FrameID](#page-41-3) field is bus specific and is defined separately for each bus as [FrameIDCAN](#page-41-11), [FrameIDLIN](#page-41-12), and [FrameID-](#page-42-8)

<span id="page-41-11"></span>**FrameID**

**Table 7.6: Layout of CAN [FrameID](#page-41-3)**

The layout of the [FrameIDCAN](#page-41-11) corresponds to the Can\_IdType provided by [Mir-](#page-65-2)

**[SWS\_Mirror\_00097]** dThe width of the [FrameIDCAN](#page-41-11) field shall be 4 bytes.c*[\(SRS\\_-](#page-14-1)*

<span id="page-41-7"></span>**[SWS\_Mirror\_00098]** dBit 7 of Byte 0 of the [FrameIDCAN](#page-41-11) shall be set to 1 for an

<span id="page-41-8"></span>**[SWS\_Mirror\_00099]** dBit 6 of Byte 0 of the [FrameIDCAN](#page-41-11) shall be set to 1 for a CAN-

<span id="page-41-9"></span>**[SWS\_Mirror\_00100]** dBit 5 of Byte 0 of the [FrameIDCAN](#page-41-11) is currently reserved. It shall

<span id="page-41-10"></span>**[SWS\_Mirror\_00101]** dBits 4 – 0 of Byte 0 and Bytes 1 – 3 of the [FrameIDCAN](#page-41-11) shall contain the CAN ID of the reported CAN frame in network byte order (MSB first).c

<span id="page-41-12"></span>— AUTOSAR CONFIDENTIAL —

Extended CAN ID and to 0 for a Standard CAN ID.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

FD frame and to 0 for a CAN 2.0 frame.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

The layout of the [FrameID](#page-41-3) for a LIN bus is shown in [Table](#page-42-9) [7.7.](#page-42-9)

CAN ID (Bits 23 .. 16)

The layout of the [FrameID](#page-41-3) for a CAN bus is shown in [Table](#page-41-13) [7.6.](#page-41-13)

(Bits 28 .. 24)

*res.* CAN ID

<span id="page-41-3"></span><span id="page-41-0"></span>**7.4.2.2.8 FrameID**

[FlexRay](#page-42-8).c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

<span id="page-41-13"></span>**Byte 0 Bit 7 Bit 6 Bit 5 Bits 4 .. 0**

always be set 0.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

<span id="page-41-1"></span>**7.4.2.2.8.1 FrameIDCAN**

FD/ 2.0

<span id="page-41-6"></span>[ror\\_ReportCanFrame](#page-65-2).

*[Mirror\\_00008\)](#page-14-1)*

*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

42 of 117

<span id="page-41-2"></span>**7.4.2.2.8.2 FrameIDLIN**

<span id="page-41-5"></span>*[ror\\_00008\)](#page-14-1)*

Ext.ID/ Std.ID

**Byte 1 Byte 2**

Cycle

Slot ID (Bits 7 .. 0)

Document ID 873: AUTOSAR\_SWS\_BusMirroring

**FrameID Byte 0** LIN PID **Table 7.7: Layout of LIN [FrameID](#page-41-3)**

<span id="page-42-9"></span><span id="page-42-1"></span>**[SWS\_Mirror\_00102]** dThe width of the [FrameIDLIN](#page-41-12) field shall be 1 byte.c*[\(SRS\\_-](#page-14-1)*

**[SWS\_Mirror\_00103]** dByte 0 of the [FrameIDLIN](#page-41-12) shall contain the LIN PID of the

<span id="page-42-8"></span>**FrameID**

**Table 7.8: Layout of FlexRay [FrameID](#page-41-3)**

<span id="page-42-3"></span>**[SWS\_Mirror\_00104]** dThe width of the [FrameIDFlexRay](#page-42-8) field shall be 3 bytes.c

**[SWS\_Mirror\_00105]** dBits 7 – 6 of Byte 0 of the [FrameIDFlexRay](#page-42-8) shall contain the channel assignment of the reported FlexRay frame. Bit 7 shall be set to 1 if the reported FlexRay frame is available on channel B of the FlexRay controller, otherwise it shall be set to 0. Bit 6 shall be set to 1 if the reported FlexRay frame is available on channel A of the FlexRay controller, otherwise it shall be set to 0. A reported FlexRay frame is either assigned exclusively to channel A or B or to both channels.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

This layout of the channel assignment corresponds to the Fr\_ChannelType reported

<span id="page-42-5"></span>**[SWS\_Mirror\_00106]** dBits 5 – 4 of Byte 0 of the [FrameIDFlexRay](#page-42-8) are currently

<span id="page-42-7"></span>**[SWS\_Mirror\_00159]** dBit 3 of Byte 0 of the [FrameIDFlexRay](#page-42-8) shall contain a flag indicating whether the reported slot ID and cycle are valid (flag is 1) or unused (flag is 0). It shall only be set to 0 when an aggregated error of the FlexRay channels is reported independently of a source frame or transmission conflict. Otherwise it shall

— AUTOSAR CONFIDENTIAL —

Slot ID (Bits 10 .. 8)

Valid

<span id="page-42-10"></span>The layout of the [FrameID](#page-41-3) for a FlexRay bus is shown in [Table](#page-42-10) [7.8.](#page-42-10)

**Byte 0 Bit 7 Bit 6 Bit 5 .. 4 Bit 3 Bits 2 .. 0**

reserved. They shall always be set 0.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

*reserved* Slot

<span id="page-42-2"></span>*[Mirror\\_00008\)](#page-14-1)*

Channel B

43 of 117

reported LIN frame.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

<span id="page-42-0"></span>**7.4.2.2.8.3 FrameIDFlexRay**

Channel A

by [Mirror\\_ReportFlexRayFrame](#page-67-1).

<span id="page-42-6"></span>always be set to 1.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

<span id="page-42-4"></span>*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

**[SWS\_Mirror\_00107]** dBits 2 – 0 of Byte 0 and Byte 1 of the [FrameIDFlexRay](#page-42-8) shall contain the slot ID of the reported FlexRay frame in network byte order (MSB first).c

**[SWS\_Mirror\_00108]** dByte 2 of the [FrameIDFlexRay](#page-42-8) shall contain the cycle in

Please note: For received frames and for frames sent in the static segment, the cycle is always reliable. For frames sent in the dynamic segment, the actual cycle cannot be known in advance, because the frame might not be transmitted in the planned cycle.

<span id="page-43-4"></span>**[SWS\_Mirror\_00109]** dThe [PayloadLength](#page-43-8) shall provide the length of the payload of the source frame. It may be omitted when reporting a source bus state change, the

<span id="page-43-5"></span>**[SWS\_Mirror\_00110]** dThe width of the [PayloadLength](#page-43-8) field shall be 8 bits.c*[\(SRS\\_-](#page-14-1)*

<span id="page-43-6"></span>**[SWS\_Mirror\_00111]** dThe [Payload](#page-43-9) shall provide the actual payload of the source frame. It may be omitted when reporting a source bus state change, the presence shall

<span id="page-43-7"></span>**[SWS\_Mirror\_00112]** dThe width of the [Payload](#page-43-9) field shall correspond to the reported source frame. The maximum values are 8 bytes for LIN and CAN 2.0, 64 bytes for

When mirroring to a CAN destination bus, the Bus Mirroring module sends received CAN and LIN frames directly to the destination bus, though possibly with a changed

This chapter defines how the Bus Mirroring module translates CAN IDs and queues the source frames and how it creates and queues status frames before transmitting them

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

CAN ID to avoid conflicts with regular messages on the destination bus.

presence shall be indicated by [PayloadAvailable](#page-36-14).c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

be indicated by [PayloadAvailable](#page-36-14).c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

CAN-FD, and 254 for FlexRay.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

which the reported FlexRay frame was sent or received.c*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

<span id="page-43-3"></span>*[\(SRS\\_Mirror\\_00008\)](#page-14-1)*

<span id="page-43-8"></span><span id="page-43-0"></span>**7.4.2.2.9 PayloadLength**

*[Mirror\\_00008\)](#page-14-1)*

<span id="page-43-9"></span><span id="page-43-1"></span>**7.4.2.2.10 Payload**

<span id="page-43-2"></span>**7.5 Mirroring to CAN**

on the destination bus.

44 of 117

<span id="page-44-0"></span>**7.5.1 Handling of Source Frames**

transmitted on the destination CAN bus.

CanId of that mapping.c*[\(SRS\\_Mirror\\_00015\)](#page-17-1)*

<span id="page-44-2"></span>**7.5.1.1.1 ID Mapping on CAN**

<span id="page-44-3"></span>**7.5.1.1.2 ID Mapping on LIN**

tively.

IDs.

*[Mirror\\_00015\)](#page-17-1)*

*[00015\)](#page-17-1)*

45 of 117

<span id="page-44-1"></span>**7.5.1.1 ID Mapping**

This section describes how to process and transmit the source frames that were received from the CAN and LIN bus as described in sections [7.3.1.2](#page-22-2) and [7.3.2.2,](#page-24-2) respec-

Usually, CAN source frames can be transmitted unchanged on the destination bus,

But sometimes, it is hard to find a consecutive sequence of unused CAN IDs for mapping of the LIN PIDs, or the same CAN ID is also used by frames that are usually

In these cases, certain CAN IDs and LIN PIDs have to be remapped to special CAN

<span id="page-44-4"></span>**[SWS\_Mirror\_00114]** dIf the [canId](#page-65-3) of a CAN source frame matches the Mirror-SourceCanIdMappingSourceCanId of a MirrorSourceCanIdMapping, the destination frame shall be transmitted with the MirrorSourceCanIdMappingDest-

<span id="page-44-5"></span>**[SWS\_Mirror\_00115]** dIf the [canId](#page-65-3) of a CAN source frame masked by the MirrorSourceCanIdRangeMappingSourceCanIdMask of a MirrorSource-CanIdRangeMapping matches the MirrorSourceCanIdRangeMappingSource-CanIdCode of that mapping, the CAN destination frame shall be transmitted with the masked [canId](#page-65-3) added to the MirrorSourceCanIdRangeMappingDestBaseId.c*[\(SRS\\_-](#page-17-1)*

<span id="page-44-6"></span>**[SWS\_Mirror\_00116]** dIf the [canId](#page-65-3) of a CAN source frame matches neither a MirrorSourceCanIdMapping nor a MirrorSourceCanIdRangeMapping, the CAN destination frame shall be transmitted with the original [canId](#page-65-3), i.e. identical CAN ID, ID type (Extended or Standard), and frame type (CAN-FD or CAN 2.0).c*[\(SRS\\_Mirror\\_-](#page-17-1)*

<span id="page-44-7"></span>**[SWS\_Mirror\_00117]** dIf the frame ID extracted from the [pid](#page-66-3) of a LIN source frame matches the [MirrorSourceLinToCanIdMappingLinId](#page-100-2) of a [MirrorSourceLin-](#page-99-2)[ToCanIdMapping](#page-99-2), the CAN destination frame shall be transmitted with the [Mirror-](#page-100-3)

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-44-8"></span>[SourceLinToCanIdMappingCanId](#page-100-3) of that mapping.c*[\(SRS\\_Mirror\\_00015\)](#page-17-1)*

while the PIDs of LIN source frames have to be mapped to a range of CAN ID.

**[SWS\_Mirror\_00118]** dIf the frame ID extracted from the [pid](#page-66-3) of a LIN source frame matches no [MirrorSourceLinToCanIdMapping](#page-99-2), the CAN destination frame shall be transmitted with the LIN frame ID added to the MirrorSourceLinToCanRange-

<span id="page-45-2"></span>**[SWS\_Mirror\_00119]** dThe Bus Mirroring module shall place all CAN destination

The size of the queue for the CAN destination frames is determined by the configuration parameter [MirrorDestQueueSize](#page-106-0), the size of the queue elements by the

**[SWS\_Mirror\_00120]** dIf a destination frame cannot be placed in the queue because the queue is already full, the Bus Mirroring module shall drop that destination frame, report the runtime error [MIRROR\\_E\\_QUEUE\\_OVERRUN](#page-50-9), and set (to 1) the Frames Lost

To be able to transmit arbitrary CAN IDs with arbitrary type (Extended / Standard) in CAN frames of arbitrary type (CAN 2.0 / CAN-FD), the Bus Mirroring module uses a [MirrorDestPdu](#page-112-1) with MetaData and open CanIdMask

**[SWS\_Mirror\_00121]** dTo initiate the transmission of a queued CAN destination frame, the Bus Mirroring module shall call PduR\_MirrorTransmit with PduInfoPtr->MetaDataPtr set to MetaData containing the CAN ID of the destination frame and PduInfoPtr->SduLength set to the length of the destination frame. If [MirrorDestPduUsesTriggerTransmit](#page-113-1) is enabled, PduInfoPtr->SduDataPtr shall be set to the NULL\_PTR, otherwise to the payload of the source frame.c*[\(SRS\\_Mir-](#page-17-0)*

A NULL\_PTR for PduInfoPtr->SduDataPtr ensures that the destination bus interface module (CanIf) fetches the destination frame using [Mirror\\_TriggerTrans-](#page-68-2)

<span id="page-45-6"></span>**[SWS\_Mirror\_00154]** dIf the PduR\_MirrorTransmit returns E\_NOT\_OK, the Bus Mirroring module shall immediately remove the destination frame from the queue, shall report the runtime error [MIRROR\\_E\\_TRANSMIT\\_FAILED](#page-50-10), and shall set (to 1) the Frames Lost bit of the [NetworkState](#page-37-9) of the next status frame.c*[\(SRS\\_Mirror\\_00013\)](#page-17-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

BaseId.c*[\(SRS\\_Mirror\\_00015\)](#page-17-1)*

frames in the queue.c*[\(SRS\\_Mirror\\_00013\)](#page-17-0)*

<span id="page-45-3"></span>PduLength of the Pdu referenced by [MirrorDestPduRef](#page-113-0).

The handling of status frames is defined in section [7.5.2.](#page-46-0)

bit of the [NetworkState](#page-37-9) in the next status frame.c*[\(SRS\\_Mirror\\_00013\)](#page-17-0)*

<span id="page-45-0"></span>**7.5.1.2 Queuing**

<span id="page-45-1"></span>**7.5.1.3 Transmission**

*[ror\\_00013\)](#page-17-0)*

<span id="page-45-5"></span>[mit](#page-68-2).

46 of 117

<span id="page-45-4"></span>(see [\[SWS\\_Mirror\\_CONSTR\\_00001\]](#page-115-3)).

**[SWS\_Mirror\_00155]** dThe Bus Mirroring module shall initiate the transmission of queued CAN destination frames from the [Mirror\\_MainFunction](#page-69-3) and from the [Mir-](#page-68-3)

<span id="page-46-4"></span>**[SWS\_Mirror\_00156]** dThe Bus Mirroring module shall not transmit the next CAN destination frame before the previous destination frame has been confirmed by a call to

<span id="page-46-3"></span>**[SWS\_Mirror\_00122]** dWhen [Mirror\\_TriggerTransmit](#page-68-2) is called for a CAN destination frame, the Mirror module shall copy the payload of the source frame to [PduIn](#page-69-4)[foPtr-](#page-69-4)>SduDataPtr and update [PduInfoPtr-](#page-69-4)>SduLength accordingly.c*[\(SRS\\_-](#page-17-0)*

On the CAN bus, it is not possible that [Mirror\\_TriggerTransmit](#page-68-2) provides a [PduInfoPtr-](#page-69-4)>SduLength that is too small for the destination frame, because the destination frame has by configuration a size of 8 bytes for CAN 2.0 or 64 bytes for CAN-FD, and the CanIf will always provide the hardware buffer size, which is also 8

**[SWS\_Mirror\_00157]** dWhen [Mirror\\_TxConfirmation](#page-68-3) is called to report the successful or failed transmission of a CAN destination frame, the Bus Mirroring module

<span id="page-46-6"></span>**[SWS\_Mirror\_00158]** dIf the [Mirror\\_TxConfirmation](#page-68-3) reports the failed transmission of a CAN destination frame ([result](#page-68-4) is E\_NOT\_OK), the Bus Mirroring module shall report the runtime error [MIRROR\\_E\\_TRANSMIT\\_FAILED](#page-50-10), and shall set (to 1) the Frames Lost bit of the [NetworkState](#page-37-9) of the next status frame.c*[\(SRS\\_Mirror\\_00013\)](#page-17-0)*

<span id="page-46-1"></span>**[SWS\_Mirror\_00123]** dIf [MirrorStatusCanId](#page-106-1) is configured and when one or more source bus states have changed, the Bus Mirroring module shall allocate a new status

<span id="page-46-2"></span>**[SWS\_Mirror\_00124]** dIf [MirrorStatusCanId](#page-106-1) is configured, the Bus Mirroring module shall create a new status item for each source bus where the reported state has changed and place it at the end of the currently active status frame buffer in the layout

The fields [SINetworkType](#page-49-10) and [SINetworkID](#page-49-11) shall be set according to the reported source bus, the [SINetworkState](#page-49-12) field shall be set to the reported source bus state.

Depending on the currently reported source bus state, the [SIFrameIDAvailable](#page-49-13) shall be set to 1 or 0. In the first case, the [SIFrameID](#page-50-11) shall be set according to the

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

frame buffer and write the header in the layout defined by [\[SWS\\_Mirror\\_00127\]](#page-47-4).

The [SHProtocolVersion](#page-48-5) field shall be set to 1.c*[\(SRS\\_Mirror\\_00009\)](#page-16-2)*

shall remove the destination frame from the queue.c*[\(SRS\\_Mirror\\_00013\)](#page-17-0)*

This ensures that queued destination frames are transmitted as fast as possible.

[ror\\_TxConfirmation](#page-68-3) callback.c*[\(SRS\\_Mirror\\_00013\)](#page-17-0)*

[Mirror\\_TxConfirmation](#page-68-3).c*[\(SRS\\_Mirror\\_00013\)](#page-17-0)*

<span id="page-46-5"></span>bytes for CAN 2.0 and 64 bytes for CAN-FD.

<span id="page-46-0"></span>**7.5.2 Creation of Status Frames**

defined by [\[SWS\\_Mirror\\_00129\]](#page-48-3).

47 of 117

*[Mirror\\_00013\)](#page-17-0)*

reported source bus, and in the latter case the [SIFrameID](#page-50-11) shall be omitted.c*[\(SRS\\_-](#page-16-2)*

Section [7.4.2.2.7](#page-37-1) lists the error codes that can be reported in the [SINetworkState](#page-49-12)

<span id="page-47-2"></span>**[SWS\_Mirror\_00125]** dWhen a status item does not fit in the remaining space of the currently active status frame buffer, the Bus Mirroring module shall place this buffer in the queue with the CAN ID configured in [MirrorStatusCanId](#page-106-1) and activate a new

<span id="page-47-3"></span>**[SWS\_Mirror\_00126]** dWhen status items have been written for all source buses where the reported state has changed, the Bus Mirroring module shall place the currently active status frame buffer in the queue with the CAN ID configured in [Mir-](#page-106-1)

The protocol that is applied by the Bus Mirroring module for transmission of status frames on CAN consists of a header (see section [7.5.3.1\)](#page-47-1) followed by several data

In the tables and descriptions of this section, the byte numbers increase in the same sequence as the bytes are transmitted on the destination bus, starting from 0. The bit numbers decrease, the most significant bit of a byte being bit 7 and the least significant

<span id="page-47-5"></span>**Figure 7.5: Status Frame Header**

<span id="page-47-4"></span>**[SWS\_Mirror\_00127]** dThe header of a Bus Mirroring status frame shall contain the

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

Every status frame starts with a header, which is shown in [Figure](#page-47-5) [7.5.](#page-47-5)

field and describes the necessity to provide the [SIFrameID](#page-50-11).

status frame buffer.c*[\(SRS\\_Mirror\\_00009,](#page-16-2) [SRS\\_Mirror\\_00013\)](#page-17-0)*

[rorStatusCanId](#page-106-1).c*[\(SRS\\_Mirror\\_00009,](#page-16-2) [SRS\\_Mirror\\_00013\)](#page-17-0)*

*[Mirror\\_00009\)](#page-16-2)*

<span id="page-47-0"></span>**7.5.3 Status Protocol**

items (see section [7.5.3.2\)](#page-48-1).

<span id="page-47-1"></span>**7.5.3.1 Status Header Layout**

[SHProtocolVersion](#page-48-5).c*[\(SRS\\_Mirror\\_00009\)](#page-16-2)*

bit 0.

48 of 117

<span id="page-48-5"></span><span id="page-48-0"></span>**7.5.3.1.1 SHProtocolVersion**

<span id="page-48-1"></span>**7.5.3.2 Status Item Layout**

following fields in this order:

4. [SINetworkType](#page-49-10)

6. [SINetworkState](#page-49-12)

7. [SIFrameID](#page-50-11) (optional)

always be set to 0.c*[\(SRS\\_Mirror\\_00009\)](#page-16-2)*

5. [SINetworkID](#page-49-11)

c*[\(SRS\\_Mirror\\_00009\)](#page-16-2)*

49 of 117

3. *reserved*

2. [SIFrameIDAvailable](#page-49-13)

1. [SINetworkStateAvailable](#page-49-14)

<span id="page-48-2"></span>**[SWS\_Mirror\_00128]** dThe [SHProtocolVersion](#page-48-5) shall be identical to the [Proto-](#page-33-4)

Every source bus state is placed in a status item, which is shown in [Figure](#page-48-6) [7.6.](#page-48-6)

<span id="page-48-6"></span>**Figure 7.6: Status Frame Item**

<span id="page-48-3"></span>**[SWS\_Mirror\_00129]** dStatus items of a Bus Mirroring status frame shall contain the

<span id="page-48-4"></span>**[SWS\_Mirror\_00132]** dBit 5 of Byte 0 of the status item is currently reserved and shall

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

The fields of the status item are described in detail in the following subsections.

[colVersion](#page-33-4) of a serialized destination frame.c*[\(SRS\\_Mirror\\_00009\)](#page-16-2)*

The [ProtocolVersion](#page-33-4) is defined in section [7.4.2.1.1.](#page-33-1)

<span id="page-49-14"></span><span id="page-49-0"></span>**7.5.3.2.1 SINetworkStateAvailable**

<span id="page-49-13"></span><span id="page-49-1"></span>**7.5.3.2.2 SIFrameIDAvailable**

<span id="page-49-10"></span><span id="page-49-2"></span>**7.5.3.2.3 SINetworkType**

<span id="page-49-11"></span><span id="page-49-3"></span>**7.5.3.2.4 SINetworkID**

<span id="page-49-12"></span><span id="page-49-4"></span>**7.5.3.2.5 SINetworkState**

50 of 117

*[00009\)](#page-16-2)*

item. It shall always be set to 1.c*[\(SRS\\_Mirror\\_00009\)](#page-16-2)*

padding (see also [\[SWS\\_Mirror\\_CONSTR\\_00002\]](#page-115-4)).

The [FrameIDAvailable](#page-36-13) is defined in section [7.4.2.2.3.](#page-36-1)

The [SINetworkType](#page-49-10) is defined in section [7.4.2.2.5.](#page-36-3)

The [NetworkID](#page-37-8) is defined in section [7.4.2.2.6.](#page-37-0)

The [NetworkState](#page-37-9) is defined in section [7.4.2.2.7.](#page-37-1)

<span id="page-49-9"></span>**[SWS\_Mirror\_00149]** dThe layout and semantics of the [SINetworkStateAvail](#page-49-14)[able](#page-49-14) shall be identical to the [NetworkStateAvailable](#page-36-16) used in a serialized data

The [NetworkStateAvailable](#page-36-16) is defined in section [7.4.2.2.2.](#page-36-0) The receiver of a Bus Mirroring status frame can use the [SINetworkStateAvailable](#page-49-14) to check for a valid status item: If this bit is 0, the remainder of the frame can be ignored, it is probably just

<span id="page-49-5"></span>**[SWS\_Mirror\_00131]** dThe layout and semantics of the [SIFrameIDAvailable](#page-49-13) shall be identical to the [FrameIDAvailable](#page-36-13) used in a serialized data item.c*[\(SRS\\_Mirror\\_-](#page-16-2)*

<span id="page-49-6"></span>**[SWS\_Mirror\_00133]** dThe layout and semantics of the [SINetworkType](#page-49-10) shall be identical to the [NetworkType](#page-36-15) used in a serialized data item.c*[\(SRS\\_Mirror\\_00009\)](#page-16-2)*

<span id="page-49-7"></span>**[SWS\_Mirror\_00134]** dThe layout and semantics of the [SINetworkID](#page-49-11) shall be iden-

<span id="page-49-8"></span>**[SWS\_Mirror\_00135]** dThe layout and semantics of the [SINetworkState](#page-49-12) shall be identical to the [NetworkState](#page-37-9) used in a serialized data item.c*[\(SRS\\_Mirror\\_00009\)](#page-16-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

tical to the [NetworkID](#page-37-8) used in a serialized data item.c*[\(SRS\\_Mirror\\_00009\)](#page-16-2)*

<span id="page-50-6"></span>**[SWS\_Mirror\_00136]** dThe layout and semantics of the [SIFrameID](#page-50-11) shall be identical

The Bus Mirroring module supports reporting of development and runtime errors.

*Type of error Related error code Value [hex]*

The init API was called twice MIRROR\_E\_REINIT 0x02

MIR-

MIR-

*Type of error Related error code Value [hex]*

— AUTOSAR CONFIDENTIAL —

A message could not be transmitted MIRROR\_E\_TRANSMIT\_FAILED 0x41

<span id="page-50-7"></span>MIRROR\_E\_UNINIT 0x01

<span id="page-50-8"></span>MIRROR\_E\_INIT\_FAILED 0x03

MIRROR\_E\_PARAM\_POINTER 0x10

<span id="page-50-9"></span>MIRROR\_E\_QUEUE\_OVERRUN 0x40

<span id="page-50-10"></span>Document ID 873: AUTOSAR\_SWS\_BusMirroring

ROR\_E\_INVALID\_PDU\_SDU\_ID

ROR\_E\_INVALID\_NETWORK\_ID

to the [FrameID](#page-41-3) used in a serialized data item.c*[\(SRS\\_Mirror\\_00009\)](#page-16-2)*

The [FrameID](#page-41-3) is defined in section [7.4.2.2.8.](#page-41-0)

<span id="page-50-4"></span>**[SWS\_Mirror\_00007] Development Error Types** d

<span id="page-50-1"></span>**7.6 Error Classification**

<span id="page-50-2"></span>**7.6.1 Development Errors**

was uninitialized

NULL pointer

wrong ID

the queue

51 of 117

An API was called while the module

[Mirror\\_Init](#page-54-2) was called with an

An API service was called with a

An API service was called with a

An API service was called with

wrong network handle

c*[\(SRS\\_BSW\\_00385\)](#page-13-9)*

<span id="page-50-3"></span>**7.6.2 Runtime Errors**

c*[\(SRS\\_BSW\\_00385\)](#page-13-9)*

A message could not be stored in

<span id="page-50-5"></span>**[SWS\_Mirror\_00008] Runtime Error Types** d

invalid configuration pointer

<span id="page-50-11"></span><span id="page-50-0"></span>**7.5.3.2.6 SIFrameID**

AUTOSAR CP R19-11

<span id="page-50-13"></span><span id="page-50-12"></span>0x11

<span id="page-50-14"></span>0x12

<span id="page-51-0"></span>**7.6.3 Transient Faults**

<span id="page-51-1"></span>**7.6.4 Production Errors**

<span id="page-51-2"></span>**7.6.5 Extended Production Errors**

<span id="page-51-3"></span>**7.7 Api Parameter Checking**

*[\(SRS\\_Mirror\\_00010,](#page-16-1) [SRS\\_Mirror\\_00011\)](#page-16-3)*

52 of 117

The Bus Mirroring module does not define transient faults.

The Bus Mirroring module does not define production errors.

The Bus Mirroring module does not define extended production errors.

The Bus Mirroring module reports the development error [MIRROR\\_E\\_PARAM\\_POINTER](#page-50-12) when a NULL\_PTR is not accepted as an argument to a service or callback function. The

**[SWS\_Mirror\_00137]** dIf development error detection is enabled by [MirrorDevEr](#page-84-0)[rorDetect](#page-84-0), the Bus Mirroring module shall check the [TxPduId](#page-68-5) of the callback functions [Mirror\\_TxConfirmation](#page-68-3) and [Mirror\\_TriggerTransmit](#page-68-2) against [Mir](#page-113-2)[rorDestPduId](#page-113-2), and shall report the development error [MIRROR\\_E\\_INVALID\\_PDU\\_-](#page-50-13)

<span id="page-51-4"></span>**[SWS\_Mirror\_00138]** dIf development error detection is enabled by [MirrorDevEr](#page-84-0)[rorDetect](#page-84-0), the Bus Mirroring module shall check the NetworkHandleType parameters of its service functions against the ComMChannelId referenced via [Mir](#page-107-2)[rorComMNetworkHandleRef](#page-107-2), and shall report the development error [MIRROR\\_E\\_-](#page-50-14) [INVALID\\_NETWORK\\_ID](#page-50-14) when an unknown network handle is provided by the call.c

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-51-5"></span>exact behavior is specified in [SWS\_BSW\_00050] and [SWS\_BSW\_00212].

[SDU\\_ID](#page-50-13) when an unknown ID is provided by the call.c*[\(SRS\\_Mirror\\_00013\)](#page-17-0)*

<span id="page-52-0"></span>**8 API Specification**

*Module Header File Imported Type*

FrIf FrIf.h FrIf\_StateType

Lin\_GeneralTypes.h Lin\_FramePidType Lin\_GeneralTypes

LinTrcv LinTrcv.h LinTrcv\_TrcvModeType

Std\_Types.h Std\_ReturnType Std

In this chapter, all types used by the Bus Mirroring module are listed together with the

Can\_GeneralTypes.h CanTrcv\_TrcvModeType Can\_GeneralTypes.h Can\_ControllerStateType

Can\_GeneralTypes.h Can\_ErrorStateType

ComStack\_Types.h NetworkHandleType

Can\_GeneralTypes.h Can\_IdType

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType Fr\_GeneralTypes.h Fr\_ChannelType Fr\_GeneralTypes.h Fr\_ErrorModeType Fr\_GeneralTypes.h Fr\_POCStateType Fr\_GeneralTypes.h Fr\_POCStatusType Fr\_GeneralTypes.h Fr\_SlotModeType

Fr\_GeneralTypes.h Fr\_StartupStateType

Fr\_GeneralTypes.h Fr\_WakeupStatusType

Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

Rte\_StbM\_Type.h StbM\_TimeBaseStatusType

Rte\_StbM\_Type.h StbM\_TimeStampType

Rte\_StbM\_Type.h StbM\_UserDataType

Std\_Types.h Std\_VersionInfoType

Lin\_GeneralTypes.h Lin\_StatusType

<span id="page-52-1"></span>**8.1 Imported Types**

**[SWS\_Mirror\_01100]** d

defining module:

Can\_GeneralTypes

ComStack\_Types

Fr

StbM

c*()*

53 of 117

<span id="page-53-0"></span>**8.2 Type Definitions**

<span id="page-53-1"></span>**8.2.1 Mirror\_ConfigType**

*Kind* Structure

*Available via* Mirror.h

**[SWS\_Mirror\_00165]** d

*Available via* Mirror.h

<span id="page-53-3"></span>**8.3 Function Definitions**

<span id="page-53-4"></span>**8.3.1 Generic Functions**

<span id="page-53-5"></span>**8.3.1.1 Mirror\_Init**

54 of 117

**[SWS\_Mirror\_01003]** d

*Name* Mirror\_ConfigType

Implementation specific. *Type* –

module.

<span id="page-53-2"></span>**8.2.2 MIRROR\_INVALID\_NETWORK**

handle.

This is a list of functions provided for upper layer modules.

*Comment* –

*Description* This is the base type for the configuration of the Bus Mirroring module.

*Range* MIRROR\_INVALID\_NETWORK 0xFF Invalid network ID.

*Description* This type represents a special value of NetworkHandleType, representing an invalid network

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

A pointer to an instance of this structure will be used in the initialization of the Bus Mirroring

The content of this structure is defined in chapter 10 Configuration specification.

**[SWS\_Mirror\_01002]** d

*Elements*

c*()*

c*()*

*Service Name* Mirror\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mirror.h

<span id="page-54-0"></span>**8.3.1.2 Mirror\_DeInit**

**[SWS\_Mirror\_01004]** d

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mirror.h

<span id="page-54-1"></span>**8.3.1.3 Mirror\_GetVersionInfo**

**[SWS\_Mirror\_01005]** d

*Service Name* Mirror\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Mirror\_DeInit **(**

<span id="page-54-3"></span>void **)**

*Description* This function resets the Bus Mirroring module to the uninitialized state.

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

c*()*

c*()*

55 of 117

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Mirror\_Init **(**

**)**

<span id="page-54-2"></span>const Mirror\_ConfigType**\*** configPtr

In configurations, in which Mirror is assigned to more than one partition (i.e. Mirror\_Main Functions are mapped to partitions), Mirror may provide one init function per partition.

*Parameters (in)* configPtr Pointer to selected configuration structure

*Description* This function initializes the Bus Mirroring module.

*Service Name* Mirror\_GetVersionInfo

*Service ID [hex]* 0x03

*Return value* None

*Available via* Mirror.h

<span id="page-55-0"></span>**8.3.2 Filter Handling**

**[SWS\_Mirror\_01006]** d

*Service ID [hex]* 0x23

*Parameters (inout)* None

*Available via* Mirror.h

**[SWS\_Mirror\_01007]** d

<span id="page-55-2"></span>**8.3.2.2 Mirror\_SetStaticFilterState**

*Parameters (in)*

c*()*

56 of 117

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-55-1"></span>**8.3.2.1 Mirror\_GetStaticFilterState**

*Service Name* Mirror\_GetStaticFilterState

**)**

*Syntax* Std\_ReturnType Mirror\_GetStaticFilterState **(**

uint8 filterId, boolean**\*** isActive

NetworkHandleType network,

filterId ID of the filter.

*Return value* Std\_ReturnType E\_OK: Filter state copied to isActive.

*Description* Returns the state of a pre-configured filter.

*Parameters (out)* isActive Pointer to where to store the current filter state.

network ComM channel that corresponds to the source bus to which the

E\_NOT\_OK: Function was called with invalid parameters.

Document ID 873: AUTOSAR\_SWS\_BusMirroring

filter is attached.

— AUTOSAR CONFIDENTIAL —

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void Mirror\_GetVersionInfo **(**

*Description* Returns the version information of this module.

**)**

<span id="page-55-3"></span>Std\_VersionInfoType**\*** versionInfo

*Parameters (out)* versionInfo Pointer to where to store the version information of this module.

*Service Name* Mirror\_SetStaticFilterState

**)**

*Description* Sets the state of a pre-configured filter.

*Service ID [hex]* 0x14

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mirror.h

**[SWS\_Mirror\_01008]** d

*Service ID [hex]* 0x15

*Parameters (inout)* None

*Parameters (in)*

57 of 117

*Sync/Async* Synchronous

<span id="page-56-0"></span>**8.3.2.3 Mirror\_AddCanRangeFilter**

*Service Name* Mirror\_AddCanRangeFilter

**)**

*Description* Creates a CAN ID range filter.

*Syntax* Std\_ReturnType Mirror\_AddCanRangeFilter **(**

uint8**\*** filterId, Can\_IdType lowerId, Can\_IdType upperId

*Parameters (out)* filterId ID of the newly created filter. *Return value* Std\_ReturnType E\_OK: New filter created.

<span id="page-56-2"></span>NetworkHandleType network,

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

<span id="page-56-3"></span>lowerId Lower CAN ID of the range.

<span id="page-56-4"></span>upperId Upper CAN ID of the range.

5

— AUTOSAR CONFIDENTIAL —

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType Mirror\_SetStaticFilterState **(**

uint8 filterId, boolean isActive

<span id="page-56-1"></span>NetworkHandleType network,

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

filterId ID of the filter.

*Return value* Std\_ReturnType E\_OK: Filter state updated from isActive.

network ComM channel that corresponds to the source bus to which the

network ComM channel that corresponds to the CAN bus to which the filter shall be attached.

> E\_NOT\_OK: Creation of filter failed because of invalid parameters or because no filter on the given network was free.

Document ID 873: AUTOSAR\_SWS\_BusMirroring

E\_NOT\_OK: Function was called with invalid parameters.

filter is attached.

isActive TRUE: Activate filter FALSE: Deactivate filter

4

*Available via* Mirror.h

**[SWS\_Mirror\_01009]** d

*Service ID [hex]* 0x16

*Parameters (inout)* None

*Available via* Mirror.h

**[SWS\_Mirror\_01010]** d

*Parameters (in)*

c*()*

58 of 117

*Sync/Async* Synchronous

<span id="page-57-0"></span>**8.3.2.4 Mirror\_AddCanMaskFilter**

*Service Name* Mirror\_AddCanMaskFilter

**)**

*Description* Creates a CAN ID mask filter.

<span id="page-57-1"></span>**8.3.2.5 Mirror\_AddLinRangeFilter**

*Service Name* Mirror\_AddLinRangeFilter

*Syntax* Std\_ReturnType Mirror\_AddCanMaskFilter **(**

uint8**\*** filterId, Can\_IdType id, Can\_IdType mask

*Parameters (out)* filterId ID of the newly created filter. *Return value* Std\_ReturnType E\_OK: New filter created.

<span id="page-57-2"></span>NetworkHandleType network,

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

network ComM channel that corresponds to the CAN bus to which the filter shall be attached. id CAN ID used to match a received or transmitted CAN ID.

<span id="page-57-4"></span><span id="page-57-3"></span>mask Mask that defines the bits of 'id' that are relevant for comparison

E\_NOT\_OK: Creation of filter failed because of invalid parameters or because no filter on the given network was free.

Document ID 873: AUTOSAR\_SWS\_BusMirroring

with the actual CAN ID.

<span id="page-57-5"></span>5

— AUTOSAR CONFIDENTIAL —

c*()*

4

network ComM channel that corresponds to the LIN bus to which the filter

network ComM channel that corresponds to the LIN bus to which the filter

<span id="page-58-2"></span>mask Mask that defines the bits of 'id' that are relevant for comparison

Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-58-3"></span>id Frame ID used to match a received or transmitted frame ID.

with the actual frame ID.

shall be attached.

5

— AUTOSAR CONFIDENTIAL —

E\_NOT\_OK: Creation of filter failed because of invalid parameters or because no filter on the given network was free.

shall be attached.

<span id="page-58-4"></span>lowerId Lower frame ID of the range.

<span id="page-58-5"></span>upperId Upper frame ID of the range.

*Syntax* Std\_ReturnType Mirror\_AddLinRangeFilter **(**

uint8**\*** filterId, uint8 lowerId, uint8 upperId

*Parameters (out)* filterId ID of the newly created filter. *Return value* Std\_ReturnType E\_OK: New filter created.

*Syntax* Std\_ReturnType Mirror\_AddLinMaskFilter **(**

uint8**\*** filterId, uint8 id, uint8 mask

*Parameters (out)* filterId ID of the newly created filter.

<span id="page-58-1"></span>NetworkHandleType network,

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

**)**

*Description* Creates a LIN frame ID range filter.

*Service ID [hex]* 0x17

*Parameters (inout)* None

*Available via* Mirror.h

**[SWS\_Mirror\_01011]** d

*Service ID [hex]* 0x18

*Parameters (inout)* None

*Parameters (in)*

59 of 117

*Sync/Async* Synchronous

<span id="page-58-0"></span>**8.3.2.6 Mirror\_AddLinMaskFilter**

*Service Name* Mirror\_AddLinMaskFilter

**)**

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

NetworkHandleType network,

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

E\_NOT\_OK: Creation of filter failed because of invalid parameters or because no filter on the given network was free.

4

*Return value* Std\_ReturnType E\_OK: New filter created.

*Syntax* Std\_ReturnType Mirror\_AddFlexRayFilter **(**

uint8**\*** filterId, uint16 lowerSlotId, uint16 upperSlotId, uint8 lowerBaseCycle, uint8 upperBaseCycle, uint8 cycleRepetition,

<span id="page-59-2"></span>NetworkHandleType network,

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

*Parameters (out)* filterId ID of the newly created filter. *Return value* Std\_ReturnType E\_OK: New filter created.

Mirror\_FlexRayChannelType frChannel

network ComM channel that corresponds to the FlexRay bus to which the

E\_NOT\_OK: Creation of filter failed because of invalid parameters or because no filter on the given network was free.

Document ID 873: AUTOSAR\_SWS\_BusMirroring

filter shall be attached.

<span id="page-59-6"></span><span id="page-59-4"></span><span id="page-59-3"></span>lowerSlotId Lower slot ID of a range of slot IDs. upperSlotId Upper slot ID of a range of slot IDs. lowerBaseCycle Lower base cycle of a range of cycles. upperBaseCycle Upper base cycle of a range of cycles. cycleRepetition Repetition pattern of selected cycles (2ˆn).

<span id="page-59-7"></span><span id="page-59-5"></span>frChannel FlexRay channel assignment.

— AUTOSAR CONFIDENTIAL —

*Description* Creates a LIN frame ID mask filter.

*Available via* Mirror.h

**[SWS\_Mirror\_01012]** d

*Service ID [hex]* 0x19

*Parameters (inout)* None

*Available via* Mirror.h

<span id="page-59-1"></span>**8.3.2.8 Mirror\_RemoveFilter**

**[SWS\_Mirror\_01013]** d

*Description* Creates a FlexRay filter.

*Parameters (in)*

c*()*

60 of 117

*Sync/Async* Synchronous

<span id="page-59-0"></span>**8.3.2.7 Mirror\_AddFlexRayFilter**

*Service Name* Mirror\_AddFlexRayFilter

**)**

c*()*

*Service Name* Mirror\_RemoveFilter

*Service ID [hex]* 0x1a

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mirror.h

<span id="page-60-0"></span>**8.3.3 State Handling**

**[SWS\_Mirror\_01014]** d

*Service ID [hex]* 0x20

*Available via* Mirror.h

<span id="page-60-2"></span>**8.3.3.2 Mirror\_Offline**

**[SWS\_Mirror\_01015]** d

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

<span id="page-60-1"></span>**8.3.3.1 Mirror\_IsMirrorActive**

*Service Name* Mirror\_IsMirrorActive

*Syntax* boolean Mirror\_IsMirrorActive **(** void **)**

*Description* Returns the global mirroring state.

*Parameters (in)*

c*()*

c*()*

61 of 117

*Sync/Async* Synchronous

**)**

*Syntax* Std\_ReturnType Mirror\_RemoveFilter **(**

uint8 filterId

*Return value* Std\_ReturnType E\_OK: Filter was removed.

*Description* Removes a CAN, LIN, or FlexRay filter that was added at runtime.

*Return value* boolean TRUE: Bus Mirroring module is active

— AUTOSAR CONFIDENTIAL —

<span id="page-60-3"></span>NetworkHandleType network,

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

filterId ID of the filter.

network ComM channel that corresponds to the source bus to which the

FALSE: Bus Mirroring module is inactive

Document ID 873: AUTOSAR\_SWS\_BusMirroring

E\_NOT\_OK: Function was called with invalid parameters.

filter is attached.

*Service Name* Mirror\_Offline

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x13

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mirror.h

**[SWS\_Mirror\_01016]** d

*Service ID [hex]* 0x21

*Available via* Mirror.h

**[SWS\_Mirror\_01017]** d

<span id="page-61-1"></span>**8.3.3.4 Mirror\_SwitchDestNetwork**

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

<span id="page-61-0"></span>**8.3.3.3 Mirror\_GetDestNetwork**

*Service Name* Mirror\_GetDestNetwork

*Syntax* NetworkHandleType Mirror\_GetDestNetwork **(**

void **)**

*Description* Returns the currently selected destination bus.

c*()*

c*()*

62 of 117

*Syntax* void Mirror\_Offline **(**

<span id="page-61-2"></span>void **)**

*Description* Completely disables any mirroring activities. Source buses are reset to disabled, queued

*Return value* NetworkHandleType ComM channel that corresponds to the currently active

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

destination network.

messages are purged, and the destination bus is reset to the default destination. Pre-configured filters are disabled, and filters added at runtime are removed.

E\_NOT\_OK: Function was called with invalid parameters.

*Service Name* Mirror\_SwitchDestNetwork

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mirror.h

**[SWS\_Mirror\_01018]** d

*Service ID [hex]* 0x22

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mirror.h

**[SWS\_Mirror\_01019]** d

*Sync/Async* Synchronous *Reentrancy* Reentrant

c*()*

c*()*

63 of 117

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**)**

<span id="page-62-0"></span>**8.3.3.5 Mirror\_IsSourceNetworkStarted**

*Service Name* Mirror\_IsSourceNetworkStarted

**)**

*Description* Returns the state of a source bus.

<span id="page-62-1"></span>**8.3.3.6 Mirror\_StartSourceNetwork**

*Syntax* boolean Mirror\_IsSourceNetworkStarted **(**

*Return value* boolean TRUE: Source bus is active.

NetworkHandleType network

*Parameters (in)* network ComM channel corresponding to the source bus that shall be checked.

— AUTOSAR CONFIDENTIAL —

FALSE: Source bus is inactive.

Document ID 873: AUTOSAR\_SWS\_BusMirroring

*Syntax* Std\_ReturnType Mirror\_SwitchDestNetwork **(**

<span id="page-62-2"></span>NetworkHandleType network

*Return value* Std\_ReturnType E\_OK: Destination bus was changed.

and all source buses are disabled.

*Parameters (in)* network ComM channel corresponding to the destination bus that shall be enabled.

*Description* Changes the destination bus to the given ComM channel. The previously active destination bus

E\_NOT\_OK: Function was called with invalid parameters.

E\_NOT\_OK: Function was called with invalid parameters.

Document ID 873: AUTOSAR\_SWS\_BusMirroring

*Service Name* Mirror\_StartSourceNetwork

<span id="page-63-5"></span>**)**

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mirror.h

**[SWS\_Mirror\_01020]** d

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mirror.h

<span id="page-63-1"></span>**8.3.4 Support Functions**

**[SWS\_Mirror\_01021]** d

<span id="page-63-2"></span>**8.3.4.1 Mirror\_GetNetworkType**

*Sync/Async* Synchronous

c*()*

c*()*

64 of 117

*Sync/Async* Synchronous

*Description* Activates a source bus.

<span id="page-63-0"></span>**8.3.3.7 Mirror\_StopSourceNetwork**

*Service Name* Mirror\_StopSourceNetwork

**)**

*Description* Deactivates a source bus.

*Syntax* Std\_ReturnType Mirror\_StartSourceNetwork **(**

<span id="page-63-3"></span>NetworkHandleType network

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

*Return value* Std\_ReturnType E\_OK: Source bus was activated.

*Syntax* Std\_ReturnType Mirror\_StopSourceNetwork **(**

<span id="page-63-4"></span>NetworkHandleType network

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

*Return value* Std\_ReturnType E\_OK: Source bus was deactivated.

*Parameters (in)* network ComM channel corresponding to the source bus that shall be stopped.

— AUTOSAR CONFIDENTIAL —

*Parameters (in)* network ComM channel corresponding to the source bus that shall be started.

*Service Name* Mirror\_GetNetworkType

*Service ID [hex]* 0x24

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mirror.h

<span id="page-64-0"></span>**8.3.4.2 Mirror\_GetNetworkId**

*Service Name* Mirror\_GetNetworkId

*Syntax* uint8 Mirror\_GetNetworkId **(**

*Description* Returns the network ID of the given network.

**)**

NetworkHandleType network

**[SWS\_Mirror\_01022]** d

*Service ID [hex]* 0x25

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mirror.h

**[SWS\_Mirror\_01023]** d

<span id="page-64-1"></span>**8.3.4.3 Mirror\_GetNetworkHandle**

*Sync/Async* Synchronous *Reentrancy* Reentrant

c*()*

c*()*

65 of 117

*Sync/Async* Synchronous *Reentrancy* Reentrant

**)**

*Syntax* Mirror\_NetworkType Mirror\_GetNetworkType **(**

*Description* Returns the network type of the given network.

NetworkHandleType network

*Parameters (in)* network ComM channel corresponding to one of the buses configured as

*Return value* [Mirror\\_NetworkType](#page-71-4) Network type of the bus identified by 'network', or MIRROR\_NT\_

*Parameters (in)* network ComM channel corresponding to one of the buses configured as

*Return value* uint8 Network ID of the bus identified by 'network', or 0xFF if the bus is

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

source or destination bus.

not configured for Mirror.

source or destination bus.

INVALID if the bus is not configured for Mirror.

network type and network ID. MIRROR\_INVALID\_NETWORK, if no configured network corresponds to the given combination of

*Service Name* Mirror\_GetNetworkHandle

**)**

*Service ID [hex]* 0x26

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mirror.h

<span id="page-65-0"></span>**8.4 Callback Notifications**

<span id="page-65-1"></span>**8.4.1 Mirror\_ReportCanFrame**

*Service Name* Mirror\_ReportCanFrame

*Syntax* void Mirror\_ReportCanFrame **(**

**)**

<span id="page-65-2"></span>uint8 controllerId, Can\_IdType canId, uint8 length, const uint8**\*** payload

*Reentrancy* Reentrant for different controllerIds. Non reentrant for the same controllerId.

<span id="page-65-3"></span>canId CAN ID of the CAN frame. length Length of the CAN frame.

payload Content of the CAN frame.

5

— AUTOSAR CONFIDENTIAL —

**[SWS\_Mirror\_01024]** d

*Service ID [hex]* 0x50

*Parameters (in)*

66 of 117

*Sync/Async* Synchronous

This is a list of functions provided for other modules.

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* NetworkHandleType Mirror\_GetNetworkHandle **(**

uint8 networkId

Mirror\_NetworkType networkType,

*Parameters (in)* networkType Network type of the bus to be identified.

networkId Network ID of the bus to be identified.

*Return value* NetworkHandleType ComM channel that corresponds to the bus identified by the given

*Description* Returns the network handle (ComMChannel) of the bus identified by the given network type

and network ID, or MIRROR\_INVALID\_NETWORK.

networkType and networkId.

<span id="page-65-4"></span>controllerId ID of the CAN controller that received or transmitted the frame.

Document ID 873: AUTOSAR\_SWS\_BusMirroring

4

*Description* Reports a received or transmitted CAN frame. All received CAN frames that pass the hardware

CAN frames are reported when the transmission is confirmed.

acceptance filter are reported, independent of the software filter configuration. Transmitted

network ComM channel associated with the LIN channel on which the frame was received or transmitted.

<span id="page-66-4"></span>status Rx/Tx status of the frame access through the LIN driver.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mirror.h

<span id="page-66-0"></span>**8.4.2 Mirror\_ReportLinFrame**

*Service Name* Mirror\_ReportLinFrame

*Syntax* void Mirror\_ReportLinFrame **(**

*Description* Reports a received or transmitted LIN frame.

**)**

<span id="page-66-2"></span>NetworkHandleType network, Lin\_FramePidType pid, const PduInfoType**\*** pdu, Lin\_StatusType status

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

<span id="page-66-3"></span>pid Protected ID of the LIN frame. pdu Content of the LIN frame.

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

**[SWS\_Mirror\_01027]** d

*Service ID [hex]* 0x51

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mirror.h

**[SWS\_Mirror\_01026]** d

<span id="page-66-1"></span>**8.4.3 Mirror\_ReportFlexRayFrame**

*Parameters (in)*

c*()*

67 of 117

*Sync/Async* Synchronous

c*()*

*Service Name* Mirror\_ReportFlexRayFrame

**)**

*Service ID [hex]* 0x52

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mirror.h

**[SWS\_Mirror\_01025]** d

*Service ID [hex]* 0x53

*Parameters (inout)* None

*Parameters (in)*

68 of 117

*Sync/Async* Synchronous

<span id="page-67-0"></span>**8.4.4 Mirror\_ReportFlexRayChannelStatus**

*Service Name* Mirror\_ReportFlexRayChannelStatus

<span id="page-67-6"></span>**)**

*Syntax* void Mirror\_ReportFlexRayChannelStatus **(** uint8 clusterId, uint16 channelAStatus, uint16 channelBStatus

*Reentrancy* Reentrant for different clusterIds. Non reentrant for the same clusterId.

<span id="page-67-7"></span>clusterId FlexRay cluster for which the status is reported.

channelAStatus Status of FlexRay channel A.

channelBStatus Status of FlexRay channel B.

5

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

*Syntax* void Mirror\_ReportFlexRayFrame **(**

<span id="page-67-1"></span>uint8 controllerId, uint16 slotId, uint8 cycle,

Fr\_ChannelType frChannel, const PduInfoType**\*** frame, boolean txConflict

*Reentrancy* Reentrant for different controllerIds. Non reentrant for the same controllerId.

*Description* Reports a received or transmitted FlexRay frame or a Tx conflict.

<span id="page-67-5"></span>controllerId FlexRay controller that received/transmitted the frame.

<span id="page-67-4"></span>cycle Cycle in which the reception/transmission takes place.

place.

reported.

<span id="page-67-3"></span>slotId ID of the slot in which the received/transmitted frame is located.

frChannel FlexRay channel(s) on which the reception/transmission takes

<span id="page-67-2"></span>txConflict TRUE in case a txConflict has been detected, FALSE otherwise.

frame Content of the FlexRay frame, or NULL when a txConflict is

4

*Description* Reports the aggregated channel status for FlexRay channels A and B of a cluster. The status is

<span id="page-68-5"></span><span id="page-68-4"></span>result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

<span id="page-68-2"></span>5

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

encoded as specified in SWS\_Fr\_00558.

*Parameters (out)* None *Return value* None

*Available via* Mirror.h

<span id="page-68-0"></span>**8.4.5 Mirror\_TxConfirmation**

*Service Name* Mirror\_TxConfirmation

*Syntax* void Mirror\_TxConfirmation **(**

**)**

<span id="page-68-3"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

*Syntax* Std\_ReturnType Mirror\_TriggerTransmit **(** PduIdType TxPduId, PduInfoType**\*** PduInfoPtr

**[SWS\_Mirror\_01028]** d

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mirror.h

<span id="page-68-1"></span>**8.4.6 Mirror\_TriggerTransmit**

*Service Name* Mirror\_TriggerTransmit

**)**

**[SWS\_Mirror\_01029]** d

*Service ID [hex]* 0x41

*Sync/Async* Synchronous

c*()*

c*()*

69 of 117

<span id="page-69-4"></span>data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

4

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

This function is directly called by Basic Software Scheduler (SchM).

*Description* Main function of the Bus Mirroring module. Used for scheduling purposes and timeout

container in the ECU configuration.

In this section, all interfaces required from other modules are listed.

— AUTOSAR CONFIDENTIAL —

Per configured MirrorMainFunction instance one Mirror\_MainFunction\_<shortName> shall be implemented. Hereby <shortName> is the short name of the MirrorMainFunction configuration

Document ID 873: AUTOSAR\_SWS\_BusMirroring

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Sync/Async* Synchronous

*Parameters (out)* None

*Available via* Mirror.h

<span id="page-69-0"></span>**8.5 Scheduled Functions**

<span id="page-69-1"></span>**8.5.1 Mirror\_MainFunction**

*Service Name* Mirror\_MainFunction

*Syntax* void Mirror\_MainFunction **(** void **)**

<span id="page-69-3"></span>supervision.

**[SWS\_Mirror\_01030]** d

*Service ID [hex]* 0x04

*Available via* SchM\_Mirror.h

<span id="page-69-2"></span>**8.6 Expected Interfaces**

c*()*

c*()*

70 of 117

service for obtaining the error state of the CAN

service for obtaining the current status of the CAN

service for obtaining the Tx error counter of the CAN

updates the parameter TransceiverModePtr with the

controllers connected to the addressed FlexRay

Document ID 873: AUTOSAR\_SWS\_BusMirroring

value OpMode provided by CanTrcv.

<span id="page-70-0"></span>**8.6.1 Mandatory Interfaces**

**[SWS\_Mirror\_01101]** d

<span id="page-70-1"></span>**8.6.2 Optional Interfaces**

**[SWS\_Mirror\_01102]** d

module.

c*()*

the module.

71 of 117

This section defines all interfaces that are required to fulfill the core functionality of the

This section defines all interfaces that are required to fulfill an optional functionality of

CanIf\_EnableBusMirroring CanIf.h Enables or disables mirroring for a CAN controller. CanIf\_GetControllerErrorState CanIf.h This service calls the corresponding CAN Driver

CanIf\_GetControllerMode CanIf.h This service calls the corresponding CAN Driver

CanIf\_GetControllerTxErrorCounter CanIf.h This service calls the corresponding CAN Driver

CanIf\_GetTrcvMode CanIf.h This function invokes CanTrcv\_GetOpMode and

Det\_ReportError Det.h Service to report development errors.

FrIf\_GetState FrIf.h Get current FrIf state.

FrIf\_EnableBusMirroring FrIf.h Enables or disables mirroring for all FlexRay

FrIf\_GetPOCStatus FrIf.h Wraps the FlexRay Driver API function Fr\_Get

LinIf\_EnableBusMirroring LinIf.h Enables or disables mirroring for a LIN channel.

LinIf\_GetTrcvMode LinIf.h Returns the actual state of a LIN Transceiver Driver. 5

— AUTOSAR CONFIDENTIAL —

controller.

controller.

controller.

cluster.

POCStatus().

*API Function Header File Description*

*API Function Header File Description*

PduR\_MirrorTransmit PduR\_Mirror.h Requests transmission of a PDU.

Global Time Base) in standard format.

return of the function call).

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on

4

StbM\_GetCurrentTime StbM.h Returns a time value (Local Time Base derived from

<span id="page-71-4"></span>MIRROR\_NT\_INVALID 0x00 Invalid network MIRROR\_NT\_CAN 0x01 CAN network MIRROR\_NT\_LIN 0x02 LIN network MIRROR\_NT\_FLEXRAY 0x03 FlexRay network MIRROR\_NT\_ETHERNET 0x04 Ethernet network

*Description* This type represents the bus types that are supported as source or destination buses for the Bus

*Range* MIRROR\_FR\_CHANNEL\_A 0x01 Frame assigned to channel A

<span id="page-71-5"></span>5

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

0x05 Proprietary network

Mirroring module. The invalid type is used as a return value if a function cannot return a valid type.

*API Function Header File Description*

c*()*

*Range*

c*()*

72 of 117

<span id="page-71-0"></span>**8.7 Service Interfaces**

<span id="page-71-2"></span>**8.7.1.1 Mirror\_NetworkType**

*Name* Mirror\_NetworkType *Kind* Enumeration

> MIRROR\_NT\_ PROPRIETARY

**[SWS\_Mirror\_01000]** d

*Variation* –

**[SWS\_Mirror\_01001]** d

*Kind* Enumeration

*Available via* Rte\_Mirror\_Type.h

<span id="page-71-3"></span>**8.7.1.2 Mirror\_FlexRayChannelType**

*Name* Mirror\_FlexRayChannelType

<span id="page-71-1"></span>**8.7.1 Implementation Data Types**

4

*Description* This type represents the assignment of a FlexRay frame to the channels A and B of a FlexRay

<span id="page-72-3"></span>Extended32Bit 0..0xDFFFFFFF –

MIRROR\_FR\_CHANNEL\_

*Range* Standard32Bit 0..0x400007FF –

*Comment* Provides access to the control functions of the Bus Mirroring module.

<span id="page-72-6"></span><span id="page-72-5"></span><span id="page-72-4"></span>1 E\_NOT\_OK Operation failed

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

*Possible Errors* 0 E\_OK Operation successful

AB

*Available via* Rte\_Mirror\_Type.h

<span id="page-72-0"></span>**8.7.1.3 Mirror\_CanIdType**

*Name* Mirror\_CanIdType

<span id="page-72-1"></span>**8.7.2 Client-Server Interfaces**

*Name* MirrorControl

<span id="page-72-2"></span>**8.7.2.1 MirrorControl**

**[SWS\_Mirror\_01033]** d

*IsService* true *Variation* –

*Description* Local representation for Can\_IdType

**[SWS\_Mirror\_01032]** d

*Kind* Type *Derived from* –

*Variation* – *Available via* Mirror.h

*Variation* –

c*()*

c*()*

73 of 117

network.

MIRROR\_FR\_CHANNEL\_B 0x02 Frame assigned to channel B

0x03 Frame assigned to channel A and B

*Operation* AddCanMaskFilter

*Variation* –

*Parameters*

*Comment* Creates a CAN ID mask filter.

network

filterId

id

mask

*Possible Errors* [E\\_OK](#page-72-4)

*Variation* –

*Parameters*

74 of 117

*Operation* AddCanRangeFilter

*Comment* Creates a CAN ID range filter.

network

filterId

lowerId

*Direction* IN

*Variation* –

*Variation* –

*Direction* IN

*Type* uint8\* *Direction* OUT

*Direction* IN

*Variation* –

*Variation* –

*Direction* IN

*Variation* –

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-72-5)

*Type* uint8\* *Direction* OUT

*Type* NetworkHandleType

attached.

*Comment* ID of the newly created filter.

*Type* [Mirror\\_CanIdType](#page-72-3)

*Type* [Mirror\\_CanIdType](#page-72-3)

*Type* NetworkHandleType

attached.

*Comment* ID of the newly created filter.

5

— AUTOSAR CONFIDENTIAL —

*Type* [Mirror\\_CanIdType](#page-72-3)

actual CAN ID.

*Comment* ComM channel that corresponds to the CAN bus to which the filter shall be

*Comment* CAN ID used to match a received or transmitted CAN ID.

*Comment* Mask that defines the bits of 'id' that are relevant for comparison with the

*Comment* ComM channel that corresponds to the CAN bus to which the filter shall be

Document ID 873: AUTOSAR\_SWS\_BusMirroring

4

*Comment* ComM channel that corresponds to the FlexRay bus to which the filter shall be

*Comment* Lower CAN ID of the range.

*Comment* Upper CAN ID of the range.

*Type* [Mirror\\_CanIdType](#page-72-3)

*Type* NetworkHandleType

attached.

*Comment* ID of the newly created filter.

*Comment* Lower slot ID of a range of slot IDs.

*Comment* Upper slot ID of a range of slot IDs.

*Comment* Lower base cycle of a range of cycles.

5

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

*Variation* –

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-72-5)

network

filterId

*Direction* IN

*Variation* –

*Variation* – lowerSlotId

*Variation* – upperSlotId

*Variation* – lowerBaseCycle *Type* uint8 *Direction* IN

*Variation* – upperBaseCycle *Type* uint8

*Direction* IN

*Type* uint16 *Direction* IN

*Type* uint16 *Direction* IN

*Type* uint8\* *Direction* OUT

upperId

*Possible Errors* [E\\_OK](#page-72-4)

*Variation* –

*Parameters*

75 of 117

*Operation* AddFlexRayFilter *Comment* Creates a FlexRay filter.

4

*Comment* Upper base cycle of a range of cycles.

*Comment* Repetition pattern of selected cycles (2ˆn).

*Comment* ComM channel that corresponds to the LIN bus to which the filter shall be

*Comment* Frame ID used to match a received or transmitted frame ID.

*Comment* Mask that defines the bits of 'id' that are relevant for comparison with the

Document ID 873: AUTOSAR\_SWS\_BusMirroring

*Type* [Mirror\\_FlexRayChannelType](#page-71-5)

*Comment* FlexRay channel assignment.

*Type* NetworkHandleType

attached.

*Comment* ID of the newly created filter.

actual frame ID.

— AUTOSAR CONFIDENTIAL —

*Variation* – cycleRepetition *Type* uint8 *Direction* IN

*Variation* – frChannel

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-72-5)

*Comment* Creates a LIN frame ID mask filter.

network

filterId

id

mask

*Possible Errors* [E\\_OK](#page-72-4)

76 of 117

*Direction* IN

*Variation* –

*Variation* –

*Variation* –

*Variation* –

[E\\_NOT\\_OK](#page-72-5)

*Type* uint8 *Direction* IN

*Type* uint8 *Direction* IN

*Type* uint8\* *Direction* OUT

*Possible Errors* [E\\_OK](#page-72-4)

*Variation* –

*Parameters*

*Operation* AddLinMaskFilter

*Operation* AddLinRangeFilter

*Variation* –

*Possible Errors* [E\\_OK](#page-72-4)

*Variation* –

*Possible Errors* [E\\_OK](#page-72-4)

*Variation* –

*Operation* GetNetworkHandle

*Parameters* networkType

*Parameters*

77 of 117

*Operation* GetDestNetwork

*Parameters*

*Comment* Creates a LIN frame ID range filter.

network

filterId

lowerId

upperId

*Direction* IN

*Variation* –

*Variation* –

*Variation* –

*Variation* –

*Comment* Returns the currently selected destination bus.

*Direction* OUT

*Variation* –

and network ID.

network

[E\\_NOT\\_OK](#page-72-5)

*Type* uint8 *Direction* IN

*Type* uint8 *Direction* IN

*Type* uint8\* *Direction* OUT

*Type* NetworkHandleType

attached.

*Comment* ID of the newly created filter.

*Comment* Lower frame ID of the range.

*Comment* Upper frame ID of the range.

*Type* NetworkHandleType

*Type* [Mirror\\_NetworkType](#page-71-4)

*Comment* Returns the network handle (ComMChannel) of the bus identified by the given network type

5

— AUTOSAR CONFIDENTIAL —

*Comment* ComM channel that corresponds to the LIN bus to which the filter shall be

*Comment* ComM channel that corresponds to the currently active destination network.

Document ID 873: AUTOSAR\_SWS\_BusMirroring

4

*Comment* Network type of the bus to be identified.

*Comment* Network ID of the bus to be identified.

type and network ID.

*Comment* ComM channel that corresponds to the bus identified by the given network

*Comment* ComM channel corresponding to one of the buses configured as source or

*Comment* ComM channel corresponding to one of the buses configured as source or

Document ID 873: AUTOSAR\_SWS\_BusMirroring

*Type* NetworkHandleType

*Type* NetworkHandleType

destination bus.

*Comment* Network ID of the bus identified by 'network'.

*Direction* IN

*Variation* – networkId

*Variation* –

*Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-72-5)

*Comment* Returns the network ID of the given network.

*Direction* IN

*Variation* – networkId

*Variation* –

*Comment* Returns the network type of the given network.

*Direction* IN

*Variation* –

*Type* NetworkHandleType

destination bus.

5

— AUTOSAR CONFIDENTIAL —

network

[E\\_NOT\\_OK](#page-72-5)

*Type* uint8 *Direction* OUT

network

network

*Possible Errors* [E\\_OK](#page-72-4)

*Variation* –

*Possible Errors* [E\\_OK](#page-72-4)

*Variation* –

*Parameters*

78 of 117

*Operation* GetNetworkType

*Parameters*

*Operation* GetNetworkId

*Type* uint8 *Direction* IN

4

*Comment* Network type of the bus identified by 'network'.

*Comment* Pointer to where to store the current filter state.

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

*Comment* ComM channel that corresponds to the source bus to which the filter is

networkType

*Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-72-5)

*Comment* Returns the state of a pre-configured filter.

*Direction* IN

*Variation* –

*Variation* –

*Variation* –

[E\\_NOT\\_OK](#page-72-5)

mirrorActive

*Type* boolean *Direction* OUT

*Variation* –

*Comment* Global mirroring state.

*Comment* Returns the global mirroring state.

*Type* uint8 *Direction* IN

*Comment* ID of the filter.

*Type* boolean\* *Direction* OUT

network

filterId

isActive

*Possible Errors* [E\\_OK](#page-72-4)

*Variation* –

*Possible Errors* [E\\_OK](#page-72-4)

*Variation* –

*Possible Errors* [E\\_OK](#page-72-4)

*Parameters*

79 of 117

*Operation* IsMirrorActive

*Parameters*

*Operation* GetStaticFilterState

*Type* [Mirror\\_NetworkType](#page-71-4)

*Type* NetworkHandleType

attached.

*Operation* IsSourceNetworkStarted

*Variation* –

*Possible Errors* [E\\_OK](#page-72-4)

*Operation* Offline

*Variation* – *Possible Errors* [E\\_OK](#page-72-4)

*Variation* –

*Possible Errors* [E\\_OK](#page-72-4)

*Variation* – *Parameters* network

80 of 117

*Operation* SetStaticFilterState

*Parameters*

*Operation* RemoveFilter

network

filterId

*Direction* IN

*Variation* –

*Variation* –

[E\\_NOT\\_OK](#page-72-5)

*Comment* Sets the state of a pre-configured filter.

*Type* uint8 *Direction* IN

*Comment* ID of the filter.

*Parameters*

*Comment* Returns the state of a source bus.

network

*Direction* IN

*Variation* – sourceNetworkStarted *Type* boolean *Direction* OUT

*Variation* –

*Type* NetworkHandleType

inactive.

*Comment* Removes a CAN, LIN, or FlexRay filter that was added at runtime.

*Type* NetworkHandleType

attached.

*Comment* Completely disables any mirroring activities. Source buses are reset to disabled, queued

*Comment* ComM channel corresponding to the source bus that shall be checked.

*Comment* State of a source bus. TRUE: Source bus is active. FALSE: Source bus is

messages are purged, and the destination bus is reset to the default destination. Pre-configured filters are disabled, and filters added at runtime are removed.

*Comment* ComM channel that corresponds to the source bus to which the filter is

5

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

4

*Comment* ComM channel that corresponds to the source bus to which the filter is

*Comment* ComM channel corresponding to the source bus that shall be started.

*Comment* ComM channel corresponding to the source bus that shall be stopped.

Document ID 873: AUTOSAR\_SWS\_BusMirroring

— AUTOSAR CONFIDENTIAL —

*Type* NetworkHandleType

attached.

*Direction* IN

*Variation* –

*Variation* –

*Variation* –

[E\\_NOT\\_OK](#page-72-5)

network

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-72-5)

network

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-72-5)

*Type* boolean *Direction* IN

*Type* uint8 *Direction* IN

*Comment* ID of the filter.

*Comment* TRUE: Activate filter

*Type* NetworkHandleType

*Type* NetworkHandleType

FALSE: Deactivate filter

filderId

isActive

*Possible Errors* [E\\_OK](#page-72-4)

*Variation* –

*Possible Errors* [E\\_OK](#page-72-4)

*Variation* –

*Possible Errors* [E\\_OK](#page-72-4)

*Parameters*

*Parameters*

81 of 117

*Operation* StartSourceNetwork *Comment* Activates a source bus.

*Operation* StopSourceNetwork *Comment* Deactivates a source bus.

*Operation* SwitchDestNetwork

network

*Direction* IN

*Variation* –

*Kind* ProvidedPort *Interface* [MirrorControl](#page-72-6)

*Description* Provided port for the interface MirrorControl.

[E\\_NOT\\_OK](#page-72-5)

*Variation* –

*Possible Errors* [E\\_OK](#page-72-4)

<span id="page-81-0"></span>**8.7.3 Provided Ports**

<span id="page-81-1"></span>**8.7.3.1 MirrorControl**

**[SWS\_Mirror\_01031]** d

*Variation* –

*Name* MirrorControl

*Parameters*

c*()*

c*()*

82 of 117

*Comment* Changes the destination bus to the given ComM channel. The previously active destination bus

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

*Comment* ComM channel corresponding to the destination bus that shall be enabled.

and all source buses are disabled.

*Type* NetworkHandleType

<span id="page-82-0"></span>**9 Sequence Diagrams**

83 of 117

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

*Currently, no sequence diagrams are available.*

<span id="page-83-0"></span>**10 Configuration Specification**

General].

ing module.

<span id="page-83-2"></span>**10.1.1 Mirror**

**Post-Build Variant**

**Supported Config**

**Included Containers**

<span id="page-83-3"></span>**10.1.2 MirrorGeneral**

**Support**

**Variants**

84 of 117

In general, this chapter defines configuration parameters and their clustering into containers. For general information about the definition of containers and parameters, refer to the section 10.1 "Introduction to configuration specification" in [\[2,](#page-9-4) SWS BSW

Section [10.1](#page-83-1) specifies the structure (containers) and the parameters of the Bus Mirror-

The following sections summarize all configuration parameters of the Bus Mirroring module. The detailed meaning of the parameters is described in chapters [7](#page-18-0) and [8.](#page-52-0)

VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-

<span id="page-83-4"></span>containers of the Bus Mirroring module.

Document ID 873: AUTOSAR\_SWS\_BusMirroring

Section [10.2](#page-115-0) lists constraints on the configuration of the Bus Mirroring module.

Section [10.3](#page-116-1) specifies published information of the Bus Mirroring module.

<span id="page-83-1"></span>**10.1 Containers and Configuration Parameters**

**Module Description** Configuration of the Bus Mirroring module.

COMPILE

[MirrorConfigSet](#page-86-1) 1 Contains the configuration parameters and sub

**Description** Contains the general configuration parameters of the module.

— AUTOSAR CONFIDENTIAL —

[MirrorGeneral](#page-83-4) 1 Contains the general configuration parameters of the module.

**Container Name Multiplicity Scope / Dependency**

<span id="page-83-5"></span>true

**Module SWS Item** ECUC\_Mirror\_00001

**SWS Item** [ECUC\_Mirror\_00002]

**Container Name** MirrorGeneral

**Parent Container** [Mirror](#page-83-5)

**Configuration Parameters**

**Module Name** Mirror

**Name** MirrorDevErrorDetect [ECUC\_Mirror\_00003]

**Description** Switches the development error detection and notification on or off.

<span id="page-84-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Reference to EcucPartition, where BusMirroring module is assigned to.

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** Pre-processor switch for enabling version info API support.

**Link time** – **Post-build time** –

**Parent Container** [MirrorGeneral](#page-83-4)

**Type** EcucBooleanParamDef

false

**Name** MirrorVersionInfoApi [ECUC\_Mirror\_00005]

**Name** MirrorEcucPartitionRef [ECUC\_Mirror\_00067]

atp.Status=draft

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [MirrorGeneral](#page-83-4)

**Scope / Dependency** scope: local

**Parent Container** [MirrorGeneral](#page-83-4)

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

85 of 117

**Type** EcucBooleanParamDef

false

**Tags:**

false

false

**Type** Reference to EcucPartition

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Pre-compile time** X All Variants

**Description** Reference to the StbM time base to use for acquiring the time stamps

**Pre-compile time** X All Variants

[MirrorMainFunction](#page-85-1) 1..\* Each element of this container defines one instance of

**Tags:**

**Description** Each element of this container defines one instance of Mirror\_MainFunction.

> **Link time** – **Post-build time** –

Mirror\_MainFunction.

<span id="page-85-1"></span>atp.Status=draft

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

This reference is not required if all destination buses are CAN.

**Link time** – **Post-build time** –

used in the mirroring protocol.

**Type** Symbolic name reference to StbMSynchronizedTimeBase

**Link time** – **Post-build time** –

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [MirrorGeneral](#page-83-4)

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

86 of 117

<span id="page-85-0"></span>**10.1.3 MirrorMainFunction**

**SWS Item** [ECUC\_Mirror\_00068] **Container Name** MirrorMainFunction **Parent Container** [MirrorGeneral](#page-83-4)

**Tags:**

false

atp.Status=draft

**Value**

**Class**

**Name** MirrorStbRef [ECUC\_Mirror\_00065]

false

**Container Name Multiplicity Scope / Dependency**

**Class**

**Name** MirrorMainFunctionPeriod [ECUC\_Mirror\_00070]

seconds.

atp.Status=draft

**Name** MirrorMainPartitionRef [ECUC\_Mirror\_00069]

atp.Status=draft

**Tags:**

false

**Type** Reference to EcucPartition

instance is assigned to.

**Tags:**

false

**Description** Execution cycle of the respective Mirror\_MainFunction instance in

**Pre-compile time** X All Variants

**Description** Reference to EcucPartition, where the according Mirror\_MainFunction

**Pre-compile time** X All Variants

**Description** Contains the configuration parameters and sub containers of the Bus

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-86-1"></span>Mirroring module.

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Parent Container** [MirrorMainFunction](#page-85-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** ]0 .. INF[ **Default Value** 0.05

**Scope / Dependency** scope: local

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Mirror\_00008] **Container Name** MirrorConfigSet

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

<span id="page-86-0"></span>**10.1.4 MirrorConfigSet**

**Configuration Parameters**

**Parent Container** [Mirror](#page-83-5)

**Value**

**Class**

87 of 117

**Parent Container** [MirrorMainFunction](#page-85-1)

**Name** MirrorInitialDestNetworkRef [ECUC\_Mirror\_00007]

the Bus Mirroring module.

**Description** Reference to the destination bus that is selected after initialization of

[MirrorDestNetwork](#page-105-2) 1..\* Destination bus to which frames are sent by the Bus

**Description** Source bus from which frames are received by the Bus Mirroring

Mirroring module. [MirrorSourceNetwork](#page-87-3) 1..\* Source bus from which frames are received by the Bus Mirroring module.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

0..1 Source bus representing a FlexRay network.

<span id="page-87-2"></span>Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Parent Container** [MirrorConfigSet](#page-86-1)

**Scope / Dependency** scope: local

<span id="page-87-0"></span>**10.1.5 MirrorSourceNetwork**

**SWS Item** [ECUC\_Mirror\_00009] **Container Name** MirrorSourceNetwork **Parent Container** [MirrorConfigSet](#page-86-1)

**Type** Reference to MirrorDestNetwork

true

**Container Name Multiplicity Scope / Dependency**

<span id="page-87-3"></span>module.

**Container Name Multiplicity Scope / Dependency**

[MirrorSourceNetworkCan](#page-87-2) 0..1 Source bus representing a CAN network.

[MirrorSourceNetworkLin](#page-95-1) 0..1 Source bus representing a LIN network.

— AUTOSAR CONFIDENTIAL —

true

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

**Post-Build Variant**

**Configuration Class**

**Container Choices**

**Configuration Parameters**

[MirrorSourceNetworkFlex](#page-100-1)

<span id="page-87-1"></span>**10.1.6 MirrorSourceNetworkCan**

**SWS Item** [ECUC\_Mirror\_00010] **Container Name** MirrorSourceNetworkCan

**Multiplicity**

**Multiplicity**

[Ray](#page-100-1)

88 of 117

**Value**

**Class**

**Parent Container** [MirrorSourceNetwork](#page-87-3)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range** 0 .. 255

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

89 of 117

**Range** 0 .. 255 **Default Value** 5

**Scope / Dependency** scope: local

**Parent Container** [MirrorSourceNetworkCan](#page-87-2)

**Type** EcucIntegerParamDef

false

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Description** Source bus representing a CAN network.

**Name** MirrorNetworkId [ECUC\_Mirror\_00012]

**Parent Container** [MirrorSourceNetworkCan](#page-87-2) **Description** Network ID of the bus.

true

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-88-0"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Name** MirrorSourceMaxDynamicFilters [ECUC\_Mirror\_00013]

Mirror\_AddXxxFilter().

**Description** Maximum number of filters that can be dynamically added using

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

true

**Name** MirrorComMNetworkHandleRef [ECUC\_Mirror\_00064]

**Description** Reference to the ComMChannel that represents the bus.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

0..\* Rule for remapping a set of CAN IDs.

<span id="page-89-2"></span>0..\* Rule for remapping a single CAN ID.

**Pre-compile time** X VARIANT-PRE-COMPILE

0..1 Pre-configured mask based filter for CAN frames.

<span id="page-89-4"></span>Document ID 873: AUTOSAR\_SWS\_BusMirroring

0..1 Pre-configured range filter for CAN frames.

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Type** Symbolic name reference to ComMChannel

<span id="page-89-3"></span>false

**Container Name Multiplicity Scope / Dependency**

**Description** Pre-configured filter for CAN frames.

**Container Name Multiplicity Scope / Dependency**

true

[MirrorSourceCanFilter](#page-89-2) 0..255 Pre-configured filter for CAN frames.

**Parent Container** [MirrorSourceNetworkCan](#page-87-2)

**Multiplicity** 1

**Scope / Dependency** scope: local

**Post-Build Variant**

**Value Configuration**

**Included Containers**

[MirrorSourceCanMask](#page-93-1) [BasedIdMapping](#page-93-1)

**Post-Build Variant**

**Configuration Class**

**Container Choices**

[MirrorSourceCanFilter](#page-91-1)

[MirrorSourceCanFilter](#page-89-4)

<span id="page-89-1"></span>**10.1.8 MirrorSourceCanFilterRange**

**SWS Item** [ECUC\_Mirror\_00015] **Container Name** MirrorSourceCanFilterRange

**Parent Container** [MirrorSourceCanFilter](#page-89-2)

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

[Mask](#page-91-1)

[Range](#page-89-4)

90 of 117

[MirrorSourceCanSingleId](#page-92-1)

<span id="page-89-0"></span>**10.1.7 MirrorSourceCanFilter**

**SWS Item** [ECUC\_Mirror\_00014] **Container Name** MirrorSourceCanFilter **Parent Container** [MirrorSourceNetworkCan](#page-87-2)

**Value**

**Class**

[Mapping](#page-92-1)

**Description** Pre-configured range filter for CAN frames.

**Name** MirrorSourceCanFilterId [ECUC\_Mirror\_00018]

**Description** Unique identifier of the pre-configured CAN filter.

**Name** MirrorSourceCanFilterLower [ECUC\_Mirror\_00016]

**Name** MirrorSourceCanFilterUpper [ECUC\_Mirror\_00017]

**Description** Highest CAN ID that is accepted by the filter.

**Description** Lowest CAN ID that is accepted by the filter.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-90-1"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-90-0"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

true

**Parent Container** [MirrorSourceCanFilterRange](#page-89-4)

true

**Parent Container** [MirrorSourceCanFilterRange](#page-89-4)

true

**Parent Container** [MirrorSourceCanFilterRange](#page-89-4)

true

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range** 0 .. 255

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value**

91 of 117

**Value Configuration**

**Value**

**Class**

**Value Configuration**

**Value**

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Value Configuration**

**No Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Default Value**

92 of 117

**Value Configuration**

**Value**

**Class**

**Scope / Dependency** scope: local

<span id="page-91-0"></span>**10.1.9 MirrorSourceCanFilterMask**

**SWS Item** [ECUC\_Mirror\_00019] **Container Name** MirrorSourceCanFilterMask **Parent Container** [MirrorSourceCanFilter](#page-89-2)

<span id="page-91-1"></span>true

**Parent Container** [MirrorSourceCanFilterMask](#page-91-1) **Description** Value to match masked CAN IDs.

true

**Parent Container** [MirrorSourceCanFilterMask](#page-91-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Scope / Dependency** scope: local

**Multiplicity** 1

**Description** Pre-configured mask based filter for CAN frames.

**Name** MirrorSourceCanFilterCanIdCode [ECUC\_Mirror\_00020]

**Name** MirrorSourceCanFilterCanIdMask [ECUC\_Mirror\_00021]

— AUTOSAR CONFIDENTIAL —

<span id="page-91-2"></span>Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Description** Mask applied to CAN IDs before comparison.

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Name** MirrorSourceCanSingleIdMappingDestCanId [ECUC\_Mirror\_00024]

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity**

**Multiplicity**

93 of 117

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: ECU

<span id="page-92-0"></span>**10.1.10 MirrorSourceCanSingleIdMapping**

**SWS Item** [ECUC\_Mirror\_00022]

**Parent Container** [MirrorSourceNetworkCan](#page-87-2)

**Container Name** MirrorSourceCanSingleIdMapping

**Description** Rule for remapping a single CAN ID.

<span id="page-92-1"></span>true

**Parent Container** [MirrorSourceCanSingleIdMapping](#page-92-1)

**Description** Mapped CAN ID.

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

true

**Parent Container** [MirrorSourceCanFilterMask](#page-91-1)

true

**Name** MirrorSourceCanFilterId [ECUC\_Mirror\_00018]

**Description** Unique identifier of the pre-configured CAN filter.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Value**

**Class**

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

94 of 117

**Value**

**Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Description** Original CAN ID.

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

true

**Parent Container** [MirrorSourceCanSingleIdMapping](#page-92-1)

true

<span id="page-93-0"></span>**10.1.11 MirrorSourceCanMaskBasedIdMapping**

**Container Name** MirrorSourceCanMaskBasedIdMapping

**Description** Rule for remapping a set of CAN IDs.

<span id="page-93-1"></span>true

**SWS Item** [ECUC\_Mirror\_00025]

**Parent Container** [MirrorSourceNetworkCan](#page-87-2)

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Name** MirrorSourceCanSingleIdMappingSourceCanId [ECUC\_Mirror\_00023]

**Value**

**Class**

**Name** MirrorSourceCanMaskBasedIdMappingDestBaseId [ECUC\_Mirror\_00028]

the mapped CAN ID.

**Name** MirrorSourceCanMaskBasedIdMappingSourceCanIdCode [ECUC\_Mirror\_00026]

**Name** MirrorSourceCanMaskBasedIdMappingSourceCanIdMask [ECUC\_Mirror\_00027]

**Description** Mask applied to original CAN IDs before comparison.

**Description** Base ID merged with the masked parts of the original CAN ID to form

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Parent Container** [MirrorSourceCanMaskBasedIdMapping](#page-93-1)

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

true

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

95 of 117

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

true

**Parent Container** [MirrorSourceCanMaskBasedIdMapping](#page-93-1)

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

true

**Parent Container** [MirrorSourceCanMaskBasedIdMapping](#page-93-1) **Description** Value to match masked original CAN IDs.

**No Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range** 0 .. 255

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: local

**Multiplicity** 1

**Parent Container** [MirrorSourceNetworkLin](#page-95-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

true

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

96 of 117

**Value Configuration**

**Value**

**Class**

<span id="page-95-0"></span>**10.1.12 MirrorSourceNetworkLin**

**SWS Item** [ECUC\_Mirror\_00029] **Container Name** MirrorSourceNetworkLin **Parent Container** [MirrorSourceNetwork](#page-87-3)

**Description** Source bus representing a LIN network.

**Name** MirrorNetworkId [ECUC\_Mirror\_00012]

true

**Name** MirrorSourceLinToCanBaseId [ECUC\_Mirror\_00041]

**Description** Base ID merged with the LIN frame ID to form the CAN ID.

**Parent Container** [MirrorSourceNetworkLin](#page-95-1) **Description** Network ID of the bus.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-95-1"></span>true

**Name** MirrorSourceMaxDynamicFilters [ECUC\_Mirror\_00013]

Mirror\_AddXxxFilter().

**Description** Maximum number of filters that can be dynamically added using

**Post-build time** –

**Name** MirrorComMNetworkHandleRef [ECUC\_Mirror\_00064]

**Description** Reference to the ComMChannel that represents the bus.

**Type** Symbolic name reference to ComMChannel

false

**Container Name Multiplicity Scope / Dependency**

**Description** Pre-configured filter for LIN frames.

true

[MirrorSourceLinFilter](#page-96-1) 0..255 Pre-configured filter for LIN frames.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

<span id="page-96-1"></span>0..\* Rule for mapping a LIN frame ID to a special CAN ID.

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-96-2"></span>VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [MirrorSourceNetworkLin](#page-95-1)

**Type** EcucIntegerParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 255 **Default Value** 5

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

<span id="page-96-0"></span>**10.1.13 MirrorSourceLinFilter**

**SWS Item** [ECUC\_Mirror\_00030] **Container Name** MirrorSourceLinFilter **Parent Container** [MirrorSourceNetworkLin](#page-95-1)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

[MirrorSourceLinToCanId](#page-99-2)

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

97 of 117

**Value**

**Class**

[Mapping](#page-99-2)

**Parent Container** [MirrorSourceNetworkLin](#page-95-1)

0..1 Pre-configured mask based filter for LIN frames.

<span id="page-97-1"></span>0..1 Pre-configured range filter for LIN frames.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-97-2"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Configuration Parameters**

**Container Name Multiplicity Scope / Dependency**

**Description** Pre-configured range filter for LIN frames.

**Name** MirrorSourceLinFilterId [ECUC\_Mirror\_00034]

**Description** Unique identifier of the pre-configured LIN filter.

**Name** MirrorSourceLinFilterLower [ECUC\_Mirror\_00032]

**Description** Lowest frame ID that is accepted by the filter.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

true

**Parent Container** [MirrorSourceLinFilterRange](#page-97-1)

true

**Parent Container** [MirrorSourceLinFilterRange](#page-97-1)

true

**Type** EcucIntegerParamDef

**Container Choices**

[MirrorSourceLinFilter](#page-98-1)

[MirrorSourceLinFilter](#page-97-1)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range** 0 .. 255

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Range** 0 .. 63

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value**

98 of 117

**Value Configuration**

**Value**

**Class**

<span id="page-97-0"></span>**10.1.14 MirrorSourceLinFilterRange**

**SWS Item** [ECUC\_Mirror\_00031] **Container Name** MirrorSourceLinFilterRange

**Parent Container** [MirrorSourceLinFilter](#page-96-1)

[Mask](#page-98-1)

[Range](#page-97-1)

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-98-2"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Name** MirrorSourceLinFilterUpper [ECUC\_Mirror\_00033]

**Description** Highest frame ID that is accepted by the filter.

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range** 0 .. 255

**Multiplicity**

**Multiplicity**

**Default Value**

99 of 117

**Value**

**Class**

**Range** 0 .. 63

**Scope / Dependency** scope: local

<span id="page-98-0"></span>**10.1.15 MirrorSourceLinFilterMask**

**SWS Item** [ECUC\_Mirror\_00035] **Container Name** MirrorSourceLinFilterMask **Parent Container** [MirrorSourceLinFilter](#page-96-1)

<span id="page-98-1"></span>true

**Parent Container** [MirrorSourceLinFilterMask](#page-98-1)

**Description** Pre-configured mask based filter for LIN frames.

**Name** MirrorSourceLinFilterId [ECUC\_Mirror\_00034]

**Description** Unique identifier of the pre-configured LIN filter.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Parent Container** [MirrorSourceLinFilterRange](#page-97-1)

true

**Type** EcucIntegerParamDef

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

<span id="page-99-2"></span>Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-99-1"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

100 of 117

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 63

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 0 .. 63

**Scope / Dependency** scope: local

<span id="page-99-0"></span>**10.1.16 MirrorSourceLinToCanIdMapping**

**SWS Item** [ECUC\_Mirror\_00038]

**Parent Container** [MirrorSourceNetworkLin](#page-95-1)

**Container Name** MirrorSourceLinToCanIdMapping

true

**Parent Container** [MirrorSourceLinFilterMask](#page-98-1)

**Type** EcucIntegerParamDef

**Description** Value to match masked frame IDs.

true

**Parent Container** [MirrorSourceLinFilterMask](#page-98-1)

true

**Type** EcucIntegerParamDef

**Name** MirrorSourceLinFilterLinIdCode [ECUC\_Mirror\_00036]

**Name** MirrorSourceLinFilterLinIdMask [ECUC\_Mirror\_00037]

**Description** Mask applied to frame IDs before comparison.

**Value**

**Class**

**Description** Rule for mapping a LIN frame ID to a special CAN ID.

**Name** MirrorSourceLinToCanIdMappingCanId [ECUC\_Mirror\_00040]

**Name** MirrorSourceLinToCanIdMappingLinId [ECUC\_Mirror\_00039]

**Description** Frame ID which is excluded from the range mapping.

**Description** CAN ID which lies outside of the range mapping.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

<span id="page-100-1"></span>Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-100-2"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-100-3"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

true

**Parent Container** [MirrorSourceLinToCanIdMapping](#page-99-2)

true

**Parent Container** [MirrorSourceLinToCanIdMapping](#page-99-2)

true

**Type** EcucIntegerParamDef

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 0 .. 63

**Scope / Dependency** scope: local

<span id="page-100-0"></span>**10.1.17 MirrorSourceNetworkFlexRay**

**SWS Item** [ECUC\_Mirror\_00042]

**Container Name** MirrorSourceNetworkFlexRay

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

101 of 117

**Value Configuration**

**Value**

**Class**

**Parent Container** [MirrorSourceNetwork](#page-87-3)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range** 0 .. 255

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

102 of 117

**Range** 0 .. 255 **Default Value** 5

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Description** Source bus representing a FlexRay network.

**Name** MirrorNetworkId [ECUC\_Mirror\_00012]

**Parent Container** [MirrorSourceNetworkFlexRay](#page-100-1)

true

**Parent Container** [MirrorSourceNetworkFlexRay](#page-100-1)

false

**Type** EcucIntegerParamDef

**Description** Network ID of the bus.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-101-0"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Name** MirrorSourceMaxDynamicFilters [ECUC\_Mirror\_00013]

Mirror\_AddXxxFilter().

**Description** Maximum number of filters that can be dynamically added using

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

true

**Name** MirrorComMNetworkHandleRef [ECUC\_Mirror\_00064]

**Description** Reference to the ComMChannel that represents the bus.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-102-1"></span>0..255 Pre-configured filter for FlexRay frames.

**Pre-compile time** X VARIANT-PRE-COMPILE

FlexRay channel A only.

FlexRay channel A and B.

FlexRay channel B only.

Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Name** MirrorSourceFlexRayFilterChannelAssignment [ECUC\_Mirror\_00049]

— AUTOSAR CONFIDENTIAL —

**Type** Symbolic name reference to ComMChannel

**Parent Container** [MirrorSourceNetworkFlexRay](#page-100-1)

<span id="page-102-2"></span>false

**Container Name Multiplicity Scope / Dependency**

**Description** Pre-configured filter for FlexRay frames.

**Description** FlexRay channels accepted by the filter.

MIRROR\_FR\_CHANNEL\_

MIRROR\_FR\_CHANNEL\_

true

**Parent Container** [MirrorSourceFlexRayFilter](#page-102-1)

**Type** EcucEnumerationParamDef **Range** MIRROR\_FR\_CHANNEL\_ A

AB

B

true

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-102-0"></span>**10.1.18 MirrorSourceFlexRayFilter**

**SWS Item** [ECUC\_Mirror\_00043] **Container Name** MirrorSourceFlexRayFilter **Parent Container** [MirrorSourceNetworkFlexRay](#page-100-1)

**Post-Build Variant**

**Value Configuration**

**Included Containers**

[MirrorSourceFlexRay](#page-102-1)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value**

103 of 117

**Multiplicity**

**Multiplicity**

**Value**

**Class**

[Filter](#page-102-1)

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-103-1"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-103-0"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Name** MirrorSourceFlexRayFilterCycleRepetition [ECUC\_Mirror\_00048]

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value**

104 of 117

**Value Configuration**

**Value**

**Class**

**Value Configuration**

**Value**

**Class**

**Range** 1 .. 64

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 0 .. 255

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Range** 0 .. 63

**Parent Container** [MirrorSourceFlexRayFilter](#page-102-1)

**Type** EcucIntegerParamDef

**Description** Cycle repetition of accepted cycles.

true

**Parent Container** [MirrorSourceFlexRayFilter](#page-102-1)

true

**Parent Container** [MirrorSourceFlexRayFilter](#page-102-1)

true

**Type** EcucIntegerParamDef

**Name** MirrorSourceFlexRayFilterId [ECUC\_Mirror\_00050]

**Description** Unique identifier of the pre-configured FlexRay filter.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Name** MirrorSourceFlexRayFilterLowerBaseCycle [ECUC\_Mirror\_00046]

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Description** Lowest base cycle number that is accepted by the filter.

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-104-1"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-104-2"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Name** MirrorSourceFlexRayFilterUpperBaseCycle [ECUC\_Mirror\_00047]

**Description** Highest base cycle number that is accepted by the filter.

**Name** MirrorSourceFlexRayFilterUpperSlot [ECUC\_Mirror\_00045]

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-104-0"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Name** MirrorSourceFlexRayFilterLowerSlot [ECUC\_Mirror\_00044]

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value**

105 of 117

**Value Configuration**

**Value**

**Class**

**Value Configuration**

**Value**

**Class**

**Range** 1 .. 2047

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 0 .. 63

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 1 .. 2047

**Parent Container** [MirrorSourceFlexRayFilter](#page-102-1)

true

**Parent Container** [MirrorSourceFlexRayFilter](#page-102-1)

true

**Parent Container** [MirrorSourceFlexRayFilter](#page-102-1)

true

**Type** EcucIntegerParamDef

**Description** Highest slot ID that is accepted by the filter.

**Type** EcucIntegerParamDef

**Type** EcucIntegerParamDef

**Description** Lowest slot ID that is accepted by the filter.

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** Destination bus to which frames are sent by the Bus Mirroring module.

[MirrorDestNetworkCan](#page-105-3) 0..1 Destination bus representing a CAN network.

[MirrorDestNetworkIp](#page-109-1) 0..1 Destination bus representing an IP network.

**Description** Destination bus representing a CAN network.

<span id="page-105-3"></span>true

[MirrorDestNetworkCdd](#page-110-1) 0..1 Destination bus representing a user defined network.

**Pre-compile time** X VARIANT-PRE-COMPILE

0..1 Destination bus representing a FlexRay network.

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Value Configuration**

**No Included Containers**

**Post-Build Variant**

**Configuration Class**

**Container Choices**

[MirrorDestNetworkFlex](#page-107-1)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

106 of 117

<span id="page-105-1"></span>**10.1.20 MirrorDestNetworkCan**

**SWS Item** [ECUC\_Mirror\_00052] **Container Name** MirrorDestNetworkCan **Parent Container** [MirrorDestNetwork](#page-105-2)

[Ray](#page-107-1)

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

<span id="page-105-0"></span>**10.1.19 MirrorDestNetwork**

**SWS Item** [ECUC\_Mirror\_00051] **Container Name** MirrorDestNetwork **Parent Container** [MirrorConfigSet](#page-86-1)

<span id="page-105-2"></span>true

**Container Name Multiplicity Scope / Dependency**

**Scope / Dependency** scope: local

**Class**

**Name** MirrorDestQueueSize [ECUC\_Mirror\_00054]

<span id="page-106-0"></span>destination bus.

**Description** Number of frames that can be stored in the output queue for the

**Post-build time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-106-1"></span>If configured, a status frame will be sent on the CAN destination bus

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

that contains the state of all active source buses.

VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [MirrorDestNetworkCan](#page-105-3)

**Type** EcucIntegerParamDef

false

**Name** MirrorNetworkId [ECUC\_Mirror\_00012]

true

**Name** MirrorStatusCanId [ECUC\_Mirror\_00061]

**Description** CAN ID of the CAN status frame.

true

**Multiplicity** 1

**Default Value** 20

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

107 of 117

**Parent Container** [MirrorDestNetworkCan](#page-105-3)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [MirrorDestNetworkCan](#page-105-3) **Description** Network ID of the bus.

**Name** MirrorComMNetworkHandleRef [ECUC\_Mirror\_00064]

**Description** Reference to the ComMChannel that represents the bus.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

[MirrorDestPdu](#page-112-1) 1 I-PDU used for transmission of the mirrored frames on

<span id="page-107-1"></span>the destination bus.

**Type** Symbolic name reference to ComMChannel

<span id="page-107-2"></span>false

**Container Name Multiplicity Scope / Dependency**

**Description** Destination bus representing a FlexRay network.

**Name** MirrorDestQueueSize [ECUC\_Mirror\_00054]

destination bus.

**Description** Number of frames that can be stored in the output queue for the

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

**Parent Container** [MirrorDestNetworkCan](#page-105-3)

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-107-0"></span>**10.1.21 MirrorDestNetworkFlexRay**

**SWS Item** [ECUC\_Mirror\_00058] **Container Name** MirrorDestNetworkFlexRay

true

**Parent Container** [MirrorDestNetworkFlexRay](#page-107-1)

false

**Type** EcucIntegerParamDef

**Parent Container** [MirrorDestNetwork](#page-105-2)

**Post-Build Variant**

**Value Configuration**

**Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default Value** 20

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

108 of 117

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Name** MirrorDestTransmissionDeadline [ECUC\_Mirror\_00059]

**Description** Time in seconds after which the collection of source frames into the

stamp overflows after 655.35ms.

destination frame stopped and the frame is sent at the latest.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Name** MirrorComMNetworkHandleRef [ECUC\_Mirror\_00064]

**Description** Reference to the ComMChannel that represents the bus.

**Type** Symbolic name reference to ComMChannel

If omitted, destination frames are only sent when full or when the time

**Parent Container** [MirrorDestNetworkFlexRay](#page-107-1)

**Type** EcucFloatParamDef **Range** [0.001 .. 0.655]

true

**Name** MirrorNetworkId [ECUC\_Mirror\_00012]

**Parent Container** [MirrorDestNetworkFlexRay](#page-107-1) **Description** Network ID of the bus.

true

**Parent Container** [MirrorDestNetworkFlexRay](#page-107-1)

false

**Multiplicity** 0..1

**Default Value** 0.1

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

109 of 117

**Scope / Dependency** scope: local

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

the destination bus. For FlexRay, an arbitrary number of

**Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default Value** 20

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

110 of 117

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default Value** 0.1

**Parent Container** [MirrorDestNetworkIp](#page-109-1)

**Type** EcucFloatParamDef **Range** [0.001 .. 0.655]

**Multiplicity**

**Multiplicity**

<span id="page-109-0"></span>**10.1.22 MirrorDestNetworkIp**

**SWS Item** [ECUC\_Mirror\_00060] **Container Name** MirrorDestNetworkIp **Parent Container** [MirrorDestNetwork](#page-105-2)

**Parent Container** [MirrorDestNetworkIp](#page-109-1)

**Type** EcucIntegerParamDef

false

**Container Name Multiplicity Scope / Dependency**

**Description** Destination bus representing an IP network.

**Name** MirrorDestQueueSize [ECUC\_Mirror\_00054]

<span id="page-109-3"></span>destination bus.

**Description** Number of frames that can be stored in the output queue for the

**Post-build time** –

**Description** Time in seconds after which the collection of source frames into the

— AUTOSAR CONFIDENTIAL —

stamp overflows after 655.35ms.

**Name** MirrorDestTransmissionDeadline [ECUC\_Mirror\_00059]

true

[MirrorDestPduFlexRay](#page-114-1) 1..\* I-PDU used for transmission of the mirrored frames on

<span id="page-109-1"></span>I-PDUs can be configured.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

destination frame stopped and the frame is sent at the latest.

If omitted, destination frames are only sent when full or when the time

<span id="page-109-2"></span>VARIANT-POST-BUILD

Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

[MirrorDestPdu](#page-112-1) 1 I-PDU used for transmission of the mirrored frames on

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-110-1"></span>the destination bus.

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Name** MirrorComMNetworkHandleRef [ECUC\_Mirror\_00064]

**Description** Reference to the ComMChannel that represents the bus.

**Type** Symbolic name reference to ComMChannel

false

**Container Name Multiplicity Scope / Dependency**

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: local

<span id="page-110-0"></span>**10.1.23 MirrorDestNetworkCdd**

**SWS Item** [ECUC\_Mirror\_00062] **Container Name** MirrorDestNetworkCdd **Parent Container** [MirrorDestNetwork](#page-105-2)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

**Value**

**Class**

111 of 117

**Parent Container** [MirrorDestNetworkIp](#page-109-1)

**Parent Container** [MirrorDestNetworkIp](#page-109-1) **Description** Network ID of the bus.

true

**Name** MirrorNetworkId [ECUC\_Mirror\_00012]

true

**Value**

**Class**

**Description** Destination bus representing a user defined network.

**Name** MirrorDestQueueSize [ECUC\_Mirror\_00054]

destination bus.

**Description** Number of frames that can be stored in the output queue for the

**Post-build time** –

**Description** Time in seconds after which the collection of source frames into the

stamp overflows after 655.35ms.

**Name** MirrorDestTransmissionDeadline [ECUC\_Mirror\_00059]

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

destination frame stopped and the frame is sent at the latest.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

If omitted, destination frames are only sent when full or when the time

VARIANT-POST-BUILD

Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

true

**Parent Container** [MirrorDestNetworkCdd](#page-110-1)

**Type** EcucIntegerParamDef

false

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default Value** 20

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default Value** 0.1

**Scope / Dependency** scope: local

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

112 of 117

**Parent Container** [MirrorDestNetworkCdd](#page-110-1)

**Type** EcucFloatParamDef **Range** [0.001 .. 0.655]

true

**Multiplicity**

**Multiplicity**

**Name** MirrorNetworkId [ECUC\_Mirror\_00012]

true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Name** MirrorComMNetworkHandleRef [ECUC\_Mirror\_00064]

**Description** Reference to the ComMChannel that represents the bus.

**Type** Symbolic name reference to ComMChannel

false

**Container Name Multiplicity Scope / Dependency**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

[MirrorDestPdu](#page-112-1) 1 I-PDU used for transmission of the mirrored frames on

**Parent Container** [MirrorDestNetworkCan,](#page-105-3) [MirrorDestNetworkCdd,](#page-110-1) [MirrorDestNetworkIp](#page-109-1) **Description** I-PDU used for transmission of the mirrored frames on the destination

— AUTOSAR CONFIDENTIAL —

<span id="page-112-1"></span>the destination bus.

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Parent Container** [MirrorDestNetworkCdd](#page-110-1) **Description** Network ID of the bus.

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Mirror\_00055]

bus.

true

**Container Name** MirrorDestPdu

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

<span id="page-112-0"></span>**10.1.24 MirrorDestPdu**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

113 of 117

**Value**

**Class**

**Parent Container** [MirrorDestNetworkCdd](#page-110-1)

**Name** MirrorDestPduId [ECUC\_Mirror\_00057]

<span id="page-113-2"></span>false

**Description** I-PDU identifier used for TxConfirmation from PduR.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

<span id="page-113-1"></span>• true: The I-PDU is transmitted using TriggerTransmit.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Link time** X VARIANT-LINK-TIME,

<span id="page-113-0"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

• false: The I-PDU is transmitted directly with the Transmit call.

**Link time** – **Post-build time** –

**Name** MirrorDestPduUsesTriggerTransmit [ECUC\_Mirror\_00063]

**Description** Switches transmission via TriggerTransmit.

**Parent Container** [MirrorDestPdu](#page-112-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parent Container** [MirrorDestPdu](#page-112-1)

**Scope / Dependency** scope: local

**Parent Container** [MirrorDestPdu](#page-112-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

114 of 117

**Type** EcucBooleanParamDef

true

**Name** MirrorDestPduRef [ECUC\_Mirror\_00056]

false

**Description** Reference to the Pdu object representing the I-PDU.

**Post-build time** –

— AUTOSAR CONFIDENTIAL —

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

<span id="page-114-0"></span>**10.1.25 MirrorDestPduFlexRay**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

115 of 117

**Parent Container** [MirrorDestPduFlexRay](#page-114-1)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

true

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**SWS Item** [ECUC\_Mirror\_00066] **Container Name** MirrorDestPduFlexRay **Parent Container** [MirrorDestNetworkFlexRay](#page-107-1)

**Parent Container** [MirrorDestPduFlexRay](#page-114-1)

true

**Name** MirrorDestPduId [ECUC\_Mirror\_00057]

false

**Description** I-PDU identifier used for TxConfirmation from PduR.

**Description** I-PDU used for transmission of the mirrored frames on the destination

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

• true: The I-PDU is transmitted using TriggerTransmit.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

— AUTOSAR CONFIDENTIAL —

• false: The I-PDU is transmitted directly with the Transmit call.

Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Link time** – **Post-build time** –

**Name** MirrorDestPduUsesTriggerTransmit [ECUC\_Mirror\_00063]

**Description** Switches transmission via TriggerTransmit.

<span id="page-114-1"></span>bus. For FlexRay, an arbitrary number of I-PDUs can be configured.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

VARIANT-POST-BUILD

Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Name** MirrorDestPduRef [ECUC\_Mirror\_00056]

false

**Description** Reference to the Pdu object representing the I-PDU.

**Post-build time** –

This section lists configuration constraints for the the [MirrorDestPdu](#page-112-1)s of the sup-

<span id="page-115-3"></span>**[SWS\_Mirror\_CONSTR\_00001]** dThe [MirrorDestPdu](#page-112-1) of a [MirrorDestNetwork-](#page-105-3)[Can](#page-105-3) requires a MetaDataItem of MetaDataItemType CAN\_ID\_32. The CanIfTxPduCanIdMask of the corresponding CanIfTxPduCfg shall be 0.c*[\(SRS\\_Mirror\\_-](#page-13-1)*

This way, the Bus Mirroring module can transmit CAN destination frames with any CAN

**[SWS\_Mirror\_CONSTR\_00002]** dThe CanFdPaddingValue that is used to transmit the PDU referenced by [MirrorDestPduRef](#page-113-0) for a CAN-FD destination bus shall be set to 0 to ensure that the [NetworkStateAvailable](#page-36-16) of a CAN status item is 0 if the status item has not been written by the Bus Mirroring module but lies in a padded

To avoid padding, the [MirrorDestPdu](#page-112-1) used for a FlexRay destination bus shall be

— AUTOSAR CONFIDENTIAL —

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [MirrorDestPduFlexRay](#page-114-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-115-0"></span>**10.2 Configuration Constraints**

region of the status frame.c*[\(SRS\\_Mirror\\_00001\)](#page-13-1)*

<span id="page-115-2"></span>**10.2.2 FlexRay Destination Bus**

<span id="page-115-5"></span>placed on dynamic frames.

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

ported destination buses.

<span id="page-115-1"></span>**10.2.1 CAN Destination Bus**

**Value**

**Class**

*[00001\)](#page-13-1)*

116 of 117

<span id="page-115-4"></span>ID.

**[SWS\_Mirror\_CONSTR\_00004]** dFrIfAllowDynamicLSduLength shall be set to true for all FrIfFrameStructures that contain FrIfTxPdus referenced by a [Mir-](#page-112-1)

According to [SWS\_FrIf\_05092], a FlexRay PDU with dynamic length must be placed

In principal, when a serialized frame is received by an ECU that features Bus Mirroring, it would be nice to merge it into the stream of serialized messages created by the Bus Mirroring module. But as declared section [4.1,](#page-10-1) this would mean that the Bus Mirroring module would have to first de-serialize the received message and then re-serialize the elements of the message, which would be quite complicated and expensive regarding run-time, and it would require an extended configuration because the mirroring could not discern serialized frames from other frames that accidentally could be interpreted

Note that this scenario can only happen on a FlexRay source bus, because IP/Ethernet

If a [MirrorSourceFlexRayFilter](#page-102-1) accepts the serialized frames, they will therefore be packed as a single frame into the serialized destination frame, resulting in a nested serialization. To avoid such a nested serialization, it should be avoided that serialized frames are accepted by the Bus Mirroring module by setting the FlexRay frame filters

**[SWS\_Mirror\_CONSTR\_00003]** dThe configured [MirrorSourceFlexRayFilter](#page-102-1)s shall be configured such that they do not include serialized frames transmitted on the

Instead, a direct routing of the serialized frame should be configured using PduR, resulting in additional PDUs which could carry serialized frames on the destination bus.

For details, refer to the section 10.3 "Published Information" in [\[2,](#page-9-4) SWS BSW General].

— AUTOSAR CONFIDENTIAL —

Document ID 873: AUTOSAR\_SWS\_BusMirroring

and proprietary networks cannot be configured as source buses.

[rorDestPdu](#page-112-1) of a [MirrorDestNetworkFlexRay](#page-107-1).c*[\(SRS\\_Mirror\\_00001\)](#page-13-1)*

at the end of a FlexRay frame, or must be the only PDU within the frame.

<span id="page-116-0"></span>**10.2.3 Mirroring of Serialized Frames**

as serialized frames.

<span id="page-116-2"></span>accordingly.

117 of 117

source bus.c*[\(SRS\\_Mirror\\_00001\)](#page-13-1)*

<span id="page-116-1"></span>**10.3 Published Information**