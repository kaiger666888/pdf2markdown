**Document Title** Specification of Bus Mirroring

**Document Change History**

• Added detailed change history

• Multi-partition support finalized • Replaced Mirror\_CanIdType and Mirror\_FlexRayChannelType by

• Added multi-partition support

references to sections

Final to published

• Initial release

1 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

• Fixed configurable number of PDUs • Reworked requirements to avoid

• Changed Document Status from

generated tables

native types

{DRAFT}

• Improved structure of error sections • Replaced error descriptions with

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 873

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

**Table of Contents**

[1 Introduction and Functional Overview](#page-8-0) 9

[2 Acronyms and Abbreviations](#page-9-0) 10

[3 Related Documentation](#page-10-0) 11

[4 Constraints and Assumptions](#page-11-0) 12

[5 Dependencies to Other Modules](#page-13-0) 14

[6 Requirements Tracing](#page-14-0) 15

[7 Functional Specification](#page-19-0) 20

[7.1 Overview](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2 Module Handling](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.1 Initialization](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.2 Timing Related Functionality](#page-21-0) . . . . . . . . . . . . . . . . . . 22 [7.2.3 Selection of Active Source Buses](#page-21-1) . . . . . . . . . . . . . . . 22 [7.2.4 Switching the Destination Bus](#page-21-2) . . . . . . . . . . . . . . . . . 22 [7.2.5 Controlling Frame Filters](#page-22-0) . . . . . . . . . . . . . . . . . . . . 23 [7.3 Access to Source Buses](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.3.1 Access to CAN](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.3.1.1 CAN Source Bus Activation](#page-23-1) . . . . . . . . . . . . . . 24 [7.3.1.2 CAN Frame Acquisition](#page-23-2) . . . . . . . . . . . . . . . . 24 [7.3.1.3 CAN Frame Filters](#page-24-0) . . . . . . . . . . . . . . . . . . . 25 [7.3.1.4 CAN Status Acquisition](#page-24-1) . . . . . . . . . . . . . . . . 25 [7.3.2 Access to LIN](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.3.2.1 LIN Source Bus Activation](#page-25-1) . . . . . . . . . . . . . . . 26 [7.3.2.2 LIN Frame Acquisition](#page-25-2) . . . . . . . . . . . . . . . . . 26 [7.3.2.3 LIN Frame Filters](#page-26-0) . . . . . . . . . . . . . . . . . . . . 27 [7.3.2.4 LIN Status Acquisition](#page-26-1) . . . . . . . . . . . . . . . . . 27 [7.3.3 Access to FlexRay](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.3.3.1 FlexRay Source Bus Activation](#page-27-1) . . . . . . . . . . . . 28 [7.3.3.2 FlexRay Frame Acquisition](#page-27-2) . . . . . . . . . . . . . . 28 [7.3.3.3 FlexRay Frame Filters](#page-28-0) . . . . . . . . . . . . . . . . . 29 [7.3.3.4 FlexRay Status Acquisition](#page-28-1) . . . . . . . . . . . . . . 29

[7.4 Mirroring to FlexRay, IP, and CDD](#page-29-0) . . . . . . . . . . . . . . . . . . . . . 30 [7.4.1 Handling of Destination Frames](#page-30-0) . . . . . . . . . . . . . . . . 31

3 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

[3.1 Input Documents & Related Standards and Norms](#page-10-1) . . . . . . . . . . . 11 [3.2 Related Specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to Car Domains](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . 13

[5.1 File Structure](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.1 Code File Structure](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.2 Header File Structure](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . 14

[7.4.1.1 Creation](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.4.1.2 Queueing](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.4.1.3 Transmission](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . 33 [7.4.2 Mirroring Protocol](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.4.2.1 Header Layout](#page-34-0) . . . . . . . . . . . . . . . . . . . . . 35

[7.4.2.2 Data Item Layout](#page-36-0) . . . . . . . . . . . . . . . . . . . . 37

[7.5 Mirroring to CAN](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.5.1 Handling of Source Frames](#page-45-0) . . . . . . . . . . . . . . . . . . . 46 [7.5.1.1 ID Mapping](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . 46

[7.4.2.1.1 ProtocolVersion](#page-34-1) . . . . . . . . . . . . . . . . . 35 [7.4.2.1.2 SequenceNumber](#page-35-0) . . . . . . . . . . . . . . . . 36 [7.4.2.1.3 HeaderTimestamp](#page-35-1) . . . . . . . . . . . . . . . . 36 [7.4.2.1.4 DataLength](#page-35-2) . . . . . . . . . . . . . . . . . . . . 36

[7.4.2.2.1 Timestamp](#page-36-1) . . . . . . . . . . . . . . . . . . . . 37 [7.4.2.2.2 NetworkStateAvailable](#page-37-0) . . . . . . . . . . . . . 38 [7.4.2.2.3 FrameIDAvailable](#page-37-1) . . . . . . . . . . . . . . . . 38 [7.4.2.2.4 PayloadAvailable](#page-37-2) . . . . . . . . . . . . . . . . . 38 [7.4.2.2.5 NetworkType](#page-37-3) . . . . . . . . . . . . . . . . . . . 38 [7.4.2.2.6 NetworkID](#page-38-0) . . . . . . . . . . . . . . . . . . . . 39 [7.4.2.2.7 NetworkState](#page-38-1) . . . . . . . . . . . . . . . . . . 39 [7.4.2.2.7.1 NetworkStateCAN](#page-39-0) . . . . . . . . . . . . 40 [7.4.2.2.7.2 NetworkStateLIN](#page-39-1) . . . . . . . . . . . . . 40 [7.4.2.2.7.3 NetworkStateFlexRay](#page-40-0) . . . . . . . . . . 41 [7.4.2.2.8 FrameID](#page-42-0) . . . . . . . . . . . . . . . . . . . . . 43 [7.4.2.2.8.1 FrameIDCAN](#page-42-1) . . . . . . . . . . . . . . . 43 [7.4.2.2.8.2 FrameIDLIN](#page-42-2) . . . . . . . . . . . . . . . 43 [7.4.2.2.8.3 FrameIDFlexRay](#page-43-0) . . . . . . . . . . . . . 44 [7.4.2.2.9 PayloadLength](#page-44-0) . . . . . . . . . . . . . . . . . . 45 [7.4.2.2.10 Payload](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . 45

[7.5.1.1.1 ID Mapping on CAN](#page-45-2) . . . . . . . . . . . . . . . 46 [7.5.1.1.2 ID Mapping on LIN](#page-45-3) . . . . . . . . . . . . . . . . 46

[7.5.3.1.1 SHProtocolVersion](#page-49-0) . . . . . . . . . . . . . . . 50

[7.5.3.2.1 SINetworkStateAvailable](#page-50-0) . . . . . . . . . . . . 51 [7.5.3.2.2 SIFrameIDAvailable](#page-50-1) . . . . . . . . . . . . . . . 51 [7.5.3.2.3 SINetworkType](#page-50-2) . . . . . . . . . . . . . . . . . . 51 [7.5.3.2.4 SINetworkID](#page-50-3) . . . . . . . . . . . . . . . . . . . 51 [7.5.3.2.5 SINetworkState](#page-50-4) . . . . . . . . . . . . . . . . . 51 [7.5.3.2.6 SIFrameID](#page-51-0) . . . . . . . . . . . . . . . . . . . . 52

[7.5.1.2 Queuing](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . 47 [7.5.1.3 Transmission](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . 47 [7.5.2 Creation of Status Frames](#page-47-0) . . . . . . . . . . . . . . . . . . . 48 [7.5.3 Status Protocol](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.5.3.1 Status Header Layout](#page-48-1) . . . . . . . . . . . . . . . . . 49

[7.5.3.2 Status Item Layout](#page-49-1) . . . . . . . . . . . . . . . . . . . 50

[7.6 Error Classification](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.6.1 Development Errors](#page-51-2) . . . . . . . . . . . . . . . . . . . . . . . 52

4 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

[7.6.2 Runtime Errors](#page-51-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.6.3 Transient Faults](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . 53 [7.6.4 Production Errors](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . 53 [7.6.5 Extended Production Errors](#page-52-2) . . . . . . . . . . . . . . . . . . . 53

[8 API Specification](#page-53-0) 54

[8.1 API Parameter Checking](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.2 Imported Types](#page-53-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.3 Type Definitions](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [8.3.1 Mirror\\_ConfigType](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . 55 [8.3.2 MIRROR\\_INVALID\\_NETWORK](#page-54-2) . . . . . . . . . . . . . . . . 55 [8.4 Function Definitions](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.4.1 Generic Functions](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.4.1.1 Mirror\\_Init](#page-55-2) . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.4.1.2 Mirror\\_DeInit](#page-55-3) . . . . . . . . . . . . . . . . . . . . . . 56 [8.4.1.3 Mirror\\_GetVersionInfo](#page-56-0) . . . . . . . . . . . . . . . . . 57 [8.4.2 Filter Handling](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [8.4.2.1 Mirror\\_GetStaticFilterState](#page-56-2) . . . . . . . . . . . . . . 57 [8.4.2.2 Mirror\\_SetStaticFilterState](#page-57-0) . . . . . . . . . . . . . . . 58 [8.4.2.3 Mirror\\_AddCanRangeFilter](#page-58-0) . . . . . . . . . . . . . . 59 [8.4.2.4 Mirror\\_AddCanMaskFilter](#page-58-1) . . . . . . . . . . . . . . . 59 [8.4.2.5 Mirror\\_AddLinRangeFilter](#page-59-0) . . . . . . . . . . . . . . . 60 [8.4.2.6 Mirror\\_AddLinMaskFilter](#page-59-1) . . . . . . . . . . . . . . . . 60 [8.4.2.7 Mirror\\_AddFlexRayFilter](#page-60-0) . . . . . . . . . . . . . . . . 61 [8.4.2.8 Mirror\\_RemoveFilter](#page-61-0) . . . . . . . . . . . . . . . . . . 62 [8.4.3 State Handling](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [8.4.3.1 Mirror\\_IsMirrorActive](#page-61-2) . . . . . . . . . . . . . . . . . . 62 [8.4.3.2 Mirror\\_Offline](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . 63 [8.4.3.3 Mirror\\_GetDestNetwork](#page-62-1) . . . . . . . . . . . . . . . . 63 [8.4.3.4 Mirror\\_SwitchDestNetwork](#page-63-0) . . . . . . . . . . . . . . 64 [8.4.3.5 Mirror\\_IsSourceNetworkStarted](#page-63-1) . . . . . . . . . . . . 64 [8.4.3.6 Mirror\\_StartSourceNetwork](#page-64-0) . . . . . . . . . . . . . . 65 [8.4.3.7 Mirror\\_StopSourceNetwork](#page-64-1) . . . . . . . . . . . . . . 65 [8.4.4 Support Functions](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . 66 [8.4.4.1 Mirror\\_GetNetworkType](#page-65-1) . . . . . . . . . . . . . . . . 66 [8.4.4.2 Mirror\\_GetNetworkId](#page-65-2) . . . . . . . . . . . . . . . . . . 66 [8.4.4.3 Mirror\\_GetNetworkHandle](#page-66-0) . . . . . . . . . . . . . . . 67

[8.5 Callback Notifications](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [8.5.1 Mirror\\_ReportCanFrame](#page-67-1) . . . . . . . . . . . . . . . . . . . . 68 [8.5.2 Mirror\\_ReportLinFrame](#page-67-2) . . . . . . . . . . . . . . . . . . . . . 68 [8.5.3 Mirror\\_ReportFlexRayFrame](#page-68-0) . . . . . . . . . . . . . . . . . . 69 [8.5.4 Mirror\\_ReportFlexRayChannelStatus](#page-69-0) . . . . . . . . . . . . . 70 [8.5.5 Mirror\\_TxConfirmation](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . 70 [8.5.6 Mirror\\_TriggerTransmit](#page-70-0) . . . . . . . . . . . . . . . . . . . . . 71 [8.6 Scheduled Functions](#page-70-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [8.6.1 Mirror\\_MainFunction](#page-70-2) . . . . . . . . . . . . . . . . . . . . . . . 71

5 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

[8.7 Expected Interfaces](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.7.1 Mandatory Interfaces](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . 72 [8.7.2 Optional Interfaces](#page-71-2) . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.8 Service Interfaces](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [8.8.1 Implementation Data Types](#page-72-1) . . . . . . . . . . . . . . . . . . . 73 [8.8.1.1 Mirror\\_NetworkType](#page-72-2) . . . . . . . . . . . . . . . . . . 73 [8.8.2 Client-Server Interfaces](#page-73-0) . . . . . . . . . . . . . . . . . . . . . 74 [8.8.2.1 MirrorControl](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . 74 [8.8.3 Provided Ports](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [8.8.3.1 MirrorControl](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . 82

[9 Sequence Diagrams](#page-82-0) 83

[10 Configuration Specification](#page-83-0) 84

[A History of Constraints and Specification Items](#page-117-0) 118

6 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

[10.1 Containers and Configuration Parameters](#page-83-1) . . . . . . . . . . . . . . . . 84 [10.1.1 Mirror](#page-83-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [10.1.2 MirrorGeneral](#page-83-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [10.1.3 MirrorMainFunction](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . 86 [10.1.4 MirrorConfigSet](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . . . 87 [10.1.5 MirrorSourceNetwork](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . 88 [10.1.6 MirrorSourceNetworkCan](#page-87-1) . . . . . . . . . . . . . . . . . . . . 88 [10.1.7 MirrorSourceCanFilter](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . 90 [10.1.8 MirrorSourceCanFilterRange](#page-89-1) . . . . . . . . . . . . . . . . . . 90 [10.1.9 MirrorSourceCanFilterMask](#page-90-0) . . . . . . . . . . . . . . . . . . . 91 [10.1.10 MirrorSourceCanSingleIdMapping](#page-92-0) . . . . . . . . . . . . . . . 93 [10.1.11 MirrorSourceCanMaskBasedIdMapping](#page-93-0) . . . . . . . . . . . . 94 [10.1.12 MirrorSourceNetworkLin](#page-94-0) . . . . . . . . . . . . . . . . . . . . 95 [10.1.13 MirrorSourceLinFilter](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . 97 [10.1.14 MirrorSourceLinFilterRange](#page-96-1) . . . . . . . . . . . . . . . . . . . 97 [10.1.15 MirrorSourceLinFilterMask](#page-98-0) . . . . . . . . . . . . . . . . . . . 99 [10.1.16 MirrorSourceLinToCanIdMapping](#page-99-0) . . . . . . . . . . . . . . . 100 [10.1.17 MirrorSourceNetworkFlexRay](#page-100-0) . . . . . . . . . . . . . . . . . . 101 [10.1.18 MirrorSourceFlexRayFilter](#page-101-0) . . . . . . . . . . . . . . . . . . . 102 [10.1.19 MirrorDestNetwork](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . . . 105 [10.1.20 MirrorDestNetworkCan](#page-104-1) . . . . . . . . . . . . . . . . . . . . . 105 [10.1.21 MirrorDestNetworkFlexRay](#page-106-0) . . . . . . . . . . . . . . . . . . . 107 [10.1.22 MirrorDestNetworkIp](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . 109 [10.1.23 MirrorDestNetworkCdd](#page-110-0) . . . . . . . . . . . . . . . . . . . . . 111 [10.1.24 MirrorDestPdu](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [10.1.25 MirrorDestPduFlexRay](#page-113-0) . . . . . . . . . . . . . . . . . . . . . 114 [10.2 Configuration Constraints](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . . . . 115 [10.2.1 CAN Destination Bus](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . 116 [10.2.2 FlexRay Destination Bus](#page-115-1) . . . . . . . . . . . . . . . . . . . . 116 [10.2.3 Mirroring of Serialized Frames](#page-115-2) . . . . . . . . . . . . . . . . . 116 [10.3 Published Information](#page-116-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 117

[A.1 Constraint and Specification Item History of this Document According](#page-117-1)

[A.2 Constraint and Specification Item History of this Document According](#page-118-2)

[A.3 Constraint and Specification Item History of this Document According](#page-119-2)

[A.4 Constraint and Specification Item History of this Document According](#page-119-6)

7 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

[to AUTOSAR Release 4.4.0](#page-117-1) . . . . . . . . . . . . . . . . . . . . . . . . 118 [A.1.1 Added Traceables in 4.4.0](#page-117-2) . . . . . . . . . . . . . . . . . . . . 118 [A.1.2 Changed Traceables in 4.4.0](#page-118-0) . . . . . . . . . . . . . . . . . . 119 [A.1.3 Deleted Traceables in 4.4.0](#page-118-1) . . . . . . . . . . . . . . . . . . . 119

[to AUTOSAR Release R19-11](#page-118-2) . . . . . . . . . . . . . . . . . . . . . . . 119 [A.2.1 Added Traceables in R19-11](#page-118-3) . . . . . . . . . . . . . . . . . . 119 [A.2.2 Changed Traceables in R19-11](#page-119-0) . . . . . . . . . . . . . . . . . 120 [A.2.3 Deleted Traceables in R19-11](#page-119-1) . . . . . . . . . . . . . . . . . 120

[to AUTOSAR Release R20-11](#page-119-2) . . . . . . . . . . . . . . . . . . . . . . . 120 [A.3.1 Added Traceables in R20-11](#page-119-3) . . . . . . . . . . . . . . . . . . 120 [A.3.2 Changed Traceables in R20-11](#page-119-4) . . . . . . . . . . . . . . . . . 120 [A.3.3 Deleted Traceables in R20-11](#page-119-5) . . . . . . . . . . . . . . . . . 120

[to AUTOSAR Release R21-11](#page-119-6) . . . . . . . . . . . . . . . . . . . . . . . 120 [A.4.1 Added Traceables in R21-11](#page-119-7) . . . . . . . . . . . . . . . . . . 120 [A.4.2 Changed Traceables in R21-11](#page-120-0) . . . . . . . . . . . . . . . . . 121 [A.4.3 Deleted Traceables in R21-11](#page-120-1) . . . . . . . . . . . . . . . . . 121

**Known Limitations of the Current Document**

*model, wherefore* [chapter](#page-82-0) [9](#page-82-0) *is still empty.*

*Sequence diagrams and other diagrams have not yet been modeled in the BSW UML*

8 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-8-0"></span>**1 Introduction and Functional Overview**

AUTOSAR Basic Software module Bus Mirroring.

can monitor internal buses for debugging purposes.

This specification describes the functionality, the API, and the configuration for the

The purpose of the Bus Mirroring module is the replication of the traffic and the state of internal buses to an external bus, such that a tester connected to that external bus

The monitored traffic can be configured by the tester using diagnostic commands to the intermediate ECUs (gateways, controllers of sub-buses). Using the diagnostics protocol ensures that mirroring cannot be enabled without passing security checks.

The terms Bus and Network are used as synonyms within this specification. In most AUTOSAR specifications, the term Network is preferred, and therefore it is used when referring to API parameters, to the configuration, or to the protocol layout. On the other hand, the module is called Bus Mirroring, and because of this the term Bus is used when the mirroring direction is considered, like in "source bus" or "destination bus".

9 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-9-0"></span>**2 Acronyms and Abbreviations**

terms that are not defined in the [\[1,](#page-10-3) AUTOSAR glossary].

Currently, the Bus Mirroring module does not define any acronyms, abbreviations, or

10 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-10-0"></span>**3 Related Documentation**

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SRS\_BSWGeneral

<span id="page-10-2"></span>**3.2 Related Specification**

<span id="page-10-5"></span>[3] Requirements on Bus Mirroring AUTOSAR\_SRS\_BusMirroring

<span id="page-10-3"></span>[1] Glossary

<span id="page-10-1"></span>**3.1 Input Documents & Related Standards and Norms**

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-10-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-10-4"></span>[2] General Specification of Basic Software Modules

<span id="page-10-6"></span>[4] General Requirements on Basic Software Modules

General], which is also valid for the Bus Mirroring module.

quired specification for the Bus Mirroring module.

<span id="page-11-0"></span>**4 Constraints and Assumptions**

control messages on the destination bus.

shall be routed directly to the destination bus.

The Bus Mirroring module does not fragment mirrored frames.

The Bus Mirroring module cannot be used to influence the traffic on one of the buses configured as a source bus. To ensure this and to avoid loop-back of messages leading to bus overload, the generation tool shall ensure that no bus is connected to the Bus Mirroring module both as source and destination bus (see [\[SWS\\_Mirror\\_00001\]](#page-19-2)).

The Bus Mirroring module is controlled by a diagnostic control application through the dedicated (service) API listed in chapter [8.](#page-53-0) The control functionality is made accessible to a diagnostic tester by special diagnostic services, which are handled by the DCM and implemented by the diagnostic control application. The DCM provides the necessary security to exclude inadvertent activation of the Bus Mirroring. The Bus Mirroring module does not provide another control interface, and it does not receive

In general, the Bus Mirroring module does not support source buses that have a larger frame size or more additional information than the destination bus can carry, e.g. CAN-FD to CAN, CAN to LIN, FlexRay to CAN, Ethernet to CAN, or Ethernet to FlexRay.

The Bus Mirroring module will only mirror traffic that is actually received or transmitted by the bus interface modules. For CAN this means that besides the transmitted frames only those data frames that pass the hardware filter will be mirrored, and that remote frames and error frames will not be mirrored. For LIN, slave-to-slave communication will not be mirrored by a LIN master. And for FlexRay, only transmitted frames and those received frames for which reception buffers are assigned (possibly as a FIFO)

Another limitation of the mirroring from a FlexRay source bus concerns the reported time stamps and cycles. The [Timestamp](#page-36-2) reported for a FlexRay frame contains the time when the corresponding job list entry was executed. The actual transmission time has to be calculated from the slot ID contained in the reported [FrameID](#page-42-3). The cycle contained in the reported [FrameID](#page-42-3) is accurate only for received frames and frames transmitted in the static segment. For frames transmitted in the dynamic segment, the reported cycle can be inaccurate because it can happen that a frame cannot be

A re-serialization of received serialized frames shall not be done by the Bus Mirroring module, because that would require too much resources. Instead, the serialized PDUs

The Bus Mirroring module will also not support the forwarding from Ethernet to Ethernet. This use case is already covered by the Port Mirroring feature of the AUTOSAR

12 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

transmitted in the expected cycle, it is then deferred to the next suitable cycle.

<span id="page-11-1"></span>**4.1 Limitations**

will be mirrored.

Ethernet Switch Driver.

<span id="page-12-0"></span>**4.2 Applicability to Car Domains**

CAN and/or Ethernet connectors, e.g. a Diagnostic connector.

The Bus Mirroring module can be used in all kinds of vehicles that feature external

13 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-13-0"></span>**5 Dependencies to Other Modules**

of the Bus Mirroring module.

<span id="page-13-1"></span>**5.1 File Structure**

<span id="page-13-2"></span>**5.1.1 Code File Structure**

<span id="page-13-3"></span>**5.1.2 Header File Structure**

and the RTE.

The Bus Mirroring module has interfaces towards the CAN Interface (CanIf), the LIN Interface (LinIf), the FlexRay Interface (FrIf), the PDU Router (PduR), the Default Error Tracer (DET), and the diagnostic application, which accesses either the service port API via the AUTOSAR Runtime Environment (RTE) or the Complex Drivers (CDD) API

The Bus Mirroring module includes header files of CanIf, LinIf, FrIf, PduR, DET, StbM,

For details, refer to the section 5.1.6 "Code file structure" in [\[2,](#page-10-4) SWS BSW General].

Besides the files defined in section 5.1.7 "Header file structure" in [\[2,](#page-10-4) SWS BSW Gen-

<span id="page-13-4"></span>**[SWS\_Mirror\_00142]** dThe Bus Mirroring module shall include the header file CanIf.h

<span id="page-13-5"></span>**[SWS\_Mirror\_00143]** dThe Bus Mirroring module shall include the header file LinIf.h

<span id="page-13-6"></span>**[SWS\_Mirror\_00144]** dThe Bus Mirroring module shall include the header file FrIf.h if at least one [MirrorSourceNetworkFlexRay](#page-100-1) is configured.c*[\(SRS\\_Mirror\\_00001\)](#page-14-1)*

<span id="page-13-7"></span>**[SWS\_Mirror\_00147]** dThe Bus Mirroring module shall include the header file StbM.h if at least one [MirrorDestNetworkFlexRay](#page-106-1), [MirrorDestNetworkIp](#page-108-1), or [Mir-](#page-110-1)

14 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

if at least one [MirrorSourceNetworkCan](#page-87-2) is configured.c*[\(SRS\\_Mirror\\_00001\)](#page-14-1)*

if at least one [MirrorSourceNetworkLin](#page-94-1) is configured.c*[\(SRS\\_Mirror\\_00001\)](#page-14-1)*

eral], the Bus Mirroring module needs to include the files defined below.

[rorDestNetworkCdd](#page-110-1) is configured.c*[\(SRS\\_Mirror\\_00001\)](#page-14-1)*

This section explains the file structure of the Bus Mirroring module.

[\[SWS\\_Mirror\\_00004\]](#page-20-2) [\[SWS\\_Mirror\\_00005\]](#page-20-3)

[\[SWS\\_Mirror\\_00008\]](#page-51-5)

[\[SWS\\_Mirror\\_00002\]](#page-20-4)

[\[SWS\\_Mirror\\_00004\]](#page-20-2)

[\[SWS\\_Mirror\\_00166\]](#page-23-3) [\[SWS\\_Mirror\\_00167\]](#page-23-4) [\[SWS\\_Mirror\\_00168\]](#page-26-2) [\[SWS\\_Mirror\\_00169\]](#page-28-2)

[\[SWS\\_Mirror\\_00001\]](#page-19-2) [\[SWS\\_Mirror\\_00142\]](#page-13-4) [\[SWS\\_Mirror\\_00143\]](#page-13-5) [\[SWS\\_Mirror\\_00144\]](#page-13-6) [\[SWS\\_Mirror\\_00147\]](#page-13-7)

[\[SWS\\_Mirror\\_00002\]](#page-20-4) [\[SWS\\_Mirror\\_00009\]](#page-21-4) [\[SWS\\_Mirror\\_00013\]](#page-21-5) [\[SWS\\_Mirror\\_00016\]](#page-22-2)

[\[SWS\\_Mirror\\_00021\]](#page-24-2) [\[SWS\\_Mirror\\_00029\]](#page-26-3) [\[SWS\\_Mirror\\_00038\]](#page-28-3)

[\[SWS\\_Mirror\\_CONSTR\\_00001\]](#page-115-3) [\[SWS\\_Mirror\\_CONSTR\\_00002\]](#page-115-4) [\[SWS\\_Mirror\\_CONSTR\\_00003\]](#page-116-1) [\[SWS\\_Mirror\\_CONSTR\\_00004\]](#page-115-5)

<span id="page-14-0"></span>**6 Requirements Tracing**

<span id="page-14-4"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

errors.

<span id="page-14-3"></span>**[SRS\_BSW\_00406]** A static status variable denoting

<span id="page-14-5"></span>**[SRS\_BSW\_00450]** A Main function of a

<span id="page-14-7"></span>**[SRS\_BSW\_00459]** It shall be possible to

<span id="page-14-1"></span>**[SRS\_Mirror\_-**

<span id="page-14-2"></span>**[SRS\_Mirror\_-**

<span id="page-14-8"></span>**[SRS\_Mirror\_-**

**00005]**

**00006]**

**00001]**

module is called

different partitions

immediately

initialization

is not fulfilled by this document.

The following table references the requirements specified in [\[3,](#page-10-5) SRS Bus Mirroring] and [\[4,](#page-10-6) SRS BSW General] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement

**Requirement Description Satisfied by**

Modules shall allow the enabling/disabling of detection and reporting of development

<span id="page-14-9"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_Mirror\\_00007\]](#page-51-4)

if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW

un-initialized module shall return

concurrently execute a service offered by a BSW module in

<span id="page-14-6"></span>**[SRS\_BSW\_00478]** Timing limits of main functions [\[SWS\\_Mirror\\_00006\]](#page-21-3)

The Bus Mirroring module shall provide an interface for module

The Bus Mirroring module shall

15 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

collect incoming frames

The source and destination buses shall be configurable

[\[SWS\\_Mirror\\_00017\]](#page-22-3) [\[SWS\\_Mirror\\_00018\]](#page-22-4) [\[SWS\\_Mirror\\_00021\]](#page-24-2) [\[SWS\\_Mirror\\_00022\]](#page-24-3) [\[SWS\\_Mirror\\_00023\]](#page-24-4) [\[SWS\\_Mirror\\_00024\]](#page-24-5) [\[SWS\\_Mirror\\_00025\]](#page-24-6) [\[SWS\\_Mirror\\_00029\]](#page-26-3) [\[SWS\\_Mirror\\_00030\]](#page-26-4) [\[SWS\\_Mirror\\_00031\]](#page-26-5) [\[SWS\\_Mirror\\_00032\]](#page-26-6) [\[SWS\\_Mirror\\_00033\]](#page-26-7) [\[SWS\\_Mirror\\_00038\]](#page-28-3) [\[SWS\\_Mirror\\_00039\]](#page-28-4) [\[SWS\\_Mirror\\_00040\]](#page-28-5)

[\[SWS\\_Mirror\\_00026\]](#page-24-7) [\[SWS\\_Mirror\\_00034\]](#page-26-8) [\[SWS\\_Mirror\\_00035\]](#page-27-3) [\[SWS\\_Mirror\\_00041\]](#page-28-6) [\[SWS\\_Mirror\\_00042\]](#page-29-1) [\[SWS\\_Mirror\\_00043\]](#page-30-2) [\[SWS\\_Mirror\\_00044\]](#page-30-3) [\[SWS\\_Mirror\\_00045\]](#page-30-4) [\[SWS\\_Mirror\\_00046\]](#page-31-1) [\[SWS\\_Mirror\\_00047\]](#page-31-2) [\[SWS\\_Mirror\\_00048\]](#page-31-3) [\[SWS\\_Mirror\\_00049\]](#page-32-1) [\[SWS\\_Mirror\\_00050\]](#page-32-2) [\[SWS\\_Mirror\\_00055\]](#page-34-2) [\[SWS\\_Mirror\\_00056\]](#page-34-3) [\[SWS\\_Mirror\\_00057\]](#page-35-3) [\[SWS\\_Mirror\\_00058\]](#page-35-4) [\[SWS\\_Mirror\\_00059\]](#page-35-5) [\[SWS\\_Mirror\\_00060\]](#page-35-6) [\[SWS\\_Mirror\\_00061\]](#page-35-7) [\[SWS\\_Mirror\\_00062\]](#page-35-8) [\[SWS\\_Mirror\\_00063\]](#page-36-3) [\[SWS\\_Mirror\\_00064\]](#page-36-4) [\[SWS\\_Mirror\\_00065\]](#page-36-5)

**Requirement Description Satisfied by**

filter incoming frames

The Bus Mirroring module shall

The Bus Mirroring module shall serialize incoming frames and

16 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

bus states

<span id="page-15-0"></span>**[SRS\_Mirror\_-**

<span id="page-15-1"></span>**[SRS\_Mirror\_-**

**00008]**

**00007]**

[\[SWS\\_Mirror\\_00066\]](#page-37-4) [\[SWS\\_Mirror\\_00067\]](#page-37-5) [\[SWS\\_Mirror\\_00068\]](#page-37-6) [\[SWS\\_Mirror\\_00069\]](#page-37-7) [\[SWS\\_Mirror\\_00070\]](#page-37-8) [\[SWS\\_Mirror\\_00071\]](#page-37-9) [\[SWS\\_Mirror\\_00072\]](#page-37-10) [\[SWS\\_Mirror\\_00073\]](#page-37-11) [\[SWS\\_Mirror\\_00074\]](#page-37-12) [\[SWS\\_Mirror\\_00075\]](#page-38-2) [\[SWS\\_Mirror\\_00076\]](#page-38-3) [\[SWS\\_Mirror\\_00077\]](#page-38-4) [\[SWS\\_Mirror\\_00078\]](#page-38-5) [\[SWS\\_Mirror\\_00079\]](#page-38-6) [\[SWS\\_Mirror\\_00080\]](#page-38-7) [\[SWS\\_Mirror\\_00081\]](#page-39-2) [\[SWS\\_Mirror\\_00082\]](#page-39-3) [\[SWS\\_Mirror\\_00083\]](#page-39-4) [\[SWS\\_Mirror\\_00084\]](#page-39-5) [\[SWS\\_Mirror\\_00085\]](#page-40-1) [\[SWS\\_Mirror\\_00086\]](#page-40-2) [\[SWS\\_Mirror\\_00087\]](#page-40-3) [\[SWS\\_Mirror\\_00088\]](#page-40-4) [\[SWS\\_Mirror\\_00089\]](#page-40-5) [\[SWS\\_Mirror\\_00090\]](#page-41-0) [\[SWS\\_Mirror\\_00091\]](#page-41-1) [\[SWS\\_Mirror\\_00092\]](#page-41-2) [\[SWS\\_Mirror\\_00093\]](#page-41-3) [\[SWS\\_Mirror\\_00094\]](#page-41-4) [\[SWS\\_Mirror\\_00095\]](#page-42-4) [\[SWS\\_Mirror\\_00096\]](#page-42-5) [\[SWS\\_Mirror\\_00097\]](#page-42-6) [\[SWS\\_Mirror\\_00098\]](#page-42-7) [\[SWS\\_Mirror\\_00099\]](#page-42-8) [\[SWS\\_Mirror\\_00100\]](#page-42-9) [\[SWS\\_Mirror\\_00101\]](#page-42-10) [\[SWS\\_Mirror\\_00102\]](#page-43-1) [\[SWS\\_Mirror\\_00103\]](#page-43-2) [\[SWS\\_Mirror\\_00104\]](#page-43-3) [\[SWS\\_Mirror\\_00105\]](#page-43-4) [\[SWS\\_Mirror\\_00106\]](#page-43-5) [\[SWS\\_Mirror\\_00107\]](#page-44-3) [\[SWS\\_Mirror\\_00108\]](#page-44-4) [\[SWS\\_Mirror\\_00109\]](#page-44-5) [\[SWS\\_Mirror\\_00110\]](#page-44-6) [\[SWS\\_Mirror\\_00111\]](#page-44-7) [\[SWS\\_Mirror\\_00112\]](#page-44-8) [\[SWS\\_Mirror\\_00146\]](#page-29-2) [\[SWS\\_Mirror\\_00159\]](#page-43-6)

**Requirement Description Satisfied by**

17 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

[\[SWS\\_Mirror\\_00026\]](#page-24-7) [\[SWS\\_Mirror\\_00034\]](#page-26-8) [\[SWS\\_Mirror\\_00035\]](#page-27-3) [\[SWS\\_Mirror\\_00041\]](#page-28-6) [\[SWS\\_Mirror\\_00042\]](#page-29-1) [\[SWS\\_Mirror\\_00123\]](#page-47-1) [\[SWS\\_Mirror\\_00124\]](#page-47-2) [\[SWS\\_Mirror\\_00125\]](#page-48-2) [\[SWS\\_Mirror\\_00126\]](#page-48-3) [\[SWS\\_Mirror\\_00127\]](#page-48-4) [\[SWS\\_Mirror\\_00128\]](#page-49-2) [\[SWS\\_Mirror\\_00129\]](#page-49-3) [\[SWS\\_Mirror\\_00131\]](#page-50-5) [\[SWS\\_Mirror\\_00132\]](#page-49-4) [\[SWS\\_Mirror\\_00133\]](#page-50-6) [\[SWS\\_Mirror\\_00134\]](#page-50-7) [\[SWS\\_Mirror\\_00135\]](#page-50-8) [\[SWS\\_Mirror\\_00136\]](#page-51-6) [\[SWS\\_Mirror\\_00146\]](#page-29-2) [\[SWS\\_Mirror\\_00149\]](#page-50-9)

[\[SWS\\_Mirror\\_00012\]](#page-21-6) [\[SWS\\_Mirror\\_00014\]](#page-21-7) [\[SWS\\_Mirror\\_00015\]](#page-21-8) [\[SWS\\_Mirror\\_00019\]](#page-23-5) [\[SWS\\_Mirror\\_00020\]](#page-23-6) [\[SWS\\_Mirror\\_00027\]](#page-25-3) [\[SWS\\_Mirror\\_00028\]](#page-25-4) [\[SWS\\_Mirror\\_00036\]](#page-27-4) [\[SWS\\_Mirror\\_00037\]](#page-27-5) [\[SWS\\_Mirror\\_00138\]](#page-53-3)

[\[SWS\\_Mirror\\_00138\]](#page-53-3)

[\[SWS\\_Mirror\\_00003\]](#page-20-5)

**Requirement Description Satisfied by**

create a status frame

The Bus Mirroring module shall

The Bus Mirroring module shall provide an interface to control

The Bus Mirroring module shall provide an interface to control

The Bus Mirroring module shall provide an interface for module

18 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

the mirroring state

the active filters

shutdown

<span id="page-17-2"></span>**[SRS\_Mirror\_-**

<span id="page-17-1"></span>**[SRS\_Mirror\_-**

<span id="page-17-3"></span>**[SRS\_Mirror\_-**

<span id="page-17-0"></span>**[SRS\_Mirror\_-**

**00011]**

**00012]**

**00010]**

**00009]**

[\[SWS\\_Mirror\\_00011\]](#page-21-9) [\[SWS\\_Mirror\\_00048\]](#page-31-3) [\[SWS\\_Mirror\\_00049\]](#page-32-1) [\[SWS\\_Mirror\\_00050\]](#page-32-2) [\[SWS\\_Mirror\\_00051\]](#page-32-3) [\[SWS\\_Mirror\\_00052\]](#page-33-1) [\[SWS\\_Mirror\\_00053\]](#page-32-4) [\[SWS\\_Mirror\\_00054\]](#page-33-2) [\[SWS\\_Mirror\\_00113\]](#page-32-5) [\[SWS\\_Mirror\\_00119\]](#page-46-2) [\[SWS\\_Mirror\\_00120\]](#page-46-3) [\[SWS\\_Mirror\\_00121\]](#page-46-4) [\[SWS\\_Mirror\\_00122\]](#page-47-3) [\[SWS\\_Mirror\\_00125\]](#page-48-2) [\[SWS\\_Mirror\\_00126\]](#page-48-3) [\[SWS\\_Mirror\\_00137\]](#page-53-4) [\[SWS\\_Mirror\\_00150\]](#page-32-6) [\[SWS\\_Mirror\\_00151\]](#page-33-3) [\[SWS\\_Mirror\\_00152\]](#page-33-4) [\[SWS\\_Mirror\\_00153\]](#page-33-5) [\[SWS\\_Mirror\\_00154\]](#page-46-5) [\[SWS\\_Mirror\\_00155\]](#page-47-4) [\[SWS\\_Mirror\\_00156\]](#page-47-5) [\[SWS\\_Mirror\\_00157\]](#page-47-6) [\[SWS\\_Mirror\\_00158\]](#page-47-7) [\[SWS\\_Mirror\\_00160\]](#page-33-6) [\[SWS\\_Mirror\\_00161\]](#page-33-7)

[\[SWS\\_Mirror\\_00114\]](#page-45-4) [\[SWS\\_Mirror\\_00115\]](#page-45-5) [\[SWS\\_Mirror\\_00116\]](#page-45-6) [\[SWS\\_Mirror\\_00117\]](#page-45-7) [\[SWS\\_Mirror\\_00118\]](#page-46-6)

**Requirement Description Satisfied by**

queue output frames

The Bus Mirroring module shall

The Bus Mirroring module shall remap LIN PIDs and CAN IDs

19 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-18-0"></span>**[SRS\_Mirror\_-**

<span id="page-18-1"></span>**[SRS\_Mirror\_-**

**00015]**

**00013]**

<span id="page-19-0"></span>**7 Functional Specification**

<span id="page-19-1"></span>**7.1 Overview**

*[Mirror\\_00001\)](#page-14-1)*

communication stack:

• CAN and LIN ⇒ CAN

• CAN, CAN-FD, and LIN ⇒ CAN-FD

• CAN, CAN-FD, LIN, and FlexRay ⇒ IP

• CAN, CAN-FD, LIN, and FlexRay ⇒ FlexRay

• CAN, CAN-FD, LIN, and FlexRay ⇒ Proprietary (CDD)

This chapter defines the behavior of the Bus Mirroring module. The API of the module

The Bus Mirroring module's task is the collection of frames from several source buses, which are then forwarded to a destination bus. The forwarding is strictly unidirectional

<span id="page-19-2"></span>**[SWS\_Mirror\_00001]** dThe generation tool shall ensure that no ComMChannel is referenced both from a [MirrorSourceNetwork](#page-87-3) and a [MirrorDestNetwork](#page-104-2).c*[\(SRS\\_-](#page-14-1)*

The following figure shows how the Bus Mirroring is integrated in the AUTOSAR BSW

**Figure 7.1: AUTOSAR BSW architecture showing the Bus Mirroring module**

To avoid overloading the destination bus, the messages received on each source bus are filtered. The filters are configured separately for each bus, either by configu-

20 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

The following mirroring scenarios are supported by the Bus Mirroring module:

is defined in chapter [8,](#page-53-0) while the configuration is defined in chapter [10.](#page-83-0)

to avoid message loops and to prevent intrusion scenarios.

ration (see [MirrorSourceCanFilter](#page-89-2), [MirrorSourceLinFilter](#page-96-2), and [Mirror-](#page-101-1)

LIN and CAN(-FD) frames mirrored to a CAN(-FD) bus are sent directly with identical data. In case of CAN(-FD), the CAN ID is preserved, but can be remapped to avoid ID conflicts on the destination bus. LIN PIDs, on the other hand, always need to be mapped to appropriate CAN IDs. To avoid ID conflicts, mirrored frames could use

When frames are mirrored to a FlexRay bus, an IP bus (Ethernet), or a proprietary bus connected as CDD, the source frames are packed into a larger frame using the protocol specified in section [7.4.2.](#page-33-0) When routing to a FlexRay bus, only those FlexRay frames can be routed that are small enough to fit into the destination FlexRay frame reduced

This section contains description of auxiliary functionality of the Bus Mirroring module.

The Bus Mirroring module is initialized via [Mirror\\_Init](#page-55-4), and de-initialized via [Mir](#page-55-5)[ror\\_DeInit](#page-55-5). Except for [Mirror\\_GetVersionInfo](#page-56-3) and [Mirror\\_Init](#page-55-4), the API functions of the Bus Mirroring module may only be called after the module has been

<span id="page-20-4"></span>**[SWS\_Mirror\_00002]** dA call to [Mirror\\_Init](#page-55-4) initializes all internal variables and sets the Bus Mirroring module to the initialized state.c*[\(SRS\\_Mirror\\_00005,](#page-14-2) [SRS\\_BSW\\_-](#page-14-3)*

<span id="page-20-5"></span>**[SWS\_Mirror\_00003]** dA call to [Mirror\\_DeInit](#page-55-5) sets the Bus Mirroring module back

<span id="page-20-2"></span>**[SWS\_Mirror\_00004]** dIf development error reporting is enabled via [MirrorDevEr](#page-84-0)[rorDetect](#page-84-0), the Bus Mirroring module shall call Det\_ReportError with the error code [Mirror.MIRROR\\_E\\_UNINIT](#page-51-7) when any API other than [Mirror\\_Init](#page-55-4) or [Mirror\\_GetVersionInfo](#page-56-3) is called in uninitialized state.c*[\(SRS\\_BSW\\_00350,](#page-14-4) [SRS\\_-](#page-14-5)*

<span id="page-20-3"></span>**[SWS\_Mirror\_00005]** dWhen [Mirror\\_Init](#page-55-4) is called in initialized state, the Bus Mirroring module shall not re-initialize its internal variables. It shall instead call Det\_ReportError with the error code [Mirror.MIRROR\\_E\\_REINIT](#page-51-8) if development error reporting is enabled (see [MirrorDevErrorDetect](#page-84-0)).c*[\(SRS\\_BSW\\_00350\)](#page-14-4)*

21 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

[SourceFlexRayFilter](#page-101-1)) or at runtime (see chapter [8\)](#page-53-0).

ranges of extended CAN IDs.

by the protocol overhead.

<span id="page-20-0"></span>**7.2 Module Handling**

<span id="page-20-1"></span>**7.2.1 Initialization**

properly initialized.

to the uninitialized state.c*[\(SRS\\_Mirror\\_00012\)](#page-17-0)*

*[00406\)](#page-14-3)*

*[BSW\\_00450\)](#page-14-5)*

<span id="page-21-0"></span>**7.2.2 Timing Related Functionality**

<span id="page-21-1"></span>**7.2.3 Selection of Active Source Buses**

information from this source bus.

*[\(SRS\\_Mirror\\_00010\)](#page-17-1)*

[\[SWS\\_Mirror\\_00011\]](#page-21-9)).

(see [\[SWS\\_Mirror\\_00014\]](#page-21-7)).

*[00005\)](#page-14-2)*

<span id="page-21-2"></span>**7.2.4 Switching the Destination Bus**

No source bus is enabled.c*[\(SRS\\_Mirror\\_00005\)](#page-14-2)*

been updated for the first time.c*[\(SRS\\_Mirror\\_00010\)](#page-17-1)*

[tion](#page-70-3) for timing related purposes.c*[\(SRS\\_BSW\\_00478\)](#page-14-6)*

[Mirror\\_MainFunction](#page-70-3).

To be able to measure times, the Bus Mirroring module is triggered cyclically via the

<span id="page-21-3"></span>**[SWS\_Mirror\_00006]** dThe Bus Mirroring module shall use the [Mirror\\_MainFunc-](#page-70-3)

<span id="page-21-5"></span>**[SWS\_Mirror\_00013]** dUpon initialization, the Bus Mirroring module shall be inactive.

To start the Bus Mirroring module, one of the configured source buses (see [Mirror-](#page-87-3)[SourceNetwork](#page-87-3)) has to be activated. This will start collection of frames and status

<span id="page-21-7"></span>**[SWS\_Mirror\_00014]** dWhen a source bus is enabled using [Mirror\\_Start-](#page-64-2)[SourceNetwork](#page-64-2), frame and status acquisition from that bus shall be started, and the state of the source bus shall be reset such that it is reported directly after it has

<span id="page-21-8"></span>**[SWS\_Mirror\_00015]** dWhen a source bus is disabled using [Mirror\\_Stop-](#page-65-3)[SourceNetwork](#page-65-3), frame and status acquisition from that bus shall be stopped. Already collected frames shall still be transmitted to the destination bus.c*[\(SRS\\_Mirror\\_00010\)](#page-17-1)*

<span id="page-21-6"></span>**[SWS\_Mirror\_00012]** dWhen [Mirror\\_Offline](#page-62-2) is called, all sources buses shall be deactivated, the destination bus shall be reset to the [MirrorInitialDestNet](#page-86-1)[workRef](#page-86-1), all statically configured filters shall be disabled, and all other filters shall be removed. Any mirrored frames still waiting for transmission shall be discarded.c

Source buses are also disabled when the destination network is changed (see

<span id="page-21-4"></span>**[SWS\_Mirror\_00009]** dUpon initialization, the destination bus ([MirrorDestNet](#page-104-2)[work](#page-104-2)) referenced by [MirrorInitialDestNetworkRef](#page-86-1) is selected.c*[\(SRS\\_Mirror\\_-](#page-14-2)*

Destination frames and status information will not be sent before the mirroring is started

<span id="page-21-9"></span>**[SWS\_Mirror\_00011]** dWhen the destination bus is changed using [Mirror\\_-](#page-63-2) [SwitchDestNetwork](#page-63-2), all source buses shall be disabled, all statically configured

22 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

To stop the mirroring, the application may call [Mirror\\_Offline](#page-62-2) at any time.

filters shall be disabled, and all other filters shall be removed. Mirrored frames that

This ensures that the selection of information sent to a destination bus has to be chosen specifically for that bus type. Otherwise, switching to a different destination bus could

The destination bus is reset when the mirroring is stopped (see [\[SWS\\_Mirror\\_00012\]](#page-21-6)).

Frame filters can be configured statically (see [MirrorSourceCanFilter](#page-89-2), [Mirror-](#page-96-2)[SourceLinFilter](#page-96-2), and [MirrorSourceFlexRayFilter](#page-101-1)) or added dynamically at

<span id="page-22-2"></span>**[SWS\_Mirror\_00016]** dUpon initialization, all statically configured filters of the Bus Mirroring module are disabled, and no dynamic filters are available.c*[\(SRS\\_Mirror\\_00005\)](#page-14-2)*

Statically configured filters can be explicitly activated and deactivated using [Mirror\\_-](#page-57-1) [SetStaticFilterState](#page-57-1). Dynamic filters can be added at run-time, using one of the bus specific [Mirror\\_Add...Filter](#page-58-2) services (e.g. [Mirror\\_AddCanMaskFilter](#page-58-3)), and removed again by calling [Mirror\\_RemoveFilter](#page-61-3) with the filter ID returned by the [Mirror\\_Add...Filter](#page-58-2) service. Filters are also deactivated/removed when mirroring is stopped (see [\[SWS\\_Mirror\\_00012\]](#page-21-6)) or when the destination network is changed (see

<span id="page-22-3"></span>**[SWS\_Mirror\_00017]** dWhile a filter is active (statically configured and activated by [Mirror\\_SetStaticFilterState](#page-57-1) or dynamically added using one of the bus specific [Mirror\\_Add...Filter](#page-58-2) services), all frames from the corresponding source bus that

This means that no frames from a source bus are mirrored as long as no filters are

<span id="page-22-4"></span>**[SWS\_Mirror\_00018]** dWhen a statically configured filter is deactivated by [Mirror\\_-](#page-57-1) [SetStaticFilterState](#page-57-1) or a dynamically added filter is removed by [Mirror\\_Re](#page-61-3)[moveFilter](#page-61-3), frames that have been accepted before the deactivation/removal shall

The Bus Mirroring module supports CAN, LIN, and FlexRay as source buses. To acquire frames and state information of these buses, the Bus Mirroring module interacts with the corresponding bus interface modules. Reported frames are then filtered before

23 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

are still waiting for transmission shall be discarded.c*[\(SRS\\_Mirror\\_00013\)](#page-18-0)*

easily overload that bus, especially if it is another internal bus.

<span id="page-22-0"></span>**7.2.5 Controlling Frame Filters**

[\[SWS\\_Mirror\\_00011\]](#page-21-9)).

active.

run-time separately for each source bus.

match the filter shall be mirrored.c*[\(SRS\\_Mirror\\_00007\)](#page-15-0)*

still be mirrored to the destination bus.c*[\(SRS\\_Mirror\\_00007\)](#page-15-0)*

<span id="page-22-1"></span>**7.3 Access to Source Buses**

they are mirrored to the destination bus.

<span id="page-23-3"></span>**[SWS\_Mirror\_00166]** dThe Bus Mirroring module shall call interfaces of the CAN, LIN, and FlexRay Interface modules only from within the same partition, to which the ComM-Channel referenced by [MirrorSourceNetwork](#page-87-3) is assigned to.c*[\(SRS\\_BSW\\_00459\)](#page-14-7)*

The Bus Mirroring module accesses the CAN bus through the CAN Interface module (CanIf). After the Bus Mirroring module starts the mirroring of a CAN bus, the CAN Interface module reports received and transmitted CAN frames to the Bus Mirroring module. The CAN bus state is polled cyclically from the [Mirror\\_MainFunction](#page-70-3).

After initialization, the CAN Interface module does not report any frames to the Bus

<span id="page-23-5"></span>**[SWS\_Mirror\_00019]** dWhen [Mirror\\_StartSourceNetwork](#page-64-2) is called to start a CAN source bus, the Bus Mirroring module shall call CanIf\_EnableBusMirroring with MirroringActive set to TRUE to start reporting of received and transmitted

[Mirror\\_StartSourceNetwork](#page-64-2) receives a ComMChannelId as [network](#page-64-3), while CanIf\_EnableBusMirroring expects a CanIfCtrlId as ControllerId. The translation of the one to the other can be determined at generation time by following the references from the ComMChannelId to the CanIfCtrlId through the ECU

<span id="page-23-6"></span>**[SWS\_Mirror\_00020]** dWhen [Mirror\\_StopSourceNetwork](#page-65-3) is called to stop a CAN source bus, the Bus Mirroring module shall call CanIf\_EnableBusMirroring with MirroringActive set to FALSE to stop reporting of received and transmitted CAN

The CAN Interface module reports both received and transmitted CAN frames with a call to [Mirror\\_ReportCanFrame](#page-67-3). Received frames are reported from the reception interrupt or task, while transmitted frames are reported from the transmission confir-

<span id="page-23-4"></span>**[SWS\_Mirror\_00167]** dThe Bus Mirroring module shall apply appropriate mechanisms to allow calls of [Mirror\\_ReportCanFrame](#page-67-3) from the partition to which the ComM-Channel referenced by [MirrorComMNetworkHandleRef](#page-88-0) is assigned to, e.g. by pro-

24 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

CAN frames from the corresponding CAN controller.c*[\(SRS\\_Mirror\\_00010\)](#page-17-1)*

frames from the corresponding CAN controller.c*[\(SRS\\_Mirror\\_00010\)](#page-17-1)*

<span id="page-23-0"></span>**7.3.1 Access to CAN**

Mirroring module.

configuration.

<span id="page-23-1"></span>**7.3.1.1 CAN Source Bus Activation**

<span id="page-23-2"></span>**7.3.1.2 CAN Frame Acquisition**

viding a satellite in this partition.c*[\(SRS\\_BSW\\_00459\)](#page-14-7)*

mation interrupt or task.

For each reported CAN frame, the CAN Interface module provides information about the receiving CAN controller, about the CAN ID, the CAN ID type (extended or standard), and the CAN frame type (CAN-FD or CAN 2.0), and the length and the actual

<span id="page-24-2"></span>**[SWS\_Mirror\_00021]** dWhen [Mirror\\_ReportCanFrame](#page-67-3) is called to report a received or transmitted CAN frame, the Bus Mirroring module shall match the [canId](#page-67-4) containing the actual CAN ID, the ID type, and the frame type against all active statically configured and dynamically added filters of the corresponding source bus. If the CAN frame matches at least one filter, it is accepted by the Bus Mirroring module.c

When mirroring to a FlexRay, an IP, or a proprietary destination bus, the source bus is identified by a network ID, but [Mirror\\_ReportCanFrame](#page-67-3) reports the [control](#page-67-5)[lerId](#page-67-5). The translation of the one to the other can be determined at generation time by following the references from the CanIfCtrlId to the [MirrorNetworkId](#page-88-1) through

<span id="page-24-3"></span>**[SWS\_Mirror\_00022]** dA CAN mask filter statically configured as [MirrorSource-](#page-90-1)[CanFilterMask](#page-90-1) matches the reported [canId](#page-67-4), if this [canId](#page-67-4) masked by the [Mir](#page-91-0)[rorSourceCanFilterCanIdMask](#page-91-0) equals the [MirrorSourceCanFilterCanId-](#page-91-1)

<span id="page-24-4"></span>**[SWS\_Mirror\_00023]** dA CAN mask filter dynamically added by a call to [Mirror\\_-](#page-58-3) [AddCanMaskFilter](#page-58-3) matches the reported [canId](#page-67-4), if this [canId](#page-67-4) masked by the [mask](#page-58-4)

<span id="page-24-5"></span>**[SWS\_Mirror\_00024]** dA CAN range filter statically configured as [MirrorSource-](#page-89-3)[CanFilterRange](#page-89-3) matches the reported [canId](#page-67-4), if the value of this [canId](#page-67-4) is greater than or equal to the [MirrorSourceCanFilterLower](#page-90-2) and smaller than or equal to

<span id="page-24-6"></span>**[SWS\_Mirror\_00025]** dA CAN range filter dynamically added by a call to [Mirror\\_Ad](#page-58-2)[dCanRangeFilter](#page-58-2) matches the reported [canId](#page-67-4), if the value of this [canId](#page-67-4) is greater than or equal to the [lowerId](#page-58-6) and smaller than or equal to the [upperId](#page-58-7).c*[\(SRS\\_Mir-](#page-15-0)*

<span id="page-24-7"></span>**[SWS\_Mirror\_00026]** dThe Bus Mirroring module shall poll the status of each active CAN source bus by cyclically calling CanIf\_GetControllerMode and CanIf\_GetTrcvMode from the [Mirror\\_MainFunction](#page-70-3). If the returned ControllerModePtr is CAN\_CS\_STARTED and the returned TransceiverModePtr is CANTRCV\_TRCVMODE\_NORMAL, the reported CAN source bus state shall be

25 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

payload of the frame.

*[\(SRS\\_Mirror\\_00006,](#page-14-8) [SRS\\_Mirror\\_00007\)](#page-15-0)*

<span id="page-24-0"></span>**7.3.1.3 CAN Frame Filters**

[Code](#page-91-1).c*[\(SRS\\_Mirror\\_00007\)](#page-15-0)*

*[ror\\_00007\)](#page-15-0)*

equals the [id](#page-58-5).c*[\(SRS\\_Mirror\\_00007\)](#page-15-0)*

<span id="page-24-1"></span>**7.3.1.4 CAN Status Acquisition**

the ECU configuration via [MirrorComMNetworkHandleRef](#page-88-0).

the [MirrorSourceCanFilterUpper](#page-90-3).c*[\(SRS\\_Mirror\\_00007\)](#page-15-0)*

set to online, otherwise to offline. If the bus is online, the Bus Mirroring module shall call CanIf\_GetControllerErrorState, and if the returned ErrorStatePtr is CAN\_ERRORSTATE\_PASSIVE or CAN\_ERRORSTATE\_BUSOFF, the reported CAN source bus state shall be set to error passive or bus-off, respectively. Additionally, if the bus is online, the Bus Mirroring module shall also call CanIf\_GetControllerTxErrorCounter, and add the returned TxErrorCounterPtr to the reported CAN source bus state.c*[\(SRS\\_Mirror\\_00008,](#page-15-1) [SRS\\_Mirror\\_-](#page-17-2)*

The APIs CanIf\_GetControllerMode and CanIf\_GetControllerErrorState expect a ControllerId, and CanIf\_GetTrcvMode expects a TransceiverId, but a network ID is required to report the status to the output bus. The translation of the ones to the other can be determined at generation time by following the references from the CanIfCtrlId and CanTrcvChannelId, respectively, to the [MirrorNetworkId](#page-88-1)

The Bus Mirroring module accesses the LIN bus through the LIN Interface module (LinIf). After the Bus Mirroring module starts the mirroring of a LIN bus, the LIN Interface module reports received and transmitted LIN frames to the Bus Mirroring module. The LIN bus state is partially reported together with the LIN frames, and partially polled

After initialization, the LIN Interface module does not report any frames to the Bus

<span id="page-25-3"></span>**[SWS\_Mirror\_00027]** dWhen [Mirror\\_StartSourceNetwork](#page-64-2) is called to start a LIN source bus, the Bus Mirroring module shall call LinIf\_EnableBusMirroring with MirroringActive set to TRUE to start reporting of received and transmitted LIN

<span id="page-25-4"></span>**[SWS\_Mirror\_00028]** dWhen [Mirror\\_StopSourceNetwork](#page-65-3) is called to stop a LIN source bus, the Bus Mirroring module shall call LinIf\_EnableBusMirroring with MirroringActive set to FALSE to stop reporting of received and transmitted LIN

The LIN Interface module reports both received and transmitted LIN frames with a call to [Mirror\\_ReportLinFrame](#page-67-6). Received and transmitted frames are reported from the LIN schedule processing after the corresponding status check has been executed.

26 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

through the ECU configuration via [MirrorComMNetworkHandleRef](#page-88-0).

*[00009\)](#page-17-2)*

<span id="page-25-0"></span>**7.3.2 Access to LIN**

Mirroring module.

cyclically from the [Mirror\\_MainFunction](#page-70-3).

frames from that bus.c*[\(SRS\\_Mirror\\_00010\)](#page-17-1)*

frames from that bus.c*[\(SRS\\_Mirror\\_00010\)](#page-17-1)*

<span id="page-25-2"></span>**7.3.2.2 LIN Frame Acquisition**

<span id="page-25-1"></span>**7.3.2.1 LIN Source Bus Activation**

<span id="page-26-2"></span>**[SWS\_Mirror\_00168]** dThe Bus Mirroring module shall apply appropriate mechanisms to allow calls of [Mirror\\_ReportLinFrame](#page-67-6) from the partition to which the ComM-Channel referenced by [MirrorComMNetworkHandleRef](#page-95-0) is assigned to, e.g. by pro-

For each reported LIN frame, the LIN Interface module provides information about the receiving bus, about the protected ID (PID), the length, and the actual payload of the

<span id="page-26-3"></span>**[SWS\_Mirror\_00029]** dWhen [Mirror\\_ReportLinFrame](#page-67-6) is called to report a received or transmitted LIN frame, the Bus Mirroring module shall extract the frame ID from the reported [pid](#page-68-1) and match it against all active statically configured and dynamically added filters of the corresponding source bus. If the LIN frame matches at least one filter, it is accepted by the Bus Mirroring module.c*[\(SRS\\_Mirror\\_00006,](#page-14-8) [SRS\\_Mir-](#page-15-0)*

The frame ID of a LIN frame is calculated from the PID by removing the two most

<span id="page-26-4"></span>**[SWS\_Mirror\_00030]** dA LIN mask filter statically configured as [MirrorSourceLin-](#page-98-1)[FilterMask](#page-98-1) matches the reported frame ID, if this ID masked by the [Mir](#page-99-1)[rorSourceLinFilterLinIdMask](#page-99-1) equals the [MirrorSourceLinFilterLinId-](#page-98-2)

<span id="page-26-5"></span>**[SWS\_Mirror\_00031]** dA LIN mask filter dynamically added by a call to [Mirror\\_-](#page-59-2) [AddLinMaskFilter](#page-59-2) matches the reported frame ID, if this ID masked by the [mask](#page-60-1)

<span id="page-26-6"></span>**[SWS\_Mirror\_00032]** dA LIN range filter statically configured as [MirrorSourceLin-](#page-96-3)[FilterRange](#page-96-3) matches the reported frame ID, if the value of this ID is greater than or equal to the [MirrorSourceLinFilterLower](#page-97-0) and smaller than or equal to the

<span id="page-26-7"></span>**[SWS\_Mirror\_00033]** dA LIN range filter dynamically added by a call to [Mirror\\_-](#page-59-3) [AddLinRangeFilter](#page-59-3) matches the reported frame ID, if the value of this ID is greater than or equal to the [lowerId](#page-59-4) and smaller than or equal to the [upperId](#page-59-5).c*[\(SRS\\_-](#page-15-0)*

<span id="page-26-8"></span>**[SWS\_Mirror\_00034]** dThe Bus Mirroring module shall evaluate the [status](#page-68-2) reported by [Mirror\\_ReportLinFrame](#page-67-6). If it is LIN\_TX\_HEADER\_ERROR, LIN\_TX\_ERROR, LIN\_RX\_ERROR, or LIN\_RX\_NO\_RESPONSE, the reported LIN source bus state shall be set to header transmission error, transmission error, reception error, or no re-

27 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

viding a satellite in this partition.c*[\(SRS\\_BSW\\_00459\)](#page-14-7)*

frame, and about the reception or transmission status.

*[ror\\_00007\)](#page-15-0)*

significant bits.

*[Mirror\\_00007\)](#page-15-0)*

<span id="page-26-0"></span>**7.3.2.3 LIN Frame Filters**

[Code](#page-98-2).c*[\(SRS\\_Mirror\\_00007\)](#page-15-0)*

equals the [id](#page-60-2).c*[\(SRS\\_Mirror\\_00007\)](#page-15-0)*

<span id="page-26-1"></span>**7.3.2.4 LIN Status Acquisition**

[MirrorSourceLinFilterUpper](#page-97-1).c*[\(SRS\\_Mirror\\_00007\)](#page-15-0)*

sponse.c*[\(SRS\\_Mirror\\_00008,](#page-15-1) [SRS\\_Mirror\\_00009\)](#page-17-2)*

<span id="page-27-3"></span>**[SWS\_Mirror\_00035]** dThe Bus Mirroring module shall poll the status of each active LIN source bus by cyclically calling LinIf\_GetTrcvMode from the [Mirror\\_MainFunction](#page-70-3). If the returned TransceiverModePtr is LIN-TRCV\_TRCV\_MODE\_NORMAL, the reported LIN source bus state shall be set to online,

The Bus Mirroring module accesses the FlexRay bus through the FlexRay Interface module (FrIf). After the Bus Mirroring module starts the mirroring of a FlexRay bus, the FlexRay Interface module reports received and transmitted FlexRay frames to the Bus Mirroring module. The FlexRay bus state is polled cyclically from the [Mirror\\_-](#page-70-3) [MainFunction](#page-70-3). A FlexRay source bus corresponds to a FlexRay cluster, which can

After initialization, the FlexRay Interface module does not report any frames to the Bus

<span id="page-27-4"></span>**[SWS\_Mirror\_00036]** dWhen [Mirror\\_StartSourceNetwork](#page-64-2) is called to start a FlexRay source bus, the Bus Mirroring module shall call FrIf\_EnableBusMirroring with FrIf\_MirroringActive set to TRUE to start reporting of received and transmitted FlexRay frames from the corresponding

[Mirror\\_StartSourceNetwork](#page-64-2) receives a ComMChannelId as [network](#page-64-3), while FrIf\_EnableBusMirroring expects a FrIfClstIdx as FrIf\_ClstIdx. The translation of the one to the other can be determined at generation time by following the references from the ComMChannelId to the the related FrIfClstIdx through the

<span id="page-27-5"></span>**[SWS\_Mirror\_00037]** dWhen [Mirror\\_StopSourceNetwork](#page-65-3) is called to stop a FlexRay source bus, the Bus Mirroring module shall call FrIf\_EnableBusMirroring with FrIf\_MirroringActive set to FALSE to stop reporting of received and transmitted FlexRay frames from the corresponding

The FlexRay Interface module reports both received and transmitted FlexRay frames with a call to [Mirror\\_ReportFlexRayFrame](#page-68-3). Received and transmitted frames are reported from the job list execution function or the transmit function of the FlexRay

28 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

otherwise to offline.c*[\(SRS\\_Mirror\\_00008,](#page-15-1) [SRS\\_Mirror\\_00009\)](#page-17-2)*

<span id="page-27-0"></span>**7.3.3 Access to FlexRay**

Mirroring module.

ECU configuration.

Interface.

be connected to several controllers.

<span id="page-27-1"></span>**7.3.3.1 FlexRay Source Bus Activation**

FlexRay cluster.c*[\(SRS\\_Mirror\\_00010\)](#page-17-1)*

FlexRay cluster.c*[\(SRS\\_Mirror\\_00010\)](#page-17-1)*

<span id="page-27-2"></span>**7.3.3.2 FlexRay Frame Acquisition**

<span id="page-28-2"></span>**[SWS\_Mirror\_00169]** dThe Bus Mirroring module shall apply appropriate mechanisms to allow calls of [Mirror\\_ReportFlexRayFrame](#page-68-3) from the partition to which the ComMChannel referenced by [MirrorComMNetworkHandleRef](#page-101-2) is assigned to, e.g.

For each reported FlexRay frame, the FlexRay Interface module provides information about the receiving FlexRay controller and about the slot ID and cycle, the length and

<span id="page-28-3"></span>**[SWS\_Mirror\_00038]** dWhen [Mirror\\_ReportFlexRayFrame](#page-68-3) is called to report a received or transmitted FlexRay frame ([txConflict](#page-68-4) is reported as FALSE), the Bus Mirroring module shall match the [slotId](#page-68-5) and [cycle](#page-68-6) against all active statically configured and dynamically added filters of the corresponding source bus. If the FlexRay frame matches at least one filter, it is accepted by the Bus Mirroring module.c*[\(SRS\\_-](#page-14-8)*

On the destination bus, the source bus is identified by a network ID, but [Mirror\\_-](#page-68-3) [ReportFlexRayFrame](#page-68-3) reports the [controllerId](#page-68-7). The translation of the one to the other can be determined at generation time by following the references from the FrIfCtrlIdx to the [MirrorNetworkId](#page-100-2) through the ECU configuration via [Mirror-](#page-101-2)

<span id="page-28-4"></span>**[SWS\_Mirror\_00039]** dA FlexRay filter statically configured as [MirrorSource-](#page-101-1)[FlexRayFilter](#page-101-1) matches the reported [slotId](#page-68-5) and [cycle](#page-68-6) if the [slotId](#page-68-5) is greater than or equal to the [MirrorSourceFlexRayFilterLowerSlot](#page-103-0) and smaller than or equal to the [MirrorSourceFlexRayFilterUpperSlot](#page-104-3) and if the [cycle](#page-68-6) modulo [MirrorSourceFlexRayFilterCycleRepetition](#page-102-0) is greater than or equal to the [MirrorSourceFlexRayFilterLowerBaseCycle](#page-103-1) and smaller than or equal to the

<span id="page-28-5"></span>**[SWS\_Mirror\_00040]** dA FlexRay filter dynamically added by a call to [Mirror\\_-](#page-60-3) [AddFlexRayFilter](#page-60-3) matches the reported [slotId](#page-68-5) and [cycle](#page-68-6) if the [slotId](#page-68-5) is greater than or equal to the [lowerSlotId](#page-60-4) and smaller than or equal to the [upper-](#page-60-5)[SlotId](#page-60-5) and if the [cycle](#page-68-6) modulo [cycleRepetition](#page-61-4) is greater than or equal to the [lowerBaseCycle](#page-60-6) and smaller than or equal to the [upperBaseCycle](#page-60-7).c*[\(SRS\\_Mir-](#page-15-0)*

<span id="page-28-6"></span>**[SWS\_Mirror\_00041]** dWhen [Mirror\\_ReportFlexRayFrame](#page-68-3) is called to report a transmission conflict ([txConflict](#page-68-4) is reported as TRUE), the Bus Mirroring module shall match the [slotId](#page-68-5) and [cycle](#page-68-6) against all active statically configured and dynamically added filters. If it matches at least one filter, the reported FlexRay source bus

29 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

[MirrorSourceFlexRayFilterUpperBaseCycle](#page-103-2).c*[\(SRS\\_Mirror\\_00007\)](#page-15-0)*

the actual payload of the frame, and information about transmission conflicts.

by providing a satellite in this partition.c*[\(SRS\\_BSW\\_00459\)](#page-14-7)*

*[Mirror\\_00006,](#page-14-8) [SRS\\_Mirror\\_00007\)](#page-15-0)*

[ComMNetworkHandleRef](#page-101-2).

*[ror\\_00007\)](#page-15-0)*

<span id="page-28-0"></span>**7.3.3.3 FlexRay Frame Filters**

<span id="page-28-1"></span>**7.3.3.4 FlexRay Status Acquisition**

state for that frame shall be set to transmission conflict.c*[\(SRS\\_Mirror\\_00008,](#page-15-1) [SRS\\_-](#page-17-2)*

The callback [Mirror\\_ReportFlexRayFrame](#page-68-3) reports a [controllerId](#page-68-7) and the API FrIf\_GetPOCStatus expects a FrIf\_CtrlIdx, but a network ID is required to report the status to the output bus. The translation of the one to the other can be determined at generation time by following the references from the FrIfCtrlIdx to the [MirrorNetworkId](#page-88-1) through the ECU configuration via [MirrorComMNetworkHan-](#page-88-0)

<span id="page-29-2"></span>**[SWS\_Mirror\_00146]** dWhen [Mirror\\_ReportFlexRayChannelStatus](#page-69-2) is called to report the FlexRay channel state, the Bus Mirroring module shall compare the reported states with the previously reported states. It the states differ in Bit 1 (vSS!SyntaxError), Bit 2 (vSS!ContentError), and/or Bit 4 (vSS!Bviolation), the Bus Mirroring module shall update the reported FlexRay source bus state accordingly.c*[\(SRS\\_Mirror\\_00008,](#page-15-1)*

The callback [Mirror\\_ReportFlexRayChannelStatus](#page-69-2) reports a [clusterId](#page-69-3) and the API FrIf\_GetState expects a FrIf\_ClstIdx, but a network ID is required to report the status to the output bus. The translation of the one to the other can be determined at generation time by following the references from the FrIfClstIdx to the [MirrorNetworkId](#page-100-2) through the ECU configuration via [MirrorComMNetworkHan-](#page-101-2)

<span id="page-29-1"></span>**[SWS\_Mirror\_00042]** dThe Bus Mirroring module shall poll the status of each active FlexRay source bus by cyclically calling FrIf\_GetState from the [Mir](#page-70-3)[ror\\_MainFunction](#page-70-3). If the returned FrIf\_StatePtr is FRIF\_STATE\_ONLINE, the reported FlexRay source bus state shall be set to online, otherwise to offline. If the bus is online, the Bus Mirroring module shall also call FrIf\_GetPOCStatus for each controller connected to the FlexRay cluster. If the returned Fr\_POCStateType is FR\_POCSTATE\_NORMAL\_ACTIVE for all controllers, the reported source bus state shall be synchronous and normal active; if Fr\_POCStateType is FR\_POCSTATE\_NORMAL\_PASSIVE for at least one controller, the reported source bus state shall be synchronous but not normal active; if Fr\_POCStateType is in any other state for at least one controller, the reported source bus state shall be neither synchronous nor normal active.c*[\(SRS\\_Mirror\\_00008,](#page-15-1) [SRS\\_-](#page-17-2)*

When mirroring to a FlexRay destination bus, an IP destination bus like Ethernet, or a proprietary network connected as CDD, the Bus Mirroring module applies a protocol to

The first section of this chapter (section [7.4.1\)](#page-30-0) defines how the Bus Mirroring module places the source frames onto a destination frame using the mirroring protocol, and

30 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

pack several smaller frames into one large frame of the destination bus.

how the queueing is applied before transmitting a destination frames.

*[Mirror\\_00009\)](#page-17-2)*

[dleRef](#page-88-0).

[dleRef](#page-101-2).

*[Mirror\\_00009\)](#page-17-2)*

<span id="page-29-0"></span>**7.4 Mirroring to FlexRay, IP, and CDD**

*[SRS\\_Mirror\\_00009\)](#page-17-2)*

The second section (section [7.4.2\)](#page-33-0) shows the exact layout of the protocol and the

This section describes how to handle the mirroring protocol, which is defined in section

<span id="page-30-2"></span>**[SWS\_Mirror\_00043]** dWhen the Bus Mirroring module is initialized or when [Mir](#page-63-2)[ror\\_SwitchDestNetwork](#page-63-2) is called to activate a FlexRay ([MirrorDestNetwork-](#page-106-1)[FlexRay](#page-106-1)), IP ([MirrorDestNetworkIp](#page-108-1)), or proprietary ([MirrorDestNetworkCdd](#page-110-1)) destination bus, the Bus Mirroring module shall activate a new destination frame buffer

<span id="page-30-3"></span>**[SWS\_Mirror\_00044]** dWhen the first data item is added to an empty destination frame buffer (as described in [\[SWS\\_Mirror\\_00045\]](#page-30-4), [\[SWS\\_Mirror\\_00046\]](#page-31-1), or [\[SWS\\_Mirror\\_00047\]](#page-31-2)) the Bus Mirroring module shall first write the header to the buffer

The [ProtocolVersion](#page-34-4) field shall be set to 1, the [SequenceNumber](#page-35-9) to the incremented [SequenceNumber](#page-35-9) of the last destination frame, the [HeaderTimestamp](#page-35-10) shall be filled with the information returned by StbM\_GetCurrentTime, and the [DataL-](#page-35-11)

If the optional configuration parameter [MirrorDestTransmissionDeadline](#page-109-0) is configured, the Bus Mirroring module shall start the transmission timeout timer.c*[\(SRS\\_Mir-](#page-15-1)*

<span id="page-30-4"></span>**[SWS\_Mirror\_00045]** dWhen a source frame has been received as described in [\[SWS\\_Mirror\\_00021\]](#page-24-2), [\[SWS\\_Mirror\\_00029\]](#page-26-3), or [\[SWS\\_Mirror\\_00038\]](#page-28-3), the Bus Mirroring module shall create a new data item and place it as at the end of the currently active destination frame buffer in the layout defined by [\[SWS\\_Mirror\\_00064\]](#page-36-4), and it shall add

The [Timestamp](#page-36-2) field of the new data item shall be set to the difference between the time stamp contained in the header and the current time acquired using StbM\_GetCurrentTime expressed in multiples of 10 µs, the [FrameIDAvailable](#page-37-13) and [PayloadAvailable](#page-37-14) bits shall be set to 1, and the fields [NetworkType](#page-37-15), [Net](#page-38-8)[workID](#page-38-8), [FrameID](#page-42-3), [PayloadLength](#page-44-9), and [Payload](#page-44-10) shall be set according to the re-

If the reported source bus state changed since the last transmission of a source frame, the [NetworkStateAvailable](#page-37-16) bit shall be set to 1 and the [NetworkState](#page-38-9) field to the reported source bus state. Otherwise, the [NetworkStateAvailable](#page-37-16) bit shall be

31 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

set to 0 and the [NetworkState](#page-38-9) field shall be omitted.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

meaning and usage of the fields in the protocol.

and reset the [SequenceNumber](#page-35-9) to 0.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

the size of the new data item to the header field [DataLength](#page-35-11).

in the layout defined by [\[SWS\\_Mirror\\_00055\]](#page-34-2).

[ength](#page-35-11) field shall be set to 0.

*[ror\\_00008\)](#page-15-1)*

ceived source frame.

<span id="page-30-0"></span>**7.4.1 Handling of Destination Frames**

[7.4.2.](#page-33-0)

<span id="page-30-1"></span>**7.4.1.1 Creation**

<span id="page-31-1"></span>**[SWS\_Mirror\_00046]** dWhen a new FlexRay transmission conflict was reported as described in [\[SWS\\_Mirror\\_00041\]](#page-28-6), the Bus Mirroring module shall create a new data item and place it at the end of the currently active destination frame buffer in the layout defined by [\[SWS\\_Mirror\\_00064\]](#page-36-4), and it shall add the size of the new data item to the

The [Timestamp](#page-36-2) field of the data item shall be set to the difference between the time stamp contained in the header and the current time acquired using StbM\_GetCurrentTime expressed in multiples of 10 µs, the [FrameIDAvailable](#page-37-13) and [NetworkStateAvailable](#page-37-16) bits shall be set to 1, and the fields [NetworkType](#page-37-15), [NetworkID](#page-38-8), and [FrameID](#page-42-3) shall be set according to the reported transmission conflict.

The [PayloadAvailable](#page-37-14) bit shall be set to 0, and the fields [PayloadLength](#page-44-9) and

Each reported FlexRay transmission conflict invalidates a preceding FlexRay frame. The invalidated FlexRay frame could be located in another destination frame than the

<span id="page-31-2"></span>**[SWS\_Mirror\_00047]** dWhen the reported source bus state has changed and if no source frame is received from the same source bus within one main function cycle, the Bus Mirroring module shall create a new data item and place it at the end of the currently active destination frame buffer in the layout defined by [\[SWS\\_Mirror\\_00064\]](#page-36-4),

The [Timestamp](#page-36-2) field of the data item shall be set to the difference between the time stamp contained in the header and the current time acquired using StbM\_GetCurrentTime expressed in multiples of 10 µs. The [Network-](#page-37-16)[StateAvailable](#page-37-16) bit shall be set to 1, the fields [NetworkType](#page-37-15) and [NetworkID](#page-38-8) shall be set according to the reported source bus, and the [NetworkState](#page-38-9) field shall be set

Depending on the currently reported source bus state, the [FrameIDAvailable](#page-37-13) shall be set to 1 or 0. In the first case, the [FrameID](#page-42-3) shall be set according to the reported

The [PayloadAvailable](#page-37-14) bit shall be set to 0, and the fields [PayloadLength](#page-44-9) and

Section [7.4.2.2.7](#page-38-1) lists the error codes that can be reported in the [NetworkState](#page-38-9) field

<span id="page-31-3"></span>**[SWS\_Mirror\_00048]** dWhen a data item does not fit in the remaining space of the currently active destination frame buffer, the Bus Mirroring module shall place this buffer in the queue and activate a new destination frame buffer. The data item shall then be

32 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

source bus, and in the latter case the [FrameID](#page-42-3) shall be omitted.

placed in the new buffer.c*[\(SRS\\_Mirror\\_00008,](#page-15-1) [SRS\\_Mirror\\_00013\)](#page-18-0)*

[Payload](#page-44-10) shall be omitted.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

and describes the necessity to provide the [FrameID](#page-42-3).

and it shall add the size of the new data item to the header field [DataLength](#page-35-11).

The [NetworkState](#page-38-9) field shall be set to the reported source bus state.

[Payload](#page-44-10) shall be omitted.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

corresponding transmission conflict.

to the reported source bus state.

<span id="page-31-0"></span>**7.4.1.2 Queueing**

header field [DataLength](#page-35-11).

<span id="page-32-1"></span>**[SWS\_Mirror\_00049]** dWhen the relative time stamp of a data item exceeds 655.35 ms, the Bus Mirroring module shall place the currently active destination frame buffer in the queue and activate a new destination frame buffer. The data item shall then be placed

<span id="page-32-2"></span>**[SWS\_Mirror\_00050]** dIf the optional configuration parameter [MirrorDestTrans](#page-109-0)[missionDeadline](#page-109-0) is configured and the transmission timeout expires, the Bus Mirroring module shall place the currently active destination frame buffer in the queue and

The size of the queue for the serialized destination frames is determined by the configuration parameter [MirrorDestQueueSize](#page-108-2), the size of the queue elements by the

<span id="page-32-5"></span>**[SWS\_Mirror\_00113]** dIf a destination frame cannot be placed in the queue because the queue is already full, the Bus Mirroring module shall drop that destination frame, report the runtime error [Mirror.MIRROR\\_E\\_QUEUE\\_OVERRUN](#page-51-9), and shall set (to 1) the Frames Lost bit of the [NetworkState](#page-38-9) of the next data item created in the currently

<span id="page-32-3"></span>**[SWS\_Mirror\_00051]** dTo initiate the transmission of a queued serialized destination frame, the Bus Mirroring module shall call PduR\_MirrorTransmit with PduInfoPtr->MetaDataPtr set to the NULL\_PTR and PduInfoPtr->SduLength set to the actually written part of the destination frame. If [MirrorDestPduUsesTrig](#page-112-0)[gerTransmit](#page-112-0) is enabled, PduInfoPtr->SduDataPtr shall be set to the NULL\_PTR, otherwise to the used part of the queued destination frame.c*[\(SRS\\_Mirror\\_00013\)](#page-18-0)*

A NULL\_PTR for PduInfoPtr->SduDataPtr ensures that the destination bus interface module (FrIf, SoAd, or a CDD) fetches the destination frame using [Mirror\\_-](#page-70-4)

<span id="page-32-6"></span>**[SWS\_Mirror\_00150]** dIf the PduR\_MirrorTransmit returns E\_NOT\_OK, the Bus Mirroring module shall immediately remove the destination frame from the queue, shall report the runtime error [Mirror.MIRROR\\_E\\_TRANSMIT\\_FAILED](#page-51-10), and shall set (to 1) the Frames Lost bit of the [NetworkState](#page-38-9) of the next data item created in the currently

<span id="page-32-4"></span>**[SWS\_Mirror\_00053]** dThe Bus Mirroring module shall initiate the transmission of queued serialized destination frames from the [Mirror\\_MainFunction](#page-70-3) and from the

To enable a suitable throughput on a FlexRay destination bus, the [MirrorDestNet-](#page-106-1)

33 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

This ensures that queued destination frames are transmitted as fast as possible.

active a new destination frame buffer.c*[\(SRS\\_Mirror\\_00008,](#page-15-1) [SRS\\_Mirror\\_00013\)](#page-18-0)*

in the new buffer.c*[\(SRS\\_Mirror\\_00008,](#page-15-1) [SRS\\_Mirror\\_00013\)](#page-18-0)*

PduLength of the Pdu referenced by [MirrorDestPduRef](#page-113-1).

active destination frame buffer.c*[\(SRS\\_Mirror\\_00013\)](#page-18-0)*

active destination frame buffer.c*[\(SRS\\_Mirror\\_00013\)](#page-18-0)*

[Mirror\\_TxConfirmation](#page-69-4) callback.c*[\(SRS\\_Mirror\\_00013\)](#page-18-0)*

[workFlexRay](#page-106-1) may contain a set of [MirrorDestPdu](#page-111-1)s.

<span id="page-32-0"></span>**7.4.1.3 Transmission**

[TriggerTransmit](#page-70-4).

<span id="page-33-6"></span>**[SWS\_Mirror\_00160]** dIf a set of [MirrorDestPdu](#page-111-1)s is configured for a [MirrorDest-](#page-106-1)[NetworkFlexRay](#page-106-1), the Bus Mirroring module shall use the PDUs of this set in arbitrary

The [SequenceNumber](#page-35-9) together with the [Timestamp](#page-36-2) of the data items will ensure that

<span id="page-33-1"></span>**[SWS\_Mirror\_00052]** dIn case the active destination channel is [MirrorDestNet](#page-108-1)[workIp](#page-108-1) or [MirrorDestNetworkCdd](#page-110-1), the Bus Mirroring module shall not transmit the next serialized destination frame before the previous destination frame has been

<span id="page-33-7"></span>**[SWS\_Mirror\_00161]** dIn case the active destination channel is [MirrorDestNet](#page-106-1)[workFlexRay](#page-106-1), the Bus Mirroring module shall not transmit the next serialized destination frame using the same [MirrorDestPdu](#page-111-1) before the previous transmission of that [MirrorDestPdu](#page-111-1) has been confirmed by a call to [Mirror\\_TxConfirmation](#page-69-4).c

<span id="page-33-2"></span>**[SWS\_Mirror\_00054]** dWhen [Mirror\\_TriggerTransmit](#page-70-4) is called for a serialized destination frame, the Mirror module shall copy the used part of the queued destination frame to [PduInfoPtr-](#page-70-5)>SduDataPtr and update [PduInfoPtr-](#page-70-5)>SduLength

<span id="page-33-3"></span>**[SWS\_Mirror\_00151]** dIf the [PduInfoPtr-](#page-70-5)>SduLength provided by [Mirror\\_-](#page-70-4) [TriggerTransmit](#page-70-4) is too small for the currently transmitted serialized destination frame, the Bus Mirroring module shall remove the destination frame from the queue, shall report the runtime error [Mirror.MIRROR\\_E\\_TRANSMIT\\_FAILED](#page-51-10), shall set (to 1) the Frames Lost bit of the [NetworkState](#page-38-9) of the next data item created in the currently active serialized destination frame buffer, and shall return E\_NOT\_OK to stop this

<span id="page-33-4"></span>**[SWS\_Mirror\_00152]** dWhen [Mirror\\_TxConfirmation](#page-69-4) is called to report the successful or failed transmission of a serialized destination frame, the Bus Mirroring mod-

<span id="page-33-5"></span>**[SWS\_Mirror\_00153]** dIf the [Mirror\\_TxConfirmation](#page-69-4) reports the failed transmission of a serialized destination frame ([result](#page-69-5) is E\_NOT\_OK), the Bus Mirroring module shall report the runtime error [Mirror.MIRROR\\_E\\_TRANSMIT\\_FAILED](#page-51-10), and shall set (to 1) the Frames Lost bit of the [NetworkState](#page-38-9) of the next data item created in the

The protocol that is applied by the Bus Mirroring module for IP, FlexRay, and proprietary destination buses is shown in [Figure](#page-34-5) [7.2,](#page-34-5) in this example for an Ethernet destination

34 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

ule shall remove the destination frame from the queue.c*[\(SRS\\_Mirror\\_00013\)](#page-18-0)*

currently active destination frame buffer.c*[\(SRS\\_Mirror\\_00013\)](#page-18-0)*

confirmed by a call to [Mirror\\_TxConfirmation](#page-69-4).c*[\(SRS\\_Mirror\\_00013\)](#page-18-0)*

order.c*[\(SRS\\_Mirror\\_00013\)](#page-18-0)*

*[\(SRS\\_Mirror\\_00013\)](#page-18-0)*

accordingly.c*[\(SRS\\_Mirror\\_00013\)](#page-18-0)*

transmission.c*[\(SRS\\_Mirror\\_00013\)](#page-18-0)*

<span id="page-33-0"></span>**7.4.2 Mirroring Protocol**

bus.

a tester can sort them correctly.

<span id="page-34-5"></span>**Figure 7.2: Bus Mirroring Serialization Protocol**

The protocol consists of a header (see section [7.4.2.1\)](#page-34-0) followed by several data items

In the tables and descriptions of this section, the byte numbers increase in the same sequence as the bytes are transmitted on the destination bus, starting from 0. The bit numbers decrease, the most significant bit of a byte being bit 7 and the least significant

<span id="page-34-6"></span>**Figure 7.3: Bus Mirroring Protocol Header**

<span id="page-34-2"></span>**[SWS\_Mirror\_00055]** dThe header of a Bus Mirroring destination frame shall contain

The fields of the header are described in detail in the following subsections.

<span id="page-34-3"></span>**[SWS\_Mirror\_00056]** dThe [ProtocolVersion](#page-34-4) shall indicate the layout of the header and the data items. The layout currently defined in this section is identified by [Proto](#page-34-4)[colVersion](#page-34-4) 1. The range [2 . . 127] is reserved for future extensions of the AUTOSAR

35 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

Every destination frame starts with a header, which is shown in [Figure](#page-34-6) [7.3.](#page-34-6)

(see section [7.4.2.2\)](#page-36-0).

<span id="page-34-0"></span>**7.4.2.1 Header Layout**

the following fields in this order:

1. [ProtocolVersion](#page-34-4)

2. [SequenceNumber](#page-35-9)

3. [HeaderTimestamp](#page-35-10)

<span id="page-34-4"></span><span id="page-34-1"></span>**7.4.2.1.1 ProtocolVersion**

4. [DataLength](#page-35-11)

c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

bit 0.

defined protocol, the range [128 . . 255] is available for customer specific protocols.c

The protocol version allows the tester tool to interpret the protocol correctly, and to

<span id="page-35-3"></span>**[SWS\_Mirror\_00057]** dThe width of the [ProtocolVersion](#page-34-4) field shall be 8 bits.c

<span id="page-35-4"></span>**[SWS\_Mirror\_00058]** dThe [SequenceNumber](#page-35-9) shall increase with each transmission of a destination frame. After initialization or after switching the destination bus with

<span id="page-35-5"></span>**[SWS\_Mirror\_00059]** dThe width of the [SequenceNumber](#page-35-9) field shall be 8 bits.c

This means that the [SequenceNumber](#page-35-9) will wrap around to 0 after it reached 255. A

<span id="page-35-6"></span>**[SWS\_Mirror\_00060]** dThe [HeaderTimestamp](#page-35-10) shall reflect the time when collection of data items into the destination frame started. This time shall be given as the absolute number of seconds and nanoseconds since January 1st of 1970.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

<span id="page-35-7"></span>**[SWS\_Mirror\_00061]** dThe width of the [HeaderTimestamp](#page-35-10) field shall be 10 bytes, the layout is shown in [Table](#page-35-12) [7.1.](#page-35-12) The elements of the the [HeaderTimestamp](#page-35-10) field

<span id="page-35-10"></span>**HeaderTimestamp**

<span id="page-35-11"></span>**Table 7.1: Layout of [HeaderTimestamp](#page-35-10)**

<span id="page-35-8"></span>**[SWS\_Mirror\_00062]** dThe [DataLength](#page-35-11) shall give the number of bytes following the header. It is the sum of the length of all data items in the destination frame.c*[\(SRS\\_-](#page-15-1)*

36 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Byte 5**

Seconds (48 bits, MSB first) Nanoseconds (32 bits, MSB first)

**Byte 6**

**Byte 7**

**Byte 8**

**Byte 9**

[Mirror\\_SwitchDestNetwork](#page-63-2), it shall start from 0.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

tester has to cope with this behavior and still sort the frames correctly.

shall be encoded in network byte order (MSB first).c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

**Byte 4**

**Byte 3**

The sequence number allows the tester tool to identify lost destination frames.

*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

<span id="page-35-12"></span>**Byte 0**

<span id="page-35-9"></span><span id="page-35-0"></span>**7.4.2.1.2 SequenceNumber**

<span id="page-35-1"></span>**7.4.2.1.3 HeaderTimestamp**

**Byte 1**

<span id="page-35-2"></span>**7.4.2.1.4 DataLength**

*[Mirror\\_00008\)](#page-15-1)*

**Byte 2**

enable different layouts of the protocol.

<span id="page-36-3"></span>**[SWS\_Mirror\_00063]** dThe width of the [DataLength](#page-35-11) field shall be 16 bits. It shall be

<span id="page-36-6"></span>**Figure 7.4: Bus Mirroring Protocol Data Item**

<span id="page-36-4"></span>**[SWS\_Mirror\_00064]** dData items of a Bus Mirroring destination frame shall contain

The fields of the data item are described in detail in the following subsections.

<span id="page-36-5"></span>**[SWS\_Mirror\_00065]** dThe [Timestamp](#page-36-2) shall reflect the temporal offset of the source frame reception from the [HeaderTimestamp](#page-35-10), i.e. the time that passed since collection

37 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

encoded in network byte order (MSB first).c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

Every source frame is placed in a data item, which is shown in [Figure](#page-36-6) [7.4.](#page-36-6)

<span id="page-36-0"></span>**7.4.2.2 Data Item Layout**

the following fields in this order:

3. [FrameIDAvailable](#page-37-13)

4. [PayloadAvailable](#page-37-14)

7. [NetworkState](#page-38-9) (optional)

9. [PayloadLength](#page-44-9) (optional)

8. [FrameID](#page-42-3) (optional)

10. [Payload](#page-44-10) (optional)

c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

<span id="page-36-2"></span><span id="page-36-1"></span>**7.4.2.2.1 Timestamp**

5. [NetworkType](#page-37-15)

6. [NetworkID](#page-38-8)

2. [NetworkStateAvailable](#page-37-16)

1. [Timestamp](#page-36-2)

of data items into the destination frame started. It shall be given in multiples of 10 µs.c

<span id="page-37-4"></span>**[SWS\_Mirror\_00066]** dThe width of the [Timestamp](#page-36-2) field shall be 16 bits. It shall be

<span id="page-37-5"></span>**[SWS\_Mirror\_00067]** dThe [NetworkStateAvailable](#page-37-16) shall indicate whether the field [NetworkState](#page-38-9) is present in the data item. If [NetworkStateAvailable](#page-37-16) is 1, that field shall be present. If it is 0, that field shall be omitted.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

<span id="page-37-6"></span>**[SWS\_Mirror\_00068]** dThe width of the [NetworkStateAvailable](#page-37-16) field shall be 1

<span id="page-37-7"></span>**[SWS\_Mirror\_00069]** dThe [FrameIDAvailable](#page-37-13) shall indicate whether the field [FrameID](#page-42-3) is present in the data item. If [FrameIDAvailable](#page-37-13) is 1, that field shall

<span id="page-37-8"></span>**[SWS\_Mirror\_00070]** dThe width of the [FrameIDAvailable](#page-37-13) field shall be 1 bit.c

<span id="page-37-9"></span>**[SWS\_Mirror\_00071]** dThe [PayloadAvailable](#page-37-14) shall indicate whether the fields [PayloadLength](#page-44-9) and [Payload](#page-44-10) are present in the data item. If [PayloadAvailable](#page-37-14) is 1, these fields shall be present. If it is 0, these fields shall be omitted.c*[\(SRS\\_Mirror\\_-](#page-15-1)*

<span id="page-37-10"></span>**[SWS\_Mirror\_00072]** dThe width of the [PayloadAvailable](#page-37-14) field shall be 1 bit.c

<span id="page-37-11"></span>**[SWS\_Mirror\_00073]** dThe [NetworkType](#page-37-15) shall indicate the type of the source bus.c

<span id="page-37-12"></span>**[SWS\_Mirror\_00074]** dThe width of the [NetworkType](#page-37-15) field shall be 5 bits, the possible values are shown in [Table](#page-38-10) [7.2.](#page-38-10) The range [5 . . 15] is reserved for future extensions of the AUTOSAR defined protocol, the range [16 . . 31] is available for customer specific

38 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

be present. If it is 0, that field shall be omitted.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

encoded in network byte order (MSB first).c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

bit.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

<span id="page-37-15"></span><span id="page-37-3"></span>**7.4.2.2.5 NetworkType**

bus types.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

*[00008\)](#page-15-1)*

<span id="page-37-13"></span><span id="page-37-1"></span>**7.4.2.2.3 FrameIDAvailable**

<span id="page-37-14"></span><span id="page-37-2"></span>**7.4.2.2.4 PayloadAvailable**

<span id="page-37-16"></span><span id="page-37-0"></span>**7.4.2.2.2 NetworkStateAvailable**

<span id="page-38-10"></span>*Invalid* 0 **Network Type Numeri-**

CAN 1 LIN 2 FlexRay 3 Ethernet 4 **Table 7.2: Values of [NetworkType](#page-37-15)**

<span id="page-38-8"></span><span id="page-38-0"></span>**7.4.2.2.6 NetworkID**

<span id="page-38-9"></span><span id="page-38-1"></span>**7.4.2.2.7 NetworkState**

*[ror\\_00008\)](#page-15-1)*

*[ror\\_00008\)](#page-15-1)*

**cal**

on the same [NetworkType](#page-37-15).c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

[StateAvailable](#page-37-16).c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

<span id="page-38-2"></span>**[SWS\_Mirror\_00075]** dThe [NetworkID](#page-38-8) shall identify a bus of a certain [NetworkType](#page-37-15) uniquely, i.e. the same [NetworkID](#page-38-8) can appear on different [NetworkTypes](#page-37-15), but not

<span id="page-38-3"></span>**[SWS\_Mirror\_00076]** dThe width of the [NetworkID](#page-38-8) field shall be 8 bits.c*[\(SRS\\_Mir-](#page-15-1)*

<span id="page-38-4"></span>**[SWS\_Mirror\_00077]** dThe [NetworkState](#page-38-9) shall provide information about the source bus state. It shall only be present when the source bus state has changed since the last time it was reported, the presence shall be indicated by [Network-](#page-37-16)

<span id="page-38-5"></span>**[SWS\_Mirror\_00078]** dThe width of the [NetworkState](#page-38-9) field shall be 8 bits, the layout is bus specific and is defined separately for each bus as [NetworkStateCAN](#page-39-6),

<span id="page-38-6"></span>**[SWS\_Mirror\_00079]** dBit 7 (the most significant bit) of the [NetworkState](#page-38-9) shall always contain the Frames Lost state. This is a sporadic error that is not related to the source frame that is reported in the same data item, but shall not be reported in a separate data item. The Frames Lost state shall be set once to 1 after one or more source frames that passed the filters were lost because the queue of the destination bus was full or the transmission failed. Afterwards it shall be set to 0 again.c*[\(SRS\\_Mir-](#page-15-1)*

<span id="page-38-7"></span>**[SWS\_Mirror\_00080]** dBit 6 of the [NetworkState](#page-38-9) shall always contain the Bus Online state. This is a continuous state that is not related to the source frame that is reported in the same data item, and may also be reported in a data item where the [FrameIDA](#page-37-13)[vailable](#page-37-13) and [PayloadAvailable](#page-37-14) fields are set to 0. The Bus Online state shall be set to 1 when the source bus is online, i.e. when both the controller and the transceiver

39 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

are able to communicate. Otherwise it shall be set to 0.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

[NetworkStateLIN](#page-39-7), and [NetworkStateFlexRay](#page-40-6).c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

<span id="page-39-0"></span>**7.4.2.2.7.1 NetworkStateCAN**

Bus Online

to 0.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

Frames Lost

<span id="page-39-1"></span>**7.4.2.2.7.2 NetworkStateLIN**

Bus Online

They shall always be set to 0.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

Frames Lost

The layout of the [NetworkState](#page-38-9) for a CAN bus is shown in [Table](#page-39-8) [7.3.](#page-39-8)

Error-Passive

[vailable](#page-37-13) and [PayloadAvailable](#page-37-14) fields are set to 0.

[able](#page-37-13) and [PayloadAvailable](#page-37-14) fields are set to 0.

<span id="page-39-8"></span>**NetworkState Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

**Table 7.3: Layout of CAN [NetworkState](#page-38-9)**

<span id="page-39-2"></span>**[SWS\_Mirror\_00081]** dBit 5 of the [NetworkStateCAN](#page-39-6) shall contain the Error-Passive state. This is a continuous state that is not related to the source frame that is reported in the same data item, and may also be reported in a data item where the [FrameIDA-](#page-37-13)

The Error-Passive state shall be set to 1 when the CAN controller is in the Error-Passive state, and to 0 when it is in the Error-Active or Bus-Off state.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

<span id="page-39-3"></span>**[SWS\_Mirror\_00082]** dBit 4 of the [NetworkStateCAN](#page-39-6) shall contain the Bus-Off state. This is a continuous state that is not related to the source frame that is reported in the same data item, and may also be reported in a data item where the [FrameIDAvail-](#page-37-13)

The Bus-Off state shall be set to 1 when the CAN controller is in the Bus-Off state, and

<span id="page-39-4"></span>**[SWS\_Mirror\_00083]** dBits 3 – 0 of the [NetworkStateCAN](#page-39-6) shall contain the Tx error counter of the can controller divided by 8. This is a continuous state that is not related to the source frame that is reported in the same data item, and may also be reported in a data item where the [FrameIDAvailable](#page-37-13) and [PayloadAvailable](#page-37-14) fields are set

<span id="page-39-9"></span>**NetworkState Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

Tx Error

**Table 7.4: Layout of LIN [NetworkState](#page-38-9)**

<span id="page-39-5"></span>**[SWS\_Mirror\_00084]** dBits 5 and 4 of the [NetworkStateLIN](#page-39-7) are currently reserved.

40 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

Tx Error Rx Error Rx No

Response

to 0 when it is in the Error-Active or Error-Passive state.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

The layout of the [NetworkState](#page-38-9) for a LIN bus is shown in [Table](#page-39-9) [7.4.](#page-39-9)

<span id="page-39-7"></span>*reserved* Header

<span id="page-39-6"></span>Bus-Off Tx error counter, divided by 8

<span id="page-40-1"></span>**[SWS\_Mirror\_00085]** dBit 3 of the [NetworkStateLIN](#page-39-7) shall contain the Header Tx Error state. This is an error that is related to the source frame that is reported in the

The Header Tx Error state shall be set to 1 when the LIN controller detected an error during transmission of a LIN header. Otherwise it shall be set to 0.c*[\(SRS\\_Mirror\\_-](#page-15-1)*

<span id="page-40-2"></span>**[SWS\_Mirror\_00086]** dBit 2 of the [NetworkStateLIN](#page-39-7) shall contain the Tx Error state. This is an error that is related to the source frame that is reported in the same data item.

The Tx Error state shall be set to 1 when the LIN controller detected an error during

<span id="page-40-3"></span>**[SWS\_Mirror\_00087]** dBit 1 of the [NetworkStateLIN](#page-39-7) shall contain the Rx Error state. This is an error that is related to the source frame that is reported in the same

The Rx Error state shall be set to 1 when the LIN controller detected an error during

<span id="page-40-4"></span>**[SWS\_Mirror\_00088]** dBit 0 of the [NetworkStateLIN](#page-39-7) shall contain the Header Rx No Response state. This is an error that is related to the source frame that is reported

The Rx No Response state shall be set to 1 when the LIN controller did not receive the expected LIN frame after transmission of a LIN header. Otherwise it shall be set to 0.c

<span id="page-40-7"></span>**NetworkState Bit 7 Bit 6 Bit 5 Bit 4 Bit 3 Bit 2 Bit 1 Bit 0**

**Table 7.5: Layout of FlexRay [NetworkState](#page-38-9)**

<span id="page-40-5"></span>**[SWS\_Mirror\_00089]** dBit 5 of the [NetworkStateFlexRay](#page-40-6) shall contain the Bus Synchronous state. This is a continuous state that is not related to the source frame that is reported in the same data item, and may also be reported in a data item where

The Bus Synchronous state shall be set to 1 when all FlexRay controllers connected to that bus are synchronous to the network time. Otherwise it shall be set to 0.c*[\(SRS\\_-](#page-15-1)*

41 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

Syntax Error

Content Error

Boundary Violation

Tx Conflict

transmission of a LIN frame. Otherwise it shall be set to 0.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

reception of a LIN frame. Otherwise it shall be set to 0.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

The layout of the [NetworkState](#page-38-9) for a FlexRay bus is shown in [Table](#page-40-7) [7.5.](#page-40-7)

<span id="page-40-6"></span>Normal Active

the [FrameIDAvailable](#page-37-13) and [PayloadAvailable](#page-37-14) fields are set to 0.

same data item.

*[00008\)](#page-15-1)*

data item.

in the same data item.

*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

Frames Lost

*[Mirror\\_00008\)](#page-15-1)*

<span id="page-40-0"></span>**7.4.2.2.7.3 NetworkStateFlexRay**

Bus Online Bus Synchronous

<span id="page-41-0"></span>**[SWS\_Mirror\_00090]** dBit 4 of the [NetworkStateFlexRay](#page-40-6) shall contain the Normal Active state. This is a continuous state that is not related to the source frame that is reported in the same data item, and may also be reported in a data item where the

The Normal Active state shall be set to 1 when all FlexRay controllers connected to that bus are synchronous and in the normal active state. Otherwise it shall be set to

<span id="page-41-1"></span>**[SWS\_Mirror\_00091]** dBit 3 of the [NetworkStateFlexRay](#page-40-6) shall contain the Syntax Error state. This is an aggregated error flag of the FlexRay channels that is related to the channel assignment of the [FrameID](#page-42-3), but not to a source frame and its [FrameID](#page-42-3) that is reported in the same data item. It may also be reported in a data item where the [PayloadAvailable](#page-37-14) field is set to 0 and the [FrameIDAvailable](#page-37-13) is set to 1 with the

The Syntax Error state shall be set to 1 once after a FlexRay controller detected a

<span id="page-41-2"></span>**[SWS\_Mirror\_00092]** dBit 2 of the [NetworkStateFlexRay](#page-40-6) shall contain the Content Error state. This is an aggregated error flag of the FlexRay channels that is related to the channel assignment of the [FrameID](#page-42-3), but not to a source frame and its [FrameID](#page-42-3) that is reported in the same data item. It may also be reported in a data item where the [PayloadAvailable](#page-37-14) field is set to 0 and the [FrameIDAvailable](#page-37-13) is set to 1 with the

The Content Error state shall be set to 1 once after a FlexRay controller detected a

<span id="page-41-3"></span>**[SWS\_Mirror\_00093]** dBit 1 of the [NetworkStateFlexRay](#page-40-6) shall contain the Boundary Violation state. This is an aggregated error flag of the FlexRay channels that is related to the channel assignment of the [FrameID](#page-42-3), but not to a source frame and its [FrameID](#page-42-3) that is reported in the same data item. It may also be reported in a data item where the [PayloadAvailable](#page-37-14) field is set to 0 and the [FrameIDAvailable](#page-37-13) is set to

The Boundary Violation state shall be set to 1 once after a FlexRay controller detected

<span id="page-41-4"></span>**[SWS\_Mirror\_00094]** dBit 0 of the [NetworkStateFlexRay](#page-40-6) shall contain the Tx Conflict state. This is an error that is related to the previous source frame that was reported with the same [FrameID](#page-42-3) and is always reported in a data item where the [FrameIDA-](#page-37-13)

The Tx Conflict state shall be set to 1 when a FlexRay controller detected a transmis-

42 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

a boundary violation. Otherwise it shall be set to 0.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

[vailable](#page-37-13) field is set to 1 and the [PayloadAvailable](#page-37-14) field is set to 0.

sion conflict. Otherwise it shall be set to 0.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

[FrameIDAvailable](#page-37-13) and [PayloadAvailable](#page-37-14) fields are set to 0.

syntax error. Otherwise it shall be set to 0.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

content error. Otherwise it shall be set to 0.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

0.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

slot valid flag of the [FrameID](#page-42-3) set to 0.

slot valid flag of the [FrameID](#page-42-3) set to 0.

1 with the slot valid flag of the [FrameID](#page-42-3) set to 0.

**Byte 1 Byte 2 Byte 3**

CAN ID (Bits 15 .. 8)

CAN ID (Bits 7 .. 0)

<span id="page-42-4"></span>**[SWS\_Mirror\_00095]** dThe [FrameID](#page-42-3) shall provide the identification of the source frame. This identification shall be unique for one source bus identified by [Network-](#page-37-15)[Type](#page-37-15) and [NetworkID](#page-38-8). The [FrameID](#page-42-3) may be omitted when reporting a source bus state change, the presence shall be indicated by [FrameIDAvailable](#page-37-13).c*[\(SRS\\_Mir-](#page-15-1)*

<span id="page-42-5"></span>**[SWS\_Mirror\_00096]** dThe width and layout of the [FrameID](#page-42-3) field is bus specific and is defined separately for each bus as [FrameIDCAN](#page-42-11), [FrameIDLIN](#page-42-12), and [FrameID-](#page-43-7)

<span id="page-42-11"></span>**FrameID**

**Table 7.6: Layout of CAN [FrameID](#page-42-3)**

The layout of the [FrameIDCAN](#page-42-11) corresponds to the Can\_IdType provided by [Mir-](#page-67-3)

<span id="page-42-6"></span>**[SWS\_Mirror\_00097]** dThe width of the [FrameIDCAN](#page-42-11) field shall be 4 bytes.c*[\(SRS\\_-](#page-15-1)*

<span id="page-42-7"></span>**[SWS\_Mirror\_00098]** dBit 7 of Byte 0 of the [FrameIDCAN](#page-42-11) shall be set to 1 for an

<span id="page-42-8"></span>**[SWS\_Mirror\_00099]** dBit 6 of Byte 0 of the [FrameIDCAN](#page-42-11) shall be set to 1 for a CAN-

<span id="page-42-9"></span>**[SWS\_Mirror\_00100]** dBit 5 of Byte 0 of the [FrameIDCAN](#page-42-11) is currently reserved. It shall

<span id="page-42-10"></span>**[SWS\_Mirror\_00101]** dBits 4 – 0 of Byte 0 and Bytes 1 – 3 of the [FrameIDCAN](#page-42-11) shall contain the CAN ID of the reported CAN frame in network byte order (MSB first).c

43 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

Extended CAN ID and to 0 for a Standard CAN ID.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

FD frame and to 0 for a CAN 2.0 frame.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

The layout of the [FrameID](#page-42-3) for a LIN bus is shown in [Table](#page-43-8) [7.7.](#page-43-8)

CAN ID (Bits 23 .. 16)

The layout of the [FrameID](#page-42-3) for a CAN bus is shown in [Table](#page-42-13) [7.6.](#page-42-13)

(Bits 28 .. 24)

*res.* CAN ID

<span id="page-42-3"></span><span id="page-42-0"></span>**7.4.2.2.8 FrameID**

[FlexRay](#page-43-7).c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

<span id="page-42-13"></span>**Byte 0 Bit 7 Bit 6 Bit 5 Bits 4 .. 0**

always be set 0.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

<span id="page-42-1"></span>**7.4.2.2.8.1 FrameIDCAN**

FD/ 2.0

[ror\\_ReportCanFrame](#page-67-3).

*[Mirror\\_00008\)](#page-15-1)*

*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

<span id="page-42-12"></span><span id="page-42-2"></span>**7.4.2.2.8.2 FrameIDLIN**

*[ror\\_00008\)](#page-15-1)*

Ext.ID/ Std.ID

**Byte 1 Byte 2**

Cycle

Slot ID (Bits 7 .. 0)

<span id="page-43-8"></span>**FrameID Byte 0** LIN PID **Table 7.7: Layout of LIN [FrameID](#page-42-3)**

reported LIN frame.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

<span id="page-43-0"></span>**7.4.2.2.8.3 FrameIDFlexRay**

Channel A

by [Mirror\\_ReportFlexRayFrame](#page-68-3).

always be set to 1.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

*[Mirror\\_00008\)](#page-15-1)*

Channel B

<span id="page-43-1"></span>**[SWS\_Mirror\_00102]** dThe width of the [FrameIDLIN](#page-42-12) field shall be 1 byte.c*[\(SRS\\_-](#page-15-1)*

<span id="page-43-2"></span>**[SWS\_Mirror\_00103]** dByte 0 of the [FrameIDLIN](#page-42-12) shall contain the LIN PID of the

<span id="page-43-7"></span>**FrameID**

**Table 7.8: Layout of FlexRay [FrameID](#page-42-3)**

<span id="page-43-3"></span>**[SWS\_Mirror\_00104]** dThe width of the [FrameIDFlexRay](#page-43-7) field shall be 3 bytes.c

<span id="page-43-4"></span>**[SWS\_Mirror\_00105]** dBits 7 – 6 of Byte 0 of the [FrameIDFlexRay](#page-43-7) shall contain the channel assignment of the reported FlexRay frame. Bit 7 shall be set to 1 if the reported FlexRay frame is available on channel B of the FlexRay controller, otherwise it shall be set to 0. Bit 6 shall be set to 1 if the reported FlexRay frame is available on channel A of the FlexRay controller, otherwise it shall be set to 0. A reported FlexRay frame is either assigned exclusively to channel A or B or to both channels.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

This layout of the channel assignment corresponds to the Fr\_ChannelType reported

<span id="page-43-5"></span>**[SWS\_Mirror\_00106]** dBits 5 – 4 of Byte 0 of the [FrameIDFlexRay](#page-43-7) are currently

<span id="page-43-6"></span>**[SWS\_Mirror\_00159]** dBit 3 of Byte 0 of the [FrameIDFlexRay](#page-43-7) shall contain a flag indicating whether the reported slot ID and cycle are valid (flag is 1) or unused (flag is 0). It shall only be set to 0 when an aggregated error of the FlexRay channels is reported independently of a source frame or transmission conflict. Otherwise it shall

44 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

Slot ID (Bits 10 .. 8)

Valid

<span id="page-43-9"></span>The layout of the [FrameID](#page-42-3) for a FlexRay bus is shown in [Table](#page-43-9) [7.8.](#page-43-9)

**Byte 0 Bit 7 Bit 6 Bit 5 .. 4 Bit 3 Bits 2 .. 0**

reserved. They shall always be set 0.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

*reserved* Slot

<span id="page-44-3"></span>**[SWS\_Mirror\_00107]** dBits 2 – 0 of Byte 0 and Byte 1 of the [FrameIDFlexRay](#page-43-7) shall contain the slot ID of the reported FlexRay frame in network byte order (MSB first).c

<span id="page-44-4"></span>**[SWS\_Mirror\_00108]** dByte 2 of the [FrameIDFlexRay](#page-43-7) shall contain the cycle in

Please note: For received frames and for frames sent in the static segment, the cycle is always reliable. For frames sent in the dynamic segment, the actual cycle cannot be known in advance, because the frame might not be transmitted in the planned cycle.

<span id="page-44-5"></span>**[SWS\_Mirror\_00109]** dThe [PayloadLength](#page-44-9) shall provide the length of the payload of the source frame. It may be omitted when reporting a source bus state change, the

<span id="page-44-6"></span>**[SWS\_Mirror\_00110]** dThe width of the [PayloadLength](#page-44-9) field shall be 8 bits.c*[\(SRS\\_-](#page-15-1)*

<span id="page-44-7"></span>**[SWS\_Mirror\_00111]** dThe [Payload](#page-44-10) shall provide the actual payload of the source frame. It may be omitted when reporting a source bus state change, the presence shall

<span id="page-44-8"></span>**[SWS\_Mirror\_00112]** dThe width of the [Payload](#page-44-10) field shall correspond to the reported source frame. The maximum values are 8 bytes for LIN and CAN 2.0, 64 bytes for

When mirroring to a CAN destination bus, the Bus Mirroring module sends received CAN and LIN frames directly to the destination bus, though possibly with a changed

This chapter defines how the Bus Mirroring module translates CAN IDs and queues the source frames and how it creates and queues status frames before transmitting them

45 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

CAN ID to avoid conflicts with regular messages on the destination bus.

presence shall be indicated by [PayloadAvailable](#page-37-14).c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

be indicated by [PayloadAvailable](#page-37-14).c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

CAN-FD, and 254 for FlexRay.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

which the reported FlexRay frame was sent or received.c*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

*[\(SRS\\_Mirror\\_00008\)](#page-15-1)*

<span id="page-44-9"></span><span id="page-44-0"></span>**7.4.2.2.9 PayloadLength**

*[Mirror\\_00008\)](#page-15-1)*

<span id="page-44-10"></span><span id="page-44-1"></span>**7.4.2.2.10 Payload**

<span id="page-44-2"></span>**7.5 Mirroring to CAN**

on the destination bus.

<span id="page-45-0"></span>**7.5.1 Handling of Source Frames**

transmitted on the destination CAN bus.

[pingDestBaseId](#page-93-3).c*[\(SRS\\_Mirror\\_00015\)](#page-18-1)*

2.0).c*[\(SRS\\_Mirror\\_00015\)](#page-18-1)*

<span id="page-45-3"></span>**7.5.1.1.2 ID Mapping on LIN**

<span id="page-45-2"></span>**7.5.1.1.1 ID Mapping on CAN**

tively.

IDs.

<span id="page-45-1"></span>**7.5.1.1 ID Mapping**

This section describes how to process and transmit the source frames that were received from the CAN and LIN bus as described in sections [7.3.1.2](#page-23-2) and [7.3.2.2,](#page-25-2) respec-

Usually, CAN source frames can be transmitted unchanged on the destination bus,

But sometimes, it is hard to find a consecutive sequence of unused CAN IDs for mapping of the LIN PIDs, or the same CAN ID is also used by frames that are usually

In these cases, certain CAN IDs and LIN PIDs have to be remapped to special CAN

<span id="page-45-4"></span>**[SWS\_Mirror\_00114]** dIf the [canId](#page-67-4) of a CAN source frame matches the [Mirror-](#page-92-1)[SourceCanSingleIdMappingSourceCanId](#page-92-1) of a [MirrorSourceCanSingleI](#page-92-2)[dMapping](#page-92-2), the destination frame shall be transmitted with the [MirrorSourceCanS-](#page-92-3)

<span id="page-45-5"></span>**[SWS\_Mirror\_00115]** dIf the [canId](#page-67-4) of a CAN source frame masked by the [Mirror-](#page-94-2)[SourceCanMaskBasedIdMappingSourceCanIdMask](#page-94-2) of a [MirrorSourceCan-](#page-93-1)[MaskBasedIdMapping](#page-93-1) matches the [MirrorSourceCanMaskBasedIdMapping-](#page-93-2)[SourceCanIdCode](#page-93-2) of that mapping, the CAN destination frame shall be transmitted with the masked [canId](#page-67-4) added to the [MirrorSourceCanMaskBasedIdMap-](#page-93-3)

<span id="page-45-6"></span>**[SWS\_Mirror\_00116]** dIf the [canId](#page-67-4) of a CAN source frame matches neither a [Mir](#page-92-2)[rorSourceCanSingleIdMapping](#page-92-2) nor a [MirrorSourceCanMaskBasedIdMap](#page-93-1)[ping](#page-93-1), the CAN destination frame shall be transmitted with the original [canId](#page-67-4), i.e. identical CAN ID, ID type (Extended or Standard), and frame type (CAN-FD or CAN

<span id="page-45-7"></span>**[SWS\_Mirror\_00117]** dIf the frame ID extracted from the [pid](#page-68-1) of a LIN source frame matches the [MirrorSourceLinToCanIdMappingLinId](#page-100-3) of a [MirrorSourceLin-](#page-99-2)[ToCanIdMapping](#page-99-2), the CAN destination frame shall be transmitted with the [Mirror-](#page-99-3)

46 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

[SourceLinToCanIdMappingCanId](#page-99-3) of that mapping.c*[\(SRS\\_Mirror\\_00015\)](#page-18-1)*

[ingleIdMappingDestCanId](#page-92-3) of that mapping.c*[\(SRS\\_Mirror\\_00015\)](#page-18-1)*

while the PIDs of LIN source frames have to be mapped to a range of CAN ID.

<span id="page-46-6"></span>**[SWS\_Mirror\_00118]** dIf the frame ID extracted from the [pid](#page-68-1) of a LIN source frame matches no [MirrorSourceLinToCanIdMapping](#page-99-2), the CAN destination frame shall be transmitted with the LIN frame ID added to the [MirrorSourceLinToCanBaseId](#page-95-1).c

<span id="page-46-2"></span>**[SWS\_Mirror\_00119]** dThe Bus Mirroring module shall place all CAN destination

The size of the queue for the CAN destination frames is determined by the configuration parameter [MirrorDestQueueSize](#page-105-0), the size of the queue elements by the

<span id="page-46-3"></span>**[SWS\_Mirror\_00120]** dIf a destination frame cannot be placed in the queue because the queue is already full, the Bus Mirroring module shall drop that destination frame, report the runtime error [Mirror.MIRROR\\_E\\_QUEUE\\_OVERRUN](#page-51-9), and set (to 1) the Frames Lost bit of the [NetworkState](#page-38-9) in the next status frame.c*[\(SRS\\_Mirror\\_00013\)](#page-18-0)*

To be able to transmit arbitrary CAN IDs with arbitrary type (Extended / Standard) in CAN frames of arbitrary type (CAN 2.0 / CAN-FD), the Bus Mirroring module uses a [MirrorDestPdu](#page-111-1) with MetaData and open CanIdMask

<span id="page-46-4"></span>**[SWS\_Mirror\_00121]** dTo initiate the transmission of a queued CAN destination frame, the Bus Mirroring module shall call PduR\_MirrorTransmit with PduInfoPtr- >MetaDataPtr set to MetaData containing the CAN ID of the destination frame and PduInfoPtr->SduLength set to the length of the destination frame. If [MirrorDestPduUsesTriggerTransmit](#page-112-0) is enabled, PduInfoPtr->SduDataPtr shall be set to the NULL\_PTR, otherwise to the payload of the source frame.c*[\(SRS\\_Mir-](#page-18-0)*

A NULL\_PTR for PduInfoPtr->SduDataPtr ensures that the destination bus interface module (CanIf) fetches the destination frame using [Mirror\\_TriggerTrans-](#page-70-4)

<span id="page-46-5"></span>**[SWS\_Mirror\_00154]** dIf the PduR\_MirrorTransmit returns E\_NOT\_OK, the Bus Mirroring module shall immediately remove the destination frame from the queue, shall report the runtime error [Mirror.MIRROR\\_E\\_TRANSMIT\\_FAILED](#page-51-10), and shall set (to 1) the Frames Lost bit of the [NetworkState](#page-38-9) of the next status frame.c*[\(SRS\\_Mirror\\_-](#page-18-0)*

47 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

*[\(SRS\\_Mirror\\_00015\)](#page-18-1)*

<span id="page-46-0"></span>**7.5.1.2 Queuing**

<span id="page-46-1"></span>**7.5.1.3 Transmission**

*[ror\\_00013\)](#page-18-0)*

[mit](#page-70-4).

*[00013\)](#page-18-0)*

(see [\[SWS\\_Mirror\\_CONSTR\\_00001\]](#page-115-3)).

frames in the queue.c*[\(SRS\\_Mirror\\_00013\)](#page-18-0)*

PduLength of the Pdu referenced by [MirrorDestPduRef](#page-113-1).

The handling of status frames is defined in section [7.5.2.](#page-47-0)

<span id="page-47-4"></span>**[SWS\_Mirror\_00155]** dThe Bus Mirroring module shall initiate the transmission of queued CAN destination frames from the [Mirror\\_MainFunction](#page-70-3) and from the [Mir-](#page-69-4)

<span id="page-47-5"></span>**[SWS\_Mirror\_00156]** dThe Bus Mirroring module shall not transmit the next CAN destination frame before the previous destination frame has been confirmed by a call to

<span id="page-47-3"></span>**[SWS\_Mirror\_00122]** dWhen [Mirror\\_TriggerTransmit](#page-70-4) is called for a CAN destination frame, the Mirror module shall copy the payload of the source frame to [PduIn](#page-70-5)[foPtr-](#page-70-5)>SduDataPtr and update [PduInfoPtr-](#page-70-5)>SduLength accordingly.c*[\(SRS\\_-](#page-18-0)*

On the CAN bus, it is not possible that [Mirror\\_TriggerTransmit](#page-70-4) provides a [PduInfoPtr-](#page-70-5)>SduLength that is too small for the destination frame, because the destination frame has by configuration a size of 8 bytes for CAN 2.0 or 64 bytes for CAN-FD, and the CanIf will always provide the hardware buffer size, which is also 8

<span id="page-47-6"></span>**[SWS\_Mirror\_00157]** dWhen [Mirror\\_TxConfirmation](#page-69-4) is called to report the successful or failed transmission of a CAN destination frame, the Bus Mirroring module

<span id="page-47-7"></span>**[SWS\_Mirror\_00158]** dIf the [Mirror\\_TxConfirmation](#page-69-4) reports the failed transmission of a CAN destination frame ([result](#page-69-5) is E\_NOT\_OK), the Bus Mirroring module shall report the runtime error [Mirror.MIRROR\\_E\\_TRANSMIT\\_FAILED](#page-51-10), and shall set (to 1) the Frames Lost bit of the [NetworkState](#page-38-9) of the next status frame.c*[\(SRS\\_Mir-](#page-18-0)*

<span id="page-47-1"></span>**[SWS\_Mirror\_00123]** dIf [MirrorStatusCanId](#page-105-1) is configured and when one or more source bus states have changed, the Bus Mirroring module shall allocate a new status

<span id="page-47-2"></span>**[SWS\_Mirror\_00124]** dIf [MirrorStatusCanId](#page-105-1) is configured, the Bus Mirroring module shall create a new status item for each source bus where the reported state has changed and place it at the end of the currently active status frame buffer in the layout

The fields [SINetworkType](#page-50-10) and [SINetworkID](#page-50-11) shall be set according to the reported source bus, the [SINetworkState](#page-50-12) field shall be set to the reported source bus state.

Depending on the currently reported source bus state, the [SIFrameIDAvailable](#page-50-13) shall be set to 1 or 0. In the first case, the [SIFrameID](#page-51-11) shall be set according to the

48 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

frame buffer and write the header in the layout defined by [\[SWS\\_Mirror\\_00127\]](#page-48-4).

The [SHProtocolVersion](#page-49-5) field shall be set to 1.c*[\(SRS\\_Mirror\\_00009\)](#page-17-2)*

shall remove the destination frame from the queue.c*[\(SRS\\_Mirror\\_00013\)](#page-18-0)*

This ensures that queued destination frames are transmitted as fast as possible.

[ror\\_TxConfirmation](#page-69-4) callback.c*[\(SRS\\_Mirror\\_00013\)](#page-18-0)*

[Mirror\\_TxConfirmation](#page-69-4).c*[\(SRS\\_Mirror\\_00013\)](#page-18-0)*

bytes for CAN 2.0 and 64 bytes for CAN-FD.

<span id="page-47-0"></span>**7.5.2 Creation of Status Frames**

defined by [\[SWS\\_Mirror\\_00129\]](#page-49-3).

*[Mirror\\_00013\)](#page-18-0)*

*[ror\\_00013\)](#page-18-0)*

reported source bus, and in the latter case the [SIFrameID](#page-51-11) shall be omitted.c*[\(SRS\\_-](#page-17-2)*

Section [7.4.2.2.7](#page-38-1) lists the error codes that can be reported in the [SINetworkState](#page-50-12)

<span id="page-48-2"></span>**[SWS\_Mirror\_00125]** dWhen a status item does not fit in the remaining space of the currently active status frame buffer, the Bus Mirroring module shall place this buffer in the queue with the CAN ID configured in [MirrorStatusCanId](#page-105-1) and activate a new

<span id="page-48-3"></span>**[SWS\_Mirror\_00126]** dWhen status items have been written for all source buses where the reported state has changed, the Bus Mirroring module shall place the currently active status frame buffer in the queue with the CAN ID configured in [Mir-](#page-105-1)

The protocol that is applied by the Bus Mirroring module for transmission of status frames on CAN consists of a header (see section [7.5.3.1\)](#page-48-1) followed by several data

In the tables and descriptions of this section, the byte numbers increase in the same sequence as the bytes are transmitted on the destination bus, starting from 0. The bit numbers decrease, the most significant bit of a byte being bit 7 and the least significant

<span id="page-48-5"></span>**Figure 7.5: Status Frame Header**

<span id="page-48-4"></span>**[SWS\_Mirror\_00127]** dThe header of a Bus Mirroring status frame shall contain the

49 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

Every status frame starts with a header, which is shown in [Figure](#page-48-5) [7.5.](#page-48-5)

field and describes the necessity to provide the [SIFrameID](#page-51-11).

status frame buffer.c*[\(SRS\\_Mirror\\_00009,](#page-17-2) [SRS\\_Mirror\\_00013\)](#page-18-0)*

[rorStatusCanId](#page-105-1).c*[\(SRS\\_Mirror\\_00009,](#page-17-2) [SRS\\_Mirror\\_00013\)](#page-18-0)*

*[Mirror\\_00009\)](#page-17-2)*

<span id="page-48-0"></span>**7.5.3 Status Protocol**

items (see section [7.5.3.2\)](#page-49-1).

<span id="page-48-1"></span>**7.5.3.1 Status Header Layout**

[SHProtocolVersion](#page-49-5).c*[\(SRS\\_Mirror\\_00009\)](#page-17-2)*

bit 0.

<span id="page-49-5"></span><span id="page-49-0"></span>**7.5.3.1.1 SHProtocolVersion**

<span id="page-49-1"></span>**7.5.3.2 Status Item Layout**

following fields in this order:

4. [SINetworkType](#page-50-10)

6. [SINetworkState](#page-50-12)

7. [SIFrameID](#page-51-11) (optional)

always be set to 0.c*[\(SRS\\_Mirror\\_00009\)](#page-17-2)*

5. [SINetworkID](#page-50-11)

c*[\(SRS\\_Mirror\\_00009\)](#page-17-2)*

3. *reserved*

2. [SIFrameIDAvailable](#page-50-13)

1. [SINetworkStateAvailable](#page-50-14)

<span id="page-49-2"></span>**[SWS\_Mirror\_00128]** dThe [SHProtocolVersion](#page-49-5) shall be identical to the [Proto-](#page-34-4)

Every source bus state is placed in a status item, which is shown in [Figure](#page-49-6) [7.6.](#page-49-6)

<span id="page-49-6"></span>**Figure 7.6: Status Frame Item**

<span id="page-49-3"></span>**[SWS\_Mirror\_00129]** dStatus items of a Bus Mirroring status frame shall contain the

<span id="page-49-4"></span>**[SWS\_Mirror\_00132]** dBit 5 of Byte 0 of the status item is currently reserved and shall

50 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

The fields of the status item are described in detail in the following subsections.

[colVersion](#page-34-4) of a serialized destination frame.c*[\(SRS\\_Mirror\\_00009\)](#page-17-2)*

The [ProtocolVersion](#page-34-4) is defined in section [7.4.2.1.1.](#page-34-1)

<span id="page-50-14"></span><span id="page-50-0"></span>**7.5.3.2.1 SINetworkStateAvailable**

<span id="page-50-13"></span><span id="page-50-1"></span>**7.5.3.2.2 SIFrameIDAvailable**

<span id="page-50-10"></span><span id="page-50-2"></span>**7.5.3.2.3 SINetworkType**

<span id="page-50-11"></span><span id="page-50-3"></span>**7.5.3.2.4 SINetworkID**

<span id="page-50-12"></span><span id="page-50-4"></span>**7.5.3.2.5 SINetworkState**

*[00009\)](#page-17-2)*

item. It shall always be set to 1.c*[\(SRS\\_Mirror\\_00009\)](#page-17-2)*

padding (see also [\[SWS\\_Mirror\\_CONSTR\\_00002\]](#page-115-4)).

The [FrameIDAvailable](#page-37-13) is defined in section [7.4.2.2.3.](#page-37-1)

The [SINetworkType](#page-50-10) is defined in section [7.4.2.2.5.](#page-37-3)

The [NetworkID](#page-38-8) is defined in section [7.4.2.2.6.](#page-38-0)

The [NetworkState](#page-38-9) is defined in section [7.4.2.2.7.](#page-38-1)

<span id="page-50-9"></span>**[SWS\_Mirror\_00149]** dThe layout and semantics of the [SINetworkStateAvail](#page-50-14)[able](#page-50-14) shall be identical to the [NetworkStateAvailable](#page-37-16) used in a serialized data

The [NetworkStateAvailable](#page-37-16) is defined in section [7.4.2.2.2.](#page-37-0) The receiver of a Bus Mirroring status frame can use the [SINetworkStateAvailable](#page-50-14) to check for a valid status item: If this bit is 0, the remainder of the frame can be ignored, it is probably just

<span id="page-50-5"></span>**[SWS\_Mirror\_00131]** dThe layout and semantics of the [SIFrameIDAvailable](#page-50-13) shall be identical to the [FrameIDAvailable](#page-37-13) used in a serialized data item.c*[\(SRS\\_Mirror\\_-](#page-17-2)*

<span id="page-50-6"></span>**[SWS\_Mirror\_00133]** dThe layout and semantics of the [SINetworkType](#page-50-10) shall be identical to the [NetworkType](#page-37-15) used in a serialized data item.c*[\(SRS\\_Mirror\\_00009\)](#page-17-2)*

<span id="page-50-7"></span>**[SWS\_Mirror\_00134]** dThe layout and semantics of the [SINetworkID](#page-50-11) shall be iden-

<span id="page-50-8"></span>**[SWS\_Mirror\_00135]** dThe layout and semantics of the [SINetworkState](#page-50-12) shall be identical to the [NetworkState](#page-38-9) used in a serialized data item.c*[\(SRS\\_Mirror\\_00009\)](#page-17-2)*

51 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

tical to the [NetworkID](#page-38-8) used in a serialized data item.c*[\(SRS\\_Mirror\\_00009\)](#page-17-2)*

<span id="page-51-6"></span>**[SWS\_Mirror\_00136]** dThe layout and semantics of the [SIFrameID](#page-51-11) shall be identical

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [\[2\]](#page-10-4) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, this section specifies particular errors arranged in the re-

*Type of error Related error code Error value*

The init API was called twice MIRROR\_E\_REINIT 0x02

An API service was called with a NULL pointer MIRROR\_E\_PARAM\_POINTER 0x10 An API service was called with a wrong ID MIRROR\_E\_INVALID\_PDU\_SDU\_ID 0x11

*Type of error Related error code Error value* A message could not be stored in the queue MIRROR\_E\_QUEUE\_OVERRUN 0x40 A message could not be transmitted MIRROR\_E\_TRANSMIT\_FAILED 0x41

52 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-51-8"></span><span id="page-51-7"></span>MIRROR\_E\_UNINIT 0x01

<span id="page-51-12"></span>MIRROR\_E\_INIT\_FAILED 0x03

<span id="page-51-14"></span><span id="page-51-13"></span><span id="page-51-10"></span><span id="page-51-9"></span>MIRROR\_E\_INVALID\_NETWORK\_ID 0x12

to the [FrameID](#page-42-3) used in a serialized data item.c*[\(SRS\\_Mirror\\_00009\)](#page-17-2)*

The [FrameID](#page-42-3) is defined in section [7.4.2.2.8.](#page-42-0)

<span id="page-51-1"></span>**7.6 Error Classification**

spective subsections below.

<span id="page-51-2"></span>**7.6.1 Development Errors**

An API was called while the module was

Mirror\_Init was called with an invalid configuration

An API service was called with wrong network

<span id="page-51-4"></span>**[SWS\_Mirror\_00007]** d

c*[\(SRS\\_BSW\\_00385\)](#page-14-9)*

<span id="page-51-3"></span>**7.6.2 Runtime Errors**

<span id="page-51-5"></span>**[SWS\_Mirror\_00008]** d

c*[\(SRS\\_BSW\\_00385\)](#page-14-9)*

<span id="page-51-11"></span><span id="page-51-0"></span>**7.5.3.2.6 SIFrameID**

BSW modules.

uninitialized

pointer

handle

<span id="page-52-0"></span>**7.6.3 Transient Faults**

<span id="page-52-1"></span>**7.6.4 Production Errors**

<span id="page-52-2"></span>**7.6.5 Extended Production Errors**

The Bus Mirroring module does not define transient faults.

The Bus Mirroring module does not define production errors.

The Bus Mirroring module does not define extended production errors.

53 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-53-0"></span>**8 API Specification**

BSW\_00212].

*[00013\)](#page-18-0)*

<span id="page-53-1"></span>**8.1 API Parameter Checking**

*[\(SRS\\_Mirror\\_00010,](#page-17-1) [SRS\\_Mirror\\_00011\)](#page-17-3)*

*Module Header File Imported Type*

CanTrcv Can\_GeneralTypes.h CanTrcv\_TrcvModeType

<span id="page-53-2"></span>**8.2 Imported Types**

<span id="page-53-5"></span>**[SWS\_Mirror\_01100]** d

defining module:

ComStack\_Types

Can

Fr

The Bus Mirroring module reports the development error [Mirror.MIRROR\\_E\\_-](#page-51-12) [PARAM\\_POINTER](#page-51-12) when a NULL\_PTR is not accepted as an argument to a service or callback function. The exact behavior is specified in [SWS\_BSW\_00050] and [SWS\_-

<span id="page-53-4"></span>**[SWS\_Mirror\_00137]** dIf development error detection is enabled by [MirrorDevEr](#page-84-0)[rorDetect](#page-84-0), the Bus Mirroring module shall check the [TxPduId](#page-69-6) of the callback functions [Mirror\\_TxConfirmation](#page-69-4) and [Mirror\\_TriggerTransmit](#page-70-4) against [Mir](#page-112-1)[rorDestPduId](#page-112-1), and shall report the development error [Mirror.MIRROR\\_E\\_IN-](#page-51-13)[VALID\\_PDU\\_SDU\\_ID](#page-51-13) when an unknown ID is provided by the call.c*[\(SRS\\_Mirror\\_-](#page-18-0)*

<span id="page-53-3"></span>**[SWS\_Mirror\_00138]** dIf development error detection is enabled by [MirrorDevEr](#page-84-0)[rorDetect](#page-84-0), the Bus Mirroring module shall check the NetworkHandleType parameters of its service functions against the ComMChannelId referenced via [MirrorComM-](#page-106-2)[NetworkHandleRef](#page-106-2), and shall report the development error [Mirror.MIRROR\\_E\\_-](#page-51-14) [INVALID\\_NETWORK\\_ID](#page-51-14) when an unknown network handle is provided by the call.c

In this chapter, all types used by the Bus Mirroring module are listed together with the

Can\_GeneralTypes.h Can\_ControllerStateType Can\_GeneralTypes.h Can\_ErrorStateType

Can\_GeneralTypes.h Can\_IdType

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType Fr\_GeneralTypes.h Fr\_ChannelType Fr\_GeneralTypes.h Fr\_ErrorModeType Fr\_GeneralTypes.h Fr\_POCStateType Fr\_GeneralTypes.h Fr\_POCStatusType

Fr\_GeneralTypes.h Fr\_SlotModeType

5

54 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

ComStack\_Types.h NetworkHandleType

4

Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType Rte\_StbM\_Type.h StbM\_TimeBaseStatusType Rte\_StbM\_Type.h StbM\_TimeStampType

Fr\_GeneralTypes.h Fr\_StartupStateType Fr\_GeneralTypes.h Fr\_WakeupStatusType

Lin\_GeneralTypes.h Lin\_StatusType

Rte\_StbM\_Type.h StbM\_UserDataType

Std\_Types.h Std\_VersionInfoType

*Module Header File Imported Type*

FrIf FrIf.h FrIf\_StateType Lin Lin\_GeneralTypes.h Lin\_FramePidType

Std Std\_Types.h Std\_ReturnType

Implementation specific. *Type* –

module.

<span id="page-54-2"></span>**8.3.2 MIRROR\_INVALID\_NETWORK**

*Comment* –

*Description* This is the base type for the configuration of the Bus Mirroring module.

A pointer to an instance of this structure will be used in the initialization of the Bus Mirroring

The content of this structure is defined in chapter 10 Configuration specification.

55 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

StbM

c*()*

<span id="page-54-0"></span>**8.3 Type Definitions**

<span id="page-54-1"></span>**8.3.1 Mirror\_ConfigType**

*Kind* Structure

*Available via* Mirror.h

<span id="page-54-3"></span>**[SWS\_Mirror\_00165]** d

*Name* Mirror\_ConfigType

<span id="page-54-4"></span>**[SWS\_Mirror\_01002]** d

*Elements*

c*()*

LinTrcv Lin\_GeneralTypes.h LinTrcv\_TrcvModeType

*Range* MIRROR\_INVALID\_NETWORK 0xFF Invalid network ID.

<span id="page-55-4"></span>const Mirror\_ConfigType**\*** configPtr

In configurations, in which Mirror is assigned to more than one partition (i.e. Mirror\_Main Functions are mapped to partitions), Mirror may provide one init function per partition.

<span id="page-55-5"></span>5

56 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

*Parameters (in)* configPtr Pointer to selected configuration structure

*Description* This function initializes the Bus Mirroring module.

handle.

This is a list of functions provided for upper layer modules.

*Available via* Mirror.h

<span id="page-55-0"></span>**8.4 Function Definitions**

<span id="page-55-1"></span>**8.4.1 Generic Functions**

<span id="page-55-2"></span>**8.4.1.1 Mirror\_Init**

<span id="page-55-6"></span>**[SWS\_Mirror\_01003]** d

*Service Name* Mirror\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mirror.h

<span id="page-55-3"></span>**8.4.1.2 Mirror\_DeInit**

<span id="page-55-7"></span>**[SWS\_Mirror\_01004]** d

*Service Name* Mirror\_DeInit

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Mirror\_Init **(**

**)**

c*()*

*Description* This type represents a special value of NetworkHandleType, representing an invalid network

4

*Description* This function resets the Bus Mirroring module to the uninitialized state.

<span id="page-56-3"></span>Std\_VersionInfoType**\*** versionInfo

*Parameters (out)* versionInfo Pointer to where to store the version information of this module.

57 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

*Syntax* void Mirror\_DeInit **(**

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mirror.h

<span id="page-56-0"></span>**8.4.1.3 Mirror\_GetVersionInfo**

*Service Name* Mirror\_GetVersionInfo

*Syntax* void Mirror\_GetVersionInfo **(**

*Description* Returns the version information of this module.

**)**

<span id="page-56-4"></span>**[SWS\_Mirror\_01005]** d

*Service ID [hex]* 0x03

*Return value* None

*Available via* Mirror.h

<span id="page-56-1"></span>**8.4.2 Filter Handling**

<span id="page-56-5"></span>**[SWS\_Mirror\_01006]** d

<span id="page-56-2"></span>**8.4.2.1 Mirror\_GetStaticFilterState**

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

void **)**

*Service Name* Mirror\_GetStaticFilterState

**)**

*Service ID [hex]* 0x23

*Parameters (inout)* None

*Available via* Mirror.h

<span id="page-57-2"></span>**[SWS\_Mirror\_01007]** d

*Service ID [hex]* 0x14

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mirror.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

<span id="page-57-0"></span>**8.4.2.2 Mirror\_SetStaticFilterState**

*Service Name* Mirror\_SetStaticFilterState

**)**

*Description* Sets the state of a pre-configured filter.

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType Mirror\_GetStaticFilterState **(**

uint8 filterId, boolean**\*** isActive

NetworkHandleType network,

filterId ID of the filter.

*Return value* Std\_ReturnType E\_OK: Filter state copied to isActive.

*Syntax* Std\_ReturnType Mirror\_SetStaticFilterState **(**

uint8 filterId, boolean isActive

<span id="page-57-1"></span>NetworkHandleType network,

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

filterId ID of the filter.

*Return value* Std\_ReturnType E\_OK: Filter state updated from isActive.

*Description* Returns the state of a pre-configured filter.

*Parameters (out)* isActive Pointer to where to store the current filter state.

network ComM channel that corresponds to the source bus to which the

network ComM channel that corresponds to the source bus to which the

E\_NOT\_OK: Function was called with invalid parameters.

filter is attached.

isActive TRUE: Activate filter FALSE: Deactivate filter

58 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

E\_NOT\_OK: Function was called with invalid parameters.

filter is attached.

<span id="page-58-0"></span>**8.4.2.3 Mirror\_AddCanRangeFilter**

*Service Name* Mirror\_AddCanRangeFilter

**)**

*Description* Creates a CAN ID range filter.

<span id="page-58-1"></span>**8.4.2.4 Mirror\_AddCanMaskFilter**

*Service Name* Mirror\_AddCanMaskFilter

**)**

*Syntax* Std\_ReturnType Mirror\_AddCanRangeFilter **(**

uint8**\*** filterId, Can\_IdType lowerId, Can\_IdType upperId

*Parameters (out)* filterId ID of the newly created filter. *Return value* Std\_ReturnType E\_OK: New filter created.

*Syntax* Std\_ReturnType Mirror\_AddCanMaskFilter **(**

uint8**\*** filterId, Can\_IdType id, Can\_IdType mask

<span id="page-58-3"></span>NetworkHandleType network,

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

<span id="page-58-2"></span>NetworkHandleType network,

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

<span id="page-58-6"></span>lowerId Lower CAN ID of the range.

<span id="page-58-7"></span>upperId Upper CAN ID of the range.

network ComM channel that corresponds to the CAN bus to which the filter shall be attached.

network ComM channel that corresponds to the CAN bus to which the filter shall be attached. id CAN ID used to match a received or transmitted CAN ID.

<span id="page-58-5"></span><span id="page-58-4"></span>mask Mask that defines the bits of 'id' that are relevant for comparison

with the actual CAN ID.

5

59 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

E\_NOT\_OK: Creation of filter failed because of invalid parameters or because no filter on the given network was free.

<span id="page-58-8"></span>**[SWS\_Mirror\_01008]** d

*Service ID [hex]* 0x15

*Parameters (inout)* None

*Available via* Mirror.h

<span id="page-58-9"></span>**[SWS\_Mirror\_01009]** d

*Service ID [hex]* 0x16

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

E\_NOT\_OK: Creation of filter failed because of invalid parameters or because no filter on the given network was free.

network ComM channel that corresponds to the LIN bus to which the filter

E\_NOT\_OK: Creation of filter failed because of invalid parameters or because no filter on the given network was free.

shall be attached.

<span id="page-59-4"></span>lowerId Lower frame ID of the range.

<span id="page-59-5"></span>upperId Upper frame ID of the range.

<span id="page-59-2"></span>5

60 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

4

*Parameters (out)* filterId ID of the newly created filter. *Return value* Std\_ReturnType E\_OK: New filter created.

*Syntax* Std\_ReturnType Mirror\_AddLinRangeFilter **(**

uint8**\*** filterId, uint8 lowerId, uint8 upperId

*Parameters (out)* filterId ID of the newly created filter. *Return value* Std\_ReturnType E\_OK: New filter created.

<span id="page-59-3"></span>NetworkHandleType network,

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

*Description* Creates a CAN ID mask filter.

<span id="page-59-0"></span>**8.4.2.5 Mirror\_AddLinRangeFilter**

*Service Name* Mirror\_AddLinRangeFilter

**)**

*Description* Creates a LIN frame ID range filter.

*Available via* Mirror.h

<span id="page-59-6"></span>**[SWS\_Mirror\_01010]** d

*Service ID [hex]* 0x17

*Parameters (inout)* None

*Available via* Mirror.h

<span id="page-59-7"></span>**[SWS\_Mirror\_01011]** d

<span id="page-59-1"></span>**8.4.2.6 Mirror\_AddLinMaskFilter**

*Service Name* Mirror\_AddLinMaskFilter

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

c*()*

4

network ComM channel that corresponds to the LIN bus to which the filter

<span id="page-60-1"></span>mask Mask that defines the bits of 'id' that are relevant for comparison

network ComM channel that corresponds to the FlexRay bus to which the

filter shall be attached.

<span id="page-60-5"></span><span id="page-60-4"></span>lowerSlotId Lower slot ID of a range of slot IDs. upperSlotId Upper slot ID of a range of slot IDs. lowerBaseCycle Lower base cycle of a range of cycles.

<span id="page-60-7"></span><span id="page-60-6"></span>upperBaseCycle Upper base cycle of a range of cycles. 5

61 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

E\_NOT\_OK: Creation of filter failed because of invalid parameters or because no filter on the given network was free.

<span id="page-60-2"></span>id Frame ID used to match a received or transmitted frame ID.

with the actual frame ID.

shall be attached.

*Syntax* Std\_ReturnType Mirror\_AddLinMaskFilter **(**

**)**

*Description* Creates a LIN frame ID mask filter.

*Service ID [hex]* 0x18

*Parameters (inout)* None

*Available via* Mirror.h

<span id="page-60-8"></span>**[SWS\_Mirror\_01012]** d

*Service ID [hex]* 0x19

*Parameters (in)*

*Sync/Async* Synchronous

<span id="page-60-0"></span>**8.4.2.7 Mirror\_AddFlexRayFilter**

*Service Name* Mirror\_AddFlexRayFilter

**)**

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

uint8**\*** filterId, uint8 id, uint8 mask

*Parameters (out)* filterId ID of the newly created filter. *Return value* Std\_ReturnType E\_OK: New filter created.

*Syntax* Std\_ReturnType Mirror\_AddFlexRayFilter **(**

uint8**\*** filterId, uint16 lowerSlotId, uint16 upperSlotId, uint8 lowerBaseCycle, uint8 upperBaseCycle, uint8 cycleRepetition, Fr\_ChannelType frChannel

<span id="page-60-3"></span>NetworkHandleType network,

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

NetworkHandleType network,

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

4

frChannel FlexRay channel assignment.

*Parameters (out)* filterId ID of the newly created filter. *Return value* Std\_ReturnType E\_OK: New filter created.

*Parameters (inout)* None

*Available via* Mirror.h

<span id="page-61-0"></span>**8.4.2.8 Mirror\_RemoveFilter**

*Service Name* Mirror\_RemoveFilter

**)**

*Syntax* Std\_ReturnType Mirror\_RemoveFilter **(**

uint8 filterId

*Return value* Std\_ReturnType E\_OK: Filter was removed.

*Description* Removes a CAN, LIN, or FlexRay filter that was added at runtime.

<span id="page-61-3"></span>NetworkHandleType network,

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

filterId ID of the filter.

<span id="page-61-5"></span>**[SWS\_Mirror\_01013]** d

*Service ID [hex]* 0x1a

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mirror.h

<span id="page-61-1"></span>**8.4.3 State Handling**

<span id="page-61-6"></span>**[SWS\_Mirror\_01014]** d

<span id="page-61-2"></span>**8.4.3.1 Mirror\_IsMirrorActive**

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

c*()*

*Description* Creates a FlexRay filter.

<span id="page-61-4"></span>cycleRepetition Repetition pattern of selected cycles (2ˆn).

E\_NOT\_OK: Creation of filter failed because of invalid parameters or because no filter on the given network was free.

network ComM channel that corresponds to the source bus to which the

E\_NOT\_OK: Function was called with invalid parameters.

filter is attached.

62 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

*Service Name* Mirror\_IsMirrorActive

*Service ID [hex]* 0x20

*Available via* Mirror.h

<span id="page-62-0"></span>**8.4.3.2 Mirror\_Offline**

<span id="page-62-3"></span>**[SWS\_Mirror\_01015]** d

*Service ID [hex]* 0x13

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mirror.h

<span id="page-62-4"></span>**[SWS\_Mirror\_01016]** d

<span id="page-62-1"></span>**8.4.3.3 Mirror\_GetDestNetwork**

*Service Name* Mirror\_Offline

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Mirror\_Offline **(**

<span id="page-62-2"></span>void **)**

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Syntax* boolean Mirror\_IsMirrorActive **(** void **)**

*Description* Returns the global mirroring state.

*Return value* boolean TRUE: Bus Mirroring module is active

*Description* Completely disables any mirroring activities. Source buses are reset to disabled, queued

63 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

messages are purged, and the destination bus is reset to the default destination. Pre-configured filters are disabled, and filters added at runtime are removed.

FALSE: Bus Mirroring module is inactive

*Service Name* Mirror\_GetDestNetwork

*Service ID [hex]* 0x21

*Available via* Mirror.h

<span id="page-63-3"></span>**[SWS\_Mirror\_01017]** d

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mirror.h

<span id="page-63-4"></span>**[SWS\_Mirror\_01018]** d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-63-0"></span>**8.4.3.4 Mirror\_SwitchDestNetwork**

*Service Name* Mirror\_SwitchDestNetwork

**)**

<span id="page-63-1"></span>**8.4.3.5 Mirror\_IsSourceNetworkStarted**

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Syntax* NetworkHandleType Mirror\_GetDestNetwork **(**

*Return value* NetworkHandleType ComM channel that corresponds to the currently active

destination network.

void **)**

*Description* Returns the currently selected destination bus.

*Syntax* Std\_ReturnType Mirror\_SwitchDestNetwork **(**

<span id="page-63-2"></span>NetworkHandleType network

*Return value* Std\_ReturnType E\_OK: Destination bus was changed.

and all source buses are disabled.

*Parameters (in)* network ComM channel corresponding to the destination bus that shall be enabled.

*Description* Changes the destination bus to the given ComM channel. The previously active destination bus

64 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

E\_NOT\_OK: Function was called with invalid parameters.

*Service Name* Mirror\_IsSourceNetworkStarted

**)**

*Description* Returns the state of a source bus.

<span id="page-64-0"></span>**8.4.3.6 Mirror\_StartSourceNetwork**

*Service Name* Mirror\_StartSourceNetwork

<span id="page-64-3"></span>**)**

*Service ID [hex]* 0x22

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mirror.h

<span id="page-64-4"></span>**[SWS\_Mirror\_01019]** d

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mirror.h

<span id="page-64-5"></span>**[SWS\_Mirror\_01020]** d

*Sync/Async* Synchronous

*Description* Activates a source bus.

<span id="page-64-1"></span>**8.4.3.7 Mirror\_StopSourceNetwork**

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* boolean Mirror\_IsSourceNetworkStarted **(**

*Return value* boolean TRUE: Source bus is active.

*Syntax* Std\_ReturnType Mirror\_StartSourceNetwork **(**

<span id="page-64-2"></span>NetworkHandleType network

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

*Return value* Std\_ReturnType E\_OK: Source bus was activated.

*Parameters (in)* network ComM channel corresponding to the source bus that shall be started.

65 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

NetworkHandleType network

*Parameters (in)* network ComM channel corresponding to the source bus that shall be checked.

FALSE: Source bus is inactive.

E\_NOT\_OK: Function was called with invalid parameters.

E\_NOT\_OK: Function was called with invalid parameters.

*Service Name* Mirror\_StopSourceNetwork

**)**

*Description* Deactivates a source bus.

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mirror.h

<span id="page-65-0"></span>**8.4.4 Support Functions**

<span id="page-65-4"></span>**[SWS\_Mirror\_01021]** d

*Service ID [hex]* 0x24

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mirror.h

<span id="page-65-2"></span>**8.4.4.2 Mirror\_GetNetworkId**

<span id="page-65-5"></span>**[SWS\_Mirror\_01022]** d

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-65-1"></span>**8.4.4.1 Mirror\_GetNetworkType**

*Service Name* Mirror\_GetNetworkType

**)**

c*()*

c*()*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType Mirror\_StopSourceNetwork **(**

<span id="page-65-3"></span>NetworkHandleType network

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

*Return value* Std\_ReturnType E\_OK: Source bus was deactivated.

*Syntax* Mirror\_NetworkType Mirror\_GetNetworkType **(**

*Description* Returns the network type of the given network.

NetworkHandleType network

*Parameters (in)* network ComM channel corresponding to one of the buses configured as

*Return value* [Mirror\\_NetworkType](#page-72-3) Network type of the bus identified by 'network', or MIRROR\_NT\_

66 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

source or destination bus.

INVALID if the bus is not configured for Mirror.

*Parameters (in)* network ComM channel corresponding to the source bus that shall be stopped.

*Service Name* Mirror\_GetNetworkId

*Service ID [hex]* 0x25

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mirror.h

<span id="page-66-1"></span>**[SWS\_Mirror\_01023]** d

*Service ID [hex]* 0x26

*Parameters (inout)* None *Parameters (out)* None

*Available via* Mirror.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-66-0"></span>**8.4.4.3 Mirror\_GetNetworkHandle**

*Service Name* Mirror\_GetNetworkHandle

**)**

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* uint8 Mirror\_GetNetworkId **(**

*Description* Returns the network ID of the given network.

*Syntax* NetworkHandleType Mirror\_GetNetworkHandle **(**

uint8 networkId

Mirror\_NetworkType networkType,

*Parameters (in)* networkType Network type of the bus to be identified.

networkId Network ID of the bus to be identified.

*Return value* NetworkHandleType ComM channel that corresponds to the bus identified by the given

*Description* Returns the network handle (ComMChannel) of the bus identified by the given network type

67 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

and network ID, or MIRROR\_INVALID\_NETWORK.

networkType and networkId.

network type and network ID. MIRROR\_INVALID\_NETWORK, if no configured network corresponds to the given combination of

**)**

NetworkHandleType network

*Parameters (in)* network ComM channel corresponding to one of the buses configured as

*Return value* uint8 Network ID of the bus identified by 'network', or 0xFF if the bus is

source or destination bus.

not configured for Mirror.

<span id="page-67-0"></span>**8.5 Callback Notifications**

<span id="page-67-1"></span>**8.5.1 Mirror\_ReportCanFrame**

*Service Name* Mirror\_ReportCanFrame

*Syntax* void Mirror\_ReportCanFrame **(**

**)**

<span id="page-67-3"></span>uint8 controllerId, Can\_IdType canId, uint8 length, const uint8**\*** payload

*Reentrancy* Reentrant for different controllerIds. Non reentrant for the same controllerId.

<span id="page-67-4"></span>canId CAN ID of the CAN frame. length Length of the CAN frame.

payload Content of the CAN frame.

*Description* Reports a received or transmitted CAN frame. All received CAN frames that pass the hardware

CAN frames are reported when the transmission is confirmed.

<span id="page-67-5"></span>controllerId ID of the CAN controller that received or transmitted the frame.

acceptance filter are reported, independent of the software filter configuration. Transmitted

<span id="page-67-7"></span>**[SWS\_Mirror\_01024]** d

*Service ID [hex]* 0x50

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mirror.h

<span id="page-67-2"></span>**8.5.2 Mirror\_ReportLinFrame**

*Service Name* Mirror\_ReportLinFrame

*Syntax* void Mirror\_ReportLinFrame **(**

**)**

<span id="page-67-6"></span>NetworkHandleType network, Lin\_FramePidType pid, const PduInfoType**\*** pdu, Lin\_StatusType status

*Reentrancy* Reentrant for different networks. Non reentrant for the same network.

5

68 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-67-8"></span>**[SWS\_Mirror\_01027]** d

*Service ID [hex]* 0x51

*Sync/Async* Synchronous

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

This is a list of functions provided for other modules.

4

<span id="page-68-1"></span>pid Protected ID of the LIN frame. pdu Content of the LIN frame.

*Parameters (in)*

c*()*

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mirror.h

<span id="page-68-8"></span>**[SWS\_Mirror\_01026]** d

*Service ID [hex]* 0x52

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mirror.h

*Parameters (in)*

c*()*

*Sync/Async* Synchronous

<span id="page-68-0"></span>**8.5.3 Mirror\_ReportFlexRayFrame**

*Service Name* Mirror\_ReportFlexRayFrame

**)**

*Syntax* void Mirror\_ReportFlexRayFrame **(**

<span id="page-68-3"></span>uint8 controllerId, uint16 slotId, uint8 cycle,

Fr\_ChannelType frChannel, const PduInfoType**\*** frame, boolean txConflict

*Reentrancy* Reentrant for different controllerIds. Non reentrant for the same controllerId.

*Description* Reports a received or transmitted FlexRay frame or a Tx conflict.

<span id="page-68-7"></span>controllerId FlexRay controller that received/transmitted the frame.

<span id="page-68-6"></span>cycle Cycle in which the reception/transmission takes place.

place.

69 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

reported.

<span id="page-68-5"></span>slotId ID of the slot in which the received/transmitted frame is located.

frChannel FlexRay channel(s) on which the reception/transmission takes

<span id="page-68-4"></span>txConflict TRUE in case a txConflict has been detected, FALSE otherwise.

frame Content of the FlexRay frame, or NULL when a txConflict is

*Description* Reports a received or transmitted LIN frame.

network ComM channel associated with the LIN channel on which the frame was received or transmitted.

<span id="page-68-2"></span>status Rx/Tx status of the frame access through the LIN driver.

<span id="page-69-0"></span>**8.5.4 Mirror\_ReportFlexRayChannelStatus**

*Service Name* Mirror\_ReportFlexRayChannelStatus

<span id="page-69-2"></span>**)**

*Syntax* void Mirror\_ReportFlexRayChannelStatus **(** uint8 clusterId, uint16 channelAStatus, uint16 channelBStatus

*Reentrancy* Reentrant for different clusterIds. Non reentrant for the same clusterId.

encoded as specified in SWS\_Fr\_00558.

<span id="page-69-3"></span>clusterId FlexRay cluster for which the status is reported.

<span id="page-69-6"></span><span id="page-69-5"></span>result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

70 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

channelAStatus Status of FlexRay channel A.

channelBStatus Status of FlexRay channel B.

*Description* Reports the aggregated channel status for FlexRay channels A and B of a cluster. The status is

<span id="page-69-7"></span>**[SWS\_Mirror\_01025]** d

*Service ID [hex]* 0x53

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mirror.h

<span id="page-69-1"></span>**8.5.5 Mirror\_TxConfirmation**

*Service Name* Mirror\_TxConfirmation

*Syntax* void Mirror\_TxConfirmation **(**

**)**

<span id="page-69-4"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

<span id="page-69-8"></span>**[SWS\_Mirror\_01028]** d

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Mirror.h

*Sync/Async* Synchronous

*Parameters (in)*

c*()*

c*()*

*Sync/Async* Synchronous

<span id="page-70-5"></span>data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

<span id="page-70-0"></span>**8.5.6 Mirror\_TriggerTransmit**

*Service Name* Mirror\_TriggerTransmit

<span id="page-70-4"></span>**)**

*Syntax* Std\_ReturnType Mirror\_TriggerTransmit **(** PduIdType TxPduId, PduInfoType**\*** PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

This function is directly called by Basic Software Scheduler (SchM).

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

<span id="page-70-3"></span>5

71 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

<span id="page-70-6"></span>**[SWS\_Mirror\_01029]** d

*Service ID [hex]* 0x41

*Parameters (out)* None

*Available via* Mirror.h

<span id="page-70-1"></span>**8.6 Scheduled Functions**

<span id="page-70-2"></span>**8.6.1 Mirror\_MainFunction**

*Service Name* Mirror\_MainFunction

*Syntax* void Mirror\_MainFunction **(** void **)**

<span id="page-70-7"></span>**[SWS\_Mirror\_01030]** d

*Service ID [hex]* 0x04

c*()*

*Sync/Async* Synchronous

4

This section defines all interfaces that are required to fulfill the core functionality of the

This section defines all interfaces that are required to fulfill an optional functionality of

CanIf\_EnableBusMirroring CanIf.h Enables or disables mirroring for a CAN controller. CanIf\_GetControllerErrorState CanIf.h This service calls the corresponding CAN Driver

CanIf\_GetControllerMode CanIf.h This service calls the corresponding CAN Driver

CanIf\_GetControllerTxErrorCounter CanIf.h This service calls the corresponding CAN Driver

5

72 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

controller.

controller.

controller.

service for obtaining the error state of the CAN

service for obtaining the current status of the CAN

service for obtaining the Tx error counter of the CAN

Per configured MirrorMainFunction instance one Mirror\_MainFunction\_<shortName> shall be implemented. Hereby <shortName> is the short name of the MirrorMainFunction configuration

*Description* Main function of the Bus Mirroring module. Used for scheduling purposes and timeout

container in the ECU configuration.

In this section, all interfaces required from other modules are listed.

*API Function Header File Description*

*API Function Header File Description*

PduR\_MirrorTransmit PduR\_Mirror.h Requests transmission of a PDU.

supervision.

*Available via* SchM\_Mirror.h

<span id="page-71-0"></span>**8.7 Expected Interfaces**

<span id="page-71-1"></span>**8.7.1 Mandatory Interfaces**

<span id="page-71-3"></span>**[SWS\_Mirror\_01101]** d

<span id="page-71-2"></span>**8.7.2 Optional Interfaces**

<span id="page-71-4"></span>**[SWS\_Mirror\_01102]** d

c*()*

module.

c*()*

the module.

updates the parameter TransceiverModePtr with the

controllers connected to the addressed FlexRay

value OpMode provided by CanTrcv.

Global Time Base) in standard format.

return of the function call).

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on

cluster.

POCStatus().

4

CanIf\_GetTrcvMode CanIf.h This function invokes CanTrcv\_GetOpMode and

FrIf\_GetPOCStatus FrIf.h Wraps the FlexRay Driver API function Fr\_Get

LinIf\_EnableBusMirroring LinIf.h Enables or disables mirroring for a LIN channel. LinIf\_GetTrcvMode LinIf.h Returns the actual state of a LIN Transceiver Driver. StbM\_GetCurrentTime StbM.h Returns a time value (Local Time Base derived from

> <span id="page-72-3"></span>MIRROR\_NT\_INVALID 0x00 Invalid network MIRROR\_NT\_CAN 0x01 CAN network MIRROR\_NT\_LIN 0x02 LIN network MIRROR\_NT\_FLEXRAY 0x03 FlexRay network MIRROR\_NT\_ETHERNET 0x04 Ethernet network

*Description* This type represents the bus types that are supported as source or destination buses for the Bus

73 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

0x05 Proprietary network

Mirroring module. The invalid type is used as a return value if a function cannot return a valid type.

Det\_ReportError Det.h Service to report development errors. FrIf\_EnableBusMirroring FrIf.h Enables or disables mirroring for all FlexRay

*API Function Header File Description*

FrIf\_GetState FrIf.h Get current FrIf state.

c*()*

*Range*

c*()*

<span id="page-72-0"></span>**8.8 Service Interfaces**

<span id="page-72-2"></span>**8.8.1.1 Mirror\_NetworkType**

*Name* Mirror\_NetworkType *Kind* Enumeration

> MIRROR\_NT\_ PROPRIETARY

<span id="page-72-4"></span>**[SWS\_Mirror\_01000]** d

*Variation* –

*Available via* Rte\_Mirror\_Type.h

<span id="page-72-1"></span>**8.8.1 Implementation Data Types**

<span id="page-73-0"></span>**8.8.2 Client-Server Interfaces**

*Name* MirrorControl

*Operation* AddCanMaskFilter

*Comment* Creates a CAN ID mask filter.

network

filterId

id

mask

*Possible Errors* [E\\_OK](#page-73-2)

*Variation* –

*Parameters*

*Operation* AddCanRangeFilter

*Comment* Creates a CAN ID range filter.

network

*Direction* IN

*Variation* –

*Variation* –

*Direction* IN

*Variation* –

*Direction* IN

*Variation* –

*Direction* IN

[E\\_NOT\\_OK](#page-73-3)

*Type* Can\_IdType

*Type* Can\_IdType

*Type* uint8\* *Direction* OUT

*Comment* Provides access to the control functions of the Bus Mirroring module.

<span id="page-73-4"></span><span id="page-73-3"></span><span id="page-73-2"></span>1 E\_NOT\_OK Operation failed

*Comment* ComM channel that corresponds to the CAN bus to which the filter shall be

*Comment* CAN ID used to match a received or transmitted CAN ID.

*Comment* Mask that defines the bits of 'id' that are relevant for comparison with the

*Comment* ComM channel that corresponds to the CAN bus to which the filter shall be

*Possible Errors* 0 E\_OK Operation successful

*Type* NetworkHandleType

attached.

*Comment* ID of the newly created filter.

actual CAN ID.

*Type* NetworkHandleType

attached.

5

74 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-73-1"></span>**8.8.2.1 MirrorControl**

<span id="page-73-5"></span>**[SWS\_Mirror\_01033]** d

*IsService* true *Variation* –

*Variation* –

*Parameters*

4

*Variation* –

*Variation* –

*Direction* IN

*Variation* –

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-73-3)

*Type* Can\_IdType

*Type* Can\_IdType

*Type* uint8\* *Direction* OUT

*Comment* ID of the newly created filter.

*Comment* Lower CAN ID of the range.

*Comment* Upper CAN ID of the range.

75 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

filterId

lowerId

upperId

*Possible Errors* [E\\_OK](#page-73-2)

*Operation* AddFlexRayFilter *Comment* Creates a FlexRay filter.

network

filterId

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

[E\\_NOT\\_OK](#page-73-3)

*Possible Errors* [E\\_OK](#page-73-2)

*Type* Fr\_ChannelType

*Comment* FlexRay channel assignment.

*Type* uint16 *Direction* IN

*Type* uint16 *Direction* IN

*Type* uint8\* *Direction* OUT

*Type* NetworkHandleType

attached.

*Comment* ID of the newly created filter.

*Comment* Lower slot ID of a range of slot IDs.

*Comment* Upper slot ID of a range of slot IDs.

*Comment* Lower base cycle of a range of cycles.

*Comment* Upper base cycle of a range of cycles.

*Comment* Repetition pattern of selected cycles (2ˆn).

76 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

*Comment* ComM channel that corresponds to the FlexRay bus to which the filter shall be

*Variation* –

*Parameters*

*Operation* AddLinMaskFilter

*Variation* –

*Parameters*

*Comment* Creates a LIN frame ID mask filter.

network

filterId

id

mask

*Possible Errors* [E\\_OK](#page-73-2)

*Variation* –

*Parameters*

*Operation* AddLinRangeFilter

*Direction* IN

*Variation* –

*Variation* –

*Variation* –

*Variation* –

*Direction* IN

*Variation* –

*Variation* –

*Variation* –

*Type* uint8

*Type* uint8 *Direction* IN

*Type* uint8\* *Direction* OUT

[E\\_NOT\\_OK](#page-73-3)

*Comment* Creates a LIN frame ID range filter.

network

filterId

lowerId

upperId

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

77 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

*Comment* ComM channel that corresponds to the LIN bus to which the filter shall be

*Comment* Frame ID used to match a received or transmitted frame ID.

*Comment* Mask that defines the bits of 'id' that are relevant for comparison with the

*Comment* ComM channel that corresponds to the LIN bus to which the filter shall be

4

*Comment* Returns the network handle (ComMChannel) of the bus identified by the given network type

*Comment* Network type of the bus to be identified.

*Comment* Network ID of the bus to be identified.

type and network ID.

*Comment* ComM channel that corresponds to the currently active destination network.

*Comment* ComM channel that corresponds to the bus identified by the given network

*Comment* ComM channel corresponding to one of the buses configured as source or

*Comment* Upper frame ID of the range.

*Type* NetworkHandleType

*Type* [Mirror\\_NetworkType](#page-72-3)

*Type* NetworkHandleType

*Type* NetworkHandleType

destination bus.

5

78 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

*Direction* IN

*Variation* –

*Comment* Returns the currently selected destination bus.

*Direction* OUT

*Variation* –

and network ID.

*Direction* IN

*Variation* – networkId

*Variation* –

*Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-73-3)

*Comment* Returns the network ID of the given network.

*Direction* IN

*Variation* –

network

network

*Type* uint8 *Direction* IN

networkType

[E\\_NOT\\_OK](#page-73-3)

network

*Possible Errors* [E\\_OK](#page-73-2)

*Variation* –

*Possible Errors* [E\\_OK](#page-73-2)

*Variation* –

*Possible Errors* [E\\_OK](#page-73-2)

*Variation* –

*Parameters*

*Operation* GetNetworkId

*Operation* GetNetworkHandle

*Parameters*

*Parameters*

*Operation* GetDestNetwork

4

*Comment* Network ID of the bus identified by 'network'.

*Comment* ComM channel corresponding to one of the buses configured as source or

*Comment* ComM channel that corresponds to the source bus to which the filter is

networkId

*Possible Errors* [E\\_OK](#page-73-2)

*Variation* –

*Possible Errors* [E\\_OK](#page-73-2)

*Variation* –

*Possible Errors* [E\\_OK](#page-73-2)

*Parameters*

*Operation* GetStaticFilterState

*Parameters*

*Operation* GetNetworkType

*Type* uint8 *Direction* OUT

*Variation* –

*Comment* Returns the network type of the given network.

*Direction* IN

*Variation* – networkType

*Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-73-3)

*Comment* Returns the state of a pre-configured filter.

*Direction* IN

*Variation* –

*Variation* –

*Variation* –

[E\\_NOT\\_OK](#page-73-3)

*Type* uint8 *Direction* IN

*Comment* ID of the filter.

*Type* boolean\* *Direction* OUT

network

filterId

isActive

*Type* NetworkHandleType

*Type* [Mirror\\_NetworkType](#page-72-3)

*Type* NetworkHandleType

attached.

destination bus.

*Comment* Network type of the bus identified by 'network'.

*Comment* Pointer to where to store the current filter state.

79 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

[E\\_NOT\\_OK](#page-73-3)

network

*Operation* IsMirrorActive

*Variation* –

*Possible Errors* [E\\_OK](#page-73-2)

*Variation* –

*Possible Errors* [E\\_OK](#page-73-2)

*Operation* Offline

*Variation* – *Possible Errors* [E\\_OK](#page-73-2)

*Variation* –

*Possible Errors* [E\\_OK](#page-73-2)

*Parameters*

*Operation* RemoveFilter

*Operation* IsSourceNetworkStarted

*Comment* Returns the state of a source bus.

network

*Parameters*

*Parameters*

*Comment* Returns the global mirroring state.

mirrorActive

*Type* boolean *Direction* OUT

*Variation* –

*Direction* IN

*Variation* – sourceNetworkStarted *Type* boolean *Direction* OUT

*Variation* –

network

filterId

*Direction* IN

*Variation* –

*Variation* –

[E\\_NOT\\_OK](#page-73-3)

*Type* uint8 *Direction* IN

*Comment* ID of the filter.

*Comment* Global mirroring state.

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

80 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

*Operation* SetStaticFilterState

*Variation* –

*Possible Errors* [E\\_OK](#page-73-2)

*Variation* –

*Possible Errors* [E\\_OK](#page-73-2)

*Variation* –

*Possible Errors* [E\\_OK](#page-73-2)

*Variation* – *Parameters* network

*Parameters*

*Parameters*

*Operation* StartSourceNetwork *Comment* Activates a source bus.

*Operation* StopSourceNetwork *Comment* Deactivates a source bus.

*Operation* SwitchDestNetwork

*Parameters*

*Comment* Sets the state of a pre-configured filter.

network

filderId

isActive

*Direction* IN

*Variation* –

*Variation* –

*Variation* –

*Direction* IN

*Variation* –

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-73-3)

[E\\_NOT\\_OK](#page-73-3)

network

[E\\_NOT\\_OK](#page-73-3)

network

*Type* boolean *Direction* IN

*Type* uint8 *Direction* IN

*Comment* ID of the filter.

*Comment* TRUE: Activate filter

*Type* NetworkHandleType

*Type* NetworkHandleType

and all source buses are disabled.

FALSE: Deactivate filter

*Type* NetworkHandleType

attached.

*Comment* ComM channel that corresponds to the source bus to which the filter is

*Comment* ComM channel corresponding to the source bus that shall be started.

*Comment* ComM channel corresponding to the source bus that shall be stopped.

*Comment* Changes the destination bus to the given ComM channel. The previously active destination bus

5

81 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

4

82 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

*Comment* ComM channel corresponding to the destination bus that shall be enabled.

*Type* NetworkHandleType

*Direction* IN

*Variation* –

*Kind* ProvidedPort *Interface* [MirrorControl](#page-73-4)

*Description* Provided port for the interface MirrorControl.

[E\\_NOT\\_OK](#page-73-3)

*Possible Errors* [E\\_OK](#page-73-2)

<span id="page-81-0"></span>**8.8.3 Provided Ports**

<span id="page-81-1"></span>**8.8.3.1 MirrorControl**

<span id="page-81-2"></span>**[SWS\_Mirror\_01031]** d

*Variation* –

*Name* MirrorControl

c*()*

c*()*

<span id="page-82-0"></span>**9 Sequence Diagrams**

*Currently, no sequence diagrams are available.*

83 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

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

In general, this chapter defines configuration parameters and their clustering into containers. For general information about the definition of containers and parameters, refer to the section 10.1 "Introduction to configuration specification" in [\[2,](#page-10-4) SWS BSW

Section [10.1](#page-83-1) specifies the structure (containers) and the parameters of the Bus Mirror-

The following sections summarize all configuration parameters of the Bus Mirroring module. The detailed meaning of the parameters is described in chapters [7](#page-19-0) and [8.](#page-53-0)

VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-

<span id="page-83-4"></span>containers of the Bus Mirroring module.

Section [10.2](#page-114-0) lists constraints on the configuration of the Bus Mirroring module.

Section [10.3](#page-116-0) specifies published information of the Bus Mirroring module.

<span id="page-83-1"></span>**10.1 Containers and Configuration Parameters**

**Module Description** Configuration of the Bus Mirroring module.

COMPILE

[MirrorConfigSet](#page-86-2) 1 Contains the configuration parameters and sub

**Description** Contains the general configuration parameters of the module.

84 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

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

**Pre-compile time** X All Variants

85 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** Pre-processor switch for enabling version info API support.

**Link time** – **Post-build time** –

**Parent Container** [MirrorGeneral](#page-83-4)

**Type** EcucBooleanParamDef

false

**Name** MirrorVersionInfoApi [ECUC\_Mirror\_00005]

**Name** MirrorEcucPartitionRef [ECUC\_Mirror\_00067]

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

**Scope / Dependency** scope: local

**Type** Reference to EcucPartition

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

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Name** MirrorStbRef [ECUC\_Mirror\_00065]

false

**Container Name Multiplicity Scope / Dependency**

**Description** Reference to the StbM time base to use for acquiring the time stamps

**Pre-compile time** X All Variants

[MirrorMainFunction](#page-85-1) 1..\* Each element of this container defines one instance of

<span id="page-85-1"></span>Mirror\_MainFunction.

**Pre-compile time** X All Variants

This reference is not required if all destination buses are CAN.

used in the mirroring protocol.

**Type** Symbolic name reference to StbMSynchronizedTimeBase

**Link time** – **Post-build time** –

**Description** Each element of this container defines one instance of Mirror\_MainFunction.

> **Link time** – **Post-build time** –

**Description** Execution cycle of the respective Mirror\_MainFunction instance in

86 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Name** MirrorMainFunctionPeriod [ECUC\_Mirror\_00070]

seconds.

false

**Parent Container** [MirrorGeneral](#page-83-4)

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value**

**Range** ]0 .. INF[ **Default Value** 0.05

**Multiplicity**

**Multiplicity**

<span id="page-85-0"></span>**10.1.3 MirrorMainFunction**

**SWS Item** [ECUC\_Mirror\_00068] **Container Name** MirrorMainFunction **Parent Container** [MirrorGeneral](#page-83-4)

**Parent Container** [MirrorMainFunction](#page-85-1)

**Type** EcucFloatParamDef

false

**Value**

**Class**

**Pre-compile time** X All Variants

**Description** Reference to EcucPartition, where the according Mirror\_MainFunction

**Pre-compile time** X All Variants

**Description** Contains the configuration parameters and sub containers of the Bus

**Description** Reference to the destination bus that is selected after initialization of

87 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-86-2"></span><span id="page-86-1"></span>Mirroring module.

**Name** MirrorInitialDestNetworkRef [ECUC\_Mirror\_00007]

the Bus Mirroring module.

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** MirrorMainPartitionRef [ECUC\_Mirror\_00069]

instance is assigned to.

**Value Configuration**

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Mirror\_00008] **Container Name** MirrorConfigSet

**Parent Container** [MirrorConfigSet](#page-86-2)

**Scope / Dependency** scope: local

**Type** Reference to MirrorDestNetwork

true

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

<span id="page-86-0"></span>**10.1.4 MirrorConfigSet**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [Mirror](#page-83-5)

**Value**

**Class**

**Parent Container** [MirrorMainFunction](#page-85-1)

**Type** Reference to EcucPartition

false

**Class**

**Included Containers**

**Post-Build Variant**

**Configuration Class**

**Container Choices**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**Configuration Parameters**

[MirrorSourceNetworkFlex](#page-100-1)

<span id="page-87-1"></span>**10.1.6 MirrorSourceNetworkCan**

**SWS Item** [ECUC\_Mirror\_00010] **Container Name** MirrorSourceNetworkCan **Parent Container** [MirrorSourceNetwork](#page-87-3)

**Multiplicity**

**Multiplicity**

[Ray](#page-100-1)

<span id="page-87-0"></span>**10.1.5 MirrorSourceNetwork**

**SWS Item** [ECUC\_Mirror\_00009] **Container Name** MirrorSourceNetwork **Parent Container** [MirrorConfigSet](#page-86-2)

**Container Name Multiplicity Scope / Dependency**

<span id="page-87-3"></span>module.

**Container Name Multiplicity Scope / Dependency**

**Description** Source bus representing a CAN network.

<span id="page-87-2"></span>true

[MirrorSourceNetworkCan](#page-87-2) 0..1 Source bus representing a CAN network.

[MirrorSourceNetworkLin](#page-94-1) 0..1 Source bus representing a LIN network.

true

[MirrorDestNetwork](#page-104-2) 1..\* Destination bus to which frames are sent by the Bus

**Description** Source bus from which frames are received by the Bus Mirroring

**Pre-compile time** X VARIANT-PRE-COMPILE

0..1 Source bus representing a FlexRay network.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

88 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

Mirroring module. [MirrorSourceNetwork](#page-87-3) 1..\* Source bus from which frames are received by the Bus Mirroring module.

**Name** MirrorNetworkId [ECUC\_Mirror\_00012]

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Name** MirrorSourceMaxDynamicFilters [ECUC\_Mirror\_00013]

Mirror\_AddXxxFilter().

**Description** Maximum number of filters that can be dynamically added using

**Post-build time** –

**Name** MirrorComMNetworkHandleRef [ECUC\_Mirror\_00064]

**Description** Reference to the ComMChannel that represents the bus.

**Type** Symbolic name reference to ComMChannel

false

**Container Name Multiplicity Scope / Dependency**

[MirrorSourceCanFilter](#page-89-2) 0..255 Pre-configured filter for CAN frames.

89 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-88-0"></span>VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Parent Container** [MirrorSourceNetworkCan](#page-87-2) **Description** Network ID of the bus.

<span id="page-88-1"></span>true

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 255 **Default Value** 5

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

**Value**

**Class**

**Parent Container** [MirrorSourceNetworkCan](#page-87-2)

**Parent Container** [MirrorSourceNetworkCan](#page-87-2)

**Type** EcucIntegerParamDef

false

0..\* Rule for remapping a set of CAN IDs.

<span id="page-89-2"></span>0..\* Rule for remapping a single CAN ID.

**Pre-compile time** X VARIANT-PRE-COMPILE

0..1 Pre-configured mask based filter for CAN frames.

<span id="page-89-3"></span>0..1 Pre-configured range filter for CAN frames.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

[MirrorSourceCanMask](#page-93-1) [BasedIdMapping](#page-93-1)

**Post-Build Variant**

**Configuration Class**

**Container Choices**

[MirrorSourceCanFilter](#page-90-1)

[MirrorSourceCanFilter](#page-89-3)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range** 0 .. 255

**Multiplicity**

**Multiplicity**

**Default Value**

<span id="page-89-1"></span>**10.1.8 MirrorSourceCanFilterRange**

**SWS Item** [ECUC\_Mirror\_00015] **Container Name** MirrorSourceCanFilterRange

**Parent Container** [MirrorSourceCanFilter](#page-89-2)

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

[Mask](#page-90-1)

[Range](#page-89-3)

[Mapping](#page-92-2)

[MirrorSourceCanSingleId](#page-92-2)

<span id="page-89-0"></span>**10.1.7 MirrorSourceCanFilter**

**SWS Item** [ECUC\_Mirror\_00014] **Container Name** MirrorSourceCanFilter **Parent Container** [MirrorSourceNetworkCan](#page-87-2)

**Description** Pre-configured filter for CAN frames.

**Container Name Multiplicity Scope / Dependency**

**Description** Pre-configured range filter for CAN frames.

**Name** MirrorSourceCanFilterId [ECUC\_Mirror\_00018]

**Description** Unique identifier of the pre-configured CAN filter.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

90 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

true

**Parent Container** [MirrorSourceCanFilterRange](#page-89-3)

true

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-90-1"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-90-3"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-90-2"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

<span id="page-90-0"></span>**10.1.9 MirrorSourceCanFilterMask**

**SWS Item** [ECUC\_Mirror\_00019] **Container Name** MirrorSourceCanFilterMask **Parent Container** [MirrorSourceCanFilter](#page-89-2)

**Description** Pre-configured mask based filter for CAN frames.

91 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Multiplicity** 1

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Value Configuration**

**Value**

**Class**

true

**Parent Container** [MirrorSourceCanFilterRange](#page-89-3)

true

**Parent Container** [MirrorSourceCanFilterRange](#page-89-3)

true

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Name** MirrorSourceCanFilterLower [ECUC\_Mirror\_00016]

**Name** MirrorSourceCanFilterUpper [ECUC\_Mirror\_00017]

**Description** Highest CAN ID that is accepted by the filter.

**Description** Lowest CAN ID that is accepted by the filter.

**Value**

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-91-0"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-91-1"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Name** MirrorSourceCanFilterCanIdCode [ECUC\_Mirror\_00020]

**Name** MirrorSourceCanFilterCanIdMask [ECUC\_Mirror\_00021]

**Description** Mask applied to CAN IDs before comparison.

**Name** MirrorSourceCanFilterId [ECUC\_Mirror\_00018]

**Description** Unique identifier of the pre-configured CAN filter.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

92 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

true

**Parent Container** [MirrorSourceCanFilterMask](#page-90-1) **Description** Value to match masked CAN IDs.

true

**Parent Container** [MirrorSourceCanFilterMask](#page-90-1)

true

**Parent Container** [MirrorSourceCanFilterMask](#page-90-1)

true

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 0 .. 255

**Multiplicity** 1

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value**

**Value Configuration**

**Value**

**Class**

**Value Configuration**

**Value**

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-92-1"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Name** MirrorSourceCanSingleIdMappingSourceCanId [ECUC\_Mirror\_00023]

93 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-92-3"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Name** MirrorSourceCanSingleIdMappingDestCanId [ECUC\_Mirror\_00024]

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

**Default Value Post-Build Variant**

**Value**

**Value Configuration**

**Value**

**Class**

**Scope / Dependency** scope: ECU

<span id="page-92-0"></span>**10.1.10 MirrorSourceCanSingleIdMapping**

**SWS Item** [ECUC\_Mirror\_00022]

**Parent Container** [MirrorSourceNetworkCan](#page-87-2)

**Container Name** MirrorSourceCanSingleIdMapping

**Description** Rule for remapping a single CAN ID.

<span id="page-92-2"></span>true

**Parent Container** [MirrorSourceCanSingleIdMapping](#page-92-2)

true

**Parent Container** [MirrorSourceCanSingleIdMapping](#page-92-2)

true

**Description** Mapped CAN ID.

**Scope / Dependency** scope: local

**Description** Original CAN ID.

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-93-2"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Value Configuration**

**No Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default Value**

true

**Parent Container** [MirrorSourceCanMaskBasedIdMapping](#page-93-1) **Description** Value to match masked original CAN IDs.

**Multiplicity**

**Multiplicity**

**Scope / Dependency** scope: local

<span id="page-93-0"></span>**10.1.11 MirrorSourceCanMaskBasedIdMapping**

**Container Name** MirrorSourceCanMaskBasedIdMapping

**Description** Rule for remapping a set of CAN IDs.

**Name** MirrorSourceCanMaskBasedIdMappingDestBaseId [ECUC\_Mirror\_00028]

<span id="page-93-3"></span>the mapped CAN ID.

**Name** MirrorSourceCanMaskBasedIdMappingSourceCanIdCode [ECUC\_Mirror\_00026]

94 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Description** Base ID merged with the masked parts of the original CAN ID to form

**Parent Container** [MirrorSourceCanMaskBasedIdMapping](#page-93-1)

<span id="page-93-1"></span>true

**SWS Item** [ECUC\_Mirror\_00025]

**Parent Container** [MirrorSourceNetworkCan](#page-87-2)

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

95 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-94-2"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Name** MirrorSourceCanMaskBasedIdMappingSourceCanIdMask [ECUC\_Mirror\_00027]

**Description** Mask applied to original CAN IDs before comparison.

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

<span id="page-94-0"></span>**10.1.12 MirrorSourceNetworkLin**

**SWS Item** [ECUC\_Mirror\_00029] **Container Name** MirrorSourceNetworkLin **Parent Container** [MirrorSourceNetwork](#page-87-3)

**Description** Source bus representing a LIN network.

**Name** MirrorNetworkId [ECUC\_Mirror\_00012]

**Parent Container** [MirrorSourceNetworkLin](#page-94-1) **Description** Network ID of the bus.

<span id="page-94-1"></span>true

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

true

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

**Value**

**Class**

true

**Parent Container** [MirrorSourceCanMaskBasedIdMapping](#page-93-1)

**Value**

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-95-0"></span>VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-95-1"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 255 **Default Value** 5

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value**

**Parent Container** [MirrorSourceNetworkLin](#page-94-1)

**Parent Container** [MirrorSourceNetworkLin](#page-94-1)

**Type** EcucIntegerParamDef

false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [MirrorSourceNetworkLin](#page-94-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

true

true

**Name** MirrorSourceLinToCanBaseId [ECUC\_Mirror\_00041]

**Description** Base ID merged with the LIN frame ID to form the CAN ID.

**Name** MirrorSourceMaxDynamicFilters [ECUC\_Mirror\_00013]

Mirror\_AddXxxFilter().

**Description** Maximum number of filters that can be dynamically added using

**Post-build time** –

**Name** MirrorComMNetworkHandleRef [ECUC\_Mirror\_00064]

**Description** Reference to the ComMChannel that represents the bus.

96 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Type** Symbolic name reference to ComMChannel

false

**Value**

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

0..1 Pre-configured mask based filter for LIN frames.

<span id="page-96-3"></span>0..1 Pre-configured range filter for LIN frames.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

97 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-96-2"></span>0..\* Rule for mapping a LIN frame ID to a special CAN ID.

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Value Configuration**

**Included Containers**

[MirrorSourceLinToCanId](#page-99-2)

**Post-Build Variant**

**Configuration Class**

**Container Choices**

[MirrorSourceLinFilter](#page-98-1)

[MirrorSourceLinFilter](#page-96-3)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

<span id="page-96-1"></span>**10.1.14 MirrorSourceLinFilterRange**

**SWS Item** [ECUC\_Mirror\_00031] **Container Name** MirrorSourceLinFilterRange

**Parent Container** [MirrorSourceLinFilter](#page-96-2)

[Mask](#page-98-1)

[Range](#page-96-3)

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**Scope / Dependency** scope: local

<span id="page-96-0"></span>**10.1.13 MirrorSourceLinFilter**

**SWS Item** [ECUC\_Mirror\_00030] **Container Name** MirrorSourceLinFilter **Parent Container** [MirrorSourceNetworkLin](#page-94-1)

**Container Name Multiplicity Scope / Dependency**

**Description** Pre-configured filter for LIN frames.

**Container Name Multiplicity Scope / Dependency**

**Description** Pre-configured range filter for LIN frames.

true

true

[MirrorSourceLinFilter](#page-96-2) 0..255 Pre-configured filter for LIN frames.

**Class**

[Mapping](#page-99-2)

**Name** MirrorSourceLinFilterId [ECUC\_Mirror\_00034]

**Description** Unique identifier of the pre-configured LIN filter.

**Name** MirrorSourceLinFilterLower [ECUC\_Mirror\_00032]

**Name** MirrorSourceLinFilterUpper [ECUC\_Mirror\_00033]

**Description** Highest frame ID that is accepted by the filter.

**Description** Lowest frame ID that is accepted by the filter.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

98 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-97-1"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-97-0"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Parent Container** [MirrorSourceLinFilterRange](#page-96-3)

true

**Parent Container** [MirrorSourceLinFilterRange](#page-96-3)

true

**Parent Container** [MirrorSourceLinFilterRange](#page-96-3)

true

**Type** EcucIntegerParamDef

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Value Configuration**

**Value**

**Class**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Range** 0 .. 63

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 0 .. 63

**Scope / Dependency** scope: local

<span id="page-98-0"></span>**10.1.15 MirrorSourceLinFilterMask**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range** 0 .. 255

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Range** 0 .. 63

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Value Configuration**

**Value**

**Class**

**SWS Item** [ECUC\_Mirror\_00035] **Container Name** MirrorSourceLinFilterMask **Parent Container** [MirrorSourceLinFilter](#page-96-2)

<span id="page-98-1"></span>true

**Parent Container** [MirrorSourceLinFilterMask](#page-98-1)

true

**Parent Container** [MirrorSourceLinFilterMask](#page-98-1)

**Type** EcucIntegerParamDef

**Description** Value to match masked frame IDs.

true

**Description** Pre-configured mask based filter for LIN frames.

**Name** MirrorSourceLinFilterId [ECUC\_Mirror\_00034]

**Description** Unique identifier of the pre-configured LIN filter.

**Name** MirrorSourceLinFilterLinIdCode [ECUC\_Mirror\_00036]

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

99 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-98-2"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Name** MirrorSourceLinFilterLinIdMask [ECUC\_Mirror\_00037]

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

100 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-99-3"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** Mask applied to frame IDs before comparison.

**Parent Container** [MirrorSourceLinFilterMask](#page-98-1)

<span id="page-99-1"></span>true

**Type** EcucIntegerParamDef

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

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Value**

**Class**

**Range** 0 .. 63

**Scope / Dependency** scope: local

<span id="page-99-0"></span>**10.1.16 MirrorSourceLinToCanIdMapping**

**SWS Item** [ECUC\_Mirror\_00038]

**Parent Container** [MirrorSourceNetworkLin](#page-94-1)

**Container Name** MirrorSourceLinToCanIdMapping

<span id="page-99-2"></span>true

**Parent Container** [MirrorSourceLinToCanIdMapping](#page-99-2)

true

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Scope / Dependency** scope: local

**Description** Rule for mapping a LIN frame ID to a special CAN ID.

**Name** MirrorSourceLinToCanIdMappingCanId [ECUC\_Mirror\_00040]

**Description** CAN ID which lies outside of the range mapping.

**Name** MirrorSourceLinToCanIdMappingLinId [ECUC\_Mirror\_00039]

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-100-2"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

101 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** Frame ID which is excluded from the range mapping.

**Parent Container** [MirrorSourceLinToCanIdMapping](#page-99-2)

<span id="page-100-3"></span>true

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range** 0 .. 255

**Scope / Dependency** scope: ECU

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Value**

**Class**

**Range** 0 .. 63

**Scope / Dependency** scope: local

<span id="page-100-0"></span>**10.1.17 MirrorSourceNetworkFlexRay**

**SWS Item** [ECUC\_Mirror\_00042]

**Parent Container** [MirrorSourceNetwork](#page-87-3)

**Container Name** MirrorSourceNetworkFlexRay

<span id="page-100-1"></span>true

**Description** Source bus representing a FlexRay network.

**Name** MirrorNetworkId [ECUC\_Mirror\_00012]

**Parent Container** [MirrorSourceNetworkFlexRay](#page-100-1)

true

**Description** Network ID of the bus.

**Name** MirrorSourceMaxDynamicFilters [ECUC\_Mirror\_00013]

Mirror\_AddXxxFilter().

**Description** Maximum number of filters that can be dynamically added using

**Post-build time** –

**Name** MirrorComMNetworkHandleRef [ECUC\_Mirror\_00064]

**Description** Reference to the ComMChannel that represents the bus.

**Type** Symbolic name reference to ComMChannel

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-101-1"></span>0..255 Pre-configured filter for FlexRay frames.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

102 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-101-2"></span>VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [MirrorSourceNetworkFlexRay](#page-100-1)

false

**Parent Container** [MirrorSourceNetworkFlexRay](#page-100-1)

false

**Container Name Multiplicity Scope / Dependency**

**Description** Pre-configured filter for FlexRay frames.

true

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 255 **Default Value** 5

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

<span id="page-101-0"></span>**10.1.18 MirrorSourceFlexRayFilter**

**SWS Item** [ECUC\_Mirror\_00043] **Container Name** MirrorSourceFlexRayFilter **Parent Container** [MirrorSourceNetworkFlexRay](#page-100-1)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

[MirrorSourceFlexRay](#page-101-1)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

[Filter](#page-101-1)

FlexRay channel A only.

FlexRay channel A and B.

<span id="page-102-0"></span>FlexRay channel B only.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Name** MirrorSourceFlexRayFilterChannelAssignment [ECUC\_Mirror\_00049]

**Parent Container** [MirrorSourceFlexRayFilter](#page-101-1)

**Type** EcucEnumerationParamDef **Range** MIRROR\_FR\_CHANNEL\_ A

AB

B

**Parent Container** [MirrorSourceFlexRayFilter](#page-101-1)

**Type** EcucIntegerParamDef

**Description** Cycle repetition of accepted cycles.

true

**Parent Container** [MirrorSourceFlexRayFilter](#page-101-1)

true

**Name** MirrorSourceFlexRayFilterId [ECUC\_Mirror\_00050]

**Description** Unique identifier of the pre-configured FlexRay filter.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

103 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

true

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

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

**Value**

**Class**

**Description** FlexRay channels accepted by the filter.

MIRROR\_FR\_CHANNEL\_

MIRROR\_FR\_CHANNEL\_

**Name** MirrorSourceFlexRayFilterCycleRepetition [ECUC\_Mirror\_00048]

**Name** MirrorSourceFlexRayFilterLowerBaseCycle [ECUC\_Mirror\_00046]

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

104 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-103-2"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Name** MirrorSourceFlexRayFilterUpperBaseCycle [ECUC\_Mirror\_00047]

**Description** Highest base cycle number that is accepted by the filter.

<span id="page-103-0"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** Lowest base cycle number that is accepted by the filter.

**Name** MirrorSourceFlexRayFilterLowerSlot [ECUC\_Mirror\_00044]

**Parent Container** [MirrorSourceFlexRayFilter](#page-101-1)

<span id="page-103-1"></span>true

**Parent Container** [MirrorSourceFlexRayFilter](#page-101-1)

true

**Parent Container** [MirrorSourceFlexRayFilter](#page-101-1)

true

**Type** EcucIntegerParamDef

**Type** EcucIntegerParamDef

**Description** Lowest slot ID that is accepted by the filter.

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Value Configuration**

**Value**

**Class**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 63

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 1 .. 2047

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 0 .. 63

**Scope / Dependency** scope: local

**Name** MirrorSourceFlexRayFilterUpperSlot [ECUC\_Mirror\_00045]

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

0..1 Destination bus representing a FlexRay network.

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** Destination bus to which frames are sent by the Bus Mirroring module.

[MirrorDestNetworkCan](#page-104-4) 0..1 Destination bus representing a CAN network.

[MirrorDestNetworkIp](#page-108-1) 0..1 Destination bus representing an IP network.

**Description** Destination bus representing a CAN network.

<span id="page-104-4"></span>true

[MirrorDestNetworkCdd](#page-110-1) 0..1 Destination bus representing a user defined network.

105 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Parent Container** [MirrorSourceFlexRayFilter](#page-101-1)

<span id="page-104-3"></span>true

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Post-Build Variant**

**Configuration Class**

**Container Choices**

[MirrorDestNetworkFlex](#page-106-1)

**Post-Build Variant**

**Multiplicity**

<span id="page-104-1"></span>**10.1.20 MirrorDestNetworkCan**

**SWS Item** [ECUC\_Mirror\_00052] **Container Name** MirrorDestNetworkCan **Parent Container** [MirrorDestNetwork](#page-104-2)

[Ray](#page-106-1)

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

<span id="page-104-0"></span>**10.1.19 MirrorDestNetwork**

**Value**

**Class**

**Range** 1 .. 2047

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Mirror\_00051] **Container Name** MirrorDestNetwork **Parent Container** [MirrorConfigSet](#page-86-2)

<span id="page-104-2"></span>true

**Container Name Multiplicity Scope / Dependency**

**Description** Highest slot ID that is accepted by the filter.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

If configured, a status frame will be sent on the CAN destination bus

<span id="page-105-1"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

that contains the state of all active source buses.

106 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Name** MirrorDestQueueSize [ECUC\_Mirror\_00054]

<span id="page-105-0"></span>destination bus.

**Description** Number of frames that can be stored in the output queue for the

**Post-build time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Parent Container** [MirrorDestNetworkCan](#page-104-4)

**Type** EcucIntegerParamDef

false

**Name** MirrorNetworkId [ECUC\_Mirror\_00012]

true

**Name** MirrorStatusCanId [ECUC\_Mirror\_00061]

**Description** CAN ID of the CAN status frame.

**Multiplicity**

**Configuration Class**

**Configuration Parameters**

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

**Default Value**

**Parent Container** [MirrorDestNetworkCan](#page-104-4)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [MirrorDestNetworkCan](#page-104-4) **Description** Network ID of the bus.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

107 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

[MirrorDestPdu](#page-111-1) 1 I-PDU used for transmission of the mirrored frames on

<span id="page-106-1"></span>the destination bus.

<span id="page-106-2"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

<span id="page-106-0"></span>**10.1.21 MirrorDestNetworkFlexRay**

**SWS Item** [ECUC\_Mirror\_00058] **Container Name** MirrorDestNetworkFlexRay

true

**Parent Container** [MirrorDestNetwork](#page-104-2)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [MirrorDestNetworkCan](#page-104-4)

true

**Name** MirrorComMNetworkHandleRef [ECUC\_Mirror\_00064]

**Description** Reference to the ComMChannel that represents the bus.

**Type** Symbolic name reference to ComMChannel

false

**Container Name Multiplicity Scope / Dependency**

**Description** Destination bus representing a FlexRay network.

**Value**

**Class**

**Name** MirrorDestQueueSize [ECUC\_Mirror\_00054]

destination bus.

**Description** Number of frames that can be stored in the output queue for the

**Post-build time** –

**Description** Time in seconds after which the collection of source frames into the

stamp overflows after 655.35ms.

**Name** MirrorDestTransmissionDeadline [ECUC\_Mirror\_00059]

**Pre-compile time** X VARIANT-PRE-COMPILE

destination frame stopped and the frame is sent at the latest.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

108 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

If omitted, destination frames are only sent when full or when the time

VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [MirrorDestNetworkFlexRay](#page-106-1)

false

**Parent Container** [MirrorDestNetworkFlexRay](#page-106-1)

**Type** EcucFloatParamDef **Range** [0.001 .. 0.655]

true

**Name** MirrorNetworkId [ECUC\_Mirror\_00012]

**Parent Container** [MirrorDestNetworkFlexRay](#page-106-1) **Description** Network ID of the bus.

true

**Type** EcucIntegerParamDef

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

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: local

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Name** MirrorComMNetworkHandleRef [ECUC\_Mirror\_00064]

**Description** Reference to the ComMChannel that represents the bus.

**Pre-compile time** X VARIANT-PRE-COMPILE

the destination bus. For FlexRay, an arbitrary number of

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-108-1"></span>I-PDUs can be configured.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

[MirrorDestPduFlexRay](#page-113-2) 1..\* I-PDU used for transmission of the mirrored frames on

**Type** Symbolic name reference to ComMChannel

**Parent Container** [MirrorDestNetworkFlexRay](#page-106-1)

false

**Container Name Multiplicity Scope / Dependency**

**Description** Destination bus representing an IP network.

**Name** MirrorDestQueueSize [ECUC\_Mirror\_00054]

<span id="page-108-2"></span>destination bus.

**Description** Number of frames that can be stored in the output queue for the

**Post-build time** –

109 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

true

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-108-0"></span>**10.1.22 MirrorDestNetworkIp**

**SWS Item** [ECUC\_Mirror\_00060] **Container Name** MirrorDestNetworkIp **Parent Container** [MirrorDestNetwork](#page-104-2)

**Parent Container** [MirrorDestNetworkIp](#page-108-1)

**Type** EcucIntegerParamDef

false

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

**Range** 1 .. 65535

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default Value** 0.1

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [MirrorDestNetworkIp](#page-108-1)

**Scope / Dependency** scope: local

**Parent Container** [MirrorDestNetworkIp](#page-108-1) **Description** Network ID of the bus.

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [MirrorDestNetworkIp](#page-108-1)

**Type** EcucFloatParamDef **Range** [0.001 .. 0.655]

true

**Name** MirrorNetworkId [ECUC\_Mirror\_00012]

true

**Name** MirrorDestTransmissionDeadline [ECUC\_Mirror\_00059]

**Description** Time in seconds after which the collection of source frames into the

stamp overflows after 655.35ms.

<span id="page-109-0"></span>destination frame stopped and the frame is sent at the latest.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

110 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Name** MirrorComMNetworkHandleRef [ECUC\_Mirror\_00064]

**Description** Reference to the ComMChannel that represents the bus.

**Type** Symbolic name reference to ComMChannel

false

If omitted, destination frames are only sent when full or when the time

**Scope / Dependency** scope: local

<span id="page-110-0"></span>**10.1.23 MirrorDestNetworkCdd**

**SWS Item** [ECUC\_Mirror\_00062] **Container Name** MirrorDestNetworkCdd **Parent Container** [MirrorDestNetwork](#page-104-2)

**Parent Container** [MirrorDestNetworkCdd](#page-110-1)

**Type** EcucIntegerParamDef

false

true

**Container Name Multiplicity Scope / Dependency**

[MirrorDestPdu](#page-111-1) 1 I-PDU used for transmission of the mirrored frames on

**Description** Destination bus representing a user defined network.

**Name** MirrorDestQueueSize [ECUC\_Mirror\_00054]

destination bus.

**Description** Number of frames that can be stored in the output queue for the

**Post-build time** –

**Description** Time in seconds after which the collection of source frames into the

111 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

stamp overflows after 655.35ms.

**Name** MirrorDestTransmissionDeadline [ECUC\_Mirror\_00059]

<span id="page-110-1"></span>the destination bus.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

destination frame stopped and the frame is sent at the latest.

If omitted, destination frames are only sent when full or when the time

VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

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

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Parent Container** [MirrorDestNetworkCdd](#page-110-1)

**Type** EcucFloatParamDef **Range** [0.001 .. 0.655]

**Multiplicity**

**Multiplicity**

**Default Value** 0.1

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Mirror\_00055]

**Container Name** MirrorDestPdu

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

<span id="page-111-0"></span>**10.1.24 MirrorDestPdu**

**Value**

**Class**

**Parent Container** [MirrorDestNetworkCdd](#page-110-1)

**Scope / Dependency** scope: local

**Parent Container** [MirrorDestNetworkCdd](#page-110-1) **Description** Network ID of the bus.

true

**Name** MirrorNetworkId [ECUC\_Mirror\_00012]

true

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

[MirrorDestPdu](#page-111-1) 1 I-PDU used for transmission of the mirrored frames on

112 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

<span id="page-111-1"></span>the destination bus.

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

**Value**

**Class**

**Parent Container** [MirrorDestNetworkCan,](#page-104-4) [MirrorDestNetworkCdd,](#page-110-1) [MirrorDestNetworkIp](#page-108-1) **Description** I-PDU used for transmission of the mirrored frames on the destination

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

<span id="page-112-0"></span>• true: The I-PDU is transmitted using TriggerTransmit.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

113 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

• false: The I-PDU is transmitted directly with the Transmit call.

**Link time** – **Post-build time** –

**Name** MirrorDestPduUsesTriggerTransmit [ECUC\_Mirror\_00063]

**Description** Switches transmission via TriggerTransmit.

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-112-1"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

bus.

true

**Name** MirrorDestPduId [ECUC\_Mirror\_00057]

false

**Description** I-PDU identifier used for TxConfirmation from PduR.

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Parent Container** [MirrorDestPdu](#page-111-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parent Container** [MirrorDestPdu](#page-111-1)

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

true

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

VARIANT-POST-BUILD

**Name** MirrorDestPduRef [ECUC\_Mirror\_00056]

<span id="page-113-1"></span>false

**Description** Reference to the Pdu object representing the I-PDU.

**Post-build time** –

**Description** I-PDU used for transmission of the mirrored frames on the destination

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

114 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Link time** – **Post-build time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-113-2"></span>bus. For FlexRay, an arbitrary number of I-PDUs can be configured.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [MirrorDestPdu](#page-111-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-113-0"></span>**10.1.25 MirrorDestPduFlexRay**

**SWS Item** [ECUC\_Mirror\_00066] **Container Name** MirrorDestPduFlexRay **Parent Container** [MirrorDestNetworkFlexRay](#page-106-1)

**Parent Container** [MirrorDestPduFlexRay](#page-113-2)

true

**Name** MirrorDestPduId [ECUC\_Mirror\_00057]

false

**Description** I-PDU identifier used for TxConfirmation from PduR.

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Value**

**Class**

**Name** MirrorDestPduUsesTriggerTransmit [ECUC\_Mirror\_00063]

• true: The I-PDU is transmitted using TriggerTransmit.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

• false: The I-PDU is transmitted directly with the Transmit call.

**Description** Switches transmission via TriggerTransmit.

**Parent Container** [MirrorDestPduFlexRay](#page-113-2)

**Type** EcucBooleanParamDef

**Parent Container** [MirrorDestPduFlexRay](#page-113-2)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-114-0"></span>**10.2 Configuration Constraints**

**Scope / Dependency** scope: local

true

**Name** MirrorDestPduRef [ECUC\_Mirror\_00056]

false

**Description** Reference to the Pdu object representing the I-PDU.

**Post-build time** –

This section lists configuration constraints for the the [MirrorDestPdu](#page-111-1)s of the sup-

115 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

ported destination buses.

**Value**

**Class**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

<span id="page-115-0"></span>**10.2.1 CAN Destination Bus**

region of the status frame.c*[\(SRS\\_Mirror\\_00001\)](#page-14-1)*

<span id="page-115-1"></span>**10.2.2 FlexRay Destination Bus**

<span id="page-115-2"></span>**10.2.3 Mirroring of Serialized Frames**

placed on dynamic frames.

as serialized frames.

accordingly.

*[00001\)](#page-14-1)*

ID.

<span id="page-115-3"></span>**[SWS\_Mirror\_CONSTR\_00001]** dThe [MirrorDestPdu](#page-111-1) of a [MirrorDestNetwork-](#page-104-4)[Can](#page-104-4) requires a MetaDataItem of MetaDataItemType CAN\_ID\_32. The CanIfTxPduCanIdMask of the corresponding CanIfTxPduCfg shall be 0.c*[\(SRS\\_Mirror\\_-](#page-14-1)*

This way, the Bus Mirroring module can transmit CAN destination frames with any CAN

<span id="page-115-4"></span>**[SWS\_Mirror\_CONSTR\_00002]** dThe CanFdPaddingValue that is used to transmit the PDU referenced by [MirrorDestPduRef](#page-113-1) for a CAN-FD destination bus shall be set to 0 to ensure that the [NetworkStateAvailable](#page-37-16) of a CAN status item is 0 if the status item has not been written by the Bus Mirroring module but lies in a padded

To avoid padding, the [MirrorDestPdu](#page-111-1) used for a FlexRay destination bus shall be

<span id="page-115-5"></span>**[SWS\_Mirror\_CONSTR\_00004]** dFrIfAllowDynamicLSduLength shall be set to true for all FrIfFrameStructures that contain FrIfTxPdus referenced by a [Mir-](#page-111-1)

According to [SWS\_FrIf\_05092], a FlexRay PDU with dynamic length must be placed

In principal, when a serialized frame is received by an ECU that features Bus Mirroring, it would be nice to merge it into the stream of serialized messages created by the Bus Mirroring module. But as declared section [4.1,](#page-11-1) this would mean that the Bus Mirroring module would have to first de-serialize the received message and then re-serialize the elements of the message, which would be quite complicated and expensive regarding run-time, and it would require an extended configuration because the mirroring could not discern serialized frames from other frames that accidentally could be interpreted

Note that this scenario can only happen on a FlexRay source bus, because IP/Ethernet

If a [MirrorSourceFlexRayFilter](#page-101-1) accepts the serialized frames, they will therefore be packed as a single frame into the serialized destination frame, resulting in a nested serialization. To avoid such a nested serialization, it should be avoided that serialized frames are accepted by the Bus Mirroring module by setting the FlexRay frame filters

116 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

and proprietary networks cannot be configured as source buses.

[rorDestPdu](#page-111-1) of a [MirrorDestNetworkFlexRay](#page-106-1).c*[\(SRS\\_Mirror\\_00001\)](#page-14-1)*

at the end of a FlexRay frame, or must be the only PDU within the frame.

<span id="page-116-1"></span>**[SWS\_Mirror\_CONSTR\_00003]** dThe configured [MirrorSourceFlexRayFilter](#page-101-1)s shall be configured such that they do not include serialized frames transmitted on the

Instead, a direct routing of the serialized frame should be configured using PduR, resulting in additional PDUs which could carry serialized frames on the destination bus.

For details, refer to the section 10.3 "Published Information" in [\[2,](#page-10-4) SWS BSW General].

117 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

source bus.c*[\(SRS\\_Mirror\\_00001\)](#page-14-1)*

<span id="page-116-0"></span>**10.3 Published Information**

<span id="page-117-0"></span>**A History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**According to AUTOSAR Release 4.4.0**

<span id="page-117-2"></span>**A.1.1 Added Traceables in 4.4.0**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-117-1"></span>**A.1 Constraint and Specification Item History of this Document**

[\[SWS\\_Mirror\\_00001\]](#page-19-2) [\[SWS\\_Mirror\\_00002\]](#page-20-4) [\[SWS\\_Mirror\\_00003\]](#page-20-5) [\[SWS\\_Mirror\\_-](#page-20-2) [00004\]](#page-20-2) [\[SWS\\_Mirror\\_00005\]](#page-20-3) [\[SWS\\_Mirror\\_00006\]](#page-21-3) [\[SWS\\_Mirror\\_00007\]](#page-51-4) [\[SWS\\_-](#page-51-5) [Mirror\\_00008\]](#page-51-5) [\[SWS\\_Mirror\\_00009\]](#page-21-4) [\[SWS\\_Mirror\\_00011\]](#page-21-9) [\[SWS\\_Mirror\\_00012\]](#page-21-6) [\[SWS\\_Mirror\\_00013\]](#page-21-5) [\[SWS\\_Mirror\\_00014\]](#page-21-7) [\[SWS\\_Mirror\\_00015\]](#page-21-8) [\[SWS\\_Mirror\\_-](#page-22-2) [00016\]](#page-22-2) [\[SWS\\_Mirror\\_00017\]](#page-22-3) [\[SWS\\_Mirror\\_00018\]](#page-22-4) [\[SWS\\_Mirror\\_00019\]](#page-23-5) [\[SWS\\_-](#page-23-6) [Mirror\\_00020\]](#page-23-6) [\[SWS\\_Mirror\\_00021\]](#page-24-2) [\[SWS\\_Mirror\\_00022\]](#page-24-3) [\[SWS\\_Mirror\\_00023\]](#page-24-4) [\[SWS\\_Mirror\\_00024\]](#page-24-5) [\[SWS\\_Mirror\\_00025\]](#page-24-6) [\[SWS\\_Mirror\\_00026\]](#page-24-7) [\[SWS\\_Mirror\\_-](#page-25-3) [00027\]](#page-25-3) [\[SWS\\_Mirror\\_00028\]](#page-25-4) [\[SWS\\_Mirror\\_00029\]](#page-26-3) [\[SWS\\_Mirror\\_00030\]](#page-26-4) [\[SWS\\_-](#page-26-5) [Mirror\\_00031\]](#page-26-5) [\[SWS\\_Mirror\\_00032\]](#page-26-6) [\[SWS\\_Mirror\\_00033\]](#page-26-7) [\[SWS\\_Mirror\\_00034\]](#page-26-8) [\[SWS\\_Mirror\\_00035\]](#page-27-3) [\[SWS\\_Mirror\\_00036\]](#page-27-4) [\[SWS\\_Mirror\\_00037\]](#page-27-5) [\[SWS\\_Mirror\\_-](#page-28-3) [00038\]](#page-28-3) [\[SWS\\_Mirror\\_00039\]](#page-28-4) [\[SWS\\_Mirror\\_00040\]](#page-28-5) [\[SWS\\_Mirror\\_00041\]](#page-28-6) [\[SWS\\_-](#page-29-1) [Mirror\\_00042\]](#page-29-1) [\[SWS\\_Mirror\\_00043\]](#page-30-2) [\[SWS\\_Mirror\\_00044\]](#page-30-3) [\[SWS\\_Mirror\\_00045\]](#page-30-4) [\[SWS\\_Mirror\\_00046\]](#page-31-1) [\[SWS\\_Mirror\\_00047\]](#page-31-2) [\[SWS\\_Mirror\\_00048\]](#page-31-3) [\[SWS\\_Mirror\\_-](#page-32-1) [00049\]](#page-32-1) [\[SWS\\_Mirror\\_00050\]](#page-32-2) [\[SWS\\_Mirror\\_00051\]](#page-32-3) [\[SWS\\_Mirror\\_00052\]](#page-33-1) [\[SWS\\_-](#page-32-4) [Mirror\\_00053\]](#page-32-4) [\[SWS\\_Mirror\\_00054\]](#page-33-2) [\[SWS\\_Mirror\\_00055\]](#page-34-2) [\[SWS\\_Mirror\\_00056\]](#page-34-3) [\[SWS\\_Mirror\\_00057\]](#page-35-3) [\[SWS\\_Mirror\\_00058\]](#page-35-4) [\[SWS\\_Mirror\\_00059\]](#page-35-5) [\[SWS\\_Mirror\\_-](#page-35-6) [00060\]](#page-35-6) [\[SWS\\_Mirror\\_00061\]](#page-35-7) [\[SWS\\_Mirror\\_00062\]](#page-35-8) [\[SWS\\_Mirror\\_00063\]](#page-36-3) [\[SWS\\_-](#page-36-4) [Mirror\\_00064\]](#page-36-4) [\[SWS\\_Mirror\\_00065\]](#page-36-5) [\[SWS\\_Mirror\\_00066\]](#page-37-4) [\[SWS\\_Mirror\\_00067\]](#page-37-5) [\[SWS\\_Mirror\\_00068\]](#page-37-6) [\[SWS\\_Mirror\\_00069\]](#page-37-7) [\[SWS\\_Mirror\\_00070\]](#page-37-8) [\[SWS\\_Mirror\\_-](#page-37-9) [00071\]](#page-37-9) [\[SWS\\_Mirror\\_00072\]](#page-37-10) [\[SWS\\_Mirror\\_00073\]](#page-37-11) [\[SWS\\_Mirror\\_00074\]](#page-37-12) [\[SWS\\_-](#page-38-2) [Mirror\\_00075\]](#page-38-2) [\[SWS\\_Mirror\\_00076\]](#page-38-3) [\[SWS\\_Mirror\\_00077\]](#page-38-4) [\[SWS\\_Mirror\\_00078\]](#page-38-5) [\[SWS\\_Mirror\\_00079\]](#page-38-6) [\[SWS\\_Mirror\\_00080\]](#page-38-7) [\[SWS\\_Mirror\\_00081\]](#page-39-2) [\[SWS\\_Mirror\\_-](#page-39-3) [00082\]](#page-39-3) [\[SWS\\_Mirror\\_00083\]](#page-39-4) [\[SWS\\_Mirror\\_00084\]](#page-39-5) [\[SWS\\_Mirror\\_00085\]](#page-40-1) [\[SWS\\_-](#page-40-2) [Mirror\\_00086\]](#page-40-2) [\[SWS\\_Mirror\\_00087\]](#page-40-3) [\[SWS\\_Mirror\\_00088\]](#page-40-4) [\[SWS\\_Mirror\\_00089\]](#page-40-5) [\[SWS\\_Mirror\\_00090\]](#page-41-0) [\[SWS\\_Mirror\\_00091\]](#page-41-1) [\[SWS\\_Mirror\\_00092\]](#page-41-2) [\[SWS\\_Mirror\\_-](#page-41-3) [00093\]](#page-41-3) [\[SWS\\_Mirror\\_00094\]](#page-41-4) [\[SWS\\_Mirror\\_00095\]](#page-42-4) [\[SWS\\_Mirror\\_00096\]](#page-42-5) [\[SWS\\_-](#page-42-6) [Mirror\\_00097\]](#page-42-6) [\[SWS\\_Mirror\\_00098\]](#page-42-7) [\[SWS\\_Mirror\\_00099\]](#page-42-8) [\[SWS\\_Mirror\\_00100\]](#page-42-9) [\[SWS\\_Mirror\\_00101\]](#page-42-10) [\[SWS\\_Mirror\\_00102\]](#page-43-1) [\[SWS\\_Mirror\\_00103\]](#page-43-2) [\[SWS\\_Mirror\\_-](#page-43-3) [00104\]](#page-43-3) [\[SWS\\_Mirror\\_00105\]](#page-43-4) [\[SWS\\_Mirror\\_00106\]](#page-43-5) [\[SWS\\_Mirror\\_00107\]](#page-44-3) [\[SWS\\_-](#page-44-4) [Mirror\\_00108\]](#page-44-4) [\[SWS\\_Mirror\\_00109\]](#page-44-5) [\[SWS\\_Mirror\\_00110\]](#page-44-6) [\[SWS\\_Mirror\\_00111\]](#page-44-7) [\[SWS\\_Mirror\\_00112\]](#page-44-8) [\[SWS\\_Mirror\\_00113\]](#page-32-5) [\[SWS\\_Mirror\\_00114\]](#page-45-4) [\[SWS\\_Mirror\\_-](#page-45-5) [00115\]](#page-45-5) [\[SWS\\_Mirror\\_00116\]](#page-45-6) [\[SWS\\_Mirror\\_00117\]](#page-45-7) [\[SWS\\_Mirror\\_00118\]](#page-46-6) [\[SWS\\_-](#page-46-2) [Mirror\\_00119\]](#page-46-2) [\[SWS\\_Mirror\\_00120\]](#page-46-3) [\[SWS\\_Mirror\\_00121\]](#page-46-4) [\[SWS\\_Mirror\\_00122\]](#page-47-3)

118 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

[\[SWS\\_Mirror\\_00123\]](#page-47-1) [\[SWS\\_Mirror\\_00124\]](#page-47-2) [\[SWS\\_Mirror\\_00125\]](#page-48-2) [\[SWS\\_Mirror\\_-](#page-48-3) [00126\]](#page-48-3) [\[SWS\\_Mirror\\_00127\]](#page-48-4) [\[SWS\\_Mirror\\_00128\]](#page-49-2) [\[SWS\\_Mirror\\_00129\]](#page-49-3) [\[SWS\\_-](#page-50-5) [Mirror\\_00131\]](#page-50-5) [\[SWS\\_Mirror\\_00132\]](#page-49-4) [\[SWS\\_Mirror\\_00133\]](#page-50-6) [\[SWS\\_Mirror\\_00134\]](#page-50-7) [\[SWS\\_Mirror\\_00135\]](#page-50-8) [\[SWS\\_Mirror\\_00136\]](#page-51-6) [\[SWS\\_Mirror\\_00137\]](#page-53-4) [\[SWS\\_Mirror\\_-](#page-53-3) [00138\]](#page-53-3) [\[SWS\\_Mirror\\_00142\]](#page-13-4) [\[SWS\\_Mirror\\_00143\]](#page-13-5) [\[SWS\\_Mirror\\_00144\]](#page-13-6) [\[SWS\\_-](#page-29-2) [Mirror\\_00146\]](#page-29-2) [\[SWS\\_Mirror\\_00147\]](#page-13-7) [\[SWS\\_Mirror\\_00149\]](#page-50-9) [\[SWS\\_Mirror\\_00150\]](#page-32-6) [\[SWS\\_Mirror\\_00151\]](#page-33-3) [\[SWS\\_Mirror\\_00152\]](#page-33-4) [\[SWS\\_Mirror\\_00153\]](#page-33-5) [\[SWS\\_Mirror\\_-](#page-46-5) [00154\]](#page-46-5) [\[SWS\\_Mirror\\_00155\]](#page-47-4) [\[SWS\\_Mirror\\_00156\]](#page-47-5) [\[SWS\\_Mirror\\_00157\]](#page-47-6) [\[SWS\\_-](#page-47-7) [Mirror\\_00158\]](#page-47-7) [\[SWS\\_Mirror\\_00159\]](#page-43-6) [\[SWS\\_Mirror\\_00160\]](#page-33-6) [\[SWS\\_Mirror\\_00161\]](#page-33-7) [\[SWS\\_Mirror\\_00165\]](#page-54-3) [\[SWS\\_Mirror\\_01000\]](#page-72-4) [\[SWS\\_Mirror\\_01002\]](#page-54-4) [\[SWS\\_Mirror\\_-](#page-55-6) [01003\]](#page-55-6) [\[SWS\\_Mirror\\_01004\]](#page-55-7) [\[SWS\\_Mirror\\_01005\]](#page-56-4) [\[SWS\\_Mirror\\_01006\]](#page-56-5) [\[SWS\\_-](#page-57-2) [Mirror\\_01007\]](#page-57-2) [\[SWS\\_Mirror\\_01008\]](#page-58-8) [\[SWS\\_Mirror\\_01009\]](#page-58-9) [\[SWS\\_Mirror\\_01010\]](#page-59-6) [\[SWS\\_Mirror\\_01011\]](#page-59-7) [\[SWS\\_Mirror\\_01012\]](#page-60-8) [\[SWS\\_Mirror\\_01013\]](#page-61-5) [\[SWS\\_Mirror\\_-](#page-61-6) [01014\]](#page-61-6) [\[SWS\\_Mirror\\_01015\]](#page-62-3) [\[SWS\\_Mirror\\_01016\]](#page-62-4) [\[SWS\\_Mirror\\_01017\]](#page-63-3) [\[SWS\\_-](#page-63-4) [Mirror\\_01018\]](#page-63-4) [\[SWS\\_Mirror\\_01019\]](#page-64-4) [\[SWS\\_Mirror\\_01020\]](#page-64-5) [\[SWS\\_Mirror\\_01021\]](#page-65-4) [\[SWS\\_Mirror\\_01022\]](#page-65-5) [\[SWS\\_Mirror\\_01023\]](#page-66-1) [\[SWS\\_Mirror\\_01024\]](#page-67-7) [\[SWS\\_Mirror\\_-](#page-69-7) [01025\]](#page-69-7) [\[SWS\\_Mirror\\_01026\]](#page-68-8) [\[SWS\\_Mirror\\_01027\]](#page-67-8) [\[SWS\\_Mirror\\_01028\]](#page-69-8) [\[SWS\\_-](#page-70-6) [Mirror\\_01029\]](#page-70-6) [\[SWS\\_Mirror\\_01030\]](#page-70-7) [\[SWS\\_Mirror\\_01031\]](#page-81-2) [\[SWS\\_Mirror\\_01033\]](#page-73-5) [\[SWS\\_Mirror\\_01100\]](#page-53-5) [\[SWS\\_Mirror\\_01101\]](#page-71-3) [\[SWS\\_Mirror\\_01102\]](#page-71-4) [\[SWS\\_Mirror\\_-](#page-115-3) [CONSTR\\_00001\]](#page-115-3) [\[SWS\\_Mirror\\_CONSTR\\_00002\]](#page-115-4) [\[SWS\\_Mirror\\_CONSTR\\_00003\]](#page-116-1)

<span id="page-118-2"></span>**A.2 Constraint and Specification Item History of this Document**

[\[SWS\\_Mirror\\_00166\]](#page-23-3) [\[SWS\\_Mirror\\_00167\]](#page-23-4) [\[SWS\\_Mirror\\_00168\]](#page-26-2) [\[SWS\\_Mirror\\_-](#page-28-2)

119 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

**According to AUTOSAR Release R19-11**

[\[SWS\\_Mirror\\_CONSTR\\_00004\]](#page-115-5)

none

none

[00169\]](#page-28-2)

<span id="page-118-0"></span>**A.1.2 Changed Traceables in 4.4.0**

<span id="page-118-1"></span>**A.1.3 Deleted Traceables in 4.4.0**

<span id="page-118-3"></span>**A.2.1 Added Traceables in R19-11**

<span id="page-119-0"></span>**A.2.2 Changed Traceables in R19-11**

[\[SWS\\_Mirror\\_00149\]](#page-50-9) [\[SWS\\_Mirror\\_00159\]](#page-43-6)

<span id="page-119-1"></span>**A.2.3 Deleted Traceables in R19-11**

<span id="page-119-3"></span>**A.3.1 Added Traceables in R20-11**

<span id="page-119-4"></span>**A.3.2 Changed Traceables in R20-11**

<span id="page-119-5"></span>**A.3.3 Deleted Traceables in R20-11**

<span id="page-119-7"></span>**A.4.1 Added Traceables in R21-11**

[00115\]](#page-45-5) [\[SWS\\_Mirror\\_00116\]](#page-45-6) [\[SWS\\_Mirror\\_00118\]](#page-46-6)

none

none

none

none

[\[SWS\\_Mirror\\_00047\]](#page-31-2) [\[SWS\\_Mirror\\_00097\]](#page-42-6) [\[SWS\\_Mirror\\_00098\]](#page-42-7) [\[SWS\\_Mirror\\_-](#page-42-8) [00099\]](#page-42-8) [\[SWS\\_Mirror\\_00100\]](#page-42-9) [\[SWS\\_Mirror\\_00101\]](#page-42-10) [\[SWS\\_Mirror\\_00102\]](#page-43-1) [\[SWS\\_-](#page-43-2) [Mirror\\_00103\]](#page-43-2) [\[SWS\\_Mirror\\_00104\]](#page-43-3) [\[SWS\\_Mirror\\_00105\]](#page-43-4) [\[SWS\\_Mirror\\_00106\]](#page-43-5) [\[SWS\\_Mirror\\_00107\]](#page-44-3) [\[SWS\\_Mirror\\_00108\]](#page-44-4) [\[SWS\\_Mirror\\_00124\]](#page-47-2) [\[SWS\\_Mirror\\_-](#page-48-4) [00127\]](#page-48-4) [\[SWS\\_Mirror\\_00128\]](#page-49-2) [\[SWS\\_Mirror\\_00129\]](#page-49-3) [\[SWS\\_Mirror\\_00131\]](#page-50-5) [\[SWS\\_-](#page-50-6) [Mirror\\_00133\]](#page-50-6) [\[SWS\\_Mirror\\_00134\]](#page-50-7) [\[SWS\\_Mirror\\_00135\]](#page-50-8) [\[SWS\\_Mirror\\_00136\]](#page-51-6)

<span id="page-119-2"></span>**A.3 Constraint and Specification Item History of this Document**

[\[SWS\\_Mirror\\_00022\]](#page-24-3) [\[SWS\\_Mirror\\_00030\]](#page-26-4) [\[SWS\\_Mirror\\_00114\]](#page-45-4) [\[SWS\\_Mirror\\_-](#page-45-5)

<span id="page-119-6"></span>**A.4 Constraint and Specification Item History of this Document**

120 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

**According to AUTOSAR Release R20-11**

**According to AUTOSAR Release R21-11**

<span id="page-120-0"></span>**A.4.2 Changed Traceables in R21-11**

<span id="page-120-1"></span>**A.4.3 Deleted Traceables in R21-11**

121 of 121 Document ID 873: AUTOSAR\_SWS\_BusMirroring

none

none