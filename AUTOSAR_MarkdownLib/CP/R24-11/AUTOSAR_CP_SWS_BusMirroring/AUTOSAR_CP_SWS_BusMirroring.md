• Support for serialization to CAN FD

• Changed document name to include

• Removed direct references to tables

• Added information about automatic

• [Mirror\\_NetworkType](#page-84-0) changed to

handle IDs to configuration

• Added detailed change history

• Improved structure of error sections

• Replaced error descriptions with

• Multi-partition support finalized

• Replaced Mirror\_CanIdType and

Mirror\_FlexRayChannelType by native

<span id="page-0-0"></span>**Document Title** Specification of Bus Mirroring

**Document Change History**

"CP"

uint8

from SWS items

• Support for CAN XL

generated tables

types

5

1 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 873

• Added multi-partition support {DRAFT}

• Changed Document Status from Final to

• Fixed configurable number of PDUs

• Reworked requirements to avoid

references to sections

published

• Initial release

4

2 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2018-10-31 4.4.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and Functional Overview](#page-9-0) 10

[2 Acronyms and Abbreviations](#page-10-0) 11

[3 Related Documentation](#page-11-0) 12

[4 Constraints and Assumptions](#page-12-0) 13

[5 Dependencies to Other Modules](#page-14-0) 15

[6 Requirements Tracing](#page-16-0) 17

[7 Functional Specification](#page-19-0) 20

[7.1 Overview](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2 Module Handling](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.1 Initialization](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.2 Timing Related Functionality](#page-21-0) . . . . . . . . . . . . . . . . . . 22 [7.2.3 Selection of Active Source Buses](#page-21-1) . . . . . . . . . . . . . . . 22 [7.2.4 Switching the Destination Bus](#page-22-0) . . . . . . . . . . . . . . . . . 23 [7.2.5 Controlling Frame Filters](#page-23-0) . . . . . . . . . . . . . . . . . . . . 24 [7.3 Access to Source Buses](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.3.1 Access to CAN and CAN FD](#page-24-1) . . . . . . . . . . . . . . . . . . 25 [7.3.1.1 CAN Source Bus Activation](#page-24-2) . . . . . . . . . . . . . . 25 [7.3.1.2 CAN Frame Acquisition](#page-25-0) . . . . . . . . . . . . . . . . 26 [7.3.1.3 CAN Frame Filters](#page-26-0) . . . . . . . . . . . . . . . . . . . 27 [7.3.1.4 CAN Status Acquisition](#page-26-1) . . . . . . . . . . . . . . . . 27 [7.3.2 Access to LIN](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.3.2.1 LIN Source Bus Activation](#page-27-1) . . . . . . . . . . . . . . . 28 [7.3.2.2 LIN Frame Acquisition](#page-28-0) . . . . . . . . . . . . . . . . . 29 [7.3.2.3 LIN Frame Filters](#page-28-1) . . . . . . . . . . . . . . . . . . . . 29 [7.3.2.4 LIN Status Acquisition](#page-29-0) . . . . . . . . . . . . . . . . . 30 [7.3.3 Access to FlexRay](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.3.3.1 FlexRay Source Bus Activation](#page-30-0) . . . . . . . . . . . . 31 [7.3.3.2 FlexRay Frame Acquisition](#page-30-1) . . . . . . . . . . . . . . 31 [7.3.3.3 FlexRay Frame Filters](#page-31-0) . . . . . . . . . . . . . . . . . 32 [7.3.3.4 FlexRay Status Acquisition](#page-32-0) . . . . . . . . . . . . . . 33

[7.4 Serialized Mirroring](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.4.1 Handling of Destination Frames](#page-33-1) . . . . . . . . . . . . . . . . 34

4 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

[3.1 Input Documents & Related Standards and Norms](#page-11-1) . . . . . . . . . . . 12 [3.2 Related Specification](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[4.1 Limitations](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2 Applicability to Car Domains](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . 14

[5.1 File Structure](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.1.1 Code File Structure](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . 15 [5.1.2 Header File Structure](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . 15

**Contents**

[7.4.1.1 Creation](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.4.1.2 Queueing](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.4.1.3 Transmission](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . 37 [7.4.2 Mirroring Protocol](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.4.2.1 Header Layout](#page-39-0) . . . . . . . . . . . . . . . . . . . . . 40

[7.4.2.2 Data Item Layout](#page-41-1) . . . . . . . . . . . . . . . . . . . . 42

[7.5 Direct Mirroring](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.5.1 Handling of Source Frames](#page-54-2) . . . . . . . . . . . . . . . . . . . 55 [7.5.1.1 ID Mapping](#page-54-3) . . . . . . . . . . . . . . . . . . . . . . . 55

[7.4.2.1.1 ProtocolVersion](#page-39-1) . . . . . . . . . . . . . . . . . 40 [7.4.2.1.2 SequenceNumber](#page-40-0) . . . . . . . . . . . . . . . . 41 [7.4.2.1.3 HeaderTimestamp](#page-40-1) . . . . . . . . . . . . . . . . 41 [7.4.2.1.4 DataLength](#page-41-0) . . . . . . . . . . . . . . . . . . . . 42

[7.4.2.2.1 Timestamp](#page-42-0) . . . . . . . . . . . . . . . . . . . . 43 [7.4.2.2.2 NetworkStateAvailable](#page-43-0) . . . . . . . . . . . . . 44 [7.4.2.2.3 FrameIDAvailable](#page-43-1) . . . . . . . . . . . . . . . . 44 [7.4.2.2.4 PayloadAvailable](#page-44-0) . . . . . . . . . . . . . . . . . 45 [7.4.2.2.5 NetworkType](#page-44-1) . . . . . . . . . . . . . . . . . . . 45 [7.4.2.2.6 NetworkID](#page-45-0) . . . . . . . . . . . . . . . . . . . . 46 [7.4.2.2.7 NetworkState](#page-45-1) . . . . . . . . . . . . . . . . . . 46 [7.4.2.2.7.1 NetworkStateCAN](#page-46-0) . . . . . . . . . . . . 47 [7.4.2.2.7.2 NetworkStateLIN](#page-47-0) . . . . . . . . . . . . . 48 [7.4.2.2.7.3 NetworkStateFlexRay](#page-48-0) . . . . . . . . . . 49 [7.4.2.2.8 FrameID](#page-50-0) . . . . . . . . . . . . . . . . . . . . . 51 [7.4.2.2.8.1 FrameIDCAN](#page-50-1) . . . . . . . . . . . . . . . 51 [7.4.2.2.8.2 FrameIDLIN](#page-51-0) . . . . . . . . . . . . . . . 52 [7.4.2.2.8.3 FrameIDFlexRay](#page-52-0) . . . . . . . . . . . . . 53 [7.4.2.2.9 PayloadLength](#page-53-0) . . . . . . . . . . . . . . . . . . 54 [7.4.2.2.10 Payload](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . 55

[7.5.1.1.1 ID Mapping on CAN](#page-55-0) . . . . . . . . . . . . . . . 56 [7.5.1.1.2 ID Mapping on LIN](#page-55-1) . . . . . . . . . . . . . . . . 56

[7.5.3.1.1 SHProtocolVersion](#page-60-0) . . . . . . . . . . . . . . . 61

[7.5.3.2.1 SINetworkStateAvailable](#page-61-0) . . . . . . . . . . . . 62 [7.5.3.2.2 SIFrameIDAvailable](#page-61-1) . . . . . . . . . . . . . . . 62 [7.5.3.2.3 SINetworkType](#page-61-2) . . . . . . . . . . . . . . . . . . 62 [7.5.3.2.4 SINetworkID](#page-62-0) . . . . . . . . . . . . . . . . . . . 63 [7.5.3.2.5 SINetworkState](#page-62-1) . . . . . . . . . . . . . . . . . 63 [7.5.3.2.6 SIFrameID](#page-62-2) . . . . . . . . . . . . . . . . . . . . 63

[7.5.1.2 Queuing](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . 57 [7.5.1.3 Transmission](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . 57 [7.5.2 Creation of Status Frames](#page-58-0) . . . . . . . . . . . . . . . . . . . 59 [7.5.3 Status Protocol](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [7.5.3.1 Status Header Layout](#page-59-1) . . . . . . . . . . . . . . . . . 60

[7.5.3.2 Status Item Layout](#page-60-1) . . . . . . . . . . . . . . . . . . . 61

[7.6 Error Classification](#page-62-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [7.6.1 Development Errors](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . 64

5 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

[7.6.2 Runtime Errors](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [7.6.3 Production Errors](#page-63-2) . . . . . . . . . . . . . . . . . . . . . . . . 64 [7.6.4 Extended Production Errors](#page-63-3) . . . . . . . . . . . . . . . . . . . 64

[8 API Specification](#page-64-0) 65

[8.1 API Parameter Checking](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [8.2 Imported Types](#page-64-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [8.3 Type Definitions](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [8.3.1 Mirror\\_ConfigType](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . 66 [8.3.2 MIRROR\\_INVALID\\_NETWORK](#page-66-0) . . . . . . . . . . . . . . . . 67 [8.4 Function Definitions](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [8.4.1 Generic Functions](#page-66-2) . . . . . . . . . . . . . . . . . . . . . . . . 67 [8.4.1.1 Mirror\\_Init](#page-66-3) . . . . . . . . . . . . . . . . . . . . . . . . 67 [8.4.1.2 Mirror\\_DeInit](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . 68 [8.4.1.3 Mirror\\_GetVersionInfo](#page-67-1) . . . . . . . . . . . . . . . . . 68 [8.4.2 Filter Handling](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [8.4.2.1 Mirror\\_GetStaticFilterState](#page-68-1) . . . . . . . . . . . . . . 69 [8.4.2.2 Mirror\\_SetStaticFilterState](#page-68-2) . . . . . . . . . . . . . . . 69 [8.4.2.3 Mirror\\_AddCanRangeFilter](#page-69-0) . . . . . . . . . . . . . . 70 [8.4.2.4 Mirror\\_AddCanMaskFilter](#page-70-0) . . . . . . . . . . . . . . . 71 [8.4.2.5 Mirror\\_AddLinRangeFilter](#page-70-1) . . . . . . . . . . . . . . . 71 [8.4.2.6 Mirror\\_AddLinMaskFilter](#page-71-0) . . . . . . . . . . . . . . . . 72 [8.4.2.7 Mirror\\_AddFlexRayFilter](#page-72-0) . . . . . . . . . . . . . . . . 73 [8.4.2.8 Mirror\\_RemoveFilter](#page-72-1) . . . . . . . . . . . . . . . . . . 73 [8.4.3 State Handling](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [8.4.3.1 Mirror\\_IsMirrorActive](#page-73-1) . . . . . . . . . . . . . . . . . . 74 [8.4.3.2 Mirror\\_Offline](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . 75 [8.4.3.3 Mirror\\_GetDestNetwork](#page-74-1) . . . . . . . . . . . . . . . . 75 [8.4.3.4 Mirror\\_SwitchDestNetwork](#page-75-0) . . . . . . . . . . . . . . 76 [8.4.3.5 Mirror\\_IsSourceNetworkStarted](#page-75-1) . . . . . . . . . . . . 76 [8.4.3.6 Mirror\\_StartSourceNetwork](#page-76-0) . . . . . . . . . . . . . . 77 [8.4.3.7 Mirror\\_StopSourceNetwork](#page-76-1) . . . . . . . . . . . . . . 77 [8.4.4 Support Functions](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.4.4.1 Mirror\\_GetNetworkType](#page-77-1) . . . . . . . . . . . . . . . . 78 [8.4.4.2 Mirror\\_GetNetworkId](#page-77-2) . . . . . . . . . . . . . . . . . . 78 [8.4.4.3 Mirror\\_GetNetworkHandle](#page-78-0) . . . . . . . . . . . . . . . 79

[8.5 Callback Notifications](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.5.1 Mirror\\_ReportCanFrame](#page-78-2) . . . . . . . . . . . . . . . . . . . . 79 [8.5.2 Mirror\\_ReportLinFrame](#page-79-0) . . . . . . . . . . . . . . . . . . . . . 80 [8.5.3 Mirror\\_ReportFlexRayFrame](#page-80-0) . . . . . . . . . . . . . . . . . . 81 [8.5.4 Mirror\\_ReportFlexRayChannelStatus](#page-80-1) . . . . . . . . . . . . . 81 [8.5.5 Mirror\\_TxConfirmation](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . 82 [8.5.6 Mirror\\_TriggerTransmit](#page-82-0) . . . . . . . . . . . . . . . . . . . . . 83 [8.6 Scheduled Functions](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [8.6.1 Mirror\\_MainFunction](#page-82-2) . . . . . . . . . . . . . . . . . . . . . . . 83 [8.7 Expected Interfaces](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84

6 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

[8.7.1 Mandatory Interfaces](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . 84 [8.7.2 Optional Interfaces](#page-83-2) . . . . . . . . . . . . . . . . . . . . . . . . 84 [8.8 Service Interfaces](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [8.8.1 Implementation Data Types](#page-84-2) . . . . . . . . . . . . . . . . . . . 85 [8.8.1.1 Mirror\\_NetworkType](#page-84-3) . . . . . . . . . . . . . . . . . . 85 [8.8.2 Client-Server Interfaces](#page-85-0) . . . . . . . . . . . . . . . . . . . . . 86 [8.8.2.1 MirrorControl](#page-85-1) . . . . . . . . . . . . . . . . . . . . . . 86 [8.8.3 Provided Ports](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [8.8.3.1 MirrorControl](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . 94

[9 Sequence Diagrams](#page-94-0) 95

[10 Configuration Specification](#page-95-0) 96

7 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

[10.1 Containers and Configuration Parameters](#page-95-1) . . . . . . . . . . . . . . . . 96

[10.1.1 Mirror](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [10.1.2 MirrorGeneral](#page-110-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [10.1.3 MirrorMainFunction](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . . 113 [10.1.4 MirrorConfigSet](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . . . 114 [10.1.5 MirrorSourceNetwork](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . 115 [10.1.6 MirrorSourceNetworkCan](#page-115-0) . . . . . . . . . . . . . . . . . . . . 116 [10.1.7 MirrorSourceNetworkCanFD](#page-116-0) . . . . . . . . . . . . . . . . . . 117 [10.1.8 MirrorSourceCanFilter](#page-117-0) . . . . . . . . . . . . . . . . . . . . . . 118 [10.1.9 MirrorSourceCanFilterRange](#page-117-1) . . . . . . . . . . . . . . . . . . 118 [10.1.10 MirrorSourceCanFilterMask](#page-119-0) . . . . . . . . . . . . . . . . . . . 120 [10.1.11 MirrorSourceCanSingleIdMapping](#page-120-0) . . . . . . . . . . . . . . . 121 [10.1.12 MirrorSourceCanMaskBasedIdMapping](#page-122-0) . . . . . . . . . . . . 123 [10.1.13 MirrorSourceNetworkLin](#page-124-0) . . . . . . . . . . . . . . . . . . . . 125 [10.1.14 MirrorSourceLinFilter](#page-125-0) . . . . . . . . . . . . . . . . . . . . . . 126 [10.1.15 MirrorSourceLinFilterRange](#page-125-1) . . . . . . . . . . . . . . . . . . . 126 [10.1.16 MirrorSourceLinFilterMask](#page-127-0) . . . . . . . . . . . . . . . . . . . 128 [10.1.17 MirrorSourceLinToCanIdMapping](#page-129-0) . . . . . . . . . . . . . . . 130 [10.1.18 MirrorSourceNetworkFlexRay](#page-130-0) . . . . . . . . . . . . . . . . . . 131 [10.1.19 MirrorSourceFlexRayFilter](#page-131-0) . . . . . . . . . . . . . . . . . . . 132 [10.1.20 MirrorDestNetwork](#page-134-0) . . . . . . . . . . . . . . . . . . . . . . . . 135 [10.1.21 MirrorDestNetworkCan](#page-135-0) . . . . . . . . . . . . . . . . . . . . . 136 [10.1.22 MirrorDestPdu](#page-137-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 138 [10.1.23 MirrorDestNetworkCanFD](#page-139-0) . . . . . . . . . . . . . . . . . . . . 140 [10.1.24 MirrorDestNetworkCanXL](#page-141-0) . . . . . . . . . . . . . . . . . . . . 142 [10.1.25 MirrorDestNetworkFlexRay](#page-142-0) . . . . . . . . . . . . . . . . . . . 143 [10.1.26 MirrorDestPduFlexRay](#page-143-0) . . . . . . . . . . . . . . . . . . . . . 144 [10.1.27 MirrorDestNetworkIp](#page-143-1) . . . . . . . . . . . . . . . . . . . . . . . 144 [10.1.28 MirrorDestNetworkCdd](#page-144-0) . . . . . . . . . . . . . . . . . . . . . 145 [10.2 Configuration Constraints](#page-145-0) . . . . . . . . . . . . . . . . . . . . . . . . . 146 [10.2.1 CAN / CAN FD Destination Bus](#page-145-1) . . . . . . . . . . . . . . . . 146 [10.2.2 FlexRay Destination Bus](#page-146-0) . . . . . . . . . . . . . . . . . . . . 147 [10.2.3 Mirroring of Serialized Frames](#page-146-1) . . . . . . . . . . . . . . . . . 147 [10.3 Published Information](#page-147-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 148

[A Not Applicable Requirements](#page-148-0) 149

[B Change History of AUTOSAR Traceable Items](#page-149-0) 150

[lease R24-11](#page-149-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 150 [B.1.1 Added Specification Items in R24-11](#page-149-2) . . . . . . . . . . . . . . 150 [B.1.2 Changed Specification Items in R24-11](#page-149-3) . . . . . . . . . . . . 150 [B.1.3 Deleted Specification Items in R24-11](#page-149-4) . . . . . . . . . . . . . 150 [B.1.4 Added Constraints in R24-11](#page-149-5) . . . . . . . . . . . . . . . . . . 150 [B.1.5 Changed Constraints in R24-11](#page-149-6) . . . . . . . . . . . . . . . . 150 [B.1.6 Deleted Constraints in R24-11](#page-149-7) . . . . . . . . . . . . . . . . . 150

[lease R23-11](#page-150-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [B.2.1 Added Specification Items in R23-11](#page-150-1) . . . . . . . . . . . . . . 151 [B.2.2 Changed Specification Items in R23-11](#page-150-2) . . . . . . . . . . . . 151 [B.2.3 Deleted Specification Items in R23-11](#page-150-3) . . . . . . . . . . . . . 151 [B.2.4 Added Constraints in R23-11](#page-150-4) . . . . . . . . . . . . . . . . . . 151 [B.2.5 Changed Constraints in R23-11](#page-150-5) . . . . . . . . . . . . . . . . 151 [B.2.6 Deleted Constraints in R23-11](#page-150-6) . . . . . . . . . . . . . . . . . 151

[lease R22-11](#page-150-7) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [B.3.1 Added Specification Items in R22-11](#page-150-8) . . . . . . . . . . . . . . 151 [B.3.2 Changed Specification Items in R22-11](#page-151-0) . . . . . . . . . . . . 152 [B.3.3 Deleted Specification Items in R22-11](#page-151-1) . . . . . . . . . . . . . 152

[lease R21-11](#page-151-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 152 [B.4.1 Added Specification Items in R21-11](#page-151-3) . . . . . . . . . . . . . . 152 [B.4.2 Changed Specification Items in R21-11](#page-151-4) . . . . . . . . . . . . 152 [B.4.3 Deleted Specification Items in R21-11](#page-151-5) . . . . . . . . . . . . . 152

[lease R20-11](#page-151-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 152 [B.5.1 Added Specification Items in R20-11](#page-151-7) . . . . . . . . . . . . . . 152 [B.5.2 Changed Specification Items in R20-11](#page-151-8) . . . . . . . . . . . . 152 [B.5.3 Deleted Specification Items in R20-11](#page-152-0) . . . . . . . . . . . . . 153

[lease R19-11](#page-152-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 153 [B.6.1 Added Specification Items in R19-11](#page-152-2) . . . . . . . . . . . . . . 153 [B.6.2 Changed Specification Items in R19-11](#page-152-3) . . . . . . . . . . . . 153 [B.6.3 Deleted Specification Items in R19-11](#page-152-4) . . . . . . . . . . . . . 153

[lease 4.4.0](#page-152-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 153 [B.7.1 Added Specification Items in 4.4.0](#page-152-6) . . . . . . . . . . . . . . . 153 [B.7.2 Changed Specification Items in 4.4.0](#page-154-0) . . . . . . . . . . . . . 155 [B.7.3 Deleted Specification Items in 4.4.0](#page-154-1) . . . . . . . . . . . . . . 155

[B.1 Traceable Item History of this Document According to AUTOSAR Re-](#page-149-1)

[B.2 Traceable Item History of this Document According to AUTOSAR Re-](#page-150-0)

[B.3 Traceable Item History of this Document According to AUTOSAR Re-](#page-150-7)

[B.4 Traceable Item History of this Document According to AUTOSAR Re-](#page-151-2)

[B.5 Traceable Item History of this Document According to AUTOSAR Re-](#page-151-6)

[B.6 Traceable Item History of this Document According to AUTOSAR Re-](#page-152-1)

[B.7 Traceable Item History of this Document According to AUTOSAR Re-](#page-152-5)

8 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

**Known Limitations of the Current Document**

*model, wherefore* [Chapter](#page-94-0) [9](#page-94-0) *is still empty.*

*Sequence diagrams and other diagrams have not yet been modeled in the BSW UML*

9 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-9-0"></span>**1 Introduction and Functional Overview**

AUTOSAR Basic Software module Bus Mirroring.

can monitor internal buses for debugging purposes.

This specification describes the functionality, the API, and the configuration for the

The purpose of the Bus Mirroring module is the replication of the traffic and the state of internal buses to an external bus, such that a tester connected to that external bus

The monitored traffic can be configured by the tester using diagnostic commands to the intermediate ECUs (gateways, controllers of sub-buses). Using the diagnostics protocol ensures that mirroring cannot be enabled without passing security checks.

The terms Bus and Network are used as synonyms within this specification. In most AUTOSAR specifications, the term Network is preferred, and therefore it is used when referring to API parameters, to the configuration, or to the protocol layout. On the other hand, the module is called Bus Mirroring, and because of this the term Bus is used when the mirroring direction is considered, like in "source bus" or "destination bus".

10 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-10-0"></span>**2 Acronyms and Abbreviations**

terms that are not defined in the [\[1,](#page-11-3) AUTOSAR glossary].

Currently, the Bus Mirroring module does not define any acronyms, abbreviations, or

11 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-11-0"></span>**3 Related Documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-11-5"></span>[3] Requirements on Bus Mirroring

<span id="page-11-2"></span>**3.2 Related Specification**

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_BusMirroring

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_CP\_TPS\_SystemTemplate

quired specification for the Bus Mirroring module.

<span id="page-11-4"></span>[2] General Specification of Basic Software Modules

<span id="page-11-6"></span>[4] General Requirements on Basic Software Modules

General], which is also valid for the Bus Mirroring module.

<span id="page-11-3"></span>[1] Glossary

<span id="page-11-7"></span>[5] System Template

<span id="page-11-1"></span>**3.1 Input Documents & Related Standards and Norms**

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-11-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

12 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-12-0"></span>**4 Constraints and Assumptions**

control messages on the destination bus.

shall be routed directly to the destination bus.

The Bus Mirroring module cannot be used to influence the traffic on one of the buses configured as a source bus. To ensure this and to avoid loop-back of messages leading to bus overload, the generation tool shall ensure that no bus is connected to the Bus Mirroring module both as source and destination bus (see [\[SWS\\_Mirror\\_00001\]](#page-19-2)).

The Bus Mirroring module is controlled by a diagnostic control application through the dedicated (service) API listed in [Chapter](#page-64-0) [8.](#page-64-0) The control functionality is made accessible to a diagnostic tester by special diagnostic services, which are handled by the DCM and implemented by the diagnostic control application. The DCM provides the necessary security to exclude inadvertent activation of the Bus Mirroring. The Bus Mirroring module does not provide another control interface, and it does not receive

In general, the Bus Mirroring module does not support source buses that have a larger frame size or more additional information than the destination bus can carry, e.g. CAN XL to CAN FD, CAN FD to CAN, CAN to LIN, FlexRay to CAN or CAN FD, Ethernet to CAN, or Ethernet to FlexRay. The Bus Mirroring module does not fragment mirrored

The Bus Mirroring module will only mirror traffic that is actually received or transmitted by the bus interface modules. For CAN this means that besides the transmitted frames only those data frames that pass the hardware filter will be mirrored, and that remote frames and error frames will not be mirrored. For LIN, slave-to-slave communication will not be mirrored by a LIN master. And for FlexRay, only transmitted frames and those received frames for which reception buffers are assigned (possibly as a FIFO)

Another limitation of the mirroring from a FlexRay source bus concerns the reported time stamps and cycles. The [Timestamp](#page-42-1) reported for a FlexRay frame contains the time when the corresponding job list entry was executed. The actual transmission time has to be calculated from the slot ID contained in the reported [FrameID](#page-50-2). The cycle contained in the reported [FrameID](#page-50-2) is accurate only for received frames and frames transmitted in the static segment. For frames transmitted in the dynamic segment, the reported cycle can be inaccurate because it can happen that a frame cannot be

A re-serialization of received serialized frames shall not be done by the Bus Mirroring module, because that would require too much resources. Instead, the serialized PDUs

The Bus Mirroring module will also not support the forwarding from Ethernet to Ethernet. This use case is already covered by the Port Mirroring feature of the AUTOSAR

13 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

transmitted in the expected cycle, it is then deferred to the next suitable cycle.

<span id="page-12-1"></span>**4.1 Limitations**

frames.

will be mirrored.

Ethernet Switch Driver.

<span id="page-13-0"></span>**4.2 Applicability to Car Domains**

CAN and/or Ethernet connectors, e.g. a Diagnostic connector.

The Bus Mirroring module can be used in all kinds of vehicles that feature external

14 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-14-0"></span>**5 Dependencies to Other Modules**

of the Bus Mirroring module.

<span id="page-14-1"></span>**5.1 File Structure**

<span id="page-14-2"></span>**5.1.1 Code File Structure**

<span id="page-14-3"></span>**5.1.2 Header File Structure**

*Upstream requirements:* [SRS\\_Mirror\\_00001](#page-16-1)

[rorSourceNetworkCan](#page-115-1) is configured.c

*Upstream requirements:* [SRS\\_Mirror\\_00001](#page-16-1)

[rorSourceNetworkLin](#page-124-1) is configured.c

*Upstream requirements:* [SRS\\_Mirror\\_00001](#page-16-1)

[rorSourceNetworkFlexRay](#page-130-1) is configured.c

<span id="page-14-4"></span>**[SWS\_Mirror\_00142]**

<span id="page-14-5"></span>**[SWS\_Mirror\_00143]**

<span id="page-14-6"></span>**[SWS\_Mirror\_00144]**

and the RTE.

The Bus Mirroring module has interfaces towards the CAN Interface (CanIf), the LIN Interface (LinIf), the FlexRay Interface (FrIf), the PDU Router (PduR), the Default Error Tracer (DET), and the diagnostic application, which accesses either the service port API via the AUTOSAR Runtime Environment (RTE) or the Complex Drivers (CDD) API

The Bus Mirroring module includes header files of CanIf, LinIf, FrIf, PduR, DET, StbM,

For details, refer to the Section 5.1.6 "Code file structure" in [\[2,](#page-11-4) SWS BSW General].

Besides the files defined in Section 5.1.7 "Header file structure" in [\[2,](#page-11-4) SWS BSW Gen-

dThe Bus Mirroring module shall include the header file CanIf.h if at least one [Mir-](#page-115-1)

dThe Bus Mirroring module shall include the header file LinIf.h if at least one [Mir-](#page-124-1)

dThe Bus Mirroring module shall include the header file FrIf.h if at least one [Mir-](#page-130-1)

15 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

eral], the Bus Mirroring module needs to include the files defined below.

This section explains the file structure of the Bus Mirroring module.

<span id="page-15-0"></span>**[SWS\_Mirror\_00147]**

[ROR\\_PT\\_NONE](#page-140-1).c

*Upstream requirements:* [SRS\\_Mirror\\_00001](#page-16-1)

dThe Bus Mirroring module shall include the header file StbM.h if at least one [MirrorDestNetworkFlexRay](#page-142-1), [MirrorDestNetworkCanXL](#page-141-1), [MirrorDestNet](#page-144-1)[workIp](#page-144-1), or [MirrorDestNetworkCdd](#page-144-2) is configured, or if at least one [MirrorDest-](#page-139-1)[NetworkCanFD](#page-139-1) is configured where [MirrorDestProtocolType](#page-140-0) is not set to [MIR-](#page-140-1)

16 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-16-0"></span>**6 Requirements Tracing**

<span id="page-16-4"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-16-5"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-16-6"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-16-7"></span>**[SRS\_BSW\_00450]** A Main function of a un-initialized

<span id="page-16-9"></span>**[SRS\_BSW\_00459]** It shall be possible to concurrently

<span id="page-16-19"></span>**[SRS\_BSW\_00461]** Modules called by generic modules

<span id="page-16-20"></span>**[SRS\_BSW\_00462]** All Standardized Autosar Interfaces

number

<span id="page-16-11"></span>**[SRS\_BSW\_00480]** Null pointer errors shall follow a naming rule

<span id="page-16-12"></span>**[SRS\_BSW\_00481]** Invalid configuration set selection

<span id="page-16-17"></span>**[SRS\_BSW\_00483]** BSW Modules shall handle buffer

<span id="page-16-15"></span>**[SRS\_BSW\_00482]** Get version information function shall

<span id="page-16-16"></span>**[SRS\_BSW\_00484]** Input parameters of scalar and enum

<span id="page-16-14"></span>**[SRS\_BSW\_00485]** Input parameters of structure type

<span id="page-16-18"></span>**[SRS\_BSW\_00486]** Input parameters of array type shall

<span id="page-16-1"></span>**[SRS\_Mirror\_00001]** The source and destination buses

<span id="page-16-2"></span>**[SRS\_Mirror\_00005]** The Bus Mirroring module shall

initialization

follow a naming rule

alignments internally

constant structure

shall be configurable

and [\[4,](#page-11-6) RS BSW General] and links to the fulfillment of these.

Modules shall allow the enabling/ disabling of detection and reporting of

configuration and conditions for

<span id="page-16-3"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_Mirror\\_00002\]](#page-20-3)

module shall return immediately

<span id="page-16-13"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_Mirror\\_00008\]](#page-63-5)

execute a service offered by a BSW module in different partitions

shall satisfy all interfaces requested

shall have unique requirement Id /

<span id="page-16-8"></span>**[SRS\_BSW\_00478]** Timing limits of main functions [\[SWS\\_Mirror\\_00006\]](#page-21-4)

errors shall follow a naming rule

types shall be passed as a value.

shall be passed as a reference to a

be passed as a reference to the constant array base type

provide an interface for module

5

17 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

by the generic module

**Requirement Description Satisfied by**

development errors.

detecting an error

The following table references the requirements specified in [\[3,](#page-11-5) RS Bus Mirroring]

<span id="page-16-10"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_Mirror\\_00007\]](#page-63-4) [\[SWS\\_Mirror\\_00008\]](#page-63-5)

[\[SWS\\_Mirror\\_00003\]](#page-20-2)

[\[SWS\\_Mirror\\_00158\]](#page-58-1)

[\[SWS\\_Mirror\\_00004\]](#page-21-2)

[\[SWS\\_Mirror\\_01029\]](#page-82-3)

[\[SWS\\_Mirror\\_01033\]](#page-85-2)

[\[SWS\\_Mirror\\_00007\]](#page-63-4)

[\[SWS\\_Mirror\\_00007\]](#page-63-4)

[\[SWS\\_Mirror\\_01005\]](#page-67-2)

[\[SWS\\_Mirror\\_01024\]](#page-78-3)

[\[SWS\\_Mirror\\_01008\]](#page-69-1)

[\[SWS\\_Mirror\\_01003\]](#page-66-4)

[\[SWS\\_Mirror\\_00147\]](#page-15-0)

[\[SWS\\_Mirror\\_00004\]](#page-21-2) [\[SWS\\_Mirror\\_00005\]](#page-21-3)

[\[SWS\\_Mirror\\_00004\]](#page-21-2) [\[SWS\\_Mirror\\_00005\]](#page-21-3) [\[SWS\\_Mirror\\_00113\]](#page-36-1) [\[SWS\\_Mirror\\_00120\]](#page-56-2) [\[SWS\\_Mirror\\_00137\]](#page-64-3) [\[SWS\\_Mirror\\_00138\]](#page-64-4) [\[SWS\\_Mirror\\_00150\]](#page-37-0) [\[SWS\\_Mirror\\_00151\]](#page-38-1) [\[SWS\\_Mirror\\_00153\]](#page-38-2) [\[SWS\\_Mirror\\_00154\]](#page-57-0)

[\[SWS\\_Mirror\\_00166\]](#page-24-3) [\[SWS\\_Mirror\\_00167\]](#page-25-1) [\[SWS\\_Mirror\\_00168\]](#page-28-2) [\[SWS\\_Mirror\\_00169\]](#page-30-2)

[\[SWS\\_Mirror\\_01006\]](#page-68-3) [\[SWS\\_Mirror\\_01007\]](#page-68-4)

[\[SWS\\_Mirror\\_01024\]](#page-78-3) [\[SWS\\_Mirror\\_01026\]](#page-80-2) [\[SWS\\_Mirror\\_01027\]](#page-79-1) [\[SWS\\_Mirror\\_01029\]](#page-82-3)

[\[SWS\\_Mirror\\_00001\]](#page-19-2) [\[SWS\\_Mirror\\_00142\]](#page-14-4) [\[SWS\\_Mirror\\_00143\]](#page-14-5) [\[SWS\\_Mirror\\_00144\]](#page-14-6)

[\[SWS\\_Mirror\\_00002\]](#page-20-3) [\[SWS\\_Mirror\\_00009\]](#page-22-1) [\[SWS\\_Mirror\\_00013\]](#page-21-5) [\[SWS\\_Mirror\\_00016\]](#page-23-1)

[\[SWS\\_Mirror\\_00021\]](#page-25-2) [\[SWS\\_Mirror\\_00029\]](#page-28-3)

[\[SWS\\_Mirror\\_00017\]](#page-23-2) [\[SWS\\_Mirror\\_00018\]](#page-23-3) [\[SWS\\_Mirror\\_00021\]](#page-25-2) [\[SWS\\_Mirror\\_00022\]](#page-26-2) [\[SWS\\_Mirror\\_00023\]](#page-26-3) [\[SWS\\_Mirror\\_00024\]](#page-26-4) [\[SWS\\_Mirror\\_00025\]](#page-26-5) [\[SWS\\_Mirror\\_00029\]](#page-28-3) [\[SWS\\_Mirror\\_00030\]](#page-28-4) [\[SWS\\_Mirror\\_00031\]](#page-28-5) [\[SWS\\_Mirror\\_00032\]](#page-29-2) [\[SWS\\_Mirror\\_00033\]](#page-29-3) [\[SWS\\_Mirror\\_00038\]](#page-31-1) [\[SWS\\_Mirror\\_00039\]](#page-31-2)

[\[SWS\\_Mirror\\_00026\]](#page-26-6) [\[SWS\\_Mirror\\_00034\]](#page-29-4) [\[SWS\\_Mirror\\_00035\]](#page-29-5) [\[SWS\\_Mirror\\_00041\]](#page-32-1) [\[SWS\\_Mirror\\_00042\]](#page-32-2) [\[SWS\\_Mirror\\_00043\]](#page-33-3) [\[SWS\\_Mirror\\_00044\]](#page-34-0) [\[SWS\\_Mirror\\_00045\]](#page-34-1) [\[SWS\\_Mirror\\_00046\]](#page-34-2) [\[SWS\\_Mirror\\_00047\]](#page-35-1) [\[SWS\\_Mirror\\_00048\]](#page-35-2) [\[SWS\\_Mirror\\_00049\]](#page-36-2) [\[SWS\\_Mirror\\_00050\]](#page-36-3) [\[SWS\\_Mirror\\_00055\]](#page-39-2) [\[SWS\\_Mirror\\_00056\]](#page-39-3) [\[SWS\\_Mirror\\_00057\]](#page-40-2) [\[SWS\\_Mirror\\_00058\]](#page-40-3) [\[SWS\\_Mirror\\_00059\]](#page-40-4) [\[SWS\\_Mirror\\_00060\]](#page-40-5) [\[SWS\\_Mirror\\_00061\]](#page-41-2) [\[SWS\\_Mirror\\_00062\]](#page-41-3) [\[SWS\\_Mirror\\_00063\]](#page-41-4) [\[SWS\\_Mirror\\_00064\]](#page-42-2) [\[SWS\\_Mirror\\_00065\]](#page-42-3) [\[SWS\\_Mirror\\_00066\]](#page-43-2) [\[SWS\\_Mirror\\_00067\]](#page-43-3) [\[SWS\\_Mirror\\_00068\]](#page-43-4) [\[SWS\\_Mirror\\_00069\]](#page-43-5) [\[SWS\\_Mirror\\_00070\]](#page-43-6) [\[SWS\\_Mirror\\_00071\]](#page-44-2) [\[SWS\\_Mirror\\_00072\]](#page-44-3) [\[SWS\\_Mirror\\_00073\]](#page-44-4) [\[SWS\\_Mirror\\_00074\]](#page-44-5) [\[SWS\\_Mirror\\_00075\]](#page-45-2) [\[SWS\\_Mirror\\_00076\]](#page-45-3) [\[SWS\\_Mirror\\_00077\]](#page-45-4) [\[SWS\\_Mirror\\_00078\]](#page-45-5) [\[SWS\\_Mirror\\_00079\]](#page-45-6) [\[SWS\\_Mirror\\_00080\]](#page-46-1) [\[SWS\\_Mirror\\_00081\]](#page-46-2) [\[SWS\\_Mirror\\_00082\]](#page-46-3) [\[SWS\\_Mirror\\_00083\]](#page-47-1) [\[SWS\\_Mirror\\_00084\]](#page-47-2) [\[SWS\\_Mirror\\_00085\]](#page-47-3) [\[SWS\\_Mirror\\_00086\]](#page-47-4) [\[SWS\\_Mirror\\_00087\]](#page-48-1) [\[SWS\\_Mirror\\_00088\]](#page-48-2) [\[SWS\\_Mirror\\_00089\]](#page-48-3) [\[SWS\\_Mirror\\_00090\]](#page-48-4) [\[SWS\\_Mirror\\_00091\]](#page-49-0) [\[SWS\\_Mirror\\_00092\]](#page-49-1) [\[SWS\\_Mirror\\_00093\]](#page-49-2) [\[SWS\\_Mirror\\_00094\]](#page-50-3) [\[SWS\\_Mirror\\_00095\]](#page-50-4) [\[SWS\\_Mirror\\_00096\]](#page-50-5) [\[SWS\\_Mirror\\_00097\]](#page-51-1) [\[SWS\\_Mirror\\_00098\]](#page-51-2) [\[SWS\\_Mirror\\_00099\]](#page-51-3) [\[SWS\\_Mirror\\_00100\]](#page-51-4) [\[SWS\\_Mirror\\_00101\]](#page-51-5) [\[SWS\\_Mirror\\_00102\]](#page-51-6) [\[SWS\\_Mirror\\_00103\]](#page-52-1) [\[SWS\\_Mirror\\_00104\]](#page-52-2) [\[SWS\\_Mirror\\_00105\]](#page-52-3) [\[SWS\\_Mirror\\_00106\]](#page-52-4) [\[SWS\\_Mirror\\_00107\]](#page-53-1) [\[SWS\\_Mirror\\_00108\]](#page-53-2) [\[SWS\\_Mirror\\_00109\]](#page-53-3) [\[SWS\\_Mirror\\_00110\]](#page-53-4) [\[SWS\\_Mirror\\_00111\]](#page-54-4) [\[SWS\\_Mirror\\_00112\]](#page-54-5) [\[SWS\\_Mirror\\_00146\]](#page-32-3) [\[SWS\\_Mirror\\_00159\]](#page-53-5) [\[SWS\\_Mirror\\_00170\]](#page-44-6)

[\[SWS\\_Mirror\\_00026\]](#page-26-6) [\[SWS\\_Mirror\\_00034\]](#page-29-4) [\[SWS\\_Mirror\\_00035\]](#page-29-5) [\[SWS\\_Mirror\\_00041\]](#page-32-1) [\[SWS\\_Mirror\\_00042\]](#page-32-2) [\[SWS\\_Mirror\\_00123\]](#page-58-2) [\[SWS\\_Mirror\\_00124\]](#page-58-3) [\[SWS\\_Mirror\\_00125\]](#page-59-2) [\[SWS\\_Mirror\\_00126\]](#page-59-3) [\[SWS\\_Mirror\\_00127\]](#page-59-4) [\[SWS\\_Mirror\\_00128\]](#page-60-2) [\[SWS\\_Mirror\\_00129\]](#page-60-3) [\[SWS\\_Mirror\\_00131\]](#page-61-3) [\[SWS\\_Mirror\\_00132\]](#page-61-4) [\[SWS\\_Mirror\\_00133\]](#page-61-5) [\[SWS\\_Mirror\\_00134\]](#page-62-4) [\[SWS\\_Mirror\\_00135\]](#page-62-5) [\[SWS\\_Mirror\\_00136\]](#page-62-6) [\[SWS\\_Mirror\\_00146\]](#page-32-3) [\[SWS\\_Mirror\\_00149\]](#page-61-6)

[\[SWS\\_Mirror\\_00038\]](#page-31-1)

[\[SWS\\_Mirror\\_00040\]](#page-31-3)

4

**Requirement Description Satisfied by**

collect incoming frames

serialize incoming frames and bus

<span id="page-17-1"></span>**[SRS\_Mirror\_00006]** The Bus Mirroring module shall

<span id="page-17-2"></span>**[SRS\_Mirror\_00008]** The Bus Mirroring module shall

<span id="page-17-3"></span>**[SRS\_Mirror\_00009]** The Bus Mirroring module shall

create a status frame

5

18 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

states

<span id="page-17-0"></span>**[SRS\_Mirror\_00007]** The Bus Mirroring module shall filter incoming frames

[\[SWS\\_Mirror\\_00012\]](#page-22-2) [\[SWS\\_Mirror\\_00014\]](#page-22-3) [\[SWS\\_Mirror\\_00015\]](#page-22-4) [\[SWS\\_Mirror\\_00019\]](#page-24-4) [\[SWS\\_Mirror\\_00020\]](#page-25-3) [\[SWS\\_Mirror\\_00027\]](#page-27-2) [\[SWS\\_Mirror\\_00028\]](#page-27-3) [\[SWS\\_Mirror\\_00036\]](#page-30-3) [\[SWS\\_Mirror\\_00037\]](#page-30-4) [\[SWS\\_Mirror\\_00138\]](#page-64-4)

[\[SWS\\_Mirror\\_00011\]](#page-22-5) [\[SWS\\_Mirror\\_00048\]](#page-35-2) [\[SWS\\_Mirror\\_00049\]](#page-36-2) [\[SWS\\_Mirror\\_00050\]](#page-36-3) [\[SWS\\_Mirror\\_00051\]](#page-36-4) [\[SWS\\_Mirror\\_00052\]](#page-37-1) [\[SWS\\_Mirror\\_00053\]](#page-37-2) [\[SWS\\_Mirror\\_00054\]](#page-38-3) [\[SWS\\_Mirror\\_00113\]](#page-36-1) [\[SWS\\_Mirror\\_00119\]](#page-56-3) [\[SWS\\_Mirror\\_00120\]](#page-56-2) [\[SWS\\_Mirror\\_00121\]](#page-56-4) [\[SWS\\_Mirror\\_00122\]](#page-57-1) [\[SWS\\_Mirror\\_00125\]](#page-59-2) [\[SWS\\_Mirror\\_00126\]](#page-59-3) [\[SWS\\_Mirror\\_00137\]](#page-64-3) [\[SWS\\_Mirror\\_00150\]](#page-37-0) [\[SWS\\_Mirror\\_00151\]](#page-38-1) [\[SWS\\_Mirror\\_00152\]](#page-38-4) [\[SWS\\_Mirror\\_00153\]](#page-38-2) [\[SWS\\_Mirror\\_00154\]](#page-57-0) [\[SWS\\_Mirror\\_00155\]](#page-57-2) [\[SWS\\_Mirror\\_00156\]](#page-57-3) [\[SWS\\_Mirror\\_00157\]](#page-58-4) [\[SWS\\_Mirror\\_00158\]](#page-58-1) [\[SWS\\_Mirror\\_00160\]](#page-37-3)

[\[SWS\\_Mirror\\_00114\]](#page-55-2) [\[SWS\\_Mirror\\_00115\]](#page-55-3) [\[SWS\\_Mirror\\_00116\]](#page-55-4) [\[SWS\\_Mirror\\_00117\]](#page-55-5)

[\[SWS\\_Mirror\\_00138\]](#page-64-4)

[\[SWS\\_Mirror\\_00003\]](#page-20-2)

[\[SWS\\_Mirror\\_00161\]](#page-37-4)

[\[SWS\\_Mirror\\_00118\]](#page-56-5)

4

**Table 6.1: Requirements Tracing**

19 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

**Requirement Description Satisfied by**

provide an interface to control the

provide an interface to control the

provide an interface for module

remap LIN PIDs and CAN IDs

<span id="page-18-1"></span>**[SRS\_Mirror\_00010]** The Bus Mirroring module shall

<span id="page-18-4"></span>**[SRS\_Mirror\_00011]** The Bus Mirroring module shall

<span id="page-18-0"></span>**[SRS\_Mirror\_00012]** The Bus Mirroring module shall

<span id="page-18-2"></span>**[SRS\_Mirror\_00013]** The Bus Mirroring module shall

<span id="page-18-3"></span>**[SRS\_Mirror\_00015]** The Bus Mirroring module shall

mirroring state

active filters

shutdown

queue output frames

<span id="page-19-0"></span>**7 Functional Specification**

*Upstream requirements:* [SRS\\_Mirror\\_00001](#page-16-1)

• CAN and LIN ⇒ CAN (direct)

<span id="page-19-1"></span>**7.1 Overview**

<span id="page-19-2"></span>**[SWS\_Mirror\_00001]**

communication stack:

This chapter defines the behavior of the Bus Mirroring module. The API of the module

The Bus Mirroring module's task is the collection of frames from several source buses, which are then forwarded to a destination bus. The forwarding is strictly unidirectional

dThe generation tool shall ensure that no ComMChannel is referenced both from a

The following figure shows how the Bus Mirroring is integrated in the AUTOSAR BSW

**Figure 7.1: AUTOSAR BSW architecture showing the Bus Mirroring module**

20 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

The following mirroring scenarios are supported by the Bus Mirroring module:

• CAN, CAN FD, and LIN ⇒ CAN FD (direct or serialized)

• CAN, CAN FD, LIN, and FlexRay ⇒ FlexRay (serialized)

• CAN, CAN FD, LIN, and FlexRay ⇒ CAN XL (serialized)

is defined in [Chapter](#page-64-0) [8,](#page-64-0) while the configuration is defined in [Chapter](#page-95-0) [10.](#page-95-0)

to avoid message loops and to prevent intrusion scenarios.

[MirrorSourceNetwork](#page-114-1) and a [MirrorDestNetwork](#page-134-1).c

• CAN, CAN FD, LIN, and FlexRay ⇒ IP (serialized)

[SourceFlexRayFilter](#page-131-1)) or at runtime (see [Chapter](#page-64-0) [8\)](#page-64-0).

*Upstream requirements:* [SRS\\_Mirror\\_00005,](#page-16-2) [SRS\\_BSW\\_00406](#page-16-3)

*Upstream requirements:* [SRS\\_Mirror\\_00012,](#page-18-0) [SRS\\_BSW\\_00336](#page-16-4)

ranges of extended CAN IDs.

<span id="page-20-0"></span>**7.2 Module Handling**

<span id="page-20-1"></span>**7.2.1 Initialization**

properly initialized.

<span id="page-20-3"></span>**[SWS\_Mirror\_00002]**

<span id="page-20-2"></span>**[SWS\_Mirror\_00003]**

state.c

module to the initialized state.c

frame reduced by the protocol overhead.

• CAN, CAN FD, LIN, and FlexRay ⇒ Proprietary (CDD) (serialized)

To avoid overloading the destination bus, the messages received on each source bus are filtered. The filters are configured separately for each bus, either by configuration (see [MirrorSourceCanFilter](#page-117-2), [MirrorSourceLinFilter](#page-125-2), and [Mirror-](#page-131-1)

When frames are mirrored to a CAN 2.0 bus, they are sent directly with identical data. In case of CAN frames, the CAN ID is preserved, but can be remapped to avoid ID conflicts on the destination bus. LIN PIDs, on the other hand, always need to be mapped to appropriate CAN IDs. To avoid ID conflicts, mirrored frames could use

When frames are mirrored to a CAN FD bus, the configuration parameter [Mir](#page-140-0)[rorDestProtocolType](#page-140-0) determines whether they are serialized or sent directly.

When frames are mirrored to a FlexRay bus, a CAN XL bus, an IP bus (Ethernet), or a proprietary bus connected as CDD, the source frames are serialized into a larger frame using the protocol specified in [Section](#page-38-0) [7.4.2.](#page-38-0) When routing to a FlexRay bus, only those FlexRay frames can be routed that are small enough to fit into the destination FlexRay

This section contains description of auxiliary functionality of the Bus Mirroring module.

The Bus Mirroring module is initialized via [Mirror\\_Init](#page-66-5), and de-initialized via [Mir](#page-67-3)[ror\\_DeInit](#page-67-3). Except for [Mirror\\_GetVersionInfo](#page-67-4) and [Mirror\\_Init](#page-66-5), the API functions of the Bus Mirroring module may only be called after the module has been

dA call to [Mirror\\_Init](#page-66-5) initializes all internal variables and sets the Bus Mirroring

dA call to [Mirror\\_DeInit](#page-67-3) sets the Bus Mirroring module back to the uninitialized

21 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-21-2"></span>**[SWS\_Mirror\_00004]**

uninitialized state.c

[ErrorDetect](#page-110-1)).c

<span id="page-21-0"></span>**7.2.2 Timing Related Functionality**

*Upstream requirements:* [SRS\\_BSW\\_00478](#page-16-8)

<span id="page-21-1"></span>**7.2.3 Selection of Active Source Buses**

*Upstream requirements:* [SRS\\_Mirror\\_00005](#page-16-2)

information from this source bus.

[Mirror\\_MainFunction](#page-82-4).

<span id="page-21-4"></span>**[SWS\_Mirror\_00006]**

<span id="page-21-5"></span>**[SWS\_Mirror\_00013]**

purposes.c

abled.c

<span id="page-21-3"></span>**[SWS\_Mirror\_00005]**

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-16-5) [SRS\\_BSW\\_00386,](#page-16-6) [SRS\\_BSW\\_00450](#page-16-7)

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-16-5) [SRS\\_BSW\\_00386](#page-16-6)

dIf development error reporting is enabled via [MirrorDevErrorDetect](#page-110-1), the Bus Mirroring module shall call Det\_ReportError with the error code [MIRROR\\_E\\_UNINIT](#page-63-6) when any API other than [Mirror\\_Init](#page-66-5) or [Mirror\\_GetVersionInfo](#page-67-4) is called in

dWhen [Mirror\\_Init](#page-66-5) is called in initialized state, the Bus Mirroring module shall not re-initialize its internal variables. It shall instead call Det\_ReportError with the error code [MIRROR\\_E\\_REINIT](#page-63-7) if development error reporting is enabled (see [MirrorDev-](#page-110-1)

To be able to measure times, the Bus Mirroring module is triggered cyclically via the

dThe Bus Mirroring module shall use the [Mirror\\_MainFunction](#page-82-4) for timing related

dUpon initialization, the Bus Mirroring module shall be inactive. No source bus is en-

To start the Bus Mirroring module, one of the configured source buses (see [Mirror-](#page-114-1)[SourceNetwork](#page-114-1)) has to be activated. This will start collection of frames and status

22 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-22-3"></span>**[SWS\_Mirror\_00014]**

<span id="page-22-4"></span>**[SWS\_Mirror\_00015]**

<span id="page-22-2"></span>**[SWS\_Mirror\_00012]**

[\[SWS\\_Mirror\\_00011\]](#page-22-5)).

<span id="page-22-1"></span>**[SWS\_Mirror\_00009]**

(see [\[SWS\\_Mirror\\_00014\]](#page-22-3)).

<span id="page-22-5"></span>**[SWS\_Mirror\_00011]**

*Upstream requirements:* [SRS\\_Mirror\\_00010](#page-18-1)

*Upstream requirements:* [SRS\\_Mirror\\_00010](#page-18-1)

be transmitted to the destination bus.c

*Upstream requirements:* [SRS\\_Mirror\\_00010](#page-18-1)

<span id="page-22-0"></span>**7.2.4 Switching the Destination Bus**

*Upstream requirements:* [SRS\\_Mirror\\_00005](#page-16-2)

*Upstream requirements:* [SRS\\_Mirror\\_00013](#page-18-2)

[rorInitialDestNetworkRef](#page-114-2) is selected.c

frames still waiting for transmission shall be discarded.c

dWhen a source bus is enabled using [Mirror\\_StartSourceNetwork](#page-76-2), frame and status acquisition from that bus shall be started, and the state of the source bus shall be reset such that it is reported directly after it has been updated for the first time.c

dWhen a source bus is disabled using [Mirror\\_StopSourceNetwork](#page-76-3), frame and status acquisition from that bus shall be stopped. Already collected frames shall still

dWhen [Mirror\\_Offline](#page-74-2) is called, all sources buses shall be deactivated, the destination bus shall be reset to the [MirrorInitialDestNetworkRef](#page-114-2), all statically configured filters shall be disabled, and all other filters shall be removed. Any mirrored

Source buses are also disabled when the destination network is changed (see

dUpon initialization, the destination bus ([MirrorDestNetwork](#page-134-1)) referenced by [Mir-](#page-114-2)

Destination frames and status information will not be sent before the mirroring is started

dWhen the destination bus is changed using [Mirror\\_SwitchDestNetwork](#page-75-2), all source buses shall be disabled, all statically configured filters shall be disabled, and

23 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

To stop the mirroring, the application may call [Mirror\\_Offline](#page-74-2) at any time.

all other filters shall be removed. Mirrored frames that are still waiting for transmission

This ensures that the selection of information sent to a destination bus has to be chosen specifically for that bus type. Otherwise, switching to a different destination bus could

The destination bus is reset when the mirroring is stopped (see [\[SWS\\_Mirror\\_00012\]](#page-22-2)).

Frame filters can be configured statically (see [MirrorSourceCanFilter](#page-117-2), [Mirror-](#page-125-2)[SourceLinFilter](#page-125-2), and [MirrorSourceFlexRayFilter](#page-131-1)) or added dynamically at

dUpon initialization, all statically configured filters of the Bus Mirroring module are dis-

Statically configured filters can be explicitly activated and deactivated using [Mirror\\_-](#page-68-5) [SetStaticFilterState](#page-68-5). Dynamic filters can be added at run-time, using one of the bus specific [Mirror\\_Add...Filter](#page-69-2) services (e.g. [Mirror\\_AddCanMaskFil](#page-70-2)[ter](#page-70-2)), and removed again by calling [Mirror\\_RemoveFilter](#page-72-2) with the filter ID returned by the [Mirror\\_Add...Filter](#page-69-2) service. Filters are also deactivated/removed when mirroring is stopped (see [\[SWS\\_Mirror\\_00012\]](#page-22-2)) or when the destination network is

dWhile a filter is active (statically configured and activated by [Mirror\\_SetStatic-](#page-68-5)[FilterState](#page-68-5) or dynamically added using one of the bus specific [Mirror\\_Add...-](#page-69-2) [Filter](#page-69-2) services), all frames from the corresponding source bus that match the filter

This means that no frames from a source bus are mirrored as long as no filters are

dWhen a statically configured filter is deactivated by [Mirror\\_SetStaticFilter-](#page-68-5)[State](#page-68-5) or a dynamically added filter is removed by [Mirror\\_RemoveFilter](#page-72-2), frames

24 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

easily overload that bus, especially if it is another internal bus.

shall be discarded.c

<span id="page-23-1"></span>**[SWS\_Mirror\_00016]**

<span id="page-23-2"></span>**[SWS\_Mirror\_00017]**

shall be mirrored.c

<span id="page-23-3"></span>**[SWS\_Mirror\_00018]**

active.

<span id="page-23-0"></span>**7.2.5 Controlling Frame Filters**

run-time separately for each source bus.

*Upstream requirements:* [SRS\\_Mirror\\_00005](#page-16-2)

changed (see [\[SWS\\_Mirror\\_00011\]](#page-22-5)).

*Upstream requirements:* [SRS\\_Mirror\\_00007](#page-17-0)

*Upstream requirements:* [SRS\\_Mirror\\_00007](#page-17-0)

abled, and no dynamic filters are available.c

that have been accepted before the deactivation/removal shall still be mirrored to the

The Bus Mirroring module supports CAN, CAN FD, LIN, and FlexRay as source buses. To acquire frames and state information of these buses, the Bus Mirroring module interacts with the corresponding bus interface modules. Reported frames are then

dThe Bus Mirroring module shall call interfaces of the CAN, LIN, and FlexRay Interface modules only from within the same partition, to which the ComMChannel referenced

Throughout this section, the term CAN bus includes CAN FD buses. A CAN FD bus can transport both classic CAN and CAN FD frames. The Bus Mirroring module accesses the CAN bus through the CAN Interface module (CanIf). After the Bus Mirroring module starts the mirroring of a CAN bus, the CAN Interface module reports received and transmitted CAN and CAN FD frames to the Bus Mirroring module. The CAN bus state

After initialization, the CAN Interface module does not report any frames to the Bus

dWhen [Mirror\\_StartSourceNetwork](#page-76-2) is called to start a CAN source bus, the Bus Mirroring module shall call CanIf\_EnableBusMirroring with MirroringActive set to TRUE to start reporting of received and transmitted CAN frames from the corre-

[Mirror\\_StartSourceNetwork](#page-76-2) receives a ComMChannelId as [network](#page-76-4), while CanIf\_EnableBusMirroring expects a CanIfCtrlId as ControllerId. The

25 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

destination bus.c

<span id="page-24-3"></span>**[SWS\_Mirror\_00166]**

<span id="page-24-0"></span>**7.3 Access to Source Buses**

*Upstream requirements:* [SRS\\_BSW\\_00459](#page-16-9)

<span id="page-24-1"></span>**7.3.1 Access to CAN and CAN FD**

<span id="page-24-2"></span>**7.3.1.1 CAN Source Bus Activation**

*Upstream requirements:* [SRS\\_Mirror\\_00010](#page-18-1)

Mirroring module.

<span id="page-24-4"></span>**[SWS\_Mirror\_00019]**

sponding CAN controller.c

by [MirrorSourceNetwork](#page-114-1) is assigned to.c

filtered before they are mirrored to the destination bus.

is polled cyclically from the [Mirror\\_MainFunction](#page-82-4).

translation of the one to the other can be determined at generation time by following the references from the ComMChannelId to the CanIfCtrlId through the ECU

dWhen [Mirror\\_StopSourceNetwork](#page-76-3) is called to stop a CAN source bus, the Bus Mirroring module shall call CanIf\_EnableBusMirroring with MirroringActive set to FALSE to stop reporting of received and transmitted CAN frames from the corre-

The CAN Interface module reports both received and transmitted CAN (FD) frames with a call to [Mirror\\_ReportCanFrame](#page-78-4). Received frames are reported from the reception interrupt or task, while transmitted frames are reported from the transmission

dThe Bus Mirroring module shall apply appropriate mechanisms to allow calls of [Mir](#page-78-4)[ror\\_ReportCanFrame](#page-78-4) from the partition to which the ComMChannel referenced by [MirrorComMNetworkHandleRef](#page-116-1) is assigned to, e.g. by providing a satellite in this

For each reported CAN (FD) frame, the CAN Interface module provides information about the receiving CAN controller, about the CAN ID, the CAN ID type (extended or standard), and the CAN frame type (CAN FD or CAN 2.0), and the length and the

dWhen [Mirror\\_ReportCanFrame](#page-78-4) is called to report a received or transmitted CAN frame, the Bus Mirroring module shall match the [canId](#page-79-2) containing the actual CAN ID, the ID type, and the frame type against all active statically configured and dynamically added filters of the corresponding source bus. If the CAN frame matches at least one

When mirroring to a (serialized) CAN FD, CAN XL, FlexRay, an IP, or a proprietary destination bus, the source bus is identified by a network ID, but [Mirror\\_Report-](#page-78-4)[CanFrame](#page-78-4) reports the [controllerId](#page-79-3). The translation of the one to the other can

26 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

configuration.

<span id="page-25-3"></span>**[SWS\_Mirror\_00020]**

sponding CAN controller.c

<span id="page-25-0"></span>**7.3.1.2 CAN Frame Acquisition**

confirmation interrupt or task.

actual payload of the frame.

<span id="page-25-2"></span>**[SWS\_Mirror\_00021]**

*Upstream requirements:* [SRS\\_BSW\\_00459](#page-16-9)

*Upstream requirements:* [SRS\\_Mirror\\_00006,](#page-17-1) [SRS\\_Mirror\\_00007](#page-17-0)

filter, it is accepted by the Bus Mirroring module.c

<span id="page-25-1"></span>**[SWS\_Mirror\_00167]**

partition.c

*Upstream requirements:* [SRS\\_Mirror\\_00010](#page-18-1)

be determined at generation time by following the references from the CanIfCtrlId to the [MirrorNetworkId](#page-115-2) through the ECU configuration via [MirrorComMNet-](#page-116-1)

dA CAN mask filter statically configured as [MirrorSourceCanFilterMask](#page-119-1) matches the reported [canId](#page-79-2), if this [canId](#page-79-2) masked by the [MirrorSourceCanFilterCanId-](#page-120-1)

dA CAN mask filter dynamically added by a call to [Mirror\\_AddCanMaskFilter](#page-70-2)

dA CAN range filter statically configured as [MirrorSourceCanFilterRange](#page-117-3) matches the reported [canId](#page-79-2), if the value of this [canId](#page-79-2) is greater than or equal to the [MirrorSourceCanFilterLower](#page-118-0) and smaller than or equal to the [MirrorSource-](#page-118-1)

dA CAN range filter dynamically added by a call to [Mirror\\_AddCanRangeFilter](#page-69-2) matches the reported [canId](#page-79-2), if the value of this [canId](#page-79-2) is greater than or equal to the

dThe Bus Mirroring module shall poll the status of each active CAN source bus by cyclically calling CanIf\_GetControllerMode and CanIf\_GetTrcvMode from the [Mir](#page-82-4)[ror\\_MainFunction](#page-82-4). If the returned ControllerModePtr is CAN\_CS\_STARTED

27 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

matches the reported [canId](#page-79-2), if this [canId](#page-79-2) masked by the [mask](#page-70-3) equals the [id](#page-70-4).c

[workHandleRef](#page-116-1).

<span id="page-26-0"></span>**7.3.1.3 CAN Frame Filters**

*Upstream requirements:* [SRS\\_Mirror\\_00007](#page-17-0)

*Upstream requirements:* [SRS\\_Mirror\\_00007](#page-17-0)

*Upstream requirements:* [SRS\\_Mirror\\_00007](#page-17-0)

*Upstream requirements:* [SRS\\_Mirror\\_00007](#page-17-0)

<span id="page-26-1"></span>**7.3.1.4 CAN Status Acquisition**

[lowerId](#page-69-3) and smaller than or equal to the [upperId](#page-69-4).c

*Upstream requirements:* [SRS\\_Mirror\\_00008,](#page-17-2) [SRS\\_Mirror\\_00009](#page-17-3)

[Mask](#page-120-1) equals the [MirrorSourceCanFilterCanIdCode](#page-119-2).c

<span id="page-26-2"></span>**[SWS\_Mirror\_00022]**

<span id="page-26-3"></span>**[SWS\_Mirror\_00023]**

<span id="page-26-4"></span>**[SWS\_Mirror\_00024]**

[CanFilterUpper](#page-118-1).c

<span id="page-26-5"></span>**[SWS\_Mirror\_00025]**

<span id="page-26-6"></span>**[SWS\_Mirror\_00026]**

and the returned TransceiverModePtr is CANTRCV\_TRCVMODE\_NORMAL, the reported CAN source bus state shall be set to online, otherwise to offline. If the bus is online, the Bus Mirroring module shall call CanIf\_GetControllerErrorState, and if the returned ErrorStatePtr is CAN\_ERRORSTATE\_PASSIVE or CAN\_ERRORSTATE\_BUSOFF, the reported CAN source bus state shall be set to error passive or bus-off, respectively. Additionally, if the bus is online, the Bus Mirroring module shall also call CanIf\_GetControllerTxErrorCounter, and add the

The APIs CanIf\_GetControllerMode and CanIf\_GetControllerErrorState expect a ControllerId, and CanIf\_GetTrcvMode expects a TransceiverId, but a network ID is required to report the status to the output bus. The translation of the ones to the other can be determined at generation time by following the references from the CanIfCtrlId and CanTrcvChannelId, respectively, to the [MirrorNetworkId](#page-115-2)

The Bus Mirroring module accesses the LIN bus through the LIN Interface module (LinIf). After the Bus Mirroring module starts the mirroring of a LIN bus, the LIN Interface module reports received and transmitted LIN frames to the Bus Mirroring module. The LIN bus state is partially reported together with the LIN frames, and partially polled

After initialization, the LIN Interface module does not report any frames to the Bus

dWhen [Mirror\\_StartSourceNetwork](#page-76-2) is called to start a LIN source bus, the Bus Mirroring module shall call LinIf\_EnableBusMirroring with MirroringActive set to TRUE to start reporting of received and transmitted LIN frames from that bus.c

dWhen [Mirror\\_StopSourceNetwork](#page-76-3) is called to stop a LIN source bus, the Bus Mirroring module shall call LinIf\_EnableBusMirroring with MirroringActive set to FALSE to stop reporting of received and transmitted LIN frames from that bus.c

28 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

returned TxErrorCounterPtr to the reported CAN source bus state.c

through the ECU configuration via [MirrorComMNetworkHandleRef](#page-116-1).

<span id="page-27-0"></span>**7.3.2 Access to LIN**

Mirroring module.

<span id="page-27-2"></span>**[SWS\_Mirror\_00027]**

<span id="page-27-3"></span>**[SWS\_Mirror\_00028]**

cyclically from the [Mirror\\_MainFunction](#page-82-4).

<span id="page-27-1"></span>**7.3.2.1 LIN Source Bus Activation**

*Upstream requirements:* [SRS\\_Mirror\\_00010](#page-18-1)

*Upstream requirements:* [SRS\\_Mirror\\_00010](#page-18-1)

<span id="page-28-0"></span>**7.3.2.2 LIN Frame Acquisition**

*Upstream requirements:* [SRS\\_BSW\\_00459](#page-16-9)

frame, and about the reception or transmission status.

*Upstream requirements:* [SRS\\_Mirror\\_00006,](#page-17-1) [SRS\\_Mirror\\_00007](#page-17-0)

<span id="page-28-2"></span>**[SWS\_Mirror\_00168]**

<span id="page-28-3"></span>**[SWS\_Mirror\_00029]**

significant bits.

by the Bus Mirroring module.c

<span id="page-28-1"></span>**7.3.2.3 LIN Frame Filters**

*Upstream requirements:* [SRS\\_Mirror\\_00007](#page-17-0)

*Upstream requirements:* [SRS\\_Mirror\\_00007](#page-17-0)

[Mask](#page-128-0) equals the [MirrorSourceLinFilterLinIdCode](#page-128-1).c

<span id="page-28-4"></span>**[SWS\_Mirror\_00030]**

<span id="page-28-5"></span>**[SWS\_Mirror\_00031]**

partition.c

The LIN Interface module reports both received and transmitted LIN frames with a call to [Mirror\\_ReportLinFrame](#page-79-4). Received and transmitted frames are reported from the LIN schedule processing after the corresponding status check has been executed.

dThe Bus Mirroring module shall apply appropriate mechanisms to allow calls of [Mir](#page-79-4)[ror\\_ReportLinFrame](#page-79-4) from the partition to which the ComMChannel referenced by [MirrorComMNetworkHandleRef](#page-125-3) is assigned to, e.g. by providing a satellite in this

For each reported LIN frame, the LIN Interface module provides information about the receiving bus, about the protected ID (PID), the length, and the actual payload of the

dWhen [Mirror\\_ReportLinFrame](#page-79-4) is called to report a received or transmitted LIN frame, the Bus Mirroring module shall extract the frame ID from the reported [pid](#page-79-5) and match it against all active statically configured and dynamically added filters of the corresponding source bus. If the LIN frame matches at least one filter, it is accepted

The frame ID of a LIN frame is calculated from the PID by removing the two most

dA LIN mask filter statically configured as [MirrorSourceLinFilterMask](#page-127-1) matches the reported frame ID, if this ID masked by the [MirrorSourceLinFilterLinId-](#page-128-0)

dA LIN mask filter dynamically added by a call to [Mirror\\_AddLinMaskFilter](#page-71-1)

29 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

matches the reported frame ID, if this ID masked by the [mask](#page-71-2) equals the [id](#page-71-3).c

<span id="page-29-2"></span>**[SWS\_Mirror\_00032]**

<span id="page-29-3"></span>**[SWS\_Mirror\_00033]**

<span id="page-29-4"></span>**[SWS\_Mirror\_00034]**

<span id="page-29-5"></span>**[SWS\_Mirror\_00035]**

<span id="page-29-1"></span>**7.3.3 Access to FlexRay**

be connected to several controllers.

[terUpper](#page-126-1).c

*Upstream requirements:* [SRS\\_Mirror\\_00007](#page-17-0)

*Upstream requirements:* [SRS\\_Mirror\\_00007](#page-17-0)

<span id="page-29-0"></span>**7.3.2.4 LIN Status Acquisition**

[lowerId](#page-70-6) and smaller than or equal to the [upperId](#page-70-7).c

*Upstream requirements:* [SRS\\_Mirror\\_00008,](#page-17-2) [SRS\\_Mirror\\_00009](#page-17-3)

*Upstream requirements:* [SRS\\_Mirror\\_00008,](#page-17-2) [SRS\\_Mirror\\_00009](#page-17-3)

bus state shall be set to online, otherwise to offline.c

transmission error, transmission error, reception error, or no response.c

dA LIN range filter statically configured as [MirrorSourceLinFilterRange](#page-125-4) matches the reported frame ID, if the value of this ID is greater than or equal to the [Mirror-](#page-126-0)[SourceLinFilterLower](#page-126-0) and smaller than or equal to the [MirrorSourceLinFil-](#page-126-1)

dA LIN range filter dynamically added by a call to [Mirror\\_AddLinRangeFilter](#page-70-5) matches the reported frame ID, if the value of this ID is greater than or equal to the

dThe Bus Mirroring module shall evaluate the [status](#page-79-6) reported by [Mirror\\_Re](#page-79-4)[portLinFrame](#page-79-4). If it is LIN\_TX\_HEADER\_ERROR, LIN\_TX\_ERROR, LIN\_RX\_ERROR, or LIN\_RX\_NO\_RESPONSE, the reported LIN source bus state shall be set to header

dThe Bus Mirroring module shall poll the status of each active LIN source bus by cyclically calling LinIf\_GetTrcvMode from the [Mirror\\_MainFunction](#page-82-4). If the returned TransceiverModePtr is LINTRCV\_TRCV\_MODE\_NORMAL, the reported LIN source

The Bus Mirroring module accesses the FlexRay bus through the FlexRay Interface module (FrIf). After the Bus Mirroring module starts the mirroring of a FlexRay bus, the FlexRay Interface module reports received and transmitted FlexRay frames to the Bus Mirroring module. The FlexRay bus state is polled cyclically from the [Mirror\\_-](#page-82-4) [MainFunction](#page-82-4). A FlexRay source bus corresponds to a FlexRay cluster, which can

30 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-30-0"></span>**7.3.3.1 FlexRay Source Bus Activation**

*Upstream requirements:* [SRS\\_Mirror\\_00010](#page-18-1)

*Upstream requirements:* [SRS\\_Mirror\\_00010](#page-18-1)

<span id="page-30-1"></span>**7.3.3.2 FlexRay Frame Acquisition**

*Upstream requirements:* [SRS\\_BSW\\_00459](#page-16-9)

FlexRay frames from the corresponding FlexRay cluster.c

ted FlexRay frames from the corresponding FlexRay cluster.c

Mirroring module.

<span id="page-30-3"></span>**[SWS\_Mirror\_00036]**

ECU configuration.

Interface.

<span id="page-30-2"></span>**[SWS\_Mirror\_00169]**

lite in this partition.c

<span id="page-30-4"></span>**[SWS\_Mirror\_00037]**

After initialization, the FlexRay Interface module does not report any frames to the Bus

dWhen [Mirror\\_StartSourceNetwork](#page-76-2) is called to start a FlexRay source bus, the Bus Mirroring module shall call FrIf\_EnableBusMirroring with FrIf\_MirroringActive set to TRUE to start reporting of received and transmitted

[Mirror\\_StartSourceNetwork](#page-76-2) receives a ComMChannelId as [network](#page-76-4), while FrIf\_EnableBusMirroring expects a FrIfClstIdx as FrIf\_ClstIdx. The translation of the one to the other can be determined at generation time by following the references from the ComMChannelId to the the related FrIfClstIdx through the

dWhen [Mirror\\_StopSourceNetwork](#page-76-3) is called to stop a FlexRay source bus, the Bus Mirroring module shall call FrIf\_EnableBusMirroring with FrIf\_MirroringActive set to FALSE to stop reporting of received and transmit-

The FlexRay Interface module reports both received and transmitted FlexRay frames with a call to [Mirror\\_ReportFlexRayFrame](#page-80-3). Received and transmitted frames are reported from the job list execution function or the transmit function of the FlexRay

dThe Bus Mirroring module shall apply appropriate mechanisms to allow calls of [Mirror\\_ReportFlexRayFrame](#page-80-3) from the partition to which the ComMChannel referenced by [MirrorComMNetworkHandleRef](#page-131-2) is assigned to, e.g. by providing a satel-

31 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

For each reported FlexRay frame, the FlexRay Interface module provides information about the receiving FlexRay controller and about the slot ID and cycle, the length and

dWhen [Mirror\\_ReportFlexRayFrame](#page-80-3) is called to report a received or transmitted FlexRay frame ([txConflict](#page-80-4) is reported as FALSE), the Bus Mirroring module shall match the [slotId](#page-80-5) and [cycle](#page-80-6) against all active statically configured and dynamically added filters of the corresponding source bus. If the FlexRay frame matches at least

On the destination bus, the source bus is identified by a network ID, but [Mirror\\_-](#page-80-3) [ReportFlexRayFrame](#page-80-3) reports the [controllerId](#page-80-7). The translation of the one to the other can be determined at generation time by following the references from the FrIfCtrlIdx to the [MirrorNetworkId](#page-130-2) through the ECU configuration via [Mirror-](#page-131-2)

dA FlexRay filter statically configured as [MirrorSourceFlexRayFilter](#page-131-1) matches the reported [slotId](#page-80-5) and [cycle](#page-80-6) if the [slotId](#page-80-5) is greater than or equal to the [MirrorSourceFlexRayFilterLowerSlot](#page-133-0) and smaller than or equal to the [Mir](#page-134-2)[rorSourceFlexRayFilterUpperSlot](#page-134-2) and if the [cycle](#page-80-6) modulo [MirrorSource-](#page-132-0)[FlexRayFilterCycleRepetition](#page-132-0) is greater than or equal to the [MirrorSource-](#page-133-1)[FlexRayFilterLowerBaseCycle](#page-133-1) and smaller than or equal to the [Mirror-](#page-133-2)

dA FlexRay filter dynamically added by a call to [Mirror\\_AddFlexRayFilter](#page-72-3) matches the reported [slotId](#page-80-5) and [cycle](#page-80-6) if the [slotId](#page-80-5) is greater than or equal to the [lowerSlotId](#page-72-4) and smaller than or equal to the [upperSlotId](#page-72-5) and if the [cycle](#page-80-6) modulo [cycleRepetition](#page-72-6) is greater than or equal to the [lowerBaseCycle](#page-72-7) and

32 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

the actual payload of the frame, and information about transmission conflicts.

*Upstream requirements:* [SRS\\_Mirror\\_00006,](#page-17-1) [SRS\\_Mirror\\_00007](#page-17-0)

one filter, it is accepted by the Bus Mirroring module.c

<span id="page-31-1"></span>**[SWS\_Mirror\_00038]**

[ComMNetworkHandleRef](#page-131-2).

<span id="page-31-2"></span>**[SWS\_Mirror\_00039]**

<span id="page-31-3"></span>**[SWS\_Mirror\_00040]**

<span id="page-31-0"></span>**7.3.3.3 FlexRay Frame Filters**

*Upstream requirements:* [SRS\\_Mirror\\_00007](#page-17-0)

[SourceFlexRayFilterUpperBaseCycle](#page-133-2).c

smaller than or equal to the [upperBaseCycle](#page-72-8).c

*Upstream requirements:* [SRS\\_Mirror\\_00007](#page-17-0)

<span id="page-32-0"></span>**7.3.3.4 FlexRay Status Acquisition**

*Upstream requirements:* [SRS\\_Mirror\\_00008,](#page-17-2) [SRS\\_Mirror\\_00009](#page-17-3)

*Upstream requirements:* [SRS\\_Mirror\\_00008,](#page-17-2) [SRS\\_Mirror\\_00009](#page-17-3)

date the reported FlexRay source bus state accordingly.c

*Upstream requirements:* [SRS\\_Mirror\\_00008,](#page-17-2) [SRS\\_Mirror\\_00009](#page-17-3)

dWhen [Mirror\\_ReportFlexRayFrame](#page-80-3) is called to report a transmission conflict [\(](#page-80-4) [txConflict](#page-80-4) is reported as TRUE), the Bus Mirroring module shall match the [slotId](#page-80-5) and [cycle](#page-80-6) against all active statically configured and dynamically added filters. If it matches at least one filter, the reported FlexRay source bus state for that frame shall

The callback [Mirror\\_ReportFlexRayFrame](#page-80-3) reports a [controllerId](#page-80-7) and the API FrIf\_GetPOCStatus expects a FrIf\_CtrlIdx, but a network ID is required to report the status to the output bus. The translation of the one to the other can be determined at generation time by following the references from the FrIfCtrlIdx to the [MirrorNetworkId](#page-115-2) through the ECU configuration via [MirrorComMNetworkHan-](#page-116-1)

dWhen [Mirror\\_ReportFlexRayChannelStatus](#page-80-8) is called to report the FlexRay channel state, the Bus Mirroring module shall compare the reported states with the previously reported states. It the states differ in Bit 1 (vSS!SyntaxError), Bit 2 (vSS!ContentError), and/or Bit 4 (vSS!Bviolation), the Bus Mirroring module shall up-

The callback [Mirror\\_ReportFlexRayChannelStatus](#page-80-8) reports a [clusterId](#page-81-1) and the API FrIf\_GetState expects a FrIf\_ClstIdx, but a network ID is required to report the status to the output bus. The translation of the one to the other can be determined at generation time by following the references from the FrIfClstIdx to the [MirrorNetworkId](#page-130-2) through the ECU configuration via [MirrorComMNetworkHan-](#page-131-2)

dThe Bus Mirroring module shall poll the status of each active FlexRay source bus by cyclically calling FrIf\_GetState from the [Mirror\\_MainFunction](#page-82-4). If the returned FrIf\_StatePtr is FRIF\_STATE\_ONLINE, the reported FlexRay source bus state shall be set to online, otherwise to offline. If the bus is online, the Bus Mirroring module shall also call FrIf\_GetPOCStatus for each controller connected to the FlexRay cluster. If the returned Fr\_POCStateType is FR\_POCSTATE\_NORMAL\_ACTIVE for

33 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-32-1"></span>**[SWS\_Mirror\_00041]**

[dleRef](#page-116-1).

[dleRef](#page-131-2).

<span id="page-32-2"></span>**[SWS\_Mirror\_00042]**

<span id="page-32-3"></span>**[SWS\_Mirror\_00146]**

be set to transmission conflict.c

all controllers, the reported source bus state shall be synchronous and normal active; if Fr\_POCStateType is FR\_POCSTATE\_NORMAL\_PASSIVE for at least one controller, the reported source bus state shall be synchronous but not normal active; if Fr\_POCStateType is in any other state for at least one controller, the reported source

When mirroring to a serialized CAN FD destination bus, a FlexRay destination bus, a CAN XL destination bus, an IP destination bus like Ethernet, or a proprietary network connected as CDD, the Bus Mirroring module applies a protocol to pack several smaller

The first sub section of this section [\(Section](#page-33-1) [7.4.1\)](#page-33-1) defines how the Bus Mirroring module places the source frames onto a destination frame using the mirroring protocol, and

The second section [\(Section](#page-38-0) [7.4.2\)](#page-38-0) shows the exact layout of the protocol and the

This section describes how to handle the mirroring protocol, which is defined in [Section](#page-38-0)

dWhen the Bus Mirroring module is initialized or when [Mirror\\_SwitchDestNetwork](#page-75-2) is called to activate a serialized CAN FD ([MirrorDestNetworkCanFD](#page-139-1) where [Mir](#page-140-0)[rorDestProtocolType](#page-140-0) is not set to [MIRROR\\_PT\\_NONE](#page-140-1)), FlexRay ([MirrorDest-](#page-142-1)[NetworkFlexRay](#page-142-1)), CAN XL ([MirrorDestNetworkCanXL](#page-141-1)), IP ([MirrorDestNet](#page-144-1)[workIp](#page-144-1)), or proprietary ([MirrorDestNetworkCdd](#page-144-2)) destination bus, the Bus Mirroring module shall activate a new destination frame buffer and reset the [SequenceNum-](#page-40-6)

34 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

how the queueing is applied before transmitting a destination frames.

bus state shall be neither synchronous nor normal active.c

frames into one large frame of the destination bus.

meaning and usage of the fields in the protocol.

<span id="page-33-1"></span>**7.4.1 Handling of Destination Frames**

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

[7.4.2.](#page-38-0)

[ber](#page-40-6) to 0.c

<span id="page-33-2"></span>**7.4.1.1 Creation**

<span id="page-33-3"></span>**[SWS\_Mirror\_00043]**

<span id="page-33-0"></span>**7.4 Serialized Mirroring**

<span id="page-34-0"></span>**[SWS\_Mirror\_00044]**

[\[SWS\\_Mirror\\_00055\]](#page-39-2).

<span id="page-34-1"></span>**[SWS\_Mirror\_00045]**

ceived source frame.

<span id="page-34-2"></span>**[SWS\_Mirror\_00046]**

[DataLength](#page-41-5).

[ength](#page-41-5) field shall be set to 0.

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

item to the header field [DataLength](#page-41-5).

set to 0 and the [NetworkState](#page-45-8) field shall be omitted.c

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

dWhen the first data item is added to an empty destination frame buffer (as described in [\[SWS\\_Mirror\\_00045\]](#page-34-1), [\[SWS\\_Mirror\\_00046\]](#page-34-2), or [\[SWS\\_Mirror\\_00047\]](#page-35-1)) the Bus Mirroring module shall first write the header to the buffer in the layout defined by

The [ProtocolVersion](#page-39-4) field shall be set to 1, the [SequenceNumber](#page-40-6) to the incremented [SequenceNumber](#page-40-6) of the last destination frame, the [HeaderTimestamp](#page-40-7) shall be filled with the information returned by StbM\_GetCurrentTime, and the [DataL-](#page-41-5)

If the optional configuration parameter [MirrorDestTransmissionDeadline](#page-144-3) is con-

dWhen a source frame has been received as described in [\[SWS\\_Mirror\\_00021\]](#page-25-2), [\[SWS\\_Mirror\\_00029\]](#page-28-3), or [\[SWS\\_Mirror\\_00038\]](#page-31-1), the Bus Mirroring module shall create a new data item and place it as at the end of the currently active destination frame buffer in the layout defined by [\[SWS\\_Mirror\\_00064\]](#page-42-2), and it shall add the size of the new data

The [Timestamp](#page-42-1) field of the new data item shall be set to the difference between the time stamp contained in the header and the current time acquired using StbM\_GetCurrentTime expressed in multiples of 10 µs, the [FrameIDAvailable](#page-43-7) and [PayloadAvailable](#page-44-7) bits shall be set to 1, and the fields [NetworkType](#page-44-8), [Net](#page-45-7)[workID](#page-45-7), [FrameID](#page-50-2), [PayloadLength](#page-53-6), and [Payload](#page-54-6) shall be set according to the re-

If the reported source bus state changed since the last transmission of a source frame, the [NetworkStateAvailable](#page-43-8) bit shall be set to 1 and the [NetworkState](#page-45-8) field to the reported source bus state. Otherwise, the [NetworkStateAvailable](#page-43-8) bit shall be

dWhen a new FlexRay transmission conflict was reported as described in [\[SWS\\_Mirror\\_00041\]](#page-32-1), the Bus Mirroring module shall create a new data item and place it at the end of the currently active destination frame buffer in the layout defined by [\[SWS\\_Mirror\\_00064\]](#page-42-2), and it shall add the size of the new data item to the header field

The [Timestamp](#page-42-1) field of the data item shall be set to the difference between the time stamp contained in the header and the current time acquired using StbM\_GetCurrentTime expressed in multiples of 10 µs, the [FrameIDAvailable](#page-43-7)

35 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

figured, the Bus Mirroring module shall start the transmission timeout timer.c

and [NetworkStateAvailable](#page-43-8) bits shall be set to 1, and the fields [NetworkType](#page-44-8), [NetworkID](#page-45-7), and [FrameID](#page-50-2) shall be set according to the reported transmission conflict.

The [PayloadAvailable](#page-44-7) bit shall be set to 0, and the fields [PayloadLength](#page-53-6) and

Each reported FlexRay transmission conflict invalidates a preceding FlexRay frame. The invalidated FlexRay frame could be located in another destination frame than the

dWhen the reported source bus state has changed and if no source frame is received from the same source bus within one main function cycle, the Bus Mirroring module shall create a new data item and place it at the end of the currently active destination frame buffer in the layout defined by [\[SWS\\_Mirror\\_00064\]](#page-42-2), and it shall add the size of

The [Timestamp](#page-42-1) field of the data item shall be set to the difference between the time stamp contained in the header and the current time acquired using StbM\_GetCurrentTime expressed in multiples of 10 µs. The [Network-](#page-43-8)[StateAvailable](#page-43-8) bit shall be set to 1, the fields [NetworkType](#page-44-8) and [NetworkID](#page-45-7) shall be set according to the reported source bus, and the [NetworkState](#page-45-8) field shall be set

Depending on the currently reported source bus state, the [FrameIDAvailable](#page-43-7) shall be set to 1 or 0. In the first case, the [FrameID](#page-50-2) shall be set according to the reported

The [PayloadAvailable](#page-44-7) bit shall be set to 0, and the fields [PayloadLength](#page-53-6) and

[Section](#page-45-1) [7.4.2.2.7](#page-45-1) lists the error codes that can be reported in the [NetworkState](#page-45-8) field

dWhen a data item does not fit in the remaining space of the currently active destination frame buffer, the Bus Mirroring module shall place this buffer in the queue and activate a new destination frame buffer. The data item shall then be placed in the new buffer.c

36 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

source bus, and in the latter case the [FrameID](#page-50-2) shall be omitted.

and describes the necessity to provide the [FrameID](#page-50-2).

*Upstream requirements:* [SRS\\_Mirror\\_00008,](#page-17-2) [SRS\\_Mirror\\_00013](#page-18-2)

The [NetworkState](#page-45-8) field shall be set to the reported source bus state.

[Payload](#page-54-6) shall be omitted.c

<span id="page-35-1"></span>**[SWS\_Mirror\_00047]**

corresponding transmission conflict.

to the reported source bus state.

[Payload](#page-54-6) shall be omitted.c

<span id="page-35-0"></span>**7.4.1.2 Queueing**

<span id="page-35-2"></span>**[SWS\_Mirror\_00048]**

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

the new data item to the header field [DataLength](#page-41-5).

<span id="page-36-2"></span>**[SWS\_Mirror\_00049]**

<span id="page-36-3"></span>**[SWS\_Mirror\_00050]**

<span id="page-36-1"></span>**[SWS\_Mirror\_00113]**

<span id="page-36-0"></span>**7.4.1.3 Transmission**

<span id="page-36-4"></span>**[SWS\_Mirror\_00051]**

*Upstream requirements:* [SRS\\_Mirror\\_00013](#page-18-2)

of the queued destination frame.c

[Mirror\\_TriggerTransmit](#page-82-5).

frame buffer.c

buffer.c

buffer.c

*Upstream requirements:* [SRS\\_Mirror\\_00008,](#page-17-2) [SRS\\_Mirror\\_00013](#page-18-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008,](#page-17-2) [SRS\\_Mirror\\_00013](#page-18-2)

PduLength of the Pdu referenced by [MirrorDestPduRef](#page-139-2).

*Upstream requirements:* [SRS\\_Mirror\\_00013,](#page-18-2) [SRS\\_BSW\\_00386](#page-16-6)

dWhen the relative time stamp of a data item exceeds 655.35 ms, the Bus Mirroring module shall place the currently active destination frame buffer in the queue and activate a new destination frame buffer. The data item shall then be placed in the new

dIf the optional configuration parameter [MirrorDestTransmissionDeadline](#page-144-3) is configured and the transmission timeout expires, the Bus Mirroring module shall place the currently active destination frame buffer in the queue and active a new destination

The size of the queue for the serialized destination frames is determined by the configuration parameter [MirrorDestQueueSize](#page-144-4), the size of the queue elements by the

dIf a destination frame cannot be placed in the queue because the queue is already full, the Bus Mirroring module shall drop that destination frame, report the runtime error [MIRROR\\_E\\_QUEUE\\_OVERRUN](#page-63-8), and shall set (to 1) the Frames Lost bit of the [NetworkState](#page-45-8) of the next data item created in the currently active destination frame

dTo initiate the transmission of a queued serialized destination frame, the Bus Mirroring module shall call PduR\_MirrorTransmit with PduInfoPtr->MetaDataPtr set to the NULL\_PTR and PduInfoPtr->SduLength set to the actually written part of the destination frame. If [MirrorDestPduUsesTriggerTransmit](#page-138-0) is enabled, PduInfoPtr->SduDataPtr shall be set to the NULL\_PTR, otherwise to the used part

A NULL\_PTR for PduInfoPtr->SduDataPtr ensures that the destination bus interface module (FrIf, CanIf, SoAd, or a CDD) fetches the destination frame using

37 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-37-0"></span>**[SWS\_Mirror\_00150]**

<span id="page-37-2"></span>**[SWS\_Mirror\_00053]**

<span id="page-37-3"></span>**[SWS\_Mirror\_00160]**

<span id="page-37-1"></span>**[SWS\_Mirror\_00052]**

<span id="page-37-4"></span>**[SWS\_Mirror\_00161]**

[mation](#page-81-2).c

[tion](#page-81-2) callback.c

*Upstream requirements:* [SRS\\_Mirror\\_00013](#page-18-2)

*Upstream requirements:* [SRS\\_Mirror\\_00013](#page-18-2)

*Upstream requirements:* [SRS\\_Mirror\\_00013](#page-18-2)

*Upstream requirements:* [SRS\\_Mirror\\_00013](#page-18-2)

confirmed by a call to [Mirror\\_TxConfirmation](#page-81-2).c

a tester can sort them correctly.

buffer.c

*Upstream requirements:* [SRS\\_Mirror\\_00013,](#page-18-2) [SRS\\_BSW\\_00386](#page-16-6)

[workFlexRay](#page-142-1) may contain a set of [MirrorDestPdu](#page-137-1)s.

dIf the PduR\_MirrorTransmit returns E\_NOT\_OK, the Bus Mirroring module shall immediately remove the destination frame from the queue, shall report the runtime error [MIRROR\\_E\\_TRANSMIT\\_FAILED](#page-63-9), and shall set (to 1) the Frames Lost bit of the [NetworkState](#page-45-8) of the next data item created in the currently active destination frame

dThe Bus Mirroring module shall initiate the transmission of queued serialized destination frames from the [Mirror\\_MainFunction](#page-82-4) and from the [Mirror\\_TxConfirma-](#page-81-2)

To enable a suitable throughput on a FlexRay destination bus, the [MirrorDestNet-](#page-142-1)

dIf a set of [MirrorDestPdu](#page-137-1)s is configured for a [MirrorDestNetworkFlexRay](#page-142-1), the

The [SequenceNumber](#page-40-6) together with the [Timestamp](#page-42-1) of the data items will ensure that

dIn case the active destination channel is [MirrorDestNetworkCanFD](#page-139-1), [Mir](#page-141-1)[rorDestNetworkCanXL](#page-141-1), [MirrorDestNetworkIp](#page-144-1) or [MirrorDestNetworkCdd](#page-144-2), the Bus Mirroring module shall not transmit the next serialized destination frame before the previous destination frame has been confirmed by a call to [Mirror\\_TxConfir-](#page-81-2)

dIn case the active destination channel is [MirrorDestNetworkFlexRay](#page-142-1), the Bus Mirroring module shall not transmit the next serialized destination frame using the same [MirrorDestPdu](#page-137-1) before the previous transmission of that [MirrorDestPdu](#page-137-1) has been

38 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

Bus Mirroring module shall use the PDUs of this set in arbitrary order.c

This ensures that queued destination frames are transmitted as fast as possible.

<span id="page-38-3"></span>**[SWS\_Mirror\_00054]**

<span id="page-38-1"></span>**[SWS\_Mirror\_00151]**

<span id="page-38-4"></span>**[SWS\_Mirror\_00152]**

<span id="page-38-2"></span>**[SWS\_Mirror\_00153]**

<span id="page-38-0"></span>**7.4.2 Mirroring Protocol**

(see [Section](#page-41-1) [7.4.2.2\)](#page-41-1).

buffer.c

bus.

*Upstream requirements:* [SRS\\_Mirror\\_00013](#page-18-2)

*Upstream requirements:* [SRS\\_Mirror\\_00013](#page-18-2)

destination frame from the queue.c

dWhen [Mirror\\_TriggerTransmit](#page-82-5) is called for a serialized destination frame, the Mirror module shall copy the used part of the queued destination frame to [PduInfoPtr](#page-82-6)

dIf the [PduInfoPtr-](#page-82-6)>SduLength provided by [Mirror\\_TriggerTransmit](#page-82-5) is too small for the currently transmitted serialized destination frame, the Bus Mirroring module shall remove the destination frame from the queue, shall report the runtime error [MIRROR\\_E\\_TRANSMIT\\_FAILED](#page-63-9), shall set (to 1) the Frames Lost bit of the [Network-](#page-45-8)[State](#page-45-8) of the next data item created in the currently active serialized destination frame

dWhen [Mirror\\_TxConfirmation](#page-81-2) is called to report the successful or failed transmission of a serialized destination frame, the Bus Mirroring module shall remove the

dIf the [Mirror\\_TxConfirmation](#page-81-2) reports the failed transmission of a serialized destination frame ([result](#page-81-3) is E\_NOT\_OK), the Bus Mirroring module shall report the runtime error [MIRROR\\_E\\_TRANSMIT\\_FAILED](#page-63-9), and shall set (to 1) the Frames Lost bit of the [NetworkState](#page-45-8) of the next data item created in the currently active destination frame

The protocol that is applied by the Bus Mirroring module for IP, FlexRay, and proprietary destination buses is shown in [Figure](#page-38-5) [7.2,](#page-38-5) in this example for an Ethernet destination

<span id="page-38-5"></span>**Figure 7.2: Bus Mirroring Serialization Protocol**

The protocol consists of a header (see [Section](#page-39-0) [7.4.2.1\)](#page-39-0) followed by several data items

39 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

->SduDataPtr and update [PduInfoPtr-](#page-82-6)>SduLength accordingly.c

*Upstream requirements:* [SRS\\_Mirror\\_00013,](#page-18-2) [SRS\\_BSW\\_00386](#page-16-6)

buffer, and shall return E\_NOT\_OK to stop this transmission.c

*Upstream requirements:* [SRS\\_Mirror\\_00013,](#page-18-2) [SRS\\_BSW\\_00386](#page-16-6)

In the tables and descriptions of this section, the byte numbers increase in the same sequence as the bytes are transmitted on the destination bus, starting from 0. The bit numbers decrease, the most significant bit of a byte being bit 7 and the least significant

<span id="page-39-5"></span>**Figure 7.3: Bus Mirroring Protocol Header**

dThe header of a Bus Mirroring destination frame shall contain the following fields in

The fields of the header are described in detail in the following subsections.

dThe [ProtocolVersion](#page-39-4) shall indicate the layout of the header and the data items. The layout currently defined in this section is identified by [ProtocolVersion](#page-39-4) 1. The

40 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

Every destination frame starts with a header, which is shown in [Figure](#page-39-5) [7.3.](#page-39-5)

bit 0.

<span id="page-39-0"></span>**7.4.2.1 Header Layout**

<span id="page-39-2"></span>**[SWS\_Mirror\_00055]**

1. [ProtocolVersion](#page-39-4)

2. [SequenceNumber](#page-40-6)

3. [HeaderTimestamp](#page-40-7)

<span id="page-39-4"></span><span id="page-39-1"></span>**7.4.2.1.1 ProtocolVersion**

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

<span id="page-39-3"></span>**[SWS\_Mirror\_00056]**

4. [DataLength](#page-41-5)

this order:

c

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

range [2 . . 127] is reserved for future extensions of the AUTOSAR defined protocol, the

The protocol version allows the tester tool to interpret the protocol correctly, and to

dThe [SequenceNumber](#page-40-6) shall increase with each transmission of a destination frame. After initialization or after switching the destination bus with [Mirror\\_SwitchDest-](#page-75-2)

This means that the [SequenceNumber](#page-40-6) will wrap around to 0 after it reached 255. A

dThe [HeaderTimestamp](#page-40-7) shall reflect the time when collection of data items into the destination frame started. This time shall be given as the absolute number of seconds

41 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

The sequence number allows the tester tool to identify lost destination frames.

range [128 . . 255] is available for customer specific protocols.c

dThe width of the [ProtocolVersion](#page-39-4) field shall be 8 bits.c

enable different layouts of the protocol.

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

and nanoseconds since January 1st of 1970.c

dThe width of the [SequenceNumber](#page-40-6) field shall be 8 bits.c

tester has to cope with this behavior and still sort the frames correctly.

<span id="page-40-2"></span>**[SWS\_Mirror\_00057]**

<span id="page-40-3"></span>**[SWS\_Mirror\_00058]**

<span id="page-40-4"></span>**[SWS\_Mirror\_00059]**

<span id="page-40-6"></span><span id="page-40-0"></span>**7.4.2.1.2 SequenceNumber**

[Network](#page-75-2), it shall start from 0.c

<span id="page-40-7"></span><span id="page-40-1"></span>**7.4.2.1.3 HeaderTimestamp**

<span id="page-40-5"></span>**[SWS\_Mirror\_00060]**

<span id="page-41-2"></span>**[SWS\_Mirror\_00061]**

**Byte 1**

<span id="page-41-0"></span>**7.4.2.1.4 DataLength**

<span id="page-41-3"></span>**[SWS\_Mirror\_00062]**

<span id="page-41-4"></span>**[SWS\_Mirror\_00063]**

byte order (MSB first).c

<span id="page-41-1"></span>**7.4.2.2 Data Item Layout**

**Byte 0**

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

**Byte 2**

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

of the length of all data items in the destination frame.c

[Table](#page-0-0) [7.1](#page-0-0) shows the layout of the [HeaderTimestamp](#page-40-7).

**Byte 3**

dThe total width of the [HeaderTimestamp](#page-40-7) field shall be 10 bytes, where the seconds take the upper 48 Bits and the nanoseconds take the lower 32 Bits. Both elements of the the [HeaderTimestamp](#page-40-7) field shall be encoded in network byte order (MSB first).c

**HeaderTimestamp**

<span id="page-41-5"></span>**Table 7.1: Layout of [HeaderTimestamp](#page-40-7)**

dThe [DataLength](#page-41-5) shall give the number of bytes following the header. It is the sum

dThe width of the [DataLength](#page-41-5) field shall be 16 bits. It shall be encoded in network

42 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

Every source frame is placed in a data item, which is shown in [Figure](#page-42-4) [7.4.](#page-42-4)

**Byte 5**

Seconds (48 bits, MSB first) Nanoseconds (32 bits, MSB first)

**Byte 6**

**Byte 7**

**Byte 8**

**Byte 9**

**Byte 4**

<span id="page-42-4"></span>**Figure 7.4: Bus Mirroring Protocol Data Item**

dData items of a Bus Mirroring destination frame shall contain the following fields in

The fields of the data item are described in detail in the following sub sections.

dThe [Timestamp](#page-42-1) shall reflect the temporal offset of the source frame reception from the [HeaderTimestamp](#page-40-7), i.e. the time that passed since collection of data items into

43 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

the destination frame started. It shall be given in multiples of 10 µs.c

<span id="page-42-2"></span>**[SWS\_Mirror\_00064]**

1. [Timestamp](#page-42-1)

this order:

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

2. [NetworkStateAvailable](#page-43-8)

3. [FrameIDAvailable](#page-43-7)

4. [PayloadAvailable](#page-44-7)

7. [NetworkState](#page-45-8) (optional)

9. [PayloadLength](#page-53-6) (optional)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

8. [FrameID](#page-50-2) (optional)

10. [Payload](#page-54-6) (optional)

<span id="page-42-1"></span><span id="page-42-0"></span>**7.4.2.2.1 Timestamp**

<span id="page-42-3"></span>**[SWS\_Mirror\_00065]**

c

5. [NetworkType](#page-44-8)

6. [NetworkID](#page-45-7)

<span id="page-43-2"></span>**[SWS\_Mirror\_00066]**

order (MSB first).c

<span id="page-43-3"></span>**[SWS\_Mirror\_00067]**

<span id="page-43-4"></span>**[SWS\_Mirror\_00068]**

<span id="page-43-5"></span>**[SWS\_Mirror\_00069]**

shall be omitted.c

<span id="page-43-6"></span>**[SWS\_Mirror\_00070]**

<span id="page-43-7"></span><span id="page-43-1"></span>**7.4.2.2.3 FrameIDAvailable**

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

<span id="page-43-8"></span><span id="page-43-0"></span>**7.4.2.2.2 NetworkStateAvailable**

If it is 0, that field shall be omitted.c

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

dThe width of the [FrameIDAvailable](#page-43-7) field shall be 1 bit.c

dThe width of the [NetworkStateAvailable](#page-43-8) field shall be 1 bit.c

dThe width of the [Timestamp](#page-42-1) field shall be 16 bits. It shall be encoded in network byte

dThe [NetworkStateAvailable](#page-43-8) shall indicate whether the field [NetworkState](#page-45-8) is present in the data item. If [NetworkStateAvailable](#page-43-8) is 1, that field shall be present.

dThe [FrameIDAvailable](#page-43-7) shall indicate whether the field [FrameID](#page-50-2) is present in the data item. If [FrameIDAvailable](#page-43-7) is 1, that field shall be present. If it is 0, that field

44 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-44-7"></span><span id="page-44-0"></span>**7.4.2.2.4 PayloadAvailable**

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

<span id="page-44-6"></span>**[SWS\_Mirror\_00170] Values of [NetworkType](#page-44-8)**

**cal**

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Invalid* 0 **Network Type Numeri-**

CAN or CAN FD 1 LIN 2 FlexRay 3 Ethernet 4

be present. If it is 0, these fields shall be omitted.c

dThe width of the [PayloadAvailable](#page-44-7) field shall be 1 bit.c

dThe [NetworkType](#page-44-8) shall indicate the type of the source bus.c

dThe [PayloadAvailable](#page-44-7) shall indicate whether the fields [PayloadLength](#page-53-6) and [Payload](#page-54-6) are present in the data item. If [PayloadAvailable](#page-44-7) is 1, these fields shall

dThe width of the [NetworkType](#page-44-8) field shall be 5 bits, the possible values are defined in [\[SWS\\_Mirror\\_00170\]](#page-44-6). The range [5 . . 15] is reserved for future extensions of the AUTOSAR defined protocol, the range [16 . . 31] is available for customer specific bus

45 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-44-2"></span>**[SWS\_Mirror\_00071]**

<span id="page-44-3"></span>**[SWS\_Mirror\_00072]**

<span id="page-44-8"></span><span id="page-44-1"></span>**7.4.2.2.5 NetworkType**

<span id="page-44-4"></span>**[SWS\_Mirror\_00073]**

<span id="page-44-5"></span>**[SWS\_Mirror\_00074]**

types.c

d

c

<span id="page-45-7"></span><span id="page-45-0"></span>**7.4.2.2.6 NetworkID**

<span id="page-45-2"></span>**[SWS\_Mirror\_00075]**

<span id="page-45-3"></span>**[SWS\_Mirror\_00076]**

<span id="page-45-8"></span><span id="page-45-1"></span>**7.4.2.2.7 NetworkState**

<span id="page-45-4"></span>**[SWS\_Mirror\_00077]**

<span id="page-45-5"></span>**[SWS\_Mirror\_00078]**

<span id="page-45-6"></span>**[SWS\_Mirror\_00079]**

[NetworkStateFlexRay](#page-48-5).c

[workType](#page-44-8).c

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

Afterwards it shall be set to 0 again.c

dThe width of the [NetworkID](#page-45-7) field shall be 8 bits.c

dThe [NetworkID](#page-45-7) shall identify a bus of a certain [NetworkType](#page-44-8) uniquely, i.e. the same [NetworkID](#page-45-7) can appear on different [NetworkTypes](#page-44-8), but not on the same [Net-](#page-44-8)

dThe [NetworkState](#page-45-8) shall provide information about the source bus state. It shall only be present when the source bus state has changed since the last time it was reported,

dThe width of the [NetworkState](#page-45-8) field shall be 8 bits, the layout is bus specific and is defined separately for each bus as [NetworkStateCAN](#page-46-4), [NetworkStateLIN](#page-47-5), and

dBit 7 (the most significant bit) of the [NetworkState](#page-45-8) shall always contain the Frames Lost state. This is a sporadic error that is not related to the source frame that is reported in the same data item, but shall not be reported in a separate data item. The Frames Lost state shall be set once to 1 after one or more source frames that passed the filters were lost because the queue of the destination bus was full or the transmission failed.

46 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

the presence shall be indicated by [NetworkStateAvailable](#page-43-8).c

<span id="page-46-1"></span>**[SWS\_Mirror\_00080]**

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

<span id="page-46-0"></span>**7.4.2.2.7.1 NetworkStateCAN**

Bus Online

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

[PayloadAvailable](#page-44-7) fields are set to 0.

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

<span id="page-46-2"></span>**[SWS\_Mirror\_00081]**

<span id="page-46-3"></span>**[SWS\_Mirror\_00082]**

[Available](#page-44-7) fields are set to 0.

Frames Lost

able to communicate. Otherwise it shall be set to 0.c

Error-Passive

state, and to 0 when it is in the Error-Active or Bus-Off state.c

to 0 when it is in the Error-Active or Error-Passive state.c

dBit 6 of the [NetworkState](#page-45-8) shall always contain the Bus Online state. This is a continuous state that is not related to the source frame that is reported in the same data item, and may also be reported in a data item where the [FrameIDAvailable](#page-43-7) and [PayloadAvailable](#page-44-7) fields are set to 0. The Bus Online state shall be set to 1 when the source bus is online, i.e. when both the controller and the transceiver are

The layout of the [NetworkState](#page-45-8) for a CAN or CAN FD bus is shown in [Table](#page-0-0) [7.3.](#page-0-0)

**NetworkState Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

**Table 7.3: Layout of CAN [NetworkState](#page-45-8)**

dBit 5 of the [NetworkStateCAN](#page-46-4) shall contain the Error-Passive state. This is a continuous state that is not related to the source frame that is reported in the same data item, and may also be reported in a data item where the [FrameIDAvailable](#page-43-7) and

The Error-Passive state shall be set to 1 when the CAN controller is in the Error-Passive

dBit 4 of the [NetworkStateCAN](#page-46-4) shall contain the Bus-Off state. This is a continuous state that is not related to the source frame that is reported in the same data item, and may also be reported in a data item where the [FrameIDAvailable](#page-43-7) and [Payload-](#page-44-7)

The Bus-Off state shall be set to 1 when the CAN controller is in the Bus-Off state, and

47 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-46-4"></span>Bus-Off Tx error counter, divided by 8

Tx Error Rx Error Rx No

Response

<span id="page-47-1"></span>**[SWS\_Mirror\_00083]**

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

<span id="page-47-0"></span>**7.4.2.2.7.2 NetworkStateLIN**

Bus Online

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

Frames Lost

set to 0.c

<span id="page-47-2"></span>**[SWS\_Mirror\_00084]**

<span id="page-47-3"></span>**[SWS\_Mirror\_00085]**

<span id="page-47-4"></span>**[SWS\_Mirror\_00086]**

dBits 3 – 0 of the [NetworkStateCAN](#page-46-4) shall contain the Tx error counter of the can controller divided by 8. This is a continuous state that is not related to the source frame that is reported in the same data item, and may also be reported in a data item where

**NetworkState Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

Tx Error

**Table 7.4: Layout of LIN [NetworkState](#page-45-8)**

dBits 5 and 4 of the [NetworkStateLIN](#page-47-5) are currently reserved. They shall always be

dBit 3 of the [NetworkStateLIN](#page-47-5) shall contain the Header Tx Error state. This is an

The Header Tx Error state shall be set to 1 when the LIN controller detected an error

dBit 2 of the [NetworkStateLIN](#page-47-5) shall contain the Tx Error state. This is an error that

The Tx Error state shall be set to 1 when the LIN controller detected an error during

48 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

error that is related to the source frame that is reported in the same data item.

during transmission of a LIN header. Otherwise it shall be set to 0.c

is related to the source frame that is reported in the same data item.

transmission of a LIN frame. Otherwise it shall be set to 0.c

the [FrameIDAvailable](#page-43-7) and [PayloadAvailable](#page-44-7) fields are set to 0.c

The layout of the [NetworkState](#page-45-8) for a LIN bus is shown in [Table](#page-0-0) [7.4.](#page-0-0)

<span id="page-47-5"></span>*reserved* Header

<span id="page-48-1"></span>**[SWS\_Mirror\_00087]**

<span id="page-48-2"></span>**[SWS\_Mirror\_00088]**

Frames Lost

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

<span id="page-48-0"></span>**7.4.2.2.7.3 NetworkStateFlexRay**

Bus Online

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

and [PayloadAvailable](#page-44-7) fields are set to 0.

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

<span id="page-48-3"></span>**[SWS\_Mirror\_00089]**

<span id="page-48-4"></span>**[SWS\_Mirror\_00090]**

Bus Synchronous

dBit 1 of the [NetworkStateLIN](#page-47-5) shall contain the Rx Error state. This is an error that

The Rx Error state shall be set to 1 when the LIN controller detected an error during

dBit 0 of the [NetworkStateLIN](#page-47-5) shall contain the Header Rx No Response state. This is an error that is related to the source frame that is reported in the same data item.

The Rx No Response state shall be set to 1 when the LIN controller did not receive the expected LIN frame after transmission of a LIN header. Otherwise it shall be set to 0.c

**NetworkState Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

**Table 7.5: Layout of FlexRay [NetworkState](#page-45-8)**

dBit 5 of the [NetworkStateFlexRay](#page-48-5) shall contain the Bus Synchronous state. This is a continuous state that is not related to the source frame that is reported in the same data item, and may also be reported in a data item where the [FrameIDAvailable](#page-43-7)

The Bus Synchronous state shall be set to 1 when all FlexRay controllers connected to

dBit 4 of the [NetworkStateFlexRay](#page-48-5) shall contain the Normal Active state. This is a continuous state that is not related to the source frame that is reported in the same

49 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

that bus are synchronous to the network time. Otherwise it shall be set to 0.c

Syntax Error

Content Error

Boundary Violation

Tx Conflict

The layout of the [NetworkState](#page-45-8) for a FlexRay bus is shown in [Table](#page-0-0) [7.5.](#page-0-0)

<span id="page-48-5"></span>Normal Active

is related to the source frame that is reported in the same data item.

reception of a LIN frame. Otherwise it shall be set to 0.c

data item, and may also be reported in a data item where the [FrameIDAvailable](#page-43-7)

The Normal Active state shall be set to 1 when all FlexRay controllers connected to that bus are synchronous and in the normal active state. Otherwise it shall be set to

dBit 3 of the [NetworkStateFlexRay](#page-48-5) shall contain the Syntax Error state. This is an aggregated error flag of the FlexRay channels that is related to the channel assignment of the [FrameID](#page-50-2), but not to a source frame and its [FrameID](#page-50-2) that is reported in the same data item. It may also be reported in a data item where the [PayloadAvailable](#page-44-7) field is set to 0 and the [FrameIDAvailable](#page-43-7) is set to 1 with the slot valid flag of the

The Syntax Error state shall be set to 1 once after a FlexRay controller detected a

dBit 2 of the [NetworkStateFlexRay](#page-48-5) shall contain the Content Error state. This is an aggregated error flag of the FlexRay channels that is related to the channel assignment of the [FrameID](#page-50-2), but not to a source frame and its [FrameID](#page-50-2) that is reported in the same data item. It may also be reported in a data item where the [PayloadAvailable](#page-44-7) field is set to 0 and the [FrameIDAvailable](#page-43-7) is set to 1 with the slot valid flag of the

The Content Error state shall be set to 1 once after a FlexRay controller detected a

dBit 1 of the [NetworkStateFlexRay](#page-48-5) shall contain the Boundary Violation state. This is an aggregated error flag of the FlexRay channels that is related to the channel assignment of the [FrameID](#page-50-2), but not to a source frame and its [FrameID](#page-50-2) that is reported in the same data item. It may also be reported in a data item where the [Payload-](#page-44-7)[Available](#page-44-7) field is set to 0 and the [FrameIDAvailable](#page-43-7) is set to 1 with the slot valid

The Boundary Violation state shall be set to 1 once after a FlexRay controller detected

50 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

and [PayloadAvailable](#page-44-7) fields are set to 0.

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

syntax error. Otherwise it shall be set to 0.c

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

content error. Otherwise it shall be set to 0.c

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

a boundary violation. Otherwise it shall be set to 0.c

0.c

<span id="page-49-0"></span>**[SWS\_Mirror\_00091]**

[FrameID](#page-50-2) set to 0.

<span id="page-49-1"></span>**[SWS\_Mirror\_00092]**

[FrameID](#page-50-2) set to 0.

<span id="page-49-2"></span>**[SWS\_Mirror\_00093]**

flag of the [FrameID](#page-50-2) set to 0.

<span id="page-50-3"></span>**[SWS\_Mirror\_00094]**

<span id="page-50-2"></span><span id="page-50-0"></span>**7.4.2.2.8 FrameID**

<span id="page-50-4"></span>**[SWS\_Mirror\_00095]**

<span id="page-50-5"></span>**[SWS\_Mirror\_00096]**

<span id="page-50-1"></span>**7.4.2.2.8.1 FrameIDCAN**

FD/ 2.0

[ror\\_ReportCanFrame](#page-78-4).

Ext.ID/ Std.ID

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

sion conflict. Otherwise it shall be set to 0.c

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

shall be indicated by [FrameIDAvailable](#page-43-7).c

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

**Byte 0 Bit 7 Bit 6 Bit 5 Bits 4 .. 0**

*res.* CAN ID

(Bits 28 .. 24)

is set to 1 and the [PayloadAvailable](#page-44-7) field is set to 0.

dBit 0 of the [NetworkStateFlexRay](#page-48-5) shall contain the Tx Conflict state. This is an error that is related to the previous source frame that was reported with the same [FrameID](#page-50-2) and is always reported in a data item where the [FrameIDAvailable](#page-43-7) field

The Tx Conflict state shall be set to 1 when a FlexRay controller detected a transmis-

dThe [FrameID](#page-50-2) shall provide the identification of the source frame. This identification shall be unique for one source bus identified by [NetworkType](#page-44-8) and [NetworkID](#page-45-7). The [FrameID](#page-50-2) may be omitted when reporting a source bus state change, the presence

dThe width and layout of the [FrameID](#page-50-2) field is bus specific and is defined separately for

<span id="page-50-6"></span>**FrameID**

**Table 7.6: Layout of CAN [FrameID](#page-50-2)**

The layout of the [FrameIDCAN](#page-50-6) corresponds to the Can\_IdType provided by [Mir-](#page-78-4)

51 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

CAN ID (Bits 23 .. 16)

**Byte 1 Byte 2 Byte 3**

CAN ID (Bits 15 .. 8)

CAN ID (Bits 7 .. 0)

each bus as [FrameIDCAN](#page-50-6), [FrameIDLIN](#page-51-7), and [FrameIDFlexRay](#page-52-5).c

The layout of the [FrameID](#page-50-2) for a CAN or CAN FD bus is shown in [Table](#page-0-0) [7.6.](#page-0-0)

<span id="page-51-1"></span>**[SWS\_Mirror\_00097]**

<span id="page-51-2"></span>**[SWS\_Mirror\_00098]**

for a Standard CAN ID.c

<span id="page-51-3"></span>**[SWS\_Mirror\_00099]**

a CAN 2.0 frame.c

<span id="page-51-4"></span>**[SWS\_Mirror\_00100]**

<span id="page-51-5"></span>**[SWS\_Mirror\_00101]**

<span id="page-51-7"></span><span id="page-51-0"></span>**7.4.2.2.8.2 FrameIDLIN**

<span id="page-51-6"></span>**[SWS\_Mirror\_00102]**

**FrameID Byte 0** LIN PID **Table 7.7: Layout of LIN [FrameID](#page-50-2)**

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

dThe width of the [FrameIDLIN](#page-51-7) field shall be 1 byte.c

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

the reported CAN frame in network byte order (MSB first).c

The layout of the [FrameID](#page-50-2) for a LIN bus is shown in [Table](#page-0-0) [7.7.](#page-0-0)

dThe width of the [FrameIDCAN](#page-50-6) field shall be 4 bytes.c

dBit 7 of Byte 0 of the [FrameIDCAN](#page-50-6) shall be set to 1 for an Extended CAN ID and to 0

dBit 6 of Byte 0 of the [FrameIDCAN](#page-50-6) shall be set to 1 for a CAN FD frame and to 0 for

dBit 5 of Byte 0 of the [FrameIDCAN](#page-50-6) is currently reserved. It shall always be set 0.c

dBits 4 – 0 of Byte 0 and Bytes 1 – 3 of the [FrameIDCAN](#page-50-6) shall contain the CAN ID of

52 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

**Byte 1 Byte 2**

Cycle

Slot ID (Bits 7 .. 0)

<span id="page-52-1"></span>**[SWS\_Mirror\_00103]**

Channel B

<span id="page-52-0"></span>**7.4.2.2.8.3 FrameIDFlexRay**

Channel A

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

by [Mirror\\_ReportFlexRayFrame](#page-80-3).

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

exclusively to channel A or B or to both channels.c

<span id="page-52-2"></span>**[SWS\_Mirror\_00104]**

<span id="page-52-3"></span>**[SWS\_Mirror\_00105]**

<span id="page-52-4"></span>**[SWS\_Mirror\_00106]**

always be set 0.c

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

dByte 0 of the [FrameIDLIN](#page-51-7) shall contain the LIN PID of the reported LIN frame.c

<span id="page-52-5"></span>**FrameID**

**Table 7.8: Layout of FlexRay [FrameID](#page-50-2)**

dBits 7 – 6 of Byte 0 of the [FrameIDFlexRay](#page-52-5) shall contain the channel assignment of the reported FlexRay frame. Bit 7 shall be set to 1 if the reported FlexRay frame is available on channel B of the FlexRay controller, otherwise it shall be set to 0. Bit 6 shall be set to 1 if the reported FlexRay frame is available on channel A of the FlexRay controller, otherwise it shall be set to 0. A reported FlexRay frame is either assigned

This layout of the channel assignment corresponds to the Fr\_ChannelType reported

dBits 5 – 4 of Byte 0 of the [FrameIDFlexRay](#page-52-5) are currently reserved. They shall

53 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

Slot ID (Bits 10 .. 8)

Valid

The layout of the [FrameID](#page-50-2) for a FlexRay bus is shown in [Table](#page-0-0) [7.8.](#page-0-0)

**Byte 0 Bit 7 Bit 6 Bit 5 .. 4 Bit 3 Bits 2 .. 0**

dThe width of the [FrameIDFlexRay](#page-52-5) field shall be 3 bytes.c

*reserved* Slot

<span id="page-53-5"></span>**[SWS\_Mirror\_00159]**

<span id="page-53-1"></span>**[SWS\_Mirror\_00107]**

<span id="page-53-2"></span>**[SWS\_Mirror\_00108]**

frame was sent or received.c

<span id="page-53-6"></span><span id="page-53-0"></span>**7.4.2.2.9 PayloadLength**

<span id="page-53-3"></span>**[SWS\_Mirror\_00109]**

<span id="page-53-4"></span>**[SWS\_Mirror\_00110]**

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

dThe width of the [PayloadLength](#page-53-6) field shall be 8 bits.c

indicated by [PayloadAvailable](#page-44-7).c

dBit 3 of Byte 0 of the [FrameIDFlexRay](#page-52-5) shall contain a flag indicating whether the reported slot ID and cycle are valid (flag is 1) or unused (flag is 0). It shall only be set to 0 when an aggregated error of the FlexRay channels is reported independently of a

dBits 2 – 0 of Byte 0 and Byte 1 of the [FrameIDFlexRay](#page-52-5) shall contain the slot ID of

dByte 2 of the [FrameIDFlexRay](#page-52-5) shall contain the cycle in which the reported FlexRay

Please note: For received frames and for frames sent in the static segment, the cycle is always reliable. For frames sent in the dynamic segment, the actual cycle cannot be known in advance, because the frame might not be transmitted in the planned cycle.

dThe [PayloadLength](#page-53-6) shall provide the length of the payload of the source frame. It may be omitted when reporting a source bus state change, the presence shall be

54 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

source frame or transmission conflict. Otherwise it shall always be set to 1.c

the reported FlexRay frame in network byte order (MSB first).c

<span id="page-54-6"></span><span id="page-54-0"></span>**7.4.2.2.10 Payload**

<span id="page-54-4"></span>**[SWS\_Mirror\_00111]**

[PayloadAvailable](#page-44-7).c

<span id="page-54-5"></span>**[SWS\_Mirror\_00112]**

<span id="page-54-1"></span>**7.5 Direct Mirroring**

on the destination bus.

on the destination bus.

respectively.

<span id="page-54-3"></span>**7.5.1.1 ID Mapping**

<span id="page-54-2"></span>**7.5.1 Handling of Source Frames**

FlexRay.c

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

*Upstream requirements:* [SRS\\_Mirror\\_00008](#page-17-2)

dThe [Payload](#page-54-6) shall provide the actual payload of the source frame. It may be omitted when reporting a source bus state change, the presence shall be indicated by

dThe width of the [Payload](#page-54-6) field shall correspond to the reported source frame. The maximum values are 8 bytes for LIN and CAN 2.0, 64 bytes for CAN FD, and 254 for

When mirroring to a CAN destination bus or a direct CAN FD bus ([MirrorDest-](#page-139-1)[NetworkCanFD](#page-139-1).[MirrorDestProtocolType](#page-140-0) == [MIRROR\\_PT\\_NONE](#page-140-1)), the Bus Mirroring module sends received CAN (FD) and LIN frames directly to the destination bus, though possibly with a changed CAN ID to avoid conflicts with regular messages

This section defines how the Bus Mirroring module translates CAN IDs and queues the source frames and how it creates and queues status frames before transmitting them

This section describes how to process and transmit the source frames that were received from the CAN and LIN bus as described in [Section](#page-25-0) [7.3.1.2](#page-25-0) and [Section](#page-28-0) [7.3.2.2,](#page-28-0)

Usually, CAN source frames can be transmitted unchanged on the destination bus,

55 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

while the PIDs of LIN source frames have to be mapped to a range of CAN ID.

Again, throughout this section, the term CAN bus includes CAN FD buses.

But sometimes, it is hard to find a consecutive sequence of unused CAN IDs for mapping of the LIN PIDs, or the same CAN ID is also used by frames that are usually

In these cases, certain CAN IDs and LIN PIDs have to be remapped to special CAN

dIf the [canId](#page-79-2) of a CAN source frame matches the [MirrorSourceCanSingleI](#page-121-0)[dMappingSourceCanId](#page-121-0) of a [MirrorSourceCanSingleIdMapping](#page-121-1), the destination frame shall be transmitted with the [MirrorSourceCanSingleIdMappingDest-](#page-121-2)

dIf the [canId](#page-79-2) of a CAN source frame masked by the [MirrorSourceCanMaskBase](#page-123-0)[dIdMappingSourceCanIdMask](#page-123-0) of a [MirrorSourceCanMaskBasedIdMapping](#page-122-1) matches the [MirrorSourceCanMaskBasedIdMappingSourceCanIdCode](#page-123-1) of that mapping, the CAN destination frame shall be transmitted with the masked [canId](#page-79-2)

dIf the [canId](#page-79-2) of a CAN source frame matches neither a [MirrorSourceCanSin](#page-121-1)[gleIdMapping](#page-121-1) nor a [MirrorSourceCanMaskBasedIdMapping](#page-122-1), the CAN destination frame shall be transmitted with the original [canId](#page-79-2), i.e. identical CAN ID, ID type

dIf the frame ID extracted from the [pid](#page-79-5) of a LIN source frame matches the [Mirror-](#page-130-3)[SourceLinToCanIdMappingLinId](#page-130-3) of a [MirrorSourceLinToCanIdMapping](#page-129-1), the CAN destination frame shall be transmitted with the [MirrorSourceLinTo-](#page-129-2)

56 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

added to the [MirrorSourceCanMaskBasedIdMappingDestBaseId](#page-122-2).c

(Extended or Standard), and frame type (CAN FD or CAN 2.0).c

transmitted on the destination CAN bus.

*Upstream requirements:* [SRS\\_Mirror\\_00015](#page-18-3)

*Upstream requirements:* [SRS\\_Mirror\\_00015](#page-18-3)

*Upstream requirements:* [SRS\\_Mirror\\_00015](#page-18-3)

*Upstream requirements:* [SRS\\_Mirror\\_00015](#page-18-3)

[CanIdMappingCanId](#page-129-2) of that mapping.c

<span id="page-55-1"></span>**7.5.1.1.2 ID Mapping on LIN**

<span id="page-55-5"></span>**[SWS\_Mirror\_00117]**

<span id="page-55-0"></span>**7.5.1.1.1 ID Mapping on CAN**

<span id="page-55-2"></span>**[SWS\_Mirror\_00114]**

[CanId](#page-121-2) of that mapping.c

<span id="page-55-3"></span>**[SWS\_Mirror\_00115]**

<span id="page-55-4"></span>**[SWS\_Mirror\_00116]**

IDs.

<span id="page-56-5"></span>**[SWS\_Mirror\_00118]**

<span id="page-56-0"></span>**7.5.1.2 Queuing**

<span id="page-56-3"></span>**[SWS\_Mirror\_00119]**

<span id="page-56-2"></span>**[SWS\_Mirror\_00120]**

in the next status frame.c

<span id="page-56-1"></span>**7.5.1.3 Transmission**

<span id="page-56-4"></span>**[SWS\_Mirror\_00121]**

(see [\[SWS\\_Mirror\\_CONSTR\\_00001\]](#page-145-2)).

*Upstream requirements:* [SRS\\_Mirror\\_00013](#page-18-2)

*Upstream requirements:* [SRS\\_Mirror\\_00015](#page-18-3)

*Upstream requirements:* [SRS\\_Mirror\\_00013](#page-18-2)

dIf the frame ID extracted from the [pid](#page-79-5) of a LIN source frame matches no [Mirror-](#page-129-1)[SourceLinToCanIdMapping](#page-129-1), the CAN destination frame shall be transmitted with

dThe Bus Mirroring module shall place all CAN destination frames in the queue.c

The size of the queue for the CAN destination frames is determined by the configuration parameter [MirrorDestQueueSize](#page-136-0), the size of the queue elements by the

dIf a destination frame cannot be placed in the queue because the queue is already full, the Bus Mirroring module shall drop that destination frame, report the runtime error [MIRROR\\_E\\_QUEUE\\_OVERRUN](#page-63-8), and set (to 1) the Frames Lost bit of the [NetworkState](#page-45-8)

To be able to transmit arbitrary CAN IDs with arbitrary type (Extended / Standard) in CAN frames of arbitrary type (CAN 2.0 / CAN FD), the Bus Mirroring module uses a [MirrorDestPdu](#page-137-1) with MetaData and open CanIdMask

dTo initiate the transmission of a queued CAN destination frame, the Bus Mirroring module shall call PduR\_MirrorTransmit with PduInfoPtr->MetaDataPtr set to

57 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

the LIN frame ID added to the [MirrorSourceLinToCanBaseId](#page-124-2).c

PduLength of the Pdu referenced by [MirrorDestPduRef](#page-139-2).

*Upstream requirements:* [SRS\\_Mirror\\_00013,](#page-18-2) [SRS\\_BSW\\_00386](#page-16-6)

The handling of status frames is defined in [Section](#page-58-0) [7.5.2.](#page-58-0)

MetaData containing the CAN ID of the destination frame and PduInfoPtr->Sdu-Length set to the length of the destination frame. If [MirrorDestPduUsesTrig](#page-138-0)[gerTransmit](#page-138-0) is enabled, PduInfoPtr->SduDataPtr shall be set to the NULL\_PTR,

A NULL\_PTR for PduInfoPtr->SduDataPtr ensures that the destination bus interface module (CanIf) fetches the destination frame using [Mirror\\_TriggerTrans-](#page-82-5)

dIf the PduR\_MirrorTransmit returns E\_NOT\_OK, the Bus Mirroring module shall immediately remove the destination frame from the queue, shall report the runtime error [MIRROR\\_E\\_TRANSMIT\\_FAILED](#page-63-9), and shall set (to 1) the Frames Lost bit of the

dThe Bus Mirroring module shall initiate the transmission of queued CAN destination frames from the [Mirror\\_MainFunction](#page-82-4) and from the [Mirror\\_TxConfirmation](#page-81-2)

dThe Bus Mirroring module shall not transmit the next CAN destination frame before the previous destination frame has been confirmed by a call to [Mirror\\_TxConfir-](#page-81-2)

dWhen [Mirror\\_TriggerTransmit](#page-82-5) is called for a CAN destination frame, the Mirror module shall copy the payload of the source frame to [PduInfoPtr-](#page-82-6)>SduDataPtr

On the CAN bus, it is not possible that [Mirror\\_TriggerTransmit](#page-82-5) provides a [PduInfoPtr-](#page-82-6)>SduLength that is too small for the destination frame, because the destination frame has by configuration a size of 8 bytes for CAN 2.0 or 64 bytes for CAN FD, and the CanIf will always provide the hardware buffer size, which is also 8

58 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

This ensures that queued destination frames are transmitted as fast as possible.

otherwise to the payload of the source frame.c

[NetworkState](#page-45-8) of the next status frame.c

*Upstream requirements:* [SRS\\_Mirror\\_00013](#page-18-2)

*Upstream requirements:* [SRS\\_Mirror\\_00013](#page-18-2)

*Upstream requirements:* [SRS\\_Mirror\\_00013](#page-18-2)

bytes for CAN 2.0 and 64 bytes for CAN FD.

and update [PduInfoPtr-](#page-82-6)>SduLength accordingly.c

*Upstream requirements:* [SRS\\_Mirror\\_00013,](#page-18-2) [SRS\\_BSW\\_00386](#page-16-6)

[mit](#page-82-5).

<span id="page-57-0"></span>**[SWS\_Mirror\_00154]**

<span id="page-57-2"></span>**[SWS\_Mirror\_00155]**

<span id="page-57-3"></span>**[SWS\_Mirror\_00156]**

<span id="page-57-1"></span>**[SWS\_Mirror\_00122]**

callback.c

[mation](#page-81-2).c

<span id="page-58-4"></span>**[SWS\_Mirror\_00157]**

<span id="page-58-1"></span>**[SWS\_Mirror\_00158]**

<span id="page-58-2"></span>**[SWS\_Mirror\_00123]**

<span id="page-58-3"></span>**[SWS\_Mirror\_00124]**

[\[SWS\\_Mirror\\_00129\]](#page-60-3).

nation frame from the queue.c

*Upstream requirements:* [SRS\\_Mirror\\_00013](#page-18-2)

[NetworkState](#page-45-8) of the next status frame.c

*Upstream requirements:* [SRS\\_Mirror\\_00009](#page-17-3)

*Upstream requirements:* [SRS\\_Mirror\\_00009](#page-17-3)

<span id="page-58-0"></span>**7.5.2 Creation of Status Frames**

*Upstream requirements:* [SRS\\_Mirror\\_00013,](#page-18-2) [SRS\\_BSW\\_00386](#page-16-6)

the header in the layout defined by [\[SWS\\_Mirror\\_00127\]](#page-59-4).

The [SHProtocolVersion](#page-60-4) field shall be set to 1.c

dWhen [Mirror\\_TxConfirmation](#page-81-2) is called to report the successful or failed transmission of a CAN destination frame, the Bus Mirroring module shall remove the desti-

dIf the [Mirror\\_TxConfirmation](#page-81-2) reports the failed transmission of a CAN destination frame ([result](#page-81-3) is E\_NOT\_OK), the Bus Mirroring module shall report the runtime error [MIRROR\\_E\\_TRANSMIT\\_FAILED](#page-63-9), and shall set (to 1) the Frames Lost bit of the

dIf [MirrorStatusCanId](#page-136-1) is configured and when one or more source bus states have changed, the Bus Mirroring module shall allocate a new status frame buffer and write

dIf [MirrorStatusCanId](#page-136-1) is configured, the Bus Mirroring module shall create a new status item for each source bus where the reported state has changed and place it at the end of the currently active status frame buffer in the layout defined by

The fields [SINetworkType](#page-61-7) and [SINetworkID](#page-62-7) shall be set according to the reported source bus, the [SINetworkState](#page-62-8) field shall be set to the reported source bus state.

Depending on the currently reported source bus state, the [SIFrameIDAvailable](#page-61-8) shall be set to 1 or 0. In the first case, the [SIFrameID](#page-62-9) shall be set according to the

[Section](#page-45-1) [7.4.2.2.7](#page-45-1) lists the error codes that can be reported in the [SINetworkState](#page-62-8)

59 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

reported source bus, and in the latter case the [SIFrameID](#page-62-9) shall be omitted.c

field and describes the necessity to provide the [SIFrameID](#page-62-9).

<span id="page-59-2"></span>**[SWS\_Mirror\_00125]**

<span id="page-59-3"></span>**[SWS\_Mirror\_00126]**

<span id="page-59-0"></span>**7.5.3 Status Protocol**

items (see [Section](#page-60-1) [7.5.3.2\)](#page-60-1).

<span id="page-59-1"></span>**7.5.3.1 Status Header Layout**

<span id="page-59-4"></span>**[SWS\_Mirror\_00127]**

*Upstream requirements:* [SRS\\_Mirror\\_00009](#page-17-3)

bit 0.

*Upstream requirements:* [SRS\\_Mirror\\_00009,](#page-17-3) [SRS\\_Mirror\\_00013](#page-18-2)

*Upstream requirements:* [SRS\\_Mirror\\_00009,](#page-17-3) [SRS\\_Mirror\\_00013](#page-18-2)

dWhen a status item does not fit in the remaining space of the currently active status frame buffer, the Bus Mirroring module shall place this buffer in the queue with the CAN

dWhen status items have been written for all source buses where the reported state has changed, the Bus Mirroring module shall place the currently active status frame

The protocol that is applied by the Bus Mirroring module for transmission of status frames on CAN consists of a header (see [Section](#page-59-1) [7.5.3.1\)](#page-59-1) followed by several data

In the tables and descriptions of this section, the byte numbers increase in the same sequence as the bytes are transmitted on the destination bus, starting from 0. The bit numbers decrease, the most significant bit of a byte being bit 7 and the least significant

<span id="page-59-5"></span>**Figure 7.5: Status Frame Header**

dThe header of a Bus Mirroring status frame shall contain the [SHProtocolVersion](#page-60-4).c

60 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

ID configured in [MirrorStatusCanId](#page-136-1) and activate a new status frame buffer.c

buffer in the queue with the CAN ID configured in [MirrorStatusCanId](#page-136-1).c

Every status frame starts with a header, which is shown in [Figure](#page-59-5) [7.5.](#page-59-5)

<span id="page-60-4"></span><span id="page-60-0"></span>**7.5.3.1.1 SHProtocolVersion**

*Upstream requirements:* [SRS\\_Mirror\\_00009](#page-17-3)

The [ProtocolVersion](#page-39-4) is defined in [Section](#page-39-1) [7.4.2.1.1.](#page-39-1)

dThe [SHProtocolVersion](#page-60-4) shall be identical to the [ProtocolVersion](#page-39-4) of a serial-

Every source bus state is placed in a status item, which is shown in [Figure](#page-60-5) [7.6.](#page-60-5)

<span id="page-60-5"></span>**Figure 7.6: Status Frame Item**

dStatus items of a Bus Mirroring status frame shall contain the following fields in this

61 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-60-2"></span>**[SWS\_Mirror\_00128]**

ized destination frame.c

<span id="page-60-1"></span>**7.5.3.2 Status Item Layout**

<span id="page-60-3"></span>**[SWS\_Mirror\_00129]**

3. *reserved*

order:

c

*Upstream requirements:* [SRS\\_Mirror\\_00009](#page-17-3)

1. [SINetworkStateAvailable](#page-61-9)

2. [SIFrameIDAvailable](#page-61-8)

4. [SINetworkType](#page-61-7)

6. [SINetworkState](#page-62-8)

7. [SIFrameID](#page-62-9) (optional)

5. [SINetworkID](#page-62-7)

<span id="page-61-4"></span>**[SWS\_Mirror\_00132]**

<span id="page-61-6"></span>**[SWS\_Mirror\_00149]**

to 1.c

*Upstream requirements:* [SRS\\_Mirror\\_00009](#page-17-3)

<span id="page-61-9"></span><span id="page-61-0"></span>**7.5.3.2.1 SINetworkStateAvailable**

*Upstream requirements:* [SRS\\_Mirror\\_00009](#page-17-3)

<span id="page-61-8"></span><span id="page-61-1"></span>**7.5.3.2.2 SIFrameIDAvailable**

*Upstream requirements:* [SRS\\_Mirror\\_00009](#page-17-3)

*Upstream requirements:* [SRS\\_Mirror\\_00009](#page-17-3)

[Type](#page-44-8) used in a serialized data item.c

<span id="page-61-3"></span>**[SWS\_Mirror\_00131]**

<span id="page-61-7"></span><span id="page-61-2"></span>**7.5.3.2.3 SINetworkType**

<span id="page-61-5"></span>**[SWS\_Mirror\_00133]**

padding (see also [\[SWS\\_Mirror\\_CONSTR\\_00002\]](#page-146-2)).

[FrameIDAvailable](#page-43-7) used in a serialized data item.c

The [SINetworkType](#page-61-7) is defined in [Section](#page-44-1) [7.4.2.2.5.](#page-44-1)

The [FrameIDAvailable](#page-43-7) is defined in [Section](#page-43-1) [7.4.2.2.3.](#page-43-1)

dBit 5 of Byte 0 of the status item is currently reserved and shall always be set to 0.c

dThe layout and semantics of the [SINetworkStateAvailable](#page-61-9) shall be identical to the [NetworkStateAvailable](#page-43-8) used in a serialized data item. It shall always be set

The [NetworkStateAvailable](#page-43-8) is defined in [Section](#page-43-0) [7.4.2.2.2.](#page-43-0) The receiver of a Bus Mirroring status frame can use the [SINetworkStateAvailable](#page-61-9) to check for a valid status item: If this bit is 0, the remainder of the frame can be ignored, it is probably just

dThe layout and semantics of the [SIFrameIDAvailable](#page-61-8) shall be identical to the

dThe layout and semantics of the [SINetworkType](#page-61-7) shall be identical to the [Network-](#page-44-8)

62 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

The fields of the status item are described in detail in the following sub sections.

<span id="page-62-7"></span><span id="page-62-0"></span>**7.5.3.2.4 SINetworkID**

<span id="page-62-4"></span>**[SWS\_Mirror\_00134]**

*Upstream requirements:* [SRS\\_Mirror\\_00009](#page-17-3)

*Upstream requirements:* [SRS\\_Mirror\\_00009](#page-17-3)

*Upstream requirements:* [SRS\\_Mirror\\_00009](#page-17-3)

The [FrameID](#page-50-2) is defined in [Section](#page-50-0) [7.4.2.2.8.](#page-50-0)

[workState](#page-45-8) used in a serialized data item.c

The [NetworkState](#page-45-8) is defined in [Section](#page-45-1) [7.4.2.2.7.](#page-45-1)

The [NetworkID](#page-45-7) is defined in [Section](#page-45-0) [7.4.2.2.6.](#page-45-0)

used in a serialized data item.c

<span id="page-62-8"></span><span id="page-62-1"></span>**7.5.3.2.5 SINetworkState**

<span id="page-62-5"></span>**[SWS\_Mirror\_00135]**

<span id="page-62-9"></span><span id="page-62-2"></span>**7.5.3.2.6 SIFrameID**

<span id="page-62-6"></span>**[SWS\_Mirror\_00136]**

in a serialized data item.c

<span id="page-62-3"></span>**7.6 Error Classification**

spective sub sections below.

BSW modules.

dThe layout and semantics of the [SINetworkID](#page-62-7) shall be identical to the [NetworkID](#page-45-7)

dThe layout and semantics of the [SINetworkState](#page-62-8) shall be identical to the [Net-](#page-45-8)

dThe layout and semantics of the [SIFrameID](#page-62-9) shall be identical to the [FrameID](#page-50-2) used

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [\[2\]](#page-11-4) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, this section specifies particular errors arranged in the re-

63 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-63-0"></span>**7.6.1 Development Errors**

An API was called while the module was

Mirror\_Init was called with an invalid configuration

An API service was called with wrong network

<span id="page-63-1"></span>**7.6.2 Runtime Errors**

<span id="page-63-2"></span>**7.6.3 Production Errors**

<span id="page-63-3"></span>**7.6.4 Extended Production Errors**

d

uninitialized

pointer

handle

c

d

c

<span id="page-63-4"></span>**[SWS\_Mirror\_00007] Definiton of development errors in module Mirror** *Upstream requirements:* [SRS\\_BSW\\_00385,](#page-16-10) [SRS\\_BSW\\_00480,](#page-16-11) [SRS\\_BSW\\_00481](#page-16-12)

*Type of error Related error code Error value*

The init API was called twice MIRROR\_E\_REINIT 0x02

An API service was called with a NULL pointer MIRROR\_E\_PARAM\_POINTER 0x10 An API service was called with a wrong ID MIRROR\_E\_INVALID\_PDU\_SDU\_ID 0x11

<span id="page-63-5"></span>**[SWS\_Mirror\_00008] Definiton of runtime errors in module Mirror**

*Type of error Related error code Error value* A message could not be stored in the queue MIRROR\_E\_QUEUE\_OVERRUN 0x40 A message could not be transmitted MIRROR\_E\_TRANSMIT\_FAILED 0x41

*Upstream requirements:* [SRS\\_BSW\\_00385,](#page-16-10) [SRS\\_BSW\\_00452](#page-16-13)

The Bus Mirroring module does not define production errors.

The Bus Mirroring module does not define extended production errors.

64 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-63-6"></span>MIRROR\_E\_UNINIT 0x01

<span id="page-63-10"></span><span id="page-63-7"></span>MIRROR\_E\_INIT\_FAILED 0x03

<span id="page-63-12"></span><span id="page-63-11"></span><span id="page-63-9"></span><span id="page-63-8"></span>MIRROR\_E\_INVALID\_NETWORK\_ID 0x12

<span id="page-64-0"></span>**8 API Specification**

<span id="page-64-3"></span>**[SWS\_Mirror\_00137]**

is provided by the call.c

<span id="page-64-4"></span>**[SWS\_Mirror\_00138]**

<span id="page-64-2"></span>**8.2 Imported Types**

defining module:

Can

Comtype

<span id="page-64-1"></span>**8.1 API Parameter Checking**

The Bus Mirroring module reports the development error [MIRROR\\_E\\_PARAM\\_POINTER](#page-63-10) when a NULL\_PTR is not accepted as an argument to a service or callback function. The

dIf development error detection is enabled by [MirrorDevErrorDetect](#page-110-1), the Bus Mirroring module shall check the [TxPduId](#page-81-4) of the callback functions [Mirror\\_TxConfir](#page-81-2)[mation](#page-81-2) and [Mirror\\_TriggerTransmit](#page-82-5) against [MirrorDestPduId](#page-138-1), and shall report the development error [MIRROR\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-63-11) when an unknown ID

dIf development error detection is enabled by [MirrorDevErrorDetect](#page-110-1), the Bus Mirroring module shall check the NetworkHandleType parameters of its service functions against the ComMChannelId referenced via [MirrorComMNetworkHandleRef](#page-137-2), and shall report the development error [MIRROR\\_E\\_INVALID\\_NETWORK\\_ID](#page-63-12) when an

In this section, all types used by the Bus Mirroring module are listed together with the

<span id="page-64-5"></span>**[SWS\_Mirror\_01100] Definition of imported datatypes of module Mirror** d

Can\_GeneralTypes.h Can\_ControllerStateType Can\_GeneralTypes.h Can\_ErrorStateType

Can\_GeneralTypes.h Can\_IdType

ComStack\_Types.h PduIdType

ComStack\_Types.h PduInfoType

ComStack\_Types.h NetworkHandleType

5

65 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

exact behavior is specified in [SWS\_BSW\_00050] and [SWS\_BSW\_00212].

*Upstream requirements:* [SRS\\_Mirror\\_00010,](#page-18-1) [SRS\\_Mirror\\_00011,](#page-18-4) [SRS\\_BSW\\_00386](#page-16-6)

*Upstream requirements:* [SRS\\_Mirror\\_00013,](#page-18-2) [SRS\\_BSW\\_00386](#page-16-6)

unknown network handle is provided by the call.c

*Module Header File Imported Type*

CanTrcv Can\_GeneralTypes.h CanTrcv\_TrcvModeType

4

ComStack\_Types.h PduLengthType Fr\_GeneralTypes.h Fr\_ChannelType Fr\_GeneralTypes.h Fr\_ErrorModeType Fr\_GeneralTypes.h Fr\_POCStateType Fr\_GeneralTypes.h Fr\_POCStatusType Fr\_GeneralTypes.h Fr\_SlotModeType Fr\_GeneralTypes.h Fr\_StartupStateType

Fr\_GeneralTypes.h Fr\_WakeupStatusType

Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType Rte\_StbM\_Type.h StbM\_TimeBaseStatusType Rte\_StbM\_Type.h StbM\_TimeStampType Rte\_StbM\_Type.h StbM\_TimeTupleType Rte\_StbM\_Type.h StbM\_UserDataType

StbM.h StbM\_VirtualLocalTimeType

Std\_Types.h Std\_VersionInfoType

<span id="page-65-3"></span>**[SWS\_Mirror\_01002] Definition of datatype Mirror\_ConfigType** d

*Description* This is the base type for the configuration of the Bus Mirroring module.

A pointer to an instance of this structure will be used in the initialization of the Bus Mirroring

The content of this structure is defined in chapter 10 Configuration specification.

66 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-65-2"></span>Implementation specific. *Type* –

module.

*Comment* –

Lin\_GeneralTypes.h Lin\_StatusType

*Module Header File Imported Type*

FrIf FrIf.h FrIf\_StateType Lin Lin\_GeneralTypes.h Lin\_FramePidType

Std Std\_Types.h Std\_ReturnType

LinTrcv Lin\_GeneralTypes.h LinTrcv\_TrcvModeType

Fr

StbM

c

<span id="page-65-0"></span>**8.3 Type Definitions**

<span id="page-65-1"></span>**8.3.1 Mirror\_ConfigType**

*Kind* Structure

*Available via* Mirror.h

*Elements*

c

*Name* Mirror\_ConfigType

<span id="page-66-0"></span>**8.3.2 MIRROR\_INVALID\_NETWORK**

*Range* MIRROR\_INVALID\_

<span id="page-66-1"></span>**8.4 Function Definitions**

<span id="page-66-2"></span>**8.4.1 Generic Functions**

*Service Name* Mirror\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mirror.h

*Upstream requirements:* [SRS\\_BSW\\_00485](#page-16-14)

*Syntax* void Mirror\_Init (

)

<span id="page-66-3"></span>**8.4.1.1 Mirror\_Init**

*Available via* Mirror.h

NETWORK

This is a list of functions provided for upper layer modules.

<span id="page-66-4"></span>**[SWS\_Mirror\_01003] Definition of API function Mirror\_Init**

<span id="page-66-5"></span>[const Mirror\\_ConfigType\\*](#page-65-2) configPtr

In configurations, in which Mirror is assigned to more than one partition (i.e. Mirror\_Main Functions are mapped to partitions), Mirror may provide one init function per partition.

67 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

*Parameters (in)* configPtr Pointer to selected configuration structure

*Description* This function initializes the Bus Mirroring module.

handle.

**ror** d

c

d

c

<span id="page-66-6"></span>**[SWS\_Mirror\_00165] Definition of NetworkHandleType-extension for module Mir-**

*Description* This type represents a special value of NetworkHandleType, representing an invalid network

0xFF Invalid network ID.

<span id="page-67-0"></span>**8.4.1.2 Mirror\_DeInit**

*Service Name* Mirror\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mirror.h

<span id="page-67-1"></span>**8.4.1.3 Mirror\_GetVersionInfo**

*Upstream requirements:* [SRS\\_BSW\\_00482](#page-16-15)

*Syntax* void Mirror\_GetVersionInfo (

*Description* Returns the version information of this module.

)

*Service Name* Mirror\_GetVersionInfo

*Service ID [hex]* 0x03

*Return value* None

*Available via* Mirror.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

c

d

c

*Syntax* void Mirror\_DeInit (

<span id="page-67-3"></span>void )

<span id="page-67-5"></span>**[SWS\_Mirror\_01004] Definition of API function Mirror\_DeInit** d

*Description* This function resets the Bus Mirroring module to the uninitialized state.

<span id="page-67-2"></span>**[SWS\_Mirror\_01005] Definition of API function Mirror\_GetVersionInfo**

<span id="page-67-4"></span>Std\_VersionInfoType\* versionInfo

*Parameters (out)* versionInfo Pointer to where to store the version information of this module.

68 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-68-0"></span>**8.4.2 Filter Handling**

*Service ID [hex]* 0x23

*Parameters (inout)* None

*Available via* Mirror.h

<span id="page-68-2"></span>**8.4.2.2 Mirror\_SetStaticFilterState**

*Upstream requirements:* [SRS\\_BSW\\_00484](#page-16-16)

*Service Name* Mirror\_SetStaticFilterState

)

*Service ID [hex]* 0x14

*Sync/Async* Synchronous

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

d

c

d

<span id="page-68-1"></span>**8.4.2.1 Mirror\_GetStaticFilterState**

*Upstream requirements:* [SRS\\_BSW\\_00484](#page-16-16)

*Service Name* Mirror\_GetStaticFilterState

)

<span id="page-68-3"></span>**[SWS\_Mirror\_01006] Definition of API function Mirror\_GetStaticFilterState**

network ComM channel that corresponds to the source bus to which the

E\_NOT\_OK: Function was called with invalid parameters.

filter is attached.

*Syntax* Std\_ReturnType Mirror\_GetStaticFilterState (

uint8 filterId, boolean\* isActive

<span id="page-68-6"></span>NetworkHandleType network,

filterId ID of the filter.

*Return value* Std\_ReturnType E\_OK: Filter state copied to isActive.

*Syntax* Std\_ReturnType Mirror\_SetStaticFilterState (

uint8 filterId, boolean isActive

<span id="page-68-5"></span>NetworkHandleType network,

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

5

69 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

*Description* Returns the state of a pre-configured filter.

*Parameters (out)* isActive Pointer to where to store the current filter state.

<span id="page-68-4"></span>**[SWS\_Mirror\_01007] Definition of API function Mirror\_SetStaticFilterState**

4

filterId ID of the filter.

*Return value* Std\_ReturnType E\_OK: Filter state updated from isActive.

<span id="page-69-1"></span>**[SWS\_Mirror\_01008] Definition of API function Mirror\_AddCanRangeFilter**

*Description* Sets the state of a pre-configured filter.

*Parameters (in)*

c

d

c

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mirror.h

<span id="page-69-0"></span>**8.4.2.3 Mirror\_AddCanRangeFilter**

*Upstream requirements:* [SRS\\_BSW\\_00484](#page-16-16)

*Service Name* Mirror\_AddCanRangeFilter

)

*Description* Creates a CAN ID range filter.

*Service ID [hex]* 0x15

*Parameters (inout)* None

*Available via* Mirror.h

*Parameters (in)*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType Mirror\_AddCanRangeFilter (

uint8\* filterId, Can\_IdType lowerId, Can\_IdType upperId

*Parameters (out)* filterId ID of the newly created filter. *Return value* Std\_ReturnType E\_OK: New filter created.

<span id="page-69-2"></span>NetworkHandleType network,

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

<span id="page-69-3"></span>lowerId Lower CAN ID of the range.

<span id="page-69-4"></span>upperId Upper CAN ID of the range.

70 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

filter is attached.

isActive TRUE: Activate filter FALSE: Deactivate filter

network ComM channel that corresponds to the source bus to which the

network ComM channel that corresponds to the CAN bus to which the filter shall be attached.

E\_NOT\_OK: Creation of filter failed because of invalid parameters

or because no filter on the given network was free.

E\_NOT\_OK: Function was called with invalid parameters.

<span id="page-70-0"></span>**8.4.2.4 Mirror\_AddCanMaskFilter**

*Service Name* Mirror\_AddCanMaskFilter

)

*Description* Creates a CAN ID mask filter.

<span id="page-70-1"></span>**8.4.2.5 Mirror\_AddLinRangeFilter**

*Service Name* Mirror\_AddLinRangeFilter

)

*Service ID [hex]* 0x17

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous

*Service ID [hex]* 0x16

*Parameters (inout)* None

*Available via* Mirror.h

*Parameters (in)*

c

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType Mirror\_AddCanMaskFilter (

uint8\* filterId, Can\_IdType id, Can\_IdType mask

*Parameters (out)* filterId ID of the newly created filter. *Return value* Std\_ReturnType E\_OK: New filter created.

*Syntax* Std\_ReturnType Mirror\_AddLinRangeFilter (

uint8\* filterId, uint8 lowerId, uint8 upperId

<span id="page-70-5"></span>NetworkHandleType network,

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

<span id="page-70-2"></span>NetworkHandleType network,

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

<span id="page-70-8"></span>**[SWS\_Mirror\_01009] Definition of API function Mirror\_AddCanMaskFilter** d

<span id="page-70-9"></span>**[SWS\_Mirror\_01010] Definition of API function Mirror\_AddLinRangeFilter** d

<span id="page-70-6"></span>lowerId Lower frame ID of the range.

<span id="page-70-7"></span>upperId Upper frame ID of the range.

5

71 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

network ComM channel that corresponds to the CAN bus to which the filter shall be attached. id CAN ID used to match a received or transmitted CAN ID.

<span id="page-70-4"></span><span id="page-70-3"></span>mask Mask that defines the bits of 'id' that are relevant for comparison

network ComM channel that corresponds to the LIN bus to which the filter

shall be attached.

E\_NOT\_OK: Creation of filter failed because of invalid parameters

or because no filter on the given network was free.

with the actual CAN ID.

E\_NOT\_OK: Creation of filter failed because of invalid parameters

or because no filter on the given network was free.

network ComM channel that corresponds to the LIN bus to which the filter

<span id="page-71-2"></span>mask Mask that defines the bits of 'id' that are relevant for comparison

E\_NOT\_OK: Creation of filter failed because of invalid parameters

or because no filter on the given network was free.

<span id="page-71-3"></span>id Frame ID used to match a received or transmitted frame ID.

with the actual frame ID.

shall be attached.

72 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

4

<span id="page-71-4"></span>**[SWS\_Mirror\_01011] Definition of API function Mirror\_AddLinMaskFilter** d

*Parameters (out)* filterId ID of the newly created filter. *Return value* Std\_ReturnType E\_OK: New filter created.

*Syntax* Std\_ReturnType Mirror\_AddLinMaskFilter (

uint8\* filterId, uint8 id, uint8 mask

*Parameters (out)* filterId ID of the newly created filter. *Return value* Std\_ReturnType E\_OK: New filter created.

<span id="page-71-1"></span>NetworkHandleType network,

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

*Description* Creates a LIN frame ID range filter.

*Available via* Mirror.h

<span id="page-71-0"></span>**8.4.2.6 Mirror\_AddLinMaskFilter**

*Service Name* Mirror\_AddLinMaskFilter

)

*Description* Creates a LIN frame ID mask filter.

*Service ID [hex]* 0x18

*Parameters (inout)* None

*Available via* Mirror.h

*Parameters (in)*

c

*Sync/Async* Synchronous

c

<span id="page-72-0"></span>**8.4.2.7 Mirror\_AddFlexRayFilter**

*Service Name* Mirror\_AddFlexRayFilter

)

*Service ID [hex]* 0x19

*Parameters (inout)* None

*Available via* Mirror.h

<span id="page-72-1"></span>**8.4.2.8 Mirror\_RemoveFilter**

*Service Name* Mirror\_RemoveFilter

*Service ID [hex]* 0x1a

*Sync/Async* Synchronous

)

*Syntax* Std\_ReturnType Mirror\_RemoveFilter (

uint8 filterId

*Description* Creates a FlexRay filter.

*Parameters (in)*

c

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType Mirror\_AddFlexRayFilter (

uint8\* filterId, uint16 lowerSlotId, uint16 upperSlotId, uint8 lowerBaseCycle, uint8 upperBaseCycle, uint8 cycleRepetition, Fr\_ChannelType frChannel

<span id="page-72-3"></span>NetworkHandleType network,

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

*Parameters (out)* filterId ID of the newly created filter. *Return value* Std\_ReturnType E\_OK: New filter created.

network ComM channel that corresponds to the FlexRay bus to which the

E\_NOT\_OK: Creation of filter failed because of invalid parameters

or because no filter on the given network was free.

filter shall be attached.

<span id="page-72-7"></span><span id="page-72-5"></span><span id="page-72-4"></span>lowerSlotId Lower slot ID of a range of slot IDs. upperSlotId Upper slot ID of a range of slot IDs. lowerBaseCycle Lower base cycle of a range of cycles. upperBaseCycle Upper base cycle of a range of cycles. cycleRepetition Repetition pattern of selected cycles (2ˆn).

<span id="page-72-8"></span><span id="page-72-6"></span>frChannel FlexRay channel assignment.

<span id="page-72-10"></span>**[SWS\_Mirror\_01013] Definition of API function Mirror\_RemoveFilter** d

5

73 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-72-2"></span>NetworkHandleType network,

<span id="page-72-9"></span>**[SWS\_Mirror\_01012] Definition of API function Mirror\_AddFlexRayFilter** d

4

filter is attached.

network ComM channel that corresponds to the source bus to which the

<span id="page-73-2"></span>FALSE: Bus Mirroring module is inactive

E\_NOT\_OK: Function was called with invalid parameters.

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

*Return value* Std\_ReturnType E\_OK: Filter was removed.

*Description* Removes a CAN, LIN, or FlexRay filter that was added at runtime.

filterId ID of the filter.

<span id="page-73-3"></span>**[SWS\_Mirror\_01014] Definition of API function Mirror\_IsMirrorActive** d

*Return value* boolean TRUE: Bus Mirroring module is active

74 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

*Parameters (in)*

c

c

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mirror.h

<span id="page-73-0"></span>**8.4.3 State Handling**

*Service ID [hex]* 0x20

*Available via* Mirror.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

<span id="page-73-1"></span>**8.4.3.1 Mirror\_IsMirrorActive**

*Service Name* Mirror\_IsMirrorActive

*Syntax* boolean Mirror\_IsMirrorActive ( void )

*Description* Returns the global mirroring state.

<span id="page-74-0"></span>**8.4.3.2 Mirror\_Offline**

*Service Name* Mirror\_Offline

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x13

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mirror.h

<span id="page-74-1"></span>**8.4.3.3 Mirror\_GetDestNetwork**

*Service Name* Mirror\_GetDestNetwork

*Service ID [hex]* 0x21

*Available via* Mirror.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

c

c

*Syntax* void Mirror\_Offline (

<span id="page-74-2"></span>void )

<span id="page-74-4"></span>**[SWS\_Mirror\_01015] Definition of API function Mirror\_Offline** d

*Description* Completely disables any mirroring activities. Source buses are reset to disabled, queued

<span id="page-74-5"></span>**[SWS\_Mirror\_01016] Definition of API function Mirror\_GetDestNetwork** d

*Return value* NetworkHandleType ComM channel that corresponds to the currently active

75 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

destination network.

*Syntax* NetworkHandleType Mirror\_GetDestNetwork (

<span id="page-74-3"></span>void )

*Description* Returns the currently selected destination bus.

messages are purged, and the destination bus is reset to the default destination. Pre-configured filters are disabled, and filters added at runtime are removed.

<span id="page-75-0"></span>**8.4.3.4 Mirror\_SwitchDestNetwork**

*Service Name* Mirror\_SwitchDestNetwork

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mirror.h

*Service ID [hex]* 0x22

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mirror.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

<span id="page-75-1"></span>**8.4.3.5 Mirror\_IsSourceNetworkStarted**

*Service Name* Mirror\_IsSourceNetworkStarted

)

*Description* Returns the state of a source bus.

*Syntax* boolean Mirror\_IsSourceNetworkStarted (

*Return value* boolean TRUE: Source bus is active.

<span id="page-75-3"></span>NetworkHandleType network

*Syntax* Std\_ReturnType Mirror\_SwitchDestNetwork (

<span id="page-75-2"></span>NetworkHandleType network

*Return value* Std\_ReturnType E\_OK: Destination bus was changed.

and all source buses are disabled.

<span id="page-75-4"></span>**[SWS\_Mirror\_01017] Definition of API function Mirror\_SwitchDestNetwork** d

*Parameters (in)* network ComM channel corresponding to the destination bus that shall be enabled.

*Description* Changes the destination bus to the given ComM channel. The previously active destination bus

<span id="page-75-5"></span>**[SWS\_Mirror\_01018] Definition of API function Mirror\_IsSourceNetworkStarted** d

*Parameters (in)* network ComM channel corresponding to the source bus that shall be checked.

76 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

FALSE: Source bus is inactive.

E\_NOT\_OK: Function was called with invalid parameters.

<span id="page-76-0"></span>**8.4.3.6 Mirror\_StartSourceNetwork**

*Service Name* Mirror\_StartSourceNetwork

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mirror.h

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mirror.h

*Sync/Async* Synchronous

c

c

*Sync/Async* Synchronous

*Description* Activates a source bus.

<span id="page-76-1"></span>**8.4.3.7 Mirror\_StopSourceNetwork**

*Service Name* Mirror\_StopSourceNetwork

*Description* Deactivates a source bus.

)

<span id="page-76-4"></span>)

*Syntax* Std\_ReturnType Mirror\_StartSourceNetwork (

<span id="page-76-2"></span>NetworkHandleType network

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

*Return value* Std\_ReturnType E\_OK: Source bus was activated.

*Syntax* Std\_ReturnType Mirror\_StopSourceNetwork (

<span id="page-76-3"></span>NetworkHandleType network

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

*Return value* Std\_ReturnType E\_OK: Source bus was deactivated.

<span id="page-76-5"></span>**[SWS\_Mirror\_01019] Definition of API function Mirror\_StartSourceNetwork** d

*Parameters (in)* network ComM channel corresponding to the source bus that shall be started.

<span id="page-76-6"></span>**[SWS\_Mirror\_01020] Definition of API function Mirror\_StopSourceNetwork** d

*Parameters (in)* network ComM channel corresponding to the source bus that shall be stopped.

77 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

E\_NOT\_OK: Function was called with invalid parameters.

E\_NOT\_OK: Function was called with invalid parameters.

<span id="page-77-0"></span>**8.4.4 Support Functions**

*Service ID [hex]* 0x24

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mirror.h

<span id="page-77-2"></span>**8.4.4.2 Mirror\_GetNetworkId**

*Service Name* Mirror\_GetNetworkId

*Service ID [hex]* 0x25

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mirror.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* uint8 Mirror\_GetNetworkId (

*Description* Returns the network ID of the given network.

)

c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-77-1"></span>**8.4.4.1 Mirror\_GetNetworkType**

*Service Name* Mirror\_GetNetworkType

)

<span id="page-77-5"></span>**[SWS\_Mirror\_01021] Definition of API function Mirror\_GetNetworkType** d

*Parameters (in)* network ComM channel corresponding to one of the buses configured as

*Return value* [Mirror\\_NetworkType](#page-84-0) Network type of the bus identified by 'network', or

<span id="page-77-6"></span>**[SWS\_Mirror\_01022] Definition of API function Mirror\_GetNetworkId** d

*Parameters (in)* network ComM channel corresponding to one of the buses configured as

*Return value* uint8 Network ID of the bus identified by 'network', or 0xFF if the bus is

78 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

source or destination bus.

not configured for Mirror.

<span id="page-77-3"></span>NetworkHandleType network

source or destination bus.

[MIRROR\\_NT\\_INVALID](#page-84-4) if the bus is not configured for Mirror.

*Syntax* [Mirror\\_NetworkType](#page-84-0) Mirror\_GetNetworkType (

*Description* Returns the network type of the given network.

<span id="page-77-4"></span>NetworkHandleType network

network type and network ID. MIRROR\_INVALID\_NETWORK, if no configured network corresponds to the given combination of

<span id="page-78-0"></span>**8.4.4.3 Mirror\_GetNetworkHandle**

*Service Name* Mirror\_GetNetworkHandle

*Service ID [hex]* 0x26

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mirror.h

<span id="page-78-1"></span>**8.5 Callback Notifications**

<span id="page-78-2"></span>**8.5.1 Mirror\_ReportCanFrame**

*Service Name* Mirror\_ReportCanFrame

*Syntax* void Mirror\_ReportCanFrame (

)

*Service ID [hex]* 0x50

This is a list of functions provided for other modules.

*Upstream requirements:* [SRS\\_BSW\\_00483,](#page-16-17) [SRS\\_BSW\\_00486](#page-16-18)

<span id="page-78-4"></span>uint8 controllerId, Can\_IdType canId, uint8 length, const uint8\* payload

c

d

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

<span id="page-78-6"></span>**[SWS\_Mirror\_01023] Definition of API function Mirror\_GetNetworkHandle** d

networkId Network ID of the bus to be identified.

*Return value* NetworkHandleType ComM channel that corresponds to the bus identified by the given

*Description* Returns the network handle (ComMChannel) of the bus identified by the given network type

<span id="page-78-3"></span>**[SWS\_Mirror\_01024] Definition of callback function Mirror\_ReportCanFrame**

5

79 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

and network ID, or MIRROR\_INVALID\_NETWORK.

networkType and networkId.

<span id="page-78-5"></span>[Mirror\\_NetworkType](#page-84-0) networkType,

*Parameters (in)* networkType Network type of the bus to be identified.

*Syntax* NetworkHandleType Mirror\_GetNetworkHandle (

uint8 networkId

4

<span id="page-79-3"></span>controllerId ID of the CAN controller that received or transmitted the frame.

acceptance filter are reported, independent of the software filter configuration. Transmitted

network ComM channel associated with the LIN channel on which the frame was received or transmitted.

<span id="page-79-6"></span>status Rx/Tx status of the frame access through the LIN driver.

*Reentrancy* Reentrant for different controllerIds. Non reentrant for the same controllerId.

<span id="page-79-2"></span>canId CAN ID of the CAN frame. length Length of the CAN frame.

payload Content of the CAN frame.

*Description* Reports a received or transmitted CAN frame. All received CAN frames that pass the hardware

CAN frames are reported when the transmission is confirmed.

<span id="page-79-1"></span>**[SWS\_Mirror\_01027] Definition of callback function Mirror\_ReportLinFrame**

<span id="page-79-4"></span>NetworkHandleType network, Lin\_FramePidType pid, const PduInfoType\* pdu, Lin\_StatusType status

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

<span id="page-79-5"></span>pid Protected ID of the LIN frame. pdu Content of the LIN frame.

80 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mirror.h

<span id="page-79-0"></span>**8.5.2 Mirror\_ReportLinFrame**

*Upstream requirements:* [SRS\\_BSW\\_00486](#page-16-18)

*Service Name* Mirror\_ReportLinFrame

*Service ID [hex]* 0x51

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mirror.h

*Parameters (in)*

*Sync/Async* Synchronous

*Syntax* void Mirror\_ReportLinFrame (

*Description* Reports a received or transmitted LIN frame.

)

*Parameters (in)*

c

d

c

<span id="page-80-0"></span>**8.5.3 Mirror\_ReportFlexRayFrame**

*Upstream requirements:* [SRS\\_BSW\\_00486](#page-16-18)

*Service Name* Mirror\_ReportFlexRayFrame

)

*Service ID [hex]* 0x52

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mirror.h

<span id="page-80-1"></span>**8.5.4 Mirror\_ReportFlexRayChannelStatus**

*Service Name* Mirror\_ReportFlexRayChannelStatus

)

*Service ID [hex]* 0x53

*Syntax* void Mirror\_ReportFlexRayChannelStatus ( uint8 clusterId, uint16 channelAStatus, uint16 channelBStatus

*Parameters (in)*

c

**nelStatus** d

*Sync/Async* Synchronous

*Syntax* void Mirror\_ReportFlexRayFrame (

<span id="page-80-3"></span>uint8 controllerId, uint16 slotId, uint8 cycle,

Fr\_ChannelType frChannel, const PduInfoType\* frame, boolean txConflict

*Reentrancy* Reentrant for different controllerIds. Non reentrant for the same controllerId.

*Description* Reports a received or transmitted FlexRay frame or a Tx conflict.

<span id="page-80-7"></span>controllerId FlexRay controller that received/transmitted the frame.

<span id="page-80-6"></span>cycle Cycle in which the reception/transmission takes place.

place.

<span id="page-80-9"></span>**[SWS\_Mirror\_01025] Definition of callback function Mirror\_ReportFlexRayChan-**

<span id="page-80-8"></span>5

81 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

reported.

<span id="page-80-5"></span>slotId ID of the slot in which the received/transmitted frame is located.

frChannel FlexRay channel(s) on which the reception/transmission takes

<span id="page-80-4"></span>txConflict TRUE in case a txConflict has been detected, FALSE otherwise.

frame Content of the FlexRay frame, or NULL when a txConflict is

d

<span id="page-80-2"></span>**[SWS\_Mirror\_01026] Definition of callback function Mirror\_ReportFlexRayFrame**

4

channelAStatus Status of FlexRay channel A.

channelBStatus Status of FlexRay channel B.

*Description* Reports the aggregated channel status for FlexRay channels A and B of a cluster. The status is

<span id="page-81-5"></span>**[SWS\_Mirror\_01028] Definition of callback function Mirror\_TxConfirmation** d

<span id="page-81-4"></span><span id="page-81-3"></span>result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

82 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-81-1"></span>clusterId FlexRay cluster for which the status is reported.

*Reentrancy* Reentrant for different clusterIds. Non reentrant for the same clusterId.

encoded as specified in SWS\_Fr\_00558.

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mirror.h

<span id="page-81-0"></span>**8.5.5 Mirror\_TxConfirmation**

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mirror.h

*Sync/Async* Synchronous

*Service Name* Mirror\_TxConfirmation

*Syntax* void Mirror\_TxConfirmation (

)

<span id="page-81-2"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

*Parameters (in)*

c

c

<span id="page-82-6"></span>data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

<span id="page-82-0"></span>**8.5.6 Mirror\_TriggerTransmit**

*Service Name* Mirror\_TriggerTransmit

*Service ID [hex]* 0x41

*Parameters (out)* None

*Available via* Mirror.h

<span id="page-82-1"></span>**8.6 Scheduled Functions**

<span id="page-82-2"></span>**8.6.1 Mirror\_MainFunction**

*Service Name* Mirror\_MainFunction

*Syntax* void Mirror\_MainFunction ( void )

*Sync/Async* Synchronous

<span id="page-82-5"></span>)

d

c

<span id="page-82-3"></span>**[SWS\_Mirror\_01029] Definition of callback function Mirror\_TriggerTransmit**

*Upstream requirements:* [SRS\\_BSW\\_00461,](#page-16-19) [SRS\\_BSW\\_00486](#page-16-18)

*Syntax* Std\_ReturnType Mirror\_TriggerTransmit ( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

This function is directly called by Basic Software Scheduler (SchM).

<span id="page-82-7"></span>**[SWS\_Mirror\_01030] Definition of scheduled function Mirror\_MainFunction** d

<span id="page-82-4"></span>5

83 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

4

This section defines all interfaces that are required to fulfill the core functionality of the

<span id="page-83-3"></span>**[SWS\_Mirror\_01101] Definition of mandatory interfaces required by module Mir-**

This section defines all interfaces that are required to fulfill an optional functionality of

84 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

Per configured MirrorMainFunction instance one Mirror\_MainFunction\_<shortName> shall be implemented. Hereby <shortName> is the short name of the MirrorMainFunction configuration

*Description* Main function of the Bus Mirroring module. Used for scheduling purposes and timeout

container in the ECU configuration.

In this section, all interfaces required from other modules are listed.

*API Function Header File Description*

PduR\_MirrorTransmit PduR\_Mirror.h Requests transmission of a PDU.

*Service ID [hex]* 0x04

c

module.

**ror** d

c

the module.

*Available via* SchM\_Mirror.h

<span id="page-83-0"></span>**8.7 Expected Interfaces**

<span id="page-83-1"></span>**8.7.1 Mandatory Interfaces**

<span id="page-83-2"></span>**8.7.2 Optional Interfaces**

supervision.

service for obtaining the error state of the CAN

service for obtaining the current status of the CAN

service for obtaining the Tx error counter of the CAN

updates the parameter TransceiverModePtr with the

controllers connected to the addressed FlexRay

Timebase status) and user data details Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on return of the

value OpMode provided by CanTrcv.

<span id="page-84-6"></span>**[SWS\_Mirror\_01102] Definition of optional interfaces requested by module Mirror**

CanIf\_EnableBusMirroring CanIf.h Enables or disables mirroring for a CAN controller. CanIf\_GetControllerErrorState CanIf.h This service calls the corresponding CAN Driver

CanIf\_GetControllerMode CanIf.h This service calls the corresponding CAN Driver

CanIf\_GetControllerTxErrorCounter CanIf.h This service calls the corresponding CAN Driver

CanIf\_GetTrcvMode CanIf.h This function invokes CanTrcv\_GetOpMode and

FrIf\_GetPOCStatus FrIf.h Wraps the FlexRay Driver API function Fr\_Get

LinIf\_EnableBusMirroring LinIf.h Enables or disables mirroring for a LIN channel. LinIf\_GetTrcvMode LinIf.h Returns the actual state of a LIN Transceiver Driver. StbM\_GetCurrentTime StbM.h Returns a time tuple (Local time, Global time and

<span id="page-84-5"></span>**[SWS\_Mirror\_01000] Definition of ImplementationDataType Mirror\_NetworkType**

<span id="page-84-4"></span><span id="page-84-0"></span>MIRROR\_NT\_CAN 0x01 CAN network 5

85 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

*Range* MIRROR\_NT\_INVALID 0x00 Invalid network

Det\_ReportError Det.h Service to report development errors. FrIf\_EnableBusMirroring FrIf.h Enables or disables mirroring for all FlexRay

FrIf\_GetState FrIf.h Get current FrIf state.

controller.

controller.

controller.

cluster.

POCStatus().

function call).

*API Function Header File Description*

d

c

d

<span id="page-84-1"></span>**8.8 Service Interfaces**

<span id="page-84-3"></span>**8.8.1.1 Mirror\_NetworkType**

*Name* Mirror\_NetworkType

*Kind* Type *Derived from* uint8

<span id="page-84-2"></span>**8.8.1 Implementation Data Types**

4 MIRROR\_NT\_LIN 0x02 LIN network MIRROR\_NT\_FLEXRAY 0x03 FlexRay network MIRROR\_NT\_ETHERNET 0x04 Ethernet network

MIRROR\_NT\_CAN\_XL 0x06 CAN XL network

Mirroring module. The invalid type is used as a return value if a function cannot return a valid type.

*Description* This type represents the bus types that are supported as source or destination buses for the Bus

<span id="page-85-2"></span>**[SWS\_Mirror\_01033] Definition of ClientServerInterface MirrorControl**

<span id="page-85-5"></span><span id="page-85-4"></span><span id="page-85-3"></span>1 E\_NOT\_OK Operation failed

*Comment* ComM channel that corresponds to the CAN bus to which the filter shall be

*Comment* Provides access to the control functions of the Bus Mirroring module.

*Possible Errors* 0 E\_OK Operation successful

*Type* NetworkHandleType

attached.

*Comment* ID of the newly created filter.

5

86 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

0x05 Proprietary network

MIRROR\_NT\_ PROPRIETARY

*Variation* –

c

d

*Available via* Rte\_Mirror\_Type.h

<span id="page-85-0"></span>**8.8.2 Client-Server Interfaces**

*Name* MirrorControl

*Operation* AddCanMaskFilter

*Comment* Creates a CAN ID mask filter. *Mapped to API* [Mirror\\_AddCanMaskFilter](#page-70-2)

network

filterId

*Direction* IN

*Variation* –

*Variation* –

*Type* uint8\* *Direction* OUT

*IsService* true *Variation* –

*Variation* –

*Parameters*

*Upstream requirements:* [SRS\\_BSW\\_00462](#page-16-20)

<span id="page-85-1"></span>**8.8.2.1 MirrorControl**

4

*Comment* CAN ID used to match a received or transmitted CAN ID.

*Comment* Mask that defines the bits of 'id' that are relevant for comparison with the

*Comment* ComM channel that corresponds to the CAN bus to which the filter shall be

id

mask

*Possible Errors* [E\\_OK](#page-85-3)

*Variation* –

*Possible Errors* [E\\_OK](#page-85-3)

*Variation* – *Parameters* network

*Operation* AddFlexRayFilter *Comment* Creates a FlexRay filter. *Mapped to API* [Mirror\\_AddFlexRayFilter](#page-72-3)

*Parameters*

*Operation* AddCanRangeFilter

*Comment* Creates a CAN ID range filter. *Mapped to API* [Mirror\\_AddCanRangeFilter](#page-69-2)

network

filterId

lowerId

upperId

*Direction* IN

*Variation* –

*Variation* –

*Direction* IN

*Variation* –

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-85-4)

*Type* Can\_IdType

*Type* Can\_IdType

*Type* uint8\* *Direction* OUT

*Type* Can\_IdType

*Type* Can\_IdType

actual CAN ID.

*Type* NetworkHandleType

attached.

*Comment* ID of the newly created filter.

*Comment* Lower CAN ID of the range.

*Comment* Upper CAN ID of the range.

*Type* NetworkHandleType

5

87 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

*Direction* IN

*Variation* –

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-85-4)

4

*Comment* ComM channel that corresponds to the FlexRay bus to which the filter shall be

*Direction* IN

*Variation* –

*Variation* – lowerSlotId

*Variation* – upperSlotId

*Variation* – lowerBaseCycle *Type* uint8 *Direction* IN

*Variation* – upperBaseCycle *Type* uint8 *Direction* IN

*Variation* – cycleRepetition *Type* uint8 *Direction* IN

*Variation* – frChannel

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-85-4)

*Comment* Creates a LIN frame ID mask filter.

*Possible Errors* [E\\_OK](#page-85-3)

*Variation* –

*Operation* AddLinMaskFilter

*Mapped to API* [Mirror\\_AddLinMaskFilter](#page-71-1)

*Type* Fr\_ChannelType

*Comment* FlexRay channel assignment.

*Type* uint16 *Direction* IN

*Type* uint16 *Direction* IN

*Type* uint8\* *Direction* OUT

filterId

attached.

*Comment* ID of the newly created filter.

*Comment* Lower slot ID of a range of slot IDs.

*Comment* Upper slot ID of a range of slot IDs.

*Comment* Lower base cycle of a range of cycles.

*Comment* Upper base cycle of a range of cycles.

*Comment* Repetition pattern of selected cycles (2ˆn).

5

88 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

4

*Comment* ComM channel that corresponds to the LIN bus to which the filter shall be

*Comment* Frame ID used to match a received or transmitted frame ID.

*Comment* Mask that defines the bits of 'id' that are relevant for comparison with the

*Comment* ComM channel that corresponds to the LIN bus to which the filter shall be

network

*Parameters*

filterId

id

mask

*Possible Errors* [E\\_OK](#page-85-3)

*Variation* –

*Parameters*

*Operation* AddLinRangeFilter

*Mapped to API* [Mirror\\_AddLinRangeFilter](#page-70-5)

*Direction* IN

*Variation* –

*Variation* –

*Variation* –

*Variation* –

[E\\_NOT\\_OK](#page-85-4)

*Comment* Creates a LIN frame ID range filter.

network

filterId

lowerId

upperId

*Direction* IN

*Variation* –

*Variation* –

*Variation* –

*Type* uint8

*Direction* IN

*Type* uint8 *Direction* IN

*Type* uint8\* *Direction* OUT

*Type* uint8 *Direction* IN

*Type* uint8 *Direction* IN

*Type* uint8\* *Direction* OUT

*Type* NetworkHandleType

attached.

*Comment* ID of the newly created filter.

actual frame ID.

*Type* NetworkHandleType

attached.

*Comment* ID of the newly created filter.

*Comment* Lower frame ID of the range.

5

89 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

4

*Comment* Returns the network handle (ComMChannel) of the bus identified by the given network type

*Comment* Network type of the bus to be identified.

*Comment* Network ID of the bus to be identified.

type and network ID.

5

90 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

*Comment* ComM channel that corresponds to the currently active destination network.

*Comment* ComM channel that corresponds to the bus identified by the given network

*Comment* Upper frame ID of the range.

*Type* NetworkHandleType

*Type* [Mirror\\_NetworkType](#page-84-0)

*Type* NetworkHandleType

*Type* NetworkHandleType

*Variation* –

*Comment* Returns the currently selected destination bus.

*Direction* OUT

*Variation* –

and network ID.

networkType

*Direction* IN

*Variation* – networkId

*Variation* –

*Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-85-4)

*Comment* Returns the network ID of the given network.

*Direction* IN

network

network

*Type* uint8 *Direction* IN

[E\\_NOT\\_OK](#page-85-4)

network

*Possible Errors* [E\\_OK](#page-85-3)

*Variation* –

*Possible Errors* [E\\_OK](#page-85-3)

*Variation* –

*Possible Errors* [E\\_OK](#page-85-3)

*Variation* –

*Parameters*

*Operation* GetNetworkId

*Mapped to API* [Mirror\\_GetNetworkId](#page-77-3)

*Operation* GetNetworkHandle

*Mapped to API* [Mirror\\_GetNetworkHandle](#page-78-5)

*Parameters*

*Parameters*

*Operation* GetDestNetwork

*Mapped to API* [Mirror\\_GetDestNetwork](#page-74-3)

4

*Comment* Network ID of the bus identified by 'network'.

destination bus.

*Variation* – networkId

*Variation* –

*Comment* Returns the network type of the given network.

*Direction* IN

*Variation* – networkType

*Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-85-4)

*Comment* Returns the state of a pre-configured filter.

*Direction* IN

*Variation* –

*Variation* –

*Type* uint8 *Direction* IN

*Comment* ID of the filter.

*Type* boolean\* *Direction* OUT

network

filterId

isActive

*Type* NetworkHandleType

*Type* [Mirror\\_NetworkType](#page-84-0)

*Type* NetworkHandleType

attached.

destination bus.

*Comment* Network type of the bus identified by 'network'.

*Comment* Pointer to where to store the current filter state. 5

91 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

[E\\_NOT\\_OK](#page-85-4)

network

*Possible Errors* [E\\_OK](#page-85-3)

*Variation* –

*Possible Errors* [E\\_OK](#page-85-3)

*Variation* –

*Parameters*

*Operation* GetStaticFilterState

*Mapped to API* [Mirror\\_GetStaticFilterState](#page-68-6)

*Parameters*

*Operation* GetNetworkType

*Mapped to API* [Mirror\\_GetNetworkType](#page-77-4)

*Type* uint8 *Direction* OUT

*Comment* ComM channel corresponding to one of the buses configured as source or

*Comment* ComM channel corresponding to one of the buses configured as source or

*Comment* ComM channel that corresponds to the source bus to which the filter is

4

*Variation* –

[E\\_NOT\\_OK](#page-85-4)

mirrorActive

*Type* boolean *Direction* OUT

*Variation* –

*Comment* Global mirroring state.

*Type* NetworkHandleType

inactive.

*Comment* Removes a CAN, LIN, or FlexRay filter that was added at runtime.

*Type* NetworkHandleType

*Comment* Completely disables any mirroring activities. Source buses are reset to disabled, queued

5

92 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

*Comment* ComM channel corresponding to the source bus that shall be checked.

*Comment* State of a source bus. TRUE: Source bus is active. FALSE: Source bus is

messages are purged, and the destination bus is reset to the default destination. Pre-configured filters are disabled, and filters added at runtime are removed.

*Comment* Returns the global mirroring state.

*Possible Errors* [E\\_OK](#page-85-3)

*Variation* –

*Possible Errors* [E\\_OK](#page-85-3)

*Variation* –

*Possible Errors* [E\\_OK](#page-85-3)

*Operation* Offline

*Variation* – *Possible Errors* [E\\_OK](#page-85-3)

*Variation* –

*Parameters*

*Mapped to API* [Mirror\\_Offline](#page-74-2)

*Operation* RemoveFilter

*Mapped to API* [Mirror\\_RemoveFilter](#page-72-2)

network

*Direction* IN

*Parameters*

*Parameters*

*Operation* IsMirrorActive

*Mapped to API* [Mirror\\_IsMirrorActive](#page-73-2)

*Operation* IsSourceNetworkStarted

*Comment* Returns the state of a source bus. *Mapped to API* [Mirror\\_IsSourceNetworkStarted](#page-75-3)

network

*Direction* IN

*Variation* – sourceNetworkStarted *Type* boolean *Direction* OUT

*Variation* –

4

attached.

*Variation* –

*Variation* –

[E\\_NOT\\_OK](#page-85-4)

*Comment* Sets the state of a pre-configured filter.

network

filderId

isActive

*Direction* IN

*Variation* –

*Variation* –

*Variation* –

[E\\_NOT\\_OK](#page-85-4)

network

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-85-4)

*Type* boolean *Direction* IN

*Type* uint8 *Direction* IN

*Comment* ID of the filter.

*Comment* TRUE: Activate filter

*Type* NetworkHandleType

FALSE: Deactivate filter

*Type* uint8 *Direction* IN

*Comment* ID of the filter.

*Type* NetworkHandleType

attached.

filterId

*Possible Errors* [E\\_OK](#page-85-3)

*Variation* –

*Possible Errors* [E\\_OK](#page-85-3)

*Variation* –

*Possible Errors* [E\\_OK](#page-85-3)

*Parameters*

*Operation* StartSourceNetwork *Comment* Activates a source bus. *Mapped to API* [Mirror\\_StartSourceNetwork](#page-76-2)

*Parameters*

*Operation* SetStaticFilterState

*Mapped to API* [Mirror\\_SetStaticFilterState](#page-68-5)

*Comment* ComM channel that corresponds to the source bus to which the filter is

*Comment* ComM channel that corresponds to the source bus to which the filter is

*Comment* ComM channel corresponding to the source bus that shall be started.

93 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

*Operation* StopSourceNetwork *Comment* Deactivates a source bus. *Mapped to API* [Mirror\\_StopSourceNetwork](#page-76-3)

network

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-85-4)

*Type* NetworkHandleType

and all source buses are disabled.

*Type* NetworkHandleType

*Comment* ComM channel corresponding to the source bus that shall be stopped.

*Comment* ComM channel corresponding to the destination bus that shall be enabled.

*Comment* Changes the destination bus to the given ComM channel. The previously active destination bus

<span id="page-93-2"></span>**[SWS\_Mirror\_01031] Definition of Port MirrorControl provided by module Mirror**

94 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

*Variation* –

*Possible Errors* [E\\_OK](#page-85-3)

*Variation* –

*Possible Errors* [E\\_OK](#page-85-3)

<span id="page-93-0"></span>**8.8.3 Provided Ports**

<span id="page-93-1"></span>**8.8.3.1 MirrorControl**

*Name* MirrorControl

*Variation* –

*Operation* SwitchDestNetwork

*Mapped to API* [Mirror\\_SwitchDestNetwork](#page-75-2)

network

*Direction* IN

*Variation* –

*Kind* ProvidedPort *Interface* [MirrorControl](#page-85-5)

*Description* Provided port for the interface MirrorControl.

[E\\_NOT\\_OK](#page-85-4)

*Parameters*

*Parameters*

c

d

c

<span id="page-94-0"></span>**9 Sequence Diagrams**

*Currently, no sequence diagrams are available.*

95 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

MirrorSourceNetwork: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

MirrorDestNetwork: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

MirrorInitialDestNetworkRef: EcucReferenceDef

+destination

+subContainer

+subContainer

+reference

<span id="page-95-0"></span>**10 Configuration Specification**

General].

ing module.

[ter](#page-64-0) [8.](#page-64-0)

the Bus Mirroring module:

Mirror: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

In general, this chapter defines configuration parameters and their clustering into containers. For general information about the definition of containers and parameters, refer to the Section 10.1 "Introduction to configuration specification" in [\[2,](#page-11-4) SWS BSW

Section [10.1](#page-95-1) specifies the structure (containers) and the parameters of the Bus Mirror-

The following sections summarize all configuration parameters of the Bus Mirroring module. The detailed meaning of the parameters is described in [Chapter](#page-19-0) [7](#page-19-0) and [Chap-](#page-64-0)

Some of these containers and parameters are derived from classes and attributes of the [\[5,](#page-11-7) TPS System Template], which also contains the rules for these derivations.

The following pictures show an overview of the configuration parameters available for

MirrorGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

MirrorConfigSet: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.1: Configuration container Mirror with sub-container MirrorConfigSet**

96 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

Section [10.2](#page-145-0) lists constraints on the configuration of the Bus Mirroring module.

Section [10.3](#page-147-0) specifies published information of the Bus Mirroring module.

<span id="page-95-1"></span>**10.1 Containers and Configuration Parameters**

+container

+container

MirrorMainFunctionPeriod: EcucFloatParamDef

MirrorSourceNetworkLin: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

MirrorSourceNetworkCan: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

MirrorSourceNetworkFlexRay: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

MirrorSourceNetworkCanFD: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

+choice

+choice

+choice

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

MirrorMainPartitionRef: EcucReferenceDef

min = 0 max = INF defaultValue = 0.05

+reference

+parameter

+destination

+destination

MirrorGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

Mirror: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

MirrorDevErrorDetect: EcucBooleanParamDef defaultValue = false

+parameter

+parameter

+subContainer

+subContainer

MirrorConfigSet: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+reference

+reference

MirrorVersionInfoApi: EcucBooleanParamDef defaultValue = false

MirrorStbRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

MirrorEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

MirrorMainFunction: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Figure 10.2: Configuration container MirrorGeneral**

**Figure 10.3: Configuration container MirrorSourceNetwork**

97 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

MirrorSourceNetwork: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

MirrorSourceCanFilterRange: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ComMChannelId: EcucIntegerParamDef

+parameter

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 (from ComM)

min = 0 max = 255 withAuto = true symbolicNameValue = true (from ComM)

+destination

MirrorSourceCanFilterMask: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4294967295

min = 0 max = 4294967295

+parameter

+parameter

+choice

+parameter

+parameter

+parameter

**Figure 10.4: Configuration container MirrorSourceNetworkCan**

98 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

min = 0 max = 4294967295

min = 0 max = 4294967295

min = 0 max = 4294967295

MirrorSourceCanSingleIdMappingSourceCanId: EcucIntegerParamDef

MirrorSourceCanSingleIdMappingDestCanId: EcucIntegerParamDef

MirrorSourceCanMaskBasedIdMappingSourceCanIdCode: EcucIntegerParamDef

MirrorSourceCanMaskBasedIdMappingSourceCanIdMask: EcucIntegerParamDef

MirrorSourceCanMaskBasedIdMappingDestBaseId: EcucIntegerParamDef

MirrorNetworkId: EcucIntegerParamDef symbolicNameValue = true

MirrorComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

MirrorSourceMaxDynamicFilters: EcucIntegerParamDef

> MirrorSourceCanFilter: EcucChoiceContainerDef

+subContainer +choice

MirrorSourceCanSingleIdMapping: EcucParamConfContainerDef

MirrorSourceCanMaskBasedIdMapping: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 255

min = 0 max = 255

+reference

+parameter

+parameter

min = 0 max = 255 defaultValue = 5

MirrorSourceNetworkCan: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 (from ComM)

MirrorSourceCanFilterRange: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

MirrorSourceCanFilterMask: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

MirrorSourceCanMaskBasedIdMappingSourceCanIdCode: EcucIntegerParamDef

MirrorSourceCanMaskBasedIdMappingSourceCanIdMask: EcucIntegerParamDef

MirrorSourceCanMaskBasedIdMappingDestBaseId: EcucIntegerParamDef

MirrorSourceCanSingleIdMappingSourceCanId: EcucIntegerParamDef

MirrorSourceCanSingleIdMappingDestCanId: EcucIntegerParamDef

min = 0 max = 4294967295

min = 0 max = 4294967295

+choice

+destination

+choice

min = 0 max = 4294967295

min = 0 max = 4294967295

+parameter

+parameter

+parameter

+parameter

**Figure 10.5: Configuration container MirrorSourceNetworkCanFD**

99 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

+parameter

min = 0 max = 4294967295

ComMChannelId: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true (from ComM)

+parameter

MirrorSourceNetworkCanFD: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

MirrorNetworkId: EcucIntegerParamDef symbolicNameValue = true

MirrorSourceMaxDynamicFilters: EcucIntegerParamDef

MirrorComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 255

MirrorSourceCanMaskBasedIdMapping: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

MirrorSourceCanSingleIdMapping: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

MirrorSourceCanFilter: EcucChoiceContainerDef

min = 0 max = 255

min = 0 max = 255 defaultValue = 5

+parameter

+parameter

+reference

+subContainer

MirrorSourceCanFilterLower: EcucIntegerParamDef

MirrorSourceCanFilterUpper: EcucIntegerParamDef

MirrorSourceCanFilterId: EcucIntegerParamDef symbolicNameValue = true

MirrorSourceCanFilterCanIdCode: EcucIntegerParamDef

MirrorSourceCanFilterCanIdMask: EcucIntegerParamDef

MirrorSourceCanFilterId: EcucIntegerParamDef symbolicNameValue = true

min = 0 max = 255

min = 0 max = 4294967295

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = 4294967295

min = 0 max = 255

min = 0 max = 4294967295

min = 0 max = 4294967295

MirrorSourceCanFilter: EcucChoiceContainerDef

MirrorSourceCanFilter: EcucChoiceContainerDef

lowerMultiplicity = 0 upperMultiplicity = 255

MirrorSourceCanFilterRange: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.6: Configuration container MirrorSourceNetworkCanFilterRange**

MirrorSourceCanFilterMask: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.7: Configuration container MirrorSourceNetworkCanFilterMask**

100 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

+choice

+choice

lowerMultiplicity = 0 upperMultiplicity = 255

MirrorSourceLinFilterRange: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 (from ComM)

> ComMChannelId: EcucIntegerParamDef

+parameter

min = 0 max = 255 withAuto = true symbolicNameValue = true (from ComM)

+choice

+choice

+parameter

+destination

MirrorSourceLinFilterMask: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 63

min = 0 max = 4294967295

MirrorSourceLinToCanIdMappingLinId: EcucIntegerParamDef

MirrorSourceLinToCanIdMappingCanId: EcucIntegerParamDef

> MirrorSourceLinFilterLower: EcucIntegerParamDef

> MirrorSourceLinFilterUpper: EcucIntegerParamDef

MirrorSourceLinFilterId: EcucIntegerParamDef symbolicNameValue = true

min = 0 max = 63

min = 0 max = 63

min = 0 max = 255

+parameter

+parameter

+parameter

MirrorNetworkId: EcucIntegerParamDef symbolicNameValue = true

MirrorComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

MirrorSourceMaxDynamicFilters: EcucIntegerParamDef

> MirrorSourceLinFilter: EcucChoiceContainerDef

MirrorSourceLinToCanIdMapping: EcucParamConfContainerDef

+subContainer +parameter

MirrorSourceLinToCanBaseId: EcucIntegerParamDef

**Figure 10.8: Configuration container MirrorSourceNetworkLin**

MirrorSourceLinFilterRange: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.9: Configuration container MirrorSourceNetworkLinFilterRange**

101 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

min = 0 max = 4294967295

+choice

+parameter

MirrorSourceLinFilter: EcucChoiceContainerDef

lowerMultiplicity = 0 upperMultiplicity = 255 lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = 255

min = 0 max = 255

+parameter

+reference

+parameter

+subContainer

MirrorSourceNetworkLin: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> min = 0 max = 255 defaultValue = 5

MirrorSourceLinFilterLinIdCode: EcucIntegerParamDef

MirrorSourceLinFilterLinIdMask: EcucIntegerParamDef

MirrorSourceLinFilterId: EcucIntegerParamDef symbolicNameValue = true

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 (from ComM)

> ComMChannelId: EcucIntegerParamDef

+parameter

min = 0 max = 255 withAuto = true symbolicNameValue = true (from ComM)

min = 0 max = 63

+parameter

+parameter

+parameter

min = 0 max = 63

min = 0 max = 255

MirrorSourceLinFilterMask: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.10: Configuration container MirrorSourceNetworkLinFilterMask**

MirrorNetworkId: EcucIntegerParamDef symbolicNameValue = true

MirrorComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true +reference +destination

> MirrorSourceMaxDynamicFilters: EcucIntegerParamDef

MirrorSourceFlexRayFilter: EcucParamConfContainerDef

**Figure 10.11: Configuration container MirrorSourceNetworkFlexRay**

102 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

lowerMultiplicity = 0 upperMultiplicity = 255

min = 0 max = 255

min = 0 max = 255 defaultValue = 5

+subContainer

+parameter

+parameter

+choice

MirrorSourceLinFilter: EcucChoiceContainerDef

lowerMultiplicity = 0 upperMultiplicity = 255

MirrorSourceNetworkFlexRay: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

MIRROR\_FR\_CHANNEL\_AB: EcucEnumerationLiteralDef

MIRROR\_FR\_CHANNEL\_A: EcucEnumerationLiteralDef

+literal

+literal

+literal

MIRROR\_FR\_CHANNEL\_B: EcucEnumerationLiteralDef

MirrorSourceFlexRayFilterChannelAssignment: EcucEnumerationParamDef

> MirrorSourceFlexRayFilterId: EcucIntegerParamDef

symbolicNameValue = true

**Figure 10.12: Configuration container MirrorSourceNetworkFlexRayFilter**

103 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

min = 0 max = 255

+parameter

+parameter

+parameter

+parameter

MirrorSourceFlexRayFilterCycleRepetition: EcucIntegerParamDef

MirrorSourceFlexRayFilterLowerSlot: EcucIntegerParamDef

MirrorSourceFlexRayFilterUpperSlot: EcucIntegerParamDef

MirrorSourceFlexRayFilterLowerBaseCycle: EcucIntegerParamDef

MirrorSourceFlexRayFilterUpperBaseCycle: EcucIntegerParamDef

min = 1 max = 2047

+parameter

+parameter

+parameter

min = 1 max = 2047

min = 0 max = 63

min = 1 max = 64

min = 0 max = 63

MirrorSourceFlexRayFilter: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 255

MirrorDestNetworkCan: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

MirrorDestNetworkFlexRay: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

+choice

+choice

+choice

+choice

**Figure 10.13: Configuration container MirrorDestNetwork**

104 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

+choice

MirrorDestNetworkIp: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

MirrorDestNetworkCdd: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

MirrorDestNetworkCanXL: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

MirrorDestNetworkCanFD: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

MirrorDestNetwork: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

MirrorConfigSet: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 (from ComM)

> ComMChannelId: EcucIntegerParamDef

+parameter

min = 0 max = 255 withAuto = true symbolicNameValue = true (from ComM)

MirrorDestPduRef: EcucReferenceDef

MirrorDestPduUsesTriggerTransmit: EcucBooleanParamDef

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EcucPdu)

MirrorDestPduId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+parameter

+destination

+reference

MirrorDestNetworkCan: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> MirrorNetworkId: EcucIntegerParamDef symbolicNameValue = true

MirrorComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

> MirrorDestQueueSize: EcucIntegerParamDef

MirrorDestPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

MirrorStatusCanId: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1 min = 0 max = 4294967295

+parameter +destination

**Figure 10.14: Configuration container MirrorDestNetworkCan**

105 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

min = 0 max = 255

min = 1 max = 65535 defaultValue = 20

+subContainer

+parameter

+reference

+parameter

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 (from ComM)

> ComMChannelId: EcucIntegerParamDef

+parameter

min = 0 max = 255 withAuto = true symbolicNameValue = true (from ComM)

MirrorDestPduRef: EcucReferenceDef

MirrorDestPduUsesTriggerTransmit: EcucBooleanParamDef

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EcucPdu)

+destination

MIRROR\_PT\_NONE: EcucEnumerationLiteralDef

+literal

+literal

MIRROR\_PT\_VERSION\_1: EcucEnumerationLiteralDef

MirrorDestPduId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+reference

+parameter

MirrorDestNetworkCanFD: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> MirrorNetworkId: EcucIntegerParamDef symbolicNameValue = true

MirrorComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference +destination

MirrorDestQueueSize: EcucIntegerParamDef

MirrorDestPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

MirrorStatusCanId: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1 min = 0 max = 4294967295

MirrorDestTransmissionDeadline: EcucFloatParamDef lowerMultiplicity = 0 upperMultiplicity = 1 min = 0.001 max = 0.655 defaultValue = 0.1

> MirrorDestProtocolType: EcucEnumerationParamDef defaultValue = MIRROR\_PT\_NONE

**Figure 10.15: Configuration container MirrorDestNetworkCanFD**

106 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 255

min = 1 max = 65535 defaultValue = 20

+parameter

+parameter

+subContainer

+parameter

+parameter

+parameter

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

> Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

MirrorDestPduId: EcucIntegerParamDef

+destination

MirrorDestPduUsesTriggerTransmit: EcucBooleanParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

MirrorDestPdu: MirrorDestPduRef: EcucReferenceDef

+reference

+parameter

+parameter

+destination

ComMChannelId: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

MirrorDestNetworkCanXL: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> MirrorDestQueueSize: EcucIntegerParamDef

EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

MirrorDestTransmissionDeadline: EcucFloatParamDef lowerMultiplicity = 0 upperMultiplicity = 1 min = 0.001 max = 0.655 defaultValue = 0.1

**Figure 10.16: Configuration container MirrorDestNetworkCanXL**

107 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

+parameter

+parameter

+subContainer

+parameter

+reference

MirrorNetworkId: EcucIntegerParamDef symbolicNameValue = true

MirrorComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

+parameter +choice

min = 1 max = 65535 defaultValue = 20

min = 0 max = 255

MirrorDestNetwork: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

ComMChannelId: EcucIntegerParamDef

MirrorDestPduRef: EcucReferenceDef

MirrorDestPduUsesTriggerTransmit: EcucBooleanParamDef

MirrorDestPduId: EcucIntegerParamDef

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EcucPdu)

+destination

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 (from ComM)

min = 0 max = 255 withAuto = true symbolicNameValue = true (from ComM)

+parameter

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+reference

+parameter

+parameter

+destination

MirrorDestQueueSize: EcucIntegerParamDef

MirrorDestPduFlexRay: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

MirrorDestTransmissionDeadline: EcucFloatParamDef lowerMultiplicity = 0 upperMultiplicity = 1 min = 0.001 max = 0.655 defaultValue = 0.1

**Figure 10.17: Configuration container MirrorDestNetworkFlexRay**

108 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

MirrorNetworkId: EcucIntegerParamDef symbolicNameValue = true

MirrorComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

min = 1 max = 65535 defaultValue = 20

min = 0 max = 255

+reference

+parameter

+parameter

+subContainer

+parameter

MirrorDestNetworkFlexRay: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 (from ComM)

ComMChannelId: EcucIntegerParamDef

MirrorDestPduRef: EcucReferenceDef

+destination

MirrorDestPduUsesTriggerTransmit: EcucBooleanParamDef

> Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EcucPdu)

MirrorDestPduId: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true (from ComM)

+parameter

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+destination

+parameter

+reference

MirrorDestTransmissionDeadline: EcucFloatParamDef lowerMultiplicity = 0 upperMultiplicity = 1 min = 0.001 max = 0.655 defaultValue = 0.1

**Figure 10.18: Configuration container MirrorDestNetworkIp**

109 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

MirrorDestQueueSize: EcucIntegerParamDef

MirrorNetworkId: EcucIntegerParamDef symbolicNameValue = true

MirrorComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

MirrorDestPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

min = 1 max = 65535 defaultValue = 20

min = 0 max = 255

+parameter

+parameter

+reference

+subContainer

+parameter

MirrorDestNetworkIp: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EcucPdu)

MirrorDestPduRef: EcucReferenceDef

MirrorDestPduUsesTriggerTransmit: EcucBooleanParamDef

MirrorDestPduId: EcucIntegerParamDef

ComMChannelId: EcucIntegerParamDef

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 (from ComM)

+parameter

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+destination

+reference

+parameter

+parameter

min = 0 max = 255 withAuto = true symbolicNameValue = true (from ComM)

+destination

MirrorDestPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

MirrorDestQueueSize: EcucIntegerParamDef

MirrorNetworkId: EcucIntegerParamDef symbolicNameValue = true

MirrorComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

min = 1 max = 65535 defaultValue = 20

min = 0 max = 255

+parameter

+parameter

+subContainer

+reference

MirrorDestNetworkCdd: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-109-0"></span>**10.1.1 Mirror**

**Included Containers**

c

**Module Name** Mirror

**Post-Build Variant Support** true

MirrorDestTransmissionDeadline: EcucFloatParamDef lowerMultiplicity = 0 upperMultiplicity = 1 min = 0.001 max = 0.655 defaultValue = 0.1

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[MirrorConfigSet](#page-113-1) 1 Contains the configuration parameters and sub containers of the

110 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

[MirrorGeneral](#page-110-2) 1 Contains the general configuration parameters of the module.

<span id="page-109-1"></span>Bus Mirroring module.

**Figure 10.19: Configuration container MirrorDestNetworkCdd**

+parameter

**[ECUC\_Mirror\_00001] Definition of EcucModuleDef Mirror** d

**Description** Configuration of the Bus Mirroring module.

**Container Name Multiplicity Scope / Dependency**

**[ECUC\_Mirror\_00002] Definition of EcucParamConfContainerDef MirrorGeneral**

**Description** Contains the general configuration parameters of the module.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** MirrorDevErrorDetect **Parent Container** [MirrorGeneral](#page-110-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

[MirrorDevErrorDetect](#page-110-1) 1 [\[ECUC\\_Mirror\\_00003\]](#page-110-3) [MirrorVersionInfoApi](#page-111-0) 1 [\[ECUC\\_Mirror\\_00005\]](#page-111-1) [MirrorEcucPartitionRef](#page-111-2) 0..1 [\[ECUC\\_Mirror\\_00067\]](#page-111-3) [MirrorStbRef](#page-111-4) 0..1 [\[ECUC\\_Mirror\\_00065\]](#page-111-5)

[MirrorMainFunction](#page-112-1) 1..\* Each element of this container defines one instance of Mirror\_

<span id="page-110-3"></span>**[ECUC\_Mirror\_00003] Definition of EcucBooleanParamDef MirrorDevErrorDetect**

<span id="page-110-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

111 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

MainFunction.

<span id="page-110-0"></span>**10.1.2 MirrorGeneral**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

<span id="page-110-2"></span>**Container Name** MirrorGeneral **Parent Container** [Mirror](#page-109-1)

d

c

d

c

<span id="page-111-1"></span>**[ECUC\_Mirror\_00005] Definition of EcucBooleanParamDef MirrorVersionInfoApi**

<span id="page-111-0"></span>**Pre-compile time** X All Variants

**Link time** –

<span id="page-111-2"></span>**Post-build time** –

**Description** Reference to EcucPartition, where BusMirroring module is assigned to.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-111-5"></span>**[ECUC\_Mirror\_00065] Definition of EcucReferenceDef MirrorStbRef** d

<span id="page-111-4"></span>mirroring protocol.

**Type** Symbolic name reference to StbMSynchronizedTimeBase

**Value Configuration Class Pre-compile time** X All Variants

**Description** Reference to the StbM time base to use for acquiring the time stamps used in the

5

112 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

This reference is not required if all destination buses are CAN.

<span id="page-111-3"></span>**[ECUC\_Mirror\_00067] Definition of EcucReferenceDef MirrorEcucPartitionRef** d

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Pre-processor switch for enabling version info API support.

d

c

c

**Parameter Name** MirrorVersionInfoApi **Parent Container** [MirrorGeneral](#page-110-2)

**Type** EcucBooleanParamDef

**Parameter Name** MirrorEcucPartitionRef **Parent Container** [MirrorGeneral](#page-110-2)

**Type** Reference to EcucPartition

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** MirrorStbRef **Parent Container** [MirrorGeneral](#page-110-2)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**[ECUC\_Mirror\_00068] Definition of EcucParamConfContainerDef MirrorMain**

<span id="page-112-1"></span>**Pre-compile time** X All Variants

**Description** Each element of this container defines one instance of Mirror\_MainFunction.

**Link time** –

**Post-build time** –

[MirrorMainFunctionPeriod](#page-112-2) 1 [\[ECUC\\_Mirror\\_00070\]](#page-112-3) [MirrorMainPartitionRef](#page-113-2) 1 [\[ECUC\\_Mirror\\_00069\]](#page-113-3)

<span id="page-112-3"></span>**[ECUC\_Mirror\_00070] Definition of EcucFloatParamDef MirrorMainFunctionPe-**

<span id="page-112-2"></span>**Pre-compile time** X All Variants

**Description** Execution cycle of the respective Mirror\_MainFunction instance in seconds.

**Link time** –

**Post-build time** –

5

113 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

**Parameter Name Multiplicity ECUC ID**

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

<span id="page-112-0"></span>**10.1.3 MirrorMainFunction**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**riod** d

**Container Name** MirrorMainFunction **Parent Container** [MirrorGeneral](#page-110-2)

**Parameter Name** MirrorMainFunctionPeriod **Parent Container** [MirrorMainFunction](#page-112-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** 0.05 **Post-Build Variant Value** false

c

**Function** d

4

<span id="page-113-3"></span>**[ECUC\_Mirror\_00069] Definition of EcucReferenceDef MirrorMainPartitionRef** d

**Description** Reference to EcucPartition, where the according Mirror\_MainFunction instance is

**Link time** –

<span id="page-113-1"></span>**Post-build time** –

**[ECUC\_Mirror\_00008] Definition of EcucParamConfContainerDef MirrorConfig**

**Description** Contains the configuration parameters and sub containers of the Bus Mirroring module.

[MirrorDestNetwork](#page-134-1) 1..\* Destination bus to which frames are sent by the Bus Mirroring module. [MirrorSourceNetwork](#page-114-1) 1..\* Source bus from which frames are received by the Bus Mirroring module.

114 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[MirrorInitialDestNetworkRef](#page-114-2) 1 [\[ECUC\\_Mirror\\_00007\]](#page-114-3)

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

<span id="page-113-0"></span>**10.1.4 MirrorConfigSet**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** MirrorConfigSet

**Parent Container** [Mirror](#page-109-1)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**Parameter Name** MirrorMainPartitionRef **Parent Container** [MirrorMainFunction](#page-112-1)

**Type** Reference to EcucPartition

<span id="page-113-2"></span>assigned to.

c

c

**Set** d

c

<span id="page-114-3"></span>**[ECUC\_Mirror\_00007] Definition of EcucReferenceDef MirrorInitialDestNetwork**

**Description** Reference to the destination bus that is selected after initialization of the Bus Mirroring

<span id="page-114-4"></span>**[ECUC\_Mirror\_00009] Definition of EcucChoiceContainerDef MirrorSourceNet-**

115 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

**Description** Source bus from which frames are received by the Bus Mirroring module.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-114-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Ref** d

c

**work** d

**Parameter Name** MirrorInitialDestNetworkRef

**Type** Reference to [MirrorDestNetwork](#page-134-1)

<span id="page-114-2"></span>module.

**Parent Container** [MirrorConfigSet](#page-113-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-114-0"></span>**10.1.5 MirrorSourceNetwork**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**No Included Parameters**

**Container Choices**

c

**Choice Container Name** MirrorSourceNetwork **Parent Container** [MirrorConfigSet](#page-113-1)

**Container Name Multiplicity Scope / Dependency**

[MirrorSourceNetworkCan](#page-115-1) 0..1 Source bus representing a CAN network. [MirrorSourceNetworkCanFD](#page-116-2) 0..1 Source bus representing a CAN FD network. [MirrorSourceNetworkFlexRay](#page-130-1) 0..1 Source bus representing a FlexRay network. [MirrorSourceNetworkLin](#page-124-1) 0..1 Source bus representing a LIN network.

**Value Configuration Class**

<span id="page-115-0"></span>**10.1.6 MirrorSourceNetworkCan**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**namicFilters** d

[Mapping](#page-122-1)

c

[MirrorSourceCanMaskBasedId](#page-122-1)

tainer [MirrorDestNetworkCan.](#page-135-1)

**Multiplicity** 1

**Range** 0 .. 255 **Default value** 5 **Post-Build Variant Value** false

**Container Name** MirrorSourceNetworkCan **Parent Container** [MirrorSourceNetwork](#page-114-1)

**Description** Source bus representing a CAN network.

**Parameter Name Multiplicity ECUC ID**

[MirrorSourceCanFilter](#page-117-2) 0..255 Pre-configured filter for CAN frames.

[MirrorSourceCanSingleIdMapping](#page-121-1) 0..\* Rule for remapping a single CAN ID.

<span id="page-115-3"></span>[MirrorSourceNetworkLin](#page-124-1)

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** MirrorSourceMaxDynamicFilters

**Type** EcucIntegerParamDef

[MirrorNetworkId](#page-115-2) 1 [\[ECUC\\_Mirror\\_00012\]](#page-136-2) [MirrorSourceMaxDynamicFilters](#page-115-3) 1 [\[ECUC\\_Mirror\\_00013\]](#page-115-4) [MirrorComMNetworkHandleRef](#page-116-1) 1 [\[ECUC\\_Mirror\\_00064\]](#page-137-3)

**NetworkCan** d

**[ECUC\_Mirror\_00010] Definition of EcucParamConfContainerDef MirrorSource**

<span id="page-115-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

0..\* Rule for remapping a set of CAN IDs.

<span id="page-115-2"></span>For parameter table [\[ECUC\\_Mirror\\_00012\]](#page-136-2) [MirrorNetworkId,](#page-136-3) see definition below con-

<span id="page-115-4"></span>**[ECUC\_Mirror\_00013] Definition of EcucIntegerParamDef MirrorSourceMaxDy-**

**Parent Container** [MirrorSourceNetworkCan,](#page-115-1) [MirrorSourceNetworkCanFD,](#page-116-2) [MirrorSourceNetworkFlexRay,](#page-130-1)

**Description** Maximum number of filters that can be dynamically added using Mirror\_AddXxxFilter().

5

116 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

VARIANT-POST-BUILD

4

<span id="page-116-1"></span>For parameter table [\[ECUC\\_Mirror\\_00064\]](#page-137-3) [MirrorComMNetworkHandleRef,](#page-137-2) see defi-

<span id="page-116-5"></span>**[ECUC\_Mirror\_00072] Definition of EcucParamConfContainerDef MirrorSource**

<span id="page-116-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

0..\* Rule for remapping a set of CAN IDs.

<span id="page-116-3"></span>For parameter table [\[ECUC\\_Mirror\\_00012\]](#page-136-2) [MirrorNetworkId,](#page-136-3) see definition below con-

<span id="page-116-4"></span>For parameter table [\[ECUC\\_Mirror\\_00013\]](#page-115-4) [MirrorSourceMaxDynamicFilters,](#page-115-3) see defi-

117 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

**Post-build time** –

**Scope / Dependency** scope: local

nition below container [MirrorDestNetworkCan.](#page-135-1)

**Container Name** MirrorSourceNetworkCanFD **Parent Container** [MirrorSourceNetwork](#page-114-1)

**Description** Source bus representing a CAN FD network.

**Container Name Multiplicity Scope / Dependency**

nition below container [MirrorSourceNetworkCan.](#page-115-1)

**Parameter Name Multiplicity ECUC ID**

[MirrorSourceCanFilter](#page-117-2) 0..255 Pre-configured filter for CAN frames.

[MirrorSourceCanSingleIdMapping](#page-121-1) 0..\* Rule for remapping a single CAN ID.

[MirrorNetworkId](#page-116-3) 1 [\[ECUC\\_Mirror\\_00012\]](#page-136-2) [MirrorSourceMaxDynamicFilters](#page-116-4) 1 [\[ECUC\\_Mirror\\_00013\]](#page-115-4) [MirrorComMNetworkHandleRef](#page-117-4) 1 [\[ECUC\\_Mirror\\_00064\]](#page-137-3)

<span id="page-116-0"></span>**10.1.7 MirrorSourceNetworkCanFD**

**NetworkCanFD** d

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[Mapping](#page-122-1)

c

[MirrorSourceCanMaskBasedId](#page-122-1)

tainer [MirrorDestNetworkCan.](#page-135-1)

c

**Link time** X VARIANT-LINK-TIME,

<span id="page-117-4"></span>For parameter table [\[ECUC\\_Mirror\\_00064\]](#page-137-3) [MirrorComMNetworkHandleRef,](#page-137-2) see defi-

<span id="page-117-5"></span>**[ECUC\_Mirror\_00014] Definition of EcucChoiceContainerDef MirrorSourceCan**

<span id="page-117-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

nition below container [MirrorDestNetworkCan.](#page-135-1)

**Choice Container Name** MirrorSourceCanFilter

<span id="page-117-1"></span>**10.1.9 MirrorSourceCanFilterRange**

**Container Name** MirrorSourceCanFilterRange **Parent Container** [MirrorSourceCanFilter](#page-117-2)

**Description** Pre-configured range filter for CAN frames.

**Description** Pre-configured filter for CAN frames.

**Container Name Multiplicity Scope / Dependency**

[MirrorSourceCanFilterMask](#page-119-1) 0..1 Pre-configured mask based filter for CAN frames. [MirrorSourceCanFilterRange](#page-117-3) 0..1 Pre-configured range filter for CAN frames.

**[ECUC\_Mirror\_00015] Definition of EcucParamConfContainerDef MirrorSource**

118 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-117-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** [MirrorSourceNetworkCan,](#page-115-1) [MirrorSourceNetworkCanFD](#page-116-2)

<span id="page-117-0"></span>**10.1.8 MirrorSourceCanFilter**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**No Included Parameters**

**Container Choices**

**CanFilterRange** d

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

c

**Filter** d

**Included Parameters**

**No Included Containers**

low container [MirrorSourceCanFilterMask.](#page-119-1)

**Parameter Name** MirrorSourceCanFilterLower **Parent Container** [MirrorSourceCanFilterRange](#page-117-3)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** MirrorSourceCanFilterUpper **Parent Container** [MirrorSourceCanFilterRange](#page-117-3)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** Highest CAN ID that is accepted by the filter.

**Value Configuration Class**

**Description** Lowest CAN ID that is accepted by the filter.

c

**Lower** d

c

**Upper** d

**Parameter Name Multiplicity ECUC ID**

[MirrorSourceCanFilterId](#page-118-2) 1 [\[ECUC\\_Mirror\\_00018\]](#page-120-2) [MirrorSourceCanFilterLower](#page-118-0) 1 [\[ECUC\\_Mirror\\_00016\]](#page-118-3) [MirrorSourceCanFilterUpper](#page-118-1) 1 [\[ECUC\\_Mirror\\_00017\]](#page-118-4)

<span id="page-118-2"></span>For parameter table [\[ECUC\\_Mirror\\_00018\]](#page-120-2) [MirrorSourceCanFilterId,](#page-120-3) see definition be-

<span id="page-118-3"></span>**[ECUC\_Mirror\_00016] Definition of EcucIntegerParamDef MirrorSourceCanFilter**

<span id="page-118-4"></span>**[ECUC\_Mirror\_00017] Definition of EcucIntegerParamDef MirrorSourceCanFilter**

5

119 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-118-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-118-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

**[ECUC\_Mirror\_00019] Definition of EcucParamConfContainerDef MirrorSource**

<span id="page-119-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Scope / Dependency** scope: local

<span id="page-119-0"></span>**10.1.10 MirrorSourceCanFilterMask**

**Container Name** MirrorSourceCanFilterMask **Parent Container** [MirrorSourceCanFilter](#page-117-2)

**Parameter Name** MirrorSourceCanFilterCanIdCode **Parent Container** [MirrorSourceCanFilterMask](#page-119-1) **Description** Value to match masked CAN IDs.

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** Pre-configured mask based filter for CAN frames.

**Parameter Name Multiplicity ECUC ID**

[MirrorSourceCanFilterCanIdCode](#page-119-2) 1 [\[ECUC\\_Mirror\\_00020\]](#page-119-3) [MirrorSourceCanFilterCanIdMask](#page-120-1) 1 [\[ECUC\\_Mirror\\_00021\]](#page-120-4) [MirrorSourceCanFilterId](#page-120-3) 1 [\[ECUC\\_Mirror\\_00018\]](#page-120-2)

<span id="page-119-3"></span>**[ECUC\_Mirror\_00020] Definition of EcucIntegerParamDef MirrorSourceCanFilter**

<span id="page-119-2"></span>5

120 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

c

**CanFilterMask** d

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**CanIdCode** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

c

<span id="page-120-1"></span>4

<span id="page-120-4"></span>**[ECUC\_Mirror\_00021] Definition of EcucIntegerParamDef MirrorSourceCanFilter**

<span id="page-120-2"></span>**[ECUC\_Mirror\_00018] Definition of EcucIntegerParamDef MirrorSourceCanFilter**

<span id="page-120-5"></span>**[ECUC\_Mirror\_00022] Definition of EcucParamConfContainerDef MirrorSource**

121 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-120-3"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**CanSingleIdMapping** d

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

<span id="page-120-0"></span>**10.1.11 MirrorSourceCanSingleIdMapping**

**Scope / Dependency** scope: local

**Parameter Name** MirrorSourceCanFilterId

**Parent Container** [MirrorSourceCanFilterMask,](#page-119-1) [MirrorSourceCanFilterRange](#page-117-3)

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** Unique identifier of the pre-configured CAN filter.

**Value Configuration Class**

**Parameter Name** MirrorSourceCanFilterCanIdMask **Parent Container** [MirrorSourceCanFilterMask](#page-119-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** Mask applied to CAN IDs before comparison.

c

c

**Id** d

c

**CanIdMask** d

**Container Name** MirrorSourceCanSingleIdMapping

**Description** Rule for remapping a single CAN ID.

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**gleIdMappingDestCanId** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**gleIdMappingSourceCanId** d

**Multiplicity** 1

**Description** Original CAN ID.

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Value Configuration Class**

c

c

**Parent Container** [MirrorSourceNetworkCan,](#page-115-1) [MirrorSourceNetworkCanFD](#page-116-2)

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** MirrorSourceCanSingleIdMappingDestCanId

**Parameter Name** MirrorSourceCanSingleIdMappingSourceCanId

**Parent Container** [MirrorSourceCanSingleIdMapping](#page-121-1)

**Parent Container** [MirrorSourceCanSingleIdMapping](#page-121-1)

**Description** Mapped CAN ID.

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

[MirrorSourceCanSingleIdMappingDestCanId](#page-121-2) 1 [\[ECUC\\_Mirror\\_00024\]](#page-121-3) [MirrorSourceCanSingleIdMappingSourceCanId](#page-121-0) 1 [\[ECUC\\_Mirror\\_00023\]](#page-121-4)

<span id="page-121-3"></span>**[ECUC\_Mirror\_00024] Definition of EcucIntegerParamDef MirrorSourceCanSin-**

<span id="page-121-4"></span>**[ECUC\_Mirror\_00023] Definition of EcucIntegerParamDef MirrorSourceCanSin-**

<span id="page-121-0"></span>5

122 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-121-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-121-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

<span id="page-122-4"></span>**[ECUC\_Mirror\_00025] Definition of EcucParamConfContainerDef MirrorSource**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-122-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**CanMaskBasedIdMapping** d

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**BasedIdMappingDestBaseId** d

**Multiplicity** 1

c

<span id="page-122-0"></span>**10.1.12 MirrorSourceCanMaskBasedIdMapping**

**Container Name** MirrorSourceCanMaskBasedIdMapping

**Description** Rule for remapping a set of CAN IDs.

**Parent Container** [MirrorSourceNetworkCan,](#page-115-1) [MirrorSourceNetworkCanFD](#page-116-2)

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** MirrorSourceCanMaskBasedIdMappingDestBaseId

**Parent Container** [MirrorSourceCanMaskBasedIdMapping](#page-122-1)

ID.

**Type** EcucIntegerParamDef

[MirrorSourceCanMaskBasedIdMappingDestBaseId](#page-122-2) 1 [\[ECUC\\_Mirror\\_00028\]](#page-122-3) [MirrorSourceCanMaskBasedIdMappingSourceCanIdCode](#page-123-1) 1 [\[ECUC\\_Mirror\\_00026\]](#page-123-2) [MirrorSourceCanMaskBasedIdMappingSourceCanIdMask](#page-123-0) 1 [\[ECUC\\_Mirror\\_00027\]](#page-123-3)

<span id="page-122-3"></span>**[ECUC\_Mirror\_00028] Definition of EcucIntegerParamDef MirrorSourceCanMask**

**Description** Base ID merged with the masked parts of the original CAN ID to form the mapped CAN

<span id="page-122-2"></span>5

123 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

**Value Configuration Class**

c

<span id="page-123-1"></span>4

<span id="page-123-2"></span>**[ECUC\_Mirror\_00026] Definition of EcucIntegerParamDef MirrorSourceCanMask**

<span id="page-123-3"></span>**[ECUC\_Mirror\_00027] Definition of EcucIntegerParamDef MirrorSourceCanMask**

124 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

**Parameter Name** MirrorSourceCanMaskBasedIdMappingSourceCanIdCode

**Parameter Name** MirrorSourceCanMaskBasedIdMappingSourceCanIdMask

**Description** Mask applied to original CAN IDs before comparison.

**Parent Container** [MirrorSourceCanMaskBasedIdMapping](#page-122-1)

**Parent Container** [MirrorSourceCanMaskBasedIdMapping](#page-122-1) **Description** Value to match masked original CAN IDs.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-123-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Range** 0 .. 4294967295

**Scope / Dependency** scope: local

**BasedIdMappingSourceCanIdCode** d

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**BasedIdMappingSourceCanIdMask** d

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Value Configuration Class**

**Value Configuration Class**

c

c

c

<span id="page-124-0"></span>**10.1.13 MirrorSourceNetworkLin**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

tainer [MirrorDestNetworkCan.](#page-135-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Parameter Name** MirrorSourceLinToCanBaseId **Parent Container** [MirrorSourceNetworkLin](#page-124-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

c

**BaseId** d

**Container Name** MirrorSourceNetworkLin **Parent Container** [MirrorSourceNetwork](#page-114-1)

**Description** Source bus representing a LIN network.

**Parameter Name Multiplicity ECUC ID**

[MirrorSourceLinFilter](#page-125-2) 0..255 Pre-configured filter for LIN frames.

**Description** Base ID merged with the LIN frame ID to form the CAN ID.

**Container Name Multiplicity Scope / Dependency**

[MirrorNetworkId](#page-124-3) 1 [\[ECUC\\_Mirror\\_00012\]](#page-136-2) [MirrorSourceLinToCanBaseId](#page-124-2) 1 [\[ECUC\\_Mirror\\_00041\]](#page-124-4) [MirrorSourceMaxDynamicFilters](#page-125-5) 1 [\[ECUC\\_Mirror\\_00013\]](#page-115-4) [MirrorComMNetworkHandleRef](#page-125-3) 1 [\[ECUC\\_Mirror\\_00064\]](#page-137-3)

[MirrorSourceLinToCanIdMapping](#page-129-1) 0..\* Rule for mapping a LIN frame ID to a special CAN ID.

<span id="page-124-3"></span>For parameter table [\[ECUC\\_Mirror\\_00012\]](#page-136-2) [MirrorNetworkId,](#page-136-3) see definition below con-

<span id="page-124-4"></span>**[ECUC\_Mirror\_00041] Definition of EcucIntegerParamDef MirrorSourceLinToCan**

<span id="page-124-2"></span>5

125 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**NetworkLin** d

**[ECUC\_Mirror\_00029] Definition of EcucParamConfContainerDef MirrorSource**

<span id="page-124-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

<span id="page-125-5"></span>For parameter table [\[ECUC\\_Mirror\\_00013\]](#page-115-4) [MirrorSourceMaxDynamicFilters,](#page-115-3) see defi-

<span id="page-125-3"></span>For parameter table [\[ECUC\\_Mirror\\_00064\]](#page-137-3) [MirrorComMNetworkHandleRef,](#page-137-2) see defi-

**[ECUC\_Mirror\_00030] Definition of EcucChoiceContainerDef MirrorSourceLinFil-**

<span id="page-125-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Scope / Dependency** scope: local

<span id="page-125-0"></span>**10.1.14 MirrorSourceLinFilter**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**No Included Parameters**

**Container Choices**

**LinFilterRange** d

c

nition below container [MirrorSourceNetworkCan.](#page-115-1)

nition below container [MirrorDestNetworkCan.](#page-135-1)

**Choice Container Name** MirrorSourceLinFilter **Parent Container** [MirrorSourceNetworkLin](#page-124-1)

<span id="page-125-1"></span>**10.1.15 MirrorSourceLinFilterRange**

**Container Name** MirrorSourceLinFilterRange **Parent Container** [MirrorSourceLinFilter](#page-125-2)

**Description** Pre-configured range filter for LIN frames.

**Description** Pre-configured filter for LIN frames.

**Container Name Multiplicity Scope / Dependency**

[MirrorSourceLinFilterMask](#page-127-1) 0..1 Pre-configured mask based filter for LIN frames. [MirrorSourceLinFilterRange](#page-125-4) 0..1 Pre-configured range filter for LIN frames.

**[ECUC\_Mirror\_00031] Definition of EcucParamConfContainerDef MirrorSource**

<span id="page-125-4"></span>5

126 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

c

**ter** d

4

<span id="page-126-2"></span>For parameter table [\[ECUC\\_Mirror\\_00034\]](#page-127-2) [MirrorSourceLinFilterId,](#page-127-3) see definition be-

<span id="page-126-3"></span>**[ECUC\_Mirror\_00032] Definition of EcucIntegerParamDef MirrorSourceLinFilter**

<span id="page-126-4"></span>**[ECUC\_Mirror\_00033] Definition of EcucIntegerParamDef MirrorSourceLinFilter**

<span id="page-126-1"></span>5

127 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-126-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name Multiplicity ECUC ID**

[MirrorSourceLinFilterId](#page-126-2) 1 [\[ECUC\\_Mirror\\_00034\]](#page-127-2) [MirrorSourceLinFilterLower](#page-126-0) 1 [\[ECUC\\_Mirror\\_00032\]](#page-126-3) [MirrorSourceLinFilterUpper](#page-126-1) 1 [\[ECUC\\_Mirror\\_00033\]](#page-126-4)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

low container [MirrorSourceLinFilterMask.](#page-127-1)

**Parameter Name** MirrorSourceLinFilterLower **Parent Container** [MirrorSourceLinFilterRange](#page-125-4)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 63 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Parameter Name** MirrorSourceLinFilterUpper **Parent Container** [MirrorSourceLinFilterRange](#page-125-4)

**Description** Highest frame ID that is accepted by the filter.

**Description** Lowest frame ID that is accepted by the filter.

c

**Lower** d

c

**Upper** d

4

**[ECUC\_Mirror\_00035] Definition of EcucParamConfContainerDef MirrorSource**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-127-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Type** EcucIntegerParamDef

**Range** 0 .. 63 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-127-0"></span>**10.1.16 MirrorSourceLinFilterMask**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Id** d

**Container Name** MirrorSourceLinFilterMask **Parent Container** [MirrorSourceLinFilter](#page-125-2)

**Parameter Name** MirrorSourceLinFilterId

**Multiplicity** 1

**Description** Pre-configured mask based filter for LIN frames.

**Parameter Name Multiplicity ECUC ID**

**Parent Container** [MirrorSourceLinFilterMask,](#page-127-1) [MirrorSourceLinFilterRange](#page-125-4)

**Description** Unique identifier of the pre-configured LIN filter.

[MirrorSourceLinFilterId](#page-127-3) 1 [\[ECUC\\_Mirror\\_00034\]](#page-127-2) [MirrorSourceLinFilterLinIdCode](#page-128-1) 1 [\[ECUC\\_Mirror\\_00036\]](#page-128-2) [MirrorSourceLinFilterLinIdMask](#page-128-0) 1 [\[ECUC\\_Mirror\\_00037\]](#page-128-3)

<span id="page-127-2"></span>**[ECUC\_Mirror\_00034] Definition of EcucIntegerParamDef MirrorSourceLinFilter**

<span id="page-127-3"></span>5

128 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

**Value Configuration Class**

**LinFilterMask** d

c

4

<span id="page-128-2"></span>**[ECUC\_Mirror\_00036] Definition of EcucIntegerParamDef MirrorSourceLinFilter**

<span id="page-128-3"></span>**[ECUC\_Mirror\_00037] Definition of EcucIntegerParamDef MirrorSourceLinFilter**

129 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-128-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-128-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 63 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 63 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** MirrorSourceLinFilterLinIdCode **Parent Container** [MirrorSourceLinFilterMask](#page-127-1) **Description** Value to match masked frame IDs.

**Parameter Name** MirrorSourceLinFilterLinIdMask **Parent Container** [MirrorSourceLinFilterMask](#page-127-1)

**Type** EcucIntegerParamDef

**Description** Mask applied to frame IDs before comparison.

**Type** EcucIntegerParamDef

**Value Configuration Class**

c

c

c

**LinIdMask** d

**LinIdCode** d

<span id="page-129-0"></span>**10.1.17 MirrorSourceLinToCanIdMapping**

**Container Name** MirrorSourceLinToCanIdMapping

**Description** Rule for mapping a LIN frame ID to a special CAN ID.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** MirrorSourceLinToCanIdMappingCanId **Parent Container** [MirrorSourceLinToCanIdMapping](#page-129-1)

**Description** CAN ID which lies outside of the range mapping.

[MirrorSourceLinToCanIdMappingCanId](#page-129-2) 1 [\[ECUC\\_Mirror\\_00040\]](#page-129-3) [MirrorSourceLinToCanIdMappingLinId](#page-130-3) 1 [\[ECUC\\_Mirror\\_00039\]](#page-130-4)

<span id="page-129-3"></span>**[ECUC\_Mirror\_00040] Definition of EcucIntegerParamDef MirrorSourceLinToCan**

130 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

**Parent Container** [MirrorSourceNetworkLin](#page-124-1)

**LinToCanIdMapping** d

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**IdMappingCanId** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

c

c

**[ECUC\_Mirror\_00038] Definition of EcucParamConfContainerDef MirrorSource**

<span id="page-129-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-129-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-130-4"></span>**[ECUC\_Mirror\_00039] Definition of EcucIntegerParamDef MirrorSourceLinToCan**

**[ECUC\_Mirror\_00042] Definition of EcucParamConfContainerDef MirrorSource**

<span id="page-130-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-130-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** MirrorSourceLinToCanIdMappingLinId **Parent Container** [MirrorSourceLinToCanIdMapping](#page-129-1)

**Type** EcucIntegerParamDef

**Description** Frame ID which is excluded from the range mapping.

**IdMappingLinId** d

**Multiplicity** 1

**Value Configuration Class**

**NetworkFlexRay** d

c

**Range** 0 .. 63 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-130-0"></span>**10.1.18 MirrorSourceNetworkFlexRay**

**Container Name** MirrorSourceNetworkFlexRay

**Description** Source bus representing a FlexRay network.

**Container Name Multiplicity Scope / Dependency**

**Parameter Name Multiplicity ECUC ID**

[MirrorSourceFlexRayFilter](#page-131-1) 0..255 Pre-configured filter for FlexRay frames.

<span id="page-130-2"></span>For parameter table [\[ECUC\\_Mirror\\_00012\]](#page-136-2) [MirrorNetworkId,](#page-136-3) see definition below con-

131 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

[MirrorNetworkId](#page-130-2) 1 [\[ECUC\\_Mirror\\_00012\]](#page-136-2) [MirrorSourceMaxDynamicFilters](#page-131-3) 1 [\[ECUC\\_Mirror\\_00013\]](#page-115-4) [MirrorComMNetworkHandleRef](#page-131-2) 1 [\[ECUC\\_Mirror\\_00064\]](#page-137-3)

**Parent Container** [MirrorSourceNetwork](#page-114-1)

**Post-Build Variant Multiplicity** true

tainer [MirrorDestNetworkCan.](#page-135-1)

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

<span id="page-131-3"></span>For parameter table [\[ECUC\\_Mirror\\_00013\]](#page-115-4) [MirrorSourceMaxDynamicFilters,](#page-115-3) see defi-

<span id="page-131-2"></span>For parameter table [\[ECUC\\_Mirror\\_00064\]](#page-137-3) [MirrorComMNetworkHandleRef,](#page-137-2) see defi-

**[ECUC\_Mirror\_00043] Definition of EcucParamConfContainerDef MirrorSource**

<span id="page-131-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

nition below container [MirrorSourceNetworkCan.](#page-115-1)

nition below container [MirrorDestNetworkCan.](#page-135-1)

**Container Name** MirrorSourceFlexRayFilter **Parent Container** [MirrorSourceNetworkFlexRay](#page-130-1)

**Description** Pre-configured filter for FlexRay frames.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** MirrorSourceFlexRayFilterChannelAssignment

**Range** MIRROR\_FR\_CHANNEL\_A FlexRay channel A only.

**Description** FlexRay channels accepted by the filter.

**Parent Container** [MirrorSourceFlexRayFilter](#page-131-1)

**Type** EcucEnumerationParamDef

[MirrorSourceFlexRayFilterChannelAssignment](#page-131-4) 1 [\[ECUC\\_Mirror\\_00049\]](#page-131-5) [MirrorSourceFlexRayFilterCycleRepetition](#page-132-0) 1 [\[ECUC\\_Mirror\\_00048\]](#page-132-1) [MirrorSourceFlexRayFilterId](#page-132-2) 1 [\[ECUC\\_Mirror\\_00050\]](#page-132-3) [MirrorSourceFlexRayFilterLowerBaseCycle](#page-133-1) 1 [\[ECUC\\_Mirror\\_00046\]](#page-133-3) [MirrorSourceFlexRayFilterLowerSlot](#page-133-0) 1 [\[ECUC\\_Mirror\\_00044\]](#page-133-4) [MirrorSourceFlexRayFilterUpperBaseCycle](#page-133-2) 1 [\[ECUC\\_Mirror\\_00047\]](#page-133-5) [MirrorSourceFlexRayFilterUpperSlot](#page-134-2) 1 [\[ECUC\\_Mirror\\_00045\]](#page-134-3)

<span id="page-131-5"></span>**[ECUC\_Mirror\_00049] Definition of EcucEnumerationParamDef MirrorSourceFlex**

<span id="page-131-4"></span>5

132 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

MIRROR\_FR\_CHANNEL\_AB FlexRay channel A and B.

<span id="page-131-0"></span>**10.1.19 MirrorSourceFlexRayFilter**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**RayFilterChannelAssignment** d

**Multiplicity** 1

c

**FlexRayFilter** d

4

<span id="page-132-1"></span>**[ECUC\_Mirror\_00048] Definition of EcucIntegerParamDef MirrorSourceFlexRay**

<span id="page-132-3"></span>**[ECUC\_Mirror\_00050] Definition of EcucIntegerParamDef MirrorSourceFlexRay**

133 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** MirrorSourceFlexRayFilterCycleRepetition

**Description** Cycle repetition of accepted cycles.

**Parent Container** [MirrorSourceFlexRayFilter](#page-131-1)

**Type** EcucIntegerParamDef

**Value Configuration Class**

**FilterCycleRepetition** d

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 64 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** MirrorSourceFlexRayFilterId **Parent Container** [MirrorSourceFlexRayFilter](#page-131-1)

**Description** Unique identifier of the pre-configured FlexRay filter.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

c

c

c

**FilterId** d

MIRROR\_FR\_CHANNEL\_B FlexRay channel B only.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-132-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-132-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-133-3"></span>**[ECUC\_Mirror\_00046] Definition of EcucIntegerParamDef MirrorSourceFlexRay**

<span id="page-133-4"></span>**[ECUC\_Mirror\_00044] Definition of EcucIntegerParamDef MirrorSourceFlexRay**

<span id="page-133-5"></span>**[ECUC\_Mirror\_00047] Definition of EcucIntegerParamDef MirrorSourceFlexRay**

<span id="page-133-2"></span>5

134 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-133-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-133-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** MirrorSourceFlexRayFilterLowerBaseCycle

**Parameter Name** MirrorSourceFlexRayFilterLowerSlot

**Description** Lowest slot ID that is accepted by the filter.

**Parameter Name** MirrorSourceFlexRayFilterUpperBaseCycle

**Description** Highest base cycle number that is accepted by the filter.

**Parent Container** [MirrorSourceFlexRayFilter](#page-131-1)

**Type** EcucIntegerParamDef

**Parent Container** [MirrorSourceFlexRayFilter](#page-131-1)

**Type** EcucIntegerParamDef

**Description** Lowest base cycle number that is accepted by the filter.

**Parent Container** [MirrorSourceFlexRayFilter](#page-131-1)

**Type** EcucIntegerParamDef

**FilterLowerBaseCycle** d

**Multiplicity** 1

**Value Configuration Class**

**FilterLowerSlot** d

**Multiplicity** 1

**Value Configuration Class**

**FilterUpperBaseCycle** d

**Multiplicity** 1

**Range** 0 .. 63 **Default value** –

**Range** 1 .. 2047 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

c

c

**Range** 0 .. 63 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

4

<span id="page-134-3"></span>**[ECUC\_Mirror\_00045] Definition of EcucIntegerParamDef MirrorSourceFlexRay**

<span id="page-134-4"></span>**[ECUC\_Mirror\_00051] Definition of EcucChoiceContainerDef MirrorDestNetwork**

135 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

**Description** Destination bus to which frames are sent by the Bus Mirroring module.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-134-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-134-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** MirrorSourceFlexRayFilterUpperSlot

**Description** Highest slot ID that is accepted by the filter.

**Parent Container** [MirrorSourceFlexRayFilter](#page-131-1)

**Type** EcucIntegerParamDef

**Value Configuration Class**

**FilterUpperSlot** d

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 2047 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-134-0"></span>**10.1.20 MirrorDestNetwork**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**No Included Parameters**

**Choice Container Name** MirrorDestNetwork **Parent Container** [MirrorConfigSet](#page-113-1)

c

c

d

be configured to either direct (MirrorDestProtocolType == MIRROR\_PT\_NONE) or serialized (MirrorDestProtocolType !=

**Container Choices**

<span id="page-135-0"></span>**10.1.21 MirrorDestNetworkCan**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Container Name** MirrorDestNetworkCan **Parent Container** [MirrorDestNetwork](#page-134-1)

**Description** Destination bus representing a CAN network.

**Container Name Multiplicity Scope / Dependency**

**Parameter Name Multiplicity ECUC ID**

[MirrorDestQueueSize](#page-136-0) 1 [\[ECUC\\_Mirror\\_00054\]](#page-136-4) [MirrorNetworkId](#page-136-3) 1 [\[ECUC\\_Mirror\\_00012\]](#page-136-2) [MirrorStatusCanId](#page-136-1) 0..1 [\[ECUC\\_Mirror\\_00061\]](#page-136-5) [MirrorComMNetworkHandleRef](#page-137-2) 1 [\[ECUC\\_Mirror\\_00064\]](#page-137-3)

[MirrorDestPdu](#page-137-1) 1 I-PDU used for transmission of the mirrored frames on the

136 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

destination bus.

c

**workCan** d

**Container Name Multiplicity Scope / Dependency**

[MirrorDestNetworkCan](#page-135-1) 0..1 Destination bus representing a CAN network.

[MirrorDestNetworkCanXL](#page-141-1) 0..1 Destination bus representing a CAN XL network. [MirrorDestNetworkCdd](#page-144-2) 0..1 Destination bus representing a user defined network. [MirrorDestNetworkFlexRay](#page-142-1) 0..1 Destination bus representing a FlexRay network. [MirrorDestNetworkIp](#page-144-1) 0..1 Destination bus representing an IP network.

[MirrorDestNetworkCanFD](#page-139-1) 0..1 Destination bus representing a CAN FD network. Mirroring can

**[ECUC\_Mirror\_00052] Definition of EcucParamConfContainerDef MirrorDestNet-**

<span id="page-135-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

MIRROR\_PT\_NONE).

VARIANT-POST-BUILD

<span id="page-136-4"></span>**[ECUC\_Mirror\_00054] Definition of EcucIntegerParamDef MirrorDestQueueSize**

**Parent Container** [MirrorDestNetworkCan,](#page-135-1) [MirrorDestNetworkCanFD,](#page-139-1) [MirrorDestNetworkCanXL,](#page-141-1) [Mirror](#page-144-2)

**Description** Number of frames that can be stored in the output queue for the destination bus.

**Post-build time** –

<span id="page-136-2"></span>**[ECUC\_Mirror\_00012] Definition of EcucIntegerParamDef MirrorNetworkId** d

[SourceNetworkLin](#page-124-1)

**Parent Container** [MirrorDestNetworkCan,](#page-135-1) [MirrorDestNetworkCanFD](#page-139-1)

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Parent Container** [MirrorDestNetworkCan,](#page-135-1) [MirrorDestNetworkCanFD,](#page-139-1) [MirrorDestNetworkCanXL,](#page-141-1) [Mirror](#page-144-2)

<span id="page-136-5"></span>**[ECUC\_Mirror\_00061] Definition of EcucIntegerParamDef MirrorStatusCanId** d

5

137 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

state of all active source buses.

<span id="page-136-0"></span>[DestNetworkCdd,](#page-144-2) [MirrorDestNetworkFlexRay,](#page-142-1) [MirrorDestNetworkIp](#page-144-1)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-136-3"></span>[DestNetworkCdd,](#page-144-2) [MirrorDestNetworkFlexRay,](#page-142-1) [MirrorDestNetworkIp,](#page-144-1) [MirrorSource](#page-115-1) [NetworkCan,](#page-115-1) [MirrorSourceNetworkCanFD,](#page-116-2) [MirrorSourceNetworkFlexRay,](#page-130-1) [Mirror](#page-124-1)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-136-1"></span>If configured, a status frame will be sent on the CAN destination bus that contains the

d

c

c

**Parameter Name** MirrorDestQueueSize

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 65535 **Default value** 20 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** MirrorNetworkId

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** MirrorStatusCanId

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Description** CAN ID of the CAN status frame.

**Description** Network ID of the bus.

4

<span id="page-137-3"></span>**[ECUC\_Mirror\_00064] Definition of EcucReferenceDef MirrorComMNetworkHan-**

**Parent Container** [MirrorDestNetworkCan,](#page-135-1) [MirrorDestNetworkCanFD,](#page-139-1) [MirrorDestNetworkCanXL,](#page-141-1) [Mirror](#page-144-2)

<span id="page-137-4"></span>**[ECUC\_Mirror\_00055] Definition of EcucParamConfContainerDef MirrorDestPdu**

**Parent Container** [MirrorDestNetworkCan,](#page-135-1) [MirrorDestNetworkCanFD,](#page-139-1) [MirrorDestNetworkCanXL,](#page-141-1) [Mirror](#page-144-2) [DestNetworkCdd,](#page-144-2) [MirrorDestNetworkIp](#page-144-1) **Description** I-PDU used for transmission of the mirrored frames on the destination bus.

138 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-137-2"></span>[DestNetworkCdd,](#page-144-2) [MirrorDestNetworkFlexRay,](#page-142-1) [MirrorDestNetworkIp,](#page-144-1) [MirrorSource](#page-115-1) [NetworkCan,](#page-115-1) [MirrorSourceNetworkCanFD,](#page-116-2) [MirrorSourceNetworkFlexRay,](#page-130-1) [Mirror](#page-124-1)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-137-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Range** 0 .. 4294967295

**Scope / Dependency** scope: local

**Parameter Name** MirrorComMNetworkHandleRef

[SourceNetworkLin](#page-124-1) **Description** Reference to the ComMChannel that represents the bus.

**Type** Symbolic name reference to ComMChannel

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

<span id="page-137-0"></span>**10.1.22 MirrorDestPdu**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** MirrorDestPdu

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

c

c

d

**dleRef** d

**Included Parameters**

**No Included Containers**

**Parameter Name** MirrorDestPduId

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**TriggerTransmit** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parent Container** [MirrorDestPdu,](#page-137-1) [MirrorDestPduFlexRay](#page-143-2)

**Description** I-PDU identifier used for TxConfirmation from PduR.

withAuto = true

**Parameter Name** MirrorDestPduUsesTriggerTransmit **Parent Container** [MirrorDestPdu,](#page-137-1) [MirrorDestPduFlexRay](#page-143-2) **Description** Switches transmission via TriggerTransmit.

**Type** EcucBooleanParamDef

c

c

c

**Parameter Name Multiplicity ECUC ID**

[MirrorDestPduId](#page-138-1) 1 [\[ECUC\\_Mirror\\_00057\]](#page-138-2) [MirrorDestPduUsesTriggerTransmit](#page-138-0) 1 [\[ECUC\\_Mirror\\_00063\]](#page-138-3) [MirrorDestPduRef](#page-139-2) 1 [\[ECUC\\_Mirror\\_00056\]](#page-139-3)

<span id="page-138-2"></span>**[ECUC\_Mirror\_00057] Definition of EcucIntegerParamDef MirrorDestPduId** d

<span id="page-138-1"></span>**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-138-3"></span>**[ECUC\_Mirror\_00063] Definition of EcucBooleanParamDef MirrorDestPduUses**

<span id="page-138-0"></span>• true: The I-PDU is transmitted using TriggerTransmit.

139 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

• false: The I-PDU is transmitted directly with the Transmit call.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-139-3"></span>**[ECUC\_Mirror\_00056] Definition of EcucReferenceDef MirrorDestPduRef** d

**Post-build time** –

<span id="page-139-4"></span>**[ECUC\_Mirror\_00073] Definition of EcucParamConfContainerDef MirrorDestNet-**

**Description** Destination bus representing a CAN FD network. Mirroring can be configured to either

ProtocolType != MIRROR\_PT\_NONE).

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[MirrorDestProtocolType](#page-140-0) 1 [\[ECUC\\_Mirror\\_00074\]](#page-140-2) [MirrorDestQueueSize](#page-140-3) 1 [\[ECUC\\_Mirror\\_00054\]](#page-136-4) [MirrorDestTransmissionDeadline](#page-140-4) 0..1 [\[ECUC\\_Mirror\\_00059\]](#page-140-5) [MirrorNetworkId](#page-141-2) 1 [\[ECUC\\_Mirror\\_00012\]](#page-136-2) [MirrorStatusCanId](#page-141-3) 0..1 [\[ECUC\\_Mirror\\_00061\]](#page-136-5) [MirrorComMNetworkHandleRef](#page-141-4) 1 [\[ECUC\\_Mirror\\_00064\]](#page-137-3)

[MirrorDestPdu](#page-137-1) 1 I-PDU used for transmission of the mirrored frames on the

140 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

destination bus.

<span id="page-139-1"></span>direct (MirrorDestProtocolType == MIRROR\_PT\_NONE) or serialized (MirrorDest

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-139-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Parameter Name** MirrorDestPduRef

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-139-0"></span>**10.1.23 MirrorDestNetworkCanFD**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Container Name** MirrorDestNetworkCanFD **Parent Container** [MirrorDestNetwork](#page-134-1)

**Multiplicity** 1

**Value Configuration Class**

**workCanFD** d

c

**Post-Build Variant Value** false

**Parent Container** [MirrorDestPdu,](#page-137-1) [MirrorDestPduFlexRay](#page-143-2)

**Description** Reference to the Pdu object representing the I-PDU.

<span id="page-140-2"></span>**[ECUC\_Mirror\_00074] Definition of EcucEnumerationParamDef MirrorDestProto-**

**Description** Protocol type to use for the transmission on the destination bus. If set to MIRROR\_PT\_

<span id="page-140-3"></span>For parameter table [\[ECUC\\_Mirror\\_00054\]](#page-136-4) [MirrorDestQueueSize,](#page-136-0) see definition below

<span id="page-140-5"></span>**[ECUC\_Mirror\_00059] Definition of EcucFloatParamDef MirrorDestTransmission**

**Parent Container** [MirrorDestNetworkCanFD,](#page-139-1) [MirrorDestNetworkCanXL,](#page-141-1) [MirrorDestNetworkCdd,](#page-144-2) [Mirror](#page-142-1) [DestNetworkFlexRay,](#page-142-1) [MirrorDestNetworkIp](#page-144-1) **Description** Time in seconds after which the collection of source frames into the destination frame stopped and the frame is sent at the latest.

are serialized according to the chosen protocol

<span id="page-140-0"></span>NONE, source frames are mirrored as single frames to the destination. Otherwise, they

<span id="page-140-1"></span>MIRROR\_PT\_NONE Source Frames are mirrored as single frames to the destination.

MIRROR\_PT\_VERSION\_1 Source frames are serialized and collected into destination frames.

<span id="page-140-4"></span>If omitted, destination frames are only sent when full or when the time stamp overflows

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

141 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**colType** d

**Range**

c

**Parameter Name** MirrorDestProtocolType **Parent Container** [MirrorDestNetworkCanFD](#page-139-1)

**Type** EcucEnumerationParamDef

**Default value** [MIRROR\\_PT\\_NONE](#page-140-1)

**Multiplicity** 1

**Post-Build Variant Value** true

container [MirrorDestNetworkCan.](#page-135-1)

**Multiplicity** 0..1

**Default value** 0.1 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucFloatParamDef **Range** [0.001 .. 0.655]

**Parameter Name** MirrorDestTransmissionDeadline

after 655.35ms.

**Value Configuration Class**

**Scope / Dependency**

**Deadline** d

4

(MirrorDestProtocolType != MIRROR\_PT\_NONE).

<span id="page-141-2"></span>For parameter table [\[ECUC\\_Mirror\\_00012\]](#page-136-2) [MirrorNetworkId,](#page-136-3) see definition below con-

<span id="page-141-3"></span>For parameter table [\[ECUC\\_Mirror\\_00061\]](#page-136-5) [MirrorStatusCanId,](#page-136-1) see definition below

<span id="page-141-4"></span>For parameter table [\[ECUC\\_Mirror\\_00064\]](#page-137-3) [MirrorComMNetworkHandleRef,](#page-137-2) see defi-

**[ECUC\_Mirror\_00071] Definition of EcucParamConfContainerDef MirrorDestNet-**

<span id="page-141-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: For MirrorDestNetworkCanFD, this parameter is only relevant when

**Scope / Dependency** scope: local

tainer [MirrorDestNetworkCan.](#page-135-1)

container [MirrorDestNetworkCan.](#page-135-1)

<span id="page-141-0"></span>**10.1.24 MirrorDestNetworkCanXL**

**Post-Build Variant Multiplicity** true

container [MirrorDestNetworkCan.](#page-135-1)

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**workCanXL** d

nition below container [MirrorDestNetworkCan.](#page-135-1)

**Container Name** MirrorDestNetworkCanXL **Parent Container** [MirrorDestNetwork](#page-134-1)

**Description** Destination bus representing a CAN XL network.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[MirrorDestQueueSize](#page-141-5) 1 [\[ECUC\\_Mirror\\_00054\]](#page-136-4) [MirrorDestTransmissionDeadline](#page-142-2) 0..1 [\[ECUC\\_Mirror\\_00059\]](#page-140-5) [MirrorNetworkId](#page-142-3) 1 [\[ECUC\\_Mirror\\_00012\]](#page-136-2) [MirrorComMNetworkHandleRef](#page-142-4) 1 [\[ECUC\\_Mirror\\_00064\]](#page-137-3)

[MirrorDestPdu](#page-137-1) 1 I-PDU used for transmission of the mirrored frames on the

<span id="page-141-5"></span>For parameter table [\[ECUC\\_Mirror\\_00054\]](#page-136-4) [MirrorDestQueueSize,](#page-136-0) see definition below

142 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

destination bus.

c

<span id="page-142-2"></span>For parameter table [\[ECUC\\_Mirror\\_00059\]](#page-140-5) [MirrorDestTransmissionDeadline,](#page-140-4) see defi-

<span id="page-142-3"></span>For parameter table [\[ECUC\\_Mirror\\_00012\]](#page-136-2) [MirrorNetworkId,](#page-136-3) see definition below con-

<span id="page-142-4"></span>For parameter table [\[ECUC\\_Mirror\\_00064\]](#page-137-3) [MirrorComMNetworkHandleRef,](#page-137-2) see defi-

**[ECUC\_Mirror\_00058] Definition of EcucParamConfContainerDef MirrorDestNet-**

<span id="page-142-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

destination bus. For FlexRay, an arbitrary number of I-PDUs can

nition below container [MirrorDestNetworkCanFD.](#page-139-1)

nition below container [MirrorDestNetworkCan.](#page-135-1)

**Container Name** MirrorDestNetworkFlexRay **Parent Container** [MirrorDestNetwork](#page-134-1)

**Description** Destination bus representing a FlexRay network.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[MirrorDestQueueSize](#page-142-5) 1 [\[ECUC\\_Mirror\\_00054\]](#page-136-4) [MirrorDestTransmissionDeadline](#page-142-6) 0..1 [\[ECUC\\_Mirror\\_00059\]](#page-140-5) [MirrorNetworkId](#page-142-7) 1 [\[ECUC\\_Mirror\\_00012\]](#page-136-2) [MirrorComMNetworkHandleRef](#page-143-3) 1 [\[ECUC\\_Mirror\\_00064\]](#page-137-3)

[MirrorDestPduFlexRay](#page-143-2) 1..\* I-PDU used for transmission of the mirrored frames on the

<span id="page-142-5"></span>For parameter table [\[ECUC\\_Mirror\\_00054\]](#page-136-4) [MirrorDestQueueSize,](#page-136-0) see definition below

<span id="page-142-6"></span>For parameter table [\[ECUC\\_Mirror\\_00059\]](#page-140-5) [MirrorDestTransmissionDeadline,](#page-140-4) see defi-

<span id="page-142-7"></span>For parameter table [\[ECUC\\_Mirror\\_00012\]](#page-136-2) [MirrorNetworkId,](#page-136-3) see definition below con-

143 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

be configured.

<span id="page-142-0"></span>**10.1.25 MirrorDestNetworkFlexRay**

tainer [MirrorDestNetworkCan.](#page-135-1)

**Post-Build Variant Multiplicity** true

container [MirrorDestNetworkCan.](#page-135-1)

tainer [MirrorDestNetworkCan.](#page-135-1)

nition below container [MirrorDestNetworkCanFD.](#page-139-1)

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**workFlexRay** d

<span id="page-143-3"></span>For parameter table [\[ECUC\\_Mirror\\_00064\]](#page-137-3) [MirrorComMNetworkHandleRef,](#page-137-2) see defi-

**[ECUC\_Mirror\_00066] Definition of EcucParamConfContainerDef MirrorDestPdu**

**Description** I-PDU used for transmission of the mirrored frames on the destination bus. For Flex Ray, an arbitrary number of I-PDUs can be configured.

**Parameter Name Multiplicity ECUC ID**

[MirrorDestPduId](#page-143-4) 1 [\[ECUC\\_Mirror\\_00057\]](#page-138-2) [MirrorDestPduUsesTriggerTransmit](#page-143-5) 1 [\[ECUC\\_Mirror\\_00063\]](#page-138-3) [MirrorDestPduRef](#page-143-6) 1 [\[ECUC\\_Mirror\\_00056\]](#page-139-3)

<span id="page-143-4"></span>For parameter table [\[ECUC\\_Mirror\\_00057\]](#page-138-2) [MirrorDestPduId,](#page-138-1) see definition below con-

<span id="page-143-5"></span>For parameter table [\[ECUC\\_Mirror\\_00063\]](#page-138-3) [MirrorDestPduUsesTriggerTransmit,](#page-138-0) see

<span id="page-143-6"></span>For parameter table [\[ECUC\\_Mirror\\_00056\]](#page-139-3) [MirrorDestPduRef,](#page-139-2) see definition below

**[ECUC\_Mirror\_00060] Definition of EcucParamConfContainerDef MirrorDestNet-**

144 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-143-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

nition below container [MirrorDestNetworkCan.](#page-135-1)

**Container Name** MirrorDestPduFlexRay **Parent Container** [MirrorDestNetworkFlexRay](#page-142-1)

<span id="page-143-0"></span>**10.1.26 MirrorDestPduFlexRay**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

tainer [MirrorDestPdu.](#page-137-1)

container [MirrorDestPdu.](#page-137-1)

**workIp** d

<span id="page-143-1"></span>**10.1.27 MirrorDestNetworkIp**

definition below container [MirrorDestPdu.](#page-137-1)

c

**FlexRay** d

**Container Name** MirrorDestNetworkIp **Parent Container** [MirrorDestNetwork](#page-134-1)

**Post-Build Variant Multiplicity** true

container [MirrorDestNetworkCan.](#page-135-1)

tainer [MirrorDestNetworkCan.](#page-135-1)

<span id="page-144-0"></span>**10.1.28 MirrorDestNetworkCdd**

**Post-Build Variant Multiplicity** true

**workCdd** d

nition below container [MirrorDestNetworkCanFD.](#page-139-1)

nition below container [MirrorDestNetworkCan.](#page-135-1)

**Container Name** MirrorDestNetworkCdd **Parent Container** [MirrorDestNetwork](#page-134-1)

**Description** Destination bus representing a user defined network.

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Description** Destination bus representing an IP network.

**Container Name Multiplicity Scope / Dependency**

**Parameter Name Multiplicity ECUC ID**

[MirrorDestQueueSize](#page-144-4) 1 [\[ECUC\\_Mirror\\_00054\]](#page-136-4) [MirrorDestTransmissionDeadline](#page-144-3) 0..1 [\[ECUC\\_Mirror\\_00059\]](#page-140-5) [MirrorNetworkId](#page-144-5) 1 [\[ECUC\\_Mirror\\_00012\]](#page-136-2) [MirrorComMNetworkHandleRef](#page-144-6) 1 [\[ECUC\\_Mirror\\_00064\]](#page-137-3)

[MirrorDestPdu](#page-137-1) 1 I-PDU used for transmission of the mirrored frames on the

<span id="page-144-4"></span>For parameter table [\[ECUC\\_Mirror\\_00054\]](#page-136-4) [MirrorDestQueueSize,](#page-136-0) see definition below

<span id="page-144-3"></span>For parameter table [\[ECUC\\_Mirror\\_00059\]](#page-140-5) [MirrorDestTransmissionDeadline,](#page-140-4) see defi-

<span id="page-144-5"></span>For parameter table [\[ECUC\\_Mirror\\_00012\]](#page-136-2) [MirrorNetworkId,](#page-136-3) see definition below con-

<span id="page-144-6"></span>For parameter table [\[ECUC\\_Mirror\\_00064\]](#page-137-3) [MirrorComMNetworkHandleRef,](#page-137-2) see defi-

**[ECUC\_Mirror\_00062] Definition of EcucParamConfContainerDef MirrorDestNet-**

<span id="page-144-2"></span>5

145 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

destination bus.

<span id="page-144-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[MirrorDestQueueSize](#page-145-3) 1 [\[ECUC\\_Mirror\\_00054\]](#page-136-4) [MirrorDestTransmissionDeadline](#page-145-4) 0..1 [\[ECUC\\_Mirror\\_00059\]](#page-140-5) [MirrorNetworkId](#page-145-5) 1 [\[ECUC\\_Mirror\\_00012\]](#page-136-2) [MirrorComMNetworkHandleRef](#page-145-6) 1 [\[ECUC\\_Mirror\\_00064\]](#page-137-3)

[MirrorDestPdu](#page-137-1) 1 I-PDU used for transmission of the mirrored frames on the

<span id="page-145-3"></span>For parameter table [\[ECUC\\_Mirror\\_00054\]](#page-136-4) [MirrorDestQueueSize,](#page-136-0) see definition below

<span id="page-145-4"></span>For parameter table [\[ECUC\\_Mirror\\_00059\]](#page-140-5) [MirrorDestTransmissionDeadline,](#page-140-4) see defi-

<span id="page-145-5"></span>For parameter table [\[ECUC\\_Mirror\\_00012\]](#page-136-2) [MirrorNetworkId,](#page-136-3) see definition below con-

<span id="page-145-6"></span>For parameter table [\[ECUC\\_Mirror\\_00064\]](#page-137-3) [MirrorComMNetworkHandleRef,](#page-137-2) see defi-

This section lists configuration constraints for the the [MirrorDestPdu](#page-137-1)s of the sup-

<span id="page-145-2"></span>**[SWS\_Mirror\_CONSTR\_00001]** dThe [MirrorDestPdu](#page-137-1) of a [MirrorDestNetwork-](#page-135-1)[Can](#page-135-1) or a direct [MirrorDestNetworkCanFD](#page-139-1) ([MirrorDestProtocolType](#page-140-0) == [MIR-](#page-140-1)[ROR\\_PT\\_NONE](#page-140-1)) requires a MetaDataItem of MetaDataItemType CAN\_ID\_32. The

146 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

CanIfTxPduCanIdMask of the corresponding CanIfTxPduCfg shall be 0.c

destination bus.

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

container [MirrorDestNetworkCan.](#page-135-1)

tainer [MirrorDestNetworkCan.](#page-135-1)

ported destination buses.

nition below container [MirrorDestNetworkCanFD.](#page-139-1)

nition below container [MirrorDestNetworkCan.](#page-135-1)

<span id="page-145-0"></span>**10.2 Configuration Constraints**

<span id="page-145-1"></span>**10.2.1 CAN / CAN FD Destination Bus**

c

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

This way, the Bus Mirroring module can transmit CAN (FD) destination frames with any

<span id="page-146-2"></span>**[SWS\_Mirror\_CONSTR\_00002]** dThe CanFdPaddingValue that is used to transmit the PDU referenced by [MirrorDestPduRef](#page-139-2) for a CAN FD destination bus shall be set to 0 to ensure that the [NetworkStateAvailable](#page-43-8) of a CAN status item is 0 if the status item has not been written by the Bus Mirroring module but lies in a padded

To avoid padding, the [MirrorDestPdu](#page-137-1) used for a FlexRay destination bus shall be

<span id="page-146-3"></span>**[SWS\_Mirror\_CONSTR\_00004]** dFrIfAllowDynamicLSduLength shall be set to true for all FrIfFrameStructures that contain FrIfTxPdus referenced by a [Mir-](#page-137-1)

According to [SWS\_FrIf\_05244], a FlexRay PDU with dynamic length must be placed

In principal, when a serialized frame is received by an ECU that features Bus Mirroring, it would be nice to merge it into the stream of serialized messages created by the Bus Mirroring module. But as declared [Section](#page-12-1) [4.1,](#page-12-1) this would mean that the Bus Mirroring module would have to first de-serialize the received message and then re-serialize the elements of the message, which would be quite complicated and expensive regarding run-time, and it would require an extended configuration because the mirroring could not discern serialized frames from other frames that accidentally could be interpreted

Note that this scenario can only happen on a FlexRay source bus, because IP/Ethernet

If a [MirrorSourceFlexRayFilter](#page-131-1) accepts the serialized frames, they will therefore be packed as a single frame into the serialized destination frame, resulting in a nested serialization. To avoid such a nested serialization, it should be avoided that serialized frames are accepted by the Bus Mirroring module by setting the FlexRay frame filters

147 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

and proprietary networks cannot be configured as source buses.

at the end of a FlexRay frame, or must be the only PDU within the frame.

CAN ID.

region of the status frame.c

placed on dynamic frames.

as serialized frames.

accordingly.

<span id="page-146-0"></span>**10.2.2 FlexRay Destination Bus**

[rorDestPdu](#page-137-1) of a [MirrorDestNetworkFlexRay](#page-142-1).c

<span id="page-146-1"></span>**10.2.3 Mirroring of Serialized Frames**

<span id="page-147-1"></span>**[SWS\_Mirror\_CONSTR\_00003]** dThe configured [MirrorSourceFlexRayFilter](#page-131-1)s shall be configured such that they do not include serialized frames transmitted on the

Instead, a direct routing of the serialized frame should be configured using PduR, resulting in additional PDUs which could carry serialized frames on the destination bus.

For details, refer to the Section 10.3 "Published Information" in [\[2,](#page-11-4) SWS BSW General].

148 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

source bus.c

<span id="page-147-0"></span>**10.3 Published Information**

<span id="page-148-0"></span>**A Not Applicable Requirements**

dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_Mirror\_00002, SRS\_Mirror\_00003, SRS\_Mirror\_00004, SRS\_Mir-

00472, SRS\_BSW\_00490, SRS\_BSW\_00492

149 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

ror\_00014, SRS\_Mirror\_00016, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00375, SRS\_BSW\_00383, SRS\_BSW\_00384, SRS\_BSW\_- 00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00395, SRS\_BSW\_- 00396, SRS\_BSW\_00399, SRS\_BSW\_00403, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00419, SRS\_BSW\_00422, SRS\_BSW\_- 00425, SRS\_BSW\_00432, SRS\_BSW\_00458, SRS\_BSW\_00466, SRS\_BSW\_00469, SRS\_BSW\_00470, SRS\_BSW\_00471, SRS\_BSW\_-

<span id="page-148-1"></span>**[SWS\_Mirror\_NA]**

<span id="page-149-0"></span>**B Change History of AUTOSAR Traceable Items**

[\[ECUC\\_Mirror\\_00072\]](#page-116-5) [\[ECUC\\_Mirror\\_00073\]](#page-139-4) [\[ECUC\\_Mirror\\_00074\]](#page-140-2)

links in the document.

[00147\]](#page-15-0) [\[SWS\\_Mirror\\_00170\]](#page-44-6)

none

none

none

**TOSAR Release R24-11**

<span id="page-149-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-149-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-149-4"></span>**B.1.3 Deleted Specification Items in R24-11**

<span id="page-149-5"></span>**B.1.4 Added Constraints in R24-11**

<span id="page-149-6"></span>**B.1.5 Changed Constraints in R24-11**

<span id="page-149-7"></span>**B.1.6 Deleted Constraints in R24-11**

[\[SWS\\_Mirror\\_CONSTR\\_00001\]](#page-145-2)

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-149-1"></span>**B.1 Traceable Item History of this Document According to AU-**

[\[ECUC\\_Mirror\\_00009\]](#page-114-4) [\[ECUC\\_Mirror\\_00012\]](#page-136-2) [\[ECUC\\_Mirror\\_00013\]](#page-115-4) [\[ECUC\\_Mirror\\_-](#page-117-5) [00014\]](#page-117-5) [\[ECUC\\_Mirror\\_00022\]](#page-120-5) [\[ECUC\\_Mirror\\_00025\]](#page-122-4) [\[ECUC\\_Mirror\\_00051\]](#page-134-4) [\[ECUC\\_-](#page-136-4) [Mirror\\_00054\]](#page-136-4) [\[ECUC\\_Mirror\\_00055\]](#page-137-4) [\[ECUC\\_Mirror\\_00059\]](#page-140-5) [\[ECUC\\_Mirror\\_00061\]](#page-136-5) [\[ECUC\\_Mirror\\_00064\]](#page-137-3) [\[SWS\\_Mirror\\_00043\]](#page-33-3) [\[SWS\\_Mirror\\_00052\]](#page-37-1) [\[SWS\\_Mirror\\_-](#page-15-0)

150 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-150-0"></span>**B.2 Traceable Item History of this Document According to AU-**

<span id="page-150-7"></span>**B.3 Traceable Item History of this Document According to AU-**

151 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

**TOSAR Release R23-11**

[\[SWS\\_Mirror\\_00170\]](#page-44-6)

none

none

none

none

[\[SWS\\_Mirror\\_NA\]](#page-148-1)

<span id="page-150-1"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-150-2"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-150-3"></span>**B.2.3 Deleted Specification Items in R23-11**

<span id="page-150-4"></span>**B.2.4 Added Constraints in R23-11**

<span id="page-150-5"></span>**B.2.5 Changed Constraints in R23-11**

<span id="page-150-6"></span>**B.2.6 Deleted Constraints in R23-11**

**TOSAR Release R22-11**

<span id="page-150-8"></span>**B.3.1 Added Specification Items in R22-11**

[\[SWS\\_Mirror\\_00061\]](#page-41-2) [\[SWS\\_Mirror\\_00074\]](#page-44-5) [\[SWS\\_Mirror\\_01000\]](#page-84-5)

<span id="page-151-0"></span>**B.3.2 Changed Specification Items in R22-11**

[01000\]](#page-84-5) [\[SWS\\_Mirror\\_01033\]](#page-85-2) [\[SWS\\_Mirror\\_01100\]](#page-64-5)

<span id="page-151-1"></span>**B.3.3 Deleted Specification Items in R22-11**

**TOSAR Release R21-11**

<span id="page-151-3"></span>**B.4.1 Added Specification Items in R21-11**

<span id="page-151-4"></span>**B.4.2 Changed Specification Items in R21-11**

<span id="page-151-5"></span>**B.4.3 Deleted Specification Items in R21-11**

**TOSAR Release R20-11**

<span id="page-151-7"></span>**B.5.1 Added Specification Items in R20-11**

<span id="page-151-8"></span>**B.5.2 Changed Specification Items in R20-11**

[00115\]](#page-55-3) [\[SWS\\_Mirror\\_00116\]](#page-55-4) [\[SWS\\_Mirror\\_00118\]](#page-56-5)

none

none

none

none

none

[\[SWS\\_Mirror\\_00043\]](#page-33-3) [\[SWS\\_Mirror\\_00052\]](#page-37-1) [\[SWS\\_Mirror\\_00147\]](#page-15-0) [\[SWS\\_Mirror\\_-](#page-84-5)

<span id="page-151-2"></span>**B.4 Traceable Item History of this Document According to AU-**

<span id="page-151-6"></span>**B.5 Traceable Item History of this Document According to AU-**

[\[SWS\\_Mirror\\_00022\]](#page-26-2) [\[SWS\\_Mirror\\_00030\]](#page-28-4) [\[SWS\\_Mirror\\_00114\]](#page-55-2) [\[SWS\\_Mirror\\_-](#page-55-3)

152 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

<span id="page-152-0"></span>**B.5.3 Deleted Specification Items in R20-11**

**TOSAR Release R19-11**

<span id="page-152-2"></span>**B.6.1 Added Specification Items in R19-11**

<span id="page-152-3"></span>**B.6.2 Changed Specification Items in R19-11**

[\[SWS\\_Mirror\\_00149\]](#page-61-6) [\[SWS\\_Mirror\\_00159\]](#page-53-5)

**TOSAR Release 4.4.0**

<span id="page-152-6"></span>**B.7.1 Added Specification Items in 4.4.0**

<span id="page-152-4"></span>**B.6.3 Deleted Specification Items in R19-11**

<span id="page-152-1"></span>**B.6 Traceable Item History of this Document According to AU-**

[\[SWS\\_Mirror\\_00166\]](#page-24-3) [\[SWS\\_Mirror\\_00167\]](#page-25-1) [\[SWS\\_Mirror\\_00168\]](#page-28-2) [\[SWS\\_Mirror\\_-](#page-30-2)

[\[SWS\\_Mirror\\_00047\]](#page-35-1) [\[SWS\\_Mirror\\_00097\]](#page-51-1) [\[SWS\\_Mirror\\_00098\]](#page-51-2) [\[SWS\\_Mirror\\_-](#page-51-3) [00099\]](#page-51-3) [\[SWS\\_Mirror\\_00100\]](#page-51-4) [\[SWS\\_Mirror\\_00101\]](#page-51-5) [\[SWS\\_Mirror\\_00102\]](#page-51-6) [\[SWS\\_-](#page-52-1) [Mirror\\_00103\]](#page-52-1) [\[SWS\\_Mirror\\_00104\]](#page-52-2) [\[SWS\\_Mirror\\_00105\]](#page-52-3) [\[SWS\\_Mirror\\_00106\]](#page-52-4) [\[SWS\\_Mirror\\_00107\]](#page-53-1) [\[SWS\\_Mirror\\_00108\]](#page-53-2) [\[SWS\\_Mirror\\_00124\]](#page-58-3) [\[SWS\\_Mirror\\_-](#page-59-4) [00127\]](#page-59-4) [\[SWS\\_Mirror\\_00128\]](#page-60-2) [\[SWS\\_Mirror\\_00129\]](#page-60-3) [\[SWS\\_Mirror\\_00131\]](#page-61-3) [\[SWS\\_-](#page-61-5) [Mirror\\_00133\]](#page-61-5) [\[SWS\\_Mirror\\_00134\]](#page-62-4) [\[SWS\\_Mirror\\_00135\]](#page-62-5) [\[SWS\\_Mirror\\_00136\]](#page-62-6)

<span id="page-152-5"></span>**B.7 Traceable Item History of this Document According to AU-**

[\[SWS\\_Mirror\\_00001\]](#page-19-2) [\[SWS\\_Mirror\\_00002\]](#page-20-3) [\[SWS\\_Mirror\\_00003\]](#page-20-2) [\[SWS\\_Mirror\\_-](#page-21-2) [00004\]](#page-21-2) [\[SWS\\_Mirror\\_00005\]](#page-21-3) [\[SWS\\_Mirror\\_00006\]](#page-21-4) [\[SWS\\_Mirror\\_00007\]](#page-63-4) [\[SWS\\_-](#page-63-5) [Mirror\\_00008\]](#page-63-5) [\[SWS\\_Mirror\\_00009\]](#page-22-1) [\[SWS\\_Mirror\\_00011\]](#page-22-5) [\[SWS\\_Mirror\\_00012\]](#page-22-2) [\[SWS\\_Mirror\\_00013\]](#page-21-5) [\[SWS\\_Mirror\\_00014\]](#page-22-3) [\[SWS\\_Mirror\\_00015\]](#page-22-4) [\[SWS\\_Mirror\\_-](#page-23-1) [00016\]](#page-23-1) [\[SWS\\_Mirror\\_00017\]](#page-23-2) [\[SWS\\_Mirror\\_00018\]](#page-23-3) [\[SWS\\_Mirror\\_00019\]](#page-24-4) [\[SWS\\_-](#page-25-3) [Mirror\\_00020\]](#page-25-3) [\[SWS\\_Mirror\\_00021\]](#page-25-2) [\[SWS\\_Mirror\\_00022\]](#page-26-2) [\[SWS\\_Mirror\\_00023\]](#page-26-3) [\[SWS\\_Mirror\\_00024\]](#page-26-4) [\[SWS\\_Mirror\\_00025\]](#page-26-5) [\[SWS\\_Mirror\\_00026\]](#page-26-6) [\[SWS\\_Mirror\\_-](#page-27-2) [00027\]](#page-27-2) [\[SWS\\_Mirror\\_00028\]](#page-27-3) [\[SWS\\_Mirror\\_00029\]](#page-28-3) [\[SWS\\_Mirror\\_00030\]](#page-28-4) [\[SWS\\_-](#page-28-5) [Mirror\\_00031\]](#page-28-5) [\[SWS\\_Mirror\\_00032\]](#page-29-2) [\[SWS\\_Mirror\\_00033\]](#page-29-3) [\[SWS\\_Mirror\\_00034\]](#page-29-4)

153 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

none

[00169\]](#page-30-2)

none

[\[SWS\\_Mirror\\_00035\]](#page-29-5) [\[SWS\\_Mirror\\_00036\]](#page-30-3) [\[SWS\\_Mirror\\_00037\]](#page-30-4) [\[SWS\\_Mirror\\_-](#page-31-1) [00038\]](#page-31-1) [\[SWS\\_Mirror\\_00039\]](#page-31-2) [\[SWS\\_Mirror\\_00040\]](#page-31-3) [\[SWS\\_Mirror\\_00041\]](#page-32-1) [\[SWS\\_-](#page-32-2) [Mirror\\_00042\]](#page-32-2) [\[SWS\\_Mirror\\_00043\]](#page-33-3) [\[SWS\\_Mirror\\_00044\]](#page-34-0) [\[SWS\\_Mirror\\_00045\]](#page-34-1) [\[SWS\\_Mirror\\_00046\]](#page-34-2) [\[SWS\\_Mirror\\_00047\]](#page-35-1) [\[SWS\\_Mirror\\_00048\]](#page-35-2) [\[SWS\\_Mirror\\_-](#page-36-2) [00049\]](#page-36-2) [\[SWS\\_Mirror\\_00050\]](#page-36-3) [\[SWS\\_Mirror\\_00051\]](#page-36-4) [\[SWS\\_Mirror\\_00052\]](#page-37-1) [\[SWS\\_-](#page-37-2) [Mirror\\_00053\]](#page-37-2) [\[SWS\\_Mirror\\_00054\]](#page-38-3) [\[SWS\\_Mirror\\_00055\]](#page-39-2) [\[SWS\\_Mirror\\_00056\]](#page-39-3) [\[SWS\\_Mirror\\_00057\]](#page-40-2) [\[SWS\\_Mirror\\_00058\]](#page-40-3) [\[SWS\\_Mirror\\_00059\]](#page-40-4) [\[SWS\\_Mirror\\_-](#page-40-5) [00060\]](#page-40-5) [\[SWS\\_Mirror\\_00061\]](#page-41-2) [\[SWS\\_Mirror\\_00062\]](#page-41-3) [\[SWS\\_Mirror\\_00063\]](#page-41-4) [\[SWS\\_-](#page-42-2) [Mirror\\_00064\]](#page-42-2) [\[SWS\\_Mirror\\_00065\]](#page-42-3) [\[SWS\\_Mirror\\_00066\]](#page-43-2) [\[SWS\\_Mirror\\_00067\]](#page-43-3) [\[SWS\\_Mirror\\_00068\]](#page-43-4) [\[SWS\\_Mirror\\_00069\]](#page-43-5) [\[SWS\\_Mirror\\_00070\]](#page-43-6) [\[SWS\\_Mirror\\_-](#page-44-2) [00071\]](#page-44-2) [\[SWS\\_Mirror\\_00072\]](#page-44-3) [\[SWS\\_Mirror\\_00073\]](#page-44-4) [\[SWS\\_Mirror\\_00074\]](#page-44-5) [\[SWS\\_-](#page-45-2) [Mirror\\_00075\]](#page-45-2) [\[SWS\\_Mirror\\_00076\]](#page-45-3) [\[SWS\\_Mirror\\_00077\]](#page-45-4) [\[SWS\\_Mirror\\_00078\]](#page-45-5) [\[SWS\\_Mirror\\_00079\]](#page-45-6) [\[SWS\\_Mirror\\_00080\]](#page-46-1) [\[SWS\\_Mirror\\_00081\]](#page-46-2) [\[SWS\\_Mirror\\_-](#page-46-3) [00082\]](#page-46-3) [\[SWS\\_Mirror\\_00083\]](#page-47-1) [\[SWS\\_Mirror\\_00084\]](#page-47-2) [\[SWS\\_Mirror\\_00085\]](#page-47-3) [\[SWS\\_-](#page-47-4) [Mirror\\_00086\]](#page-47-4) [\[SWS\\_Mirror\\_00087\]](#page-48-1) [\[SWS\\_Mirror\\_00088\]](#page-48-2) [\[SWS\\_Mirror\\_00089\]](#page-48-3) [\[SWS\\_Mirror\\_00090\]](#page-48-4) [\[SWS\\_Mirror\\_00091\]](#page-49-0) [\[SWS\\_Mirror\\_00092\]](#page-49-1) [\[SWS\\_Mirror\\_-](#page-49-2) [00093\]](#page-49-2) [\[SWS\\_Mirror\\_00094\]](#page-50-3) [\[SWS\\_Mirror\\_00095\]](#page-50-4) [\[SWS\\_Mirror\\_00096\]](#page-50-5) [\[SWS\\_-](#page-51-1) [Mirror\\_00097\]](#page-51-1) [\[SWS\\_Mirror\\_00098\]](#page-51-2) [\[SWS\\_Mirror\\_00099\]](#page-51-3) [\[SWS\\_Mirror\\_00100\]](#page-51-4) [\[SWS\\_Mirror\\_00101\]](#page-51-5) [\[SWS\\_Mirror\\_00102\]](#page-51-6) [\[SWS\\_Mirror\\_00103\]](#page-52-1) [\[SWS\\_Mirror\\_-](#page-52-2) [00104\]](#page-52-2) [\[SWS\\_Mirror\\_00105\]](#page-52-3) [\[SWS\\_Mirror\\_00106\]](#page-52-4) [\[SWS\\_Mirror\\_00107\]](#page-53-1) [\[SWS\\_-](#page-53-2) [Mirror\\_00108\]](#page-53-2) [\[SWS\\_Mirror\\_00109\]](#page-53-3) [\[SWS\\_Mirror\\_00110\]](#page-53-4) [\[SWS\\_Mirror\\_00111\]](#page-54-4) [\[SWS\\_Mirror\\_00112\]](#page-54-5) [\[SWS\\_Mirror\\_00113\]](#page-36-1) [\[SWS\\_Mirror\\_00114\]](#page-55-2) [\[SWS\\_Mirror\\_-](#page-55-3) [00115\]](#page-55-3) [\[SWS\\_Mirror\\_00116\]](#page-55-4) [\[SWS\\_Mirror\\_00117\]](#page-55-5) [\[SWS\\_Mirror\\_00118\]](#page-56-5) [\[SWS\\_-](#page-56-3) [Mirror\\_00119\]](#page-56-3) [\[SWS\\_Mirror\\_00120\]](#page-56-2) [\[SWS\\_Mirror\\_00121\]](#page-56-4) [\[SWS\\_Mirror\\_00122\]](#page-57-1) [\[SWS\\_Mirror\\_00123\]](#page-58-2) [\[SWS\\_Mirror\\_00124\]](#page-58-3) [\[SWS\\_Mirror\\_00125\]](#page-59-2) [\[SWS\\_Mirror\\_-](#page-59-3) [00126\]](#page-59-3) [\[SWS\\_Mirror\\_00127\]](#page-59-4) [\[SWS\\_Mirror\\_00128\]](#page-60-2) [\[SWS\\_Mirror\\_00129\]](#page-60-3) [\[SWS\\_-](#page-61-3) [Mirror\\_00131\]](#page-61-3) [\[SWS\\_Mirror\\_00132\]](#page-61-4) [\[SWS\\_Mirror\\_00133\]](#page-61-5) [\[SWS\\_Mirror\\_00134\]](#page-62-4) [\[SWS\\_Mirror\\_00135\]](#page-62-5) [\[SWS\\_Mirror\\_00136\]](#page-62-6) [\[SWS\\_Mirror\\_00137\]](#page-64-3) [\[SWS\\_Mirror\\_-](#page-64-4) [00138\]](#page-64-4) [\[SWS\\_Mirror\\_00142\]](#page-14-4) [\[SWS\\_Mirror\\_00143\]](#page-14-5) [\[SWS\\_Mirror\\_00144\]](#page-14-6) [\[SWS\\_-](#page-32-3) [Mirror\\_00146\]](#page-32-3) [\[SWS\\_Mirror\\_00147\]](#page-15-0) [\[SWS\\_Mirror\\_00149\]](#page-61-6) [\[SWS\\_Mirror\\_00150\]](#page-37-0) [\[SWS\\_Mirror\\_00151\]](#page-38-1) [\[SWS\\_Mirror\\_00152\]](#page-38-4) [\[SWS\\_Mirror\\_00153\]](#page-38-2) [\[SWS\\_Mirror\\_-](#page-57-0) [00154\]](#page-57-0) [\[SWS\\_Mirror\\_00155\]](#page-57-2) [\[SWS\\_Mirror\\_00156\]](#page-57-3) [\[SWS\\_Mirror\\_00157\]](#page-58-4) [\[SWS\\_-](#page-58-1) [Mirror\\_00158\]](#page-58-1) [\[SWS\\_Mirror\\_00159\]](#page-53-5) [\[SWS\\_Mirror\\_00160\]](#page-37-3) [\[SWS\\_Mirror\\_00161\]](#page-37-4) [\[SWS\\_Mirror\\_00165\]](#page-66-6) [\[SWS\\_Mirror\\_01000\]](#page-84-5) [\[SWS\\_Mirror\\_01002\]](#page-65-3) [\[SWS\\_Mirror\\_-](#page-66-4) [01003\]](#page-66-4) [\[SWS\\_Mirror\\_01004\]](#page-67-5) [\[SWS\\_Mirror\\_01005\]](#page-67-2) [\[SWS\\_Mirror\\_01006\]](#page-68-3) [\[SWS\\_-](#page-68-4) [Mirror\\_01007\]](#page-68-4) [\[SWS\\_Mirror\\_01008\]](#page-69-1) [\[SWS\\_Mirror\\_01009\]](#page-70-8) [\[SWS\\_Mirror\\_01010\]](#page-70-9) [\[SWS\\_Mirror\\_01011\]](#page-71-4) [\[SWS\\_Mirror\\_01012\]](#page-72-9) [\[SWS\\_Mirror\\_01013\]](#page-72-10) [\[SWS\\_Mirror\\_-](#page-73-3) [01014\]](#page-73-3) [\[SWS\\_Mirror\\_01015\]](#page-74-4) [\[SWS\\_Mirror\\_01016\]](#page-74-5) [\[SWS\\_Mirror\\_01017\]](#page-75-4) [\[SWS\\_-](#page-75-5) [Mirror\\_01018\]](#page-75-5) [\[SWS\\_Mirror\\_01019\]](#page-76-5) [\[SWS\\_Mirror\\_01020\]](#page-76-6) [\[SWS\\_Mirror\\_01021\]](#page-77-5) [\[SWS\\_Mirror\\_01022\]](#page-77-6) [\[SWS\\_Mirror\\_01023\]](#page-78-6) [\[SWS\\_Mirror\\_01024\]](#page-78-3) [\[SWS\\_Mirror\\_-](#page-80-9) [01025\]](#page-80-9) [\[SWS\\_Mirror\\_01026\]](#page-80-2) [\[SWS\\_Mirror\\_01027\]](#page-79-1) [\[SWS\\_Mirror\\_01028\]](#page-81-5) [\[SWS\\_-](#page-82-3) [Mirror\\_01029\]](#page-82-3) [\[SWS\\_Mirror\\_01030\]](#page-82-7) [\[SWS\\_Mirror\\_01031\]](#page-93-2) [\[SWS\\_Mirror\\_01033\]](#page-85-2) [\[SWS\\_Mirror\\_01100\]](#page-64-5) [\[SWS\\_Mirror\\_01101\]](#page-83-3) [\[SWS\\_Mirror\\_01102\]](#page-84-6) [\[SWS\\_Mirror\\_-](#page-145-2) [CONSTR\\_00001\]](#page-145-2) [\[SWS\\_Mirror\\_CONSTR\\_00002\]](#page-146-2) [\[SWS\\_Mirror\\_CONSTR\\_00003\]](#page-147-1)

154 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

[\[SWS\\_Mirror\\_CONSTR\\_00004\]](#page-146-3)

<span id="page-154-0"></span>**B.7.2 Changed Specification Items in 4.4.0**

<span id="page-154-1"></span>**B.7.3 Deleted Specification Items in 4.4.0**

155 of 155 Document ID 873: AUTOSAR\_CP\_SWS\_BusMirroring

none

none